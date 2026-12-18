// ============================================================================
//  DY778REQuietSession.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REQuietSession : NSObject
//  Layout    : Binary Class @ 0x886ab0 | Instance Size: 72 bytes
//  Members   : 10 ivars, 11 properties, 30 methods, 42 helper/hook funcs
//  Class Refs: AWEUserService, BDXPopupViewController, DY778REQBusinessOpen, DY778REQuietHost, DY778REQuietTicket, IESLiveAioLinkRouterImpl, IESLiveAioLinkRouterServiceHandler, IESLiveDIManager (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x33b034..0x33b120]
DYVal hook_or_fn_0x33b034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard, v0, v8, w8, w9;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x33b100;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x33b0fc;
    r4 = DYCallSDK(method_getReturnType, r1, &local_0x0, 64, arg3);
    r5 = hook_or_fn_0x33bcec(&local_0x0, &local_0x0, 64, arg3);
    if (!(*DYVal(r5))) goto label_0x33b0fc;
    r6 = DYCallSDK(strchr, arg2, (*DYVal(r5)), 64, arg3);
    if (!r6) goto label_0x33b100;

label_0x33b090: ;
    r7 = DYCallSDK(strlen, arg3);
    if (r7 ls (2 - 2)) goto label_0x33b114;
    r8 = DYCallSDK(method_getArgumentType, r1, 2, &local_0x0, 64);
    r9 = hook_or_fn_0x33bcec(&local_0x0, 2, &local_0x0, 64);
    if (arg3[(2 - 2)] == 0x71) goto label_0x33b0e0;
    if (arg3[(2 - 2)] != 0x42) goto label_0x33b0ec;
    if ((*DYVal(r9)) == 0x42) goto label_0x33b0f4;
    if ((*DYVal(r9)) != 0x63) goto label_0x33b0fc;
    goto label_0x33b0f4;
    if ((*DYVal(r9)) != 0x51) goto label_0x33b0fc;
    goto label_0x33b0f4;

label_0x33b0ec: ;
    if (w8 != w9) goto label_0x33b0fc;

label_0x33b0f4: ;
    goto label_0x33b090;

label_0x33b0fc: ;

label_0x33b100: ;
    if (stack_chk_guard != v8) goto label_0x33b11c;
    return v0;

label_0x33b114: ;
    goto label_0x33b100;

label_0x33b11c: ;

label_0x33b0e0: ;
    return (DYVal)DYVal();
}

// [0x33b120..0x33b148]
DYVal hook_or_fn_0x33b120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(setWaiting:), 0);
    r2 = DYMsg(arg0, @selector(setScheduled:), 0);
    return arg0;
}

// [0x33b148..0x33b300] // Refs: NSNumber
DYVal hook_or_fn_0x33b148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v8;
    double d0 = 0.0;
    if (!(arg0[0x40][0x8][0x18] & 1)) goto label_0x33b170;

label_0x33b168: ;
    return v0;
    *(v8 + 0x18) = 1;
    if (!v0[0x20]) goto label_0x33b1d8;
    r1 = DYMsg(v0[0x28], @selector(parentViewController));
    if (r1 != v0[0x20]) goto label_0x33b1d8;
    r2 = DYMsg(v0[0x28], @selector(beginAppearanceTransition:animated:), 0, 0);
    r3 = DYMsg(v0[0x28], @selector(willMoveToParentViewController:), 0);
    r4 = DYMsg(v0[0x28], @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(removeFromSuperview));
    r6 = DYMsg(v0[0x28], @selector(endAppearanceTransition));
    r7 = DYMsg(v0[0x28], @selector(removeFromParentViewController));

label_0x33b1d8: ;
    r8 = DYMsg(v0[0x20], @selector(parentViewController));
    if (!r8) goto label_0x33b22c;
    r9 = DYMsg(v0[0x20], @selector(beginAppearanceTransition:animated:), 0, 0);
    r10 = DYMsg(v0[0x20], @selector(willMoveToParentViewController:), 0);
    r11 = DYMsg(v0[0x20], @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(removeFromSuperview));
    r13 = DYMsg(v0[0x20], @selector(removeFromParentViewController));
    r14 = DYMsg(v0[0x20], @selector(endAppearanceTransition));

label_0x33b22c: ;
    r15 = DYMsg(v0[0x30], @selector(ticket));
    if (r15 == v0[0x38]) goto label_0x33b258;
    return r15;

label_0x33b258: ;
    r16 = DYMsg(v0[0x30], @selector(closing));
    if (!r16) goto label_0x33b168;
    r17 = DYMsg(v0[0x30], @selector(setClosing:), 0);
    r18 = DYMsg(v0[0x30], @selector(manager));
    if (!r18) goto label_0x33b2c8;
    r19 = DYMsg(v0[0x30], @selector(manager));
    r20 = DYCallSDK(CACurrentMediaTime, r19, 0);
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r22 = DYCallSDK(objc_setAssociatedObject, r19, 0x88be9a, r21, 1);

label_0x33b2c8: ;
    r23 = DYMsg(v0[0x30], @selector(manual));
    if (!r23) goto label_0x33b168;
    r24 = DYMsg(v0[0x30], @selector(waiting));
    if (!r24) goto label_0x33b168;
    return hook_or_fn_0x33b34c(v0[0x30]);

label_0x33b170: ;
    return (DYVal)DYVal();
}

// [0x33b300..0x33b334] // Refs: NSThread
DYVal hook_or_fn_0x33b300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x33b324;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x33b324: ;
    return DYCallSDK(dispatch_async, dispatch_main_q, arg0[0x20]);
}

// [0x33b334..0x33b34c]
DYVal hook_or_fn_0x33b334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x33b348;
    return arg0;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x33b348: ;
    return (DYVal)DYVal();
}

// [0x33b34c..0x33b424]
DYVal hook_or_fn_0x33b34c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    double d8 = 0.0;
    r1 = DYMsg(arg0, @selector(scheduled));
    if ((r1 & 1)) goto label_0x33b418;
    r2 = DYMsg(arg0, @selector(closing));
    if ((r2 & 1)) goto label_0x33b418;
    r3 = DYMsg(arg0, @selector(manager));
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88be9a, arg2, arg3);
    r5 = DYMsg(r4, @selector(doubleValue));
    r6 = DYCallSDK(CACurrentMediaTime, r3, 0x88be9a, arg2, arg3);
    if (d8 == 0.0) goto label_0x33b410;
    if (d8 <= 0.0) goto label_0x33b410;
    r7 = DYMsg(arg0, @selector(setScheduled:), 1);
    r8 = DYCallSDK(dispatch_time, 0, 0x88be9a, 1, arg3);
    r9 = DYCallSDK(dispatch_after, r8, dispatch_main_q, &local_0x8, arg3);
    goto label_0x33b418;

label_0x33b410: ;
    r10 = hook_or_fn_0x33b424(arg0);
    return arg0;

label_0x33b418: ;
    return (DYVal)DYVal();
}

// [0x33b424..0x33b630] // Refs: NSNumber
DYVal hook_or_fn_0x33b424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal w1;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(setScheduled:), 0);
    r2 = DYMsg(arg0, @selector(closing));
    if ((r2 & 1)) goto label_0x33b5a0;
    r3 = DYMsg(arg0, @selector(manual));
    if (!r3) goto label_0x33b470;
    goto label_0x33b484;

label_0x33b470: ;
    r4 = DYMsg(arg0, @selector(ticket));
    r5 = DYMsg(arg0, @selector(waiting));
    if (!r5) goto label_0x33b55c;
    r6 = hook_or_fn_0x33b6b0(arg0);
    if (!r6) goto label_0x33b55c;
    r7 = hook_or_fn_0x33b850(r4);
    if (!(r7 & 1)) goto label_0x33b55c;
    r8 = DYMsg(arg0, @selector(invocations));
    r9 = DYMsg(arg0, @selector(setInvocations:), (r8 + 1));
    r10 = DYMsg(arg0, @selector(setFailed:), 0);
    r11 = DYMsg(arg0, @selector(manager));
    r12 = DYCallSDK(CACurrentMediaTime, r11, 0);
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r14 = DYCallSDK(objc_setAssociatedObject, r11, 0x88be9a, r13, 1);
    g_data_0x88ecf0 = 0;
    r15 = DYMsg(arg0, @selector(manager));
    r16 = DYCallSDK(NSSelectorFromString, @"openGrabLuckyBoxView", 0x88be9a, r13, 1);
    r17 = (g_data_0x88ed38)(r15, r16, r13, 1);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    goto label_0x33b59c;

label_0x33b55c: ;
    r18 = DYMsg(arg0, @selector(ticket));
    r19 = DYMsg(r18, @selector(session));
    r20 = DYMsg(r19, @selector(cancel));
    r21 = DYMsg(arg0, @selector(invocations));
    if (r21) goto label_0x33b59c;
    r22 = hook_or_fn_0x33b120(arg0);

label_0x33b5a0: ;
    return arg0;
    if (w1 != 2) goto label_0x33b604;
    r23 = DYCallSDK(objc_begin_catch, arg0);
    r24 = DYMsg(arg0, @selector(setFailed:), 1);
    r25 = DYMsg(arg0, @selector(ticket));
    r26 = DYMsg(r25, @selector(session));
    r27 = DYMsg(r26, @selector(cancel));
    r28 = DYCallSDK(objc_end_catch, r23, 1);
    goto label_0x33b54c;
    r29 = DYCallSDK(objc_end_catch, r28, 1);
    r30 = DYCallSDK(objc_begin_catch, r28, 1);
    g_data_0x88ecf0 = r18;
    r31 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0, 1);
    r32 = DYCallSDK(objc_end_catch, r31, 1);
    r33 = __Unwind_Resume(r31, 1);
    r34 = DYCallSDK(objc_terminate, r33, 1);

label_0x33b484: ;
label_0x33b54c: ;
label_0x33b59c: ;
label_0x33b604: ;
    return (DYVal)DYVal();
}

// [0x33b630..0x33b6b0]
DYVal hook_or_fn_0x33b630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(scheduled));
    if (!r1) goto label_0x33b694;
    r2 = DYMsg(arg0[0x20], @selector(waiting));
    if (!r2) goto label_0x33b694;
    r3 = DYMsg(arg0[0x20], @selector(manager));
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88be9b, arg2, arg3);
    if (r4 == arg0[0x20]) goto label_0x33b69c;

label_0x33b694: ;
    return v0;

label_0x33b69c: ;
    return hook_or_fn_0x33b424(arg0[0x20]);
}

// [0x33b6b0..0x33b850] // Refs: NSThread
DYVal hook_or_fn_0x33b6b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30, w1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x33b820;
    r2 = DYMsg(arg0, @selector(manager));
    if (!r2) goto label_0x33b820;
    r3 = DYMsg(arg0, @selector(router));
    if (!r3) goto label_0x33b808;
    r4 = DYMsg(arg0, @selector(validation));
    if (!r4) goto label_0x33b818;
    r5 = DYMsg(arg0, @selector(validation));
    r6 = (r5[0x10])(r5, v30, arg2, arg3);
    if (!r6) goto label_0x33b810;
    r7 = DYMsg(arg0, @selector(account));
    r8 = hook_or_fn_0x191df0(r7, v30, arg2, arg3);
    r9 = hook_or_fn_0x33b8fc(r8, v30, arg2, arg3);
    r10 = DYMsg(r7, @selector(isEqual:), r9);
    if (!(r10 & 1)) goto label_0x33b820;
    r11 = DYMsg(arg0, @selector(manager));
    r12 = DYMsg(arg0, @selector(ticket));
    r13 = hook_or_fn_0x33b9dc(r11, @"roomModel", r12, arg3);
    r14 = DYMsg(arg0, @selector(ticket));
    r15 = hook_or_fn_0x33ba80(r13, r14, r12, arg3);
    goto label_0x33b824;

label_0x33b820: ;
    return 0;
    goto label_0x33b838;

label_0x33b838: ;
    if (w1 != 1) goto label_0x33b84c;
    r16 = DYCallSDK(objc_begin_catch);
    r17 = DYCallSDK(objc_end_catch, r16);
    goto label_0x33b820;

label_0x33b84c: ;
    r18 = __Unwind_Resume();

label_0x33b808: ;
label_0x33b810: ;
label_0x33b818: ;
label_0x33b824: ;
    return (DYVal)DYVal();
}

// [0x33b850..0x33b8fc] // Refs: NSThread
DYVal hook_or_fn_0x33b850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x33b8ec;
    if (!r1) goto label_0x33b8ec;
    r2 = DYMsg(arg0, @selector(retired));
    if (!(r2 & 1)) goto label_0x33b884;
    goto label_0x33b8ec;

label_0x33b884: ;
    r3 = DYMsg(arg0, @selector(manual));
    if (!r3) goto label_0x33b8c8;
    r4 = DYMsg(arg0, @selector(manualValidation));
    if (!r4) goto label_0x33b8e4;
    r5 = DYMsg(arg0, @selector(manualValidation));
    return (r5[0x10])(r5);
    goto label_0x33b8e8;

label_0x33b8c8: ;
    r6 = DYMsg(arg0, @selector(session));
    r7 = DYMsg(r6, @selector(valid));
    goto label_0x33b8e8;

label_0x33b8e4: ;
    return 1;

label_0x33b8e8: ;
label_0x33b8ec: ;
    return (DYVal)DYVal();
}

// [0x33b8fc..0x33b9dc] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x33b8fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33b964;
    r3 = DYMsg(arg0, @selector(objCType));
    r4 = hook_or_fn_0x33bcec(r3, r1, arg2, arg3);
    if (!(*DYVal(r4))) goto label_0x33b9bc;
    r5 = DYCallSDK(memchr, "qQilILsScC", (*DYVal(r4)), 11, arg3);
    if (!r5) goto label_0x33b9bc;
    r6 = DYMsg(kCFBooleanTrue, @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6, 11, arg3);
    if ((r7 & 1)) goto label_0x33b9bc;
    r8 = DYMsg(arg0, @selector(stringValue));
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, 11, arg3);
    if (!(r10 & 1)) goto label_0x33b9bc;
    r11 = DYMsg(r8, @selector(length));
    if (!r11) goto label_0x33b9bc;
    r12 = DYMsg(r8, @selector(length));
    if (r12 > 20) goto label_0x33b9bc;
    r13 = DYMsg(r8, @selector(characterAtIndex:), 0);
    if (r13 == 48) goto label_0x33b9bc;
    r14 = DYMsg(r8, @selector(length));
    if (0 >= r14) goto label_0x33b9d0;
    r15 = DYMsg(r8, @selector(characterAtIndex:), 0);
    if (r15 < 48) goto label_0x33b9bc;
    r16 = DYMsg(r8, @selector(characterAtIndex:), 0);
    if (r16 <= 57) goto label_0x33b994;

label_0x33b9bc: ;
    return 0;
    goto label_0x33b9c0;

label_0x33b964: ;
label_0x33b994: ;
label_0x33b9c0: ;
label_0x33b9d0: ;
    return (DYVal)DYVal();
}

// [0x33b9dc..0x33ba80]
DYVal hook_or_fn_0x33b9dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x33ba40;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33ba40;
    r3 = DYCallSDK(object_getClass, arg0, r1, arg2, arg3);
    r4 = hook_or_fn_0x33b034(r3, r1, "@", "");
    if (!(r4 & 1)) goto label_0x33ba40;
    r5 = DYMsg(arg0, @selector(methodForSelector:), r1);
    r6 = (r5)(arg0, r1, r5, "");
    goto label_0x33ba44;

label_0x33ba40: ;
    return 0;
    goto label_0x33ba60;
    if (w1 != 1) goto label_0x33ba7c;
    r7 = DYCallSDK(objc_begin_catch, 0);
    r8 = DYCallSDK(objc_exception_rethrow, r7);
    r9 = DYCallSDK(objc_end_catch, r8);
    r10 = __Unwind_Resume(r8);

label_0x33ba44: ;
label_0x33ba60: ;
label_0x33ba7c: ;
    return (DYVal)DYVal();
}

// [0x33ba80..0x33bcec] // Refs: IESLiveRoomService, NSMutableSet, NSValue
DYVal hook_or_fn_0x33ba80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60;
    DYVal cond, stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));

label_0x33bad8: ;
    if (!DYCallSDK(NSClassFromString, @"IESLiveRoomService")) goto label_0x33bb54;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"IESLiveRoomService"));
    if (!(r2 & 1)) goto label_0x33bb58;
    r3 = DYMsg(objc_getClass("NSValue"), @selector(valueWithPointer:), arg0);
    if (cond == 0) goto label_0x33bb48;
    r4 = DYMsg(r1, @selector(containsObject:), r3);
    if (r4) goto label_0x33bb48;
    r5 = DYMsg(r1, @selector(addObject:), r3);
    r6 = hook_or_fn_0x33b9dc(arg0, @"roomModel", arg1);
    if (r6) goto label_0x33bad8;
    goto label_0x33bcb0;
    goto label_0x33bcac;

label_0x33bb54: ;
    r7 = DYMsg(@[@"roomID", @"idStr", @"id_p"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x33bca4;

label_0x33bb9c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33bbac;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"roomID", @"idStr", @"id_p"]);

label_0x33bbac: ;
    r9 = hook_or_fn_0x336af8(arg0, v8[0]);
    if (!r9) goto label_0x33bc2c;
    r10 = DYMsg(r9, @selector(isEqual:), @"");
    if ((r10 & 1)) goto label_0x33bc2c;
    r11 = DYMsg(r9, @selector(isEqual:), @(9007199261256542));
    if ((r11 & 1)) goto label_0x33bc2c;
    r12 = DYMsg(r9, @selector(isEqual:), @"0");
    if ((r12 & 1)) goto label_0x33bc2c;
    r13 = hook_or_fn_0x33b8fc(r9, v8[0], @"0");
    if (!r13) goto label_0x33bc88;
    if (!v8) goto label_0x33bc20;
    r14 = DYMsg(v8, @selector(isEqual:), r13);
    if (!r14) goto label_0x33bc88;
    if ((0 + 1) < r7) goto label_0x33bba0;
    r15 = DYMsg(@[@"roomID", @"idStr", @"id_p"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r15) goto label_0x33bb9c;
    if (!r13) goto label_0x33bcd0;
    r16 = DYMsg(@"0", @selector(room));
    r17 = DYMsg(r13, @selector(isEqual:), r16);
    if (!r17) goto label_0x33bce0;
    goto label_0x33bc9c;

label_0x33bc9c: ;
    goto label_0x33bca8;

label_0x33bca4: ;

label_0x33bca8: ;
    if (stack_chk_guard != v8) goto label_0x33bce8;
    return 0;

label_0x33bcd0: ;
    goto label_0x33bca8;

label_0x33bce0: ;
    goto label_0x33bc9c;

label_0x33bce8: ;

label_0x33bb48: ;
label_0x33bb58: ;
label_0x33bba0: ;
label_0x33bc20: ;
label_0x33bc2c: ;
label_0x33bc88: ;
label_0x33bcac: ;
label_0x33bcb0: ;
    return (DYVal)DYVal();
}

// [0x33bcec..0x33bd2c]
DYVal hook_or_fn_0x33bcec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x33bd1c;

label_0x33bd04: ;
    if (!(*DYVal(arg0))) goto label_0x33bd20;
    r1 = DYCallSDK(memchr, "rnNoORV", (*DYVal(arg0)), 8);
    if (!r1) goto label_0x33bd20;
    if ((arg0 + 1)) goto label_0x33bd04;

label_0x33bd1c: ;

label_0x33bd20: ;
    return "";
}

// [0x33bd2c..0x33bd34]
DYVal hook_or_fn_0x33bd2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x33bd84(arg0, 0, arg2, arg3);
}

// [0x33bd34..0x33bd84]
DYVal hook_or_fn_0x33bd34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x33bd74;
    if (!arg1) goto label_0x33bd74;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9d, arg2, arg3);
    if (r1) goto label_0x33bd74;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be9d, arg1, 1);
    return arg0;

label_0x33bd74: ;
    return (DYVal)DYVal();
}

// [0x33bd84..0x33be98] // Refs: NSMethodSignature
DYVal hook_or_fn_0x33bd84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal cond, w1;
    if (!arg0) goto label_0x33be5c;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsString:), @"Block");
    if (!r3) goto label_0x33be80;
    if (!((arg0[0x8] >> 30) & 1)) goto label_0x33be80;
    if (!arg0[0x18]) goto label_0x33be80;
    if (!arg0[0x18][((cond == 0) ? DYVal(16 ) : DYVal(32))]) goto label_0x33be80;
    r4 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), arg0[0x18][((cond == 0) ? DYVal(16 ) : DYVal(32))]);
    r5 = DYMsg(r4, @selector(numberOfArguments));
    if (r5 != (arg1 + 1)) goto label_0x33be50;
    r6 = DYMsg(r4, @selector(methodReturnType));
    r7 = hook_or_fn_0x33bcec(r6, arg1, arg0[0x18][((cond == 0) ? DYVal(16 ) : DYVal(32))], arg3);
    if ((*DYVal(r7)) != 0x76) goto label_0x33be50;

label_0x33be2c: ;
    if (r5 == 0) goto label_0x33be64;
    r8 = DYMsg(r4, @selector(getArgumentTypeAtIndex:), 0);
    r9 = hook_or_fn_0x33bcec(r8, 0);
    if ((*DYVal(r9)) == 64) goto label_0x33be2c;

label_0x33be50: ;
    goto label_0x33be84;

label_0x33be5c: ;
    goto label_0x33be84;

label_0x33be64: ;
    goto label_0x33be54;
    goto label_0x33be70;

label_0x33be70: ;
    if (w1 != 1) goto label_0x33be94;
    r10 = DYCallSDK(objc_begin_catch);
    r11 = DYCallSDK(objc_end_catch, r10);

label_0x33be80: ;
    return 0;

label_0x33be94: ;
    r12 = __Unwind_Resume();

label_0x33be54: ;
label_0x33be84: ;
    return (DYVal)DYVal();
}

// [0x33be98..0x33bee0] // Refs: NSThread
DYVal hook_or_fn_0x33be98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x33bed8;
    if (!(g_data_0x88be99 & 1)) goto label_0x33bed8;
    if (!(g_data_0x88be9c & 1)) goto label_0x33bed8;

label_0x33bed8: ;
    return v0;
}

// [0x33bee0..0x33bf7c]
DYVal hook_or_fn_0x33bee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x33bf3c;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33bf3c;
    r3 = DYCallSDK(object_getClass, arg0, r1, arg2, arg3);
    r4 = hook_or_fn_0x33b034(r3, r1, "Bc", "");
    if (!(r4 & 1)) goto label_0x33bf3c;
    r5 = DYMsg(arg0, @selector(methodForSelector:), r1);
    r6 = (r5)(arg0, r1, r1, "");
    goto label_0x33bf40;

label_0x33bf3c: ;
    return 0;
    goto label_0x33bf5c;
    if (w1 != 1) goto label_0x33bf78;
    r7 = DYCallSDK(objc_begin_catch, 0);
    r8 = DYCallSDK(objc_exception_rethrow, r7);
    r9 = DYCallSDK(objc_end_catch, r8);
    r10 = __Unwind_Resume(r8);

label_0x33bf40: ;
label_0x33bf5c: ;
label_0x33bf78: ;
    return (DYVal)DYVal();
}

// [0x33bf7c..0x33c04c] // Refs: IESLiveDIManager
DYVal hook_or_fn_0x33bf7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30, w1;
    r1 = DYCallSDK(NSProtocolFromString, arg1, arg1, arg2, v30);
    r2 = DYCallSDK(NSSelectorFromString, @"objectforProtocol:protocolName:withContextAtttacher:", arg1, arg2, v30);
    if (!arg0) goto label_0x33c010;
    if (!r1) goto label_0x33c010;
    r3 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, @"IESLiveDIManager"), arg1, arg2, v30);
    r4 = hook_or_fn_0x33b034(r3, r2, "@", "@@@");
    if (!r4) goto label_0x33c00c;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), @selector(methodForSelector:), r2);
    r6 = (r5)(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r2, r1, arg1);
    goto label_0x33c010;

label_0x33c00c: ;
    return 0;
    if (w1 != 1) goto label_0x33c048;
    r7 = DYCallSDK(objc_begin_catch, 0);
    r8 = DYCallSDK(objc_exception_rethrow, r7);
    r9 = DYCallSDK(objc_end_catch, r8);
    r10 = __Unwind_Resume(r8);

label_0x33c010: ;
label_0x33c048: ;
    return (DYVal)DYVal();
}

// [0x33c04c..0x33c088]
DYVal hook_or_fn_0x33c04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(methodForSelector:), arg0[0x40]);
    return (r1)(r1, arg0[0x40], arg0[0x40], arg0[0x30]);
    *(arg0[0x38][0x8] + 0x18) = 1;
    return r1;
}

// [0x33c088..0x33c0ec] // Refs: NSThread
DYVal hook_or_fn_0x33c088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x33c0e4;
    r2 = DYMsg(g_data_0x88ece8, @selector(session));
    r3 = DYMsg(r2, @selector(cancel));
    if (g_data_0x88ece8 != g_data_0x88ece8) goto label_0x33c0d8;
    g_data_0x88ece8 = 0;

label_0x33c0d8: ;
    return g_data_0x88ece8;

label_0x33c0e4: ;
    return v0;
}

// [0x33c0ec..0x33c168] // Refs: NSThread
DYVal hook_or_fn_0x33c0ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x33c158;
    if (!r1) goto label_0x33c158;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9b, arg2, arg3);
    r3 = DYMsg(r2, @selector(waiting));
    if ((r3 & 1)) goto label_0x33c134;
    r4 = DYMsg(r2, @selector(closing));
    if (!r4) goto label_0x33c150;

label_0x33c134: ;
    r5 = DYMsg(r2, @selector(manager));
    goto label_0x33c154;

label_0x33c150: ;
    return 0;

label_0x33c154: ;
label_0x33c158: ;
    return (DYVal)DYVal();
}

// [0x33c168..0x33c1f0] // Refs: DY778REQuietTicket, NSThread
DYVal hook_or_fn_0x33c168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x33c1c0;
    r2 = hook_or_fn_0x33c088(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("DY778REQuietTicket"), @selector(new));
    r4 = DYMsg(r3, @selector(setManual:), 1);
    g_data_0x88ecf0 = r3;
    return (arg0[0x10])(arg0, arg1, 1, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;

label_0x33c1c0: ;
    return arg0;
    r5 = DYCallSDK(objc_begin_catch, arg0);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    r6 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0);
    r7 = DYCallSDK(objc_end_catch, r6);
    r8 = __Unwind_Resume(r6);
    r9 = DYCallSDK(objc_terminate, r8);
    return (DYVal)DYVal();
}

// [0x33c1f0..0x33c3c0]
DYVal hook_or_fn_0x33c1f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0;
    r1 = hook_or_fn_0x33d9fc(0, arg2, 0, arg3);
    r2 = hook_or_fn_0x33dc40(0, arg2, r1, arg3);
    return (g_data_0x88b750)(0x88b750, arg2, r1, arg3);
    g_data_0x88b750 = r2;
    r3 = hook_or_fn_0x33dd90(0, arg2, arg3, 0);
    if (!r3) goto label_0x33c308;
    r4 = hook_or_fn_0x33bd34(arg2, r3, arg3, 0);
    r5 = hook_or_fn_0x33b850(r3, r3, arg3, 0);
    if (!r5) goto label_0x33c32c;
    g_data_0x88ecf0 = r3;
    r6 = (g_data_0x88ed00)(arg0, arg1, arg2, arg3);
    r7 = hook_or_fn_0x33bd34(r6, r3, arg2, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    if (0) goto label_0x33c370;
    goto label_0x33c330;

label_0x33c308: ;
    r8 = (g_data_0x88ed00)(arg0, r6, arg2, arg3);
    goto label_0x33c330;

label_0x33c32c: ;
    r9 = hook_or_fn_0x33e934(0, r2);
    g_data_0x88b750 = g_data_0x88b750;
    return 0;

label_0x33c370: ;
    r10 = DYCallSDK(objc_exception_rethrow);
    goto label_0x33c3ac;
    r11 = DYCallSDK(objc_end_catch, r10);
    goto label_0x33c39c;
    r12 = DYCallSDK(objc_terminate, r11);
    r13 = DYCallSDK(objc_begin_catch, r12);
    goto label_0x33c2e8;
    r14 = DYCallSDK(objc_begin_catch, r13);
    g_data_0x88b750 = g_data_0x88b750;
    r15 = DYCallSDK(objc_exception_rethrow, r14);

label_0x33c3ac: ;
    r16 = DYCallSDK(objc_end_catch);
    r17 = __Unwind_Resume(v0);
    r18 = DYCallSDK(objc_terminate, r17);

label_0x33c2e8: ;
label_0x33c330: ;
label_0x33c39c: ;
    return (DYVal)DYVal();
}

// [0x33c3c0..0x33c44c]
DYVal hook_or_fn_0x33c3c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v4, v5;
    if ((*DYVal(v5))) goto label_0x33c440;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x33b034(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x33c41c;
    r3 = hook_or_fn_0x190c48(arg0, r1, v4, v5);
    goto label_0x33c420;

label_0x33c41c: ;

label_0x33c420: ;
    r4 = DYMsg(@"红包静默 / ", @selector(stringByAppendingString:), arg1);
    r5 = hook_or_fn_0x19213c(r4, 0, arg1);

label_0x33c440: ;
    return arg1;
}

// [0x33c44c..0x33c638]
DYVal hook_or_fn_0x33c44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v4;
    r1 = hook_or_fn_0x33d9fc(v4, arg2, 0, arg3);
    r2 = hook_or_fn_0x33dc40(0, arg2, r1, arg3);
    return (g_data_0x88b750)(0x88b750, arg2, r1, arg3);
    g_data_0x88b750 = r2;
    r3 = hook_or_fn_0x33dd90(0, arg2, arg3, v4);
    if (!r3) goto label_0x33c574;
    r4 = hook_or_fn_0x33bd34(arg2, r3, arg3, v4);
    r5 = hook_or_fn_0x33b850(r3, r3, arg3, v4);
    if (!r5) goto label_0x33c59c;
    g_data_0x88ecf0 = r3;
    r6 = (g_data_0x88ed08)(arg0, r3, arg2, arg3);
    r7 = hook_or_fn_0x33bd34(r6, r3, arg2, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    if (0) goto label_0x33c5e8;
    goto label_0x33c5a0;

label_0x33c574: ;
    r8 = (g_data_0x88ed08)(arg0, r6, arg2, arg3);
    goto label_0x33c5a0;

label_0x33c59c: ;
    r9 = hook_or_fn_0x33e934(0, r2);
    g_data_0x88b750 = g_data_0x88ecf0;
    return 0;

label_0x33c5e8: ;
    r10 = DYCallSDK(objc_exception_rethrow);
    goto label_0x33c624;
    r11 = DYCallSDK(objc_end_catch, r10);
    goto label_0x33c618;
    r12 = DYCallSDK(objc_terminate, r11);
    r13 = DYCallSDK(objc_begin_catch, r12);
    goto label_0x33c550;
    r14 = DYCallSDK(objc_begin_catch, r13);
    g_data_0x88b750 = g_data_0x88ecf0;
    r15 = DYCallSDK(objc_exception_rethrow, r14);

label_0x33c624: ;
    r16 = DYCallSDK(objc_end_catch);
    r17 = __Unwind_Resume(v0);
    r18 = DYCallSDK(objc_terminate, r17);

label_0x33c550: ;
label_0x33c5a0: ;
label_0x33c618: ;
    return (DYVal)DYVal();
}

// [0x33c638..0x33c8dc] // Refs: NSThread
DYVal hook_or_fn_0x33c638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x10;
    DYVal v4, v5, v8;
    r1 = hook_or_fn_0x33d9fc(0, arg3, v4, arg3);
    r2 = hook_or_fn_0x33dc40(v4, arg3, r1, arg3);
    return (g_data_0x88b750)(0x88b750, arg3, r1, arg3);
    g_data_0x88b750 = r2;
    r3 = hook_or_fn_0x33dd90(v4, arg3, arg2, 0);
    if (!r3) goto label_0x33c7d8;
    r4 = hook_or_fn_0x19213c(@"红包静默 / BDX展示归属", 1, arg2, 0);
    r5 = hook_or_fn_0x33bd34(v4, r3, arg2, 0);
    r6 = DYMsg(r3, @selector(manual));
    if (!r6) goto label_0x33c794;
    r7 = hook_or_fn_0x33b850(r3, r3, arg2, 0);
    if (!r7) goto label_0x33c794;
    r8 = hook_or_fn_0x33edf8(r3, &local_0x10, arg2, 0);
    r9 = DYCallSDK(objc_getAssociatedObject, v4, 0x88be9e, arg2, 0);
    r10 = hook_or_fn_0x33eb38(v4, r9, arg2, 0);
    goto label_0x33c878;

label_0x33c794: ;
    r11 = DYMsg(r3, @selector(session));
    r12 = DYMsg(r3, @selector(retired));
    if ((r12 & 1)) goto label_0x33c860;
    r13 = DYMsg(r11, @selector(attach:router:schema:context:completion:), v4, 0, 0, arg2, v5);
    if (!r13) goto label_0x33c860;
    r14 = hook_or_fn_0x19213c(@"红包静默 / BDX静默挂载", 1, v4, 0);
    goto label_0x33c874;

label_0x33c7d8: ;
    r15 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (((g_data_0x88ece8 == 0) ? DYVal(0 ) : DYVal(r15)) != 1) goto label_0x33c7fc;
    r16 = hook_or_fn_0x19213c(@"红包静默 / BDX展示归属", 0);

label_0x33c7fc: ;
    r17 = hook_or_fn_0x33ea80(v4, v5);
    r18 = (g_data_0x88ed10)(arg0, r11, arg2, arg3);
    r19 = DYCallSDK(objc_getAssociatedObject, v4, 0x88be9e, arg2, arg3);
    r20 = hook_or_fn_0x33eb38(v4, r19, arg2, arg3);
    goto label_0x33c874;
    if (r19 != 2) goto label_0x33c8bc;
    r21 = DYCallSDK(objc_begin_catch, r20, r19, arg2, arg3);
    r22 = DYCallSDK(objc_end_catch, r21, r19, arg2, arg3);

label_0x33c860: ;
    r23 = hook_or_fn_0x19213c(@"红包静默 / BDX静默挂载", 0);
    r24 = DYMsg(r19, @selector(cancel));

label_0x33c874: ;

label_0x33c878: ;
    g_data_0x88b750 = v8;
    return arg0;

label_0x33c8bc: ;
    r25 = DYCallSDK(objc_begin_catch);
    g_data_0x88b750 = v8;
    r26 = DYCallSDK(objc_exception_rethrow, r25);
    r27 = DYCallSDK(objc_end_catch, r26);
    r28 = __Unwind_Resume(r26);
    r29 = DYCallSDK(objc_terminate, r28);
    return (DYVal)DYVal();
}

// [0x33c8dc..0x33c9d8]
DYVal hook_or_fn_0x33c8dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x336af8(arg0, @"config", arg2, arg3);
    r2 = hook_or_fn_0x336af8(arg0, @"context", arg2, arg3);
    r3 = hook_or_fn_0x33dd90(arg0, r1, r2, 0);
    if (!r3) goto label_0x33c98c;
    r4 = hook_or_fn_0x33b850(r3, r1, r2, 0);
    if (!r4) goto label_0x33c998;
    g_data_0x88ecf0 = r3;
    return (g_data_0x88ed18)(arg0, arg1, r2, 0);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    goto label_0x33c998;

label_0x33c98c: ;
    return (g_data_0x88ed18)(arg0, arg1);
    return arg0;
    r5 = DYCallSDK(objc_begin_catch, arg0, arg1);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    r6 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0, arg1);
    r7 = DYCallSDK(objc_end_catch, r6, arg1);
    r8 = __Unwind_Resume(r6, arg1);
    r9 = DYCallSDK(objc_terminate, r8, arg1);

label_0x33c998: ;
    return (DYVal)DYVal();
}

// [0x33c9d8..0x33cb2c]
DYVal hook_or_fn_0x33c9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9d, arg2, arg3);
    if (!r1) goto label_0x33cac0;
    r2 = DYMsg(r1, @selector(manual));
    if (!r2) goto label_0x33cae4;
    r3 = DYMsg(r1, @selector(businessOpen));
    r4 = DYMsg(r3, @selector(manual));
    if (r4 != r1) goto label_0x33ca68;
    r5 = DYMsg(r3, @selector(setClosed:), 1);
    r6 = DYMsg(r3, @selector(setNativeResult:), 0);
    r7 = DYMsg(r3, @selector(setManualController:), 0);
    r8 = hook_or_fn_0x33edf8(r1, &local_0x0, 0, arg3);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be9f, 0, 1);
    goto label_0x33cb10;

label_0x33cac0: ;
    return (g_data_0x88ecf8)(arg0, arg1, arg2, arg3);
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be9f, 0, 1);
    goto label_0x33cb10;

label_0x33cae4: ;
    r11 = DYMsg(r1, @selector(session));
    r12 = DYMsg(r11, @selector(cancel));
    if (!arg3) goto label_0x33cb10;
    r13 = hook_or_fn_0x33bd2c(arg3);
    if (!r13) goto label_0x33cb10;
    return (arg3[0x10])(arg3);
    return arg0;

label_0x33ca68: ;
label_0x33cb10: ;
    return (DYVal)DYVal();
}

// [0x33cb2c..0x33ce04] // Refs: NSThread
DYVal hook_or_fn_0x33cb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v0, v5, v6, v8;
    r1 = hook_or_fn_0x33d9fc(arg2, 0, arg3, arg3);
    r2 = hook_or_fn_0x33dc40(arg3, 0, r1, arg3);
    return (g_data_0x88b750)(0x88b750, 0, r1, arg3);
    g_data_0x88b750 = r2;
    r3 = hook_or_fn_0x33dd90(arg3, 0, v5, arg2);
    if (!r3) goto label_0x33ccc8;
    r4 = hook_or_fn_0x19213c(@"红包静默 / Annie展示归属", 1, v5, arg2);
    r5 = hook_or_fn_0x33bd34(arg3, r3, v5, arg2);
    r6 = DYMsg(r3, @selector(manual));
    if (!r6) goto label_0x33cc84;
    r7 = hook_or_fn_0x33b850(r3, r3, v5, arg2);
    if (!r7) goto label_0x33cc84;
    g_data_0x88ecf0 = r3;
    r8 = hook_or_fn_0x33ea80(arg3, v6, v5, arg2);
    return (g_data_0x88ed20)(arg0, v6, arg2, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    r9 = DYCallSDK(objc_getAssociatedObject, arg3, 0x88be9e, arg2, arg3);
    r10 = hook_or_fn_0x33eb38(arg3, r9, arg2, arg3);
    goto label_0x33cd90;

label_0x33cc84: ;
    r11 = DYMsg(r3, @selector(session));
    r12 = DYMsg(r3, @selector(retired));
    if ((r12 & 1)) goto label_0x33cd7c;
    r13 = DYMsg(r11, @selector(attach:router:schema:context:completion:), arg3, arg0, arg2, v5, v6);
    if (!r13) goto label_0x33cd7c;
    r14 = hook_or_fn_0x19213c(@"红包静默 / Annie静默挂载", 1, arg3, arg0);
    goto label_0x33cd90;

label_0x33ccc8: ;
    r15 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (((g_data_0x88ece8 == 0) ? DYVal(0 ) : DYVal(r15)) != 1) goto label_0x33ccec;
    r16 = hook_or_fn_0x19213c(@"红包静默 / Annie展示归属", 0);

label_0x33ccec: ;
    r17 = hook_or_fn_0x33ea80(arg3, v6);
    return (g_data_0x88ed20)(arg0, v6, arg2, arg3);
    r18 = DYCallSDK(objc_getAssociatedObject, arg3, 0x88be9e, arg2, arg3);
    r19 = hook_or_fn_0x33eb38(arg3, r18, arg2, arg3);
    goto label_0x33cd90;
    r20 = DYCallSDK(objc_begin_catch, r19, r18, arg2, arg3);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    r21 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0, r18, arg2, arg3);
    goto label_0x33cdf0;
    r22 = DYCallSDK(objc_end_catch, r21, r18, arg2, arg3);
    goto label_0x33cde0;
    r23 = DYCallSDK(objc_terminate, r22, r18, arg2, arg3);
    if (r18 != 2) goto label_0x33cde0;
    r24 = DYCallSDK(objc_begin_catch, r23, r18, arg2, arg3);
    r25 = DYCallSDK(objc_end_catch, r24, r18, arg2, arg3);

label_0x33cd7c: ;
    r26 = hook_or_fn_0x19213c(@"红包静默 / Annie静默挂载", 0);
    r27 = DYMsg(r18, @selector(cancel));
    g_data_0x88b750 = v8;
    return g_data_0x88ecf0;
    r28 = DYCallSDK(objc_begin_catch, g_data_0x88ecf0, 0);
    g_data_0x88b750 = v8;
    r29 = DYCallSDK(objc_exception_rethrow, r28, 0);

label_0x33cdf0: ;
    r30 = DYCallSDK(objc_end_catch);
    r31 = __Unwind_Resume(v0);
    r32 = DYCallSDK(objc_terminate, r31);

label_0x33cd90: ;
label_0x33cde0: ;
    return (DYVal)DYVal();
}

// [0x33ce04..0x33d460] // Refs: DY778REQuietTicket
DYVal hook_or_fn_0x33ce04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    DYVal v0, v30;
    r1 = hook_or_fn_0x336af8(arg2, @"schema", arg2, v30);
    r2 = hook_or_fn_0x33dd90(0, arg2, 0, r1);
    if (!r2) goto label_0x33cf88;

label_0x33ce58: ;
    r3 = hook_or_fn_0x33d9fc(0, arg2, 0);
    r4 = hook_or_fn_0x33dc40(0, arg2, r3);
    return (g_data_0x88b750)(0x88b750, arg2, r3);
    g_data_0x88b750 = r4;
    r5 = hook_or_fn_0x336af8(arg2, @"schema", r3);
    r6 = hook_or_fn_0x33dd90(0, arg2, 0, r5);
    if (!r6) goto label_0x33cfe4;
    r7 = hook_or_fn_0x33bd34(arg2, r6, 0, r5);
    r8 = hook_or_fn_0x33b850(r6, r6, 0, r5);
    if (!(r8 & 1)) goto label_0x33d024;
    r9 = DYMsg(r6, @selector(manual));
    if (!(g_data_0x88be9c & 1)) goto label_0x33d034;
    r10 = DYMsg(r6, @selector(manual));
    if ((r10 & 1)) goto label_0x33cf30;
    r11 = DYMsg(r6, @selector(nativeStarted));
    if (!r11) goto label_0x33cf30;
    r12 = hook_or_fn_0x336af8(arg2, @"schema", 0, r5);
    r13 = hook_or_fn_0x33e194(r12, @"schema", 0, r5);
    if (!(r13 & 1)) goto label_0x33d118;

label_0x33cf30: ;
    r14 = hook_or_fn_0x19213c(@"红包静默 / AioLink请求归属", 1);
    g_data_0x88ecf0 = r6;
    r15 = (g_data_0x88ed28)(arg0, arg1, arg2);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    if (0) goto label_0x33d414;
    goto label_0x33d05c;
    r16 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9b, arg2);
    r17 = DYMsg(DYVal(0)[0xb80], @selector(isMainThread));
    if (!r17) goto label_0x33d200;
    r18 = DYMsg(r16, @selector(router));
    if (r18 != arg0) goto label_0x33cfd4;
    r19 = DYMsg(r16, @selector(waiting));
    if (!(r19 & 1)) goto label_0x33d0e0;

label_0x33cfd4: ;
    goto label_0x33d208;

label_0x33cfe4: ;
    r20 = DYMsg(DYVal(0)[0xb80], @selector(isMainThread));
    if (((g_data_0x88ece8 == 0) ? DYVal(0 ) : DYVal(r20)) != 1) goto label_0x33d004;
    r21 = hook_or_fn_0x19213c(@"红包静默 / AioLink请求归属", 0);

label_0x33d004: ;
    r22 = (g_data_0x88ed28)(arg0, r15, arg2);
    goto label_0x33d05c;

label_0x33d024: ;
    r23 = hook_or_fn_0x19213c(@"红包静默 / 过期AioLink请求已拦截", 1);
    goto label_0x33d058;

label_0x33d034: ;
    r24 = hook_or_fn_0x19213c(@"红包静默 / AioLink路由能力", 0);
    r25 = DYMsg(0, @selector(session));
    r26 = DYMsg(r25, @selector(cancel));

label_0x33d058: ;
    r27 = DYMsg(r16, @selector(businessOpen));
    r28 = DYMsg(r16, @selector(manual));
    if (!r28) goto label_0x33d0b0;
    r29 = DYMsg(r27, @selector(manual));
    if (r29 != r16) goto label_0x33d0ac;
    r30 = DYMsg(r27, @selector(waiting));
    if (!(r30 & 1)) goto label_0x33d0c4;
    *r18 = g_data_0x88b750;
    goto label_0x33d2d4;

label_0x33d0c4: ;
    r31 = DYMsg(r27, @selector(closed));
    if ((r31 & 1)) goto label_0x33d0b0;
    r32 = DYMsg(r27, @selector(setNativeResult:), 0);
    goto label_0x33d0b0;

label_0x33d0e0: ;
    r33 = DYMsg(r16, @selector(manual));
    if (!r33) goto label_0x33d108;
    r34 = DYMsg(r16, @selector(invocations));
    if (r34 >= 2) goto label_0x33d130;

label_0x33d108: ;
    goto label_0x33cfdc;

label_0x33d118: ;
    r35 = DYMsg(0, @selector(session));
    r36 = DYMsg(r35, @selector(cancel));
    goto label_0x33d054;
    r37 = hook_or_fn_0x33e9f4(r16, arg2);
    if (!r37) goto label_0x33d200;
    r38 = DYMsg(r16, @selector(invocations));
    r39 = DYMsg(r16, @selector(setInvocations:), (r38 - 1));
    r40 = DYMsg(objc_getClass("DY778REQuietTicket"), @selector(new));
    r41 = DYMsg(r40, @selector(setRetired:), 1);
    r42 = hook_or_fn_0x33bd34(arg2, r40, 1);
    r43 = DYMsg(r16, @selector(manualController));
    r44 = DYMsg(r16, @selector(mounted));
    if (!r44) goto label_0x33d3a8;
    if (!r43) goto label_0x33d3a0;
    r45 = DYMsg(r43, @selector(viewIfLoaded));
    r46 = DYMsg(r45, @selector(window));
    if (!r46) goto label_0x33d1f8;
    r47 = DYMsg(r43, @selector(parentViewController));
    if (r47) goto label_0x33d1e0;
    r48 = DYMsg(r43, @selector(presentingViewController));
    if (!r48) goto label_0x33d380;

label_0x33d1e0: ;
    r49 = DYMsg(r43, @selector(isBeingDismissed));
    if (!(r49 & 1)) goto label_0x33d36c;
    if (!r47) goto label_0x33d384;
    goto label_0x33d3a0;

label_0x33d200: ;
    if (!0) goto label_0x33d228;
    goto label_0x33d2d4;
    r50 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9b);
    r51 = DYMsg(r50, @selector(waiting));
    if (!r51) goto label_0x33d2b0;
    r52 = DYMsg(r50, @selector(router));
    if (r52 == arg0) goto label_0x33d274;

label_0x33d268: ;
    goto label_0x33d2b8;
    r53 = hook_or_fn_0x33e9f4(r50, arg2);
    if (!r53) goto label_0x33d2b0;
    r54 = hook_or_fn_0x33b6b0(r50, arg2);
    r55 = DYMsg(r50, @selector(manual));
    if (!r55) goto label_0x33d2ec;
    goto label_0x33d300;

label_0x33d2b0: ;
    if (!0) goto label_0x33ce58;
    if (0) goto label_0x33ce58;
    return 0;

label_0x33d2ec: ;
    r56 = DYMsg(r50, @selector(ticket));
    r57 = hook_or_fn_0x33b120(r50);
    r58 = hook_or_fn_0x33bd34(arg2, r56);
    if (!0) goto label_0x33d330;
    r59 = hook_or_fn_0x33b850(r56, r56);
    if (!(r59 & 1)) goto label_0x33d330;
    goto label_0x33d26c;
    r60 = DYMsg(r56, @selector(setRetired:), 1);
    r61 = DYMsg(r50, @selector(ticket));
    r62 = DYMsg(r61, @selector(session));
    r63 = DYMsg(r62, @selector(cancel));
    goto label_0x33d268;

label_0x33d36c: ;
    r64 = DYMsg(r56, @selector(isMovingFromParentViewController));
    if (!0) goto label_0x33d388;
    goto label_0x33d38c;

label_0x33d380: ;
    if (!(1 & 1)) goto label_0x33d3a8;
    r65 = DYMsg(r61, @selector(setClosed:), 1);

label_0x33d3a8: ;
    r66 = hook_or_fn_0x33b6b0(r61);
    if (!r66) goto label_0x33d3e0;
    r67 = DYMsg(r61, @selector(manual));
    r68 = hook_or_fn_0x33b850(r67);
    if (!r68) goto label_0x33d3e8;
    r69 = DYMsg(r61, @selector(closed));
    if (!(r69 & 1)) goto label_0x33d3f0;

label_0x33d3e0: ;
    goto label_0x33d40c;

label_0x33d3e8: ;
    goto label_0x33d408;

label_0x33d3f0: ;
    r70 = DYMsg(r61, @selector(nativeResult));

label_0x33d40c: ;
    goto label_0x33d110;

label_0x33d414: ;
    r71 = DYCallSDK(objc_exception_rethrow);
    goto label_0x33d44c;
    r72 = DYCallSDK(objc_end_catch, r71);
    goto label_0x33d440;
    r73 = DYCallSDK(objc_terminate, r72);
    r74 = DYCallSDK(objc_begin_catch, r73);
    goto label_0x33cf6c;
    goto label_0x33d43c;

label_0x33d43c: ;
    r75 = DYCallSDK(objc_begin_catch, v0);
    *r50 = 1;
    r76 = DYCallSDK(objc_exception_rethrow, r75);

label_0x33d44c: ;
    r77 = DYCallSDK(objc_end_catch);
    r78 = __Unwind_Resume(v0);
    r79 = DYCallSDK(objc_terminate, r78);

label_0x33cf6c: ;
label_0x33cf88: ;
label_0x33cfdc: ;
label_0x33d054: ;
label_0x33d05c: ;
label_0x33d0ac: ;
label_0x33d0b0: ;
label_0x33d110: ;
label_0x33d130: ;
label_0x33d1f8: ;
label_0x33d208: ;
label_0x33d228: ;
label_0x33d26c: ;
label_0x33d274: ;
label_0x33d2b8: ;
label_0x33d2d4: ;
label_0x33d300: ;
label_0x33d330: ;
label_0x33d384: ;
label_0x33d388: ;
label_0x33d38c: ;
label_0x33d3a0: ;
label_0x33d408: ;
label_0x33d440: ;
    return (DYVal)DYVal();
}

// [0x33d460..0x33d75c]
DYVal hook_or_fn_0x33d460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60;
    DYVal w1;
    r1 = hook_or_fn_0x33d9fc(0, arg2, 0, arg3);
    r2 = hook_or_fn_0x33dc40(0, arg2, r1, arg3);
    return (g_data_0x88b750)(0x88b750, arg2, r1, arg3);
    g_data_0x88b750 = r2;
    r3 = hook_or_fn_0x33dd90(0, arg2, 0, 0);
    if (!r3) goto label_0x33d5e0;
    r4 = hook_or_fn_0x33bd34(arg2, r3, 0, 0);
    r5 = hook_or_fn_0x33b850(r3, r3, 0, 0);
    if (!(r5 & 1)) goto label_0x33d678;
    if (!arg3) goto label_0x33d688;
    r6 = hook_or_fn_0x33bd84(arg3, 3, 0, 0);
    if (!(r6 & 1)) goto label_0x33d688;
    r7 = hook_or_fn_0x19213c(@"红包静默 / 重定向票据捕获", 1, 0, 0);
    r8 = DYMsg(arg3, @selector(copy));
    r9 = DYMsg(&local_0x20, @selector(copy));
    r10 = (g_data_0x88ed30)(arg0, arg1, arg2, r9);
    r11 = __Block_object_dispose(&local_0x60, 8, arg2, r9);
    goto label_0x33d6d8;

label_0x33d5e0: ;
    if (!arg3) goto label_0x33d694;
    if (!g_data_0x88b750) goto label_0x33d694;
    r12 = hook_or_fn_0x33bd84(arg3, 3);
    if (!(r12 & 1)) goto label_0x33d694;
    r13 = DYMsg(arg3, @selector(copy));
    r14 = DYMsg(&local_0x20, @selector(copy));
    r15 = (g_data_0x88ed30)(arg0, g_data_0x88ed30, arg2, r14);
    goto label_0x33d6d8;

label_0x33d678: ;
    r16 = hook_or_fn_0x19213c(@"红包静默 / 过期重定向已拦截", 1);
    goto label_0x33d6dc;

label_0x33d688: ;
    r17 = DYMsg(r3, @selector(manual));
    if (!r17) goto label_0x33d6a8;

label_0x33d694: ;
    return (g_data_0x88ed30)(arg0, g_data_0x88ed30, arg2, arg3);
    goto label_0x33d6dc;

label_0x33d6a8: ;
    r18 = DYMsg(r3, @selector(nativeStarted));
    r19 = hook_or_fn_0x19213c(@"红包静默 / 重定向回调ABI", 0);
    r20 = DYMsg(r3, @selector(session));
    r21 = DYMsg(r20, @selector(cancel));

label_0x33d6d8: ;
    g_data_0x88b750 = g_data_0x88b750;
    return arg0;
    if (w1 != 2) goto label_0x33d738;
    r22 = DYCallSDK(objc_begin_catch, arg0);
    r23 = DYCallSDK(objc_end_catch, r22);
    goto label_0x33d694;
    r24 = __Block_object_dispose(&local_0x60, 8);
    goto label_0x33d738;
    r25 = DYCallSDK(objc_begin_catch, r24, 8);
    g_data_0x88b750 = g_data_0x88b750;
    r26 = DYCallSDK(objc_exception_rethrow, r25, 8);
    r27 = DYCallSDK(objc_end_catch, r26, 8);
    r28 = __Unwind_Resume(r26, 8);
    r29 = DYCallSDK(objc_terminate, r28, 8);

label_0x33d6dc: ;
label_0x33d738: ;
    return (DYVal)DYVal();
}

// [0x33d75c..0x33d9fc] // Refs: DY778REQuietTicket, NSNumber, NSThread
DYVal hook_or_fn_0x33d75c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x33d970;
    if (!((r1 != 0) ? DYVal(g_data_0x88ecf0 ) : DYVal(0))) goto label_0x33d7a8;
    r3 = DYMsg(g_data_0x88ecf0, @selector(manual));
    if (!r3) goto label_0x33d974;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9b, v30, arg3);
    if (!r4) goto label_0x33d968;
    r5 = DYMsg(r4, @selector(manager));
    if (r5 != arg0) goto label_0x33d968;
    r6 = hook_or_fn_0x33b6b0(r4, 0x88be9b, v30, arg3);
    if (!r6) goto label_0x33d968;
    r7 = DYMsg(r4, @selector(ticket));
    r8 = DYMsg(r7, @selector(session));
    r9 = DYMsg(r8, @selector(cancel));
    r10 = DYMsg(r4, @selector(manual));
    if (!r10) goto label_0x33d83c;
    r11 = DYMsg(r4, @selector(waiting));
    if ((r11 & 1)) goto label_0x33d92c;

label_0x33d83c: ;
    r12 = DYMsg(r4, @selector(waiting));
    if ((r12 & 1)) goto label_0x33d850;
    r13 = DYMsg(r4, @selector(setInvocations:), 0);
    r14 = DYMsg(objc_getClass("DY778REQuietTicket"), @selector(new));
    r15 = DYMsg(r4, @selector(setManual:), r14);
    r16 = DYMsg(r4, @selector(manual));
    r17 = DYMsg(r16, @selector(setManual:), 1);
    r18 = DYMsg(r4, @selector(ticket));
    r19 = DYMsg(r18, @selector(room));
    r20 = DYMsg(r4, @selector(manual));
    r21 = DYMsg(r20, @selector(setRoom:), r19);
    r22 = DYMsg(r4, @selector(validation));
    r23 = DYMsg(r4, @selector(manual));
    r24 = DYMsg(r23, @selector(setManualValidation:), r22);
    r25 = DYMsg(r4, @selector(manual));
    r26 = DYMsg(r25, @selector(setBusinessOpen:), r4);
    r27 = DYMsg(r4, @selector(setNativeResult:), 0);
    r28 = DYMsg(r4, @selector(setManualController:), 0);
    r29 = DYMsg(r4, @selector(setClosed:), 0);
    r30 = DYMsg(r4, @selector(setMounted:), 0);
    r31 = DYMsg(r4, @selector(setWaiting:), 1);
    r32 = DYMsg(r4, @selector(router));
    r33 = DYCallSDK(objc_setAssociatedObject, r32, 0x88be9b, r4, 1);
    r34 = hook_or_fn_0x33b34c(r4, 0x88be9b, r4, 1);
    goto label_0x33d9e8;

label_0x33d970: ;
    if (!((r1 != 0) ? DYVal(g_data_0x88ecf0 ) : DYVal(0))) goto label_0x33d980;

label_0x33d974: ;
    r35 = DYMsg(r23, @selector(manual));
    if (!(r35 & 1)) goto label_0x33d9c0;
    r36 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r36) goto label_0x33d9ac;
    r37 = DYCallSDK(CACurrentMediaTime, r36);
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r39 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be9a, r38, 1);

label_0x33d9ac: ;
    r40 = (g_data_0x88ed38)(arg0, r32);
    goto label_0x33d9ec;

label_0x33d9c0: ;
    r41 = hook_or_fn_0x33b850(r23);
    if (!r41) goto label_0x33d9ec;
    r42 = DYMsg(r23, @selector(session));
    r43 = DYMsg(r42, @selector(openModernWithManager:), arg0);

label_0x33d9e8: ;
    return arg0;

label_0x33d7a8: ;
label_0x33d850: ;
label_0x33d92c: ;
label_0x33d968: ;
label_0x33d980: ;
label_0x33d9ec: ;
    return (DYVal)DYVal();
}

// [0x33d9fc..0x33dc40] // Refs: NSArray, NSNull, NSString, NSURL
DYVal hook_or_fn_0x33d9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x20, local_0x60, local_0xa8;
    DYVal stack_chk_guard, v29, v8;
    if (arg0) goto label_0x33da4c;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33da4c: ;
    if (arg1) goto label_0x33da6c;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33da6c: ;
    if (arg2) goto label_0x33da8c;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x33da8c: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 3);
    if (!arg2) goto label_0x33dbec;
    if (!arg1) goto label_0x33dbf4;

label_0x33dab0: ;
    if (!arg0) goto label_0x33dbfc;

label_0x33dab4: ;
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r5) goto label_0x33dc04;

label_0x33dad4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33dae8;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x33dae8: ;
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if ((r8 & 1)) goto label_0x33dc30;
    r9 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if ((r10 & 1)) goto label_0x33dc30;
    r11 = DYMsg(@[@"schema", @"__origin_annie_schema", @"originURL", @"resolvedURL", @"url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (!r11) goto label_0x33dbb8;

label_0x33db38: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33db50;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"schema", @"__origin_annie_schema", @"originURL", @"resolvedURL", @"url"]);

label_0x33db50: ;
    r13 = hook_or_fn_0x336af8(v8[0], v8[0]);
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if ((r15 & 1)) goto label_0x33dbe0;
    r16 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r13, r16);
    if ((r17 & 1)) goto label_0x33dbe0;
    if ((0 + 1) < r11) goto label_0x33db3c;
    r18 = DYMsg(@[@"schema", @"__origin_annie_schema", @"originURL", @"resolvedURL", @"url"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa8, 16);
    if (r18) goto label_0x33db38;

label_0x33dbb8: ;
    if ((0 + 1) < r5) goto label_0x33dadc;
    r19 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r19) goto label_0x33dad4;
    goto label_0x33dc34;

label_0x33dbe0: ;
    goto label_0x33dc08;
    if (arg1) goto label_0x33dab0;
    if ((0 + 1)) goto label_0x33dab4;
    goto label_0x33dab4;

label_0x33dc04: ;
    if (stack_chk_guard != v8) goto label_0x33dc3c;
    return 0;

label_0x33dc34: ;
    goto label_0x33dc08;

label_0x33dc3c: ;

label_0x33dadc: ;
label_0x33db3c: ;
label_0x33dbec: ;
label_0x33dbf4: ;
label_0x33dbfc: ;
label_0x33dc08: ;
label_0x33dc30: ;
    return (DYVal)DYVal();
}

// [0x33dc40..0x33dd90] // Refs: NSObject, NSThread
DYVal hook_or_fn_0x33dc40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!arg0) goto label_0x33dc78;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9d, arg2, arg3);
    if (r1) goto label_0x33dc94;

label_0x33dc78: ;
    if (!arg1) goto label_0x33dc9c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be9d);
    if (!r2) goto label_0x33dc9c;

label_0x33dc94: ;
    goto label_0x33dcb8;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!((r3 != 0) ? DYVal(g_data_0x88ecf0 ) : DYVal(0))) goto label_0x33dcd4;

label_0x33dcb8: ;
    r4 = DYMsg(((r3 != 0) ? DYVal(g_data_0x88ecf0 ) : DYVal(0)), @selector(manual));
    if (!r4) goto label_0x33dccc;
    r5 = DYMsg(((r3 != 0) ? DYVal(g_data_0x88ecf0 ) : DYVal(0)), @selector(retired));
    if (!(r5 & 1)) goto label_0x33dcd4;

label_0x33dccc: ;
    goto label_0x33dd74;

label_0x33dcd4: ;
    if (!arg0) goto label_0x33dcf0;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9e);
    if (r6) goto label_0x33dd64;

label_0x33dcf0: ;
    if (!arg1) goto label_0x33dd10;
    r7 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be9e);
    goto label_0x33dd14;

label_0x33dd10: ;
    return (g_data_0x88b750)(0x88b750);
    if (!arg1) goto label_0x33dd30;

label_0x33dd30: ;
    if (((0 == 0) ? DYVal(g_data_0x88b750 ) : DYVal(0))) goto label_0x33dd64;
    r8 = DYMsg(((r3 != 0) ? DYVal(g_data_0x88ecf0 ) : DYVal(0)), @selector(manual));
    if ((r8 & 1)) goto label_0x33dd4c;
    r9 = hook_or_fn_0x33e4bc(arg2);
    if (!r9) goto label_0x33dd60;

label_0x33dd4c: ;
    r10 = DYMsg(objc_getClass("NSObject"), @selector(new));
    goto label_0x33dd64;

label_0x33dd60: ;
    r11 = hook_or_fn_0x33e934(arg0, 0);
    r12 = hook_or_fn_0x33e934(arg1, 0);
    return 0;

label_0x33dc9c: ;
label_0x33dd14: ;
label_0x33dd64: ;
label_0x33dd74: ;
    return (DYVal)DYVal();
}

// [0x33dd90..0x33deb4] // Refs: DY778REQuietTicket, NSThread
DYVal hook_or_fn_0x33dd90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    if (!arg0) goto label_0x33ddec;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be9d, arg2, arg3);
    if (!arg1) goto label_0x33ddf4;
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be9d, arg2, arg3);
    goto label_0x33ddf8;

label_0x33ddec: ;
    if (arg1) goto label_0x33ddd0;

label_0x33ddf4: ;

label_0x33ddf8: ;
    if (!0) goto label_0x33de0c;
    if (0 != ((0 == 0) ? DYVal(0 ) : DYVal(0))) goto label_0x33de18;

label_0x33de0c: ;
    if (!0) goto label_0x33de48;
    if (0 == v8) goto label_0x33de48;
    r3 = DYMsg(objc_getClass("DY778REQuietTicket"), @selector(new));
    r4 = DYMsg(r3, @selector(setRetired:), 1);
    return r3;

label_0x33de48: ;
    if (((0 == 0) ? ((0 != 0) ? DYVal(2 ) : DYVal(0)) : (0 + 1)) == 2) goto label_0x33de78;
    if (((0 == 0) ? ((0 != 0) ? DYVal(2 ) : DYVal(0)) : (0 + 1)) != 1) goto label_0x33de84;
    goto label_0x33de24;
    goto label_0x33de24;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r5) goto label_0x33deac;
    if (!arg0) goto label_0x33de24;
    if (!g_data_0x88ecf0) goto label_0x33de24;
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be9d, g_data_0x88ecf0, 1);
    goto label_0x33de24;

label_0x33deac: ;
    goto label_0x33de24;

label_0x33ddd0: ;
label_0x33de18: ;
label_0x33de24: ;
label_0x33de78: ;
label_0x33de84: ;
    return (DYVal)DYVal();
}

// [0x33deb4..0x33df2c]
DYVal hook_or_fn_0x33deb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x88b750)(0x88b750, arg1, arg2, arg3);
    g_data_0x88b750 = g_data_0x88b750;
    return (g_data_0x88b760)(0x88b750, arg1, arg2, arg3);
    g_data_0x88b750 = g_data_0x88b750;
    return arg1;
    r1 = DYCallSDK(objc_begin_catch, arg1, arg1, arg2, arg3);
    g_data_0x88b750 = g_data_0x88b750;
    r2 = DYCallSDK(objc_exception_rethrow, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg2, arg3);
    r4 = __Unwind_Resume(r2, arg1, arg2, arg3);
    r5 = DYCallSDK(objc_terminate, r4, arg1, arg2, arg3);
    return (DYVal)DYVal();
}

// [0x33df2c..0x33e004] // Refs: NSThread
DYVal hook_or_fn_0x33df2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x33dfc8;
    return (DYVal(&local_0x8[0x10]))(&local_0x8, arg1, arg2, arg3);
    goto label_0x33dfd4;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;

label_0x33dfc8: ;
label_0x33dfd4: ;
    return (DYVal)DYVal();
}

// [0x33e004..0x33e164]
DYVal hook_or_fn_0x33e004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0, w1;
    r1 = hook_or_fn_0x33b850(arg0[0x20], arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x33e0c0;
    r2 = DYMsg(arg0[0x20], @selector(manual));
    if ((r2 & 1)) goto label_0x33e064;
    r3 = DYMsg(arg0[0x20], @selector(nativeStarted));
    if (!r3) goto label_0x33e064;
    if ((arg0[0x50][0x8][0x18] & 1)) goto label_0x33e0b8;
    *(arg0[0x50][0x8] + 0x18) = 1;
    if (arg0[0x28]) goto label_0x33e0d4;
    r4 = hook_or_fn_0x33e194(arg0[0x30], arg1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x33e0d4;

label_0x33e064: ;
    r5 = hook_or_fn_0x19213c(@"红包静默 / 重定向回调恢复", 1);
    g_data_0x88ecf0 = arg0[0x20];
    return (g_data_0x88b750)(0x88b750, 1);
    g_data_0x88b750 = g_data_0x88b750;
    r6 = (arg0[0x48][0x10])(arg0[0x48], 1);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    g_data_0x88b750 = g_data_0x88b750;

label_0x33e0b8: ;
    return v0;

label_0x33e0c0: ;
    return hook_or_fn_0x19213c(@"红包静默 / 过期重定向回调已拦截", 1);

label_0x33e0d4: ;
    r7 = DYMsg(arg0[0x20], @selector(session));
    r8 = DYMsg(r7, @selector(cancel));
    return r7;
    if (w1 != 2) goto label_0x33e13c;
    r9 = DYCallSDK(objc_begin_catch, r7);
    r10 = hook_or_fn_0x19213c(@"红包静默 / 重定向回调执行", 0);
    r11 = DYMsg(r7[0x20], @selector(session));
    r12 = DYMsg(r11, @selector(cancel));
    r13 = DYCallSDK(objc_end_catch, r9, 0);
    goto label_0x33e0b0;
    r14 = DYCallSDK(objc_end_catch, r13, 0);
    r15 = DYCallSDK(objc_begin_catch, r13, 0);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    g_data_0x88b750 = g_data_0x88b750;
    r16 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0, 0);
    r17 = DYCallSDK(objc_end_catch, r16, 0);
    r18 = __Unwind_Resume(r16, 0);
    r19 = DYCallSDK(objc_terminate, r18, 0);

label_0x33e0b0: ;
label_0x33e13c: ;
    return (DYVal)DYVal();
}

// [0x33e164..0x33e194]
DYVal hook_or_fn_0x33e164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    return __Block_object_assign((arg0 + 0x50), arg1[0x50], 8, arg3);
}

// [0x33e194..0x33e4bc] // Refs: NSString, NSURLComponents
DYVal hook_or_fn_0x33e194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x33e1dc;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x33e1e8;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 <= 0x8000) goto label_0x33e1f4;
    goto label_0x33e490;

label_0x33e1dc: ;
    goto label_0x33e490;

label_0x33e1e8: ;
    goto label_0x33e490;

label_0x33e1f4: ;
    r5 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), arg0);
    r6 = DYMsg(r5, @selector(scheme));
    r7 = DYMsg(r6, @selector(isEqual:), @"sslocal");
    if (!r7) goto label_0x33e37c;
    r8 = DYMsg(r5, @selector(host));
    r9 = DYMsg(@[@"webcast_lynxview", @"lynxview_popup"], @selector(containsObject:), r8);
    if (!r9) goto label_0x33e388;
    r10 = DYMsg(r5, @selector(queryItems));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r11) goto label_0x33e394;

label_0x33e284: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33e294;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(name));
    r14 = DYMsg(r13, @selector(isEqual:), @"type");
    if (!r14) goto label_0x33e2e8;
    if (0) goto label_0x33e3f8;
    r15 = DYMsg((*DYVal(v8))[0], @selector(value));

label_0x33e2e8: ;
    r16 = DYMsg((*DYVal(v8))[0], @selector(name));
    r17 = DYMsg(r16, @selector(isEqual:), @"url");
    if (!r17) goto label_0x33e334;
    if (0) goto label_0x33e3f0;
    r18 = DYMsg((*DYVal(v8))[0], @selector(value));

label_0x33e334: ;
    r19 = DYMsg((*DYVal(v8))[0], @selector(name));
    r20 = DYMsg(r19, @selector(isEqual:), @"__webcast_host");
    if ((r20 & 1)) goto label_0x33e3e4;
    if ((0 + 1) < r11) goto label_0x33e288;
    r21 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r21) goto label_0x33e284;
    goto label_0x33e398;

label_0x33e37c: ;
    goto label_0x33e48c;

label_0x33e388: ;
    goto label_0x33e48c;
    r22 = DYMsg(r5, @selector(host));
    r23 = DYMsg(r22, @selector(isEqual:), @"webcast_lynxview");
    if (r23) goto label_0x33e3c4;
    if (!0) goto label_0x33e400;

label_0x33e3c4: ;
    r24 = DYMsg(0, @selector(isEqual:), @"popup");
    if ((r24 & 1)) goto label_0x33e404;
    goto label_0x33e484;

label_0x33e3e4: ;
    goto label_0x33e3f8;

label_0x33e3f0: ;

label_0x33e3f8: ;
    goto label_0x33e480;
    r25 = DYMsg(0, @selector(length));
    if (!r25) goto label_0x33e428;
    r26 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), 0);
    goto label_0x33e42c;

label_0x33e428: ;

label_0x33e42c: ;
    r27 = DYMsg(0, @selector(scheme));
    r28 = DYMsg(@[@"https", @"http"], @selector(containsObject:), r27);
    if (!r28) goto label_0x33e47c;
    r29 = DYMsg(0, @selector(host));
    r30 = DYMsg(r29, @selector(length));
    if (stack_chk_guard != v8) goto label_0x33e4b8;
    return (((r30 == 0) ? DYVal(@"popup-page-unsupported" ) : DYVal(0)) == 0);

label_0x33e4b8: ;

label_0x33e288: ;
label_0x33e294: ;
label_0x33e394: ;
label_0x33e398: ;
label_0x33e400: ;
label_0x33e404: ;
label_0x33e47c: ;
label_0x33e480: ;
label_0x33e484: ;
label_0x33e48c: ;
label_0x33e490: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778REQuietSession

@implementation DY778REQuietSession

// [0x339530..0x339638]
+ (id)beginWithHost:(id)host room:(id)room valid:(id /* block */)valid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x339618;
    if (!(g_data_0x88be99 & 1)) goto label_0x339618;
    r2 = DYMsg(host, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x33960c;
    r4 = DYMsg(room, @selector(length));
    if (!r4) goto label_0x33960c;
    if (!valid) goto label_0x33960c;
    r5 = (valid[0x10])(valid, v30, host, room);
    if (!r5) goto label_0x339630;
    r6 = DYMsg(g_data_0x88ece8, @selector(session));
    r7 = DYMsg(r6, @selector(cancel));
    r8 = DYMsg(self, @selector(new));
    r9 = DYMsg(r8, @selector(setHost:), host);
    r10 = DYMsg(r8, @selector(setValidation:), valid);
    r11 = DYMsg(objc_getClass("DY778REQuietTicket"), @selector(new));
    r12 = DYMsg(r11, @selector(setSession:), r8);
    r13 = DYMsg(r11, @selector(setRoom:), room);
    r14 = DYMsg(r8, @selector(setTicket:), r11);
    g_data_0x88ece8 = r11;
    goto label_0x339614;
    return 0;

label_0x339630: ;
    goto label_0x339618;

label_0x33960c: ;
label_0x339614: ;
label_0x339618: ;
    return (id)DYVal();
}

// [0x339638..0x3396fc]
- (BOOL)valid {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x3396bc;
    if ((self[0x8] & 1)) goto label_0x3396bc;
    r2 = DYMsg(self[0x40], @selector(retired));
    if ((r2 & 1)) goto label_0x3396bc;
    if (!self[0x38]) goto label_0x3396bc;
    return (self[0x38][0x10])(self[0x38], _cmd);
    if (!self[0x38]) goto label_0x3396bc;
    r3 = DYMsg(*(self + 0x30), @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x3396cc;
    r5 = DYMsg(*(self + 0x30), @selector(isBeingDismissed));
    if (!(r5 & 1)) goto label_0x3396d4;
    goto label_0x3396e8;

label_0x3396bc: ;

label_0x3396c0: ;
    return 0;

label_0x3396cc: ;
    goto label_0x3396ec;
    r6 = DYMsg(*(0 + 0x30), @selector(isMovingFromParentViewController));
    goto label_0x3396c0;

label_0x3396d4: ;
label_0x3396e8: ;
label_0x3396ec: ;
    return (BOOL)DYVal();
}

// [0x3396fc..0x339704]
- (id)rootView {
    return self->_rootView;
}

// [0x339704..0x3397b4]
- (void)perform:(id /* block */)perform {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = DYMsg(self, @selector(valid));
    if (!perform) goto label_0x339758;
    if (!r1) goto label_0x339758;
    g_data_0x88ecf0 = self[0x40];
    (perform[0x10])(perform, _cmd, perform);
    return;
    g_data_0x88ecf0 = g_data_0x88ecf0;

label_0x339758: ;
    return;
    if (w1 != 2) goto label_0x339790;
    r2 = DYCallSDK(objc_begin_catch, perform);
    r3 = DYMsg(self, @selector(cancel));
    r4 = DYCallSDK(objc_end_catch, r2);
    goto label_0x339754;
    r5 = DYCallSDK(objc_end_catch, r4);
    r6 = DYCallSDK(objc_begin_catch, r4);
    g_data_0x88ecf0 = g_data_0x88ecf0;
    r7 = DYCallSDK(objc_exception_rethrow, g_data_0x88ecf0);
    r8 = DYCallSDK(objc_end_catch, r7);
    r9 = __Unwind_Resume(r7);
    r10 = DYCallSDK(objc_terminate, r9);

label_0x339754: ;
label_0x339790: ;
    return;
}

// [0x3397b4..0x339e5c]
- (BOOL)openModernWithManager:(id)manager {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x38, local_0x80, local_0xa0, local_0xe8;
    DYVal stack_chk_guard, v0, v1, v8;
    r1 = DYMsg(self, @selector(ticket));
    r2 = DYMsg(self, @selector(valid));
    if (!(r2 & 1)) goto label_0x339820;
    r3 = DYMsg(self, @selector(ticket));
    r4 = DYMsg(r3, @selector(nativeStarted));
    if (!(r4 & 1)) goto label_0x339830;

label_0x339818: ;
    goto label_0x339b90;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r5) goto label_0x339b8c;
    r6 = DYMsg(self, @selector(cancel));
    goto label_0x339b8c;

label_0x339830: ;
    r7 = DYMsg(self, @selector(ticket));
    r8 = DYMsg(r7, @selector(setNativeStarted:), 1);
    r9 = hook_or_fn_0x33be98(r7, 1);
    if (!r9) goto label_0x339b7c;
    r10 = DYCallSDK(objc_opt_isKindOfClass, manager, DYCallSDK(NSClassFromString, @"IESLiveLuckyBoxServiceManager"), 1);
    if (!(r10 & 1)) goto label_0x339b7c;
    r11 = hook_or_fn_0x33b9dc(manager, @"roomModel", r1);
    r12 = hook_or_fn_0x33ba80(r11, r1, r1);
    if (!r12) goto label_0x339b78;
    r13 = hook_or_fn_0x33b9dc(DYCallSDK(NSClassFromString, @"AWEUserService"), @"sharedService", r1);
    r14 = hook_or_fn_0x33bee0(r13, @"isLogin", r1);
    if (!(r14 & 1)) goto label_0x339b70;
    r15 = hook_or_fn_0x33bee0(r11, @"isAnchor", r1);
    if ((r15 & 1)) goto label_0x339910;
    r16 = hook_or_fn_0x33b9dc(r12, @"owner", r1);
    r17 = hook_or_fn_0x33bee0(r16, @"isContentAuthorizedToOppositeClient", r1);
    if (!(r17 & 1)) goto label_0x339b70;

label_0x339910: ;
    r18 = hook_or_fn_0x33bf7c(manager, @"IESLiveAioLinkLuckyBoxRouterService", r1);
    r19 = DYCallSDK(NSSelectorFromString, @"openHybridFromNative:currentMethod:completion:", @"IESLiveAioLinkLuckyBoxRouterService", r1);
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, DYCallSDK(NSClassFromString, @"IESLiveAioLinkRouterServiceHandler"), r1);
    if (!(r20 & 1)) goto label_0x339b6c;
    r21 = DYCallSDK(object_getClass, r18, DYCallSDK(NSClassFromString, @"IESLiveAioLinkRouterServiceHandler"), r1);
    r22 = hook_or_fn_0x33b034(r21, r19, "v", "@@@");
    if (!(r22 & 1)) goto label_0x339b6c;
    r23 = hook_or_fn_0x33b9dc(r18, @"config", r1, "@@@");
    if (!r23) goto label_0x339bc4;
    r24 = hook_or_fn_0x33b9dc(r23, @"protocolName", r1, "@@@");
    r25 = DYMsg(r24, @selector(isEqual:), @"webcast.revenue.biz.luckyBox.LuckyBoxRouterService");
    if (!r25) goto label_0x339bc4;
    r26 = hook_or_fn_0x33b9dc(r23, @"methodList", r1, "@@@");
    r27 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, r1, "@@@");
    if (!(r28 & 1)) goto label_0x339bcc;
    r29 = DYMsg(r26, @selector(count));
    if (r29 >= 0x81) goto label_0x339bcc;
    r30 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe8, 16);
    if (!r30) goto label_0x339bd8;

label_0x339a3c: ;

label_0x339a40: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x339a50;
    r31 = DYCallSDK(objc_enumerationMutation, r26);

label_0x339a50: ;
    r32 = hook_or_fn_0x33b9dc(v8[0], @"selectorName", r1);
    r33 = DYMsg(r32, @selector(isEqual:), @"openGrabLuckyBoxView");
    if (!(r33 & 1)) goto label_0x339a9c;
    if (v8) goto label_0x339bdc;

label_0x339a9c: ;
    if ((0 + 1) < v8) goto label_0x339a40;
    r34 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0xe8, 16);
    if (r34) goto label_0x339a3c;
    if (!v8[0]) goto label_0x339bcc;
    r35 = hook_or_fn_0x33b9dc(v8[0], @"methodName", r1, &local_0xe8);
    r36 = DYMsg(r35, @selector(isEqual:), @"OpenGrabLuckyBoxView");
    if (!r36) goto label_0x339b64;
    r37 = hook_or_fn_0x33b9dc(v8[0], @"protocolName", r1, &local_0xe8);
    r38 = DYMsg(r37, @selector(isEqual:), @"IESLiveAioLinkLuckyBoxRouterService");
    if (!r38) goto label_0x339c18;
    r39 = hook_or_fn_0x33b9dc(v8[0], @"paramsNames", r1, &local_0xe8);
    r40 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40, r1, &local_0xe8);
    if (!(r41 & 1)) goto label_0x339b64;
    r42 = DYMsg(r39, @selector(count));
    if (!r42) goto label_0x339c24;

label_0x339b64: ;
    goto label_0x339be4;

label_0x339b7c: ;
    r43 = hook_or_fn_0x19213c(@"红包静默 / 原生独立路由不可用", 0);
    r44 = DYMsg(self, @selector(cancel));

label_0x339b8c: ;
    if (stack_chk_guard != v8) goto label_0x339c20;
    return 0;

label_0x339bc4: ;
    goto label_0x339bf4;

label_0x339bcc: ;
    goto label_0x339bec;

label_0x339bd8: ;

label_0x339bdc: ;

label_0x339be8: ;

label_0x339bec: ;
    if (3 == 3) goto label_0x339b7c;
    if (3) goto label_0x339818;
    goto label_0x339b7c;

label_0x339c18: ;
    goto label_0x339be8;

label_0x339c20: ;

label_0x339c24: ;
    r45 = hook_or_fn_0x33b9dc(0, @"fallBackURL", r1);
    r46 = DYMsg(objc_getClass("NSString"), @selector(class));
    r47 = DYCallSDK(objc_opt_isKindOfClass, r45, r46, r1);
    if (!(r47 & 1)) goto label_0x339d9c;
    r48 = DYMsg(r45, @selector(length));
    if (!r48) goto label_0x339d9c;
    r49 = DYMsg(r45, @selector(length));
    if (r49 > 0x8000) goto label_0x339d9c;
    r50 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r45);
    r51 = DYMsg(r50, @selector(scheme));
    r52 = DYMsg(r51, @selector(isEqual:), @"sslocal");
    if (!r52) goto label_0x339da8;
    r53 = DYMsg(r50, @selector(host));
    r54 = DYMsg(r53, @selector(length));
    if (((r54 == 0) & 1)) goto label_0x339ddc;
    r55 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r56 = DYMsg(self, @selector(ticket));
    r57 = hook_or_fn_0x33bd34(r55, r56, @"sslocal");
    r58 = DYMsg(self, @selector(perform:), &local_0x38);
    if (r19[0x18] != 1) goto label_0x339db0;
    r59 = DYMsg(self, @selector(valid));
    if (!(r59 & 1)) goto label_0x339db0;
    goto label_0x339db4;

label_0x339d9c: ;
    goto label_0x339be4;

label_0x339da8: ;
    goto label_0x339dd0;

label_0x339db0: ;

label_0x339db4: ;
    r60 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x339da0;

label_0x339ddc: ;
    goto label_0x339dd4;
    r61 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x339e40;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;
    goto label_0x339e38;

label_0x339e38: ;

label_0x339e40: ;
    if (v1 != 1) goto label_0x339e58;
    r62 = DYCallSDK(objc_begin_catch, v0);
    r63 = DYCallSDK(objc_end_catch, r62);
    goto label_0x339b7c;
    r64 = __Unwind_Resume(r63);

label_0x339820: ;
label_0x339b6c: ;
label_0x339b70: ;
label_0x339b78: ;
label_0x339b90: ;
label_0x339be4: ;
label_0x339bf4: ;
label_0x339da0: ;
label_0x339dd0: ;
label_0x339dd4: ;
label_0x339e58: ;
    return (BOOL)DYVal();
}

// [0x339e5c..0x33a6c0]
- (BOOL)openModernWithManager:(id)manager models:(id)models remaining:(id)remaining {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8, w1;
    r1 = DYMsg(self, @selector(ticket));
    r2 = DYMsg(self, @selector(valid));
    if (!(r2 & 1)) goto label_0x339ec0;
    r3 = DYMsg(r1, @selector(nativeStarted));
    if (!(r3 & 1)) goto label_0x339ec8;
    goto label_0x33a62c;
    r4 = DYMsg(self, @selector(cancel));
    goto label_0x33a628;
    r5 = DYMsg(r1, @selector(setNativeStarted:), 1);
    r6 = hook_or_fn_0x33be98(r5, v30, 1, models);
    if (!r6) goto label_0x33a624;
    r7 = DYCallSDK(objc_opt_isKindOfClass, manager, DYCallSDK(NSClassFromString, @"IESLiveLuckyBoxServiceManager"), 1, models);
    if (!(r7 & 1)) goto label_0x33a624;
    r8 = hook_or_fn_0x33b9dc(manager, @"roomModel", r1, models);
    r9 = hook_or_fn_0x33ba80(r8, r1, r1, models);
    if (!r9) goto label_0x33a020;
    r10 = hook_or_fn_0x33b9dc(DYCallSDK(NSClassFromString, @"AWEUserService"), @"sharedService", r1, models);
    r11 = hook_or_fn_0x33bee0(r10, @"isLogin", r1, models);
    if (!(r11 & 1)) goto label_0x33a028;
    r12 = hook_or_fn_0x336af8(r9, @"owner", r1, models);
    r13 = DYCallSDK(NSSelectorFromString, @"enableWithProtocolName:", @"owner", r1, models);
    r14 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, @"NacosABManager"), @"owner", r1, models);
    r15 = hook_or_fn_0x33b034(r14, r13, "Bc", "@");
    if (!r15) goto label_0x33a030;
    r16 = DYMsg(DYCallSDK(NSClassFromString, @"NacosABManager"), @selector(methodForSelector:), r13);
    r17 = (r16)(DYCallSDK(NSClassFromString, @"NacosABManager"), r13, @"IESLiveSettings", "@");
    if (!r17) goto label_0x33a030;
    r18 = DYCallSDK(NSSelectorFromString, @"settings", r13, @"IESLiveSettings", "@");
    r19 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, @"Nacos"), r13, @"IESLiveSettings", "@");
    r20 = hook_or_fn_0x33b034(r19, r18, "@#", "");
    if (!r20) goto label_0x33a4d0;
    r21 = DYMsg(DYCallSDK(NSClassFromString, @"Nacos"), @selector(methodForSelector:), r18);
    r22 = (r21)(DYCallSDK(NSClassFromString, @"Nacos"), r18, r21, "");
    goto label_0x33a0ec;

label_0x33a020: ;
    goto label_0x33a618;

label_0x33a028: ;
    goto label_0x33a614;
    r23 = hook_or_fn_0x33b9dc(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), @"shared", r1);
    r24 = hook_or_fn_0x33b9dc(r23, @"appDI", r1);
    r25 = DYCallSDK(NSProtocolFromString, @"IESLiveSettings", @"appDI", r1);
    r26 = DYCallSDK(NSSelectorFromString, @"objectWithProtocol:protocolName:", @"appDI", r1);
    if (!r25) goto label_0x33a0dc;
    r27 = DYCallSDK(object_getClass, r24, @"appDI", r1);
    r28 = hook_or_fn_0x33b034(r27, r26, "@", "@@");
    if (!r28) goto label_0x33a0dc;
    r29 = DYMsg(r24, @selector(methodForSelector:), r26);
    r30 = (r29)(r24, r26, r25, @"IESLiveSettings");
    goto label_0x33a0e0;

label_0x33a0dc: ;
    r31 = hook_or_fn_0x33bee0(r8, @"isAnchor", r1);
    if (!(r31 & 1)) goto label_0x33a3f4;

label_0x33a12c: ;
    r32 = hook_or_fn_0x191df0();
    r33 = hook_or_fn_0x33b8fc(r32);
    r34 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r35 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, models, r35);
    if (!(r36 & 1)) goto label_0x33a1f8;
    r37 = DYMsg(models, @selector(count));
    if (r37 > 10) goto label_0x33a1f8;
    r38 = DYMsg(models, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r38) goto label_0x33a1f4;

label_0x33a19c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x33a1ac;
    r39 = DYCallSDK(objc_enumerationMutation, models);
    r40 = hook_or_fn_0x336be0((*DYVal(v8))[0]);
    if (!r40) goto label_0x33a4d8;
    r41 = DYMsg(r34, @selector(containsObject:), r40);
    if ((r41 & 1)) goto label_0x33a4d8;
    r42 = DYMsg(r34, @selector(addObject:), r40);
    if ((0 + 1) < r38) goto label_0x33a1a0;
    r43 = DYMsg(models, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r43) goto label_0x33a19c;

label_0x33a1f8: ;
    if (!r33) goto label_0x33a4c0;
    r44 = DYMsg(r34, @selector(count));
    if (!r44) goto label_0x33a4c0;
    r45 = hook_or_fn_0x33bf7c(manager, @"IESLiveAioLinkRouter", r1);
    r46 = DYCallSDK(NSSelectorFromString, @"openHybridDialog:", @"IESLiveAioLinkRouter", r1);
    r47 = DYCallSDK(objc_opt_isKindOfClass, r45, DYCallSDK(NSClassFromString, @"IESLiveAioLinkRouterImpl"), r1);
    if (!(r47 & 1)) goto label_0x33a4c8;
    r48 = DYCallSDK(object_getClass, r45, DYCallSDK(NSClassFromString, @"IESLiveAioLinkRouterImpl"), r1);
    r49 = hook_or_fn_0x33b034(r48, r46, "@", "@");
    if (!(r49 & 1)) goto label_0x33a4c8;
    r50 = DYCallSDK(objc_getAssociatedObject, r45, 0x88be9b, "@", "@");
    r51 = DYMsg(r50, @selector(waiting));
    if ((r51 & 1)) goto label_0x33a4e4;
    r52 = DYMsg(r50, @selector(closing));
    if ((r52 & 1)) goto label_0x33a4e4;
    r53 = DYMsg(self, @selector(valid));
    if (!r53) goto label_0x33a4e4;
    r54 = hook_or_fn_0x33ba80(r8, r1, "@", "@");
    if (((r54 == 0) & 1)) goto label_0x33a4e4;
    r55 = DYMsg(self, @selector(setSeedBoxIDs:), r34);
    r56 = DYMsg(objc_getClass("DY778REQBusinessOpen"), @selector(new));
    r57 = DYMsg(r56, @selector(setTicket:), r1);
    r58 = DYMsg(r1, @selector(setBusinessOpen:), r56);
    r59 = DYMsg(self, @selector(manualValidation));
    if (r59) goto label_0x33a304;
    r60 = DYMsg(self, @selector(validation));

label_0x33a304: ;
    r61 = DYMsg(r56, @selector(setValidation:), r60);
    if (r59) goto label_0x33a318;
    r62 = DYMsg(r59, @selector(setAccount:), r60);
    r63 = DYMsg(r59, @selector(setManager:), manager);
    r64 = DYMsg(r59, @selector(setRouter:), r45);
    r65 = DYMsg(r59, @selector(setWaiting:), 1);
    r66 = DYCallSDK(NSSelectorFromString, @"stringForKey:", 1);
    r67 = DYCallSDK(object_getClass, 0, 1);
    r68 = hook_or_fn_0x33b034(r67, r66, "@", "@");
    if (!r68) goto label_0x33a3b8;
    r69 = DYMsg(0, @selector(methodForSelector:), r66);
    r70 = (r69)(0, r66, @"revenue_lucky_box_rush_schema", r69);
    r71 = DYMsg(objc_getClass("NSString"), @selector(class));
    r72 = DYCallSDK(objc_opt_isKindOfClass, r70, r71, @"revenue_lucky_box_rush_schema", r69);
    if (!(r72 & 1)) goto label_0x33a3b4;
    r73 = DYMsg(r70, @selector(length));
    if (r73 > 0x8000) goto label_0x33a3b4;
    r74 = DYMsg(r56, @selector(setExpectedSchema:), r70);
    r75 = DYCallSDK(objc_setAssociatedObject, manager, 0x88be9b, r56, 1);
    r76 = DYCallSDK(objc_setAssociatedObject, r45, 0x88be9b, r56, 1);
    r77 = hook_or_fn_0x33b34c(r56, 0x88be9b, r56, 1);
    r78 = DYMsg(self, @selector(stopped));
    goto label_0x33a4e8;

label_0x33a3f4: ;
    r79 = DYCallSDK(NSSelectorFromString, @"isContentAuthorizedToOppositeClient");
    r80 = DYCallSDK(object_getClass, r12);
    r81 = hook_or_fn_0x33b034(r80, r79, "Bc", "");
    if (!r81) goto label_0x33a5f8;
    r82 = DYCallSDK(NSStringFromSelector, r79, r79, "Bc", "");
    r83 = hook_or_fn_0x33bee0(r12, r82, r1, "");
    if (!r83) goto label_0x33a11c;
    r84 = DYCallSDK(NSSelectorFromString, @"dictionaryForKey:", r82, r1, "");
    r85 = DYCallSDK(object_getClass, 0, r82, r1, "");
    r86 = hook_or_fn_0x33b034(r85, r84, "@", "@");
    if (!r86) goto label_0x33a52c;
    r87 = DYMsg(0, @selector(methodForSelector:), r84);
    r88 = (r87)(0, r84, @"live_open_authorize_config", r87);
    r89 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r90 = DYCallSDK(objc_opt_isKindOfClass, r88, r89, @"live_open_authorize_config", r87);
    if (!(r90 & 1)) goto label_0x33a4fc;
    r91 = DYMsg(r88, @selector(objectForKey:), @"lucky_box_open_auth");
    goto label_0x33a500;

label_0x33a4c0: ;
    goto label_0x33a4f0;

label_0x33a4c8: ;
    goto label_0x33a4ec;

label_0x33a4d0: ;
    goto label_0x33a0ec;

label_0x33a4d8: ;
    goto label_0x33a4e8;

label_0x33a4e4: ;
    goto label_0x33a60c;

label_0x33a4fc: ;

label_0x33a500: ;
    r92 = DYMsg(models[0xba0], @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, 0, r92);
    if (!(r93 & 1)) goto label_0x33a524;
    r94 = DYMsg(0, @selector(boolValue));
    if (!(r94 & 1)) goto label_0x33a524;
    goto label_0x33a56c;

label_0x33a52c: ;
    r95 = hook_or_fn_0x33b9dc(r10, @"currentLoginUser", r1);
    r96 = DYCallSDK(NSStringFromSelector, r79, @"currentLoginUser", r1);
    r97 = hook_or_fn_0x33bee0(r95, r96, r1);
    if (!(r97 & 1)) goto label_0x33a574;
    goto label_0x33a11c;

label_0x33a574: ;
    r98 = DYCallSDK(NSSelectorFromString, @"numberForKey:");
    r99 = DYCallSDK(object_getClass, 0);
    r100 = hook_or_fn_0x33b034(r99, r98, "@", "@");
    if (!r100) goto label_0x33a5f4;
    r101 = DYMsg(0, @selector(methodForSelector:), r98);
    r102 = (r101)(0, r98, @"live_enable_skip_authorization_guide", r101);
    r103 = DYMsg(models[0xba0], @selector(class));
    r104 = DYCallSDK(objc_opt_isKindOfClass, r102, r103, @"live_enable_skip_authorization_guide", r101);
    if (!(r104 & 1)) goto label_0x33a5f0;
    r105 = DYMsg(r102, @selector(boolValue));
    if ((r105 & 1)) goto label_0x33a12c;
    goto label_0x33a608;

label_0x33a608: ;
    if (!(1 & 1)) goto label_0x33a62c;
    r106 = DYMsg(self, @selector(cancel));

label_0x33a628: ;
    if (stack_chk_guard != v8) goto label_0x33a65c;
    return manager;

label_0x33a65c: ;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;
    goto label_0x33a6a8;

label_0x33a6a8: ;
    if (w1 != 1) goto label_0x33a6bc;
    r107 = DYCallSDK(objc_begin_catch);
    r108 = DYCallSDK(objc_end_catch, r107);
    goto label_0x33a624;

label_0x33a6bc: ;
    r109 = __Unwind_Resume();

label_0x339ec0: ;
label_0x339ec8: ;
label_0x33a030: ;
label_0x33a0e0: ;
label_0x33a0ec: ;
label_0x33a11c: ;
label_0x33a1a0: ;
label_0x33a1ac: ;
label_0x33a1f4: ;
label_0x33a318: ;
label_0x33a3b4: ;
label_0x33a3b8: ;
label_0x33a4e8: ;
label_0x33a4ec: ;
label_0x33a4f0: ;
label_0x33a524: ;
label_0x33a56c: ;
label_0x33a5f0: ;
label_0x33a5f4: ;
label_0x33a5f8: ;
label_0x33a60c: ;
label_0x33a614: ;
label_0x33a618: ;
label_0x33a624: ;
label_0x33a62c: ;
    return (BOOL)DYVal();
}

// [0x33a6c0..0x33a7b0]
- (BOOL)ownsView:(id)ownsView {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(valid));
    if (!r1) goto label_0x33a718;
    if ((self[0x9] & 1)) goto label_0x33a718;
    if (self[0xa] != 1) goto label_0x33a718;
    r2 = DYMsg(self[0x10], @selector(parentViewController));
    if (r2 == self[0x28]) goto label_0x33a72c;
    goto label_0x33a7a8;

label_0x33a718: ;
    return 0;

label_0x33a72c: ;
    r3 = DYMsg(ownsView, @selector(window));
    r4 = DYMsg(*(0 + 0x30), @selector(viewIfLoaded));
    r5 = DYMsg(r4, @selector(window));
    if (r3 == r5) goto label_0x33a77c;
    goto label_0x33a798;

label_0x33a77c: ;
    r6 = DYMsg(0, @selector(rootView));
    r7 = DYMsg(ownsView, @selector(isDescendantOfView:), r6);
    goto label_0x33a71c;

label_0x33a71c: ;
label_0x33a798: ;
label_0x33a7a8: ;
    return (BOOL)DYVal();
}

// [0x33a7b0..0x33ac7c]
- (BOOL)attach:(id)attach router:(id)router schema:(id)schema context:(id)context completion:(id)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(valid));
    if (!r1) goto label_0x33a85c;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, attach, r2, attach, router);
    if (!(r3 & 1)) goto label_0x33a85c;
    if (!self[0x10]) goto label_0x33a81c;
    if (self[0x10] != attach) goto label_0x33a85c;
    if (!(self[0x9] & 1)) goto label_0x33a894;
    goto label_0x33a860;
    if (attach == *(1 + 0x30)) goto label_0x33a858;
    r4 = DYMsg(attach, @selector(parentViewController));
    if (r4) goto label_0x33a854;
    r5 = DYMsg(attach, @selector(presentingViewController));
    if (!r5) goto label_0x33a89c;

label_0x33a854: ;

label_0x33a85c: ;
    if (stack_chk_guard != v8) goto label_0x33ac78;
    return attach;

label_0x33a894: ;
    goto label_0x33a860;
    r6 = DYMsg(*(DYVal(0)[0xa] + 0x30), @selector(view));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectIsEmpty, r7);
    if ((r8 & 1)) goto label_0x33a85c;
    r9 = DYCallSDK(NSSelectorFromString, @"_addChildViewController:fromVC:targetView:animated:context:completion:");
    r10 = DYCallSDK(NSSelectorFromString, @"getQueryItemsWithSchema:");
    if (!router) goto label_0x33a92c;
    r11 = DYCallSDK(object_getClass, router);
    r12 = hook_or_fn_0x33b034(r11, r9, "v", "@@@B@@");
    if (!r12) goto label_0x33a85c;
    r13 = DYCallSDK(object_getClass, router, r9, "v", "@@@B@@");
    r14 = hook_or_fn_0x33b034(r13, r10, "@", "@");
    if (!(r14 & 1)) goto label_0x33a85c;
    goto label_0x33a9b4;

label_0x33a92c: ;
    r15 = hook_or_fn_0x33bd2c(completion);
    if (!r15) goto label_0x33a85c;
    r16 = DYMsg(@[@"show", @"popupShowAnimationFinished"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r16) goto label_0x33a9b4;

label_0x33a958: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x33a970;
    r17 = DYCallSDK(objc_enumerationMutation, @[@"show", @"popupShowAnimationFinished"]);

label_0x33a970: ;
    r18 = DYCallSDK(NSSelectorFromString, v8[0]);
    r19 = DYCallSDK(object_getClass, attach);
    r20 = hook_or_fn_0x33b034(r19, r18, "v", "");
    if (!r20) goto label_0x33a85c;
    if ((0 + 1) < r16) goto label_0x33a95c;
    r21 = DYMsg(@[@"show", @"popupShowAnimationFinished"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r21) goto label_0x33a958;

label_0x33a9b4: ;
    *(DYVal(0)[0xa] + 0x9) = 1;
    *(DYVal(0)[0xa] + 0x10) = attach;
    r22 = DYMsg(objc_getClass("DY778REQuietHost"), @selector(new));
    *(DYVal(0)[0xa] + 0x28) = r22;
    r23 = hook_or_fn_0x33bd34(attach, DYVal(0)[0xa][0x40]);
    r24 = DYMsg(DYVal(0)[0xa][0x28], @selector(view));
    r25 = DYMsg(*(DYVal(0)[0xa] + 0x30), @selector(view));
    r26 = DYMsg(r25, @selector(bounds));
    r27 = DYMsg(r24, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r28 = DYMsg(r24, @selector(setAutoresizingMask:), 18);
    r29 = DYMsg(*(DYVal(0)[0xa] + 0x30), @selector(addChildViewController:), DYVal(0)[0xa][0x28]);
    r30 = DYMsg(DYVal(0)[0xa][0x28], @selector(beginAppearanceTransition:animated:), 1, 0);
    r31 = DYMsg(*(DYVal(0)[0xa] + 0x30), @selector(view));
    r32 = DYMsg(r31, @selector(insertSubview:atIndex:), r24, 0);
    r33 = DYMsg(DYVal(0)[0xa][0x28], @selector(didMoveToParentViewController:), *(DYVal(0)[0xa] + 0x30));
    r34 = DYMsg(DYVal(0)[0xa][0x28], @selector(endAppearanceTransition));
    if (!router) goto label_0x33aad4;
    r35 = DYMsg(router, r10, schema);
    if (!r35) goto label_0x33aaa8;
    r36 = hook_or_fn_0x190f6c(router, @"routerParams", r35, 0);

label_0x33aaa8: ;
    r37 = DYMsg(router, r9, attach);
    goto label_0x33ab64;

label_0x33aad4: ;
    r38 = DYMsg(DYVal(0)[0xa][0x28], @selector(addChildViewController:), attach);
    r39 = DYMsg(r24, @selector(bounds));
    r40 = DYMsg(attach, @selector(view));
    r41 = DYMsg(r40, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r42 = DYMsg(attach, @selector(beginAppearanceTransition:animated:), 1, 0);
    r43 = DYMsg(attach, @selector(view));
    r44 = DYMsg(r24, @selector(addSubview:), r43);
    r45 = DYMsg(attach, @selector(didMoveToParentViewController:), DYVal(0)[0xa][0x28]);
    r46 = DYCallSDK(NSSelectorFromString, @"show", DYVal(0)[0xa][0x28], 0);
    r47 = DYMsg(attach, r46, DYVal(0)[0xa][0x28]);
    r48 = DYCallSDK(NSSelectorFromString, @"popupShowAnimationFinished", r46, DYVal(0)[0xa][0x28], 0);
    r49 = DYMsg(attach, r48, DYVal(0)[0xa][0x28]);
    r50 = DYMsg(attach, @selector(endAppearanceTransition));

label_0x33ab64: ;
    r51 = DYMsg(attach, @selector(view));
    r52 = DYMsg(r51, @selector(setAutoresizingMask:), 18);
    r53 = DYMsg(r24, @selector(setNeedsLayout));
    r54 = DYMsg(r24, @selector(layoutIfNeeded));
    *(DYVal(0)[0xa] + 0x9) = 0;
    r55 = DYMsg(attach, @selector(parentViewController));
    if (r55 == DYVal(0)[0xa][0x28]) goto label_0x33abb8;
    goto label_0x33ac24;

label_0x33abb8: ;
    r56 = DYMsg(attach, @selector(view));
    r57 = DYMsg(r56, @selector(window));
    r58 = DYMsg(*(DYVal(0)[0xa] + 0x30), @selector(view));
    r59 = DYMsg(r58, @selector(window));
    r60 = DYMsg(DYVal(0)[0xa], @selector(valid));
    if (!r60) goto label_0x33ac60;
    if (!((*DYVal(0)[0xa]) & 1)) goto label_0x33ac60;
    if (router) goto label_0x33ac4c;
    if (!completion) goto label_0x33ac4c;
    r61 = (completion[0x10])(completion);

label_0x33ac4c: ;
    r62 = hook_or_fn_0x19213c(@"红包运行 / 静默页面已挂载", 1);
    goto label_0x33ac6c;

label_0x33ac60: ;
    r63 = DYMsg(1, @selector(cancel));
    goto label_0x33a860;

label_0x33ac78: ;

label_0x33a81c: ;
label_0x33a858: ;
label_0x33a860: ;
label_0x33a89c: ;
label_0x33a95c: ;
label_0x33ac24: ;
label_0x33ac6c: ;
    return (BOOL)DYVal();
}

// [0x33ac7c..0x33af5c]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x38, local_0x60, local_0x8;
    DYVal v0, v29, v8;
    if ((self[0x8] & 1)) goto label_0x33af1c;
    *(self + 0x8) = 1;
    r1 = DYMsg(self[0x40], @selector(setRetired:), 1);
    *(self + 0x38) = 0;
    if (g_data_0x88ece8 != self[0x40]) goto label_0x33acd8;
    g_data_0x88ece8 = 0;

label_0x33acd8: ;
    r2 = DYMsg(self[0x40], @selector(businessOpen));
    *(self + 0x10) = 0;
    *(self + 0x28) = 0;
    if (!self[0x28]) goto label_0x33ad7c;
    r3 = DYMsg(self[0x10], @selector(parentViewController));
    if (r3 != self[0x28]) goto label_0x33ad88;
    if (!g_data_0x88ecf8) goto label_0x33ad88;
    r4 = DYCallSDK(objc_opt_isKindOfClass, self[0x10], DYCallSDK(NSClassFromString, @"BDXPopupViewController"));
    if (!(r4 & 1)) goto label_0x33ad84;
    r5 = DYCallSDK(object_getClass, self[0x10], DYCallSDK(NSClassFromString, @"BDXPopupViewController"));
    r6 = DYCallSDK(NSSelectorFromString, @"dismissWithAnimated:completion:", DYCallSDK(NSClassFromString, @"BDXPopupViewController"));
    r7 = hook_or_fn_0x33b034(r5, r6, "v", "B@");
    goto label_0x33ad88;

label_0x33ad7c: ;
    goto label_0x33ad8c;

label_0x33ad84: ;

label_0x33ad8c: ;
    r8 = DYMsg(r2, @selector(ticket));
    if (r8 != self[0x40]) goto label_0x33ade0;
    r9 = DYMsg(r2, @selector(setClosing:), 0);
    r10 = DYMsg(r2, @selector(invocations));
    if (r10) goto label_0x33ade0;
    r11 = DYMsg(r2, @selector(manual));
    if (r11) goto label_0x33ade0;
    r12 = hook_or_fn_0x33b120(r2, 0);
    if (!0) goto label_0x33aeec;
    r13 = DYCallSDK(NSSelectorFromString, @"dismissWithAnimated:completion:", 0);
    r14 = (g_data_0x88ecf8)(self[0x10], r13, 0, &local_0x38);

label_0x33ae98: ;
    if ((v8[0x18] & 1)) goto label_0x33aee0;
    r15 = DYCallSDK(dispatch_time, 0, 0xee6b2800);
    r16 = DYCallSDK(dispatch_after, r15, dispatch_main_q, &local_0x8);
    goto label_0x33aef4;

label_0x33aeec: ;
    (DYVal(&local_0x60[0x10]))(&local_0x60);
    return;
    r17 = __Block_object_dispose((v29 - 0x88), 8);

label_0x33af1c: ;
    return;
    r18 = __Block_object_dispose((v29 - 0x88), 8);
    r19 = __Unwind_Resume(v0, 8);
    if (8 != 1) goto label_0x33af28;
    r20 = DYCallSDK(objc_begin_catch, r19, 8);
    (DYVal(&local_0x60[0x10]))(&local_0x60, 8);
    return;
    r21 = DYCallSDK(objc_end_catch, r20, 8);
    goto label_0x33ae98;
    r22 = DYCallSDK(objc_end_catch, r21, 8);
    goto label_0x33af28;

label_0x33ad88: ;
label_0x33ade0: ;
label_0x33aee0: ;
label_0x33aef4: ;
label_0x33af28: ;
    return;
}

// [0x33af5c..0x33af60]
- (id)controller {
    return self->_controller;
}

// [0x33af60..0x33af7c]
- (void)setController:(id)controller {
    self->_controller = controller;
    return;
}

// [0x33af7c..0x33af80]
- (BOOL)stopped {
    return self->_stopped;
}

// [0x33af80..0x33af84]
- (void)setStopped:(BOOL)stopped {
    self->_stopped = stopped;
    return;
}

// [0x33af84..0x33af88]
- (id)seedBoxIDs {
    return self->_seedBoxIDs;
}

// [0x33af88..0x33af8c]
- (void)setSeedBoxIDs:(id)seedBoxIDs {
    self->_seedBoxIDs = seedBoxIDs;
    return;
}

// [0x33af8c..0x33af90]
- (id /* block */)manualValidation {
    return self->_manualValidation;
}

// [0x33af90..0x33af94]
- (void)setManualValidation:(id /* block */)manualValidation {
    self->_manualValidation = manualValidation;
    return;
}

// [0x33af94..0x33af98]
- (id)parent {
    return self->_parent;
}

// [0x33af98..0x33afb4]
- (void)setParent:(id)parent {
    self->_parent = parent;
    return;
}

// [0x33afb4..0x33afc8]
- (id)host {
    return self->_host;
}

// [0x33afc8..0x33afcc]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x33afcc..0x33afd0]
- (id /* block */)validation {
    return self->_validation;
}

// [0x33afd0..0x33afd4]
- (void)setValidation:(id /* block */)validation {
    self->_validation = validation;
    return;
}

// [0x33afd4..0x33afd8]
- (id)ticket {
    return self->_ticket;
}

// [0x33afd8..0x33aff4]
- (void)setTicket:(id)ticket {
    self->_ticket = ticket;
    return;
}

// [0x33aff4..0x33aff8]
- (BOOL)mounting {
    return self->_mounting;
}

// [0x33aff8..0x33affc]
- (void)setMounting:(BOOL)mounting {
    self->_mounting = mounting;
    return;
}

// [0x33affc..0x33b000]
- (BOOL)appeared {
    return self->_appeared;
}

// [0x33b000..0x33b004]
- (void)setAppeared:(BOOL)appeared {
    self->_appeared = appeared;
    return;
}


@end
