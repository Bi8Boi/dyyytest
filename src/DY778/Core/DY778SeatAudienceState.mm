// ============================================================================
//  DY778SeatAudienceState.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778SeatAudienceState : NSObject
//  Layout    : Binary Class @ 0x886b78 | Instance Size: 96 bytes
//  Members   : 12 ivars, 12 properties, 31 methods, 8 helper/hook funcs
//  Class Refs: DY778PKNodes, DY778SeatAudienceBinding, DY778SeatAudienceReading, HTSLiveRoomAPI, IESLiveDIManager, IESLiveInteractionFanTicketView, IESLiveMediaMultiLinkerInfoView, IESLivePKComponentInteractScore (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x345b3c..0x345dec] // Refs: IESLiveDIManager, NSMethodSignature
DYVal hook_or_fn_0x345b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(provider));
    r2 = hook_or_fn_0x2f751c(r1, @"room", arg2, arg3);
    r3 = DYMsg(arg0, @selector(roomID));
    r4 = hook_or_fn_0x347608(r2, r3, arg2, arg3);
    if (r4) goto label_0x345dcc;
    r5 = DYMsg(arg0, @selector(owner));
    r6 = DYMsg(arg0, @selector(roomID));
    r7 = DYCallSDK(NSProtocolFromString, @"IESLiveInteractDynamicContainerProvider", r3, arg2, arg3);
    r8 = DYCallSDK(NSSelectorFromString, @"objectforProtocol:withContextAtttacher:", r3, arg2, arg3);
    r9 = DYCallSDK(class_getClassMethod, DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r8, arg2, arg3);
    if (!r7) goto label_0x345cec;
    if (!r9) goto label_0x345cec;
    r10 = DYCallSDK(method_getTypeEncoding, r9, r8, arg2, arg3);
    r11 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r10);
    r12 = DYMsg(r11, @selector(numberOfArguments));
    if (r12 != 4) goto label_0x345ce8;
    r13 = DYMsg(r11, @selector(methodReturnType));
    if ((*DYVal(r13)) != 64) goto label_0x345ce8;
    r14 = DYMsg(r11, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r14)) != 64) goto label_0x345ce8;
    r15 = DYMsg(r11, @selector(getArgumentTypeAtIndex:), 3);
    if ((*DYVal(r15)) != 64) goto label_0x345ce8;
    r16 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveDIManager"), r8, r7);
    r17 = hook_or_fn_0x2f751c(r16, @"room", r7, r5);
    r18 = hook_or_fn_0x347608(r17, r6, r7, r5);
    if (!r18) goto label_0x345cc8;
    if (!r18) goto label_0x345cec;
    goto label_0x345dac;
    if (r6 != 1) goto label_0x345de8;
    r19 = DYCallSDK(objc_begin_catch, r11, r6, r7, r5);
    r20 = DYCallSDK(objc_end_catch, r19, r6, r7, r5);

label_0x345cec: ;
    r21 = DYMsg(g_data_0x88ed78, @selector(allObjects));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r22) goto label_0x345da0;

label_0x345d2c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x345d3c;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x345d3c: ;
    r24 = hook_or_fn_0x2f751c(v8[0], @"dynamicContainerProvider");
    r25 = hook_or_fn_0x2f751c(r24, @"room");
    r26 = hook_or_fn_0x347608(r25, r6);
    if (r26) goto label_0x345da4;
    if ((0 + 1) < r22) goto label_0x345d30;
    r27 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r27) goto label_0x345d2c;

label_0x345da0: ;
    r28 = DYMsg(arg0, @selector(setProvider:), 0);
    if (stack_chk_guard != v8) goto label_0x345de4;
    return 0;

label_0x345de4: ;

label_0x345de8: ;
    r29 = __Unwind_Resume();

label_0x345cc8: ;
label_0x345ce8: ;
label_0x345d30: ;
label_0x345da4: ;
label_0x345dac: ;
label_0x345dcc: ;
    return (DYVal)DYVal();
}

// [0x345dec..0x345fac] // Refs: DY778SeatAudienceBinding
DYVal hook_or_fn_0x345dec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2, v25, v4, v5;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (r1 > 31) goto label_0x345f84;
    r2 = hook_or_fn_0x345fec(arg1, arg0[0x28], arg2, arg3);
    if (!r2) goto label_0x345f84;
    r3 = hook_or_fn_0x346198(arg1, arg0[0x28], arg2, arg3);
    r4 = DYCallSDK(CGRectIsEmpty, r3, arg0[0x28], arg2, arg3);
    if ((r4 & 1)) goto label_0x345f84;
    r5 = DYMsg(r4, @selector(roomID));
    r6 = hook_or_fn_0x3481dc(v4, v25, r5, 0);
    if (!r6) goto label_0x345f80;
    r7 = DYMsg(objc_getClass("DY778SeatAudienceBinding"), @selector(new));
    r8 = DYMsg(r7, @selector(setSeat:), arg1);
    r9 = DYMsg(r7, @selector(setGift:), arg2);
    if (!arg3) goto label_0x345ed4;
    r10 = DYMsg(((v5 == 0) ? DYVal(NSArray0__struct ) : DYVal(v5)), @selector(arrayByAddingObject:), arg3);
    goto label_0x345ed8;

label_0x345ed4: ;
    r11 = DYMsg(r7, @selector(setAvoid:), v5);
    if (!arg3) goto label_0x345ee8;

label_0x345ee8: ;
    r12 = DYMsg(r7, @selector(setBounds:), v2);
    r13 = hook_or_fn_0x348134(v4);
    r14 = DYMsg(r7, @selector(setUid:), r13);
    r15 = DYMsg(r7, @selector(setRoomID:), r6);
    r16 = DYMsg(arg0[0x38], @selector(roomID));
    r17 = DYMsg(r6, @selector(isEqual:), r16);
    if (!r17) goto label_0x345f44;
    goto label_0x345f5c;
    r18 = hook_or_fn_0x2f751c(v4, @"room", r16);
    r19 = DYMsg(r7, @selector(setRoom:), r18);
    if ((r17 & 1)) goto label_0x345f6c;
    r20 = DYMsg(arg0[0x20], @selector(addObject:), r7);
    return arg1;

label_0x345ed8: ;
label_0x345f44: ;
label_0x345f5c: ;
label_0x345f6c: ;
label_0x345f80: ;
label_0x345f84: ;
    return (DYVal)DYVal();
}

// [0x345fac..0x345fec] // Refs: UIView
DYVal hook_or_fn_0x345fac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    r1 = hook_or_fn_0x2f751c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    return ((cond != 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x345fec..0x346104]
DYVal hook_or_fn_0x345fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x346058;
    if (!arg0) goto label_0x346050;
    if (!arg1) goto label_0x346050;
    if (arg0 == arg1) goto label_0x346074;
    r2 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!(r2 & 1)) goto label_0x346058;
    goto label_0x34607c;

label_0x34605c: ;
    return 0;

label_0x346074: ;
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYCallSDK(CGRectIsEmpty, r3);
    if ((r4 & 1)) goto label_0x34605c;
    if (!arg0) goto label_0x3460d8;
    r5 = DYMsg(arg0, @selector(isHidden));
    if ((r5 & 1)) goto label_0x3460e0;
    r6 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x3460e0;
    if (arg0 == arg1) goto label_0x3460e8;
    r7 = DYMsg(arg0, @selector(superview));
    if (r7) goto label_0x3460a0;

label_0x3460d8: ;
    goto label_0x3460f0;

label_0x3460e0: ;
    goto label_0x3460ec;

label_0x3460e8: ;

label_0x3460ec: ;

label_0x3460f0: ;
    goto label_0x346060;

label_0x346050: ;
label_0x346058: ;
label_0x346060: ;
label_0x34607c: ;
label_0x3460a0: ;
    return (DYVal)DYVal();
}

// [0x346104..0x346198]
DYVal hook_or_fn_0x346104(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(count));
    r2 = (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(count));
    if (r3 <= r1) goto label_0x346190;
    *(arg0[0x30][0x8] + 0x18) = 1;

label_0x346190: ;
    return v0;
}

// [0x346198..0x346270]
DYVal hook_or_fn_0x346198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectIntersection, r1, arg1, v30, arg3);
    r3 = DYMsg(arg0, @selector(superview));
    if (!r3) goto label_0x346258;
    r4 = DYMsg(r3, @selector(clipsToBounds));
    if (r3 == arg1) goto label_0x34620c;
    if ((r4 & 1)) goto label_0x34620c;
    r5 = DYMsg(arg1, @selector(window));
    if (r3 != r5) goto label_0x346220;
    r6 = DYMsg(r3, @selector(bounds));
    r7 = DYMsg(r3, @selector(convertRect:toView:), arg0, arg3);
    r8 = DYCallSDK(CGRectIntersection, r7, arg1, arg0, arg3);

label_0x346220: ;
    r9 = DYMsg(arg1, @selector(window));
    if (r3 == r9) goto label_0x346258;
    r10 = DYMsg(r3, @selector(superview));
    if (r10) goto label_0x3461e0;
    return arg0;

label_0x3461e0: ;
label_0x34620c: ;
label_0x346258: ;
    return (DYVal)DYVal();
}

// [0x346270..0x346510]
DYVal hook_or_fn_0x346270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    double d10 = 0.0, d11 = 0.0, d8 = 0.0;
    r1 = DYCallSDK(CGRectIsEmpty, arg0, arg1, arg2, v30);
    if ((r1 & 1)) goto label_0x3462fc;
    if (d10 <= 0.0) goto label_0x3462fc;
    if (d8 > 0.0) goto label_0x3462fc;
    if (arg0 >= 2) goto label_0x346308;
    r2 = DYCallSDK(CGRectGetMinX, r1, arg1, arg2, v30);
    if (!(arg0 & 1)) goto label_0x346318;
    r3 = DYCallSDK(CGRectGetMaxY, r2, arg1, arg2, v30);
    goto label_0x346324;

label_0x3462fc: ;
    goto label_0x34632c;
    r4 = DYCallSDK(CGRectGetMaxX);
    if ((arg0 & 1)) goto label_0x3462ec;
    r5 = DYCallSDK(CGRectGetMinY, r4);

label_0x346324: ;

label_0x34632c: ;
    r6 = DYCallSDK(CGRectIsEmpty);
    if (!arg2) goto label_0x3464c0;
    if ((r6 & 1)) goto label_0x3464c0;

label_0x346380: ;
    if (0 > arg2) goto label_0x3464d4;
    if (!0) goto label_0x3463c0;
    if ((arg0 & 1)) goto label_0x3463b0;
    r7 = DYCallSDK(CGRectGetMaxY);
    goto label_0x3463bc;

label_0x3463b0: ;
    r8 = DYCallSDK(CGRectGetMinY);

label_0x3463bc: ;

label_0x3463c0: ;

label_0x3463d8: ;
    if (0 > arg2) goto label_0x3464b8;
    if (!0) goto label_0x346414;
    if (arg0 >= 2) goto label_0x346408;
    r9 = DYCallSDK(CGRectGetMaxX);
    goto label_0x346414;

label_0x346408: ;
    r10 = DYCallSDK(CGRectGetMinX);
    r11 = DYCallSDK(CGRectContainsRect, r10);
    if (!r11) goto label_0x34648c;
    if (d10 >= d11) goto label_0x34648c;

label_0x346460: ;
    if (d10 == d11) goto label_0x3464a4;
    r12 = DYCallSDK(CGRectIntersectsRect);
    if (!(r12 & 1)) goto label_0x346460;

label_0x34648c: ;

label_0x346494: ;
    goto label_0x3463d8;

label_0x3464a4: ;
    if (d10 == 0.0) goto label_0x3464c8;
    goto label_0x346494;

label_0x3464b8: ;
    goto label_0x346380;

label_0x3464c0: ;
    goto label_0x3464e0;

label_0x3464c8: ;
    goto label_0x3464e0;

label_0x3464d4: ;

label_0x3464e0: ;
    return v30;

label_0x3462ec: ;
label_0x346308: ;
label_0x346318: ;
label_0x346414: ;
    return (DYVal)DYVal();
}

// [0x346510..0x346598]
DYVal hook_or_fn_0x346510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x30);
}

#pragma mark - @implementation DY778SeatAudienceState

@implementation DY778SeatAudienceState

// [0x342a20..0x342ac4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(badges));
    r2 = DYMsg(r1, @selector(allValues));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r3) goto label_0x342a94;

label_0x342a68: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x342a78;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x342a78: ;
    r5 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r3) goto label_0x342a6c;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r6) goto label_0x342a68;
    r7 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SeatAudienceState")), @selector(dealloc));
    if (stack_chk_guard != 0x85e000) goto label_0x342ac0;
    return;

label_0x342ac0: ;

label_0x342a6c: ;
label_0x342a94: ;
    return;
}

// [0x342ac4..0x342ba0]
- (void)clear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(badges));
    r2 = DYMsg(r1, @selector(allValues));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x342b38;

label_0x342b0c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x342b1c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r3) goto label_0x342b10;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x342b0c;
    r7 = DYMsg(self, @selector(badges));
    r8 = DYMsg(r7, @selector(removeAllObjects));
    r9 = DYMsg(self, @selector(readings));
    r10 = DYMsg(r9, @selector(removeAllObjects));
    r11 = DYMsg(self, @selector(setProvider:), 0);
    r12 = DYMsg(self, @selector(setPkTrack:), 0);
    r13 = DYMsg(self, @selector(setTickets:), 0);
    r14 = DYMsg(self, @selector(setNextTrackSearch:), 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x342b9c;
    return;

label_0x342b9c: ;

label_0x342b10: ;
label_0x342b1c: ;
label_0x342b38: ;
    return;
}

// [0x342ba0..0x342c58]
- (BOOL)isCurrent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!(g_data_0x88bea0 & 1)) goto label_0x342c38;
    r1 = hook_or_fn_0x190cc4(@"seatAudience.enabled");
    if (!r1) goto label_0x342c38;
    r2 = DYMsg(self, @selector(accountID));
    r3 = hook_or_fn_0x191df0(r2);
    r4 = DYMsg(r2, @selector(isEqual:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    if (!r4) goto label_0x342c40;
    r5 = DYMsg(self, @selector(owner));
    r6 = DYMsg(self, @selector(roomID));
    r7 = hook_or_fn_0x302d00(r5, r6, ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    goto label_0x342c44;

label_0x342c38: ;
    goto label_0x342c4c;

label_0x342c40: ;

label_0x342c4c: ;
    return 0;

label_0x342c44: ;
    return (BOOL)DYVal();
}

// [0x342c58..0x342db4]
- (void)request:(id)request at:(double)at {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x38, local_0x40, local_0x48;
    DYVal v30, v5;
    r1 = hook_or_fn_0x2e1a1c(DYCallSDK(NSClassFromString, @"HTSLiveRoomAPI"), v30, request, at);
    if (!r1) goto label_0x342d50;
    r2 = DYMsg(request, @selector(roomID));
    r3 = DYMsg(r2, @selector(longLongValue));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r3);
    r5 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveRoomAPI"), @selector(alloc)), @selector(initWithRoomID:), r4);
    if (!r5) goto label_0x342d48;
    r6 = DYMsg(request, @selector(begin:at:), r5, at);
    *&local_0x48 = /* weak */ self;
    *&local_0x40 = /* weak */ request;
    *&local_0x38 = /* weak */ r5;
    r7 = DYMsg(r5, @selector(fetchRoomInfoWithRoomID:completion:), r4, &local_0x0);
    return;
    if (&local_0x38 != 1) goto label_0x342da4;
    r8 = DYCallSDK(objc_begin_catch, request, &local_0x38, r4, &local_0x0);
    r9 = DYMsg(request, @selector(finish:room:error:at:), r5, 0, r8, v5);
    r10 = DYCallSDK(objc_end_catch, r8, &local_0x38, r5, 0);
    goto label_0x342d3c;
    r11 = DYCallSDK(objc_end_catch, r10, &local_0x38, r5, 0);
    r12 = __Unwind_Resume(r10, &local_0x38, r5, 0);

label_0x342d3c: ;
label_0x342d48: ;
label_0x342d50: ;
label_0x342da4: ;
    return;
}

// [0x342db4..0x342e24]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(refreshing));
    if ((r1 & 1)) goto label_0x342dec;
    r2 = DYMsg(self, @selector(setRefreshing:), 1);
    r3 = DYMsg(self, @selector(updateSeats));
    r4 = DYMsg(self, @selector(setRefreshing:), 0);
    if (0) goto label_0x342df4;

label_0x342dec: ;
    return;

label_0x342df4: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x342e0c;
    if (!0) goto label_0x342e10;

label_0x342e0c: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = DYCallSDK(objc_terminate, r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x342de0;

label_0x342de0: ;
label_0x342e10: ;
    return;
}

// [0x342e24..0x345a30]
- (void)updateSeats {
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
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2e0, local_0x300, local_0x340, local_0x3b0, local_0x3e0, local_0x420;
    DYVal local_0x460, local_0x4e0, local_0x560, local_0x5e0, local_0x660, local_0x6e0, local_0x760, local_0x7e0, local_0xa60, local_0xae0, local_0xb60, local_0xbe0;
    DYVal local_0xc60, local_0xe0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v3, v4, v8, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(isCurrent));
    if (!(r1 & 1)) goto label_0x342ebc;
    r2 = DYMsg(self, @selector(owner));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    r4 = DYMsg(self, @selector(owner));
    r5 = DYMsg(self, @selector(roomID));
    r6 = hook_or_fn_0x347608(r4, r5);
    if (!r6) goto label_0x342ee0;
    goto label_0x342f30;
    if (stack_chk_guard != stack_chk_guard) goto label_0x3458f4;
    DYMsg(self, @selector(clear));
    return;

label_0x342ee0: ;
    r7 = hook_or_fn_0x345b3c(self);
    r8 = hook_or_fn_0x2f751c(r7, @"room");
    r9 = DYMsg(self, @selector(roomID));
    r10 = hook_or_fn_0x347608(r8, r9);
    r11 = hook_or_fn_0x3478bc(r10, 1);
    if (!(r11 & 1)) goto label_0x343068;
    r12 = DYCallSDK(CACurrentMediaTime, r11, 1);
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r14 = hook_or_fn_0x345b3c(self, 1);
    r15 = hook_or_fn_0x2f751c(r14, @"isInRoom");
    r16 = hook_or_fn_0x2f751c(r14, @"getLayout");
    r17 = hook_or_fn_0x2f751c(r14, @"allSeatProviderViews");
    if (!r15) goto label_0x343040;
    r18 = DYMsg(r15, @selector(boolValue));
    if (!r18) goto label_0x343340;

label_0x343040: ;
    r19 = hook_or_fn_0x2f751c(r16, @"isCrossRoomLayout");
    r20 = DYMsg(r19, @selector(boolValue));
    if (!(r20 & 1)) goto label_0x343074;
    goto label_0x3430c4;

label_0x343068: ;
    r21 = DYMsg(self, @selector(clear));
    goto label_0x3458d4;

label_0x343074: ;
    r22 = hook_or_fn_0x2f751c(r16, @"isCrossRoomDynamicLayout");
    r23 = DYMsg(r22, @selector(boolValue));
    if (!(r23 & 1)) goto label_0x34309c;
    goto label_0x3430c0;

label_0x34309c: ;
    r24 = hook_or_fn_0x2f751c(r16, @"isRoomBattleOrTeamFlightLayout");
    r25 = DYMsg(r24, @selector(boolValue));
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r17, r26);
    if (!(r27 & 1)) goto label_0x3430fc;
    r28 = DYMsg(r17, @selector(allValues));

label_0x3430fc: ;
    r29 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r28, r29);
    if ((r30 & 1)) goto label_0x34312c;
    r31 = DYMsg(objc_getClass("NSSet"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r28, r31);
    if (!(r32 & 1)) goto label_0x343340;

label_0x34312c: ;
    r33 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0xbe0, &local_0x7e0, 16);
    if (!r33) goto label_0x343338;

label_0x343164: ;

label_0x343168: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x343178;
    r34 = DYCallSDK(objc_enumerationMutation, r28);

label_0x343178: ;
    r35 = hook_or_fn_0x2f751c(v8[0], @"seatContainer");
    if (!r35) goto label_0x3431b0;
    goto label_0x3431cc;

label_0x3431b0: ;
    r36 = hook_or_fn_0x2f751c(v8[0], @"seatContaienr");
    r37 = DYMsg(objc_getClass("UIView"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37);
    if (!(r38 & 1)) goto label_0x3431f0;
    if (!r36) goto label_0x3431f4;
    goto label_0x343218;

label_0x3431f4: ;
    r39 = DYMsg(objc_getClass("UIView"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r39);
    if (!(r40 & 1)) goto label_0x343214;
    goto label_0x343218;

label_0x343214: ;

label_0x343218: ;
    r41 = hook_or_fn_0x345fac(v8[0], @"fanticketView");
    r42 = DYMsg(self, @selector(owner));
    r43 = DYMsg(r42, @selector(viewIfLoaded));
    r44 = hook_or_fn_0x345fec(r41, r43);
    if ((r44 & 1)) goto label_0x343284;
    r45 = hook_or_fn_0x345fac(v8[0], @"interactGiftContainer");

label_0x343284: ;
    r46 = hook_or_fn_0x345fac(v8[0], @"nickNameView");
    r47 = hook_or_fn_0x2f751c(v8[0], @"user");
    if (!r47) goto label_0x3432c8;
    goto label_0x3432e4;

label_0x3432c8: ;
    r48 = hook_or_fn_0x2f751c(r47, @"linkmicUser");
    if (!0) goto label_0x34330c;
    if (!r48) goto label_0x34330c;
    r49 = DYMsg(0, @selector(bounds));
    (DYVal(&local_0x300[0x10]))(&local_0x300, 0, r45, r46);
    return;
    if ((0 + 1) < r33) goto label_0x343168;
    r50 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0xbe0, &local_0x7e0, 16);
    if (r50) goto label_0x343164;
    goto label_0x343344;

label_0x343340: ;
    r51 = DYMsg(r13, @selector(count));
    r52 = DYMsg(self, @selector(roomID));
    r53 = DYMsg(r2, @selector(viewIfLoaded));
    r54 = DYMsg(r52, @selector(length));
    if (!r54) goto label_0x343f44;
    r55 = DYMsg(r53, @selector(window));
    if (((r55 == 0) & 1)) goto label_0x343f44;
    r56 = hook_or_fn_0x348634(@"IESLivePKProvider", r2);
    r57 = DYMsg(g_data_0x88ed90, @selector(allObjects));
    r58 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), ((r57 == 0) ? DYVal(NSArray0__struct ) : DYVal(r57)));
    if (!r56) goto label_0x343488;
    r59 = DYMsg(r58, @selector(addObject:), r56);
    r60 = DYMsg(@[@"IESLiveMultiLinkerProvider", @"IESLiveRevenueInteractLinkerProvider", @"IESLiveMediaMultiLinkerProvider"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3e0, &local_0xae0, 16);
    if (!r60) goto label_0x343514;

label_0x3434b8: ;

label_0x3434bc: ;
    if ((*DYVal(v8)) == (*DYVal(r56))) goto label_0x3434cc;
    r61 = DYCallSDK(objc_enumerationMutation, @[@"IESLiveMultiLinkerProvider", @"IESLiveRevenueInteractLinkerProvider", @"IESLiveMediaMultiLinkerProvider"]);

label_0x3434cc: ;
    r62 = hook_or_fn_0x348634(v8[0], r2);
    if (!r62) goto label_0x3434f4;
    r63 = DYMsg(r58, @selector(addObject:), r62);
    if ((0 + 1) < r60) goto label_0x3434bc;
    r64 = DYMsg(@[@"IESLiveMultiLinkerProvider", @"IESLiveRevenueInteractLinkerProvider", @"IESLiveMediaMultiLinkerProvider"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3e0, &local_0xae0, 16);
    if (r64) goto label_0x3434b8;
    r65 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x340, &local_0xa60, 16);
    if (!r65) goto label_0x34395c;

label_0x3435a0: ;

label_0x3435a8: ;
    if ((*DYVal(v8)) == (*&local_0x3b0)) goto label_0x3435b8;
    r66 = DYCallSDK(objc_enumerationMutation, r58);

label_0x3435b8: ;
    r67 = hook_or_fn_0x34886c(v8[0], r52);
    if (!r67) goto label_0x343920;
    r68 = hook_or_fn_0x2f751c(v8[0], @"userService");
    if (!r68) goto label_0x343618;
    goto label_0x343634;

label_0x343618: ;
    r69 = hook_or_fn_0x2f751c(v8[0], @"interactUserService");
    r70 = hook_or_fn_0x2f751c(r69, @"currentAnchor");
    r71 = hook_or_fn_0x2f751c(r69, @"oppositeAnchor");
    r72 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    if (!r70) goto label_0x343688;
    r73 = DYMsg(r72, @selector(addObject:), r70);

label_0x343688: ;
    if (!r71) goto label_0x343694;
    r74 = DYMsg(r72, @selector(addObject:), r71);

label_0x343694: ;
    r75 = DYMsg(@[@"currentRoomInteractList", @"oppositeRoomInteractList", @"activedListAll", @"activedList"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xe0), &local_0x7e0, 16);
    if (!r75) goto label_0x34373c;

label_0x3436c0: ;

label_0x3436c4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3436dc;
    r76 = DYCallSDK(objc_enumerationMutation, @[@"currentRoomInteractList", @"oppositeRoomInteractList", @"activedListAll", @"activedList"]);

label_0x3436dc: ;
    r77 = hook_or_fn_0x2f751c(r69, v8[0]);
    r78 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r79 = DYCallSDK(objc_opt_isKindOfClass, r77, r78);
    if (!(r79 & 1)) goto label_0x343718;
    r80 = DYMsg(r72, @selector(addObjectsFromArray:), r77);
    if ((0 + 1) < r75) goto label_0x3436c4;
    r81 = DYMsg(@[@"currentRoomInteractList", @"oppositeRoomInteractList", @"activedListAll", @"activedList"], @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xe0), &local_0x7e0, 16);
    if (r81) goto label_0x3436c0;

label_0x34373c: ;
    r82 = hook_or_fn_0x2f751c(v8[0], @"infoViewsMap");
    r83 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r84 = DYCallSDK(objc_opt_isKindOfClass, r82, r83);
    if (!(r84 & 1)) goto label_0x343878;
    r85 = DYMsg(r82, @selector(count));
    if (r85 > 64) goto label_0x343878;
    r86 = DYMsg(r82, @selector(allValues));
    r87 = DYMsg(r86, @selector(countByEnumeratingWithState:objects:count:), &local_0xc60, &local_0xbe0, 16);
    if (!r87) goto label_0x343874;

label_0x3437ac: ;

label_0x3437b0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3437c0;
    r88 = DYCallSDK(objc_enumerationMutation, r86);

label_0x3437c0: ;
    r89 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"IESLiveMediaMultiLinkerInfoView"));
    if (!(r89 & 1)) goto label_0x343858;
    r90 = hook_or_fn_0x348964(v8[0], r53);
    if (!r90) goto label_0x343858;
    r91 = hook_or_fn_0x2f751c(v8[0], @"provider");
    if (!(r91 == v8[0])) goto label_0x343858;
    r92 = hook_or_fn_0x2f751c(v8[0], @"user");
    if (!r92) goto label_0x343854;
    r93 = hook_or_fn_0x348134(r92, @"user");
    if (((r93 == 0) & 1)) goto label_0x343854;
    r94 = DYMsg(r72, @selector(addObject:), r92);
    if ((0 + 1) < r87) goto label_0x3437b0;
    r95 = DYMsg(r86, @selector(countByEnumeratingWithState:objects:count:), &local_0xc60, &local_0xbe0, 16);
    if (r95) goto label_0x3437ac;

label_0x343878: ;
    r96 = hook_or_fn_0x347608(v8[0], r52);
    if (!r96) goto label_0x343908;
    r97 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, &local_0xb60, 16);
    if (!r97) goto label_0x343904;

label_0x3438b4: ;

label_0x3438b8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3438c8;
    r98 = DYCallSDK(objc_enumerationMutation, r72);

label_0x3438c8: ;
    r99 = hook_or_fn_0x348aa8(v8[0], v8[0], (v8[0] == r70), r96);
    if ((0 + 1) < r97) goto label_0x3438b8;
    r100 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, &local_0xb60, 16);
    if (r100) goto label_0x3438b4;
    if ((0 + 1) < v0) goto label_0x3435a8;
    r101 = DYMsg(r58, @selector(countByEnumeratingWithState:objects:count:), &local_0x340, &local_0xa60, 16);
    if (r101) goto label_0x3435a0;
    r102 = DYMsg(g_data_0x88ed98, @selector(allObjects));
    r103 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), ((r102 == 0) ? DYVal(NSArray0__struct ) : DYVal(r102)));
    r104 = hook_or_fn_0x34886c(r56, r52, ((r102 == 0) ? DYVal(NSArray0__struct ) : DYVal(r102)), &local_0xa60);
    if (!r104) goto label_0x343afc;
    r105 = hook_or_fn_0x2f751c(r56, @"currentInstance", ((r102 == 0) ? DYVal(NSArray0__struct ) : DYVal(r102)), &local_0xa60);
    r106 = hook_or_fn_0x2f751c(r105, @"componentManager", ((r102 == 0) ? DYVal(NSArray0__struct ) : DYVal(r102)), &local_0xa60);
    r107 = hook_or_fn_0x2f751c(r106, @"components", ((r102 == 0) ? DYVal(NSArray0__struct ) : DYVal(r102)), &local_0xa60);
    r108 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r109 = DYCallSDK(objc_opt_isKindOfClass, r107, r108, ((r102 == 0) ? DYVal(NSArray0__struct ) : DYVal(r102)), &local_0xa60);
    if (!(r109 & 1)) goto label_0x343a9c;
    r110 = DYMsg(r107, @selector(objectEnumerator));
    r111 = DYMsg(r110, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xe0), &local_0x7e0, 16);
    if (!r111) goto label_0x343a98;

label_0x343a54: ;

label_0x343a58: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x343a68;
    r112 = DYCallSDK(objc_enumerationMutation, r110);

label_0x343a68: ;
    r113 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"IESLivePKComponentInteractScore"));
    if (!(r113 & 1)) goto label_0x343a80;
    r114 = DYMsg(r103, @selector(addObject:), v8[0]);
    if ((0 + 1) < r111) goto label_0x343a58;
    r115 = DYMsg(r110, @selector(countByEnumeratingWithState:objects:count:), (v29 - 0xe0), &local_0x7e0, 16);
    if (r115) goto label_0x343a54;

label_0x343a9c: ;
    r116 = hook_or_fn_0x2f751c(r56, @"guestPlugin");
    r117 = hook_or_fn_0x2f751c(r116, @"guestInstance");
    r118 = hook_or_fn_0x349124(r117, @"pkGuestListView");
    goto label_0x343b00;

label_0x343afc: ;
    r119 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0xc60, &local_0xbe0, 16);
    if (!r119) goto label_0x343e70;

label_0x343b1c: ;

label_0x343b24: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x343b34;
    r120 = DYCallSDK(objc_enumerationMutation, r103);

label_0x343b34: ;
    r121 = hook_or_fn_0x2f751c(v8[0], @"pkProvider");
    r122 = hook_or_fn_0x34886c(r121, r52);
    if (!r122) goto label_0x343e3c;
    r123 = hook_or_fn_0x2f751c(v8[0], @"roomModel");
    r124 = hook_or_fn_0x2f7764(r123, @"roomModel");
    if (!r124) goto label_0x343bc4;
    r125 = DYMsg(r124, @selector(isEqual:), r52);
    if (!r125) goto label_0x343e38;

label_0x343bc4: ;
    r126 = hook_or_fn_0x347608(r121, r52);
    r127 = hook_or_fn_0x2f751c(v8[0], @"pkmodel");
    r128 = hook_or_fn_0x2f751c(r121, @"currentInstance");
    r129 = hook_or_fn_0x348634(@"HTSLiveViewHierarchyProvider", ((r128 == 0) ? DYVal(r121 ) : DYVal(r128)));
    r130 = hook_or_fn_0x349124(r129, @"mediaContainer");
    r131 = hook_or_fn_0x2f751c(r121, @"anchorViewFrames");
    r132 = hook_or_fn_0x348964(r130, r53);
    if (!r132) goto label_0x343c8c;
    r133 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r134 = DYCallSDK(objc_opt_isKindOfClass, r131, r133);
    if ((r134 & 1)) goto label_0x343c94;

label_0x343c94: ;
    r135 = hook_or_fn_0x2f751c(r127, @"ownUser");
    r136 = hook_or_fn_0x2f751c(r127, @"oppositeUser");
    if (!r135) goto label_0x343d04;
    r137 = hook_or_fn_0x348134(r135, @"oppositeUser");
    r138 = hook_or_fn_0x348134(r136, @"oppositeUser");
    r139 = DYMsg(r137, @selector(isEqual:), r138);
    if ((r139 & 1)) goto label_0x343e1c;

label_0x343d04: ;
    r140 = hook_or_fn_0x349124(v8[0], @"ownerInteractScoreButton");
    r141 = hook_or_fn_0x349124(v8[0], @"oppositeInteractScoreButton");
    r142 = (DYVal(&local_0xb60[0x10]))(&local_0xb60, r135, r140, r141);
    r143 = (DYVal(&local_0xb60[0x10]))(&local_0xb60, r136, r141, r140);
    if ((0 + 1) < v0) goto label_0x343b24;
    r144 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0xc60, &local_0xbe0, 16);
    if (r144) goto label_0x343b1c;
    if (!0) goto label_0x343e90;
    r145 = hook_or_fn_0x3492e4(0, r53, r52, 1);
    r146 = DYMsg(g_data_0x88eda0, @selector(allObjects));
    r147 = DYMsg(r146, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, &local_0xb60, 16);
    if (!r147) goto label_0x343f18;

label_0x343ec4: ;

label_0x343ec8: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x343ed8;
    r148 = DYCallSDK(objc_enumerationMutation, r146);

label_0x343ed8: ;
    if (v8[0] == 0) goto label_0x343f00;
    r149 = hook_or_fn_0x3492e4(v8[0], r53, r52, 0);
    if ((0 + 1) < r147) goto label_0x343ec8;
    r150 = DYMsg(r146, @selector(countByEnumeratingWithState:objects:count:), &local_0x420, &local_0xb60, 16);
    if (r150) goto label_0x343ec4;
    r151 = __Block_object_dispose(&local_0x3b0, 8, &local_0x420, &local_0xb60);
    r152 = DYMsg(r13, @selector(count));
    if (r51 >= r152) goto label_0x344070;
    r153 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r51);
    r154 = DYMsg(r153, @selector(seat));
    r155 = DYMsg(r154, @selector(bounds));
    r156 = DYMsg(r153, @selector(bounds));
    r157 = DYCallSDK(CGRectEqualToRect, r156, 8, r51, &local_0xb60);
    if ((r157 & 1)) goto label_0x344064;

label_0x343fb8: ;
    if (r51 == 0) goto label_0x344064;
    r158 = DYMsg(r13, @selector(objectAtIndexedSubscript:), 0);
    r159 = DYMsg(r153, @selector(uid));
    r160 = DYMsg(r158, @selector(uid));
    r161 = DYMsg(r159, @selector(isEqual:), r160);
    if (!r161) goto label_0x344040;
    r162 = DYMsg(r153, @selector(roomID));
    r163 = DYMsg(r158, @selector(roomID));
    r164 = DYMsg(r162, @selector(isEqual:), r163);
    if ((r164 & 1)) goto label_0x344054;
    goto label_0x344048;
    goto label_0x343fb8;

label_0x344054: ;
    r165 = DYMsg(r13, @selector(exchangeObjectAtIndex:withObjectAtIndex:), r51, (0 + 1));
    goto label_0x343f70;

label_0x344070: ;
    r166 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r167 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r168 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x760, 16);
    if (!r168) goto label_0x34418c;

label_0x3440b4: ;

label_0x3440b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3440c8;
    r169 = DYCallSDK(objc_enumerationMutation, r13);

label_0x3440c8: ;
    r170 = DYMsg(v8[0], @selector(roomID));
    r171 = DYMsg(r166, @selector(objectForKeyedSubscript:), r170);
    if (!r171) goto label_0x344138;
    r172 = DYMsg(v8[0], @selector(uid));
    r173 = DYMsg(r171, @selector(isEqual:), r172);
    if ((r173 & 1)) goto label_0x344138;
    r174 = DYMsg(v8[0], @selector(roomID));
    r175 = DYMsg(r167, @selector(addObject:), r174);

label_0x344138: ;
    r176 = DYMsg(v8[0], @selector(uid));
    r177 = DYMsg(v8[0], @selector(roomID));
    r178 = DYMsg(r166, @selector(setObject:forKeyedSubscript:), r176, r177);
    if ((0 + 1) < r168) goto label_0x3440b8;
    r179 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x760, 16);
    if (r179) goto label_0x3440b4;
    r180 = DYMsg(r167, @selector(allObjects));
    r181 = DYMsg(r166, @selector(removeObjectsForKeys:), r180);
    r182 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x6e0, 16);
    if (!r182) goto label_0x344234;

label_0x3441d8: ;

label_0x3441dc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3441ec;
    r183 = DYCallSDK(objc_enumerationMutation, r166);

label_0x3441ec: ;
    r184 = DYMsg(self, @selector(roomID));
    r185 = DYMsg(v8[0], @selector(isEqual:), r184);
    if (!(r185 & 1)) goto label_0x344250;
    if ((0 + 1) < r182) goto label_0x3441dc;
    r186 = DYMsg(r166, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x6e0, 16);
    if (r186) goto label_0x3441d8;

label_0x344234: ;
    if (!(((0 + 1) == r182) & 1)) goto label_0x344258;
    goto label_0x344790;
    r187 = DYMsg(r166, @selector(count));
    if (!r187) goto label_0x344790;
    r188 = DYMsg(self, @selector(readings));
    r189 = DYMsg(r188, @selector(allKeys));
    r190 = DYMsg(r189, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x660, 16);
    if (!r190) goto label_0x344358;

label_0x3442a4: ;

label_0x3442a8: ;
    if ((*DYVal(v8)) == (*&local_0x2e0[0x18])) goto label_0x3442b8;
    r191 = DYCallSDK(objc_enumerationMutation, r189);

label_0x3442b8: ;
    r192 = DYMsg(self, @selector(readings));
    r193 = DYMsg(r192, @selector(objectForKeyedSubscript:), v8[0]);
    r194 = DYMsg(r193, @selector(uid));
    r195 = DYMsg(r166, @selector(objectForKeyedSubscript:), v8[0]);
    r196 = DYMsg(r194, @selector(isEqual:), r195);
    if ((r196 & 1)) goto label_0x34433c;
    r197 = DYMsg(self, @selector(readings));
    r198 = DYMsg(r197, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r190) goto label_0x3442a8;
    r199 = DYMsg(r189, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x660, 16);
    if (r199) goto label_0x3442a4;
    r200 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r201 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r202 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x5e0, 16);
    if (!r202) goto label_0x344568;

label_0x3443a0: ;

label_0x3443a4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3443b4;
    r203 = DYCallSDK(objc_enumerationMutation, r13);

label_0x3443b4: ;
    r204 = DYMsg(v8[0], @selector(roomID));
    r205 = DYMsg(r166, @selector(objectForKeyedSubscript:), r204);
    if (((r205 == 0) & 1)) goto label_0x344548;
    r206 = DYMsg(self, @selector(readings));
    r207 = DYMsg(r206, @selector(objectForKeyedSubscript:), r204);
    if (r207) goto label_0x344468;
    r208 = DYMsg(v8[0], @selector(uid));
    r209 = DYMsg(DYMsg(objc_getClass("DY778SeatAudienceReading"), @selector(alloc)), @selector(initWithUser:room:), r208, r204);
    r210 = DYMsg(self, @selector(readings));
    r211 = DYMsg(r210, @selector(setObject:forKeyedSubscript:), r209, r204);

label_0x344468: ;
    r212 = hook_or_fn_0x191ba4(@"seatAudience.refresh");
    r213 = DYMsg(r209, @selector(setRefreshInterval:), v2);
    r214 = DYMsg(v8[0], @selector(room));
    r215 = DYMsg(self, @selector(roomID));
    r216 = DYMsg(r204, @selector(isEqual:), r215);
    r217 = DYMsg(r209, @selector(observeRoom:visibleOwner:at:), r214, r216, v4);
    r218 = DYMsg(self, @selector(roomID));
    r219 = DYMsg(r204, @selector(isEqual:), r218);
    if (!(r219 & 1)) goto label_0x3444e4;
    goto label_0x3444fc;

label_0x3444e4: ;
    r220 = DYMsg(r209, @selector(verifiedLive));

label_0x3444fc: ;
    r221 = DYMsg(r201, @selector(containsObject:), r204);
    if ((r221 & 1)) goto label_0x344544;
    r222 = DYMsg(r201, @selector(addObject:), r204);
    r223 = DYMsg(r209, @selector(readyAt:), r204);
    if (!r223) goto label_0x344528;
    r224 = DYMsg(r200, @selector(addObject:), r209);

label_0x344528: ;
    r225 = DYMsg(r209, @selector(request));
    if ((0 + 1) < r202) goto label_0x3443a4;
    r226 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x5e0, 16);
    if (r226) goto label_0x3443a0;
    r227 = DYMsg(r200, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x560, 16);
    if (!r227) goto label_0x344638;

label_0x344590: ;

label_0x344594: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3445a4;
    r228 = DYCallSDK(objc_enumerationMutation, r200);

label_0x3445a4: ;
    if (((r225 == 0) ? 0 : (0 + 1)) > 1) goto label_0x344638;
    if ((&local_0x2e0[0x18] & 1)) goto label_0x3445f0;
    r229 = DYMsg(v8[0], @selector(roomID));
    r230 = DYMsg(self, @selector(roomID));
    r231 = DYMsg(r229, @selector(isEqual:), r230);
    if ((r231 & 1)) goto label_0x34461c;

label_0x3445f0: ;
    r232 = DYMsg(self, @selector(request:at:), v8[0], v3);
    r233 = DYMsg(v8[0], @selector(request));
    if ((0 + 1) < r227) goto label_0x344594;
    r234 = DYMsg(r200, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x560, 16);
    if (r234) goto label_0x344590;
    r235 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r236 = DYMsg(self, @selector(owner));
    r237 = DYMsg(r236, @selector(viewIfLoaded));
    r238 = DYMsg(self, @selector(nextTrackSearch));
    if (d1 < d0) goto label_0x344c90;
    r239 = DYMsg(self, @selector(setNextTrackSearch:), &local_0x160);
    r240 = DYMsg(self, @selector(pkTrack));
    r241 = hook_or_fn_0x345fec(r240, r237, &local_0x160, &local_0x560);
    if ((r241 & 1)) goto label_0x3447e4;
    r242 = DYMsg(self, @selector(owner));
    r243 = DYMsg(self, @selector(roomID));
    r244 = DYMsg(g_data_0x88e868, @selector(objectForKey:), r242);
    r245 = DYMsg(r242, @selector(viewIfLoaded));
    r246 = DYMsg(r244, @selector(room));
    r247 = DYMsg(r246, @selector(isEqual:), r243);
    if (!(r247 & 1)) goto label_0x34479c;
    r248 = DYMsg(r244, @selector(nodes));
    r249 = DYMsg(r248, @selector(bar));
    r250 = hook_or_fn_0x2e7100(r249, r245, r243, &local_0x560);
    if (!r250) goto label_0x3447a0;
    r251 = DYMsg(r244, @selector(nodes));
    goto label_0x3447b0;

label_0x344790: ;
    r252 = DYMsg(r242, @selector(clear));
    goto label_0x345894;
    r253 = hook_or_fn_0x2e6a80(r245, 0);

label_0x3447b0: ;
    r254 = DYMsg(v0, @selector(bar));
    r255 = DYMsg(self, @selector(setPkTrack:), r254);

label_0x3447e4: ;
    r256 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r257 = DYMsg(self, @selector(setTickets:), r256);
    r258 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r237);
    r259 = DYMsg(r258, @selector(count));
    if (!r259) goto label_0x344c88;
    if (!-2000) goto label_0x344c88;
    r260 = DYMsg(r258, @selector(lastObject));
    r261 = DYMsg(r258, @selector(removeLastObject));
    r262 = DYMsg(r260, @selector(isHidden));
    if ((r262 & 1)) goto label_0x344c20;
    r263 = DYMsg(r260, @selector(alpha));
    if (d0 > 0.05) goto label_0x344c20;
    r264 = DYMsg(self, @selector(pkTrack));
    if (r264) goto label_0x344960;
    r265 = DYMsg(r260, @selector(bounds));
    if (d3 > 10) goto label_0x344958;
    r266 = DYMsg(r237, @selector(bounds));
    if (d8 > (d9 * 5)) goto label_0x344958;
    r267 = hook_or_fn_0x2e7100(r260, r237, r237);
    if (!r267) goto label_0x344958;
    r268 = DYCallSDK(objc_opt_isKindOfClass, r260, DYCallSDK(NSClassFromString, @"UILynxView"), r237);
    if (!(r268 & 1)) goto label_0x344958;
    r269 = DYMsg(objc_getClass("DY778PKNodes"), @selector(new));
    r270 = DYMsg(r269, @selector(setBar:), r260);
    r271 = hook_or_fn_0x2e6c38(r269, r260, DYCallSDK(NSClassFromString, @"UILynxView"), 0);
    if (!r271) goto label_0x344964;
    r272 = DYMsg(self, @selector(setPkTrack:), r260);
    goto label_0x344964;

label_0x344960: ;

label_0x344964: ;
    r273 = DYCallSDK(objc_opt_isKindOfClass, r260, DYCallSDK(NSClassFromString, @"IESLiveInteractionFanTicketView"));
    if ((r273 & 1)) goto label_0x344c04;
    r274 = DYMsg(r260, @selector(bounds));
    r275 = DYMsg(r260, @selector(bounds));
    if (d3 <= d11) goto label_0x3449c8;

label_0x3449ac: ;
    r276 = DYMsg(r260, @selector(subviews));
    r277 = DYMsg(r258, @selector(addObjectsFromArray:), r276);
    goto label_0x344c1c;

label_0x3449c8: ;
    if (!r260) goto label_0x3449e4;
    r278 = DYMsg(r260, @selector(class));
    r279 = DYCallSDK(NSStringFromClass, r278);
    goto label_0x3449ec;

label_0x3449e4: ;

label_0x3449ec: ;
    r280 = DYMsg(@"nil", @selector(lowercaseString));
    r281 = DYMsg(r280, @selector(containsString:), @"fanticket");
    if ((r281 & 1)) goto label_0x344bfc;
    r282 = DYMsg(r280, @selector(containsString:), @"giftbutton");
    if ((r282 & 1)) goto label_0x344bfc;
    r283 = DYMsg(r280, @selector(containsString:), @"scoreview");
    if ((r283 & 1)) goto label_0x344bfc;
    r284 = DYMsg(r280, @selector(containsString:), @"scorebutton");
    if ((r284 & 1)) goto label_0x344bfc;
    r285 = DYMsg(r280, @selector(containsString:), @"lynx");
    if (!r285) goto label_0x344c38;
    r286 = hook_or_fn_0x2f751c(r260, @"accessibilityLabel", @"lynx");
    r287 = DYMsg(objc_getClass("NSString"), @selector(class));
    r288 = DYCallSDK(objc_opt_isKindOfClass, r286, r287, @"lynx");
    if (!(r288 & 1)) goto label_0x344abc;
    r289 = DYMsg(r286, @selector(containsString:), @"礼物");
    if ((r289 & 1)) goto label_0x344bf8;
    r290 = DYMsg(r286, @selector(containsString:), @"票数");
    if ((r290 & 1)) goto label_0x344bf8;

label_0x344abc: ;
    r291 = DYMsg(r280, @selector(containsString:), @"uilynxview");
    if ((((d9 <= 24) ? w8 : (0 + 1)) & 1)) goto label_0x344b18;
    if (d8 < 26) goto label_0x344b18;
    if (d8 <= d13) goto label_0x344bf8;
    r292 = DYMsg(r260, @selector(subviews));
    r293 = DYMsg(r292, @selector(count));
    if (!(r293 == 0)) goto label_0x344bf8;

label_0x344b18: ;
    r294 = DYMsg(r280, @selector(containsString:), @"textview");
    if (!r294) goto label_0x344c34;
    r295 = hook_or_fn_0x2f751c(r260, @"textRenderer", @"textview");
    r296 = hook_or_fn_0x2f751c(r295, @"attrStr", @"textview");
    if (!r296) goto label_0x344b70;
    goto label_0x344b8c;

label_0x344b70: ;
    r297 = hook_or_fn_0x2f751c(r260, @"text");
    r298 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r299 = DYCallSDK(objc_opt_isKindOfClass, r297, r298);
    if (!(r299 & 1)) goto label_0x344bc8;
    r300 = DYMsg(r297, @selector(string));

label_0x344bc8: ;
    r301 = DYMsg(objc_getClass("NSString"), @selector(class));
    r302 = DYCallSDK(objc_opt_isKindOfClass, r300, r301);
    if (!(r302 & 1)) goto label_0x344c30;
    r303 = DYMsg(r300, @selector(length));
    if (!r303) goto label_0x344c30;
    r304 = DYMsg(r300, @selector(containsString:), @"礼物");
    if (!(r304 & 1)) goto label_0x344c40;

label_0x344c04: ;
    r305 = DYMsg(self, @selector(tickets));
    r306 = DYMsg(r305, @selector(addObject:), r260);
    goto label_0x344870;
    goto label_0x3449a8;

label_0x344c40: ;
    r307 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r308 = DYMsg(r300, @selector(rangeOfCharacterFromSet:), r307);
    if (((r308 == 9223372036854775807) & 1)) goto label_0x3449ac;
    goto label_0x344c04;

label_0x344c90: ;
    r309 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r310 = DYMsg(self, @selector(pkTrack));
    if (!r310) goto label_0x344ccc;
    r311 = DYMsg(self, @selector(pkTrack));
    r312 = DYMsg(r309, @selector(addObject:), r311);

label_0x344ccc: ;
    r313 = DYMsg(self, @selector(tickets));
    r314 = DYMsg(r313, @selector(countByEnumeratingWithState:objects:count:), &local_0xb60, &local_0x7e0, 16);
    if (!r314) goto label_0x344d9c;

label_0x344d20: ;

label_0x344d24: ;
    if ((*&hook_or_fn_0x349164) == (*&hook_or_fn_0x349164)) goto label_0x344d34;
    r315 = DYCallSDK(objc_enumerationMutation, r313);

label_0x344d34: ;
    r316 = DYCallSDK(objc_opt_isKindOfClass, d8[0], DYCallSDK(NSClassFromString, @"IESLiveInteractionFanTicketView"));
    if (!(r316 & 1)) goto label_0x344d64;
    r317 = hook_or_fn_0x345fac(d8[0], @"fanticketBGView");
    goto label_0x344d68;

label_0x344d64: ;
    r318 = hook_or_fn_0x345fec(0, r237);
    r319 = DYMsg(r309, @selector(addObject:), ((r318 != 0) ? DYVal(0 ) : DYVal(d8[0])));
    if ((0 + 1) < r314) goto label_0x344d24;
    r320 = DYMsg(r313, @selector(countByEnumeratingWithState:objects:count:), &local_0xb60, &local_0x7e0, 16);
    if (r320) goto label_0x344d20;
    r321 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xae0, &local_0xbe0, 16);
    if (!r321) goto label_0x344e74;

label_0x344dd8: ;

label_0x344ddc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x344dec;
    r322 = DYCallSDK(objc_enumerationMutation, r13);

label_0x344dec: ;
    r323 = DYMsg(v8[0], @selector(gift));
    if (!r323) goto label_0x344e24;
    r324 = DYMsg(v8[0], @selector(gift));
    r325 = DYMsg(r309, @selector(addObject:), r324);

label_0x344e24: ;
    r326 = DYMsg(v8[0], @selector(avoid));
    if (!r326) goto label_0x344e58;
    r327 = DYMsg(v8[0], @selector(avoid));
    r328 = DYMsg(r309, @selector(addObjectsFromArray:), r327);
    if ((0 + 1) < r321) goto label_0x344ddc;
    r329 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xae0, &local_0xbe0, 16);
    if (r329) goto label_0x344dd8;
    r330 = DYMsg(r309, @selector(array));
    r331 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r332 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x4e0, 16);
    if (!r332) goto label_0x3457b4;

label_0x344ee4: ;
    if ((*DYVal(v8)) == (*DYVal(v10))) goto label_0x344f00;
    r333 = DYCallSDK(objc_enumerationMutation, r13);

label_0x344f00: ;
    if (!(&local_0x2e0[0x18] & 1)) goto label_0x345760;
    r334 = DYMsg(&local_0x2e0[0x18][0], @selector(uid));
    r335 = DYMsg(r331, @selector(containsObject:), r334);
    if ((r335 & 1)) goto label_0x345760;
    r336 = DYMsg(self, @selector(readings));
    r337 = DYMsg(&local_0x2e0[0x18][0], @selector(roomID));
    r338 = DYMsg(r336, @selector(objectForKeyedSubscript:), r337);
    r339 = DYMsg(r338, @selector(textAt:), r337);
    r340 = DYMsg(&local_0x2e0[0x18][0], @selector(setAvoid:), r330);
    r341 = DYMsg(&local_0x2e0[0x18][0], @selector(seat));
    r342 = DYMsg(self, @selector(owner));
    r343 = DYMsg(r342, @selector(viewIfLoaded));
    if (!r339) goto label_0x34570c;
    r344 = hook_or_fn_0x345fec(r341, r343, r330);
    if (!r344) goto label_0x345708;
    r345 = DYMsg(&local_0x2e0[0x18][0], @selector(bounds));
    r346 = hook_or_fn_0x346198(r341, r343, r330);
    r347 = DYMsg(r341, @selector(convertRect:toView:), r343, v3);
    r348 = DYCallSDK(CGRectIsEmpty, r347, r343, r343);
    if ((((d8 <= 18) ? r348 : (0 + 1)) & 1)) goto label_0x345708;
    if (d9 > 12) goto label_0x345708;
    r349 = DYCallSDK(CGRectInset, r348, r343, r343);
    r350 = DYMsg(&local_0x2e0[0x18][0], @selector(avoid));
    r351 = DYMsg(r350, @selector(countByEnumeratingWithState:objects:count:), &local_0xb60, &local_0xbe0, 16);
    if (!r351) goto label_0x345158;

label_0x3450ac: ;

label_0x3450b0: ;
    if ((*&hook_or_fn_0x349164) == (*&hook_or_fn_0x349164)) goto label_0x3450c0;
    r352 = DYCallSDK(objc_enumerationMutation, r350);

label_0x3450c0: ;
    r353 = hook_or_fn_0x345fec(d8[0], r343);
    if (!r353) goto label_0x34513c;
    r354 = DYMsg(d8[0], @selector(bounds));
    r355 = hook_or_fn_0x346198(d8[0], r343);
    r356 = DYCallSDK(CGRectIsEmpty, r355, r343);
    if ((r356 & 1)) goto label_0x34513c;
    r357 = DYMsg(d8[0], @selector(convertRect:toView:), r343, v3);
    if (d3 > d10) goto label_0x34513c;
    r358 = DYCallSDK(CGRectInset, r357, r343, r343);
    r359 = DYCallSDK(CGRectIntersectsRect, r358, r343, r343);
    if (!r359) goto label_0x345134;

label_0x345134: ;
    if ((0 + 1) == 20) goto label_0x345158;
    if ((0 + 1) < r351) goto label_0x3450b0;
    r360 = DYMsg(r350, @selector(countByEnumeratingWithState:objects:count:), &local_0xb60, &local_0xbe0, 16);
    if (r360) goto label_0x3450ac;
    r361 = hook_or_fn_0x191bfc(@"seatAudience.position", &local_0xb60, &local_0xbe0);
    r362 = DYMsg(r361, @selector(isEqual:), @"topLeft");
    if (!(r362 & 1)) goto label_0x345190;
    goto label_0x3451e0;

label_0x345190: ;
    r363 = DYMsg(r361, @selector(isEqual:), @"bottomLeft");
    if ((r363 & 1)) goto label_0x3451b8;
    r364 = DYMsg(r361, @selector(isEqual:), @"below");
    if (!(r364 & 1)) goto label_0x3451c0;

label_0x3451b8: ;
    goto label_0x3451dc;

label_0x3451c0: ;
    r365 = DYMsg(r361, @selector(isEqual:), @"bottomRight");

label_0x3451dc: ;

label_0x3451e0: ;
    r366 = hook_or_fn_0x191ba4(@"seatAudience.scale");
    r367 = hook_or_fn_0x191ba4(@"seatAudience.fontSize");
    r368 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v2, v3);
    r369 = DYMsg(r368, @selector(lineHeight));
    r370 = hook_or_fn_0x191bfc(@"seatAudience.countFormat");
    r371 = DYMsg(r370, @selector(isEqual:), @"compact");
    r372 = hook_or_fn_0x2f39e0(r339, @"compact");
    if (!r372) goto label_0x345310;
    r373 = DYMsg(r372, @selector(longLongValue));
    if (((r373 <= 0x5f5e0ff) ? DYVal(0 ) : DYVal(r371)) != 1) goto label_0x3452b8;
    r374 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld亿+");
    goto label_0x3452f8;

label_0x3452b8: ;
    if (((v0 <= 0x270f) ? DYVal(0 ) : DYVal(r371)) != 1) goto label_0x345300;
    r375 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld万+");

label_0x3452f8: ;
    goto label_0x345318;

label_0x345300: ;
    if ((v0 & 1)) goto label_0x345310;
    r376 = DYMsg(r339, @selector(length));
    if (r376 > 3) goto label_0x345774;

label_0x345310: ;
    r377 = DYMsg(@"在线 ", @selector(stringByAppendingString:), r339);
    r378 = hook_or_fn_0x190cc4(@"seatAudience.digitsOnly", r339);
    r379 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xae0, &local_0xa60, 1);
    r380 = DYMsg(((r378 != 0) ? DYVal(r339 ) : DYVal(r377)), @selector(sizeWithAttributes:), r379);
    r381 = hook_or_fn_0x346270(v8, &local_0x7e0, (0 + 1), &local_0xa60);
    r382 = DYCallSDK(CGRectIsNull, r381, &local_0x7e0, (0 + 1), &local_0xa60);
    if (!r382) goto label_0x345458;
    r383 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe0), &local_0xc60, 1);
    r384 = DYMsg(r339, @selector(sizeWithAttributes:), r383);
    r385 = hook_or_fn_0x346270(v8, &local_0x7e0, (0 + 1), &local_0xc60);
    r386 = DYCallSDK(CGRectIsNull, r385, &local_0x7e0, (0 + 1), &local_0xc60);
    if ((r386 & 1)) goto label_0x3456f8;
    r387 = DYMsg(self, @selector(badges));
    r388 = DYMsg(&local_0x2e0[0x18][0], @selector(uid));
    r389 = DYMsg(r387, @selector(objectForKeyedSubscript:), r388);
    if (r389) goto label_0x3454f8;
    r390 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r391 = DYMsg(r390, @selector(setUserInteractionEnabled:), 0);
    r392 = DYMsg(r390, @selector(setTextAlignment:), 1);
    r393 = DYMsg(r390, @selector(setIsAccessibilityElement:), 1);
    r394 = DYMsg(r390, @selector(setClipsToBounds:), 1);
    r395 = DYMsg(self, @selector(badges));
    r396 = DYMsg(&local_0x2e0[0x18][0], @selector(uid));
    r397 = DYMsg(r395, @selector(setObject:forKeyedSubscript:), r390, r396);
    r398 = DYCallSDK(CGRectIsEmpty, r395, &local_0x7e0, r390, r396);
    if ((r398 & 1)) goto label_0x3456f4;
    r399 = DYMsg(r343, @selector(bounds));
    r400 = DYCallSDK(CGRectContainsRect, r399, &local_0x7e0, r390, r396);
    if (((r341 == r343) ? DYVal(0 ) : DYVal(r400)) != 1) goto label_0x3456f4;
    r401 = DYMsg(r343, @selector(convertRect:toView:), r341, r396);
    r402 = DYMsg(r390, @selector(superview));
    if (((r402 == r341) & 1)) goto label_0x345578;
    r403 = DYMsg(r341, @selector(addSubview:), r390);
    r404 = DYMsg(r390, @selector(setHidden:), 0);
    r405 = DYMsg(r390, @selector(setAlpha:), 1);
    r406 = DYMsg(r390, @selector(frame));
    r407 = DYCallSDK(CGRectEqualToRect, r406, &local_0x7e0, 0, r396);
    if ((r407 & 1)) goto label_0x3455a0;
    r408 = DYMsg(r390, @selector(setFrame:), CGRectMake(1, d1, d2, d3));

label_0x3455a0: ;
    r409 = hook_or_fn_0x191bfc(@"seatAudience.backgroundColor");
    r410 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r411 = hook_or_fn_0x192304(r409, r410);
    r412 = hook_or_fn_0x191ba4(@"seatAudience.opacity", r410);
    r413 = DYMsg(r411, @selector(colorWithAlphaComponent:), v2);
    r414 = DYMsg(r390, @selector(setBackgroundColor:), r413);
    r415 = hook_or_fn_0x191bfc(@"seatAudience.textColor", r410, r413);
    r416 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r417 = hook_or_fn_0x192304(r415, r416, r413);
    r418 = DYMsg(r390, @selector(setTextColor:), r417);
    r419 = DYMsg(r390, @selector(setFont:), r368);
    r420 = DYMsg(r390, @selector(text));
    r421 = DYMsg(r420, @selector(isEqual:), r339);
    if ((r421 & 1)) goto label_0x3456a8;
    r422 = DYMsg(r390, @selector(setText:), r339);
    r423 = DYMsg(r390, @selector(setAccessibilityLabel:), r377);
    r424 = DYMsg(r390, @selector(layer));
    r425 = DYMsg(r424, @selector(setCornerRadius:), (d10 * 0.5));
    r426 = DYMsg(&local_0x2e0[0x18][0], @selector(uid));
    r427 = DYMsg(r235, @selector(addObject:), r426);
    r428 = DYMsg(&local_0x2e0[0x18][0], @selector(uid));
    r429 = DYMsg(r235, @selector(containsObject:), r428);
    if (!r429) goto label_0x34575c;
    r430 = DYMsg(&local_0x2e0[0x18][0], @selector(uid));
    r431 = DYMsg(r331, @selector(addObject:), r430);

label_0x345760: ;
    if ((0 + 1) < v0) goto label_0x344eec;
    goto label_0x3457a4;
    r432 = DYMsg(r339, @selector(mutableCopy));
    r433 = DYMsg(r432, @selector(length));

label_0x345780: ;
    if (r433 < 4) goto label_0x345318;
    r434 = DYMsg(r432, @selector(insertString:atIndex:), @",", (r433 - 3));
    goto label_0x345780;

label_0x3457a4: ;
    r435 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x4e0, 16);
    if (r435) goto label_0x344ee4;
    r436 = DYMsg(self, @selector(badges));
    r437 = DYMsg(r436, @selector(allKeys));
    r438 = DYMsg(r437, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x460, 16);
    if (!r438) goto label_0x34587c;

label_0x3457f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x345808;
    r439 = DYCallSDK(objc_enumerationMutation, r437);

label_0x345808: ;
    r440 = DYMsg(r235, @selector(containsObject:), v8[0]);
    if ((r440 & 1)) goto label_0x345860;
    r441 = DYMsg(self, @selector(badges));
    r442 = DYMsg(r441, @selector(objectForKeyedSubscript:), v8[0]);
    r443 = DYMsg(r442, @selector(removeFromSuperview));
    r444 = DYMsg(self, @selector(badges));
    r445 = DYMsg(r444, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r438) goto label_0x3457fc;
    r446 = DYMsg(r437, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x460, 16);
    if (r446) goto label_0x3457f8;
    r447 = __Block_object_dispose(&local_0x2e0, 8, &local_0xe0, &local_0x460);
    if (stack_chk_guard != v8) goto label_0x3458f4;
    return;

label_0x3458f4: ;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a1c;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;
    goto label_0x345a04;

label_0x345a04: ;
    goto label_0x345a24;
    goto label_0x345a1c;
    goto label_0x345a1c;
    goto label_0x345a2c;

label_0x345a1c: ;
    r448 = __Block_object_dispose(&local_0x3b0, 8);

label_0x345a24: ;
    r449 = __Block_object_dispose(&local_0x2e0, 8);
    r450 = __Unwind_Resume(v0, 8);

label_0x342ebc: ;
label_0x342f30: ;
label_0x3430c0: ;
label_0x3430c4: ;
label_0x3431cc: ;
label_0x3431f0: ;
label_0x3432e4: ;
label_0x34330c: ;
label_0x343338: ;
label_0x343344: ;
label_0x343488: ;
label_0x3434f4: ;
label_0x343514: ;
label_0x343634: ;
label_0x343718: ;
label_0x343854: ;
label_0x343858: ;
label_0x343874: ;
label_0x343904: ;
label_0x343908: ;
label_0x343920: ;
label_0x34395c: ;
label_0x343a80: ;
label_0x343a98: ;
label_0x343b00: ;
label_0x343c8c: ;
label_0x343e1c: ;
label_0x343e38: ;
label_0x343e3c: ;
label_0x343e70: ;
label_0x343e90: ;
label_0x343f00: ;
label_0x343f18: ;
label_0x343f44: ;
label_0x343f70: ;
label_0x344040: ;
label_0x344048: ;
label_0x344064: ;
label_0x34418c: ;
label_0x344250: ;
label_0x344258: ;
label_0x34433c: ;
label_0x344358: ;
label_0x344544: ;
label_0x344548: ;
label_0x344568: ;
label_0x34461c: ;
label_0x344638: ;
label_0x34479c: ;
label_0x3447a0: ;
label_0x344870: ;
label_0x344958: ;
label_0x3449a8: ;
label_0x344b8c: ;
label_0x344bf8: ;
label_0x344bfc: ;
label_0x344c1c: ;
label_0x344c20: ;
label_0x344c30: ;
label_0x344c34: ;
label_0x344c38: ;
label_0x344c88: ;
label_0x344d68: ;
label_0x344d9c: ;
label_0x344e58: ;
label_0x344e74: ;
label_0x344eec: ;
label_0x34513c: ;
label_0x345158: ;
label_0x345318: ;
label_0x345458: ;
label_0x3454f8: ;
label_0x345578: ;
label_0x3456a8: ;
label_0x3456f4: ;
label_0x3456f8: ;
label_0x345708: ;
label_0x34570c: ;
label_0x34575c: ;
label_0x345774: ;
label_0x3457b4: ;
label_0x3457fc: ;
label_0x345860: ;
label_0x34587c: ;
label_0x345894: ;
label_0x3458d4: ;
label_0x345a2c: ;
    return;
}

// [0x345a30..0x345a44]
- (id)owner {
    return self->_owner;
}

// [0x345a44..0x345a48]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x345a48..0x345a5c]
- (id)provider {
    return self->_provider;
}

// [0x345a5c..0x345a60]
- (void)setProvider:(id)provider {
    self->_provider = provider;
    return;
}

// [0x345a60..0x345a64]
- (id)roomID {
    return self->_roomID;
}

// [0x345a64..0x345a68]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x345a68..0x345a6c]
- (id)accountID {
    return self->_accountID;
}

// [0x345a6c..0x345a70]
- (void)setAccountID:(id)accountID {
    self->_accountID = accountID;
    return;
}

// [0x345a70..0x345a74]
- (id)readings {
    return self->_readings;
}

// [0x345a74..0x345a90]
- (void)setReadings:(id)readings {
    self->_readings = readings;
    return;
}

// [0x345a90..0x345a94]
- (id)badges {
    return self->_badges;
}

// [0x345a94..0x345ab0]
- (void)setBadges:(id)badges {
    self->_badges = badges;
    return;
}

// [0x345ab0..0x345ab4]
- (double)layoutAt {
    return self->_layoutAt;
}

// [0x345ab4..0x345ab8]
- (void)setLayoutAt:(double)layoutAt {
    self->_layoutAt = layoutAt;
    return;
}

// [0x345ab8..0x345abc]
- (double)nextTrackSearch {
    return self->_nextTrackSearch;
}

// [0x345abc..0x345ac0]
- (void)setNextTrackSearch:(double)nextTrackSearch {
    self->_nextTrackSearch = nextTrackSearch;
    return;
}

// [0x345ac0..0x345ad4]
- (id)pkTrack {
    return self->_pkTrack;
}

// [0x345ad4..0x345ad8]
- (void)setPkTrack:(id)pkTrack {
    self->_pkTrack = pkTrack;
    return;
}

// [0x345ad8..0x345adc]
- (id)tickets {
    return self->_tickets;
}

// [0x345adc..0x345af8]
- (void)setTickets:(id)tickets {
    self->_tickets = tickets;
    return;
}

// [0x345af8..0x345afc]
- (BOOL)refreshing {
    return self->_refreshing;
}

// [0x345afc..0x345b00]
- (void)setRefreshing:(BOOL)refreshing {
    self->_refreshing = refreshing;
    return;
}

// [0x345b00..0x345b04]
- (BOOL)updatePending {
    return self->_updatePending;
}

// [0x345b04..0x345b08]
- (void)setUpdatePending:(BOOL)updatePending {
    self->_updatePending = updatePending;
    return;
}


@end
