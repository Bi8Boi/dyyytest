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
    r1 = [(id)*(arg0 + 0x20) finished];
    if ((r1 & 1)) goto label_0x3152fc;
    r2 = [(id)*(arg0 + 0x28) cancelRequest:*(arg0 + 0x20)];
    r3 = hook_or_fn_0x313cb0(408, @"请求超时，稍后会自动重试。", *(arg0 + 0x20), arg3);
    r4 = [(id)*(arg0 + 0x28) finish:*(arg0 + 0x20) value:0 error:r3];

label_0x3152fc: ;
    return *(arg0 + 0x20);
}

// [0x315308..0x31537c]
DYVal hook_or_fn_0x315308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x30);
}

// [0x31537c..0x315400] // Refs: UIApplication
DYVal hook_or_fn_0x31537c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x3153a0;
    r1 = [(id)*(arg0 + 0x20) finished];
    if (!(r1 & 1)) goto label_0x3153a8;

label_0x3153a0: ;
    goto label_0x3153f0;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    if (!r3) goto label_0x3153c8;
    goto label_0x3153ec;

label_0x3153c8: ;
    r4 = [(id)*(arg0 + 0x20) account];
    r5 = [(id)*(arg0 + 0x20) accountGeneration];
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x30);
}

// [0x315474..0x3157cc] // Refs: NSArray, NSError, NSNull, NSNumber
DYVal hook_or_fn_0x315474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x40, local_0x80, local_0x90;
    DYVal stack_chk_guard, v19, v8;
    if (!*(arg0 + 0x30)) goto label_0x3157b4;
    r1 = [(id)*(arg0 + 0x30) finished];
    if ((r1 & 1)) goto label_0x3157b4;
    r2 = [NSError class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, v19, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3154c8;
    goto label_0x3154e4;

label_0x3154c8: ;
    r4 = [NSError class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r4);
    if (!(r5 & 1)) goto label_0x3154e0;
    goto label_0x3154e4;

label_0x3154e0: ;
    if (!(*arg0)) goto label_0x315534;
    r6 = [NSNull null];
    if ((*arg0) == r6) goto label_0x315520;
    r7 = [NSError class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*arg0), r7);
    if (!(r8 & 1)) goto label_0x315524;

label_0x315520: ;

label_0x315524: ;
    goto label_0x31553c;

label_0x315534: ;
    r9 = [NSError class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r9);
    if ((r10 & 1)) goto label_0x315568;
    r11 = [NSNull null];
    if (arg0[0x28] != r11) goto label_0x315570;
    r12 = hook_or_fn_0x312bd4(0, @"data");
    r13 = [NSArray arrayWithObjects:&local_0x80 count:2];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r14) goto label_0x315760;

label_0x3155ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x315600;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x315600: ;
    r16 = hook_or_fn_0x312ca0(v8[0], @[@"status_code", @"statusCode"]);
    r17 = [NSNumber class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17);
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
    r21 = [(id)r19 longLongValue];
    if (!r21) goto label_0x3156f8;
    r22 = [(id)r19 integerValue];
    r23 = hook_or_fn_0x312ca0(v8[0], @[@"status_msg", @"statusMsg"]);
    r24 = hook_or_fn_0x312d38(r23, @[@"status_msg", @"statusMsg"]);
    r25 = [(id)r24 length];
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
    r29 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r29) goto label_0x3155ec;

label_0x315760: ;
    if (@[@"status_code", @"statusCode"]) goto label_0x31578c;
    r30 = hook_or_fn_0x313cb0(502, @"请求返回了空数据。");

label_0x31578c: ;
    r31 = [(id)*(arg0 + 0x38) finish:*(arg0 + 0x30) value:0 error:r30];
    if ((*stack_chk_guard) != arg0) goto label_0x3157c8;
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
    r1 = [(id)*(arg0 + 0x30) finished];
    if ((r1 & 1)) goto label_0x315808;
    r2 = [(id)*(arg0 + 0x38) finish:*(arg0 + 0x30) value:arg3 error:v4];

label_0x315808: ;
    return *(arg0 + 0x30);
}

// [0x315814..0x315848]
DYVal hook_or_fn_0x315814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setPumpTimer:0];
    r2 = [(id)*(arg0 + 0x20) beginNext];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DY778RadarNetwork

@implementation DY778RadarNetwork

// [0x313df8..0x313ea4] // Keys: DY778.AccountScopeChanged
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super init];
    if (!r1) goto label_0x313e98;
    r2 = [NSMutableArray array];
    *(r1 + 0x8) = r2;
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 addObserver:r1 selector:@selector(cancelAll) name:(*UIApplicationWillResignActiveNotification) object:0];
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 addObserver:r1 selector:@selector(accountChanged) name:@"DY778.AccountScopeChanged" object:0];

label_0x313e98: ;
    return r1;
}

// [0x313ea4..0x313f24]
- (void)get:(id)get parameters:(id)parameters owner:(id)owner completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [DY778RadarRequest new];
    r2 = [(id)r1 setUrl:get];
    r3 = [(id)r1 setParams:parameters];
    r4 = [(id)r1 setOwner:owner];
    r5 = [(id)r1 setCompletion:completion];
    r6 = [self enqueue:r1];
    return;
}

// [0x313f24..0x313fa4]
- (void)perform:(id)perform owner:(id)owner start:(id /* block */)start completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [DY778RadarRequest new];
    r2 = [(id)r1 setUrl:perform];
    r3 = [(id)r1 setOwner:owner];
    r4 = [(id)r1 setStart:start];
    r5 = [(id)r1 setCompletion:completion];
    r6 = [self enqueue:r1];
    return;
}

// [0x313fa4..0x314018]
- (void)cancelRequest:(id)cancelRequest {
    DYVal r1, r2, r3, r4;
    r1 = [cancelRequest cancellation];
    r2 = [cancelRequest setCancellation:0];
    if (!r1) goto label_0x313fd8;
    (r1[0x10])(r1, _cmd, 0);
    return;

label_0x313fd8: ;
    r3 = [cancelRequest task];
    r4 = hook_or_fn_0x31301c(r3, @"cancel", NSArray0__struct);
    return;
}

// [0x314018..0x314144]
- (void)enqueue:(id)enqueue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [NSThread isMainThread];
    if ((r1 & 1)) goto label_0x314078;
    r2 = [NSAssertionHandler currentHandler];
    r3 = [(id)r2 handleFailureInMethod:_cmd object:self file:@"DY778RadarNetwork.m" lineNumber:56 description:@"Network broker is confined to main thread"];

label_0x314078: ;
    r4 = hook_or_fn_0x21179c();
    r5 = [enqueue setAccount:r4];
    r6 = hook_or_fn_0x211e74(r4, r4);
    r7 = [enqueue setAccountGeneration:r6];
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 applicationState];
    if (!r9) goto label_0x3140f8;

label_0x3140b8: ;
    r10 = [enqueue completion];
    r11 = hook_or_fn_0x313cb0(401, @"请保持抖音在前台，并先登录账号。");
    (r10[0x10])(r10, 0, r11);
    return;
    goto label_0x314138;

label_0x3140f8: ;
    r12 = [enqueue account];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x3140b8;
    r14 = [(id)r10 queue];
    r15 = [(id)r14 addObject:enqueue];
    r16 = [(id)r10 pump];

label_0x314138: ;
    return;
}

// [0x314144..0x3142f0]
- (void)pump {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = [self active];
    if (r1) goto label_0x314180;
    r2 = [self pumpTimer];
    if (!r2) goto label_0x314194;

label_0x314180: ;
    return;

label_0x314194: ;
    r3 = [self queue];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x3142d8;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 applicationState];
    if (!r6) goto label_0x3141e8;
    [self cancelAll];
    return;

label_0x3141e8: ;
    r7 = [self lastStarted];
    r8 = [NSProcessInfo processInfo];
    r9 = [(id)r8 systemUptime];
    *&local_0x28 = /* weak */ self;
    r10 = [NSTimer timerWithTimeInterval:0 repeats:&local_0x0 block:v4];
    r11 = [self setPumpTimer:r10];
    r12 = [self pumpTimer];
    r13 = [(id)r12 setTolerance:r10];
    r14 = [NSRunLoop mainRunLoop];
    r15 = [self pumpTimer];
    r16 = [(id)r14 addTimer:r15 forMode:(*NSRunLoopCommonModes)];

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
    r1 = [self active];
    if (!r1) goto label_0x314340;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x314890;
    return;

label_0x314340: ;
    r2 = [self queue];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x314788;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 applicationState];
    if (!r5) goto label_0x31439c;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x314890;
    [self cancelAll];
    return;

label_0x31439c: ;
    r6 = [self queue];
    r7 = [(id)r6 firstObject];
    r8 = [self queue];
    r9 = [(id)r8 removeObjectAtIndex:0];
    r10 = [self setActive:r7];
    r11 = [(id)r7 account];
    r12 = [(id)r7 accountGeneration];
    r13 = hook_or_fn_0x211eb8(r11, r12, r7);
    if (!(r13 & 1)) goto label_0x3145ac;
    r14 = [NSProcessInfo processInfo];
    r15 = [(id)r14 systemUptime];
    r16 = [self setLastStarted:r7];
    *(v29 - 0xb0) = /* weak */ self;
    *&local_0xb8 = /* weak */ r7;
    r17 = [NSTimer timerWithTimeInterval:0 repeats:&local_0x88 block:v4];
    r18 = [(id)r7 setDeadline:r17];
    r19 = [NSRunLoop mainRunLoop];
    r20 = [(id)r7 deadline];
    r21 = [(id)r19 addTimer:r20 forMode:(*NSRunLoopCommonModes)];
    r22 = [(id)r7 start];
    if (!r22) goto label_0x3145dc;
    r23 = [(id)r7 start];
    r24 = (r23[0x10])(r23, &local_0x58, &local_0x30, (*NSRunLoopCommonModes));
    r25 = [(id)r7 setCancellation:r24];
    r26 = [(id)r7 setStart:0];
    goto label_0x314768;

label_0x3145ac: ;
    r27 = hook_or_fn_0x313cb0(-999, @"账号已切换，请重新操作。");
    r28 = [(id)r23 finish:r7 value:0 error:r27];
    goto label_0x314784;

label_0x3145dc: ;
    r29 = [&local_0x0 copy];
    r30 = [(id)r7 url];
    r31 = [NSURL URLWithString:r30];
    r32 = [(id)r31 scheme];
    r33 = [(id)r32 isEqualToString:@"https"];
    if (!(r33 & 1)) goto label_0x314734;
    r34 = [(id)r31 host];
    r35 = [(id)r34 length];
    if ((r35 == 0)) goto label_0x314738;
    r36 = hook_or_fn_0x312f84(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", "@", "@@d@");
    if (!r36) goto label_0x314798;
    r37 = [(id)r7 url];
    r38 = [(id)r7 params];
    r39 = [NSArray arrayWithObjects:(v29 - 0x90) count:4];
    r40 = hook_or_fn_0x31301c(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:timeout:completion:", r39, 4);
    r41 = [(id)r7 setTask:r40];
    goto label_0x314814;

label_0x314738: ;
    r42 = hook_or_fn_0x313cb0(400, @"请求地址不完整，请重新打开页面。");
    r43 = [(id)r37 finish:r7 value:0 error:r42];
    if ((*stack_chk_guard) != v8) goto label_0x314890;
    return;

label_0x314798: ;
    r44 = hook_or_fn_0x312f84(r42, @"getWithURLString:params:completion:", "@", "@@@");
    if (!r44) goto label_0x314864;
    r45 = [(id)r7 url];
    r46 = [(id)r7 params];
    r47 = [r39[0xc48] arrayWithObjects:(v29 - 0xa8) count:3];
    r48 = hook_or_fn_0x31301c(r42, @"getWithURLString:params:completion:", r47, 3);
    r49 = [(id)r7 setTask:r48];
    r50 = [(id)r7 finished];
    if (!r50) goto label_0x314764;
    r51 = [(id)r7 task];
    r52 = hook_or_fn_0x31301c(r51, @"cancel", NSArray0__struct, 3);
    r53 = [(id)r7 setTask:0];
    goto label_0x314764;

label_0x314864: ;
    r54 = hook_or_fn_0x313cb0(503, @"当前抖音版本的网络入口不可用。");
    r55 = [(id)r51 finish:r7 value:0 error:r54];
    goto label_0x314760;

label_0x314890: ;
    goto label_0x314924;
    goto label_0x314924;
    goto label_0x314910;
    if (w1 != 1) goto label_0x3148a8;
    r56 = DY_SDK_CALL(objc_begin_catch, (&local_0x0 + 0x20));
    r57 = hook_or_fn_0x313cb0(502, @"抖音数据服务未能完成操作，请稍后重试。");
    (r29[0x10])(r29, 0, r57);
    return;
    r58 = DY_SDK_CALL(objc_end_catch, r56, 0, r57);
    goto label_0x314598;
    r59 = DY_SDK_CALL(objc_end_catch, r58, 0, r57);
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
    r1 = [finish finished];
    if ((r1 & 1)) goto label_0x314cc0;
    r2 = [finish setFinished:1];
    r3 = [finish deadline];
    r4 = [(id)r3 invalidate];
    r5 = [finish setDeadline:0];
    r6 = [finish setTask:0];
    r7 = UIApplication.sharedApplication;
    r8 = [(id)r7 applicationState];
    if (!r8) goto label_0x3149bc;
    goto label_0x3149e8;

label_0x3149bc: ;
    r9 = [finish account];
    r10 = [finish accountGeneration];
    r11 = hook_or_fn_0x211eb8(r9, r10);
    if ((r11 & 1)) goto label_0x314a10;
    r12 = hook_or_fn_0x313cb0(-999, @"已暂停请求。");

label_0x314a10: ;
    if (!r12) goto label_0x314c54;
    r13 = [(id)r12 userInfo];
    r14 = [(id)r13 mutableCopy];
    r15 = [(id)r12 localizedDescription];
    r16 = [(id)r12 domain];
    r17 = [(id)r16 isEqual:(*NSURLErrorDomain)];
    if (!r17) goto label_0x314aac;
    r18 = [(id)r12 code];
    if (r18 != -0x3e7) goto label_0x314a78;
    goto label_0x314aa4;
    r19 = [(id)r12 code];
    if (r19 != -0x3e9) goto label_0x314a90;
    goto label_0x314aa4;
    r20 = [(id)r12 code];
    if (r20 != -0x3f1) goto label_0x314aac;

label_0x314aac: ;
    r21 = [(id)r12 domain];
    r22 = [(id)r21 isEqual:@"DY778Radar"];
    if ((r22 & 1)) goto label_0x314b38;
    r23 = [(id)r14 setObject:r12 forKeyedSubscript:(*NSUnderlyingErrorKey)];
    r24 = [(id)r12 domain];
    r25 = [(id)r12 code];
    r26 = [NSString stringWithFormat:@"%@（%@ / %ld）"];
    r27 = [(id)r14 setObject:r26 forKeyedSubscript:(*NSLocalizedDescriptionKey)];
    r28 = [finish url];
    r29 = [(id)r28 hasPrefix:@"https://"];
    if (!r29) goto label_0x314bc8;
    r30 = [finish url];
    r31 = [NSURL URLWithString:r30];
    r32 = [(id)r31 path];
    goto label_0x314bdc;

label_0x314bc8: ;
    r33 = [finish url];

label_0x314bdc: ;
    r34 = [(id)r14 setObject:r33 forKeyedSubscript:@"DY778RadarEndpoint"];
    if (!r29) goto label_0x314bfc;
    r35 = [(id)r12 domain];
    r36 = [(id)r12 code];
    r37 = [NSError errorWithDomain:r35 code:r36 userInfo:r14];
    r38 = [finish setCancellation:0];
    r39 = [finish setStart:0];
    r40 = [finish completion];
    r41 = [finish setCompletion:0];
    r42 = [self active];
    if (r42 != finish) goto label_0x314ca4;
    r43 = [self setActive:0];

label_0x314ca4: ;
    if (!r40) goto label_0x314cb4;
    (r40[0x10])(r40, 0, r37);
    return;

label_0x314cb4: ;
    r44 = [self pump];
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
    r1 = [NSMutableArray array];
    r2 = [self queue];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x314da0;

label_0x314d34: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x314d44;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x314d44: ;
    r6 = [v8[0] owner];
    r7 = [(id)r6 isEqual:cancelOwner];
    if (!r7) goto label_0x314d88;
    r8 = [self queue];
    r9 = [(id)r8 removeObject:v8[0]];
    r10 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r4) goto label_0x314d38;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r11) goto label_0x314d34;
    r12 = [self active];
    r13 = [(id)r12 owner];
    r14 = [(id)r13 isEqual:cancelOwner];
    if (!r14) goto label_0x314e0c;
    r15 = [self active];
    r16 = [self cancelRequest:r15];
    r17 = [self active];
    r18 = [(id)r1 addObject:r17];
    r19 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r19) goto label_0x314e7c;

label_0x314e2c: ;
    if ((*v8) == (*v8)) goto label_0x314e3c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r21 = hook_or_fn_0x313cb0(-999, @"请求已取消。");
    r22 = [self finish:(*v8)[0] value:0 error:r21];
    if ((0 + 1) < r19) goto label_0x314e30;
    r23 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r23) goto label_0x314e2c;
    r24 = [self queue];
    r25 = [(id)r24 count];
    if (r25) goto label_0x314ebc;
    r26 = [self pumpTimer];
    r27 = [(id)r26 invalidate];
    r28 = [self setPumpTimer:0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x314ed4;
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
    r1 = [self pumpTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setPumpTimer:0];
    r4 = [self queue];
    r5 = [(id)r4 copy];
    r6 = [self queue];
    r7 = [(id)r6 removeAllObjects];
    r8 = [self active];
    r9 = [self cancelRequest:r8];
    if (!r8) goto label_0x314f84;
    r10 = hook_or_fn_0x313cb0(-999, @"已暂停请求。", r8);
    r11 = [self finish:r8 value:0 error:r10];
    r12 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r12) goto label_0x314fe8;

label_0x314f9c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x314fac;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r14 = hook_or_fn_0x313cb0(-999, @"已暂停请求。");
    r15 = [self finish:(*v8)[0] value:0 error:r14];
    if ((0 + 1) < r12) goto label_0x314fa0;
    r16 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r16) goto label_0x314f9c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x315004;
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
    r1 = [NSMutableArray array];
    r2 = [self queue];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r4) goto label_0x3150d4;

label_0x315064: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x315074;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x315074: ;
    r6 = [v8[0] account];
    r7 = [v8[0] accountGeneration];
    r8 = hook_or_fn_0x211eb8(r6, r7);
    if ((r8 & 1)) goto label_0x3150c0;
    r9 = [self queue];
    r10 = [(id)r9 removeObject:v8[0]];
    r11 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r4) goto label_0x315068;
    r12 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r12) goto label_0x315064;
    r13 = [self active];
    if (!r13) goto label_0x315124;
    r14 = [(id)r13 account];
    r15 = [(id)r13 accountGeneration];
    r16 = hook_or_fn_0x211eb8(r14, r15, &local_0x40, (v29 - 0xd8));
    if ((r16 & 1)) goto label_0x315124;
    r17 = [self cancelRequest:r13];
    r18 = [(id)r1 addObject:r13];
    r19 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r19) goto label_0x31518c;

label_0x315140: ;
    if ((*v8) == (*v8)) goto label_0x315150;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r21 = hook_or_fn_0x313cb0(-999, @"账号已切换，已暂停请求。");
    r22 = [self finish:(*v8)[0] value:0 error:r21];
    if ((0 + 1) < r19) goto label_0x315144;
    r23 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r23) goto label_0x315140;
    r24 = [self queue];
    r25 = [(id)r24 count];
    if (!r25) goto label_0x3151b0;
    goto label_0x3151ec;

label_0x3151b0: ;
    r26 = [self active];
    if (r26) goto label_0x3151ec;
    r27 = [self pumpTimer];
    r28 = [(id)r27 invalidate];
    r29 = [self setPumpTimer:0];
    if ((*stack_chk_guard) != v8) goto label_0x315204;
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

// [0x315270..0x315290]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88eb80, &local_0x8);
    goto label_0x315884;
    return (id)DYVal();
}

@end
