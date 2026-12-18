// ============================================================================
//  DY778RadarNetwork.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarNetwork : NSObject
//  Layout    : Binary Class @ 0x886560 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 21 methods, 7 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged
//  Class Refs: AWENetworkService, DY778RadarRequest, NSArray, NSAssertionHandler, NSError, NSMutableArray, NSNotificationCenter, NSNull (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x315290..0x315308]
DYVal hook_or_fn_0x315290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x3152fc;
    r1 = DYMsg(*(arg0 + 0x20), @selector(finished));
    if ((r1 & 1)) goto label_0x3152fc;
    r2 = DYMsg(*(arg0 + 0x28), @selector(cancelRequest:), *(arg0 + 0x20));
    r3 = hook_or_fn_0x313cb0(408, @"请求超时，稍后会自动重试。", *(arg0 + 0x20), arg3);
    r4 = DYMsg(*(arg0 + 0x28), @selector(finish:value:error:), *(arg0 + 0x20), 0, r3);

label_0x3152fc: ;
    return *(arg0 + 0x20);
}

// [0x315308..0x31537c]
DYVal hook_or_fn_0x315308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x30);
}

// [0x31537c..0x315400] // Refs: UIApplication
DYVal hook_or_fn_0x31537c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x3153a0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(finished));
    if (!(r1 & 1)) goto label_0x3153a8;

label_0x3153a0: ;
    goto label_0x3153f0;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (!r3) goto label_0x3153c8;
    goto label_0x3153ec;

label_0x3153c8: ;
    r4 = DYMsg(*(arg0 + 0x20), @selector(account));
    r5 = DYMsg(*(arg0 + 0x20), @selector(accountGeneration));
    r6 = hook_or_fn_0x211eb8(r4, r5);
    return r6;

label_0x3153a8: ;
label_0x3153ec: ;
label_0x3153f0: ;
    return (DYVal)DYVal();
}

// [0x315400..0x315474]
DYVal hook_or_fn_0x315400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x30);
}

// [0x315474..0x3157cc] // Refs: NSArray, NSError, NSNull, NSNumber
DYVal hook_or_fn_0x315474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x40, local_0x80, local_0x90;
    DYVal stack_chk_guard, v19, v8;
    if (!*(arg0 + 0x30)) goto label_0x3157b4;
    r1 = DYMsg(*(arg0 + 0x30), @selector(finished));
    if ((r1 & 1)) goto label_0x3157b4;
    r2 = DYMsg(objc_getClass("NSError"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, v19, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3154c8;
    goto label_0x3154e4;

label_0x3154c8: ;
    r4 = DYMsg(objc_getClass("NSError"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r4);
    if (!(r5 & 1)) goto label_0x3154e0;
    goto label_0x3154e4;

label_0x3154e0: ;
    if (!(*DYVal(arg0))) goto label_0x315534;
    r6 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if ((*DYVal(arg0)) == r6) goto label_0x315520;
    r7 = DYMsg(objc_getClass("NSError"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(arg0)), r7);
    if (!(r8 & 1)) goto label_0x315524;

label_0x315520: ;

label_0x315524: ;
    goto label_0x31553c;

label_0x315534: ;
    r9 = DYMsg(objc_getClass("NSError"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r9);
    if ((r10 & 1)) goto label_0x315568;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0[0x28] != r11) goto label_0x315570;
    r12 = hook_or_fn_0x312bd4(0, @"data");
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r14) goto label_0x315760;

label_0x3155ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x315600;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x315600: ;
    r16 = hook_or_fn_0x312ca0(v8[0], @[@"status_code", @"statusCode"]);
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17);
    if (!(r18 & 1)) goto label_0x31563c;
    if (!0) goto label_0x315654;
    goto label_0x315678;

label_0x31563c: ;
    r19 = hook_or_fn_0x312dd4(r16);
    if (0) goto label_0x315678;

label_0x315654: ;
    if (!r16) goto label_0x315678;
    if (r19) goto label_0x315678;
    r20 = hook_or_fn_0x313cb0(502, @"响应状态不可识别，本次结果已忽略。");

label_0x315678: ;
    if (r20) goto label_0x315740;
    r21 = DYMsg(r19, @selector(longLongValue));
    if (!r21) goto label_0x3156f8;
    r22 = DYMsg(r19, @selector(integerValue));
    r23 = hook_or_fn_0x312ca0(v8[0], @[@"status_msg", @"statusMsg"]);
    r24 = hook_or_fn_0x312d38(r23, @[@"status_msg", @"statusMsg"]);
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x315700;
    r26 = hook_or_fn_0x312ca0(v8[0], @[@"status_msg", @"statusMsg"]);
    r27 = hook_or_fn_0x312d38(r26, @[@"status_msg", @"statusMsg"]);
    goto label_0x315708;

label_0x3156f8: ;
    goto label_0x315740;

label_0x315700: ;

label_0x315708: ;
    r28 = hook_or_fn_0x313cb0(0);
    if (!r25) goto label_0x315728;
    if ((0 + 1) < r23) goto label_0x3155f4;
    r29 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r29) goto label_0x3155ec;

label_0x315760: ;
    if (@[@"status_code", @"statusCode"]) goto label_0x31578c;
    r30 = hook_or_fn_0x313cb0(502, @"请求返回了空数据。");

label_0x31578c: ;
    r31 = DYMsg(*(arg0 + 0x38), @selector(finish:value:error:), *(arg0 + 0x30), 0, r30);
    if (stack_chk_guard != arg0) goto label_0x3157c8;
    return *(arg0 + 0x30);

label_0x3157c8: ;

label_0x3154e4: ;
label_0x31553c: ;
label_0x315568: ;
label_0x315570: ;
label_0x3155f4: ;
label_0x315728: ;
label_0x315740: ;
label_0x3157b4: ;
    return (DYVal)DYVal();
}

// [0x3157cc..0x315814]
DYVal hook_or_fn_0x3157cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4;
    if (!*(arg0 + 0x30)) goto label_0x315808;
    r1 = DYMsg(*(arg0 + 0x30), @selector(finished));
    if ((r1 & 1)) goto label_0x315808;
    r2 = DYMsg(*(arg0 + 0x38), @selector(finish:value:error:), *(arg0 + 0x30), arg3, v4);

label_0x315808: ;
    return *(arg0 + 0x30);
}

// [0x315814..0x315848]
DYVal hook_or_fn_0x315814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setPumpTimer:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(beginNext));
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DY778RadarNetwork

@implementation DY778RadarNetwork

// [0x313df8..0x313ea4] // Keys: DY778.AccountScopeChanged
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RadarNetwork")), @selector(init));
    if (!r1) goto label_0x313e98;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserver:selector:name:object:), r1, @selector(cancelAll), DYVal(UIApplicationWillResignActiveNotification), 0);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(accountChanged), @"DY778.AccountScopeChanged", 0);

label_0x313e98: ;
    return r1;
}

// [0x313ea4..0x313f24]
- (void)get:(id)get parameters:(id)parameters owner:(id)owner completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DY778RadarRequest"), @selector(new));
    r2 = DYMsg(r1, @selector(setUrl:), get);
    r3 = DYMsg(r1, @selector(setParams:), parameters);
    r4 = DYMsg(r1, @selector(setOwner:), owner);
    r5 = DYMsg(r1, @selector(setCompletion:), completion);
    r6 = DYMsg(self, @selector(enqueue:), r1);
    return;
}

// [0x313f24..0x313fa4]
- (void)perform:(id)perform owner:(id)owner start:(id /* block */)start completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DY778RadarRequest"), @selector(new));
    r2 = DYMsg(r1, @selector(setUrl:), perform);
    r3 = DYMsg(r1, @selector(setOwner:), owner);
    r4 = DYMsg(r1, @selector(setStart:), start);
    r5 = DYMsg(r1, @selector(setCompletion:), completion);
    r6 = DYMsg(self, @selector(enqueue:), r1);
    return;
}

// [0x313fa4..0x314018]
- (void)cancelRequest:(id)cancelRequest {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(cancelRequest, @selector(cancellation));
    r2 = DYMsg(cancelRequest, @selector(setCancellation:), 0);
    if (!r1) goto label_0x313fd8;
    (r1[0x10])(r1, _cmd, 0);
    return;

label_0x313fd8: ;
    r3 = DYMsg(cancelRequest, @selector(task));
    r4 = hook_or_fn_0x31301c(r3, @"cancel", NSArray0__struct);
    return;
}

// [0x314018..0x314144]
- (void)enqueue:(id)enqueue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if ((r1 & 1)) goto label_0x314078;
    r2 = DYMsg(objc_getClass("NSAssertionHandler"), @selector(currentHandler));
    r3 = DYMsg(r2, @selector(handleFailureInMethod:object:file:lineNumber:description:), _cmd, self, @"DY778RadarNetwork.m", 56, @"Network broker is confined to main thread");

label_0x314078: ;
    r4 = hook_or_fn_0x21179c();
    r5 = DYMsg(enqueue, @selector(setAccount:), r4);
    r6 = hook_or_fn_0x211e74(r4, r4);
    r7 = DYMsg(enqueue, @selector(setAccountGeneration:), r6);
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(applicationState));
    if (!r9) goto label_0x3140f8;

label_0x3140b8: ;
    r10 = DYMsg(enqueue, @selector(completion));
    r11 = hook_or_fn_0x313cb0(401, @"请保持抖音在前台，并先登录账号。");
    (r10[0x10])(r10, 0, r11);
    return;
    goto label_0x314138;

label_0x3140f8: ;
    r12 = DYMsg(enqueue, @selector(account));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x3140b8;
    r14 = DYMsg(r10, @selector(queue));
    r15 = DYMsg(r14, @selector(addObject:), enqueue);
    r16 = DYMsg(r10, @selector(pump));

label_0x314138: ;
    return;
}

// [0x314144..0x3142f0]
- (void)pump {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = DYMsg(self, @selector(active));
    if (r1) goto label_0x314180;
    r2 = DYMsg(self, @selector(pumpTimer));
    if (!r2) goto label_0x314194;

label_0x314180: ;
    return;

label_0x314194: ;
    r3 = DYMsg(self, @selector(queue));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x3142d8;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    if (!r6) goto label_0x3141e8;
    DYMsg(self, @selector(cancelAll));
    return;

label_0x3141e8: ;
    r7 = DYMsg(self, @selector(lastStarted));
    r8 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r9 = DYMsg(r8, @selector(systemUptime));
    *&local_0x28 = /* weak */ self;
    r10 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 0, &local_0x0, v4);
    r11 = DYMsg(self, @selector(setPumpTimer:), r10);
    r12 = DYMsg(self, @selector(pumpTimer));
    r13 = DYMsg(r12, @selector(setTolerance:), r10);
    r14 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r15 = DYMsg(self, @selector(pumpTimer));
    r16 = DYMsg(r14, @selector(addTimer:forMode:), r15, DYVal(NSRunLoopCommonModes));

label_0x3142d8: ;
    return;
    goto label_0x3142e4;
    r17 = __Unwind_Resume(v0);

label_0x3142e4: ;
    return;
}

// [0x3142f0..0x314940]
- (void)beginNext {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x0, local_0x30, local_0x58, local_0x88, local_0xb8;
    DYVal stack_chk_guard, v29, v4, v8, w1;
    r1 = DYMsg(self, @selector(active));
    if (!r1) goto label_0x314340;
    if (stack_chk_guard != stack_chk_guard) goto label_0x314890;
    return;

label_0x314340: ;
    r2 = DYMsg(self, @selector(queue));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x314788;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(applicationState));
    if (!r5) goto label_0x31439c;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x314890;
    DYMsg(self, @selector(cancelAll));
    return;

label_0x31439c: ;
    r6 = DYMsg(self, @selector(queue));
    r7 = DYMsg(r6, @selector(firstObject));
    r8 = DYMsg(self, @selector(queue));
    r9 = DYMsg(r8, @selector(removeObjectAtIndex:), 0);
    r10 = DYMsg(self, @selector(setActive:), r7);
    r11 = DYMsg(r7, @selector(account));
    r12 = DYMsg(r7, @selector(accountGeneration));
    r13 = hook_or_fn_0x211eb8(r11, r12, r7);
    if (!(r13 & 1)) goto label_0x3145ac;
    r14 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r15 = DYMsg(r14, @selector(systemUptime));
    r16 = DYMsg(self, @selector(setLastStarted:), r7);
    *(v29 - 0xb0) = /* weak */ self;
    *&local_0xb8 = /* weak */ r7;
    r17 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 0, &local_0x88, v4);
    r18 = DYMsg(r7, @selector(setDeadline:), r17);
    r19 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r20 = DYMsg(r7, @selector(deadline));
    r21 = DYMsg(r19, @selector(addTimer:forMode:), r20, DYVal(NSRunLoopCommonModes));
    r22 = DYMsg(r7, @selector(start));
    if (!r22) goto label_0x3145dc;
    r23 = DYMsg(r7, @selector(start));
    r24 = (r23[0x10])(r23, &local_0x58, &local_0x30, DYVal(NSRunLoopCommonModes));
    r25 = DYMsg(r7, @selector(setCancellation:), r24);
    r26 = DYMsg(r7, @selector(setStart:), 0);
    goto label_0x314768;

label_0x3145ac: ;
    r27 = hook_or_fn_0x313cb0(-999, @"账号已切换，请重新操作。");
    r28 = DYMsg(r23, @selector(finish:value:error:), r7, 0, r27);
    goto label_0x314784;

label_0x3145dc: ;
    r29 = DYMsg(&local_0x0, @selector(copy));
    r30 = DYMsg(r7, @selector(url));
    r31 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r30);
    r32 = DYMsg(r31, @selector(scheme));
    r33 = DYMsg(r32, @selector(isEqualToString:), @"https");
    if (!(r33 & 1)) goto label_0x314734;
    r34 = DYMsg(r31, @selector(host));
    r35 = DYMsg(r34, @selector(length));
    if ((r35 == 0)) goto label_0x314738;
    r36 = hook_or_fn_0x312f84(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", "@", "@@d@");
    if (!r36) goto label_0x314798;
    r37 = DYMsg(r7, @selector(url));
    r38 = DYMsg(r7, @selector(params));
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 4);
    r40 = hook_or_fn_0x31301c(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", r39, 4);
    r41 = DYMsg(r7, @selector(setTask:), r40);
    goto label_0x314814;

label_0x314738: ;
    r42 = hook_or_fn_0x313cb0(400, @"请求地址不完整，请重新打开页面。");
    r43 = DYMsg(r37, @selector(finish:value:error:), r7, 0, r42);
    if (stack_chk_guard != v8) goto label_0x314890;
    return;

label_0x314798: ;
    r44 = hook_or_fn_0x312f84(r42, @"getWithURLString:params:completion:", "@", "@@@");
    if (!r44) goto label_0x314864;
    r45 = DYMsg(r7, @selector(url));
    r46 = DYMsg(r7, @selector(params));
    r47 = DYMsg(r39[0xc48], @selector(arrayWithObjects:count:), (v29 - 0xa8), 3);
    r48 = hook_or_fn_0x31301c(r42, @"getWithURLString:params:completion:", r47, 3);
    r49 = DYMsg(r7, @selector(setTask:), r48);
    r50 = DYMsg(r7, @selector(finished));
    if (!r50) goto label_0x314764;
    r51 = DYMsg(r7, @selector(task));
    r52 = hook_or_fn_0x31301c(r51, @"cancel", NSArray0__struct, 3);
    r53 = DYMsg(r7, @selector(setTask:), 0);
    goto label_0x314764;

label_0x314864: ;
    r54 = hook_or_fn_0x313cb0(503, @"当前抖音版本的网络入口不可用。");
    r55 = DYMsg(r51, @selector(finish:value:error:), r7, 0, r54);
    goto label_0x314760;

label_0x314890: ;
    goto label_0x314924;
    goto label_0x314924;
    goto label_0x314910;
    if (w1 != 1) goto label_0x3148a8;
    r56 = DYCallSDK(objc_begin_catch, (&local_0x0 + 0x20));
    r57 = hook_or_fn_0x313cb0(502, @"抖音数据服务未能完成操作，请稍后重试。");
    (r29[0x10])(r29, 0, r57);
    return;
    r58 = DYCallSDK(objc_end_catch, r56, 0, r57);
    goto label_0x314598;
    r59 = DYCallSDK(objc_end_catch, r58, 0, r57);
    goto label_0x3148a8;
    goto label_0x314920;

label_0x314910: ;
    goto label_0x314924;

label_0x314920: ;
    goto label_0x31493c;
    r60 = __Unwind_Resume((v29 - 0xb0));

label_0x314598: ;
label_0x314734: ;
label_0x314760: ;
label_0x314764: ;
label_0x314768: ;
label_0x314784: ;
label_0x314788: ;
label_0x314814: ;
label_0x3148a8: ;
label_0x314924: ;
label_0x31493c: ;
    return;
}

// [0x314940..0x314cd4]
- (void)finish:(id)finish value:(id)value error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    r1 = DYMsg(finish, @selector(finished));
    if ((r1 & 1)) goto label_0x314cc0;
    r2 = DYMsg(finish, @selector(setFinished:), 1);
    r3 = DYMsg(finish, @selector(deadline));
    r4 = DYMsg(r3, @selector(invalidate));
    r5 = DYMsg(finish, @selector(setDeadline:), 0);
    r6 = DYMsg(finish, @selector(setTask:), 0);
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(applicationState));
    if (!r8) goto label_0x3149bc;
    goto label_0x3149e8;

label_0x3149bc: ;
    r9 = DYMsg(finish, @selector(account));
    r10 = DYMsg(finish, @selector(accountGeneration));
    r11 = hook_or_fn_0x211eb8(r9, r10);
    if ((r11 & 1)) goto label_0x314a10;
    r12 = hook_or_fn_0x313cb0(-999, @"已暂停请求。");

label_0x314a10: ;
    if (!r12) goto label_0x314c54;
    r13 = DYMsg(r12, @selector(userInfo));
    r14 = DYMsg(r13, @selector(mutableCopy));
    r15 = DYMsg(r12, @selector(localizedDescription));
    r16 = DYMsg(r12, @selector(domain));
    r17 = DYMsg(r16, @selector(isEqual:), DYVal(NSURLErrorDomain));
    if (!r17) goto label_0x314aac;
    r18 = DYMsg(r12, @selector(code));
    if (r18 != -0x3e7) goto label_0x314a78;
    goto label_0x314aa4;
    r19 = DYMsg(r12, @selector(code));
    if (r19 != -0x3e9) goto label_0x314a90;
    goto label_0x314aa4;
    r20 = DYMsg(r12, @selector(code));
    if (r20 != -0x3f1) goto label_0x314aac;

label_0x314aac: ;
    r21 = DYMsg(r12, @selector(domain));
    r22 = DYMsg(r21, @selector(isEqual:), @"DY778Radar");
    if ((r22 & 1)) goto label_0x314b38;
    r23 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r12, DYVal(NSUnderlyingErrorKey));
    r24 = DYMsg(r12, @selector(domain));
    r25 = DYMsg(r12, @selector(code));
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（%@ / %ld）");
    r27 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r26, DYVal(NSLocalizedDescriptionKey));
    r28 = DYMsg(finish, @selector(url));
    r29 = DYMsg(r28, @selector(hasPrefix:), @"https://");
    if (!r29) goto label_0x314bc8;
    r30 = DYMsg(finish, @selector(url));
    r31 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r30);
    r32 = DYMsg(r31, @selector(path));
    goto label_0x314bdc;

label_0x314bc8: ;
    r33 = DYMsg(finish, @selector(url));

label_0x314bdc: ;
    r34 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r33, @"DY778RadarEndpoint");
    if (!r29) goto label_0x314bfc;
    r35 = DYMsg(r12, @selector(domain));
    r36 = DYMsg(r12, @selector(code));
    r37 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), r35, r36, r14);
    r38 = DYMsg(finish, @selector(setCancellation:), 0);
    r39 = DYMsg(finish, @selector(setStart:), 0);
    r40 = DYMsg(finish, @selector(completion));
    r41 = DYMsg(finish, @selector(setCompletion:), 0);
    r42 = DYMsg(self, @selector(active));
    if (r42 != finish) goto label_0x314ca4;
    r43 = DYMsg(self, @selector(setActive:), 0);

label_0x314ca4: ;
    if (!r40) goto label_0x314cb4;
    (r40[0x10])(r40, 0, r37);
    return;

label_0x314cb4: ;
    r44 = DYMsg(self, @selector(pump));
    return;

label_0x3149e8: ;
label_0x314a78: ;
label_0x314a90: ;
label_0x314aa4: ;
label_0x314b38: ;
label_0x314bfc: ;
label_0x314c54: ;
label_0x314cc0: ;
    return;
}

// [0x314cd4..0x314ed8]
- (void)cancelOwner:(id)cancelOwner {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(queue));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r4) goto label_0x314da0;

label_0x314d34: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x314d44;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x314d44: ;
    r6 = DYMsg(v8[0], @selector(owner));
    r7 = DYMsg(r6, @selector(isEqual:), cancelOwner);
    if (!r7) goto label_0x314d88;
    r8 = DYMsg(self, @selector(queue));
    r9 = DYMsg(r8, @selector(removeObject:), v8[0]);
    r10 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r4) goto label_0x314d38;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r11) goto label_0x314d34;
    r12 = DYMsg(self, @selector(active));
    r13 = DYMsg(r12, @selector(owner));
    r14 = DYMsg(r13, @selector(isEqual:), cancelOwner);
    if (!r14) goto label_0x314e0c;
    r15 = DYMsg(self, @selector(active));
    r16 = DYMsg(self, @selector(cancelRequest:), r15);
    r17 = DYMsg(self, @selector(active));
    r18 = DYMsg(r1, @selector(addObject:), r17);
    r19 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r19) goto label_0x314e7c;

label_0x314e2c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x314e3c;
    r20 = DYCallSDK(objc_enumerationMutation, r1);
    r21 = hook_or_fn_0x313cb0(-999, @"请求已取消。");
    r22 = DYMsg(self, @selector(finish:value:error:), (*DYVal(v8))[0], 0, r21);
    if ((0 + 1) < r19) goto label_0x314e30;
    r23 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r23) goto label_0x314e2c;
    r24 = DYMsg(self, @selector(queue));
    r25 = DYMsg(r24, @selector(count));
    if (r25) goto label_0x314ebc;
    r26 = DYMsg(self, @selector(pumpTimer));
    r27 = DYMsg(r26, @selector(invalidate));
    r28 = DYMsg(self, @selector(setPumpTimer:), 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x314ed4;
    return;

label_0x314ed4: ;

label_0x314d38: ;
label_0x314d88: ;
label_0x314da0: ;
label_0x314e0c: ;
label_0x314e30: ;
label_0x314e3c: ;
label_0x314e7c: ;
label_0x314ebc: ;
    return;
}

// [0x314ed8..0x315008]
- (void)cancelAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(pumpTimer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setPumpTimer:), 0);
    r4 = DYMsg(self, @selector(queue));
    r5 = DYMsg(r4, @selector(copy));
    r6 = DYMsg(self, @selector(queue));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    r8 = DYMsg(self, @selector(active));
    r9 = DYMsg(self, @selector(cancelRequest:), r8);
    if (!r8) goto label_0x314f84;
    r10 = hook_or_fn_0x313cb0(-999, @"已暂停请求。", r8);
    r11 = DYMsg(self, @selector(finish:value:error:), r8, 0, r10);
    r12 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r12) goto label_0x314fe8;

label_0x314f9c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x314fac;
    r13 = DYCallSDK(objc_enumerationMutation, r5);
    r14 = hook_or_fn_0x313cb0(-999, @"已暂停请求。");
    r15 = DYMsg(self, @selector(finish:value:error:), (*DYVal(v8))[0], 0, r14);
    if ((0 + 1) < r12) goto label_0x314fa0;
    r16 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x314f9c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x315004;
    return;

label_0x315004: ;

label_0x314f84: ;
label_0x314fa0: ;
label_0x314fac: ;
label_0x314fe8: ;
    return;
}

// [0x315008..0x315208]
- (void)accountChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(queue));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r4) goto label_0x3150d4;

label_0x315064: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x315074;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x315074: ;
    r6 = DYMsg(v8[0], @selector(account));
    r7 = DYMsg(v8[0], @selector(accountGeneration));
    r8 = hook_or_fn_0x211eb8(r6, r7);
    if ((r8 & 1)) goto label_0x3150c0;
    r9 = DYMsg(self, @selector(queue));
    r10 = DYMsg(r9, @selector(removeObject:), v8[0]);
    r11 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r4) goto label_0x315068;
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r12) goto label_0x315064;
    r13 = DYMsg(self, @selector(active));
    if (!r13) goto label_0x315124;
    r14 = DYMsg(r13, @selector(account));
    r15 = DYMsg(r13, @selector(accountGeneration));
    r16 = hook_or_fn_0x211eb8(r14, r15, &local_0x40, (v29 - 0xd8));
    if ((r16 & 1)) goto label_0x315124;
    r17 = DYMsg(self, @selector(cancelRequest:), r13);
    r18 = DYMsg(r1, @selector(addObject:), r13);
    r19 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r19) goto label_0x31518c;

label_0x315140: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x315150;
    r20 = DYCallSDK(objc_enumerationMutation, r1);
    r21 = hook_or_fn_0x313cb0(-999, @"账号已切换，已暂停请求。");
    r22 = DYMsg(self, @selector(finish:value:error:), (*DYVal(v8))[0], 0, r21);
    if ((0 + 1) < r19) goto label_0x315144;
    r23 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r23) goto label_0x315140;
    r24 = DYMsg(self, @selector(queue));
    r25 = DYMsg(r24, @selector(count));
    if (!r25) goto label_0x3151b0;
    goto label_0x3151ec;

label_0x3151b0: ;
    r26 = DYMsg(self, @selector(active));
    if (r26) goto label_0x3151ec;
    r27 = DYMsg(self, @selector(pumpTimer));
    r28 = DYMsg(r27, @selector(invalidate));
    r29 = DYMsg(self, @selector(setPumpTimer:), 0);
    if (stack_chk_guard != v8) goto label_0x315204;
    return;

label_0x315204: ;

label_0x315068: ;
label_0x3150c0: ;
label_0x3150d4: ;
label_0x315124: ;
label_0x315144: ;
label_0x315150: ;
label_0x31518c: ;
label_0x3151ec: ;
    return;
}

// [0x315208..0x31520c]
- (id)queue {
    return self->_queue;
}

// [0x31520c..0x315228]
- (void)setQueue:(id)queue {
    self->_queue = queue;
    return;
}

// [0x315228..0x31522c]
- (id)active {
    return self->_active;
}

// [0x31522c..0x315248]
- (void)setActive:(id)active {
    self->_active = active;
    return;
}

// [0x315248..0x31524c]
- (id)pumpTimer {
    return self->_pumpTimer;
}

// [0x31524c..0x315268]
- (void)setPumpTimer:(id)pumpTimer {
    self->_pumpTimer = pumpTimer;
    return;
}

// [0x315268..0x31526c]
- (double)lastStarted {
    return self->_lastStarted;
}

// [0x31526c..0x315270]
- (void)setLastStarted:(double)lastStarted {
    self->_lastStarted = lastStarted;
    return;
}


// [0x315848..0x3158ac]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88eb80 != -1) goto label_0x31589c;

label_0x315884: ;
    return g_data_0x88eb78;

label_0x31589c: ;
    r1 = DYCallSDK(dispatch_once, 0x88eb80, &local_0x8);
    goto label_0x315884;
    return (id)DYVal();
}

@end
