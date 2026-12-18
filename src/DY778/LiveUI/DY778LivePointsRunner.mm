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
    r1 = [arg0[0x20] epoch];
    if (arg0[0x38] != r1) goto label_0x2ea808;
    r2 = [arg0[0x20] requestID];
    if (arg0[0x40] != r2) goto label_0x2ea808;
    r3 = [arg0[0x20] busy];
    if (!r3) goto label_0x2ea808;
    r4 = [(id)r3 scope];
    r5 = [(id)v21 isEqual:r4];
    if (!r5) goto label_0x2ea818;
    r6 = [NSDate date];
    r7 = hook_or_fn_0x2eb888(r6, arg1, r4, arg3);
    r8 = [arg0[0x30] isEqual:r7];
    if (!r8) goto label_0x2ea84c;
    r9 = [arg0[0x20] current];
    if (!(r9 & 1)) goto label_0x2ea820;
    goto label_0x2ea850;

label_0x2ea808: ;

label_0x2ea80c: ;
    return 0;

label_0x2ea818: ;
    goto label_0x2ea858;

label_0x2ea820: ;
    r10 = [0[0x20] canWaitForVisibility];
    if (!r10) goto label_0x2ea84c;
    r11 = [0[0x20] host];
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
    r1 = [arg0[0x20] current];
    if (!r1) goto label_0x2ea8b8;
    r2 = [arg0[0x20] startWait];
    if (d0 <= 0.0) goto label_0x2ea89c;
    goto label_0x2ea8b8;

label_0x2ea89c: ;
    r3 = [(id)v0 reserveBox:v2];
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
    r1 = [arg0[0x20] epoch];
    if (arg0[0x50] != r1) goto label_0x2ead3c;
    r2 = [arg0[0x20] requestID];
    if (arg0[0x58] != r2) goto label_0x2ead3c;
    r3 = [arg0[0x20] busy];
    if (!r3) goto label_0x2ead3c;
    r4 = [(id)r3 scope];
    r5 = [arg0[0x58] isEqual:r4];
    if (!r5) goto label_0x2ead3c;
    r6 = [arg0[0x20] setBusy:0];
    r7 = [arg0[0x20] pauseIfCovered];
    r8 = [arg0[0x20] current];
    if ((r8 & 1)) goto label_0x2ea94c;
    if (!r7) goto label_0x2ead3c;

label_0x2ea94c: ;
    if (!r7) goto label_0x2ea968;
    if (!arg0[0x30]) goto label_0x2ea968;
    if (arg0[0x48][0x8][0x18] != 1) goto label_0x2ead3c;

label_0x2ea968: ;
    r9 = [NSDate date];
    r10 = hook_or_fn_0x2eb888(r9);
    r11 = [arg0[0x38] isEqual:r10];
    if (!(r11 & 1)) goto label_0x2eaa34;
    r12 = [arg0[0x40] isEqual:@"enter"];
    if (!r12) goto label_0x2eaa40;
    if ((((arg2 == 0) ? @selector(iconOnlyMode) : (0 + 1)) & 1)) goto label_0x2eaa4c;
    r13 = hook_or_fn_0x2eb2a4(arg1, @"enter");
    if (!r13) goto label_0x2eaa50;
    r14 = [(id)r13 objectForKeyedSubscript:@"total"];
    r15 = [arg0[0x20] setLastTotal:r14];
    r16 = [arg0[0x20] reconcileSubmitted:r13 allowRetry:0];
    r17 = [(id)r13 objectForKeyedSubscript:@"done"];
    r18 = [(id)r17 boolValue];
    if (!r18) goto label_0x2eaa50;
    r19 = [arg0[0x20] finishDayWithUnverifiedCredit:0];
    goto label_0x2ead38;

label_0x2eaa34: ;
    r20 = [arg0[0x20] tick];
    goto label_0x2ead3c;

label_0x2eaa40: ;
    if (!arg2) goto label_0x2eaa58;
    goto label_0x2eaa6c;

label_0x2eaa4c: ;
    r21 = [arg0[0x20] request:@"refresh" box:0];
    goto label_0x2ead38;

label_0x2eaa58: ;
    r22 = hook_or_fn_0x2eb2a4(arg1);

label_0x2eaa6c: ;
    if (!arg0[0x30]) goto label_0x2eab40;
    if (!r22) goto label_0x2eab40;
    r23 = [NSString class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x30], r23);
    if (!(r24 & 1)) goto label_0x2eab34;
    r25 = [arg0[0x30] length];
    if (!r25) goto label_0x2eab34;
    r26 = hook_or_fn_0x2eb2a4(arg1, r23);
    r27 = hook_or_fn_0x2eb698(arg1, r23);
    r28 = [(id)r27 objectForKeyedSubscript:@"score"];
    r29 = hook_or_fn_0x2eb798(r28, r23, @"score");
    if (!r29) goto label_0x2eab24;
    r30 = [(id)r26 objectForKeyedSubscript:@"invalidTotal"];
    r31 = [(id)r30 boolValue];
    if ((r31 & 1)) goto label_0x2eab20;
    r32 = [(id)r29 longLongValue];
    if (r32 < 0xf4241) goto label_0x2ead4c;

label_0x2eab24: ;
    goto label_0x2eab38;

label_0x2eab34: ;
    r33 = [(id)r22 objectForKeyedSubscript:@"total"];
    if (!0) goto label_0x2eab70;
    if (!r33) goto label_0x2eab78;
    r34 = [(id)r33 longLongValue];
    r35 = [0 longLongValue];
    if (r34 >= r35) goto label_0x2eab78;

label_0x2eab70: ;
    goto label_0x2eabcc;

label_0x2eab78: ;
    r36 = [arg0[0x20] lastTotal];
    if (!r33) goto label_0x2eabc8;
    if (!r36) goto label_0x2eabc8;
    r37 = [(id)r33 longLongValue];
    r38 = [arg0[0x20] lastTotal];
    r39 = [(id)r38 longLongValue];
    r40 = [0 longLongValue];

label_0x2eabcc: ;
    if (!arg0[0x30]) goto label_0x2eacac;
    r41 = [arg0[0x20] deferredBoxes];
    if (r41) goto label_0x2eac0c;
    r42 = [NSMutableSet new];
    r43 = [arg0[0x20] setDeferredBoxes:r42];

label_0x2eac0c: ;
    r44 = [arg0[0x20] deferredBoxes];
    r45 = [(id)r44 addObject:arg0[0x30]];
    r46 = [arg0[0x20] setUnverifiedClaim:((r37 - r39) != r40)];
    if ((((r37 - r39) != r40) & 1)) goto label_0x2eac58;
    r47 = [0 longLongValue];
    r48 = [arg0[0x20] gained];
    r49 = [arg0[0x20] setGained:(r48 + r47)];

label_0x2eac58: ;
    if (!r22) goto label_0x2eac8c;
    r50 = [(id)r22 objectForKeyedSubscript:@"total"];
    r51 = [arg0[0x20] setLastTotal:r50];
    r52 = [arg0[0x20] reconcileSubmitted:r22 allowRetry:0];

label_0x2eac8c: ;
    r53 = [arg0[0x20] setStatus:@"正在核对领取结果"];
    r54 = [arg0[0x20] notify];
    r55 = [arg0[0x20] request:@"refresh" box:0];
    goto label_0x2ead30;

label_0x2eacac: ;
    if (!r22) goto label_0x2eacc8;
    r56 = [arg0[0x20] reconcileSubmitted:r22 allowRetry:1];
    r57 = [arg0[0x20] consume:r22];
    goto label_0x2ead30;

label_0x2eacc8: ;
    if (!arg2) goto label_0x2eacfc;
    r58 = [(id)arg2 code];
    r59 = [NSString stringWithFormat:@"积分任务请求失败（%ld）"];
    goto label_0x2ead04;

label_0x2eacfc: ;

label_0x2ead04: ;
    r60 = [@"积分任务列表无法识别" stringByAppendingString:@"，稍后重试"];
    r61 = [arg0[0x20] failed:r60];
    return arg1;

label_0x2ead4c: ;
    r62 = [@"积分任务列表无法识别" objectForKeyedSubscript:@"states"];
    r63 = [(id)r62 objectForKeyedSubscript:r33];
    r64 = [(id)r63 integerValue];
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
    r1 = [(id)g_data_0x88e870 host];
    if (arg0 != r1) goto label_0x2eae0c;
    r2 = [(id)arg0 isBeingDismissed];
    if (!r2) goto label_0x2eae2c;

label_0x2eae10: ;
    if ((*stack_chk_guard) != v8) goto label_0x2eafd4;
    return 0;
    r3 = [(id)arg0 isMovingFromParentViewController];
    if ((r3 & 1)) goto label_0x2eae10;
    r4 = [(id)arg0 viewIfLoaded];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, 0x88be70);
    r6 = [(id)r5 menu];
    r7 = [(id)r6 window];
    if (!r7) goto label_0x2eaeb4;
    r8 = [(id)r5 menu];
    r9 = [(id)r8 superview];
    if (r9 == r4) goto label_0x2eaf64;
    r10 = hook_or_fn_0x2e33e0(arg0, 0x88be70);
    if ((r10 & 1)) goto label_0x2eafa4;
    r11 = [(id)g_data_0x88e870 panels];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r12) goto label_0x2eae0c;

label_0x2eaef0: ;
    if ((*v8) == (*v8)) goto label_0x2eaf00;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [(*v8)[0] isBeingPresented];
    if ((r14 & 1)) goto label_0x2eafa0;
    r15 = [(*v8)[0] presentingViewController];
    if (r15) goto label_0x2eaf9c;
    r16 = [(*v8)[0] viewIfLoaded];
    r17 = [(id)r16 window];
    if (r17) goto label_0x2eafa0;
    if ((0 + 1) < r12) goto label_0x2eaef4;
    r18 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r18) goto label_0x2eae0c;
    goto label_0x2eaef0;

label_0x2eaf64: ;
    r19 = [(id)r18 menu];
    r20 = [(id)r19 isHidden];
    if ((r20 & 1)) goto label_0x2eaec4;
    goto label_0x2eafa4;

label_0x2eaf9c: ;

label_0x2eafa4: ;
    r21 = [(id)g_data_0x88e870 room];
    r22 = hook_or_fn_0x2f7764(arg0);
    r23 = [(id)r21 isEqual:r22];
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
    r1 = [(id)arg0 isEqual:@"remaining"];
    if (!r1) goto label_0x2eb018;
    r2 = hook_or_fn_0x2eb064(r1, arg1, @"remaining", arg3);
    goto label_0x2eb048;

label_0x2eb018: ;
    r3 = [(id)arg0 isEqual:@"entry"];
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
    r1 = status.copy;
    *(self + 0x38) = r1;
    r2 = [self host];
    if (!r2) goto label_0x2e7f40;
    r3 = status.length;
    if (!r3) goto label_0x2e7f40;
    r4 = [self setLastResult:status];
    r5 = [NSDate date];
    r6 = [self setLastResultAt:r5];

label_0x2e7f40: ;
    return;
}

// [0x2e7f4c..0x2e8028]
- (BOOL)canWaitForVisibility {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x190cc4(@"livePoints.enabled");
    if (!r1) goto label_0x2e7f90;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    if (!r3) goto label_0x2e7f98;
    goto label_0x2e8018;

label_0x2e7f90: ;
    goto label_0x2e801c;

label_0x2e7f98: ;
    r4 = [0 host];
    if (!r4) goto label_0x2e7ff8;
    r5 = [0 room];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x2e8000;
    r7 = [0 account];
    r8 = [0 accountGeneration];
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
    r1 = [self canWaitForVisibility];
    if (!r1) goto label_0x2e806c;
    r2 = [self host];
    r3 = hook_or_fn_0x2eadcc(r2);
    if (!(r3 & 1)) goto label_0x2e8074;
    goto label_0x2e80cc;

label_0x2e806c: ;
    goto label_0x2e80d0;

label_0x2e8074: ;
    r4 = [0 host];
    r5 = [0 room];
    r6 = hook_or_fn_0x302d00(r4, r5);
    if (!r6) goto label_0x2e80c0;
    r7 = [0 room];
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
    r1 = [self canWaitForVisibility];
    if (!r1) goto label_0x2e814c;
    r2 = [self host];
    r3 = hook_or_fn_0x2eadcc(r2);
    if (!r3) goto label_0x2e814c;
    r4 = [self setPausedForPanel:1];
    r5 = [self setWaitingVisibility:1];
    r6 = [self timer];
    r7 = [(id)r6 invalidate];
    r8 = [self setTimer:0];
    goto label_0x2e8150;

label_0x2e814c: ;

label_0x2e8150: ;
    return 0;
}

// [0x2e815c..0x2e8198]
- (void)notify {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"DY778LivePointsChanged" object:0];
    return;
}

// [0x2e8198..0x2e821c]
- (void)finishBatch {
    DYVal r1, r2, r3, r4;
    r1 = [self gained];
    if (r1 < 1) goto label_0x2e8214;
    r2 = [self gained];
    r3 = [NSString stringWithFormat:@"本次自动领取 %lld 积分"];
    r4 = hook_or_fn_0x192894(@"livePoints", r3, 0, 1);
    [self setGained:0];
    return;

label_0x2e8214: ;
    return;
}

// [0x2e821c..0x2e82a8] // Keys: DY778.LivePoints
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self epoch];
    r2 = [self setEpoch:(r1 + 1)];
    r3 = [self setWaitingVisibility:0];
    r4 = [self setPausedForPanel:0];
    r5 = [self timer];
    r6 = [(id)r5 invalidate];
    r7 = [self setTimer:0];
    r8 = [self setBusy:0];
    r9 = [self current];
    if (!r9) goto label_0x2e8278;
    r10 = [self finishBatch];
    r11 = [self setGained:0];
    r12 = [DY778RadarNetwork shared];
    r13 = [(id)r12 cancelOwner:@"DY778.LivePoints"];
    return;

label_0x2e8278: ;
    return;
}

// [0x2e82a8..0x2e83b0]
- (void)schedule:(double)schedule {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = [self timer];
    r2 = [(id)r1 invalidate];
    r3 = [self setTimer:0];
    r4 = [self canWaitForVisibility];
    if (!r4) goto label_0x2e8398;
    r5 = [self pauseIfCovered];
    if ((r5 & 1)) goto label_0x2e8398;
    *&local_0x28 = /* weak */ self;
    r6 = [NSTimer timerWithTimeInterval:0 repeats:&local_0x0 block:v4];
    r7 = [self setTimer:r6];
    r8 = [self timer];
    r9 = [(id)r8 setTolerance:r6];
    r10 = [NSRunLoop mainRunLoop];
    r11 = [self timer];
    r12 = [(id)r10 addTimer:r11 forMode:(*NSRunLoopCommonModes)];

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
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    r3 = DY_SDK_CALL(fmod, r2, v30);
    r4 = [self timing];
    r5 = [NSProcessInfo processInfo];
    r6 = [(id)r5 systemUptime];
    r7 = [self enteredAt];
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
    r1 = [self startWait];
    if (d0 ls 0.0) goto label_0x2e8560;
    r2 = [self timing];
    r3 = [self setStatus:((r2 == 1) ? @"等待当日结束前的领取时段（北京时间）" : @"等待入场延时结束")];
    r4 = [self schedule:((r2 == 1) ? @"等待当日结束前的领取时段（北京时间）" : @"等待入场延时结束")];
    r5 = [NSDate date];
    r6 = [(id)r5 dateByAddingTimeInterval:((r2 == 1) ? @"等待当日结束前的领取时段（北京时间）" : @"等待入场延时结束")];
    r7 = [self timer];
    r8 = [(id)r7 setFireDate:r6];
    r9 = [self timer];
    r10 = [(id)r9 setTolerance:r6];
    r11 = [self notify];

label_0x2e8560: ;
    return (d8 hi 0.0);
}

// [0x2e8570..0x2e8670]
- (void)waitAfterRound {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self roundEndedAt];
    r2 = [NSDate date];
    r3 = [(id)r1 timeIntervalSinceDate:r2];
    r4 = [self intervalMinutes];
    if ((d8 + d0) ls 0.0) goto label_0x2e8650;
    r5 = [self waitingConfirmation];
    r6 = [self intervalMinutes];
    r7 = [NSString stringWithFormat:@"%@（间隔 %lu 分钟）"];
    r8 = [self setStatus:r7];
    r9 = [self schedule:r7];
    [self notify];
    return;
    r10 = [self setRoundEndedAt:0];
    [self tick];
    return;

label_0x2e8650: ;
    return;
}

// [0x2e8670..0x2e87e0]
- (void)preferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = [self enabledSnapshot];
    r2 = hook_or_fn_0x190cc4(@"livePoints.enabled", v30);
    if (r1 == r2) goto label_0x2e86bc;
    r3 = [self setRoundEndedAt:0];
    [self refresh];
    return;
    r4 = hook_or_fn_0x191ba4(@"livePoints.checkMinutes", v30, 0);
    r5 = hook_or_fn_0x2eb174(r4, v30, 0);
    r6 = hook_or_fn_0x191bfc(@"livePoints.timing", v30, 0);
    r7 = hook_or_fn_0x191ba4(@"livePoints.remainingSeconds", v30, 0);
    r8 = hook_or_fn_0x191ba4(@"livePoints.entrySeconds", v30, 0);
    r9 = hook_or_fn_0x2eafd8(r6, v30, 0);
    r10 = [self timing];
    if (r9 != r10) goto label_0x2e8724;
    r11 = [self timing];
    goto label_0x2e8728;

label_0x2e8724: ;
    r12 = [self setTiming:r9];
    if ((1 & 1)) goto label_0x2e8748;
    r13 = [self intervalMinutes];
    if (r13 == r5) goto label_0x2e87d8;
    r14 = [self setIntervalMinutes:r5];
    r15 = [self busy];
    if ((r15 & 1)) goto label_0x2e87d8;
    r16 = [self current];
    if (!r16) goto label_0x2e87d8;
    if ((1 & 1)) goto label_0x2e8790;
    r17 = [self record];
    r18 = [(id)r17 failedAt];
    if (!r18) goto label_0x2e87a8;

label_0x2e8790: ;
    [self tick];
    return;

label_0x2e87a8: ;
    r19 = [self roundEndedAt];
    if (!r19) goto label_0x2e87d8;
    [self waitAfterRound];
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
    r5 = [self setTiming:r4];
    r6 = [self accountGeneration];
    r7 = hook_or_fn_0x211e74(r6, r4);
    if (r6 != r7) goto label_0x2e8878;
    r8 = [self account];
    r9 = hook_or_fn_0x21179c(r8, r4);
    r10 = [(id)r8 isEqual:r9];
    if ((r10 & 1)) goto label_0x2e8880;
    r11 = [self setEnteredAt:r9];
    r12 = hook_or_fn_0x190cc4(@"livePoints.enabled", r9);
    r13 = [self setEnabledSnapshot:r12];
    r14 = hook_or_fn_0x191ba4(@"livePoints.checkMinutes", r12);
    r15 = hook_or_fn_0x2eb174(r14, r12);
    r16 = [self setIntervalMinutes:r15];
    r17 = [self stop];
    r18 = hook_or_fn_0x21179c(r17, r15);
    r19 = [self setAccount:r18];
    r20 = hook_or_fn_0x211e74(r18, r18);
    r21 = [self setAccountGeneration:r20];
    r22 = [self enabledSnapshot];
    r23 = [self setStatus:((r22 != 0) ? @"等待可见直播间；在前台自动检查" : @"自动领取已关闭")];
    r24 = [self canWaitForVisibility];
    if (!r24) goto label_0x2e8908;
    [self tick];
    return;

label_0x2e8908: ;
    [self notify];
    return;

label_0x2e8878: ;
label_0x2e8880: ;
    return;
}

// [0x2e8920..0x2e89ec]
- (double)remainingRetryForRecord:(id)remainingRetryForRecord {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = [remainingRetryForRecord failedAt];
    if (!r1) goto label_0x2e89d8;
    r2 = [NSDate date];
    r3 = [remainingRetryForRecord failedAt];
    r4 = [(id)r2 timeIntervalSinceDate:r3];
    r5 = [self intervalMinutes];
    r6 = [remainingRetryForRecord retryAfter];
    r7 = [remainingRetryForRecord failedAt];
    r8 = [(id)r6 timeIntervalSinceDate:r7];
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
    r1 = [self record];
    r2 = [(id)r1 failures];
    r3 = [self record];
    r4 = [(id)r3 setFailures:(((r2 + 1) >= 4) ? 4 : (r2 + 1))];
    r5 = [self record];
    r6 = [(id)r5 failures];
    r7 = [NSDate date];
    r8 = [self record];
    r9 = [(id)r8 setFailedAt:r7];
    r10 = [self record];
    r11 = [(id)r10 setFailureReason:failed];
    r12 = [self record];
    r13 = [(id)r12 failedAt];
    r14 = [(id)r13 dateByAddingTimeInterval:failed];
    r15 = [self record];
    r16 = [(id)r15 setRetryAfter:r14];
    r17 = [self setStatus:failed];
    r18 = [self finishBatch];
    r19 = [self notify];
    r20 = [self record];
    r21 = [self remainingRetryForRecord:r20];
    r22 = [self schedule:r20];
    return;
}

// [0x2e8b6c..0x2e8bb0]
- (id)completionLedger {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 dictionaryForKey:@"livePoints.completedDay"];
    return r2;
}

// [0x2e8bb0..0x2e8c78]
- (id)editableLedger {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [self completionLedger];
    r2 = [self day];
    r3 = [(id)r1 objectForKeyedSubscript:@"day"];
    r4 = [(id)r2 isEqual:r3];
    if (!(r4 & 1)) goto label_0x2e8c18;
    r5 = [(id)r1 mutableCopy];
    goto label_0x2e8c54;

label_0x2e8c18: ;
    r6 = [(id)r5 day];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r8 = [(id)r7 mutableCopy];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2e8c74;
    return r8;

label_0x2e8c74: ;

label_0x2e8c54: ;
    return (id)DYVal();
}

// [0x2e8c78..0x2e8d70]
- (id)submittedBoxes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self completionLedger];
    r2 = [(id)r1 objectForKeyedSubscript:@"submitted"];
    r3 = [self day];
    r4 = [(id)r1 objectForKeyedSubscript:@"day"];
    r5 = [(id)r3 isEqual:r4];
    if (!r5) goto label_0x2e8d50;
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r6, r4);
    if (!(r7 & 1)) goto label_0x2e8d50;
    r8 = [self account];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x2e8d5c;
    r10 = [self account];
    r11 = [(id)r2 objectForKeyedSubscript:r10];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, r10);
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
    r1 = [self confirmedBoxes];
    r2 = [self submittedBoxes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2e8df4;

label_0x2e8dbc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2e8dcc;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(id)r1 containsObject:(*v8)[0]];
    if (!r5) goto label_0x2e8df0;
    if ((0 + 1) < r3) goto label_0x2e8dc0;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2e8dbc;
    goto label_0x2e8df4;

label_0x2e8df0: ;
    if ((*stack_chk_guard) != v8) goto label_0x2e8e10;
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
    r1 = [self completionLedger];
    r2 = [(id)r1 objectForKeyedSubscript:@"confirmed"];
    r3 = [self day];
    r4 = [(id)r1 objectForKeyedSubscript:@"day"];
    r5 = [(id)r3 isEqual:r4];
    if (!r5) goto label_0x2e8ef0;
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r6, r4);
    if (!(r7 & 1)) goto label_0x2e8ef0;
    r8 = [self account];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x2e8efc;
    r10 = [self account];
    r11 = [(id)r2 objectForKeyedSubscript:r10];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, r10);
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
    r1 = [self submittedBoxes];
    r2 = [(id)r1 count];
    if (r2 hi 63) goto label_0x2e8f4c;
    r3 = [(id)r1 containsObject:reserveBox];
    if (!(r3 & 1)) goto label_0x2e8f54;

label_0x2e8f4c: ;
    goto label_0x2e900c;

label_0x2e8f54: ;
    r4 = [self editableLedger];
    r5 = [(id)r4 objectForKeyedSubscript:@"submitted"];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"submitted");
    if (!(r7 & 1)) goto label_0x2e8f90;
    r8 = [(id)r5 mutableCopy];
    goto label_0x2e8f94;
    r9 = [NSMutableDictionary new];

label_0x2e8f94: ;
    r10 = [(id)r1 arrayByAddingObject:reserveBox];
    r11 = [self account];
    r12 = [(id)v0 setObject:r10 forKeyedSubscript:r11];
    r13 = [(id)r4 setObject:v0 forKeyedSubscript:@"submitted"];
    r14 = NSUserDefaults.standardUserDefaults;
    r15 = [(id)r14 setObject:r4 forKey:@"livePoints.completedDay"];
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
    r1 = [self submittedBoxes];
    r2 = [(id)r1 mutableCopy];
    r3 = [self editableLedger];
    r4 = [(id)r3 objectForKeyedSubscript:@"confirmed"];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"confirmed", allowRetry);
    if (!(r6 & 1)) goto label_0x2e90c0;
    r7 = [(id)r3 objectForKeyedSubscript:@"confirmed"];
    r8 = [(id)r7 mutableCopy];
    goto label_0x2e90cc;

label_0x2e90c0: ;
    r9 = [v8[0xcf8] new];
    r10 = [self account];
    r11 = [(id)r9 objectForKeyedSubscript:r10];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, r10);
    if (!(r13 & 1)) goto label_0x2e913c;
    r14 = [self account];
    r15 = [(id)r9 objectForKeyedSubscript:r14];
    goto label_0x2e9140;
    r16 = [NSMutableSet setWithArray:NSArray0__struct];
    if (!(r13 & 1)) goto label_0x2e9160;
    r17 = [reconcileSubmitted objectForKeyedSubscript:@"states"];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r18) goto label_0x2e920c;

label_0x2e91a0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2e91b0;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x2e91b0: ;
    r20 = [reconcileSubmitted objectForKeyedSubscript:@"states"];
    r21 = [(id)r20 objectForKeyedSubscript:v8[0]];
    r22 = [(id)r21 integerValue];
    if (r22 != 3) goto label_0x2e91f4;
    r23 = [(id)r16 addObject:v8[0]];
    if ((0 + 1) < r18) goto label_0x2e91a4;
    r24 = [(id)r17 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x2e91a0;
    r25 = [(id)r2 copy];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r26) goto label_0x2e92b8;

label_0x2e9238: ;
    if ((*v8) == (*v8)) goto label_0x2e9248;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);

label_0x2e9248: ;
    r28 = [reconcileSubmitted objectForKeyedSubscript:@"states"];
    r29 = [(id)r28 objectForKeyedSubscript:v8[0]];
    if (!allowRetry) goto label_0x2e929c;
    r30 = [(id)r29 integerValue];
    if (r30 != 2) goto label_0x2e929c;
    r31 = [(id)r16 containsObject:v8[0]];
    if ((r31 & 1)) goto label_0x2e929c;
    r32 = [(id)r2 removeObject:v8[0]];
    if ((0 + 1) < r26) goto label_0x2e923c;
    r33 = [(id)r25 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r33) goto label_0x2e9238;

label_0x2e92b8: ;
    r34 = [(id)r16 allObjects];
    r35 = [(0 + 1) account];
    r36 = [@"states" setObject:r34 forKeyedSubscript:r35];
    r37 = [(id)r3 setObject:@"states" forKeyedSubscript:@"confirmed"];
    r38 = [(id)r3 objectForKeyedSubscript:@"submitted"];
    r39 = [NSDictionary class];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r39, @"submitted", @"confirmed");
    if (!(r40 & 1)) goto label_0x2e9358;
    r41 = [(id)r3 objectForKeyedSubscript:@"submitted"];
    r42 = [(id)r41 mutableCopy];
    goto label_0x2e9360;
    r43 = [NSMutableDictionary new];
    r44 = [(0 + 1) account];
    r45 = [(id)r43 setObject:r2 forKeyedSubscript:r44];
    r46 = [(id)r3 setObject:r43 forKeyedSubscript:@"submitted"];
    r47 = NSUserDefaults.standardUserDefaults;
    r48 = [(id)r47 setObject:r3 forKey:@"livePoints.completedDay"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2e93dc;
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
    r1 = [self completionLedger];
    r2 = [(id)r1 objectForKeyedSubscript:@"accounts"];
    r3 = [(id)r1 objectForKeyedSubscript:@"day"];
    r4 = [completedForDay isEqual:r3];
    if (!r4) goto label_0x2e9474;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r5, r3);
    if (!(r6 & 1)) goto label_0x2e9474;
    r7 = [self account];
    r8 = [(id)r2 containsObject:r7];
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
    r1 = [self completionLedger];
    r2 = [self day];
    r3 = [(id)r1 objectForKeyedSubscript:@"day"];
    r4 = [(id)r2 isEqual:r3];
    if (!r4) goto label_0x2e953c;
    r5 = [(id)r1 objectForKeyedSubscript:@"accounts"];
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"accounts");
    if (!(r7 & 1)) goto label_0x2e9548;
    r8 = [(id)r1 objectForKeyedSubscript:@"accounts"];
    goto label_0x2e954c;
    goto label_0x2e95a4;
    r9 = [(id)r1 objectForKeyedSubscript:@"unverifiedCredit"];
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"unverifiedCredit");
    if (!(r11 & 1)) goto label_0x2e959c;
    r12 = [(id)r1 objectForKeyedSubscript:@"unverifiedCredit"];
    goto label_0x2e95a0;

label_0x2e95a4: ;
    r13 = [self account];
    r14 = [NSArray0__struct containsObject:r13];
    r15 = [self account];
    r16 = [NSArray0__struct containsObject:r15];
    if (!r16) goto label_0x2e95ec;
    if ((v28 & 1)) goto label_0x2e96c0;

label_0x2e95ec: ;
    r17 = [self editableLedger];
    r18 = [self account];
    r19 = [NSArray0__struct containsObject:r18];
    if ((r19 & 1)) goto label_0x2e9658;
    r20 = [self account];
    r21 = [NSArray0__struct arrayByAddingObject:r20];
    r22 = [(id)r17 setObject:r21 forKeyedSubscript:@"accounts"];

label_0x2e9658: ;
    if ((v28 & 1)) goto label_0x2e9698;
    r23 = [self account];
    r24 = [NSArray0__struct arrayByAddingObject:r23];
    r25 = [(id)r17 setObject:r24 forKeyedSubscript:@"unverifiedCredit"];
    r26 = NSUserDefaults.standardUserDefaults;
    r27 = [(id)r26 setObject:r17 forKey:@"livePoints.completedDay"];

label_0x2e96c0: ;
    r28 = [self timer];
    if (!r28) goto label_0x2e96fc;
    goto label_0x2e971c;

label_0x2e96fc: ;
    r29 = [self status];
    r30 = [(id)r29 isEqual:((cond != 0) ? @"今日任务已全部领取，最后一档到账金额待核实" : @"今日积分已全部领取，不再检查")];
    if ((r30 & 1)) goto label_0x2e9760;
    r31 = [self setRoundEndedAt:0];
    r32 = [self setWaitingVisibility:0];
    r33 = [self setStatus:((cond != 0) ? @"今日任务已全部领取，最后一档到账金额待核实" : @"今日积分已全部领取，不再检查")];
    r34 = [self timer];
    r35 = [(id)r34 invalidate];
    r36 = [self setTimer:0];
    r37 = [self finishBatch];
    r38 = [self notify];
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
    r1 = [consume objectForKeyedSubscript:@"total"];
    r2 = [self setLastTotal:r1];
    r3 = [self record];
    r4 = [(id)r3 setFailures:0];
    r5 = [self record];
    r6 = [(id)r5 setRetryAfter:0];
    r7 = [self record];
    r8 = [(id)r7 setFailedAt:0];
    r9 = [self record];
    r10 = [(id)r9 setFailureReason:0];
    r11 = [consume objectForKeyedSubscript:@"done"];
    r12 = [(id)r11 boolValue];
    if (!r12) goto label_0x2e985c;
    r13 = [self unverifiedClaim];
    r14 = [self finishDayWithUnverifiedCredit:r13];
    goto label_0x2e99a4;

label_0x2e985c: ;
    r15 = [(id)v0 pauseIfCovered];
    if (!r15) goto label_0x2e9870;
    r16 = [self notify];
    goto label_0x2e99a4;

label_0x2e9870: ;
    r17 = [self submittedBoxes];
    r18 = [self confirmedBoxes];
    r19 = [self setWaitingConfirmation:0];
    r20 = [consume objectForKeyedSubscript:@"ready"];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r21) goto label_0x2e9938;

label_0x2e98c8: ;
    if ((*v8) == (*v8)) goto label_0x2e98d8;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);
    r23 = [(id)r18 containsObject:(*v8)[0]];
    if ((r23 & 1)) goto label_0x2e9914;
    r24 = [(id)r17 containsObject:(*v8)[0]];
    if ((r24 & 1)) goto label_0x2e990c;
    r25 = [self deferredBoxes];
    r26 = [(id)r25 containsObject:(*v8)[0]];
    if (!r26) goto label_0x2e992c;
    r27 = [self setWaitingConfirmation:1];
    if ((0 + 1) < r21) goto label_0x2e98cc;
    r28 = [(id)r20 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r28) goto label_0x2e98c8;
    goto label_0x2e9938;
    r29 = [(id)r17 count];
    if (r29 ls 63) goto label_0x2e996c;
    r30 = [NSDate date];
    r31 = [self setRoundEndedAt:r30];
    r32 = [self finishBatch];
    r33 = [self waitAfterRound];
    goto label_0x2e999c;

label_0x2e996c: ;
    r34 = [self waitingForStart];
    if (!r34) goto label_0x2e9980;
    r35 = [self finishBatch];
    goto label_0x2e9994;

label_0x2e9980: ;
    r36 = [self request:@"click" box:(*v8)[0]];

label_0x2e9994: ;
    if ((*stack_chk_guard) != v8) goto label_0x2e99b8;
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
    r1 = [self pauseIfCovered];
    if ((r1 & 1)) goto label_0x2e9d44;
    r2 = [self current];
    if (!r2) goto label_0x2e9d44;
    r3 = [self busy];
    if ((r3 & 1)) goto label_0x2e9d44;
    r4 = [self record];
    if (!r4) goto label_0x2e9d44;
    r5 = [self day];
    r6 = [NSDate date];
    r7 = hook_or_fn_0x2eb888(r6, v30, request, box);
    r8 = [(id)r5 isEqual:r7];
    if (!r8) goto label_0x2e9d44;
    r9 = [self setBusy:1];
    r10 = [self setAwaitingClaim:(box != 0)];
    r11 = [NSDate date];
    r12 = [(id)r11 dateByAddingTimeInterval:(box != 0)];
    r13 = [self setRequestDeadline:r12];
    r14 = [self epoch];
    r15 = [self requestID];
    r16 = [self setRequestID:(r15 + 1)];
    r17 = [self scope];
    r18 = [self day];
    r19 = [request isEqual:@"enter"];
    if (!r19) goto label_0x2e9b04;
    r20 = [self setInitializedScope:r17];

label_0x2e9b04: ;
    r21 = [self room];
    r22 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x80) count:1];
    r23 = [(id)r22 mutableCopy];
    if (!(box != 0)) goto label_0x2e9b8c;
    r24 = [box longLongValue];
    r25 = [NSNumber numberWithLongLong:r24];
    r26 = [(id)r23 setObject:r25 forKeyedSubscript:@"box_id"];

label_0x2e9b8c: ;
    r27 = [@"https://webcast.amemv.com/webcast/quiz/box/" stringByAppendingString:request];
    r28 = [self schedule:request];
    if (!(box != 0)) goto label_0x2e9c7c;
    goto label_0x2e9c80;

label_0x2e9c7c: ;

label_0x2e9c80: ;
    r29 = hook_or_fn_0x2f5878(r27, @"GET", r23, @"DY778.LivePoints");
    r30 = __Block_object_dispose(&local_0xc8, 8, r23, @"DY778.LivePoints");
    if ((*stack_chk_guard) != &hook_or_fn_0x2ea8c0) goto label_0x2e9d5c;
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
    r1 = [self pauseIfCovered];
    if ((r1 & 1)) goto label_0x2ea3e4;
    r2 = [self pausedForPanel];
    r3 = [self setPausedForPanel:0];
    r4 = [self current];
    if (!(r4 & 1)) goto label_0x2e9ea8;
    r5 = [self setWaitingVisibility:0];
    r6 = [self enteredAt];
    if (d0 hi 0.0) goto label_0x2e9df0;
    r7 = [NSProcessInfo processInfo];
    r8 = [(id)r7 systemUptime];
    r9 = [self setEnteredAt:0];

label_0x2e9df0: ;
    r10 = [NSDate date];
    r11 = hook_or_fn_0x2eb888(r10);
    r12 = [self day];
    if (!r12) goto label_0x2e9e54;
    r13 = [self day];
    r14 = [(id)r11 isEqual:r13];
    if ((r14 & 1)) goto label_0x2e9e54;
    r15 = [self stop];
    r16 = [self busy];
    if (!r16) goto label_0x2e9ee0;
    r17 = [self requestDeadline];
    r18 = [NSDate date];
    r19 = [(id)r17 timeIntervalSinceDate:r18];
    if (d8 <= 0.0) goto label_0x2e9f50;
    r20 = [self schedule:r18];
    goto label_0x2ea3e0;
    r21 = [self busy];
    if (!r21) goto label_0x2e9eb4;
    r22 = [self stop];
    r23 = [self setWaitingVisibility:1];
    if ((*stack_chk_guard) != v8) goto label_0x2ea520;
    [self schedule:1];
    return;

label_0x2e9ee0: ;
    r24 = [self completionLedger];
    r25 = [(id)r24 objectForKeyedSubscript:@"day"];
    r26 = [self ledgerDay];
    if (!r26) goto label_0x2ea008;
    r27 = [self ledgerDay];
    r28 = [(id)r11 compare:r27];
    if (r28 != -1) goto label_0x2ea008;
    goto label_0x2ea038;

label_0x2e9f50: ;
    r29 = [self requestID];
    r30 = [self setRequestID:(r29 + 1)];
    r31 = [self setBusy:0];
    r32 = [DY778RadarNetwork shared];
    r33 = [(id)r32 cancelOwner:@"DY778.LivePoints"];
    r34 = [self awaitingClaim];
    if (!r34) goto label_0x2ea1bc;
    r35 = [self setUnverifiedClaim:1];
    r36 = [self deferredBoxes];
    if (r36) goto label_0x2e9fc4;
    r37 = [NSMutableSet new];
    r38 = [self setDeferredBoxes:r37];

label_0x2e9fc4: ;
    r39 = [self deferredBoxes];
    r40 = [self submittedBoxes];
    r41 = [(id)r39 addObjectsFromArray:r40];
    r42 = [self request:@"refresh" box:0];
    goto label_0x2ea3e0;

label_0x2ea008: ;
    r43 = [NSString class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r43);
    if (!(r44 & 1)) goto label_0x2ea058;
    r45 = [(id)r11 compare:r39];
    if (!r26) goto label_0x2ea030;

label_0x2ea030: ;
    if (r45 != -1) goto label_0x2ea064;

label_0x2ea038: ;
    r46 = [self setStatus:@"系统日期已回退，等待日期恢复后检查"];
    r47 = [self notify];
    r48 = [self schedule:@"系统日期已回退，等待日期恢复后检查"];
    goto label_0x2ea3dc;

label_0x2ea058: ;
    if (!r26) goto label_0x2ea064;

label_0x2ea064: ;
    r49 = [self ledgerDay];
    r50 = [(id)r11 isEqual:r49];
    if ((r50 & 1)) goto label_0x2ea0a4;
    r51 = [self records];
    r52 = [(id)r51 removeAllObjects];
    r53 = [self setLedgerDay:r11];
    r54 = [self setDay:r11];
    r55 = [self account];
    r56 = [self room];
    r57 = [NSString stringWithFormat:@"%@/%@/%@"];
    r58 = [self scope];
    r59 = [(id)r57 isEqual:r58];
    if ((r59 & 1)) goto label_0x2ea134;
    r60 = [self setRoundEndedAt:0];
    r61 = [NSMutableSet new];
    r62 = [self setDeferredBoxes:r61];
    r63 = [self setScope:r57];
    r64 = [self completedForDay:r11];
    if (!r64) goto label_0x2ea15c;
    r65 = [self setRecord:0];
    r66 = [self finishDayWithUnverifiedCredit:0];
    goto label_0x2ea3d8;

label_0x2ea15c: ;
    r67 = [self records];
    r68 = [self scope];
    r69 = [(id)r67 objectForKeyedSubscript:r68];
    r70 = [self setRecord:r69];
    r71 = [self record];
    if (!r71) goto label_0x2ea1d0;
    goto label_0x2ea2d0;

label_0x2ea1bc: ;
    r72 = [self failed:@"积分任务列表请求超时，稍后重试"];
    goto label_0x2ea3e0;

label_0x2ea1d0: ;
    r73 = [self records];
    r74 = [(id)r73 count];
    if (r74 < 0x80) goto label_0x2ea2d0;
    r75 = [self records];
    r76 = [(id)r75 allKeys];
    r77 = [(id)r76 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r77) goto label_0x2ea2a0;

label_0x2ea230: ;
    if ((*v8) == (*v8)) goto label_0x2ea240;
    r78 = DY_SDK_CALL(objc_enumerationMutation, r76);

label_0x2ea240: ;
    r79 = [self records];
    r80 = [(id)r79 objectForKeyedSubscript:v8[0]];
    r81 = [self remainingRetryForRecord:r80];
    if (d8 ls 0.0) goto label_0x2ea2ac;
    if ((0 + 1) < r77) goto label_0x2ea234;
    r82 = [(id)r76 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r82) goto label_0x2ea230;
    goto label_0x2ea2d0;

label_0x2ea2ac: ;
    r83 = [self records];
    r84 = [(id)r83 removeObjectForKey:v8[0]];

label_0x2ea2d0: ;
    r85 = [self record];
    if (r85) goto label_0x2ea364;
    r86 = [self records];
    r87 = [(id)r86 count];
    if (r87 hi 0x7f) goto label_0x2ea368;
    r88 = [DY778LivePointsRecord new];
    r89 = [self setRecord:r88];
    r90 = [self record];
    r91 = [self records];
    r92 = [self scope];
    r93 = [(id)r91 setObject:r90 forKeyedSubscript:r92];

label_0x2ea368: ;
    r94 = [self record];
    if (!r94) goto label_0x2ea3bc;
    r95 = [self record];
    r96 = [self remainingRetryForRecord:r95];
    if (d8 <= 0.0) goto label_0x2ea3f4;
    r97 = [self setStatus:@"积分检查暂缓，稍后自动重试"];
    r98 = [self notify];
    goto label_0x2ea3d4;

label_0x2ea3bc: ;
    r99 = [self setStatus:@"其他直播间正在等待重试，稍后检查"];
    r100 = [self notify];

label_0x2ea3d4: ;
    r101 = [(id)v0 schedule:v2];
    if ((*stack_chk_guard) != v8) goto label_0x2ea520;
    return;

label_0x2ea3f4: ;
    r102 = [self roundEndedAt];
    if (!r102) goto label_0x2ea464;
    r103 = [self roundEndedAt];
    r104 = [NSDate date];
    r105 = [(id)r103 timeIntervalSinceDate:r104];
    r106 = [self intervalMinutes];
    if ((d8 + d0) <= 0.0) goto label_0x2ea464;
    r107 = [self waitAfterRound];
    goto label_0x2ea3d8;

label_0x2ea464: ;
    r108 = [self waitingForStart];
    if ((r108 & 1)) goto label_0x2ea3d8;
    if (!r40) goto label_0x2ea48c;
    r109 = [self roundEndedAt];
    if (!r109) goto label_0x2ea4ac;
    r110 = [self setUnverifiedClaim:0];
    r111 = [self deferredBoxes];
    r112 = [(id)r111 removeAllObjects];
    r113 = [self setRoundEndedAt:0];
    r114 = [self setStatus:@"正在静默检查可领取积分"];
    r115 = [self notify];
    r116 = [self initializedScope];
    r117 = [self scope];
    r118 = [(id)r116 isEqual:r117];
    r119 = [self request:((r118 != 0) ? @"refresh" : @"enter") box:0];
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

// [0x2ea6f8..0x2ea75c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
