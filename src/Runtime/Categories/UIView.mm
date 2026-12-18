// ============================================================================
//  UIView.mm
//  Subsystem : Runtime / Categories (35 functions)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

// [0x2f1ab0..0x2f1e44] // Refs: CATransaction, DAITheme, UIColor
DYVal hook_or_fn_0x2f1ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34;
    DYVal r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, tmp19, tmp20;
    DYVal local_0x8;
    DYVal v0, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    if (arg0[0xd8] != 1) goto label_0x2f1bd4;
    r3 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(arg0[0x28], @selector(badge));
    r5 = DYMsg(arg0[0x28], @selector(durationBadge));
    r6 = DYCallSDK(memcpy, &local_0x8, (arg0 + 0x58), 88, arg3);
    r7 = hook_or_fn_0x2ca158(&local_0x8, r4, r5, arg3);
    r8 = DYCallSDK(objc_getAssociatedObject, arg0[0x30], 0x88bba9, r5, arg3);
    if (!r8) goto label_0x2f1b70;
    if (r8 == arg0[0x20]) goto label_0x2f1b70;
    r9 = DYMsg(r8, @selector(removeFromSuperview));

label_0x2f1b70: ;
    r10 = DYCallSDK(objc_setAssociatedObject, arg0[0x30], 0x88bba9, 1);
    r11 = DYMsg(arg0[0x20], @selector(superview));
    if (r11 == arg0[0x30]) goto label_0x2f1ba4;
    r12 = DYMsg(arg0[0x30], @selector(addSubview:), arg0[0x20]);

label_0x2f1ba4: ;
    r13 = DYMsg(arg0[0x30], @selector(bringSubviewToFront:), arg0[0x20]);
    if (arg0[0xd8] != 1) goto label_0x2f1bd0;
    r14 = DYMsg(arg0[0x28], @selector(overlaysCollapsed));
    goto label_0x2f1bd4;

label_0x2f1bd0: ;

label_0x2f1bd4: ;
    r15 = DYMsg(arg0[0x20], @selector(setHidden:), 1);
    if (arg0[0xd9] != 1) goto label_0x2f1e00;
    r16 = DYMsg(arg0[0x28], @selector(identityChoiceControl));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r18 = hook_or_fn_0x191ba4(@"liveTools.cardIdentity.backgroundOpacity", 1);
    tmp19 = ((v9 != 0x7ff0000000000000) ? ((arg0[0xd9] >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    tmp20 = ((d0 <= 1) ? ((arg0[0xd9] >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) : (0 + 1));
    r21 = hook_or_fn_0x191bfc(@"liveTools.cardIdentity.backgroundColor", 1);
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r23 = hook_or_fn_0x192304(r21, r22, 1);
    r24 = DYMsg(r23, @selector(colorWithAlphaComponent:), 1);
    r25 = DYMsg(arg0[0x28], @selector(identityChoiceControl));
    r26 = DYMsg(r25, @selector(setBackgroundColor:), r24);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r28 = DYMsg(r27, @selector(colorWithAlphaComponent:), r24);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(arg0[0x28], @selector(identityChoiceControl));
    r31 = DYMsg(r30, @selector(layer));
    r32 = DYMsg(r31, @selector(setBorderColor:), r29);
    r33 = DYMsg(arg0[0x28], @selector(guestIdentityButton));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(2, 2, d2, 24));
    r35 = DYMsg(arg0[0x28], @selector(accountIdentityButton));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(4, 2, d2, 24));
    r37 = DYMsg(arg0[0x28], @selector(identityChoiceControl));
    r38 = DYMsg(r37, @selector(superview));
    if (r38 == arg0[0x30]) goto label_0x2f1dc8;
    r39 = DYMsg(r37, @selector(identityChoiceControl));
    r40 = DYMsg(r37, @selector(addSubview:), r39);

label_0x2f1dc8: ;
    r41 = DYMsg(v0, @selector(identityChoiceControl));
    r42 = DYMsg(r37, @selector(bringSubviewToFront:), r41);
    if (arg0[0xd9] != 1) goto label_0x2f1e00;
    r43 = DYMsg(arg0[0x28], @selector(overlaysCollapsed));
    goto label_0x2f1e04;

label_0x2f1e00: ;

label_0x2f1e04: ;
    r44 = DYMsg(arg0[0x28], @selector(identityChoiceControl));
    r45 = DYMsg(r44, @selector(setHidden:), 1);
    r46 = DYMsg(arg0[0x28], @selector(updateBadgeInteraction));
    return DYMsg(objc_getClass("CATransaction"), @selector(commit));
}

// [0x2f1e44..0x2f1ed0]
DYVal hook_or_fn_0x2f1e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8, v9;
    double d0 = 0.0, d1 = 0.0;
    if (v9 > 9218868437227405311) goto label_0x2f1ec8;
    if (((v8 > 9218868437227405311) & 1)) goto label_0x2f1ec8;
    if (d0 > d1) goto label_0x2f1ec8;
    if (d1 <= 0.0) goto label_0x2f1ec8;

label_0x2f1ec8: ;
    return v0;
}

// [0x2f1ed0..0x2f1f9c] // Refs: UIApplication
DYVal hook_or_fn_0x2f1ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!*(arg0 + 0x20)) goto label_0x2f1f58;
    r1 = DYMsg(*(arg0 + 0x20), @selector(active));
    if (!r1) goto label_0x2f1f4c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(hostView));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x2f1f48;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(applicationState));
    if (!r5) goto label_0x2f1f6c;

label_0x2f1f4c: ;
    r6 = DYMsg(*(arg0 + 0x20), @selector(stopLayoutRetry));
    goto label_0x2f1f5c;
    r7 = DYMsg(arg1, @selector(invalidate));
    return arg1;

label_0x2f1f6c: ;
    r8 = DYMsg(*(arg0 + 0x20), @selector(layoutRetriesRemaining));
    if (!r8) goto label_0x2f1f4c;
    r9 = DYMsg(*(arg0 + 0x20), @selector(layoutRetriesRemaining));
    r10 = DYMsg(*(arg0 + 0x20), @selector(setLayoutRetriesRemaining:), (r9 - 1));
    r11 = DYMsg(*(arg0 + 0x20), @selector(scheduleRefresh));
    goto label_0x2f1f5c;

label_0x2f1f48: ;
label_0x2f1f58: ;
label_0x2f1f5c: ;
    return (DYVal)DYVal();
}

// [0x2f1f9c..0x2f2008]
DYVal hook_or_fn_0x2f1f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v5, v6;
    r1 = DYMsg(*(arg0 + 0x28), @selector(session));
    r2 = DYCallSDK(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(finishRequest:roomID:count:start:at:), arg0[0x30], arg0[0x20], 0, v5, v6);
    if (!r3) goto label_0x2f1ffc;
    r4 = DYMsg(*(arg0 + 0x28), @selector(setRoomAPI:), 0);
    r5 = DYMsg(*(arg0 + 0x28), @selector(setRequestTimeoutTimer:), 0);
    r6 = DYMsg(*(arg0 + 0x28), @selector(scheduleRefresh));

label_0x2f1ffc: ;
    return *(arg0 + 0x28);
}

// [0x2f2008..0x2f2088]
DYVal hook_or_fn_0x2f2008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x38);
}

// [0x2f2088..0x2f23c4] // Refs: NSDate, NSDictionary
DYVal hook_or_fn_0x2f2088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v2, v29, v30, v5, v6, v8;
    r1 = DYMsg(*(arg0 + 0x38), @selector(active));
    if (!r1) goto label_0x2f21a8;
    r2 = DYMsg(*(arg0 + 0x38), @selector(retired));
    if ((r2 & 1)) goto label_0x2f21a8;
    r3 = DYMsg(g_data_0x88bbb0, @selector(ownsMount:), *(arg0 + 0x38));
    if (!r3) goto label_0x2f21a8;
    r4 = DYMsg(*(arg0 + 0x38), @selector(session));
    r5 = DYMsg(r4, @selector(requestInFlight));
    if (!(r5 & 1)) goto label_0x2f21a0;
    r6 = DYMsg(*(arg0 + 0x38), @selector(session));
    r7 = DYMsg(r6, @selector(generation));
    if (r7 != arg0[0x40]) goto label_0x2f219c;
    r8 = DYMsg(*(arg0 + 0x38), @selector(session));
    r9 = DYMsg(r8, @selector(roomID));
    r10 = DYMsg(r9, @selector(isEqualToString:), arg0[0x20]);
    if (!r10) goto label_0x2f21a8;
    r11 = hook_or_fn_0x2f5498(arg0[0x28], v30, arg0[0x20], arg3);
    if ((r11 & 1)) goto label_0x2f214c;
    r12 = hook_or_fn_0x2f5498(arg0[0x30], v30, arg0[0x20], arg3);
    if (!r12) goto label_0x2f21c0;

label_0x2f214c: ;
    r13 = DYMsg(*(arg0 + 0x38), @selector(session));
    r14 = DYCallSDK(CACurrentMediaTime, r13);
    r15 = DYMsg(r13, @selector(suspendRequestsForVerificationAt:), v2);
    r16 = DYMsg(*(arg0 + 0x38), @selector(requestTimeoutTimer));
    r17 = DYMsg(r16, @selector(invalidate));
    r18 = DYMsg(*(arg0 + 0x38), @selector(setRequestTimeoutTimer:), 0);
    r19 = DYMsg(*(arg0 + 0x38), @selector(setRoomAPI:), 0);
    r20 = DYMsg(*(arg0 + 0x38), @selector(scheduleRefresh));
    goto label_0x2f21a8;

label_0x2f21a0: ;

label_0x2f21a4: ;
    if (stack_chk_guard != v8) goto label_0x2f23c0;
    return *(arg0 + 0x38);

label_0x2f21c0: ;
    if (!r16[0x28]) goto label_0x2f21d0;
    goto label_0x2f2318;
    r21 = hook_or_fn_0x2f460c(r16[0x30], r16[0x20]);
    r22 = hook_or_fn_0x2f44f8(r21, r16[0x20]);
    if (!r22) goto label_0x2f2204;
    goto label_0x2f2310;
    r23 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r23) goto label_0x2f22fc;

label_0x2f2228: ;
    if ((*DYVal(v8)) == (*r16[0x28])) goto label_0x2f2238;
    r24 = DYCallSDK(objc_enumerationMutation, r21);

label_0x2f2238: ;
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r25);
    if (!(r26 & 1)) goto label_0x2f22e0;
    r27 = DYMsg(@[@"onlineCountByIM", @"userCount", @"user_count"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r27) goto label_0x2f22e0;

label_0x2f2270: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2288;
    r28 = DYCallSDK(objc_enumerationMutation, @[@"onlineCountByIM", @"userCount", @"user_count"]);

label_0x2f2288: ;
    r29 = hook_or_fn_0x2f38b4(v8[0], v8[0]);
    r30 = hook_or_fn_0x2f39e0(r29, v8[0]);
    if (r30) goto label_0x2f2308;
    if ((0 + 1) < r27) goto label_0x2f2274;
    r31 = DYMsg(@[@"onlineCountByIM", @"userCount", @"user_count"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r31) goto label_0x2f2270;
    if ((0 + 1) < r23) goto label_0x2f222c;
    r32 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r32) goto label_0x2f2228;
    goto label_0x2f2310;

label_0x2f2318: ;
    r33 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r34 = DYMsg(r33, @selector(timeIntervalSince1970));
    if (r16[0x28]) goto label_0x2f2350;
    r35 = hook_or_fn_0x2f4b2c(r16[0x30], r16[0x20]);

label_0x2f2350: ;
    r36 = DYMsg(*(arg0 + 0x38), @selector(session));
    r37 = DYCallSDK(CACurrentMediaTime, r36);
    r38 = DYMsg(r36, @selector(finishRequest:roomID:count:start:at:), r16[0x40], r16[0x20], 0, v5, v6);
    if (!r38) goto label_0x2f23b8;
    r39 = DYMsg(*(arg0 + 0x38), @selector(requestTimeoutTimer));
    r40 = DYMsg(r39, @selector(invalidate));
    r41 = DYMsg(*(arg0 + 0x38), @selector(setRequestTimeoutTimer:), 0);
    r42 = DYMsg(*(arg0 + 0x38), @selector(setRoomAPI:), 0);
    r43 = DYMsg(*(arg0 + 0x38), @selector(scheduleRefresh));

label_0x2f23b8: ;
    goto label_0x2f21a4;

label_0x2f23c0: ;

label_0x2f219c: ;
label_0x2f21a8: ;
label_0x2f21d0: ;
label_0x2f2204: ;
label_0x2f222c: ;
label_0x2f2274: ;
label_0x2f22e0: ;
label_0x2f22fc: ;
label_0x2f2308: ;
label_0x2f2310: ;
    return (DYVal)DYVal();
}

// [0x2f23c4..0x2f23fc]
DYVal hook_or_fn_0x2f23c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x2f23e8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(scheduleRefresh));
    goto label_0x2f23ec;
    r2 = DYMsg(arg1, @selector(invalidate));
    return arg1;

label_0x2f23e8: ;
label_0x2f23ec: ;
    return (DYVal)DYVal();
}

// [0x2f23fc..0x2f2468]
DYVal hook_or_fn_0x2f23fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(active));
    if (!r1) goto label_0x2f241c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(refresh));

label_0x2f241c: ;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setRefreshScheduled:), 0);
    if (0) goto label_0x2f2438;
    return *(arg0 + 0x20);

label_0x2f2438: ;
    r4 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2f2450;
    if (!0) goto label_0x2f2454;

label_0x2f2450: ;
    r5 = DYCallSDK(objc_end_catch);
    r6 = __Unwind_Resume(r4);
    r7 = DYCallSDK(objc_terminate, r6);
    r8 = DYCallSDK(objc_begin_catch, r7);
    goto label_0x2f2420;

label_0x2f2420: ;
label_0x2f2454: ;
    return (DYVal)DYVal();
}

// [0x2f2468..0x2f24a4]
DYVal hook_or_fn_0x2f2468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x2f2490;
    r1 = DYMsg(*(arg0 + 0x20), @selector(checkVisibilityAfterTransition));
    goto label_0x2f2494;
    r2 = DYMsg(arg1, @selector(invalidate));
    return arg1;

label_0x2f2490: ;
label_0x2f2494: ;
    return (DYVal)DYVal();
}

// [0x2f24a4..0x2f2510]
DYVal hook_or_fn_0x2f24a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(*(arg0 + 0x20), @selector(active));
    if (!r1) goto label_0x2f2500;
    r2 = DYMsg(*(arg0 + 0x20), @selector(disappearanceGeneration));
    if (r2 != arg0[0x28]) goto label_0x2f2500;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setTransitionInProgress:), 0);
    r4 = DYMsg(arg1, @selector(isCancelled));
    if (!r4) goto label_0x2f24f8;
    r5 = DYMsg(*(arg0 + 0x20), @selector(cancelDisappearance));
    r6 = DYMsg(*(arg0 + 0x20), @selector(scheduleRefresh));
    goto label_0x2f2500;

label_0x2f24f8: ;
    r7 = DYMsg(*(arg0 + 0x20), @selector(checkVisibilityAfterTransition));
    return arg1;

label_0x2f2500: ;
    return (DYVal)DYVal();
}

// [0x2f2510..0x2f254c]
DYVal hook_or_fn_0x2f2510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x20);
}

// [0x2f254c..0x2f2588]
DYVal hook_or_fn_0x2f254c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x20);
}

// [0x2f2588..0x2f25c4]
DYVal hook_or_fn_0x2f2588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x20);
}

// [0x2f25c4..0x2f25e8]
DYVal hook_or_fn_0x2f25c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(resumeForApplicationState));
    return *(arg0 + 0x20);
}

// [0x2f25e8..0x2f260c]
DYVal hook_or_fn_0x2f25e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pauseForApplicationState));
    return *(arg0 + 0x20);
}

// [0x2f260c..0x2f2640]
DYVal hook_or_fn_0x2f260c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(updateBadgeInteraction));
    r2 = DYMsg(*(arg0 + 0x20), @selector(scheduleRefresh));
    return *(arg0 + 0x20);
}

// [0x2f274c..0x2f2938] // Refs: NSThread
DYVal hook_or_fn_0x2f274c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2f2920;
    r2 = DYMsg(arg0, @selector(length));
    if (!r2) goto label_0x2f2920;
    r3 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", v30, arg2, arg3);
    if (!r3) goto label_0x2f2920;
    r4 = DYMsg(g_data_0x88bbb0, @selector(allMounts));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r5) goto label_0x2f291c;

label_0x2f27bc: ;
    if ((*DYVal(v8)) == g_data_0x88b000) goto label_0x2f27cc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x2f27cc: ;
    r7 = DYMsg(v8[0], @selector(retired));
    if ((r7 & 1)) goto label_0x2f28e0;
    r8 = DYMsg(v8[0], @selector(hostView));
    r9 = DYMsg(r8, @selector(window));
    if (!r9) goto label_0x2f28dc;
    r10 = DYMsg(v8[0], @selector(cardGuestChoice));
    if (!r10) goto label_0x2f28d8;
    r11 = DYMsg(v8[0], @selector(cardGuestChoiceRoomID));
    r12 = DYMsg(r11, @selector(isEqualToString:), arg0);
    if (!r12) goto label_0x2f28d0;
    r13 = DYMsg(v8[0], @selector(session));
    r14 = DYMsg(r13, @selector(roomID));
    r15 = DYMsg(r14, @selector(isEqualToString:), arg0);
    if (!r15) goto label_0x2f28c4;
    r16 = DYMsg(v8[0], @selector(controller));
    r17 = DYMsg(v8[0], @selector(hostView));
    r18 = hook_or_fn_0x2f10cc(r16, r17, arg0);
    if (r18) goto label_0x2f28fc;
    goto label_0x2f28e0;
    if ((0 + 1) < r5) goto label_0x2f27c0;
    r19 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r19) goto label_0x2f27bc;
    goto label_0x2f291c;

label_0x2f28fc: ;
    r20 = DYMsg(v8[0], @selector(cardGuestChoice));
    r21 = DYMsg(r20, @selector(boolValue));
    r22 = hook_or_fn_0x2db994(arg0, r21);
    if (stack_chk_guard != v8) goto label_0x2f2934;
    return arg0;

label_0x2f2934: ;

label_0x2f27c0: ;
label_0x2f28c4: ;
label_0x2f28d0: ;
label_0x2f28d8: ;
label_0x2f28dc: ;
label_0x2f28e0: ;
label_0x2f291c: ;
label_0x2f2920: ;
    return (DYVal)DYVal();
}

// [0x2f2938..0x2f2980]
DYVal hook_or_fn_0x2f2938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e878 != -1) goto label_0x2f295c;

label_0x2f2948: ;
    return DYCallSDK(dispatch_async, g_data_0x88e880, __global_block_0x2f2980);

label_0x2f295c: ;
    r1 = DYCallSDK(dispatch_once, 0x88e878, __global_block_0x2f3760);
    goto label_0x2f2948;
    return (DYVal)DYVal();
}

// [0x2f2980..0x2f2984] // GlobalBlock struct @ 0x7468d8
DYVal __global_block_invoke_0x2f2980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2f2984(arg0, arg1, arg2, arg3);
}

// [0x2f2984..0x2f2f84] // Refs: NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x2f2984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x10, local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2c0, local_0x300, local_0x380, local_0x400;
    DYVal local_0x480, local_0x50, local_0x500, local_0x580, local_0x600, local_0x680, local_0x700, local_0x780, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v29, v8;
    if (g_data_0x88be7e != 1) goto label_0x2f29bc;
    g_data_0x88be7f = g_data_0x88be7e;
    goto label_0x2f2f6c;

label_0x2f29bc: ;
    *(v8 + 0xe7e) = 1;
    g_data_0x88e898 = 0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    g_data_0x88e890 = r1;
    if (g_data_0x88e888) goto label_0x2f2a0c;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88e888 = r2;
    r3 = DYMsg(@[@"configureWithModel:", @"setModel:", @"setViewModel:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xe0), 16);
    if (!r3) goto label_0x2f2a70;

label_0x2f2a38: ;

label_0x2f2a3c: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88e888))) goto label_0x2f2a4c;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"configureWithModel:", @"setModel:", @"setViewModel:"]);

label_0x2f2a4c: ;
    r5 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 64, 3);
    if ((0 + 1) < r3) goto label_0x2f2a3c;
    r6 = DYMsg(@[@"configureWithModel:", @"setModel:", @"setViewModel:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xe0), 16);
    if (r6) goto label_0x2f2a38;
    r7 = DYMsg(@[@"setRoomEntered:", @"setWillEnterLiveRoom:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x780, 16);
    if (!r7) goto label_0x2f2ae0;

label_0x2f2aa0: ;

label_0x2f2aa4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2ab4;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"setRoomEntered:", @"setWillEnterLiveRoom:"]);

label_0x2f2ab4: ;
    r9 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 66, 0);
    if ((0 + 1) < r7) goto label_0x2f2aa4;
    r10 = DYMsg(@[@"setRoomEntered:", @"setWillEnterLiveRoom:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x780, 16);
    if (r10) goto label_0x2f2aa0;
    r11 = DYMsg(@[@"prepareForDisplay"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x700, 16);
    if (!r11) goto label_0x2f2b54;

label_0x2f2b10: ;

label_0x2f2b14: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2b24;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"prepareForDisplay"]);

label_0x2f2b24: ;
    r13 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 0, 1);
    if ((0 + 1) < r11) goto label_0x2f2b14;
    r14 = DYMsg(@[@"prepareForDisplay"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x700, 16);
    if (r14) goto label_0x2f2b10;
    r15 = DYMsg(@[@"pageWillAppear:", @"pageDidAppear:", @"viewWillAppear:", @"viewDidAppear:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x680, 16);
    if (!r15) goto label_0x2f2bc8;

label_0x2f2b84: ;

label_0x2f2b88: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2b98;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"pageWillAppear:", @"pageDidAppear:", @"viewWillAppear:", @"viewDidAppear:"]);

label_0x2f2b98: ;
    r17 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 66, 1);
    if ((0 + 1) < r15) goto label_0x2f2b88;
    r18 = DYMsg(@[@"pageWillAppear:", @"pageDidAppear:", @"viewWillAppear:", @"viewDidAppear:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x680, 16);
    if (r18) goto label_0x2f2b84;
    r19 = DYMsg(@[@"pageWillDisappear:", @"pageDidDisappear:", @"viewWillDisappear:", @"viewDidDisappear:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x600, 16);
    if (!r19) goto label_0x2f2c34;

label_0x2f2bf4: ;

label_0x2f2bf8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2c08;
    r20 = DYCallSDK(objc_enumerationMutation, @[@"pageWillDisappear:", @"pageDidDisappear:", @"viewWillDisappear:", @"viewDidDisappear:"]);

label_0x2f2c08: ;
    r21 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 66, 2);
    if ((0 + 1) < r19) goto label_0x2f2bf8;
    r22 = DYMsg(@[@"pageWillDisappear:", @"pageDidDisappear:", @"viewWillDisappear:", @"viewDidDisappear:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x600, 16);
    if (r22) goto label_0x2f2bf4;

label_0x2f2c34: ;
    r23 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", @"didEndDisplaying", 0, 2);
    r24 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", @"viewDidLayoutSubviews", 0, 0);
    r25 = DYMsg(@[@"prepareForReuse", @"reset"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x580, 16);
    if (!r25) goto label_0x2f2ccc;

label_0x2f2c8c: ;

label_0x2f2c90: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2ca0;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"prepareForReuse", @"reset"]);

label_0x2f2ca0: ;
    r27 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 0, 4);
    if ((0 + 1) < r25) goto label_0x2f2c90;
    r28 = DYMsg(@[@"prepareForReuse", @"reset"], @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x580, 16);
    if (r28) goto label_0x2f2c8c;

label_0x2f2ccc: ;
    r29 = hook_or_fn_0x2f2f84(@"AWELiveFeedStatusLabel", @"setViewModel:", 64, 0);
    r30 = DYMsg(@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x500, 16);
    if (!r30) goto label_0x2f2d50;

label_0x2f2d14: ;

label_0x2f2d18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2d28;
    r31 = DYCallSDK(objc_enumerationMutation, @[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"]);

label_0x2f2d28: ;
    r32 = hook_or_fn_0x2f2f84(@"AWELiveFeedStatusLabel", v8[0], 0, 0);
    if ((0 + 1) < r30) goto label_0x2f2d18;
    r33 = DYMsg(@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x500, 16);
    if (r33) goto label_0x2f2d14;

label_0x2f2d50: ;
    r34 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r35 = DYMsg(@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x480, 16);
    if (!r35) goto label_0x2f2de0;

label_0x2f2d90: ;

label_0x2f2d94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2da4;
    r36 = DYCallSDK(objc_enumerationMutation, @[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */]);

label_0x2f2da4: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x2f2dc4;
    r37 = hook_or_fn_0x2f3000(DYCallSDK(NSClassFromString, v8[0]));
    if (!r37) goto label_0x2f2dc4;
    r38 = DYMsg(r34, @selector(addObject:), NSClassFromString(v8[0]));
    if ((0 + 1) < r35) goto label_0x2f2d94;
    r39 = DYMsg(@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x480, 16);
    if (r39) goto label_0x2f2d90;
    r40 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xd8, &local_0x100, &local_0x480);
    r41 = DYMsg(@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x400, 16);
    if (!r41) goto label_0x2f2f60;

label_0x2f2e54: ;
    if ((*DYVal(v8)) == g_data_0x2f3044) goto label_0x2f2e64;
    r42 = DYCallSDK(objc_enumerationMutation, @[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */]);

label_0x2f2e64: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x2f2f44;
    r43 = hook_or_fn_0x2f3000(DYCallSDK(NSClassFromString, v8[0]));
    if (!r43) goto label_0x2f2f44;
    r44 = DYMsg(@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x380, 16);
    if (!r44) goto label_0x2f2ed4;

label_0x2f2e98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2ea8;
    r45 = DYCallSDK(objc_enumerationMutation, @[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"]);

label_0x2f2ea8: ;
    r46 = hook_or_fn_0x2f2f84(v8[0], v8[0], 0, 0);
    if ((0 + 1) < r44) goto label_0x2f2e9c;
    r47 = DYMsg(@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x380, 16);
    if (r47) goto label_0x2f2e98;
    r48 = DYMsg(@[@"setModel:", @"setViewModel:", @"setRoomModel:", @"setAwemeModel:", @"setCellModel:", @"configureWithModel:", @"updateWithModel:", @"updateWithViewModel:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x300, 16);
    if (!r48) goto label_0x2f2f2c;

label_0x2f2ef0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f2f00;
    r49 = DYCallSDK(objc_enumerationMutation, @[@"setModel:", @"setViewModel:", @"setRoomModel:", @"setAwemeModel:", @"setCellModel:", @"configureWithModel:", @"updateWithModel:", @"updateWithViewModel:"]);

label_0x2f2f00: ;
    r50 = hook_or_fn_0x2f2f84(v8[0], v8[0], 64, 3);
    if ((0 + 1) < r48) goto label_0x2f2ef4;
    r51 = DYMsg(@[@"setModel:", @"setViewModel:", @"setRoomModel:", @"setAwemeModel:", @"setCellModel:", @"configureWithModel:", @"updateWithModel:", @"updateWithViewModel:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x300, 16);
    if (r51) goto label_0x2f2ef0;

label_0x2f2f2c: ;
    r52 = hook_or_fn_0x2f2f84(v8[0], @"prepareForReuse", 0, 4);
    if ((0 + 1) < r41) goto label_0x2f2e58;
    r53 = DYMsg(@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x400, 16);
    if (r53) goto label_0x2f2e54;
    r54 = hook_or_fn_0x2f306c(r34, @"prepareForReuse", &local_0x90, &local_0x400);
    if (stack_chk_guard != v8) goto label_0x2f2f80;
    return r54;

label_0x2f2f80: ;

label_0x2f2a0c: ;
label_0x2f2a70: ;
label_0x2f2ae0: ;
label_0x2f2b54: ;
label_0x2f2bc8: ;
label_0x2f2dc4: ;
label_0x2f2de0: ;
label_0x2f2e58: ;
label_0x2f2e9c: ;
label_0x2f2ed4: ;
label_0x2f2ef4: ;
label_0x2f2f44: ;
label_0x2f2f60: ;
label_0x2f2f6c: ;
    return (DYVal)DYVal();
}

// [0x2f2f84..0x2f3000]
DYVal hook_or_fn_0x2f2f84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(g_data_0x88e890, @selector(addObject:), &local_0x0);
    return arg0;
}

// [0x2f3000..0x2f3044] // Refs: UIView
DYVal hook_or_fn_0x2f3000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x2f3034;

label_0x2f3018: ;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    if (arg0 == r1) goto label_0x2f3034;
    r2 = DYCallSDK(class_getSuperclass, arg0);
    if (r2) goto label_0x2f3018;

label_0x2f3034: ;
    return (r2 != 0);
}

// [0x2f3044..0x2f306c]
DYVal hook_or_fn_0x2f3044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(copy));
    g_data_0x88bbb8 = r1;
    return g_data_0x88bbb8;
}

// [0x2f306c..0x2f3130]
DYVal hook_or_fn_0x2f306c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v21;
    r1 = DYMsg(arg0, @selector(count));
    if (v21 >= r1) goto label_0x2f30f4;
    g_data_0x88e898 = (g_data_0x88e898 + 1);
    r2 = DYMsg(g_data_0x88e890, @selector(objectAtIndexedSubscript:), g_data_0x88e898);
    return (r2[0x10])(r2, arg1, g_data_0x88e898, arg3);
    r3 = DYCallSDK(dispatch_time, 0, 0x7a1200, g_data_0x88e898, arg3);
    return DYCallSDK(dispatch_after, r3, g_data_0x88e880, __global_block_0x2f3130, arg3);

label_0x2f30f4: ;
    g_data_0x88e890 = 0;
    g_data_0x88be7e = 0;
    if (g_data_0x88be7f != 1) goto label_0x2f3124;
    g_data_0x88be7f = 0;
    r4 = hook_or_fn_0x2f2984();

label_0x2f3124: ;
    return arg0;
}

// [0x2f3130..0x2f3134] // GlobalBlock struct @ 0x746938
DYVal __global_block_invoke_0x2f3130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2f306c(arg0, arg1, arg2, arg3);
}

// [0x2f3134..0x2f3354] // Refs: NSMethodSignature, v19
DYVal hook_or_fn_0x2f3134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x78, local_0x8;
    DYVal v19, v20, v30;
    r1 = DYCallSDK(NSSelectorFromString, v20, v30, arg2, arg3);
    r2 = DYMsg(v19, @selector(stringByAppendingFormat:), @".%@");
    r3 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, v19), r1, @".%@", arg3);
    if (!r3) goto label_0x2f3334;
    r4 = DYMsg(g_data_0x88e888, @selector(containsObject:), r2);
    if ((r4 & 1)) goto label_0x2f3334;
    r5 = DYCallSDK(method_getTypeEncoding, r3, r1, r2, arg3);
    r6 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r5);
    r7 = DYMsg(r6, @selector(methodReturnType));
    if ((*DYVal(r7)) != 0x76) goto label_0x2f3330;
    r8 = DYMsg(r6, @selector(numberOfArguments));
    if (r8 != ((arg0[0x38] == 0) ? 2 : (2 + 1))) goto label_0x2f3330;
    if (!arg0[0x38]) goto label_0x2f3204;
    r9 = DYMsg(r6, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r9)) != arg0[0x38]) goto label_0x2f3330;

label_0x2f3204: ;
    if (arg0[0x38] == 0x42) goto label_0x2f3294;
    if (arg0[0x38] != 64) goto label_0x2f32c8;
    r10 = DYCallSDK(imp_implementationWithBlock, &local_0x8);
    goto label_0x2f32f4;

label_0x2f3294: ;
    r11 = DYCallSDK(imp_implementationWithBlock, &local_0x8);
    goto label_0x2f32f4;

label_0x2f32c8: ;
    r12 = DYCallSDK(imp_implementationWithBlock, &local_0x8);
    r13 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, v19), r1, r12, 0x2f3734);
    if (!r13) goto label_0x2f3320;
    r14 = DYMsg(g_data_0x88e888, @selector(addObject:), r2);
    goto label_0x2f3324;
    r15 = DYCallSDK(imp_removeBlock, r12, r1, r2, 0x2f3734);
    r16 = __Block_object_dispose(&local_0x78, 8, r2, 0x2f3734);
    return v19;
    r17 = __Block_object_dispose(&local_0x78, 8, r2, 0x2f3734);
    r18 = __Unwind_Resume(v19, 8, r2, 0x2f3734);

label_0x2f32f4: ;
label_0x2f3320: ;
label_0x2f3324: ;
label_0x2f3330: ;
label_0x2f3334: ;
    return (DYVal)DYVal();
}

// [0x2f3354..0x2f3704] // Refs: AWELiveNewPreStreamViewController, NSThread, UIView, UIViewController
DYVal hook_or_fn_0x2f3354(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x8;
    DYVal v8;
    r1 = DYMsg(arg0[0x20], @selector(isEqual:), @"AWELiveFeedStatusLabel");
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x2f33e4;
    if ((r1 & 1)) goto label_0x2f33e4;
    if (arg0[0x30] != 4) goto label_0x2f33e4;
    r3 = hook_or_fn_0x2f0eec(arg1, 0, @"AWELiveFeedStatusLabel", arg3);
    r4 = DYMsg(r3, @selector(hostView));
    r5 = hook_or_fn_0x2f1064(arg1, r4, @"AWELiveFeedStatusLabel", arg3);
    if (!r5) goto label_0x2f33e0;
    r6 = DYMsg(r3, @selector(deactivate));

label_0x2f33e4: ;
    if (arg0[0x40] == 0x42) goto label_0x2f3410;
    if (arg0[0x40] != 64) goto label_0x2f341c;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x38], arg2);
    goto label_0x2f3420;

label_0x2f3410: ;
    r7 = (v8)(arg3);
    goto label_0x2f3420;

label_0x2f341c: ;
    r8 = (v8)();

label_0x2f3420: ;
    r9 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r9) goto label_0x2f35d0;
    if (!(r1 & 1)) goto label_0x2f34c0;
    if (!DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController")) goto label_0x2f3598;
    if (!arg1) goto label_0x2f34b4;

label_0x2f3458: ;
    r10 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg1, r10);
    if (!(r11 & 1)) goto label_0x2f3498;
    if (!arg1) goto label_0x2f3498;
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg1, DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if ((r12 & 1)) goto label_0x2f34b8;
    r13 = DYMsg(arg1, @selector(parentViewController));
    if (r13) goto label_0x2f3474;

label_0x2f3498: ;
    r14 = DYMsg(arg1, @selector(nextResponder));
    if (r14) goto label_0x2f3458;

label_0x2f34b4: ;
    goto label_0x2f359c;

label_0x2f34c0: ;
    if (DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController")[0x30] != 3) goto label_0x2f35f0;
    r15 = hook_or_fn_0x2f0eec(arg1, 0);
    if (!r15) goto label_0x2f35ec;
    r16 = DYMsg(r15, @selector(hostView));
    r17 = hook_or_fn_0x2f1064(arg1, r16);
    if (!r17) goto label_0x2f35ec;
    r18 = DYMsg(r15, @selector(currentSources));
    r19 = DYMsg(r15, @selector(statusLabel));
    r20 = hook_or_fn_0x2f3f94(r18, r19, &local_0x8);
    r21 = DYMsg(r16, @selector(length));
    if (!r21) goto label_0x2f3584;
    r22 = DYMsg(r15, @selector(session));
    r23 = DYMsg(r22, @selector(roomID));
    r24 = DYMsg(r16, @selector(isEqualToString:), r23);
    if (!(r24 & 1)) goto label_0x2f35e0;
    r25 = DYMsg(r16, @selector(length));
    if (r25) goto label_0x2f35e8;
    r26 = DYMsg(r15, @selector(hideBadges));
    goto label_0x2f35e8;

label_0x2f3598: ;
    r27 = hook_or_fn_0x2f0eec(0, 1);
    r28 = DYMsg(r27, @selector(setStatusLabel:), arg1);
    r29 = DYMsg(r27, @selector(scheduleRefresh));

label_0x2f35c4: ;

label_0x2f35cc: ;
    return arg1;

label_0x2f35e0: ;
    r30 = DYMsg(r15, @selector(clearContent));
    r31 = DYMsg(objc_getClass("UIView"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, arg1, r31);
    if (!(r32 & 1)) goto label_0x2f365c;
    if (r27[0x30] == 4) goto label_0x2f35d0;
    r33 = hook_or_fn_0x2f0eec(arg1, 0);
    r34 = DYMsg(arg1, @selector(window));
    if (!r34) goto label_0x2f36c8;
    r35 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", 0);
    r36 = hook_or_fn_0x2f1004(r35, 0);
    if (r36) goto label_0x2f3650;
    r37 = hook_or_fn_0x190cc4(@"liveInfo.cardDuration", 0);
    if (!(r27[0x30] & 1)) goto label_0x2f36f4;

label_0x2f3650: ;
    r38 = hook_or_fn_0x2f3730(arg1);
    goto label_0x2f36fc;

label_0x2f365c: ;
    if ((v8 - 1) > 3) goto label_0x2f36a8;
    return ((0x2f35d0 + (DYVal(0x5c22e3)[(v8 - 1)] << 2)))();
    r39 = hook_or_fn_0x2f3730(arg1);
    goto label_0x2f35d0;
    r40 = hook_or_fn_0x2f0eec(arg1, 0);
    r41 = DYMsg(r40, @selector(beginDisappearance));
    goto label_0x2f36c0;
    r42 = hook_or_fn_0x2f0eec(arg1, 0);
    r43 = DYMsg(r42, @selector(scheduleRefresh));

label_0x2f36c0: ;
    goto label_0x2f35cc;

label_0x2f36c8: ;
    r44 = DYMsg(r42, @selector(hostView));
    r45 = DYMsg(r44, @selector(window));
    if (r45) goto label_0x2f36fc;

label_0x2f36f4: ;
    r46 = DYMsg(r42, @selector(deactivate));

label_0x2f36fc: ;
    goto label_0x2f35c4;

label_0x2f33e0: ;
label_0x2f3474: ;
label_0x2f34b8: ;
label_0x2f3584: ;
label_0x2f359c: ;
label_0x2f35d0: ;
label_0x2f35e8: ;
label_0x2f35ec: ;
label_0x2f35f0: ;
label_0x2f36a8: ;
    return (DYVal)DYVal();
}

// [0x2f3704..0x2f3708]
DYVal hook_or_fn_0x2f3704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, 0);
}

// [0x2f3708..0x2f371c]
DYVal hook_or_fn_0x2f3708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, 0, arg2);
}

// [0x2f371c..0x2f3730]
DYVal hook_or_fn_0x2f371c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, 0, 0);
}

// [0x2f3730..0x2f3760]
DYVal hook_or_fn_0x2f3730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2f0eec(arg0, 1, arg2, arg3);
    r2 = DYMsg(r1, @selector(activate));
    return r1;
}

// [0x2f3760..0x2f37e8] // GlobalBlock struct @ 0x746898 | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x2f3760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(dispatch_queue_attr_make_with_qos_class, 0, 17, 0, arg3);
    r2 = DYCallSDK(dispatch_queue_create, "com.dy778.preview-install", r1, 0, arg3);
    g_data_0x88e880 = r2;
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserverForName:object:queue:usingBlock:), DYVal(NSBundleDidLoadNotification), 0, 0, __global_block_0x2f37e8);
    return r3;
}

// [0x2f37e8..0x2f38b4] // GlobalBlock struct @ 0x7468b8
DYVal __global_block_invoke_0x2f37e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(NSLoadedClasses));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x2f389c;

label_0x2f384c: ;
    if ((*DYVal(v8)) == DYVal(NSLoadedClasses)) goto label_0x2f385c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(isEqual:), @"AWELiveNewPreStreamViewController");
    if ((r5 & 1)) goto label_0x2f3898;
    r6 = DYMsg((*DYVal(v8))[0], @selector(isEqual:), @"AWELiveFeedStatusLabel");
    if ((r6 & 1)) goto label_0x2f3898;
    r7 = DYMsg(@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */], @selector(containsObject:), (*DYVal(v8))[0]);
    if (r7) goto label_0x2f3898;
    if ((0 + 1) < r3) goto label_0x2f3850;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x2f384c;
    goto label_0x2f389c;

label_0x2f3898: ;
    r9 = hook_or_fn_0x2f2938();
    if (stack_chk_guard != v8) goto label_0x2f38b0;
    return r2;

label_0x2f38b0: ;

label_0x2f3850: ;
label_0x2f385c: ;
label_0x2f389c: ;
    return (DYVal)DYVal();
}

// [0x2f38b4..0x2f39e0] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x2f38b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg0) goto label_0x2f39c4;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x2f39c4;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2f3928;
    r4 = DYMsg(arg0, @selector(objectForKey:), arg1);
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x2f39a4;
    r6 = DYMsg(arg0, @selector(class));
    r7 = DYCallSDK(NSSelectorFromString, arg1, r2, arg1, arg3);
    r8 = DYCallSDK(objc_opt_respondsToSelector, arg0, r7, arg1, arg3);
    if ((r8 & 1)) goto label_0x2f3980;
    r9 = DYMsg(arg1, @selector(UTF8String));
    r10 = DYCallSDK(class_getInstanceVariable, r6, r9, arg1, arg3);
    if (r10) goto label_0x2f3980;
    r11 = DYMsg(@"_", @selector(stringByAppendingString:), arg1);
    r12 = DYMsg(r11, @selector(UTF8String));
    r13 = DYCallSDK(class_getInstanceVariable, r6, r12, arg1, arg3);
    if (!r13) goto label_0x2f39c8;
    r14 = DYMsg(arg0, @selector(valueForKey:), arg1);
    r15 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x2f39c8;
    if (r12 != 1) goto label_0x2f39dc;
    r16 = DYCallSDK(objc_begin_catch, r14, r12, arg1, arg3);
    r17 = DYCallSDK(objc_end_catch, r16, r12, arg1, arg3);

label_0x2f39c4: ;
    return 0;

label_0x2f39dc: ;
    r18 = __Unwind_Resume();

label_0x2f3928: ;
label_0x2f3980: ;
label_0x2f39a4: ;
label_0x2f39c8: ;
    return (DYVal)DYVal();
}

// [0x2f39e0..0x2f3af0] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2f39e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal w9;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f3a24;
    r3 = DYMsg(arg0, @selector(stringValue));
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x2f3adc;
    r6 = DYMsg(r3, @selector(length));
    if (!r6) goto label_0x2f3adc;
    r7 = DYMsg(r3, @selector(UTF8String));
    if (!r7) goto label_0x2f3ae0;
    r8 = DYCallSDK(strlen, r7, r4, arg2, arg3);
    r9 = DYMsg(r3, @selector(lengthOfBytesUsingEncoding:), 4);
    if (r8 != r9) goto label_0x2f3adc;

label_0x2f3a60: ;
    if (!w9) goto label_0x2f3a78;
    if ((w9 - 0x3a) < -10) goto label_0x2f3adc;
    goto label_0x2f3a60;

label_0x2f3a78: ;
    r10 = ___error();
    *r10 = 0;
    r11 = DYCallSDK(strtoull, r7, &local_0x8, 10);
    r12 = ___error(r11, &local_0x8, 10);
    if ((*DYVal(r12)) == 34) goto label_0x2f3adc;
    if (0 == r7) goto label_0x2f3adc;
    if ((*0)) goto label_0x2f3ae0;
    if (((r11 >> 63) & 1)) goto label_0x2f3ae0;
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r11);
    goto label_0x2f3ae0;

label_0x2f3adc: ;
    return 0;

label_0x2f3a24: ;
label_0x2f3ae0: ;
    return (DYVal)DYVal();
}
