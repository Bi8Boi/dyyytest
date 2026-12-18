// ============================================================================
//  DY778LivePointsRunner.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LivePointsRunner : NSObject
//  Layout    : Binary Class @ 0x885f70 | Instance Size: 224 bytes
//  Members   : 32 ivars, 32 properties, 91 methods, 6 helper/hook funcs
//  Pref Keys : DY778.LivePoints
//  Class Refs: DY778LivePointsRecord, DY778RadarNetwork, NSArray, NSDate, NSDictionary, NSMutableDictionary, NSMutableSet, NSNotificationCenter (+7 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2ea75c..0x2ea860] // Refs: NSDate
DYVal hook_or_fn_0x2ea75c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v21;
    r1 = DYMsg(arg0[0x20], @selector(epoch));
    if (arg0[0x38] != r1) goto label_0x2ea808;
    r2 = DYMsg(arg0[0x20], @selector(requestID));
    if (arg0[0x40] != r2) goto label_0x2ea808;
    r3 = DYMsg(arg0[0x20], @selector(busy));
    if (!r3) goto label_0x2ea808;
    r4 = DYMsg(r3, @selector(scope));
    r5 = DYMsg(v21, @selector(isEqual:), r4);
    if (!r5) goto label_0x2ea818;
    r6 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r7 = hook_or_fn_0x2eb888(r6, arg1, r4, arg3);
    r8 = DYMsg(arg0[0x30], @selector(isEqual:), r7);
    if (!r8) goto label_0x2ea84c;
    r9 = DYMsg(arg0[0x20], @selector(current));
    if (!(r9 & 1)) goto label_0x2ea820;
    goto label_0x2ea850;

label_0x2ea808: ;

label_0x2ea80c: ;
    return 0;

label_0x2ea818: ;
    goto label_0x2ea858;

label_0x2ea820: ;
    r10 = DYMsg(DYVal(0)[0x20], @selector(canWaitForVisibility));
    if (!r10) goto label_0x2ea84c;
    r11 = DYMsg(DYVal(0)[0x20], @selector(host));
    r12 = hook_or_fn_0x2eadcc(r11);
    goto label_0x2ea850;

label_0x2ea84c: ;
    goto label_0x2ea80c;

label_0x2ea850: ;
label_0x2ea858: ;
    return (DYVal)DYVal();
}

// [0x2ea860..0x2ea8c0]
DYVal hook_or_fn_0x2ea860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    double d0 = 0.0;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!arg0[0x30]) goto label_0x2ea8b8;
    r1 = DYMsg(arg0[0x20], @selector(current));
    if (!r1) goto label_0x2ea8b8;
    r2 = DYMsg(arg0[0x20], @selector(startWait));
    if (d0 <= 0.0) goto label_0x2ea89c;
    goto label_0x2ea8b8;

label_0x2ea89c: ;
    r3 = DYMsg(v0, @selector(reserveBox:), v2);
    if (!r3) goto label_0x2ea8b8;
    *(arg0[0x38][0x8] + 0x18) = 1;

label_0x2ea8b8: ;
    return v0;
}

// [0x2ea8c0..0x2eada0] // Refs: NSDate, NSMutableSet, NSString
DYVal hook_or_fn_0x2ea8c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    r1 = DYMsg(arg0[0x20], @selector(epoch));
    if (arg0[0x50] != r1) goto label_0x2ead3c;
    r2 = DYMsg(arg0[0x20], @selector(requestID));
    if (arg0[0x58] != r2) goto label_0x2ead3c;
    r3 = DYMsg(arg0[0x20], @selector(busy));
    if (!r3) goto label_0x2ead3c;
    r4 = DYMsg(r3, @selector(scope));
    r5 = DYMsg(arg0[0x58], @selector(isEqual:), r4);
    if (!r5) goto label_0x2ead3c;
    r6 = DYMsg(arg0[0x20], @selector(setBusy:), 0);
    r7 = DYMsg(arg0[0x20], @selector(pauseIfCovered));
    r8 = DYMsg(arg0[0x20], @selector(current));
    if ((r8 & 1)) goto label_0x2ea94c;
    if (!r7) goto label_0x2ead3c;

label_0x2ea94c: ;
    if (!r7) goto label_0x2ea968;
    if (!arg0[0x30]) goto label_0x2ea968;
    if (arg0[0x48][0x8][0x18] != 1) goto label_0x2ead3c;

label_0x2ea968: ;
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = hook_or_fn_0x2eb888(r9);
    r11 = DYMsg(arg0[0x38], @selector(isEqual:), r10);
    if (!(r11 & 1)) goto label_0x2eaa34;
    r12 = DYMsg(arg0[0x40], @selector(isEqual:), @"enter");
    if (!r12) goto label_0x2eaa40;
    if ((((arg2 == 0) ? @selector(iconOnlyMode) : (0 + 1)) & 1)) goto label_0x2eaa4c;
    r13 = hook_or_fn_0x2eb2a4(arg1, @"enter");
    if (!r13) goto label_0x2eaa50;
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"total");
    r15 = DYMsg(arg0[0x20], @selector(setLastTotal:), r14);
    r16 = DYMsg(arg0[0x20], @selector(reconcileSubmitted:allowRetry:), r13, 0);
    r17 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"done");
    r18 = DYMsg(r17, @selector(boolValue));
    if (!r18) goto label_0x2eaa50;
    r19 = DYMsg(arg0[0x20], @selector(finishDayWithUnverifiedCredit:), 0);
    goto label_0x2ead38;

label_0x2eaa34: ;
    r20 = DYMsg(arg0[0x20], @selector(tick));
    goto label_0x2ead3c;

label_0x2eaa40: ;
    if (!arg2) goto label_0x2eaa58;
    goto label_0x2eaa6c;

label_0x2eaa4c: ;
    r21 = DYMsg(arg0[0x20], @selector(request:box:), @"refresh", 0);
    goto label_0x2ead38;

label_0x2eaa58: ;
    r22 = hook_or_fn_0x2eb2a4(arg1);

label_0x2eaa6c: ;
    if (!arg0[0x30]) goto label_0x2eab40;
    if (!r22) goto label_0x2eab40;
    r23 = DYMsg(objc_getClass("NSString"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x30], r23);
    if (!(r24 & 1)) goto label_0x2eab34;
    r25 = DYMsg(arg0[0x30], @selector(length));
    if (!r25) goto label_0x2eab34;
    r26 = hook_or_fn_0x2eb2a4(arg1, r23);
    r27 = hook_or_fn_0x2eb698(arg1, r23);
    r28 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"score");
    r29 = hook_or_fn_0x2eb798(r28, r23, @"score");
    if (!r29) goto label_0x2eab24;
    r30 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"invalidTotal");
    r31 = DYMsg(r30, @selector(boolValue));
    if ((r31 & 1)) goto label_0x2eab20;
    r32 = DYMsg(r29, @selector(longLongValue));
    if (r32 < 0xf4241) goto label_0x2ead4c;

label_0x2eab24: ;
    goto label_0x2eab38;

label_0x2eab34: ;
    r33 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"total");
    if (!0) goto label_0x2eab70;
    if (!r33) goto label_0x2eab78;
    r34 = DYMsg(r33, @selector(longLongValue));
    r35 = DYMsg(0, @selector(longLongValue));
    if (r34 >= r35) goto label_0x2eab78;

label_0x2eab70: ;
    goto label_0x2eabcc;

label_0x2eab78: ;
    r36 = DYMsg(arg0[0x20], @selector(lastTotal));
    if (!r33) goto label_0x2eabc8;
    if (!r36) goto label_0x2eabc8;
    r37 = DYMsg(r33, @selector(longLongValue));
    r38 = DYMsg(arg0[0x20], @selector(lastTotal));
    r39 = DYMsg(r38, @selector(longLongValue));
    r40 = DYMsg(0, @selector(longLongValue));

label_0x2eabcc: ;
    if (!arg0[0x30]) goto label_0x2eacac;
    r41 = DYMsg(arg0[0x20], @selector(deferredBoxes));
    if (r41) goto label_0x2eac0c;
    r42 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r43 = DYMsg(arg0[0x20], @selector(setDeferredBoxes:), r42);

label_0x2eac0c: ;
    r44 = DYMsg(arg0[0x20], @selector(deferredBoxes));
    r45 = DYMsg(r44, @selector(addObject:), arg0[0x30]);
    r46 = DYMsg(arg0[0x20], @selector(setUnverifiedClaim:), ((r37 - r39) != r40));
    if ((((r37 - r39) != r40) & 1)) goto label_0x2eac58;
    r47 = DYMsg(0, @selector(longLongValue));
    r48 = DYMsg(arg0[0x20], @selector(gained));
    r49 = DYMsg(arg0[0x20], @selector(setGained:), (r48 + r47));

label_0x2eac58: ;
    if (!r22) goto label_0x2eac8c;
    r50 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"total");
    r51 = DYMsg(arg0[0x20], @selector(setLastTotal:), r50);
    r52 = DYMsg(arg0[0x20], @selector(reconcileSubmitted:allowRetry:), r22, 0);

label_0x2eac8c: ;
    r53 = DYMsg(arg0[0x20], @selector(setStatus:), @"正在核对领取结果");
    r54 = DYMsg(arg0[0x20], @selector(notify));
    r55 = DYMsg(arg0[0x20], @selector(request:box:), @"refresh", 0);
    goto label_0x2ead30;

label_0x2eacac: ;
    if (!r22) goto label_0x2eacc8;
    r56 = DYMsg(arg0[0x20], @selector(reconcileSubmitted:allowRetry:), r22, 1);
    r57 = DYMsg(arg0[0x20], @selector(consume:), r22);
    goto label_0x2ead30;

label_0x2eacc8: ;
    if (!arg2) goto label_0x2eacfc;
    r58 = DYMsg(arg2, @selector(code));
    r59 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"积分任务请求失败（%ld）");
    goto label_0x2ead04;

label_0x2eacfc: ;

label_0x2ead04: ;
    r60 = DYMsg(@"积分任务列表无法识别", @selector(stringByAppendingString:), @"，稍后重试");
    r61 = DYMsg(arg0[0x20], @selector(failed:), r60);
    return arg1;

label_0x2ead4c: ;
    r62 = DYMsg(@"积分任务列表无法识别", @selector(objectForKeyedSubscript:), @"states");
    r63 = DYMsg(r62, @selector(objectForKeyedSubscript:), r33);
    r64 = DYMsg(r63, @selector(integerValue));
    if (r64 != 3) goto label_0x2eab24;
    goto label_0x2eab28;

label_0x2eaa50: ;
label_0x2eab20: ;
label_0x2eab28: ;
label_0x2eab38: ;
label_0x2eab40: ;
label_0x2eabc8: ;
label_0x2ead30: ;
label_0x2ead38: ;
label_0x2ead3c: ;
    return (DYVal)DYVal();
}

// [0x2eada0..0x2eadcc]
DYVal hook_or_fn_0x2eada0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
}

// [0x2eadcc..0x2eafd8]
DYVal hook_or_fn_0x2eadcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x2eae10;
    r1 = DYMsg(g_data_0x88e870, @selector(host));
    if (arg0 != r1) goto label_0x2eae0c;
    r2 = DYMsg(arg0, @selector(isBeingDismissed));
    if (!r2) goto label_0x2eae2c;

label_0x2eae10: ;
    if (stack_chk_guard != v8) goto label_0x2eafd4;
    return 0;
    r3 = DYMsg(arg0, @selector(isMovingFromParentViewController));
    if ((r3 & 1)) goto label_0x2eae10;
    r4 = DYMsg(arg0, @selector(viewIfLoaded));
    r5 = DYCallSDK(objc_getAssociatedObject, r4, 0x88be70);
    r6 = DYMsg(r5, @selector(menu));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x2eaeb4;
    r8 = DYMsg(r5, @selector(menu));
    r9 = DYMsg(r8, @selector(superview));
    if (r9 == r4) goto label_0x2eaf64;
    r10 = hook_or_fn_0x2e33e0(arg0, 0x88be70);
    if ((r10 & 1)) goto label_0x2eafa4;
    r11 = DYMsg(g_data_0x88e870, @selector(panels));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r12) goto label_0x2eae0c;

label_0x2eaef0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2eaf00;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg((*DYVal(v8))[0], @selector(isBeingPresented));
    if ((r14 & 1)) goto label_0x2eafa0;
    r15 = DYMsg((*DYVal(v8))[0], @selector(presentingViewController));
    if (r15) goto label_0x2eaf9c;
    r16 = DYMsg((*DYVal(v8))[0], @selector(viewIfLoaded));
    r17 = DYMsg(r16, @selector(window));
    if (r17) goto label_0x2eafa0;
    if ((0 + 1) < r12) goto label_0x2eaef4;
    r18 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r18) goto label_0x2eae0c;
    goto label_0x2eaef0;

label_0x2eaf64: ;
    r19 = DYMsg(r18, @selector(menu));
    r20 = DYMsg(r19, @selector(isHidden));
    if ((r20 & 1)) goto label_0x2eaec4;
    goto label_0x2eafa4;

label_0x2eaf9c: ;

label_0x2eafa4: ;
    r21 = DYMsg(g_data_0x88e870, @selector(room));
    r22 = hook_or_fn_0x2f7764(arg0);
    r23 = DYMsg(r21, @selector(isEqual:), r22);
    goto label_0x2eae14;

label_0x2eafd4: ;

label_0x2eae0c: ;
label_0x2eae14: ;
label_0x2eae2c: ;
label_0x2eaeb4: ;
label_0x2eaec4: ;
label_0x2eaef4: ;
label_0x2eaf00: ;
label_0x2eafa0: ;
    return (DYVal)DYVal();
}

// [0x2eafd8..0x2eb064]
DYVal hook_or_fn_0x2eafd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(isEqual:), @"remaining");
    if (!r1) goto label_0x2eb018;
    r2 = hook_or_fn_0x2eb064(r1, arg1, @"remaining", arg3);
    goto label_0x2eb048;

label_0x2eb018: ;
    r3 = DYMsg(arg0, @selector(isEqual:), @"entry");
    if (!r3) goto label_0x2eb040;
    r4 = hook_or_fn_0x2eb064(r3, @"entry");
    goto label_0x2eb048;

label_0x2eb040: ;
    return 0;

label_0x2eb048: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LivePointsRunner

@implementation DY778LivePointsRunner

// [0x2e7ee0..0x2e7f4c]
- (void)setStatus:(id)status {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(status, @selector(copy));
    *(self + 0x38) = r1;
    r2 = DYMsg(self, @selector(host));
    if (!r2) goto label_0x2e7f40;
    r3 = DYMsg(status, @selector(length));
    if (!r3) goto label_0x2e7f40;
    r4 = DYMsg(self, @selector(setLastResult:), status);
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(self, @selector(setLastResultAt:), r5);

label_0x2e7f40: ;
    return;
}

// [0x2e7f4c..0x2e8028]
- (BOOL)canWaitForVisibility {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x190cc4(@"livePoints.enabled");
    if (!r1) goto label_0x2e7f90;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (!r3) goto label_0x2e7f98;
    goto label_0x2e8018;

label_0x2e7f90: ;
    goto label_0x2e801c;

label_0x2e7f98: ;
    r4 = DYMsg(0, @selector(host));
    if (!r4) goto label_0x2e7ff8;
    r5 = DYMsg(0, @selector(room));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x2e8000;
    r7 = DYMsg(0, @selector(account));
    r8 = DYMsg(0, @selector(accountGeneration));
    r9 = hook_or_fn_0x211eb8(r7, r8);
    if (!r9) goto label_0x2e8008;
    r10 = hook_or_fn_0x302ae4(r9, r8);
    goto label_0x2e800c;

label_0x2e7ff8: ;
    goto label_0x2e8014;

label_0x2e8000: ;
    goto label_0x2e8010;

label_0x2e8008: ;

label_0x2e801c: ;
    return 0;

label_0x2e800c: ;
label_0x2e8010: ;
label_0x2e8014: ;
label_0x2e8018: ;
    return (BOOL)DYVal();
}

// [0x2e8028..0x2e80dc]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(canWaitForVisibility));
    if (!r1) goto label_0x2e806c;
    r2 = DYMsg(self, @selector(host));
    r3 = hook_or_fn_0x2eadcc(r2);
    if (!(r3 & 1)) goto label_0x2e8074;
    goto label_0x2e80cc;

label_0x2e806c: ;
    goto label_0x2e80d0;

label_0x2e8074: ;
    r4 = DYMsg(0, @selector(host));
    r5 = DYMsg(0, @selector(room));
    r6 = hook_or_fn_0x302d00(r4, r5);
    if (!r6) goto label_0x2e80c0;
    r7 = DYMsg(0, @selector(room));
    r8 = hook_or_fn_0x3030c8(r7, r5);
    goto label_0x2e80c4;

label_0x2e80c0: ;

label_0x2e80d0: ;
    return 0;

label_0x2e80c4: ;
label_0x2e80cc: ;
    return (BOOL)DYVal();
}

// [0x2e80dc..0x2e815c]
- (BOOL)pauseIfCovered {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(canWaitForVisibility));
    if (!r1) goto label_0x2e814c;
    r2 = DYMsg(self, @selector(host));
    r3 = hook_or_fn_0x2eadcc(r2);
    if (!r3) goto label_0x2e814c;
    r4 = DYMsg(self, @selector(setPausedForPanel:), 1);
    r5 = DYMsg(self, @selector(setWaitingVisibility:), 1);
    r6 = DYMsg(self, @selector(timer));
    r7 = DYMsg(r6, @selector(invalidate));
    r8 = DYMsg(self, @selector(setTimer:), 0);
    goto label_0x2e8150;

label_0x2e814c: ;

label_0x2e8150: ;
    return 0;
}

// [0x2e815c..0x2e8198]
- (void)notify {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(postNotificationName:object:), @"DY778LivePointsChanged", 0);
    return;
}

// [0x2e8198..0x2e821c]
- (void)finishBatch {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(gained));
    if (r1 < 1) goto label_0x2e8214;
    r2 = DYMsg(self, @selector(gained));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本次自动领取 %lld 积分");
    r4 = hook_or_fn_0x192894(@"livePoints", r3, 0, 1);
    DYMsg(self, @selector(setGained:), 0);
    return;

label_0x2e8214: ;
    return;
}

// [0x2e821c..0x2e82a8] // Keys: DY778.LivePoints
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(epoch));
    r2 = DYMsg(self, @selector(setEpoch:), (r1 + 1));
    r3 = DYMsg(self, @selector(setWaitingVisibility:), 0);
    r4 = DYMsg(self, @selector(setPausedForPanel:), 0);
    r5 = DYMsg(self, @selector(timer));
    r6 = DYMsg(r5, @selector(invalidate));
    r7 = DYMsg(self, @selector(setTimer:), 0);
    r8 = DYMsg(self, @selector(setBusy:), 0);
    r9 = DYMsg(self, @selector(current));
    if (!r9) goto label_0x2e8278;
    r10 = DYMsg(self, @selector(finishBatch));
    r11 = DYMsg(self, @selector(setGained:), 0);
    r12 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r13 = DYMsg(r12, @selector(cancelOwner:), @"DY778.LivePoints");
    return;

label_0x2e8278: ;
    return;
}

// [0x2e82a8..0x2e83b0]
- (void)schedule:(double)schedule {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = DYMsg(self, @selector(timer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setTimer:), 0);
    r4 = DYMsg(self, @selector(canWaitForVisibility));
    if (!r4) goto label_0x2e8398;
    r5 = DYMsg(self, @selector(pauseIfCovered));
    if ((r5 & 1)) goto label_0x2e8398;
    *&local_0x28 = /* weak */ self;
    r6 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 0, &local_0x0, v4);
    r7 = DYMsg(self, @selector(setTimer:), r6);
    r8 = DYMsg(self, @selector(timer));
    r9 = DYMsg(r8, @selector(setTolerance:), r6);
    r10 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r11 = DYMsg(self, @selector(timer));
    r12 = DYMsg(r10, @selector(addTimer:forMode:), r11, DYVal(NSRunLoopCommonModes));

label_0x2e8398: ;
    return;
    goto label_0x2e83a4;
    r13 = __Unwind_Resume(v0);

label_0x2e83a4: ;
    return;
}

// [0x2e83b0..0x2e84a4]
- (double)startWait {
    DYVal r1, r2, r3, r4, r5, r6, r7, tmp8;
    DYVal v30, v9;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    r3 = DYCallSDK(fmod, r2, v30);
    r4 = DYMsg(self, @selector(timing));
    r5 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r6 = DYMsg(r5, @selector(systemUptime));
    r7 = DYMsg(self, @selector(enteredAt));
    if (!r4) goto label_0x2e8474;
    tmp8 = ((v9 != 0x7ff0000000000000) ? ((@selector(iconOnlyMode) >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    if (!(((v9 <= 0x7ff0000000000000) ? tmp8 : (0 + 1)) & 1)) goto label_0x2e847c;
    goto label_0x2e8494;

label_0x2e8474: ;
    goto label_0x2e8494;

label_0x2e847c: ;
    return (v30 - d0);

label_0x2e8494: ;
    return (double)DYVal();
}

// [0x2e84a4..0x2e8570]
- (BOOL)waitingForStart {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(startWait));
    if (d0 <= 0.0) goto label_0x2e8560;
    r2 = DYMsg(self, @selector(timing));
    r3 = DYMsg(self, @selector(setStatus:), ((r2 == 1) ? DYVal(@"等待当日结束前的领取时段（北京时间）" ) : DYVal(@"等待入场延时结束")));
    r4 = DYMsg(self, @selector(schedule:), ((r2 == 1) ? DYVal(@"等待当日结束前的领取时段（北京时间）" ) : DYVal(@"等待入场延时结束")));
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(r5, @selector(dateByAddingTimeInterval:), ((r2 == 1) ? DYVal(@"等待当日结束前的领取时段（北京时间）" ) : DYVal(@"等待入场延时结束")));
    r7 = DYMsg(self, @selector(timer));
    r8 = DYMsg(r7, @selector(setFireDate:), r6);
    r9 = DYMsg(self, @selector(timer));
    r10 = DYMsg(r9, @selector(setTolerance:), r6);
    r11 = DYMsg(self, @selector(notify));

label_0x2e8560: ;
    return (d8 > 0.0);
}

// [0x2e8570..0x2e8670]
- (void)waitAfterRound {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(roundEndedAt));
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(r1, @selector(timeIntervalSinceDate:), r2);
    r4 = DYMsg(self, @selector(intervalMinutes));
    if ((d8 + d0) <= 0.0) goto label_0x2e8650;
    r5 = DYMsg(self, @selector(waitingConfirmation));
    r6 = DYMsg(self, @selector(intervalMinutes));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（间隔 %lu 分钟）");
    r8 = DYMsg(self, @selector(setStatus:), r7);
    r9 = DYMsg(self, @selector(schedule:), r7);
    DYMsg(self, @selector(notify));
    return;
    r10 = DYMsg(self, @selector(setRoundEndedAt:), 0);
    DYMsg(self, @selector(tick));
    return;

label_0x2e8650: ;
    return;
}

// [0x2e8670..0x2e87e0]
- (void)preferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = DYMsg(self, @selector(enabledSnapshot));
    r2 = hook_or_fn_0x190cc4(@"livePoints.enabled", v30);
    if (r1 == r2) goto label_0x2e86bc;
    r3 = DYMsg(self, @selector(setRoundEndedAt:), 0);
    DYMsg(self, @selector(refresh));
    return;
    r4 = hook_or_fn_0x191ba4(@"livePoints.checkMinutes", v30, 0);
    r5 = hook_or_fn_0x2eb174(r4, v30, 0);
    r6 = hook_or_fn_0x191bfc(@"livePoints.timing", v30, 0);
    r7 = hook_or_fn_0x191ba4(@"livePoints.remainingSeconds", v30, 0);
    r8 = hook_or_fn_0x191ba4(@"livePoints.entrySeconds", v30, 0);
    r9 = hook_or_fn_0x2eafd8(r6, v30, 0);
    r10 = DYMsg(self, @selector(timing));
    if (r9 != r10) goto label_0x2e8724;
    r11 = DYMsg(self, @selector(timing));
    goto label_0x2e8728;

label_0x2e8724: ;
    r12 = DYMsg(self, @selector(setTiming:), r9);
    if ((1 & 1)) goto label_0x2e8748;
    r13 = DYMsg(self, @selector(intervalMinutes));
    if (r13 == r5) goto label_0x2e87d8;
    r14 = DYMsg(self, @selector(setIntervalMinutes:), r5);
    r15 = DYMsg(self, @selector(busy));
    if ((r15 & 1)) goto label_0x2e87d8;
    r16 = DYMsg(self, @selector(current));
    if (!r16) goto label_0x2e87d8;
    if ((1 & 1)) goto label_0x2e8790;
    r17 = DYMsg(self, @selector(record));
    r18 = DYMsg(r17, @selector(failedAt));
    if (!r18) goto label_0x2e87a8;

label_0x2e8790: ;
    DYMsg(self, @selector(tick));
    return;

label_0x2e87a8: ;
    r19 = DYMsg(self, @selector(roundEndedAt));
    if (!r19) goto label_0x2e87d8;
    DYMsg(self, @selector(waitAfterRound));
    return;

label_0x2e87d8: ;
    return;

label_0x2e86bc: ;
label_0x2e8728: ;
label_0x2e8748: ;
    return;
}

// [0x2e87e0..0x2e8920]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = hook_or_fn_0x191bfc(@"livePoints.timing");
    r2 = hook_or_fn_0x191ba4(@"livePoints.remainingSeconds");
    r3 = hook_or_fn_0x191ba4(@"livePoints.entrySeconds");
    r4 = hook_or_fn_0x2eafd8(r1);
    r5 = DYMsg(self, @selector(setTiming:), r4);
    r6 = DYMsg(self, @selector(accountGeneration));
    r7 = hook_or_fn_0x211e74(r6, r4);
    if (r6 != r7) goto label_0x2e8878;
    r8 = DYMsg(self, @selector(account));
    r9 = hook_or_fn_0x21179c(r8, r4);
    r10 = DYMsg(r8, @selector(isEqual:), r9);
    if ((r10 & 1)) goto label_0x2e8880;
    r11 = DYMsg(self, @selector(setEnteredAt:), r9);
    r12 = hook_or_fn_0x190cc4(@"livePoints.enabled", r9);
    r13 = DYMsg(self, @selector(setEnabledSnapshot:), r12);
    r14 = hook_or_fn_0x191ba4(@"livePoints.checkMinutes", r12);
    r15 = hook_or_fn_0x2eb174(r14, r12);
    r16 = DYMsg(self, @selector(setIntervalMinutes:), r15);
    r17 = DYMsg(self, @selector(stop));
    r18 = hook_or_fn_0x21179c(r17, r15);
    r19 = DYMsg(self, @selector(setAccount:), r18);
    r20 = hook_or_fn_0x211e74(r18, r18);
    r21 = DYMsg(self, @selector(setAccountGeneration:), r20);
    r22 = DYMsg(self, @selector(enabledSnapshot));
    r23 = DYMsg(self, @selector(setStatus:), ((r22 != 0) ? DYVal(@"等待可见直播间；在前台自动检查" ) : DYVal(@"自动领取已关闭")));
    r24 = DYMsg(self, @selector(canWaitForVisibility));
    if (!r24) goto label_0x2e8908;
    DYMsg(self, @selector(tick));
    return;

label_0x2e8908: ;
    DYMsg(self, @selector(notify));
    return;

label_0x2e8878: ;
label_0x2e8880: ;
    return;
}

// [0x2e8920..0x2e89ec]
- (double)remainingRetryForRecord:(id)remainingRetryForRecord {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = DYMsg(remainingRetryForRecord, @selector(failedAt));
    if (!r1) goto label_0x2e89d8;
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(remainingRetryForRecord, @selector(failedAt));
    r4 = DYMsg(r2, @selector(timeIntervalSinceDate:), r3);
    r5 = DYMsg(self, @selector(intervalMinutes));
    r6 = DYMsg(remainingRetryForRecord, @selector(retryAfter));
    r7 = DYMsg(remainingRetryForRecord, @selector(failedAt));
    r8 = DYMsg(r6, @selector(timeIntervalSinceDate:), r7);
    goto label_0x2e89dc;

label_0x2e89d8: ;
    return d0;

label_0x2e89dc: ;
    return (double)DYVal();
}

// [0x2e89ec..0x2e8b6c]
- (void)failed:(id)failed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(self, @selector(record));
    r2 = DYMsg(r1, @selector(failures));
    r3 = DYMsg(self, @selector(record));
    r4 = DYMsg(r3, @selector(setFailures:), (((r2 + 1) >= 4) ? 4 : (r2 + 1)));
    r5 = DYMsg(self, @selector(record));
    r6 = DYMsg(r5, @selector(failures));
    r7 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r8 = DYMsg(self, @selector(record));
    r9 = DYMsg(r8, @selector(setFailedAt:), r7);
    r10 = DYMsg(self, @selector(record));
    r11 = DYMsg(r10, @selector(setFailureReason:), failed);
    r12 = DYMsg(self, @selector(record));
    r13 = DYMsg(r12, @selector(failedAt));
    r14 = DYMsg(r13, @selector(dateByAddingTimeInterval:), failed);
    r15 = DYMsg(self, @selector(record));
    r16 = DYMsg(r15, @selector(setRetryAfter:), r14);
    r17 = DYMsg(self, @selector(setStatus:), failed);
    r18 = DYMsg(self, @selector(finishBatch));
    r19 = DYMsg(self, @selector(notify));
    r20 = DYMsg(self, @selector(record));
    r21 = DYMsg(self, @selector(remainingRetryForRecord:), r20);
    r22 = DYMsg(self, @selector(schedule:), r20);
    return;
}

// [0x2e8b6c..0x2e8bb0]
- (id)completionLedger {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(dictionaryForKey:), @"livePoints.completedDay");
    return r2;
}

// [0x2e8bb0..0x2e8c78]
- (id)editableLedger {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(completionLedger));
    r2 = DYMsg(self, @selector(day));
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"day");
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if (!(r4 & 1)) goto label_0x2e8c18;
    r5 = DYMsg(r1, @selector(mutableCopy));
    goto label_0x2e8c54;

label_0x2e8c18: ;
    r6 = DYMsg(r5, @selector(day));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r8 = DYMsg(r7, @selector(mutableCopy));
    if (stack_chk_guard != stack_chk_guard) goto label_0x2e8c74;
    return r8;

label_0x2e8c74: ;

label_0x2e8c54: ;
    return (id)DYVal();
}

// [0x2e8c78..0x2e8d70]
- (id)submittedBoxes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(completionLedger));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"submitted");
    r3 = DYMsg(self, @selector(day));
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"day");
    r5 = DYMsg(r3, @selector(isEqual:), r4);
    if (!r5) goto label_0x2e8d50;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r2, r6, r4);
    if (!(r7 & 1)) goto label_0x2e8d50;
    r8 = DYMsg(self, @selector(account));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x2e8d5c;
    r10 = DYMsg(self, @selector(account));
    r11 = DYMsg(r2, @selector(objectForKeyedSubscript:), r10);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, r10);
    goto label_0x2e8d58;
    return NSArray0__struct;

label_0x2e8d50: ;
label_0x2e8d58: ;
label_0x2e8d5c: ;
    return (id)DYVal();
}

// [0x2e8d70..0x2e8e14]
- (BOOL)hasUnconfirmedSubmission {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(confirmedBoxes));
    r2 = DYMsg(self, @selector(submittedBoxes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x2e8df4;

label_0x2e8dbc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2e8dcc;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(r1, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r5) goto label_0x2e8df0;
    if ((0 + 1) < r3) goto label_0x2e8dc0;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2e8dbc;
    goto label_0x2e8df4;

label_0x2e8df0: ;
    if (stack_chk_guard != v8) goto label_0x2e8e10;
    return 1;

label_0x2e8e10: ;

label_0x2e8dc0: ;
label_0x2e8dcc: ;
label_0x2e8df4: ;
    return (BOOL)DYVal();
}

// [0x2e8e14..0x2e8f10]
- (id)confirmedBoxes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(completionLedger));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"confirmed");
    r3 = DYMsg(self, @selector(day));
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"day");
    r5 = DYMsg(r3, @selector(isEqual:), r4);
    if (!r5) goto label_0x2e8ef0;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r2, r6, r4);
    if (!(r7 & 1)) goto label_0x2e8ef0;
    r8 = DYMsg(self, @selector(account));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x2e8efc;
    r10 = DYMsg(self, @selector(account));
    r11 = DYMsg(r2, @selector(objectForKeyedSubscript:), r10);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, r10);
    goto label_0x2e8ef8;
    return NSArray0__struct;

label_0x2e8ef0: ;
label_0x2e8ef8: ;
label_0x2e8efc: ;
    return (id)DYVal();
}

// [0x2e8f10..0x2e9020]
- (BOOL)reserveBox:(id)reserveBox {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    r1 = DYMsg(self, @selector(submittedBoxes));
    r2 = DYMsg(r1, @selector(count));
    if (r2 > 63) goto label_0x2e8f4c;
    r3 = DYMsg(r1, @selector(containsObject:), reserveBox);
    if (!(r3 & 1)) goto label_0x2e8f54;

label_0x2e8f4c: ;
    goto label_0x2e900c;

label_0x2e8f54: ;
    r4 = DYMsg(self, @selector(editableLedger));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"submitted");
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"submitted");
    if (!(r7 & 1)) goto label_0x2e8f90;
    r8 = DYMsg(r5, @selector(mutableCopy));
    goto label_0x2e8f94;
    r9 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));

label_0x2e8f94: ;
    r10 = DYMsg(r1, @selector(arrayByAddingObject:), reserveBox);
    r11 = DYMsg(self, @selector(account));
    r12 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r10, r11);
    r13 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), v0, @"submitted");
    r14 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r15 = DYMsg(r14, @selector(setObject:forKey:), r4, @"livePoints.completedDay");
    return 1;

label_0x2e8f90: ;
label_0x2e900c: ;
    return (BOOL)DYVal();
}

// [0x2e9020..0x2e93e0]
- (void)reconcileSubmitted:(id)reconcileSubmitted allowRetry:(BOOL)allowRetry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(submittedBoxes));
    r2 = DYMsg(r1, @selector(mutableCopy));
    r3 = DYMsg(self, @selector(editableLedger));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"confirmed");
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"confirmed", allowRetry);
    if (!(r6 & 1)) goto label_0x2e90c0;
    r7 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"confirmed");
    r8 = DYMsg(r7, @selector(mutableCopy));
    goto label_0x2e90cc;

label_0x2e90c0: ;
    r9 = DYMsg(v8[0xcf8], @selector(new));
    r10 = DYMsg(self, @selector(account));
    r11 = DYMsg(r9, @selector(objectForKeyedSubscript:), r10);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, r10);
    if (!(r13 & 1)) goto label_0x2e913c;
    r14 = DYMsg(self, @selector(account));
    r15 = DYMsg(r9, @selector(objectForKeyedSubscript:), r14);
    goto label_0x2e9140;
    r16 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), NSArray0__struct);
    if (!(r13 & 1)) goto label_0x2e9160;
    r17 = DYMsg(reconcileSubmitted, @selector(objectForKeyedSubscript:), @"states");
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r18) goto label_0x2e920c;

label_0x2e91a0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2e91b0;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x2e91b0: ;
    r20 = DYMsg(reconcileSubmitted, @selector(objectForKeyedSubscript:), @"states");
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), v8[0]);
    r22 = DYMsg(r21, @selector(integerValue));
    if (r22 != 3) goto label_0x2e91f4;
    r23 = DYMsg(r16, @selector(addObject:), v8[0]);
    if ((0 + 1) < r18) goto label_0x2e91a4;
    r24 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r24) goto label_0x2e91a0;
    r25 = DYMsg(r2, @selector(copy));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r26) goto label_0x2e92b8;

label_0x2e9238: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2e9248;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x2e9248: ;
    r28 = DYMsg(reconcileSubmitted, @selector(objectForKeyedSubscript:), @"states");
    r29 = DYMsg(r28, @selector(objectForKeyedSubscript:), v8[0]);
    if (!allowRetry) goto label_0x2e929c;
    r30 = DYMsg(r29, @selector(integerValue));
    if (r30 != 2) goto label_0x2e929c;
    r31 = DYMsg(r16, @selector(containsObject:), v8[0]);
    if ((r31 & 1)) goto label_0x2e929c;
    r32 = DYMsg(r2, @selector(removeObject:), v8[0]);
    if ((0 + 1) < r26) goto label_0x2e923c;
    r33 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r33) goto label_0x2e9238;

label_0x2e92b8: ;
    r34 = DYMsg(r16, @selector(allObjects));
    r35 = DYMsg((0 + 1), @selector(account));
    r36 = DYMsg(@"states", @selector(setObject:forKeyedSubscript:), r34, r35);
    r37 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), @"states", @"confirmed");
    r38 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"submitted");
    r39 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, r38, r39, @"submitted", @"confirmed");
    if (!(r40 & 1)) goto label_0x2e9358;
    r41 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"submitted");
    r42 = DYMsg(r41, @selector(mutableCopy));
    goto label_0x2e9360;
    r43 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r44 = DYMsg((0 + 1), @selector(account));
    r45 = DYMsg(r43, @selector(setObject:forKeyedSubscript:), r2, r44);
    r46 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r43, @"submitted");
    r47 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r48 = DYMsg(r47, @selector(setObject:forKey:), r3, @"livePoints.completedDay");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2e93dc;
    return;

label_0x2e93dc: ;

label_0x2e90cc: ;
label_0x2e913c: ;
label_0x2e9140: ;
label_0x2e9160: ;
label_0x2e91a4: ;
label_0x2e91f4: ;
label_0x2e920c: ;
label_0x2e923c: ;
label_0x2e929c: ;
label_0x2e9358: ;
label_0x2e9360: ;
    return;
}

// [0x2e93e0..0x2e9490]
- (BOOL)completedForDay:(id)completedForDay {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(completionLedger));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"accounts");
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"day");
    r4 = DYMsg(completedForDay, @selector(isEqual:), r3);
    if (!r4) goto label_0x2e9474;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r2, r5, r3);
    if (!(r6 & 1)) goto label_0x2e9474;
    r7 = DYMsg(self, @selector(account));
    r8 = DYMsg(r2, @selector(containsObject:), r7);
    goto label_0x2e9478;

label_0x2e9474: ;
    return 0;

label_0x2e9478: ;
    return (BOOL)DYVal();
}

// [0x2e9490..0x2e9778]
- (void)finishDayWithUnverifiedCredit:(BOOL)unverifiedCredit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal cond, v28;
    r1 = DYMsg(self, @selector(completionLedger));
    r2 = DYMsg(self, @selector(day));
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"day");
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if (!r4) goto label_0x2e953c;
    r5 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"accounts");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"accounts");
    if (!(r7 & 1)) goto label_0x2e9548;
    r8 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"accounts");
    goto label_0x2e954c;
    goto label_0x2e95a4;
    r9 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"unverifiedCredit");
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"unverifiedCredit");
    if (!(r11 & 1)) goto label_0x2e959c;
    r12 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"unverifiedCredit");
    goto label_0x2e95a0;

label_0x2e95a4: ;
    r13 = DYMsg(self, @selector(account));
    r14 = DYMsg(NSArray0__struct, @selector(containsObject:), r13);
    r15 = DYMsg(self, @selector(account));
    r16 = DYMsg(NSArray0__struct, @selector(containsObject:), r15);
    if (!r16) goto label_0x2e95ec;
    if ((v28 & 1)) goto label_0x2e96c0;

label_0x2e95ec: ;
    r17 = DYMsg(self, @selector(editableLedger));
    r18 = DYMsg(self, @selector(account));
    r19 = DYMsg(NSArray0__struct, @selector(containsObject:), r18);
    if ((r19 & 1)) goto label_0x2e9658;
    r20 = DYMsg(self, @selector(account));
    r21 = DYMsg(NSArray0__struct, @selector(arrayByAddingObject:), r20);
    r22 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), r21, @"accounts");

label_0x2e9658: ;
    if ((v28 & 1)) goto label_0x2e9698;
    r23 = DYMsg(self, @selector(account));
    r24 = DYMsg(NSArray0__struct, @selector(arrayByAddingObject:), r23);
    r25 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), r24, @"unverifiedCredit");
    r26 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r27 = DYMsg(r26, @selector(setObject:forKey:), r17, @"livePoints.completedDay");

label_0x2e96c0: ;
    r28 = DYMsg(self, @selector(timer));
    if (!r28) goto label_0x2e96fc;
    goto label_0x2e971c;

label_0x2e96fc: ;
    r29 = DYMsg(self, @selector(status));
    r30 = DYMsg(r29, @selector(isEqual:), ((cond != 0) ? DYVal(@"今日任务已全部领取，最后一档到账金额待核实" ) : DYVal(@"今日积分已全部领取，不再检查")));
    if ((r30 & 1)) goto label_0x2e9760;
    r31 = DYMsg(self, @selector(setRoundEndedAt:), 0);
    r32 = DYMsg(self, @selector(setWaitingVisibility:), 0);
    r33 = DYMsg(self, @selector(setStatus:), ((cond != 0) ? DYVal(@"今日任务已全部领取，最后一档到账金额待核实" ) : DYVal(@"今日积分已全部领取，不再检查")));
    r34 = DYMsg(self, @selector(timer));
    r35 = DYMsg(r34, @selector(invalidate));
    r36 = DYMsg(self, @selector(setTimer:), 0);
    r37 = DYMsg(self, @selector(finishBatch));
    r38 = DYMsg(self, @selector(notify));
    return;

label_0x2e953c: ;
label_0x2e9548: ;
label_0x2e954c: ;
label_0x2e959c: ;
label_0x2e95a0: ;
label_0x2e9698: ;
label_0x2e971c: ;
label_0x2e9760: ;
    return;
}

// [0x2e9778..0x2e99bc]
- (void)consume:(id)consume {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(consume, @selector(objectForKeyedSubscript:), @"total");
    r2 = DYMsg(self, @selector(setLastTotal:), r1);
    r3 = DYMsg(self, @selector(record));
    r4 = DYMsg(r3, @selector(setFailures:), 0);
    r5 = DYMsg(self, @selector(record));
    r6 = DYMsg(r5, @selector(setRetryAfter:), 0);
    r7 = DYMsg(self, @selector(record));
    r8 = DYMsg(r7, @selector(setFailedAt:), 0);
    r9 = DYMsg(self, @selector(record));
    r10 = DYMsg(r9, @selector(setFailureReason:), 0);
    r11 = DYMsg(consume, @selector(objectForKeyedSubscript:), @"done");
    r12 = DYMsg(r11, @selector(boolValue));
    if (!r12) goto label_0x2e985c;
    r13 = DYMsg(self, @selector(unverifiedClaim));
    r14 = DYMsg(self, @selector(finishDayWithUnverifiedCredit:), r13);
    goto label_0x2e99a4;

label_0x2e985c: ;
    r15 = DYMsg(v0, @selector(pauseIfCovered));
    if (!r15) goto label_0x2e9870;
    r16 = DYMsg(self, @selector(notify));
    goto label_0x2e99a4;

label_0x2e9870: ;
    r17 = DYMsg(self, @selector(submittedBoxes));
    r18 = DYMsg(self, @selector(confirmedBoxes));
    r19 = DYMsg(self, @selector(setWaitingConfirmation:), 0);
    r20 = DYMsg(consume, @selector(objectForKeyedSubscript:), @"ready");
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r21) goto label_0x2e9938;

label_0x2e98c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2e98d8;
    r22 = DYCallSDK(objc_enumerationMutation, r20);
    r23 = DYMsg(r18, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r23 & 1)) goto label_0x2e9914;
    r24 = DYMsg(r17, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r24 & 1)) goto label_0x2e990c;
    r25 = DYMsg(self, @selector(deferredBoxes));
    r26 = DYMsg(r25, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r26) goto label_0x2e992c;
    r27 = DYMsg(self, @selector(setWaitingConfirmation:), 1);
    if ((0 + 1) < r21) goto label_0x2e98cc;
    r28 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r28) goto label_0x2e98c8;
    goto label_0x2e9938;
    r29 = DYMsg(r17, @selector(count));
    if (r29 <= 63) goto label_0x2e996c;
    r30 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r31 = DYMsg(self, @selector(setRoundEndedAt:), r30);
    r32 = DYMsg(self, @selector(finishBatch));
    r33 = DYMsg(self, @selector(waitAfterRound));
    goto label_0x2e999c;

label_0x2e996c: ;
    r34 = DYMsg(self, @selector(waitingForStart));
    if (!r34) goto label_0x2e9980;
    r35 = DYMsg(self, @selector(finishBatch));
    goto label_0x2e9994;

label_0x2e9980: ;
    r36 = DYMsg(self, @selector(request:box:), @"click", (*DYVal(v8))[0]);

label_0x2e9994: ;
    if (stack_chk_guard != v8) goto label_0x2e99b8;
    return;

label_0x2e99b8: ;

label_0x2e98cc: ;
label_0x2e98d8: ;
label_0x2e990c: ;
label_0x2e9914: ;
label_0x2e992c: ;
label_0x2e9938: ;
label_0x2e999c: ;
label_0x2e99a4: ;
    return;
}

// [0x2e99bc..0x2e9d78] // Keys: DY778.LivePoints
- (void)request:(id)request box:(id)box {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0xc8;
    DYVal stack_chk_guard, v29, v30;
    r1 = DYMsg(self, @selector(pauseIfCovered));
    if ((r1 & 1)) goto label_0x2e9d44;
    r2 = DYMsg(self, @selector(current));
    if (!r2) goto label_0x2e9d44;
    r3 = DYMsg(self, @selector(busy));
    if ((r3 & 1)) goto label_0x2e9d44;
    r4 = DYMsg(self, @selector(record));
    if (!r4) goto label_0x2e9d44;
    r5 = DYMsg(self, @selector(day));
    r6 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r7 = hook_or_fn_0x2eb888(r6, v30, request, box);
    r8 = DYMsg(r5, @selector(isEqual:), r7);
    if (!r8) goto label_0x2e9d44;
    r9 = DYMsg(self, @selector(setBusy:), 1);
    r10 = DYMsg(self, @selector(setAwaitingClaim:), (box != 0));
    r11 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r12 = DYMsg(r11, @selector(dateByAddingTimeInterval:), (box != 0));
    r13 = DYMsg(self, @selector(setRequestDeadline:), r12);
    r14 = DYMsg(self, @selector(epoch));
    r15 = DYMsg(self, @selector(requestID));
    r16 = DYMsg(self, @selector(setRequestID:), (r15 + 1));
    r17 = DYMsg(self, @selector(scope));
    r18 = DYMsg(self, @selector(day));
    r19 = DYMsg(request, @selector(isEqual:), @"enter");
    if (!r19) goto label_0x2e9b04;
    r20 = DYMsg(self, @selector(setInitializedScope:), r17);

label_0x2e9b04: ;
    r21 = DYMsg(self, @selector(room));
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x80), 1);
    r23 = DYMsg(r22, @selector(mutableCopy));
    if (!(box != 0)) goto label_0x2e9b8c;
    r24 = DYMsg(box, @selector(longLongValue));
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r24);
    r26 = DYMsg(r23, @selector(setObject:forKeyedSubscript:), r25, @"box_id");

label_0x2e9b8c: ;
    r27 = DYMsg(@"https://webcast.amemv.com/webcast/quiz/box/", @selector(stringByAppendingString:), request);
    r28 = DYMsg(self, @selector(schedule:), request);
    if (!(box != 0)) goto label_0x2e9c7c;
    goto label_0x2e9c80;

label_0x2e9c7c: ;

label_0x2e9c80: ;
    r29 = hook_or_fn_0x2f5878(r27, @"GET", r23, @"DY778.LivePoints");
    r30 = __Block_object_dispose(&local_0xc8, 8, r23, @"DY778.LivePoints");
    if (stack_chk_guard != &hook_or_fn_0x2ea8c0) goto label_0x2e9d5c;
    return;

label_0x2e9d5c: ;
    r31 = __Block_object_dispose(&local_0xc8, 8);
    goto label_0x2e9d74;
    r32 = __Unwind_Resume(r31, 8);

label_0x2e9d44: ;
label_0x2e9d74: ;
    return;
}

// [0x2e9d78..0x2ea524] // Keys: DY778.LivePoints
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v2, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(pauseIfCovered));
    if ((r1 & 1)) goto label_0x2ea3e4;
    r2 = DYMsg(self, @selector(pausedForPanel));
    r3 = DYMsg(self, @selector(setPausedForPanel:), 0);
    r4 = DYMsg(self, @selector(current));
    if (!(r4 & 1)) goto label_0x2e9ea8;
    r5 = DYMsg(self, @selector(setWaitingVisibility:), 0);
    r6 = DYMsg(self, @selector(enteredAt));
    if (d0 > 0.0) goto label_0x2e9df0;
    r7 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r8 = DYMsg(r7, @selector(systemUptime));
    r9 = DYMsg(self, @selector(setEnteredAt:), 0);

label_0x2e9df0: ;
    r10 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r11 = hook_or_fn_0x2eb888(r10);
    r12 = DYMsg(self, @selector(day));
    if (!r12) goto label_0x2e9e54;
    r13 = DYMsg(self, @selector(day));
    r14 = DYMsg(r11, @selector(isEqual:), r13);
    if ((r14 & 1)) goto label_0x2e9e54;
    r15 = DYMsg(self, @selector(stop));
    r16 = DYMsg(self, @selector(busy));
    if (!r16) goto label_0x2e9ee0;
    r17 = DYMsg(self, @selector(requestDeadline));
    r18 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r19 = DYMsg(r17, @selector(timeIntervalSinceDate:), r18);
    if (d8 <= 0.0) goto label_0x2e9f50;
    r20 = DYMsg(self, @selector(schedule:), r18);
    goto label_0x2ea3e0;
    r21 = DYMsg(self, @selector(busy));
    if (!r21) goto label_0x2e9eb4;
    r22 = DYMsg(self, @selector(stop));
    r23 = DYMsg(self, @selector(setWaitingVisibility:), 1);
    if (stack_chk_guard != v8) goto label_0x2ea520;
    DYMsg(self, @selector(schedule:), 1);
    return;

label_0x2e9ee0: ;
    r24 = DYMsg(self, @selector(completionLedger));
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"day");
    r26 = DYMsg(self, @selector(ledgerDay));
    if (!r26) goto label_0x2ea008;
    r27 = DYMsg(self, @selector(ledgerDay));
    r28 = DYMsg(r11, @selector(compare:), r27);
    if (r28 != -1) goto label_0x2ea008;
    goto label_0x2ea038;

label_0x2e9f50: ;
    r29 = DYMsg(self, @selector(requestID));
    r30 = DYMsg(self, @selector(setRequestID:), (r29 + 1));
    r31 = DYMsg(self, @selector(setBusy:), 0);
    r32 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r33 = DYMsg(r32, @selector(cancelOwner:), @"DY778.LivePoints");
    r34 = DYMsg(self, @selector(awaitingClaim));
    if (!r34) goto label_0x2ea1bc;
    r35 = DYMsg(self, @selector(setUnverifiedClaim:), 1);
    r36 = DYMsg(self, @selector(deferredBoxes));
    if (r36) goto label_0x2e9fc4;
    r37 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r38 = DYMsg(self, @selector(setDeferredBoxes:), r37);

label_0x2e9fc4: ;
    r39 = DYMsg(self, @selector(deferredBoxes));
    r40 = DYMsg(self, @selector(submittedBoxes));
    r41 = DYMsg(r39, @selector(addObjectsFromArray:), r40);
    r42 = DYMsg(self, @selector(request:box:), @"refresh", 0);
    goto label_0x2ea3e0;

label_0x2ea008: ;
    r43 = DYMsg(objc_getClass("NSString"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r39, r43);
    if (!(r44 & 1)) goto label_0x2ea058;
    r45 = DYMsg(r11, @selector(compare:), r39);
    if (!r26) goto label_0x2ea030;

label_0x2ea030: ;
    if (r45 != -1) goto label_0x2ea064;

label_0x2ea038: ;
    r46 = DYMsg(self, @selector(setStatus:), @"系统日期已回退，等待日期恢复后检查");
    r47 = DYMsg(self, @selector(notify));
    r48 = DYMsg(self, @selector(schedule:), @"系统日期已回退，等待日期恢复后检查");
    goto label_0x2ea3dc;

label_0x2ea058: ;
    if (!r26) goto label_0x2ea064;

label_0x2ea064: ;
    r49 = DYMsg(self, @selector(ledgerDay));
    r50 = DYMsg(r11, @selector(isEqual:), r49);
    if ((r50 & 1)) goto label_0x2ea0a4;
    r51 = DYMsg(self, @selector(records));
    r52 = DYMsg(r51, @selector(removeAllObjects));
    r53 = DYMsg(self, @selector(setLedgerDay:), r11);
    r54 = DYMsg(self, @selector(setDay:), r11);
    r55 = DYMsg(self, @selector(account));
    r56 = DYMsg(self, @selector(room));
    r57 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@");
    r58 = DYMsg(self, @selector(scope));
    r59 = DYMsg(r57, @selector(isEqual:), r58);
    if ((r59 & 1)) goto label_0x2ea134;
    r60 = DYMsg(self, @selector(setRoundEndedAt:), 0);
    r61 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r62 = DYMsg(self, @selector(setDeferredBoxes:), r61);
    r63 = DYMsg(self, @selector(setScope:), r57);
    r64 = DYMsg(self, @selector(completedForDay:), r11);
    if (!r64) goto label_0x2ea15c;
    r65 = DYMsg(self, @selector(setRecord:), 0);
    r66 = DYMsg(self, @selector(finishDayWithUnverifiedCredit:), 0);
    goto label_0x2ea3d8;

label_0x2ea15c: ;
    r67 = DYMsg(self, @selector(records));
    r68 = DYMsg(self, @selector(scope));
    r69 = DYMsg(r67, @selector(objectForKeyedSubscript:), r68);
    r70 = DYMsg(self, @selector(setRecord:), r69);
    r71 = DYMsg(self, @selector(record));
    if (!r71) goto label_0x2ea1d0;
    goto label_0x2ea2d0;

label_0x2ea1bc: ;
    r72 = DYMsg(self, @selector(failed:), @"积分任务列表请求超时，稍后重试");
    goto label_0x2ea3e0;

label_0x2ea1d0: ;
    r73 = DYMsg(self, @selector(records));
    r74 = DYMsg(r73, @selector(count));
    if (r74 < 0x80) goto label_0x2ea2d0;
    r75 = DYMsg(self, @selector(records));
    r76 = DYMsg(r75, @selector(allKeys));
    r77 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r77) goto label_0x2ea2a0;

label_0x2ea230: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2ea240;
    r78 = DYCallSDK(objc_enumerationMutation, r76);

label_0x2ea240: ;
    r79 = DYMsg(self, @selector(records));
    r80 = DYMsg(r79, @selector(objectForKeyedSubscript:), v8[0]);
    r81 = DYMsg(self, @selector(remainingRetryForRecord:), r80);
    if (d8 <= 0.0) goto label_0x2ea2ac;
    if ((0 + 1) < r77) goto label_0x2ea234;
    r82 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r82) goto label_0x2ea230;
    goto label_0x2ea2d0;

label_0x2ea2ac: ;
    r83 = DYMsg(self, @selector(records));
    r84 = DYMsg(r83, @selector(removeObjectForKey:), v8[0]);

label_0x2ea2d0: ;
    r85 = DYMsg(self, @selector(record));
    if (r85) goto label_0x2ea364;
    r86 = DYMsg(self, @selector(records));
    r87 = DYMsg(r86, @selector(count));
    if (r87 > 0x7f) goto label_0x2ea368;
    r88 = DYMsg(objc_getClass("DY778LivePointsRecord"), @selector(new));
    r89 = DYMsg(self, @selector(setRecord:), r88);
    r90 = DYMsg(self, @selector(record));
    r91 = DYMsg(self, @selector(records));
    r92 = DYMsg(self, @selector(scope));
    r93 = DYMsg(r91, @selector(setObject:forKeyedSubscript:), r90, r92);

label_0x2ea368: ;
    r94 = DYMsg(self, @selector(record));
    if (!r94) goto label_0x2ea3bc;
    r95 = DYMsg(self, @selector(record));
    r96 = DYMsg(self, @selector(remainingRetryForRecord:), r95);
    if (d8 <= 0.0) goto label_0x2ea3f4;
    r97 = DYMsg(self, @selector(setStatus:), @"积分检查暂缓，稍后自动重试");
    r98 = DYMsg(self, @selector(notify));
    goto label_0x2ea3d4;

label_0x2ea3bc: ;
    r99 = DYMsg(self, @selector(setStatus:), @"其他直播间正在等待重试，稍后检查");
    r100 = DYMsg(self, @selector(notify));

label_0x2ea3d4: ;
    r101 = DYMsg(v0, @selector(schedule:), v2);
    if (stack_chk_guard != v8) goto label_0x2ea520;
    return;

label_0x2ea3f4: ;
    r102 = DYMsg(self, @selector(roundEndedAt));
    if (!r102) goto label_0x2ea464;
    r103 = DYMsg(self, @selector(roundEndedAt));
    r104 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r105 = DYMsg(r103, @selector(timeIntervalSinceDate:), r104);
    r106 = DYMsg(self, @selector(intervalMinutes));
    if ((d8 + d0) <= 0.0) goto label_0x2ea464;
    r107 = DYMsg(self, @selector(waitAfterRound));
    goto label_0x2ea3d8;

label_0x2ea464: ;
    r108 = DYMsg(self, @selector(waitingForStart));
    if ((r108 & 1)) goto label_0x2ea3d8;
    if (!r40) goto label_0x2ea48c;
    r109 = DYMsg(self, @selector(roundEndedAt));
    if (!r109) goto label_0x2ea4ac;
    r110 = DYMsg(self, @selector(setUnverifiedClaim:), 0);
    r111 = DYMsg(self, @selector(deferredBoxes));
    r112 = DYMsg(r111, @selector(removeAllObjects));
    r113 = DYMsg(self, @selector(setRoundEndedAt:), 0);
    r114 = DYMsg(self, @selector(setStatus:), @"正在静默检查可领取积分");
    r115 = DYMsg(self, @selector(notify));
    r116 = DYMsg(self, @selector(initializedScope));
    r117 = DYMsg(self, @selector(scope));
    r118 = DYMsg(r116, @selector(isEqual:), r117);
    r119 = DYMsg(self, @selector(request:box:), ((r118 != 0) ? DYVal(@"refresh" ) : DYVal(@"enter")), 0);
    goto label_0x2ea3d8;

label_0x2ea520: ;

label_0x2e9e54: ;
label_0x2e9ea8: ;
label_0x2e9eb4: ;
label_0x2ea0a4: ;
label_0x2ea134: ;
label_0x2ea234: ;
label_0x2ea2a0: ;
label_0x2ea364: ;
label_0x2ea3d8: ;
label_0x2ea3dc: ;
label_0x2ea3e0: ;
label_0x2ea3e4: ;
label_0x2ea48c: ;
label_0x2ea4ac: ;
    return;
}

// [0x2ea524..0x2ea538]
- (id)host {
    return self->_host;
}

// [0x2ea538..0x2ea53c]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x2ea53c..0x2ea540]
- (id)room {
    return self->_room;
}

// [0x2ea540..0x2ea544]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x2ea544..0x2ea548]
- (id)account {
    return self->_account;
}

// [0x2ea548..0x2ea54c]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x2ea54c..0x2ea550]
- (id)day {
    return self->_day;
}

// [0x2ea550..0x2ea554]
- (void)setDay:(id)day {
    self->_day = day;
    return;
}

// [0x2ea554..0x2ea558]
- (id)scope {
    return self->_scope;
}

// [0x2ea558..0x2ea55c]
- (void)setScope:(id)scope {
    self->_scope = scope;
    return;
}

// [0x2ea55c..0x2ea560]
- (id)status {
    return self->_status;
}

// [0x2ea560..0x2ea564]
- (id)ledgerDay {
    return self->_ledgerDay;
}

// [0x2ea564..0x2ea568]
- (void)setLedgerDay:(id)ledgerDay {
    self->_ledgerDay = ledgerDay;
    return;
}

// [0x2ea568..0x2ea56c]
- (NSUInteger)epoch {
    return self->_epoch;
}

// [0x2ea56c..0x2ea570]
- (void)setEpoch:(NSUInteger)epoch {
    self->_epoch = epoch;
    return;
}

// [0x2ea570..0x2ea574]
- (NSUInteger)requestID {
    return self->_requestID;
}

// [0x2ea574..0x2ea578]
- (void)setRequestID:(NSUInteger)requestID {
    self->_requestID = requestID;
    return;
}

// [0x2ea578..0x2ea57c]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x2ea57c..0x2ea580]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x2ea580..0x2ea584]
- (BOOL)busy {
    return self->_busy;
}

// [0x2ea584..0x2ea588]
- (void)setBusy:(BOOL)busy {
    self->_busy = busy;
    return;
}

// [0x2ea588..0x2ea58c]
- (BOOL)enabledSnapshot {
    return self->_enabledSnapshot;
}

// [0x2ea58c..0x2ea590]
- (void)setEnabledSnapshot:(BOOL)enabledSnapshot {
    self->_enabledSnapshot = enabledSnapshot;
    return;
}

// [0x2ea590..0x2ea594]
- (BOOL)waitingVisibility {
    return self->_waitingVisibility;
}

// [0x2ea594..0x2ea598]
- (void)setWaitingVisibility:(BOOL)waitingVisibility {
    self->_waitingVisibility = waitingVisibility;
    return;
}

// [0x2ea598..0x2ea59c]
- (BOOL)waitingConfirmation {
    return self->_waitingConfirmation;
}

// [0x2ea59c..0x2ea5a0]
- (void)setWaitingConfirmation:(BOOL)waitingConfirmation {
    self->_waitingConfirmation = waitingConfirmation;
    return;
}

// [0x2ea5a0..0x2ea5a4]
- (id)panels {
    return self->_panels;
}

// [0x2ea5a4..0x2ea5c0]
- (void)setPanels:(id)panels {
    self->_panels = panels;
    return;
}

// [0x2ea5c0..0x2ea5c4]
- (BOOL)pausedForPanel {
    return self->_pausedForPanel;
}

// [0x2ea5c4..0x2ea5c8]
- (void)setPausedForPanel:(BOOL)pausedForPanel {
    self->_pausedForPanel = pausedForPanel;
    return;
}

// [0x2ea5c8..0x2ea5cc]
- (NSUInteger)intervalMinutes {
    return self->_intervalMinutes;
}

// [0x2ea5cc..0x2ea5d0]
- (void)setIntervalMinutes:(NSUInteger)intervalMinutes {
    self->_intervalMinutes = intervalMinutes;
    return;
}

// [0x2ea5d0..0x2ea5d8]
- (void *)timing {
    return self->_timing;
}

// [0x2ea5d8..0x2ea5e0]
- (void)setTiming:(void *)timing {
    self->_timing = timing;
    return;
}

// [0x2ea5e0..0x2ea5e4]
- (double)enteredAt {
    return self->_enteredAt;
}

// [0x2ea5e4..0x2ea5e8]
- (void)setEnteredAt:(double)enteredAt {
    self->_enteredAt = enteredAt;
    return;
}

// [0x2ea5e8..0x2ea5ec]
- (id)roundEndedAt {
    return self->_roundEndedAt;
}

// [0x2ea5ec..0x2ea608]
- (void)setRoundEndedAt:(id)roundEndedAt {
    self->_roundEndedAt = roundEndedAt;
    return;
}

// [0x2ea608..0x2ea60c]
- (id)requestDeadline {
    return self->_requestDeadline;
}

// [0x2ea60c..0x2ea628]
- (void)setRequestDeadline:(id)requestDeadline {
    self->_requestDeadline = requestDeadline;
    return;
}

// [0x2ea628..0x2ea62c]
- (id)lastTotal {
    return self->_lastTotal;
}

// [0x2ea62c..0x2ea630]
- (void)setLastTotal:(id)lastTotal {
    self->_lastTotal = lastTotal;
    return;
}

// [0x2ea630..0x2ea634]
- (BOOL)awaitingClaim {
    return self->_awaitingClaim;
}

// [0x2ea634..0x2ea638]
- (void)setAwaitingClaim:(BOOL)awaitingClaim {
    self->_awaitingClaim = awaitingClaim;
    return;
}

// [0x2ea638..0x2ea63c]
- (BOOL)unverifiedClaim {
    return self->_unverifiedClaim;
}

// [0x2ea63c..0x2ea640]
- (void)setUnverifiedClaim:(BOOL)unverifiedClaim {
    self->_unverifiedClaim = unverifiedClaim;
    return;
}

// [0x2ea640..0x2ea644]
- (NSInteger)gained {
    return self->_gained;
}

// [0x2ea644..0x2ea648]
- (void)setGained:(NSInteger)gained {
    self->_gained = gained;
    return;
}

// [0x2ea648..0x2ea64c]
- (id)records {
    return self->_records;
}

// [0x2ea64c..0x2ea668]
- (void)setRecords:(id)records {
    self->_records = records;
    return;
}

// [0x2ea668..0x2ea66c]
- (id)record {
    return self->_record;
}

// [0x2ea66c..0x2ea688]
- (void)setRecord:(id)record {
    self->_record = record;
    return;
}

// [0x2ea688..0x2ea68c]
- (id)timer {
    return self->_timer;
}

// [0x2ea68c..0x2ea6a8]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x2ea6a8..0x2ea6ac]
- (id)deferredBoxes {
    return self->_deferredBoxes;
}

// [0x2ea6ac..0x2ea6c8]
- (void)setDeferredBoxes:(id)deferredBoxes {
    self->_deferredBoxes = deferredBoxes;
    return;
}

// [0x2ea6c8..0x2ea6cc]
- (id)initializedScope {
    return self->_initializedScope;
}

// [0x2ea6cc..0x2ea6d0]
- (void)setInitializedScope:(id)initializedScope {
    self->_initializedScope = initializedScope;
    return;
}

// [0x2ea6d0..0x2ea6d4]
- (id)lastResult {
    return self->_lastResult;
}

// [0x2ea6d4..0x2ea6d8]
- (void)setLastResult:(id)lastResult {
    self->_lastResult = lastResult;
    return;
}

// [0x2ea6d8..0x2ea6dc]
- (id)lastResultAt {
    return self->_lastResultAt;
}

// [0x2ea6dc..0x2ea6f8]
- (void)setLastResultAt:(id)lastResultAt {
    self->_lastResultAt = lastResultAt;
    return;
}


@end
