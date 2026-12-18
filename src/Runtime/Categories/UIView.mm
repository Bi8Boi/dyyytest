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
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    if (arg0[0xd8] != 1) goto label_0x2f1bd4;
    r3 = [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
    r4 = [arg0[0x28] badge];
    r5 = [arg0[0x28] durationBadge];
    r6 = DY_SDK_CALL(memcpy, &local_0x8, (arg0 + 0x58), 88, arg3);
    r7 = hook_or_fn_0x2ca158(&local_0x8, r4, r5, arg3);
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg0[0x30], 0x88bba9, r5, arg3);
    if (!r8) goto label_0x2f1b70;
    if (r8 == arg0[0x20]) goto label_0x2f1b70;
    r9 = [(id)r8 removeFromSuperview];

label_0x2f1b70: ;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x30], 0x88bba9, 1);
    r11 = [arg0[0x20] superview];
    if (r11 == arg0[0x30]) goto label_0x2f1ba4;
    r12 = [arg0[0x30] addSubview:arg0[0x20]];

label_0x2f1ba4: ;
    r13 = [arg0[0x30] bringSubviewToFront:arg0[0x20]];
    if (arg0[0xd8] != 1) goto label_0x2f1bd0;
    r14 = [arg0[0x28] overlaysCollapsed];
    goto label_0x2f1bd4;

label_0x2f1bd0: ;

label_0x2f1bd4: ;
    r15 = [arg0[0x20] setHidden:1];
    if (arg0[0xd9] != 1) goto label_0x2f1e00;
    r16 = [arg0[0x28] identityChoiceControl];
    r17 = [(id)r16 setFrame:CGRectMake(d0, d1, d2, d3)];
    r18 = hook_or_fn_0x191ba4(@"liveTools.cardIdentity.backgroundOpacity", 1);
    tmp19 = ((v9 != 0x7ff0000000000000) ? ((arg0[0xd9] >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    tmp20 = ((d0 <= 1) ? ((arg0[0xd9] >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) : (0 + 1));
    r21 = hook_or_fn_0x191bfc(@"liveTools.cardIdentity.backgroundColor", 1);
    r22 = [DAITheme cardBg];
    r23 = hook_or_fn_0x192304(r21, r22, 1);
    r24 = [(id)r23 colorWithAlphaComponent:1];
    r25 = [arg0[0x28] identityChoiceControl];
    r26 = [(id)r25 setBackgroundColor:r24];
    r27 = [UIColor separatorColor];
    r28 = [(id)r27 colorWithAlphaComponent:r24];
    r29 = [(id)r28 CGColor];
    r30 = [arg0[0x28] identityChoiceControl];
    r31 = [(id)r30 layer];
    r32 = [(id)r31 setBorderColor:r29];
    r33 = [arg0[0x28] guestIdentityButton];
    r34 = [(id)r33 setFrame:CGRectMake(2, 2, d2, 24)];
    r35 = [arg0[0x28] accountIdentityButton];
    r36 = [(id)r35 setFrame:CGRectMake(4, 2, d2, 24)];
    r37 = [arg0[0x28] identityChoiceControl];
    r38 = [(id)r37 superview];
    if (r38 == arg0[0x30]) goto label_0x2f1dc8;
    r39 = [(id)r37 identityChoiceControl];
    r40 = [(id)r37 addSubview:r39];

label_0x2f1dc8: ;
    r41 = [(id)v0 identityChoiceControl];
    r42 = [(id)r37 bringSubviewToFront:r41];
    if (arg0[0xd9] != 1) goto label_0x2f1e00;
    r43 = [arg0[0x28] overlaysCollapsed];
    goto label_0x2f1e04;

label_0x2f1e00: ;

label_0x2f1e04: ;
    r44 = [arg0[0x28] identityChoiceControl];
    r45 = [(id)r44 setHidden:1];
    r46 = [arg0[0x28] updateBadgeInteraction];
    return [CATransaction commit];
}

// [0x2f1e44..0x2f1ed0]
DYVal hook_or_fn_0x2f1e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8, v9;
    double d0 = 0.0, d1 = 0.0;
    if (v9 > 9218868437227405311) goto label_0x2f1ec8;
    if (((v8 > 9218868437227405311) & 1)) goto label_0x2f1ec8;
    if (d0 > d1) goto label_0x2f1ec8;
    if (d1 ls 0.0) goto label_0x2f1ec8;

label_0x2f1ec8: ;
    return v0;
}

// [0x2f1ed0..0x2f1f9c] // Refs: UIApplication
DYVal hook_or_fn_0x2f1ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!*(arg0 + 0x20)) goto label_0x2f1f58;
    r1 = [(id)*(arg0 + 0x20) active];
    if (!r1) goto label_0x2f1f4c;
    r2 = [(id)*(arg0 + 0x20) hostView];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x2f1f48;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 applicationState];
    if (!r5) goto label_0x2f1f6c;

label_0x2f1f4c: ;
    r6 = [(id)*(arg0 + 0x20) stopLayoutRetry];
    goto label_0x2f1f5c;
    r7 = [(id)arg1 invalidate];
    return arg1;

label_0x2f1f6c: ;
    r8 = [(id)*(arg0 + 0x20) layoutRetriesRemaining];
    if (!r8) goto label_0x2f1f4c;
    r9 = [(id)*(arg0 + 0x20) layoutRetriesRemaining];
    r10 = [(id)*(arg0 + 0x20) setLayoutRetriesRemaining:(r9 - 1)];
    r11 = [(id)*(arg0 + 0x20) scheduleRefresh];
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
    r1 = [(id)*(arg0 + 0x28) session];
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = [(id)r1 finishRequest:arg0[0x30] roomID:arg0[0x20] count:0 start:v5 at:v6];
    if (!r3) goto label_0x2f1ffc;
    r4 = [(id)*(arg0 + 0x28) setRoomAPI:0];
    r5 = [(id)*(arg0 + 0x28) setRequestTimeoutTimer:0];
    r6 = [(id)*(arg0 + 0x28) scheduleRefresh];

label_0x2f1ffc: ;
    return *(arg0 + 0x28);
}

// [0x2f2008..0x2f2088]
DYVal hook_or_fn_0x2f2008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x38);
}

// [0x2f2088..0x2f23c4] // Refs: NSDate, NSDictionary
DYVal hook_or_fn_0x2f2088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v2, v29, v30, v5, v6, v8;
    r1 = [(id)*(arg0 + 0x38) active];
    if (!r1) goto label_0x2f21a8;
    r2 = [(id)*(arg0 + 0x38) retired];
    if ((r2 & 1)) goto label_0x2f21a8;
    r3 = [(id)g_data_0x88bbb0 ownsMount:*(arg0 + 0x38)];
    if (!r3) goto label_0x2f21a8;
    r4 = [(id)*(arg0 + 0x38) session];
    r5 = [(id)r4 requestInFlight];
    if (!(r5 & 1)) goto label_0x2f21a0;
    r6 = [(id)*(arg0 + 0x38) session];
    r7 = [(id)r6 generation];
    if (r7 != arg0[0x40]) goto label_0x2f219c;
    r8 = [(id)*(arg0 + 0x38) session];
    r9 = [(id)r8 roomID];
    r10 = [(id)r9 isEqualToString:arg0[0x20]];
    if (!r10) goto label_0x2f21a8;
    r11 = hook_or_fn_0x2f5498(arg0[0x28], v30, arg0[0x20], arg3);
    if ((r11 & 1)) goto label_0x2f214c;
    r12 = hook_or_fn_0x2f5498(arg0[0x30], v30, arg0[0x20], arg3);
    if (!r12) goto label_0x2f21c0;

label_0x2f214c: ;
    r13 = [(id)*(arg0 + 0x38) session];
    r14 = DY_SDK_CALL(CACurrentMediaTime, r13);
    r15 = [(id)r13 suspendRequestsForVerificationAt:v2];
    r16 = [(id)*(arg0 + 0x38) requestTimeoutTimer];
    r17 = [(id)r16 invalidate];
    r18 = [(id)*(arg0 + 0x38) setRequestTimeoutTimer:0];
    r19 = [(id)*(arg0 + 0x38) setRoomAPI:0];
    r20 = [(id)*(arg0 + 0x38) scheduleRefresh];
    goto label_0x2f21a8;

label_0x2f21a0: ;

label_0x2f21a4: ;
    if ((*stack_chk_guard) != v8) goto label_0x2f23c0;
    return *(arg0 + 0x38);

label_0x2f21c0: ;
    if (!r16[0x28]) goto label_0x2f21d0;
    goto label_0x2f2318;
    r21 = hook_or_fn_0x2f460c(r16[0x30], r16[0x20]);
    r22 = hook_or_fn_0x2f44f8(r21, r16[0x20]);
    if (!r22) goto label_0x2f2204;
    goto label_0x2f2310;
    r23 = [(id)r21 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (!r23) goto label_0x2f22fc;

label_0x2f2228: ;
    if ((*v8) == (*r16[0x28])) goto label_0x2f2238;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x2f2238: ;
    r25 = [NSDictionary class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r25);
    if (!(r26 & 1)) goto label_0x2f22e0;
    r27 = [@[@"onlineCountByIM", @"userCount", @"user_count"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r27) goto label_0x2f22e0;

label_0x2f2270: ;
    if ((*v8) == (*v8)) goto label_0x2f2288;
    r28 = DY_SDK_CALL(objc_enumerationMutation, @[@"onlineCountByIM", @"userCount", @"user_count"]);

label_0x2f2288: ;
    r29 = hook_or_fn_0x2f38b4(v8[0], v8[0]);
    r30 = hook_or_fn_0x2f39e0(r29, v8[0]);
    if (r30) goto label_0x2f2308;
    if ((0 + 1) < r27) goto label_0x2f2274;
    r31 = [@[@"onlineCountByIM", @"userCount", @"user_count"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r31) goto label_0x2f2270;
    if ((0 + 1) < r23) goto label_0x2f222c;
    r32 = [(id)r21 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xf0) count:16];
    if (r32) goto label_0x2f2228;
    goto label_0x2f2310;

label_0x2f2318: ;
    r33 = [NSDate date];
    r34 = [(id)r33 timeIntervalSince1970];
    if (r16[0x28]) goto label_0x2f2350;
    r35 = hook_or_fn_0x2f4b2c(r16[0x30], r16[0x20]);

label_0x2f2350: ;
    r36 = [(id)*(arg0 + 0x38) session];
    r37 = DY_SDK_CALL(CACurrentMediaTime, r36);
    r38 = [(id)r36 finishRequest:r16[0x40] roomID:r16[0x20] count:0 start:v5 at:v6];
    if (!r38) goto label_0x2f23b8;
    r39 = [(id)*(arg0 + 0x38) requestTimeoutTimer];
    r40 = [(id)r39 invalidate];
    r41 = [(id)*(arg0 + 0x38) setRequestTimeoutTimer:0];
    r42 = [(id)*(arg0 + 0x38) setRoomAPI:0];
    r43 = [(id)*(arg0 + 0x38) scheduleRefresh];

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
    r1 = [(id)*(arg0 + 0x20) scheduleRefresh];
    goto label_0x2f23ec;
    r2 = [(id)arg1 invalidate];
    return arg1;

label_0x2f23e8: ;
label_0x2f23ec: ;
    return (DYVal)DYVal();
}

// [0x2f23fc..0x2f2468]
DYVal hook_or_fn_0x2f23fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)*(arg0 + 0x20) active];
    if (!r1) goto label_0x2f241c;
    r2 = [(id)*(arg0 + 0x20) refresh];

label_0x2f241c: ;
    r3 = [(id)*(arg0 + 0x20) setRefreshScheduled:0];
    if (0) goto label_0x2f2438;
    return *(arg0 + 0x20);

label_0x2f2438: ;
    r4 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2f2450;
    if (!0) goto label_0x2f2454;

label_0x2f2450: ;
    r5 = DY_SDK_CALL(objc_end_catch);
    r6 = __Unwind_Resume(r4);
    r7 = DY_SDK_CALL(objc_terminate, r6);
    r8 = DY_SDK_CALL(objc_begin_catch, r7);
    goto label_0x2f2420;

label_0x2f2420: ;
label_0x2f2454: ;
    return (DYVal)DYVal();
}

// [0x2f2468..0x2f24a4]
DYVal hook_or_fn_0x2f2468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x2f2490;
    r1 = [(id)*(arg0 + 0x20) checkVisibilityAfterTransition];
    goto label_0x2f2494;
    r2 = [(id)arg1 invalidate];
    return arg1;

label_0x2f2490: ;
label_0x2f2494: ;
    return (DYVal)DYVal();
}

// [0x2f24a4..0x2f2510]
DYVal hook_or_fn_0x2f24a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)*(arg0 + 0x20) active];
    if (!r1) goto label_0x2f2500;
    r2 = [(id)*(arg0 + 0x20) disappearanceGeneration];
    if (r2 != arg0[0x28]) goto label_0x2f2500;
    r3 = [(id)*(arg0 + 0x20) setTransitionInProgress:0];
    r4 = [(id)arg1 isCancelled];
    if (!r4) goto label_0x2f24f8;
    r5 = [(id)*(arg0 + 0x20) cancelDisappearance];
    r6 = [(id)*(arg0 + 0x20) scheduleRefresh];
    goto label_0x2f2500;

label_0x2f24f8: ;
    r7 = [(id)*(arg0 + 0x20) checkVisibilityAfterTransition];
    return arg1;

label_0x2f2500: ;
    return (DYVal)DYVal();
}

// [0x2f2510..0x2f254c]
DYVal hook_or_fn_0x2f2510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x20);
}

// [0x2f254c..0x2f2588]
DYVal hook_or_fn_0x2f254c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x20);
}

// [0x2f2588..0x2f25c4]
DYVal hook_or_fn_0x2f2588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x20);
}

// [0x2f25c4..0x2f25e8]
DYVal hook_or_fn_0x2f25c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) resumeForApplicationState];
    return *(arg0 + 0x20);
}

// [0x2f25e8..0x2f260c]
DYVal hook_or_fn_0x2f25e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) pauseForApplicationState];
    return *(arg0 + 0x20);
}

// [0x2f260c..0x2f2640]
DYVal hook_or_fn_0x2f260c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) updateBadgeInteraction];
    r2 = [(id)*(arg0 + 0x20) scheduleRefresh];
    return *(arg0 + 0x20);
}

// [0x2f274c..0x2f2938] // Refs: NSThread
DYVal hook_or_fn_0x2f274c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x2f2920;
    r2 = [(id)arg0 length];
    if (!r2) goto label_0x2f2920;
    r3 = hook_or_fn_0x190cc4(@"liveTools.cardIdentity", v30, arg2, arg3);
    if (!r3) goto label_0x2f2920;
    r4 = [(id)g_data_0x88bbb0 allMounts];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r5) goto label_0x2f291c;

label_0x2f27bc: ;
    if ((*v8) == g_data_0x88b000) goto label_0x2f27cc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x2f27cc: ;
    r7 = [v8[0] retired];
    if ((r7 & 1)) goto label_0x2f28e0;
    r8 = [v8[0] hostView];
    r9 = [(id)r8 window];
    if (!r9) goto label_0x2f28dc;
    r10 = [v8[0] cardGuestChoice];
    if (!r10) goto label_0x2f28d8;
    r11 = [v8[0] cardGuestChoiceRoomID];
    r12 = [(id)r11 isEqualToString:arg0];
    if (!r12) goto label_0x2f28d0;
    r13 = [v8[0] session];
    r14 = [(id)r13 roomID];
    r15 = [(id)r14 isEqualToString:arg0];
    if (!r15) goto label_0x2f28c4;
    r16 = [v8[0] controller];
    r17 = [v8[0] hostView];
    r18 = hook_or_fn_0x2f10cc(r16, r17, arg0);
    if (r18) goto label_0x2f28fc;
    goto label_0x2f28e0;
    if ((0 + 1) < r5) goto label_0x2f27c0;
    r19 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r19) goto label_0x2f27bc;
    goto label_0x2f291c;

label_0x2f28fc: ;
    r20 = [v8[0] cardGuestChoice];
    r21 = [(id)r20 boolValue];
    r22 = hook_or_fn_0x2db994(arg0, r21);
    if ((*stack_chk_guard) != v8) goto label_0x2f2934;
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
    return DY_SDK_CALL(dispatch_async, g_data_0x88e880, __global_block_0x2f2980);

label_0x2f295c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e878, __global_block_0x2f3760);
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
    r1 = [NSMutableArray new];
    g_data_0x88e890 = r1;
    if (g_data_0x88e888) goto label_0x2f2a0c;
    r2 = [NSMutableSet set];
    g_data_0x88e888 = r2;
    r3 = [@[@"configureWithModel:", @"setModel:", @"setViewModel:"] countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x2f2a70;

label_0x2f2a38: ;

label_0x2f2a3c: ;
    if ((*v8) == (*g_data_0x88e888)) goto label_0x2f2a4c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"configureWithModel:", @"setModel:", @"setViewModel:"]);

label_0x2f2a4c: ;
    r5 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 64, 3);
    if ((0 + 1) < r3) goto label_0x2f2a3c;
    r6 = [@[@"configureWithModel:", @"setModel:", @"setViewModel:"] countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xe0) count:16];
    if (r6) goto label_0x2f2a38;
    r7 = [@[@"setRoomEntered:", @"setWillEnterLiveRoom:"] countByEnumeratingWithState:&local_0x280 objects:&local_0x780 count:16];
    if (!r7) goto label_0x2f2ae0;

label_0x2f2aa0: ;

label_0x2f2aa4: ;
    if ((*v8) == (*v8)) goto label_0x2f2ab4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"setRoomEntered:", @"setWillEnterLiveRoom:"]);

label_0x2f2ab4: ;
    r9 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 66, 0);
    if ((0 + 1) < r7) goto label_0x2f2aa4;
    r10 = [@[@"setRoomEntered:", @"setWillEnterLiveRoom:"] countByEnumeratingWithState:&local_0x280 objects:&local_0x780 count:16];
    if (r10) goto label_0x2f2aa0;
    r11 = [@[@"prepareForDisplay"] countByEnumeratingWithState:&local_0x240 objects:&local_0x700 count:16];
    if (!r11) goto label_0x2f2b54;

label_0x2f2b10: ;

label_0x2f2b14: ;
    if ((*v8) == (*v8)) goto label_0x2f2b24;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"prepareForDisplay"]);

label_0x2f2b24: ;
    r13 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 0, 1);
    if ((0 + 1) < r11) goto label_0x2f2b14;
    r14 = [@[@"prepareForDisplay"] countByEnumeratingWithState:&local_0x240 objects:&local_0x700 count:16];
    if (r14) goto label_0x2f2b10;
    r15 = [@[@"pageWillAppear:", @"pageDidAppear:", @"viewWillAppear:", @"viewDidAppear:"] countByEnumeratingWithState:&local_0x200 objects:&local_0x680 count:16];
    if (!r15) goto label_0x2f2bc8;

label_0x2f2b84: ;

label_0x2f2b88: ;
    if ((*v8) == (*v8)) goto label_0x2f2b98;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"pageWillAppear:", @"pageDidAppear:", @"viewWillAppear:", @"viewDidAppear:"]);

label_0x2f2b98: ;
    r17 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 66, 1);
    if ((0 + 1) < r15) goto label_0x2f2b88;
    r18 = [@[@"pageWillAppear:", @"pageDidAppear:", @"viewWillAppear:", @"viewDidAppear:"] countByEnumeratingWithState:&local_0x200 objects:&local_0x680 count:16];
    if (r18) goto label_0x2f2b84;
    r19 = [@[@"pageWillDisappear:", @"pageDidDisappear:", @"viewWillDisappear:", @"viewDidDisappear:"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x600 count:16];
    if (!r19) goto label_0x2f2c34;

label_0x2f2bf4: ;

label_0x2f2bf8: ;
    if ((*v8) == (*v8)) goto label_0x2f2c08;
    r20 = DY_SDK_CALL(objc_enumerationMutation, @[@"pageWillDisappear:", @"pageDidDisappear:", @"viewWillDisappear:", @"viewDidDisappear:"]);

label_0x2f2c08: ;
    r21 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 66, 2);
    if ((0 + 1) < r19) goto label_0x2f2bf8;
    r22 = [@[@"pageWillDisappear:", @"pageDidDisappear:", @"viewWillDisappear:", @"viewDidDisappear:"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x600 count:16];
    if (r22) goto label_0x2f2bf4;

label_0x2f2c34: ;
    r23 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", @"didEndDisplaying", 0, 2);
    r24 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", @"viewDidLayoutSubviews", 0, 0);
    r25 = [@[@"prepareForReuse", @"reset"] countByEnumeratingWithState:&local_0x180 objects:&local_0x580 count:16];
    if (!r25) goto label_0x2f2ccc;

label_0x2f2c8c: ;

label_0x2f2c90: ;
    if ((*v8) == (*v8)) goto label_0x2f2ca0;
    r26 = DY_SDK_CALL(objc_enumerationMutation, @[@"prepareForReuse", @"reset"]);

label_0x2f2ca0: ;
    r27 = hook_or_fn_0x2f2f84(@"AWELiveNewPreStreamViewController", v8[0], 0, 4);
    if ((0 + 1) < r25) goto label_0x2f2c90;
    r28 = [@[@"prepareForReuse", @"reset"] countByEnumeratingWithState:&local_0x180 objects:&local_0x580 count:16];
    if (r28) goto label_0x2f2c8c;

label_0x2f2ccc: ;
    r29 = hook_or_fn_0x2f2f84(@"AWELiveFeedStatusLabel", @"setViewModel:", 64, 0);
    r30 = [@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"] countByEnumeratingWithState:&local_0x140 objects:&local_0x500 count:16];
    if (!r30) goto label_0x2f2d50;

label_0x2f2d14: ;

label_0x2f2d18: ;
    if ((*v8) == (*v8)) goto label_0x2f2d28;
    r31 = DY_SDK_CALL(objc_enumerationMutation, @[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"]);

label_0x2f2d28: ;
    r32 = hook_or_fn_0x2f2f84(@"AWELiveFeedStatusLabel", v8[0], 0, 0);
    if ((0 + 1) < r30) goto label_0x2f2d18;
    r33 = [@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"] countByEnumeratingWithState:&local_0x140 objects:&local_0x500 count:16];
    if (r33) goto label_0x2f2d14;

label_0x2f2d50: ;
    r34 = [NSMutableArray array];
    r35 = [@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */] countByEnumeratingWithState:&local_0x100 objects:&local_0x480 count:16];
    if (!r35) goto label_0x2f2de0;

label_0x2f2d90: ;

label_0x2f2d94: ;
    if ((*v8) == (*v8)) goto label_0x2f2da4;
    r36 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */]);

label_0x2f2da4: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x2f2dc4;
    r37 = hook_or_fn_0x2f3000(DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r37) goto label_0x2f2dc4;
    r38 = [(id)r34 addObject:NSClassFromString(v8[0])];
    if ((0 + 1) < r35) goto label_0x2f2d94;
    r39 = [@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */] countByEnumeratingWithState:&local_0x100 objects:&local_0x480 count:16];
    if (r39) goto label_0x2f2d90;
    r40 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0xd8, &local_0x100, &local_0x480);
    r41 = [@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */] countByEnumeratingWithState:&local_0x90 objects:&local_0x400 count:16];
    if (!r41) goto label_0x2f2f60;

label_0x2f2e54: ;
    if ((*v8) == g_data_0x2f3044) goto label_0x2f2e64;
    r42 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */]);

label_0x2f2e64: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x2f2f44;
    r43 = hook_or_fn_0x2f3000(DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r43) goto label_0x2f2f44;
    r44 = [@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"] countByEnumeratingWithState:&local_0x50 objects:&local_0x380 count:16];
    if (!r44) goto label_0x2f2ed4;

label_0x2f2e98: ;
    if ((*v8) == (*v8)) goto label_0x2f2ea8;
    r45 = DY_SDK_CALL(objc_enumerationMutation, @[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"]);

label_0x2f2ea8: ;
    r46 = hook_or_fn_0x2f2f84(v8[0], v8[0], 0, 0);
    if ((0 + 1) < r44) goto label_0x2f2e9c;
    r47 = [@[@"layoutSubviews", @"didMoveToWindow", @"didMoveToSuperview"] countByEnumeratingWithState:&local_0x50 objects:&local_0x380 count:16];
    if (r47) goto label_0x2f2e98;
    r48 = [@[@"setModel:", @"setViewModel:", @"setRoomModel:", @"setAwemeModel:", @"setCellModel:", @"configureWithModel:", @"updateWithModel:", @"updateWithViewModel:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x300 count:16];
    if (!r48) goto label_0x2f2f2c;

label_0x2f2ef0: ;
    if ((*v8) == (*v8)) goto label_0x2f2f00;
    r49 = DY_SDK_CALL(objc_enumerationMutation, @[@"setModel:", @"setViewModel:", @"setRoomModel:", @"setAwemeModel:", @"setCellModel:", @"configureWithModel:", @"updateWithModel:", @"updateWithViewModel:"]);

label_0x2f2f00: ;
    r50 = hook_or_fn_0x2f2f84(v8[0], v8[0], 64, 3);
    if ((0 + 1) < r48) goto label_0x2f2ef4;
    r51 = [@[@"setModel:", @"setViewModel:", @"setRoomModel:", @"setAwemeModel:", @"setCellModel:", @"configureWithModel:", @"updateWithModel:", @"updateWithViewModel:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x300 count:16];
    if (r51) goto label_0x2f2ef0;

label_0x2f2f2c: ;
    r52 = hook_or_fn_0x2f2f84(v8[0], @"prepareForReuse", 0, 4);
    if ((0 + 1) < r41) goto label_0x2f2e58;
    r53 = [@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */] countByEnumeratingWithState:&local_0x90 objects:&local_0x400 count:16];
    if (r53) goto label_0x2f2e54;
    r54 = hook_or_fn_0x2f306c(r34, @"prepareForReuse", &local_0x90, &local_0x400);
    if ((*stack_chk_guard) != v8) goto label_0x2f2f80;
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
    r1 = [(id)g_data_0x88e890 addObject:&local_0x0];
    return arg0;
}

// [0x2f3000..0x2f3044] // Refs: UIView
DYVal hook_or_fn_0x2f3000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x2f3034;

label_0x2f3018: ;
    r1 = [UIView class];
    if (arg0 == r1) goto label_0x2f3034;
    r2 = DY_SDK_CALL(class_getSuperclass, arg0);
    if (r2) goto label_0x2f3018;

label_0x2f3034: ;
    return (r2 != 0);
}

// [0x2f3044..0x2f306c]
DYVal hook_or_fn_0x2f3044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] copy];
    g_data_0x88bbb8 = r1;
    return g_data_0x88bbb8;
}

// [0x2f306c..0x2f3130]
DYVal hook_or_fn_0x2f306c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v21;
    r1 = [(id)arg0 count];
    if (v21 >= r1) goto label_0x2f30f4;
    g_data_0x88e898 = (g_data_0x88e898 + 1);
    r2 = [(id)g_data_0x88e890 objectAtIndexedSubscript:g_data_0x88e898];
    return (r2[0x10])(r2, arg1, g_data_0x88e898, arg3);
    r3 = DY_SDK_CALL(dispatch_time, 0, 0x7a1200, g_data_0x88e898, arg3);
    return DY_SDK_CALL(dispatch_after, r3, g_data_0x88e880, __global_block_0x2f3130, arg3);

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
    r1 = DY_SDK_CALL(NSSelectorFromString, v20, v30, arg2, arg3);
    r2 = [(id)v19 stringByAppendingFormat:@".%@"];
    r3 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, v19), r1, @".%@", arg3);
    if (!r3) goto label_0x2f3334;
    r4 = [(id)g_data_0x88e888 containsObject:r2];
    if ((r4 & 1)) goto label_0x2f3334;
    r5 = DY_SDK_CALL(method_getTypeEncoding, r3, r1, r2, arg3);
    r6 = [NSMethodSignature signatureWithObjCTypes:r5];
    r7 = [(id)r6 methodReturnType];
    if ((*r7) != 0x76) goto label_0x2f3330;
    r8 = [(id)r6 numberOfArguments];
    if (r8 != ((arg0[0x38] == 0) ? 2 : (2 + 1))) goto label_0x2f3330;
    if (!arg0[0x38]) goto label_0x2f3204;
    r9 = [(id)r6 getArgumentTypeAtIndex:2];
    if ((*r9) != arg0[0x38]) goto label_0x2f3330;

label_0x2f3204: ;
    if (arg0[0x38] == 0x42) goto label_0x2f3294;
    if (arg0[0x38] != 64) goto label_0x2f32c8;
    r10 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8);
    goto label_0x2f32f4;

label_0x2f3294: ;
    r11 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8);
    goto label_0x2f32f4;

label_0x2f32c8: ;
    r12 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8);
    r13 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, v19), r1, r12, 0x2f3734);
    if (!r13) goto label_0x2f3320;
    r14 = [(id)g_data_0x88e888 addObject:r2];
    goto label_0x2f3324;
    r15 = DY_SDK_CALL(imp_removeBlock, r12, r1, r2, 0x2f3734);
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
    r1 = [arg0[0x20] isEqual:@"AWELiveFeedStatusLabel"];
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x2f33e4;
    if ((r1 & 1)) goto label_0x2f33e4;
    if (arg0[0x30] != 4) goto label_0x2f33e4;
    r3 = hook_or_fn_0x2f0eec(arg1, 0, @"AWELiveFeedStatusLabel", arg3);
    r4 = [(id)r3 hostView];
    r5 = hook_or_fn_0x2f1064(arg1, r4, @"AWELiveFeedStatusLabel", arg3);
    if (!r5) goto label_0x2f33e0;
    r6 = [(id)r3 deactivate];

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
    r9 = [NSThread isMainThread];
    if (!r9) goto label_0x2f35d0;
    if (!(r1 & 1)) goto label_0x2f34c0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController")) goto label_0x2f3598;
    if (!arg1) goto label_0x2f34b4;

label_0x2f3458: ;
    r10 = [UIViewController class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r10);
    if (!(r11 & 1)) goto label_0x2f3498;
    if (!arg1) goto label_0x2f3498;
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if ((r12 & 1)) goto label_0x2f34b8;
    r13 = [(id)arg1 parentViewController];
    if (r13) goto label_0x2f3474;

label_0x2f3498: ;
    r14 = [(id)arg1 nextResponder];
    if (r14) goto label_0x2f3458;

label_0x2f34b4: ;
    goto label_0x2f359c;

label_0x2f34c0: ;
    if (DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController")[0x30] != 3) goto label_0x2f35f0;
    r15 = hook_or_fn_0x2f0eec(arg1, 0);
    if (!r15) goto label_0x2f35ec;
    r16 = [(id)r15 hostView];
    r17 = hook_or_fn_0x2f1064(arg1, r16);
    if (!r17) goto label_0x2f35ec;
    r18 = [(id)r15 currentSources];
    r19 = [(id)r15 statusLabel];
    r20 = hook_or_fn_0x2f3f94(r18, r19, &local_0x8);
    r21 = [(id)r16 length];
    if (!r21) goto label_0x2f3584;
    r22 = [(id)r15 session];
    r23 = [(id)r22 roomID];
    r24 = [(id)r16 isEqualToString:r23];
    if (!(r24 & 1)) goto label_0x2f35e0;
    r25 = [(id)r16 length];
    if (r25) goto label_0x2f35e8;
    r26 = [(id)r15 hideBadges];
    goto label_0x2f35e8;

label_0x2f3598: ;
    r27 = hook_or_fn_0x2f0eec(0, 1);
    r28 = [(id)r27 setStatusLabel:arg1];
    r29 = [(id)r27 scheduleRefresh];

label_0x2f35c4: ;

label_0x2f35cc: ;
    return arg1;

label_0x2f35e0: ;
    r30 = [(id)r15 clearContent];
    r31 = [UIView class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r31);
    if (!(r32 & 1)) goto label_0x2f365c;
    if (r27[0x30] == 4) goto label_0x2f35d0;
    r33 = hook_or_fn_0x2f0eec(arg1, 0);
    r34 = [(id)arg1 window];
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
    if ((v8 - 1) hi 3) goto label_0x2f36a8;
    return ((0x2f35d0 + (0x5c22e3[(v8 - 1)] << 2)))();
    r39 = hook_or_fn_0x2f3730(arg1);
    goto label_0x2f35d0;
    r40 = hook_or_fn_0x2f0eec(arg1, 0);
    r41 = [(id)r40 beginDisappearance];
    goto label_0x2f36c0;
    r42 = hook_or_fn_0x2f0eec(arg1, 0);
    r43 = [(id)r42 scheduleRefresh];

label_0x2f36c0: ;
    goto label_0x2f35cc;

label_0x2f36c8: ;
    r44 = [(id)r42 hostView];
    r45 = [(id)r44 window];
    if (r45) goto label_0x2f36fc;

label_0x2f36f4: ;
    r46 = [(id)r42 deactivate];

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
    r2 = [(id)r1 activate];
    return r1;
}

// [0x2f3760..0x2f37e8] // GlobalBlock struct @ 0x746898 | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x2f3760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(dispatch_queue_attr_make_with_qos_class, 0, 17, 0, arg3);
    r2 = DY_SDK_CALL(dispatch_queue_create, "com.dy778.preview-install", r1, 0, arg3);
    g_data_0x88e880 = r2;
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 addObserverForName:(*NSBundleDidLoadNotification) object:0 queue:0 usingBlock:__global_block_0x2f37e8];
    return r3;
}

// [0x2f37e8..0x2f38b4] // GlobalBlock struct @ 0x7468b8
DYVal __global_block_invoke_0x2f37e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*NSLoadedClasses)];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2f389c;

label_0x2f384c: ;
    if ((*v8) == (*NSLoadedClasses)) goto label_0x2f385c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] isEqual:@"AWELiveNewPreStreamViewController"];
    if ((r5 & 1)) goto label_0x2f3898;
    r6 = [(*v8)[0] isEqual:@"AWELiveFeedStatusLabel"];
    if ((r6 & 1)) goto label_0x2f3898;
    r7 = [@[@"AWEAwemeLiveTableViewCell", @"AWEAwemeLiveCollectionViewCell", @"AWEFeedLiveStreamTableViewCell", @"AWELivePreviewStreamCardView", @"AWELivePreviewStreamOptCardView", @"AWELivePreCardView", @"AWENearbyC2FeedLiveCardContainerView", @"AWENearbyCardLiveCell", @"AWEUserLiveCollectionViewCell", @"AWEProfileMixLiveListCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell", @"AWELiveAcqCastSearchLiveStreamCell", /* +9 more */] containsObject:(*v8)[0]];
    if (r7) goto label_0x2f3898;
    if ((0 + 1) < r3) goto label_0x2f3850;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x2f384c;
    goto label_0x2f389c;

label_0x2f3898: ;
    r9 = hook_or_fn_0x2f2938();
    if ((*stack_chk_guard) != v8) goto label_0x2f38b0;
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
    r1 = [NSNull null];
    if (arg0 == r1) goto label_0x2f39c4;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2f3928;
    r4 = [(id)arg0 objectForKey:arg1];
    r5 = [NSNull null];
    goto label_0x2f39a4;
    r6 = [(id)arg0 class];
    r7 = DY_SDK_CALL(NSSelectorFromString, arg1, r2, arg1, arg3);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r7, arg1, arg3);
    if ((r8 & 1)) goto label_0x2f3980;
    r9 = [(id)arg1 UTF8String];
    r10 = DY_SDK_CALL(class_getInstanceVariable, r6, r9, arg1, arg3);
    if (r10) goto label_0x2f3980;
    r11 = [@"_" stringByAppendingString:arg1];
    r12 = [(id)r11 UTF8String];
    r13 = DY_SDK_CALL(class_getInstanceVariable, r6, r12, arg1, arg3);
    if (!r13) goto label_0x2f39c8;
    r14 = [(id)arg0 valueForKey:arg1];
    r15 = [NSNull null];
    goto label_0x2f39c8;
    if (r12 != 1) goto label_0x2f39dc;
    r16 = DY_SDK_CALL(objc_begin_catch, r14, r12, arg1, arg3);
    r17 = DY_SDK_CALL(objc_end_catch, r16, r12, arg1, arg3);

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
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f3a24;
    r3 = [(id)arg0 stringValue];
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x2f3adc;
    r6 = [(id)r3 length];
    if (!r6) goto label_0x2f3adc;
    r7 = [(id)r3 UTF8String];
    if (!r7) goto label_0x2f3ae0;
    r8 = DY_SDK_CALL(strlen, r7, r4, arg2, arg3);
    r9 = [(id)r3 lengthOfBytesUsingEncoding:4];
    if (r8 != r9) goto label_0x2f3adc;

label_0x2f3a60: ;
    if (!w9) goto label_0x2f3a78;
    if ((w9 - 0x3a) < -10) goto label_0x2f3adc;
    goto label_0x2f3a60;

label_0x2f3a78: ;
    r10 = ___error();
    *r10 = 0;
    r11 = DY_SDK_CALL(strtoull, r7, &local_0x8, 10);
    r12 = ___error(r11, &local_0x8, 10);
    if ((*r12) == 34) goto label_0x2f3adc;
    if (0 == r7) goto label_0x2f3adc;
    if ((*0)) goto label_0x2f3ae0;
    if (((r11 >> 63) & 1)) goto label_0x2f3ae0;
    r13 = [NSNumber numberWithLongLong:r11];
    goto label_0x2f3ae0;

label_0x2f3adc: ;
    return 0;

label_0x2f3a24: ;
label_0x2f3ae0: ;
    return (DYVal)DYVal();
}
