// ============================================================================
//  DIProSFManageVC.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProSFManageVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x883900 | Instance Size: 32 bytes
//  Members   : 3 ivars, 7 properties, 18 methods, 65 helper/hook funcs
//  Pref Keys : DYInsPro_LiveAutoLikeEnabled, DYInsPro_SFEvents_v1, DYInsPro_SFTargets_v1, DYInsPro_SpecialFollowAlerts, DYInsPro_SpecialFollowInterval
//  Class Refs: AWEIMUserDBManager, AWENetworkService, AWEUserLikesDataManager, DIProLiveLikeEngine, NSArray, NSCharacterSet, NSDate, NSDateFormatter (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1f1824..0x1f188c] // GlobalBlock struct @ 0x742128 | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x1f1824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r3 = DYMsg(r1, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, r2, __global_block_0x1f188c);
    return r1;
}

// [0x1f188c..0x1f18bc] // GlobalBlock struct @ 0x742148 | Refs: DIProLiveLikeEngine
DYVal __global_block_invoke_0x1f188c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DIProLiveLikeEngine"), @selector(shared));
    r2 = DYMsg(r1, @selector(stopSilent:reason:), 1, 0);
    return r1;
}

// [0x1f18bc..0x1f18f4] // GlobalBlock struct @ 0x742108
DYVal __global_block_invoke_0x1f18bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f18f4..0x1f1948] // Refs: DIProLiveLikeEngine, NSThread
DYVal hook_or_fn_0x1f18f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x1f192c;
    r2 = DYMsg(objc_getClass("DIProLiveLikeEngine"), @selector(shared));
    r3 = DYMsg(r2, @selector(stopSilent:reason:), 1, 0);

label_0x1f192c: ;
    if (!(*arg0[0x20])) goto label_0x1f193c;
    return ((*arg0[0x20]))(arg1, arg0[0x28]);

label_0x1f193c: ;
    return arg1;
}

// [0x1f1948..0x1f1980] // GlobalBlock struct @ 0x742448
DYVal __global_block_invoke_0x1f1948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1980..0x1f19d4]
DYVal hook_or_fn_0x1f1980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f19a4;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);

label_0x1f19a4: ;
    r1 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0);
    return arg1;
}

// [0x1f19d4..0x1f1b60] // Keys: DYInsPro_LiveAutoLikeEnabled | Refs: DIProLiveLikeEngine, NSUserDefaults
DYVal hook_or_fn_0x1f19d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v8;
    double d0 = 0.0, d1 = 0.0;
    if (!arg0) goto label_0x1f1b2c;
    if ((g_data_0x88be24 & 1)) goto label_0x1f1b2c;
    if (g_data_0x88be25 != 1) goto label_0x1f1a74;
    if (!(*DYVal(0x88dd58))) goto label_0x1f1a38;
    if ((*DYVal(arg1)) >= g_data_0x8920d8) goto label_0x1f1b2c;

label_0x1f1a38: ;
    (*DYVal(0x88dd58)) = /* weak */ arg0;
    g_data_0x892108 = arg1[0x30];
    g_data_0x88dd60 = arg2;

label_0x1f1a6c: ;
    goto label_0x1f1b2c;

label_0x1f1a74: ;
    r1 = hook_or_fn_0x3812a4();
    if (!r1) goto label_0x1f1b2c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_LiveAutoLikeEnabled");
    if (!r3) goto label_0x1f1b2c;
    r4 = DYCallSDK(CACurrentMediaTime, r2, @"DYInsPro_LiveAutoLikeEnabled");
    if ((d0 - d1) > 0.75) goto label_0x1f1b2c;
    if ((d0 - (d0 - d1)) <= 0.55) goto label_0x1f1b28;
    if ((d0 - (d0 - d1)) <= 0.04) goto label_0x1f1b28;
    g_data_0x88ddf0 = 0;
    g_data_0x88dde0 = d0;
    r5 = DYMsg(objc_getClass("DIProLiveLikeEngine"), @selector(shared));
    r6 = DYMsg(r5, @selector(timer));
    if (!r6) goto label_0x1f1b3c;
    r7 = DYMsg(r5, @selector(stopSilent:reason:), 1, 0);
    goto label_0x1f1b58;

label_0x1f1b28: ;
    *(v8 + 0xdf0) = d0;
    return arg0;
    r8 = DYMsg(r5, @selector(startWithStore:info:diggObj:), arg0, &local_0x0, arg2);

label_0x1f1b58: ;
    goto label_0x1f1a6c;

label_0x1f1b2c: ;
label_0x1f1b3c: ;
    return (DYVal)DYVal();
}

// [0x1f1b60..0x1f1b98] // GlobalBlock struct @ 0x742408
DYVal __global_block_invoke_0x1f1b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1b98..0x1f1c00]
DYVal hook_or_fn_0x1f1b98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f1bd0;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0, arg3);
    return arg1;

label_0x1f1bd0: ;
    return (DYVal)DYVal();
}

// [0x1f1c00..0x1f1c38] // GlobalBlock struct @ 0x7423c8
DYVal __global_block_invoke_0x1f1c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1c38..0x1f1cb0]
DYVal hook_or_fn_0x1f1c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f1c74;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x1f19d4(arg1, &local_0x8, arg2, arg3);
    return arg1;

label_0x1f1c74: ;
    return (DYVal)DYVal();
}

// [0x1f1cb0..0x1f1ce8] // GlobalBlock struct @ 0x742388
DYVal __global_block_invoke_0x1f1cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1ce8..0x1f1d60]
DYVal hook_or_fn_0x1f1ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f1d20;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);

label_0x1f1d20: ;
    if (!arg2) goto label_0x1f1d2c;
    goto label_0x1f1d30;

label_0x1f1d2c: ;
    r2 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0);
    return arg1;

label_0x1f1d30: ;
    return (DYVal)DYVal();
}

// [0x1f1d60..0x1f1d98] // GlobalBlock struct @ 0x742348
DYVal __global_block_invoke_0x1f1d60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1d98..0x1f1df4]
DYVal hook_or_fn_0x1f1d98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f1dd4;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0, arg3);
    return arg1;

label_0x1f1dd4: ;
    return (DYVal)DYVal();
}

// [0x1f1df4..0x1f1e2c] // GlobalBlock struct @ 0x742328
DYVal __global_block_invoke_0x1f1df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1e2c..0x1f1e98]
DYVal hook_or_fn_0x1f1e2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v4;
    if (!(*arg0[0x20])) goto label_0x1f1e74;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x1f19d4(arg1, &local_0x8, v4, arg3);
    return arg1;

label_0x1f1e74: ;
    return (DYVal)DYVal();
}

// [0x1f1e98..0x1f1ed0] // GlobalBlock struct @ 0x7422e8
DYVal __global_block_invoke_0x1f1e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1ed0..0x1f1f44]
DYVal hook_or_fn_0x1f1ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v4;
    if (!(*arg0[0x20])) goto label_0x1f1f0c;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);

label_0x1f1f0c: ;
    if (!v4) goto label_0x1f1f18;
    goto label_0x1f1f1c;

label_0x1f1f18: ;
    r1 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0);
    return arg1;

label_0x1f1f1c: ;
    return (DYVal)DYVal();
}

// [0x1f1f44..0x1f1f7c] // GlobalBlock struct @ 0x7422a8
DYVal __global_block_invoke_0x1f1f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f1f7c..0x1f1fcc]
DYVal hook_or_fn_0x1f1f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v30;
    if (!(*arg0[0x20])) goto label_0x1f1fac;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, v30);
    r2 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0, v30);
    return arg1;

label_0x1f1fac: ;
    return (DYVal)DYVal();
}

// [0x1f1fcc..0x1f2004] // GlobalBlock struct @ 0x742268
DYVal __global_block_invoke_0x1f1fcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f2004..0x1f2068]
DYVal hook_or_fn_0x1f2004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f2044;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);

label_0x1f2044: ;
    if (!arg3) goto label_0x1f205c;
    r2 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0);

label_0x1f205c: ;
    return arg1;
}

// [0x1f2068..0x1f20a0] // GlobalBlock struct @ 0x742228
DYVal __global_block_invoke_0x1f2068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f20a0..0x1f211c]
DYVal hook_or_fn_0x1f20a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v30;
    if (!(*arg0[0x20])) goto label_0x1f20e8;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, v30);

label_0x1f20e8: ;
    r2 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0);
    return arg1;
}

// [0x1f211c..0x1f2154] // GlobalBlock struct @ 0x7421e8
DYVal __global_block_invoke_0x1f211c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f2154..0x1f21d8] // Refs: NSValue
DYVal hook_or_fn_0x1f2154(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f219c;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("NSValue"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg3, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1f21b0;
    r4 = DYMsg(arg3, @selector(CGPointValue));
    goto label_0x1f21b4;

label_0x1f21b4: ;
    r5 = hook_or_fn_0x1f19d4(arg1, &local_0x8, arg3);
    return arg1;

label_0x1f219c: ;
label_0x1f21b0: ;
    return (DYVal)DYVal();
}

// [0x1f21d8..0x1f2210] // GlobalBlock struct @ 0x7421a8
DYVal __global_block_invoke_0x1f21d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f2210..0x1f22a0]
DYVal hook_or_fn_0x1f2210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!(*arg0[0x20])) goto label_0x1f2268;
    r1 = ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);

label_0x1f2268: ;
    if (!arg3) goto label_0x1f2288;
    r2 = hook_or_fn_0x1f19d4(arg1, &local_0x8, 0);

label_0x1f2288: ;
    return arg1;
}

// [0x1f22a0..0x1f22d8] // GlobalBlock struct @ 0x742168
DYVal __global_block_invoke_0x1f22a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f22d8..0x1f2360] // Refs: NSValue
DYVal hook_or_fn_0x1f22d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v4;
    if (!(*arg0[0x20])) goto label_0x1f2320;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, arg3);

label_0x1f2320: ;
    if (!arg3) goto label_0x1f2350;
    r1 = DYMsg(objc_getClass("NSValue"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, v4, r1);
    if (!(r2 & 1)) goto label_0x1f2338;
    r3 = DYMsg(v4, @selector(CGPointValue));
    goto label_0x1f233c;

label_0x1f233c: ;
    r4 = hook_or_fn_0x1f19d4(arg1, &local_0x8, v4);
    return arg1;

label_0x1f2338: ;
label_0x1f2350: ;
    return (DYVal)DYVal();
}

// [0x1f2360..0x1f2398] // GlobalBlock struct @ 0x7420e8
DYVal __global_block_invoke_0x1f2360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x0;
    return &local_0x0;
}

// [0x1f2398..0x1f25b8] // Keys: DYInsPro_LiveAutoLikeEnabled | Refs: DIProLiveLikeEngine, NSThread, NSUserDefaults, UITapGestureRecognizer
DYVal hook_or_fn_0x1f2398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x1f2460;
    if ((g_data_0x88be24 & 1)) goto label_0x1f2460;
    if ((g_data_0x88be25 & 1)) goto label_0x1f2460;
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, v30);
    if (!r2) goto label_0x1f2460;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsPro_LiveAutoLikeEnabled");
    if (!(r4 & 1)) goto label_0x1f245c;
    r5 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg2, r5, @"DYInsPro_LiveAutoLikeEnabled", v30);
    if (!(r6 & 1)) goto label_0x1f2460;
    r7 = DYMsg(arg2, @selector(numberOfTapsRequired));
    if (r7 != 2) goto label_0x1f2448;
    r8 = DYMsg(arg2, @selector(state));
    if (r8 != 3) goto label_0x1f2448;
    r9 = DYCallSDK(CACurrentMediaTime, r8, r5, @"DYInsPro_LiveAutoLikeEnabled", v30);
    if ((d0 - d1) <= 0.75) goto label_0x1f247c;
    if (!(*arg0[0x20])) goto label_0x1f2454;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, v30);
    goto label_0x1f246c;
    if (!(*arg0[0x20])) goto label_0x1f246c;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, v30);
    return arg1;

label_0x1f247c: ;
    r10 = DYMsg(objc_getClass("DIProLiveLikeEngine"), @selector(shared));
    r11 = DYMsg(r10, @selector(timer));
    if (!r11) goto label_0x1f24d0;
    r12 = DYCallSDK(CACurrentMediaTime, r10);
    g_data_0x88dde0 = d0;
    r13 = DYMsg(objc_getClass("DIProLiveLikeEngine"), @selector(shared));
    r14 = DYMsg(r13, @selector(stopSilent:reason:), 1, 0);

label_0x1f24d0: ;
    (*DYVal(0x88dd58)) = /* weak */ 0;
    g_data_0x88dd60 = 0;
    g_data_0x892108 = 0;
    g_data_0x88be25 = 1;
    if (!(*arg0[0x20])) goto label_0x1f2518;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2);

label_0x1f2518: ;
    g_data_0x88be25 = 0;
    if (r11) goto label_0x1f2588;
    if (!(*DYVal(0x88dd58))) goto label_0x1f2588;
    r15 = DYCallSDK(CACurrentMediaTime, (*DYVal(0x88dd58)));
    g_data_0x88dde0 = d0;
    r16 = DYMsg(objc_getClass("DIProLiveLikeEngine"), @selector(shared));
    r17 = DYMsg(r16, @selector(startWithStore:info:diggObj:), (*DYVal(0x88dd58)), &local_0x0, g_data_0x88dd60);

label_0x1f2588: ;
    (*DYVal(0x88dd58)) = /* weak */ 0;
    g_data_0x88dd60 = 0;
    goto label_0x1f2454;
    r18 = DYCallSDK(objc_begin_catch, g_data_0x88dd60, 0);
    g_data_0x88be25 = 0;
    r19 = DYCallSDK(objc_exception_rethrow, r18, 0);
    r20 = DYCallSDK(objc_end_catch, r19, 0);
    r21 = __Unwind_Resume(r19, 0);
    r22 = hook_or_fn_0x53d99c(r21, 0);

label_0x1f2448: ;
label_0x1f2454: ;
label_0x1f245c: ;
label_0x1f2460: ;
label_0x1f246c: ;
    return (DYVal)DYVal();
}

// [0x1f3c58..0x1f3cc8]
DYVal hook_or_fn_0x1f3c58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x1f3cc8(arg3, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(row));
    r3 = DYMsg(r1, @selector(count));
    if (r2 >= r3) goto label_0x1f3ca4;
    r4 = DYMsg(arg0[0x20], @selector(row));
    r5 = DYMsg(r1, @selector(removeObjectAtIndex:), r4);
    r6 = hook_or_fn_0x1f3d34(r1, arg1, r4, arg3);
    r7 = DYMsg(*(arg0 + 0x28), @selector(reloadDataList));
    return (arg3[0x10])(arg3, 1, r4, arg3);
    return r1;

label_0x1f3ca4: ;
    return (DYVal)DYVal();
}

// [0x1f3cc8..0x1f3d34] // Keys: DYInsPro_SFTargets_v1 | Refs: NSArray, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x1f3cc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsPro_SFTargets_v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsPro_SFTargets_v1", arg3);
    if (!(r4 & 1)) goto label_0x1f3d14;
    r5 = DYMsg(r2, @selector(mutableCopy));
    goto label_0x1f3d24;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    return r6;

label_0x1f3d14: ;
label_0x1f3d24: ;
    return (DYVal)DYVal();
}

// [0x1f3d34..0x1f3d84] // Keys: DYInsPro_SFTargets_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f3d34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((arg0 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg0)), @"DYInsPro_SFTargets_v1");
    return r1;
}

// [0x1f3d84..0x1f3da8]
DYVal hook_or_fn_0x1f3d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(reloadDataList));
    return *(arg0 + 0x20);
}

// [0x1f3da8..0x1f3e44]
DYVal hook_or_fn_0x1f3da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (g_data_0x88bad8 != 1) goto label_0x1f3de0;
    if (!arg1) goto label_0x1f3e38;
    return (arg1[0x10])(arg1, arg1, arg2, arg3);
    goto label_0x1f3e38;

label_0x1f3de0: ;
    r1 = hook_or_fn_0x1f3cc8();
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1f3e1c;
    g_data_0x88bad8 = 1;
    r3 = DYMsg(arg1, @selector(copy));
    r4 = hook_or_fn_0x1f3e44(r1, 0, arg0, r3);
    goto label_0x1f3e34;

label_0x1f3e1c: ;
    if (!arg0) goto label_0x1f3e2c;
    r5 = hook_or_fn_0x1f7510(@"特别关注名单为空，请先添加用户");

label_0x1f3e2c: ;
    if (!arg1) goto label_0x1f3e34;
    return (arg1[0x10])(arg1);

label_0x1f3e38: ;
    return arg1;

label_0x1f3e34: ;
    return (DYVal)DYVal();
}

// [0x1f3e44..0x1f4234] // Refs: AWENetworkService, AWEUserLikesDataManager, NSDictionary
DYVal hook_or_fn_0x1f3e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10, local_0x38, local_0x80, local_0xa0;
    DYVal stack_chk_guard, v1, v29, w1;
    r1 = DYMsg(arg0, @selector(count));
    if (arg1 >= r1) goto label_0x1f406c;
    r2 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), arg1);
    r3 = DYCallSDK(dispatch_time, 0, 0x2cb417800, arg1, arg3);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, &local_0x10, arg3);
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"uid");
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"secUid");
    r7 = DYMsg(r5, @selector(length));
    if (!r7) goto label_0x1f41c4;
    r8 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:", dispatch_main_q, @"secUid", arg3);
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x1f40bc;
    r9 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWENetworkService"), r8, @"secUid", arg3);
    if (!(r9 & 1)) goto label_0x1f40bc;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), (v29 - 0x90), 2);
    r11 = DYMsg(r10, @selector(mutableCopy));
    r12 = DYMsg(r6, @selector(length));
    if (!r12) goto label_0x1f3ff4;
    r13 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r6, @"sec_user_id");

label_0x1f3ff4: ;
    r14 = DYMsg((v29 - 0xc0), @selector(copy));
    r15 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r8, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");

label_0x1f4060: ;
    goto label_0x1f41d0;

label_0x1f406c: ;
    g_data_0x88bad8 = 0;
    if (!&local_0x38) goto label_0x1f4084;
    r16 = hook_or_fn_0x1f7510(@"特别关注动态检测完成");

label_0x1f4084: ;
    if (!arg3) goto label_0x1f4204;
    return (arg3[0x10])(arg3);
    goto label_0x1f4204;
    if (w1 != 1) goto label_0x1f4224;
    r17 = DYCallSDK(objc_begin_catch, arg3);
    r18 = DYCallSDK(objc_end_catch, r17);

label_0x1f40bc: ;
    r19 = DYCallSDK(NSSelectorFromString, @"initWithUserID:");
    r20 = DYCallSDK(NSSelectorFromString, @"refreshWithCompletion:");
    if (!DYCallSDK(NSClassFromString, @"AWEUserLikesDataManager")) goto label_0x1f41c4;
    r21 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserLikesDataManager"), @selector(instancesRespondToSelector:), r19);
    if (!r21) goto label_0x1f41c4;
    r22 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserLikesDataManager"), @selector(instancesRespondToSelector:), r20);
    if (!r22) goto label_0x1f41c4;
    r23 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWEUserLikesDataManager"), @selector(alloc)), r19, r5);
    if (!r23) goto label_0x1f41c4;
    r24 = DYMsg(&local_0xa0, @selector(copy));
    r25 = DYMsg(r23, r20, r24);
    goto label_0x1f4060;
    if (r20 != 1) goto label_0x1f4224;
    r26 = DYCallSDK(objc_begin_catch, r5, r20, r24);
    r27 = DYCallSDK(objc_end_catch, r26, r20, r24);
    goto label_0x1f41c4;
    if (r20 != 1) goto label_0x1f4224;
    r28 = DYCallSDK(objc_begin_catch, r23, r20, r24);
    r29 = DYCallSDK(objc_end_catch, r28, r20, r24);

label_0x1f41c4: ;
    if (!&local_0x38) goto label_0x1f41d0;
    return (DYVal(&local_0x38[0x10]))(&local_0x38);
    r30 = __Block_object_dispose(&local_0x80, 8);
    if (stack_chk_guard != &local_0x38[0x10]) goto label_0x1f421c;
    return arg0;

label_0x1f421c: ;
    r31 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x1f4230;
    r32 = __Unwind_Resume(r31, 8);

label_0x1f41d0: ;
label_0x1f4204: ;
label_0x1f4224: ;
label_0x1f4230: ;
    return (DYVal)DYVal();
}

// [0x1f4234..0x1f42c4]
DYVal hook_or_fn_0x1f4234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v0;
    if ((arg0[0x30][0x8][0x18] & 1)) goto label_0x1f42c0;
    *(arg0[0x30][0x8] + 0x18) = 1;
    r1 = DYCallSDK(dispatch_time, 0, 0x3b9aca00, arg2, arg3);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, &local_0x0, arg3);

label_0x1f42c0: ;
    return v0;
}

// [0x1f42c4..0x1f42c8]
DYVal hook_or_fn_0x1f42c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x1f42c8..0x1f46d4] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x1f42c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x60, local_0x88, local_0xc0;
    DYVal cond, stack_chk_guard, v2, v29, v30;
    if (arg2) goto label_0x1f4474;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1f4474;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"data", v30);
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"user");
    if (!r6) goto label_0x1f4358;
    goto label_0x1f4374;

label_0x1f4358: ;
    r7 = DYMsg(((cond != 0) ? DYVal(r3 ) : DYVal(0)), @selector(objectForKeyedSubscript:), @"user");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"user");
    if (!((cond != 0) ? DYVal(r7 ) : DYVal(0))) goto label_0x1f4468;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"nickname");
    r11 = hook_or_fn_0x1f4894(r10, r8, @"nickname");
    r12 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"sec_uid");
    r13 = hook_or_fn_0x1f4894(r12, r8, @"sec_uid");
    r14 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"aweme_count");
    if (!r14) goto label_0x1f44c8;
    r15 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"aweme_count");
    r16 = hook_or_fn_0x1f4d7c(r15, r8, @"aweme_count");
    goto label_0x1f44cc;
    r17 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x60, r16);
    if (stack_chk_guard != &hook_or_fn_0x1f4df0) goto label_0x1f46d0;
    return arg1;

label_0x1f44c8: ;

label_0x1f44cc: ;
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    r19 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"favoriting_count");
    if (!r19) goto label_0x1f453c;
    r20 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"favoriting_count");
    r21 = hook_or_fn_0x1f4d7c(r20, @"favoriting_count");
    goto label_0x1f4540;

label_0x1f453c: ;

label_0x1f4540: ;
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    r23 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"following_count");
    if (!r23) goto label_0x1f45b0;
    r24 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"following_count");
    r25 = hook_or_fn_0x1f4d7c(r24, @"following_count");
    goto label_0x1f45b4;

label_0x1f45b0: ;

label_0x1f45b4: ;
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    r27 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"signature");
    r28 = hook_or_fn_0x1f4894(r27, @"signature");
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), &local_0xc0, 6);
    if (!r23) goto label_0x1f4628;
    if (!r19) goto label_0x1f4644;
    if (!r14) goto label_0x1f4654;
    r30 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x88, (v29 - 0x90), &local_0xc0);
    goto label_0x1f44ac;

label_0x1f46d0: ;

label_0x1f4374: ;
label_0x1f4468: ;
label_0x1f4474: ;
label_0x1f44ac: ;
label_0x1f4628: ;
label_0x1f4644: ;
label_0x1f4654: ;
    return (DYVal)DYVal();
}

// [0x1f46d4..0x1f4838] // Refs: NSArray
DYVal hook_or_fn_0x1f46d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    if (arg2) goto label_0x1f47fc;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1f47fc;
    r3 = DYMsg(arg1, @selector(firstObject));
    r4 = hook_or_fn_0x1f4838(r3, @"itemID", arg2, v30);
    r5 = hook_or_fn_0x1f4894(r4, @"itemID", arg2, v30);
    r6 = hook_or_fn_0x1f4838(r3, @"descriptionString", arg2, v30);
    if (r6) goto label_0x1f4778;
    r7 = hook_or_fn_0x1f4838(r3, @"desc", arg2, v30);

label_0x1f4778: ;
    r8 = hook_or_fn_0x1f4894(r7);
    if (r6) goto label_0x1f4794;
    r9 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30);
    goto label_0x1f4824;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x1f4794: ;
label_0x1f47fc: ;
label_0x1f4824: ;
    return (DYVal)DYVal();
}

// [0x1f4838..0x1f4894]
DYVal hook_or_fn_0x1f4838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x1f487c;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1f487c;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1f4880;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x1f487c: ;
    return 0;

label_0x1f4880: ;
    return (DYVal)DYVal();
}

// [0x1f4894..0x1f4900] // Refs: NSString
DYVal hook_or_fn_0x1f4894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1f48c0;
    goto label_0x1f48f0;

label_0x1f48c0: ;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(stringValue));
    if (!(r3 & 1)) goto label_0x1f48e8;
    r4 = DYMsg(arg0, @selector(stringValue));
    goto label_0x1f48f0;

label_0x1f48e8: ;
    return @"";

label_0x1f48f0: ;
    return (DYVal)DYVal();
}

// [0x1f4900..0x1f4b10] // Refs: NSDate, NSNumber, NSString
DYVal hook_or_fn_0x1f4900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x8;
    DYVal v0, v2, v30;
    r1 = hook_or_fn_0x1f3cc8(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(indexOfObjectPassingTest:), &local_0x8);
    if (r2 == 9223372036854775807) goto label_0x1f4af4;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(r3, @selector(mutableCopy));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"lastTopLikeID");
    r6 = DYMsg(arg0[0x28], @selector(length));
    if (!r6) goto label_0x1f4a68;
    r7 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (!r7) goto label_0x1f4a68;
    r8 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(isEqualToString:), arg0[0x28]);
    if ((r8 & 1)) goto label_0x1f4a68;
    r9 = DYMsg(arg0[0x30], @selector(length));
    if (r9 <= 20) goto label_0x1f4a00;
    r10 = DYMsg(arg0[0x30], @selector(substringToIndex:), 20);
    r11 = DYMsg(r10, @selector(stringByAppendingString:), @"...");
    goto label_0x1f4a1c;

label_0x1f4a00: ;
    r12 = DYMsg(v0, @selector(length));
    if (!r12) goto label_0x1f4a10;
    goto label_0x1f4a18;

label_0x1f4a10: ;

label_0x1f4a1c: ;
    r13 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"nick");
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"新喜欢了：%@");
    r15 = hook_or_fn_0x1f4b54(arg0[0x20], r13, r14);
    r16 = DYMsg(arg0[0x28], @selector(length));
    if (!r16) goto label_0x1f4a80;
    r17 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), arg0[0x28], @"lastTopLikeID");

label_0x1f4a80: ;
    r18 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r19 = DYMsg(r18, @selector(timeIntervalSince1970));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    r21 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r20, @"lastCheckTS");
    r22 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"hasBaseline");
    r23 = DYMsg(r1, @selector(setObject:atIndexedSubscript:), r4, r2);
    r24 = hook_or_fn_0x1f3d34(r1, r4, r2);

label_0x1f4af4: ;
    if (!arg0[0x38]) goto label_0x1f4b00;
    return (arg0[0x38][0x10])(arg0[0x38]);
    return r1;

label_0x1f4a18: ;
label_0x1f4a68: ;
label_0x1f4b00: ;
    return (DYVal)DYVal();
}

// [0x1f4b10..0x1f4b20]
DYVal hook_or_fn_0x1f4b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1f4b1c;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x1f4b1c: ;
    return v0;
}

// [0x1f4b20..0x1f4b54]
DYVal hook_or_fn_0x1f4b20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    return r2;
}

// [0x1f4b54..0x1f4d10] // Keys: DYInsPro_SFEvents_v1, DYInsPro_SpecialFollowAlerts | Refs: NSDate, NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x1f4b54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18, local_0x38;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x1f4cf0;
    r2 = hook_or_fn_0x1f4d10(r1, arg1, arg2, v30);
    r3 = DYMsg(arg1, @selector(length));
    r4 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r5 = DYMsg(r4, @selector(timeIntervalSince1970));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), arg2);
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x18, 4);
    r8 = DYMsg(r2, @selector(insertObject:atIndex:), r7, 0);
    r9 = DYMsg(r2, @selector(count));
    if (r9 < 0xc9) goto label_0x1f4c58;
    r10 = DYMsg(r2, @selector(removeLastObject));
    goto label_0x1f4c40;

label_0x1f4c58: ;
    r11 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r12 = DYMsg(r11, @selector(setObject:forKey:), r2, @"DYInsPro_SFEvents_v1");
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(r13, @selector(boolForKey:), @"DYInsPro_SpecialFollowAlerts");
    if (!r14) goto label_0x1f4cec;
    r15 = DYMsg(arg1, @selector(length));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"特别关注 · %@：%@");
    r17 = hook_or_fn_0x1f7510(r16, @"特别关注 · %@：%@", @"DYInsPro_SFEvents_v1");
    if (stack_chk_guard != ((r15 == 0) ? DYVal(@"TA" ) : DYVal(arg1))) goto label_0x1f4d0c;
    return arg0;

label_0x1f4d0c: ;

label_0x1f4c40: ;
label_0x1f4cec: ;
label_0x1f4cf0: ;
    return (DYVal)DYVal();
}

// [0x1f4d10..0x1f4d7c] // Keys: DYInsPro_SFEvents_v1 | Refs: NSArray, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x1f4d10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsPro_SFEvents_v1");
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"DYInsPro_SFEvents_v1", arg3);
    if (!(r4 & 1)) goto label_0x1f4d5c;
    r5 = DYMsg(r2, @selector(mutableCopy));
    goto label_0x1f4d6c;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    return r6;

label_0x1f4d5c: ;
label_0x1f4d6c: ;
    return (DYVal)DYVal();
}

// [0x1f4d7c..0x1f4dbc]
DYVal hook_or_fn_0x1f4d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f4da8;
    r2 = DYMsg(arg0, @selector(longLongValue));
    goto label_0x1f4dac;

label_0x1f4da8: ;
    return 0;

label_0x1f4dac: ;
    return (DYVal)DYVal();
}

// [0x1f4dbc..0x1f4df0]
DYVal hook_or_fn_0x1f4dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x1f4e00(arg0[0x20], arg0[0x28], arg2, arg3);
    if (!arg0[0x30]) goto label_0x1f4de8;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x30][0x10], arg2, arg3);

label_0x1f4de8: ;
    return v0;
}

// [0x1f4df0..0x1f4e00]
DYVal hook_or_fn_0x1f4df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x1f4dfc;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x1f4dfc: ;
    return v0;
}

// [0x1f4e00..0x1f532c] // Refs: NSDate, NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x1f4e00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x48;
    DYVal v0, v10, v2, v30, w8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1f5310;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x1f5310;
    r4 = hook_or_fn_0x1f3cc8(r3, r2, v30, arg3);
    r5 = DYMsg(r4, @selector(indexOfObjectPassingTest:), &local_0x48);
    if (r5 == 9223372036854775807) goto label_0x1f5308;
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(mutableCopy));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"nick");
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"nick");
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x1f4f04;
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"nick");
    goto label_0x1f4f08;
    r12 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"awemeCount");
    r13 = DYMsg(r12, @selector(longLongValue));
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"awemeCount");
    r15 = DYMsg(r14, @selector(longLongValue));
    r16 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"favCount");
    r17 = DYMsg(r16, @selector(longLongValue));
    r18 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"favCount");
    r19 = DYMsg(r18, @selector(longLongValue));
    r20 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"followingCount");
    r21 = DYMsg(r20, @selector(longLongValue));
    r22 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"followingCount");
    r23 = DYMsg(r22, @selector(longLongValue));
    r24 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"signature");
    r25 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"signature");
    r26 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"hasBaseline");
    r27 = DYMsg(r26, @selector(boolValue));
    if (!r27) goto label_0x1f5194;
    if (((@"" >> 63) & 1)) goto label_0x1f506c;
    if (r25 <= 0) goto label_0x1f506c;
    goto label_0x1f509c;

label_0x1f506c: ;
    if (((v10 >= r13) ? DYVal(0 ) : DYVal(w8)) != 1) goto label_0x1f50b0;

label_0x1f509c: ;
    r28 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r29 = hook_or_fn_0x1f4b54(arg0, r11, r28);

label_0x1f50b0: ;
    if (((r19 >> 63) & 1)) goto label_0x1f50ec;
    if (((r17 >> 63) & 1)) goto label_0x1f50ec;
    if (((v10 >= r13) ? DYVal(0 ) : DYVal(w8)) <= 1) goto label_0x1f50ec;
    r30 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"新增 %lld 条喜欢作品（总计 %lld）");
    r31 = hook_or_fn_0x1f4b54(arg0, r11, r30);

label_0x1f50ec: ;
    if (((r23 >> 63) & 1)) goto label_0x1f5128;
    if (((r21 >> 63) & 1)) goto label_0x1f5128;
    if (r23 == r21) goto label_0x1f5128;
    r32 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"关注数变化 %lld → %lld");
    r33 = hook_or_fn_0x1f4b54(arg0, r11, r32);
    r34 = DYMsg(((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), @selector(length));
    if (!r34) goto label_0x1f5168;
    r35 = DYMsg(r11, @selector(length));
    if (!r35) goto label_0x1f5168;
    r36 = DYMsg(((r8 == 0) ? DYVal(@"" ) : DYVal(r8)), @selector(isEqualToString:), r11);
    if ((r36 & 1)) goto label_0x1f5168;
    r37 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"修改昵称：%@ → %@");
    r38 = hook_or_fn_0x1f4b54(arg0, r11, r37);
    r39 = DYMsg(((r24 == 0) ? DYVal(@"" ) : DYVal(r24)), @selector(length));
    if (!r39) goto label_0x1f5194;
    r40 = DYMsg(((r25 == 0) ? ((r24 == 0) ? DYVal(@"" ) : DYVal(r24)) : r25), @selector(length));
    if (!r40) goto label_0x1f5194;
    r41 = DYMsg(((r24 == 0) ? DYVal(@"" ) : DYVal(r24)), @selector(isEqualToString:), ((r25 == 0) ? ((r24 == 0) ? DYVal(@"" ) : DYVal(r24)) : r25));
    if ((r41 & 1)) goto label_0x1f5194;
    r42 = hook_or_fn_0x1f4b54(arg0, r11, @"更新了个人简介");

label_0x1f5194: ;
    r43 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r11, @"nick");
    r44 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUid");
    r45 = DYMsg(r44, @selector(length));
    if (!r45) goto label_0x1f51ec;
    r46 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUid");
    r47 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r46, @"secUid");

label_0x1f51ec: ;
    if (((r15 >> 63) & 1)) goto label_0x1f521c;
    r48 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r15);
    r49 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r48, @"awemeCount");

label_0x1f521c: ;
    if (((r19 >> 63) & 1)) goto label_0x1f5248;
    r50 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r19);
    r51 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r50, @"favCount");

label_0x1f5248: ;
    if (((r23 >> 63) & 1)) goto label_0x1f5274;
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r23);
    r53 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r52, @"followingCount");
    r54 = DYMsg(((r25 == 0) ? ((r24 == 0) ? DYVal(@"" ) : DYVal(r24)) : r25), @selector(length));
    if (!r54) goto label_0x1f528c;
    r55 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), ((r25 == 0) ? ((r24 == 0) ? DYVal(@"" ) : DYVal(r24)) : r25), @"signature");
    r56 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"hasBaseline");
    r57 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r58 = DYMsg(r57, @selector(timeIntervalSince1970));
    r59 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), kCFBooleanTrue);
    r60 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r59, @"lastCheckTS");
    r61 = DYMsg(r4, @selector(setObject:atIndexedSubscript:), r7, r5);
    r62 = hook_or_fn_0x1f3d34(r4, r7, r5);
    return arg0;

label_0x1f4f04: ;
label_0x1f4f08: ;
label_0x1f5128: ;
label_0x1f5168: ;
label_0x1f5274: ;
label_0x1f528c: ;
label_0x1f5308: ;
label_0x1f5310: ;
    return (DYVal)DYVal();
}

// [0x1f532c..0x1f5360]
DYVal hook_or_fn_0x1f532c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    return r2;
}

// [0x1f5360..0x1f5378]
DYVal hook_or_fn_0x1f5360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v9;
    return hook_or_fn_0x1f3e44(arg0[0x20], (v9 + 1), arg0[0x38], arg3);
}

// [0x1f5378..0x1f53e8] // Keys: DYInsPro_SpecialFollowInterval | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f5378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsPro_SpecialFollowInterval");
    if (!r2) goto label_0x1f53d4;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsPro_SpecialFollowInterval");
    goto label_0x1f53d8;

label_0x1f53d4: ;
    return 5;

label_0x1f53d8: ;
    return (DYVal)DYVal();
}

// [0x1f53e8..0x1f540c]
DYVal hook_or_fn_0x1f53e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(addUserDict:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x1f540c..0x1f5588] // Refs: NSCharacterSet, NSDictionary, NSString
DYVal hook_or_fn_0x1f540c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x40, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r5 = DYMsg(r3, @selector(stringByTrimmingCharactersInSet:), r4);
    r6 = DYMsg(r5, @selector(length));
    if (r6 < 4) goto label_0x1f5564;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"用户 %@");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x8, 7);
    r9 = DYMsg(*(arg0 + 0x28), @selector(addUserDict:), r8);
    goto label_0x1f5570;

label_0x1f5564: ;
    r10 = hook_or_fn_0x1f7510(@"请输入有效的数字 UID");
    if (stack_chk_guard != v8) goto label_0x1f5584;
    return r5;

label_0x1f5584: ;

label_0x1f5570: ;
    return (DYVal)DYVal();
}

// [0x1f5588..0x1f55b4] // GlobalBlock struct @ 0x7424c0
DYVal __global_block_invoke_0x1f5588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"或输入对方 UID（纯数字）");
    r2 = DYMsg(arg1, @selector(setKeyboardType:), 4);
    return arg1;
}

// [0x1f5694..0x1f5da8] // Refs: NSDictionary, NSMutableArray, NSNumber, NSString
DYVal hook_or_fn_0x1f5694(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x38, local_0x60, local_0x90, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v30;
    r1 = (g_data_0x88de08)(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x1f4838(arg0, @"user", arg2, v30);
    if (r2) goto label_0x1f56f0;
    r3 = hook_or_fn_0x1f4838(arg0, @"userModel", arg2, v30);
    if (!r3) goto label_0x1f582c;

label_0x1f56f0: ;
    r4 = hook_or_fn_0x1f4838(v0, @"userID");
    if (r4) goto label_0x1f5734;
    r5 = hook_or_fn_0x1f4838(v0, @"uid");

label_0x1f5734: ;
    r6 = hook_or_fn_0x1f4894(r5);
    if (r4) goto label_0x1f5750;
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x1f5b48;
    r8 = DYMsg(r6, @selector(isEqualToString:), @"0");
    if ((r8 & 1)) goto label_0x1f5b48;
    r9 = hook_or_fn_0x1f4838(v0, @"secUid", @"0");
    if (r9) goto label_0x1f57d0;
    r10 = hook_or_fn_0x1f4838(v0, @"secUserID", @"0");

label_0x1f57d0: ;
    r11 = hook_or_fn_0x1f4894(r10);
    if (r9) goto label_0x1f57ec;
    r12 = hook_or_fn_0x1f4838(v0, @"nickname");
    r13 = hook_or_fn_0x1f4894(r12, @"nickname");
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x1f5870;
    goto label_0x1f5894;

label_0x1f582c: ;
    r15 = hook_or_fn_0x1f4838(r12, @"dataController");
    r16 = hook_or_fn_0x1f4838(r15, @"user");
    if (!r16) goto label_0x1f5d74;
    goto label_0x1f5d94;
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"用户 %@");

label_0x1f5894: ;
    r18 = hook_or_fn_0x1f4838(r16, @"uniqueID");
    if (r18) goto label_0x1f58d0;
    r19 = hook_or_fn_0x1f4838(r16, @"shortID");

label_0x1f58d0: ;
    r20 = hook_or_fn_0x1f4894(r19);
    if (r18) goto label_0x1f58ec;
    r21 = hook_or_fn_0x1f4838(r16, @"awemeCount");
    r22 = hook_or_fn_0x1f4d7c(r21, @"awemeCount");
    r23 = hook_or_fn_0x1f4838(r16, @"favoritingCount");
    r24 = hook_or_fn_0x1f4d7c(r23, @"favoritingCount");
    r25 = hook_or_fn_0x1f4838(r16, @"followingCount");
    r26 = hook_or_fn_0x1f4d7c(r25, @"followingCount");
    r27 = hook_or_fn_0x1f4838(r16, @"signature");
    r28 = hook_or_fn_0x1f4894(r27, @"signature");
    r29 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r22);
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r24);
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r26);
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa0), &local_0xc0, 8);
    if (g_data_0x88ddf8) goto label_0x1f5a94;
    r33 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88ddf8 = r33;
    r34 = DYMsg(g_data_0x88ddf8, @selector(indexOfObjectPassingTest:), &local_0x38);
    if (r34 == 9223372036854775807) goto label_0x1f5adc;
    r35 = DYMsg(g_data_0x88ddf8, @selector(removeObjectAtIndex:), r34);

label_0x1f5adc: ;
    r36 = DYMsg(g_data_0x88ddf8, @selector(insertObject:atIndex:), r32, 0);

label_0x1f5afc: ;
    r37 = DYMsg(g_data_0x88ddf8, @selector(count));
    if (r37 < 26) goto label_0x1f5b18;
    r38 = DYMsg(g_data_0x88ddf8, @selector(removeLastObject));
    goto label_0x1f5afc;
    r39 = hook_or_fn_0x1f4838(r16, @"userID");
    if (r39) goto label_0x1f5b8c;
    r40 = hook_or_fn_0x1f4838(r16, @"uid");

label_0x1f5b8c: ;
    r41 = hook_or_fn_0x1f4894(r40);
    if (r39) goto label_0x1f5ba8;
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x1f5d5c;
    r43 = hook_or_fn_0x1f4838(r16, @"nickname");
    r44 = hook_or_fn_0x1f4894(r43, @"nickname");
    r45 = hook_or_fn_0x1f4838(r16, @"secUid");
    r46 = hook_or_fn_0x1f4894(r45, @"secUid");
    r47 = hook_or_fn_0x1f4838(r16, @"awemeCount");
    r48 = hook_or_fn_0x1f4d7c(r47, @"awemeCount");
    r49 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r48);
    r50 = hook_or_fn_0x1f4838(r16, @"favoritingCount", r48);
    r51 = hook_or_fn_0x1f4d7c(r50, @"favoritingCount", r48);
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r51);
    r53 = hook_or_fn_0x1f4838(r16, @"followingCount", r51);
    r54 = hook_or_fn_0x1f4d7c(r53, @"followingCount", r51);
    r55 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r54);
    r56 = hook_or_fn_0x1f4838(r16, @"signature", r54);
    r57 = hook_or_fn_0x1f4894(r56, @"signature", r54);
    r58 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x90, &local_0x60, 6);
    r59 = hook_or_fn_0x1f4e00(r41, r58, &local_0x90, &local_0x60);
    if (stack_chk_guard != @"nick") goto label_0x1f5da4;
    return r16;

label_0x1f5d74: ;
    r60 = hook_or_fn_0x1f4838(r50, @"userModel");
    if (r60) goto label_0x1f56f4;
    goto label_0x1f5d64;

label_0x1f5da4: ;

label_0x1f56f4: ;
label_0x1f5750: ;
label_0x1f57ec: ;
label_0x1f5870: ;
label_0x1f58ec: ;
label_0x1f5a94: ;
label_0x1f5b18: ;
label_0x1f5b48: ;
label_0x1f5ba8: ;
label_0x1f5d5c: ;
label_0x1f5d64: ;
label_0x1f5d94: ;
    return (DYVal)DYVal();
}

// [0x1f5da8..0x1f5ddc]
DYVal hook_or_fn_0x1f5da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    return r2;
}

// [0x1f5ddc..0x1f5de0] // GlobalBlock struct @ 0x742600
DYVal __global_block_invoke_0x1f5ddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1f5de0(arg0, arg1, arg2, arg3);
}

// [0x1f5de0..0x1f5df8]
DYVal hook_or_fn_0x1f5de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1f5df8, arg2, arg3);
}

// [0x1f5df8..0x1f5e68] // GlobalBlock struct @ 0x742680 | Refs: NSTimer
DYVal __global_block_invoke_0x1f5df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v4;
    r1 = DYMsg(g_data_0x88bad0, @selector(invalidate));
    g_data_0x88bad0 = 0;
    r2 = hook_or_fn_0x1f5e68(g_data_0x88bad0, arg1, arg2, arg3);
    if (!r2) goto label_0x1f5e60;
    r3 = hook_or_fn_0x1f5378(r2, arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, __global_block_0x1f5eac, v4);
    g_data_0x88bad0 = r4;
    return g_data_0x88bad0;

label_0x1f5e60: ;
    return v0;
}

#pragma mark - @implementation DIProSFManageVC

@implementation DIProSFManageVC

// [0x1f25b8..0x1f299c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal v3;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIProSFManageVC")), @selector(viewDidLoad));
    r2 = hook_or_fn_0x1f7a30(0xf6f6f6, 0xb0b0d);
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6, 0xb0b0d, r2);
    r8 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r9 = DYMsg(r8, @selector(setAutoresizingMask:), 2);
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, 0xb0b0d, 2);
    r13 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(64, 14, (0.0 + -128), 28));
    r14 = DYMsg(r13, @selector(setAutoresizingMask:), 2);
    r15 = DYMsg(r13, @selector(setTextAlignment:), 1);
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r17 = DYMsg(r13, @selector(setFont:), r16);
    r18 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, r16);
    r19 = DYMsg(r13, @selector(setTextColor:), r18);
    r20 = DYMsg(self, @selector(isEventsMode));
    r21 = DYMsg(r13, @selector(setText:), ((r20 != 0) ? DYVal(@"特别关注动态记录" ) : DYVal(@"特别关注监控名单")));
    r22 = DYMsg(r8, @selector(addSubview:), r13);
    r23 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(12, 12, 44, 28));
    r25 = DYMsg(r23, @selector(setTitle:forState:), @"关闭", 0);
    r26 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, @"关闭", 0);
    r27 = DYMsg(r23, @selector(setTitleColor:forState:), r26, 0);
    r28 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r26, 0);
    r29 = DYMsg(r23, @selector(titleLabel));
    r30 = DYMsg(r29, @selector(setFont:), r28);
    r31 = DYMsg(r23, @selector(addTarget:action:forControlEvents:), self, @selector(onClose), 64);
    r32 = DYMsg(r8, @selector(addSubview:), r23);
    r33 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r34 = DYMsg(self, @selector(view));
    r35 = DYMsg(r34, @selector(bounds));
    r36 = DYCallSDK(CGRectGetWidth, r35, 0xf5f5f7, 1, @selector(onClose));
    r37 = DYMsg(r33, @selector(setFrame:), CGRectMake((14.5 + -62), 12, 50, 28));
    r38 = DYMsg(r33, @selector(setAutoresizingMask:), 1);
    r39 = DYMsg(self, @selector(isEventsMode));
    r40 = DYMsg(r33, @selector(setTitle:forState:), ((r39 != 0) ? DYVal(@"清空" ) : DYVal(@"添加")), 0);
    r41 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, ((r39 != 0) ? DYVal(@"清空" ) : DYVal(@"添加")), 0);
    r42 = DYMsg(r33, @selector(setTitleColor:forState:), r41, 0);
    r43 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r41, 0);
    r44 = DYMsg(r33, @selector(titleLabel));
    r45 = DYMsg(r44, @selector(setFont:), r43);
    r46 = DYMsg(self, @selector(isEventsMode));
    r47 = DYMsg(r33, @selector(addTarget:action:forControlEvents:), self, (*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget))), 64);
    r48 = DYMsg(r8, @selector(addSubview:), r33);
    r49 = DYMsg(self, @selector(view));
    r50 = DYMsg(r49, @selector(addSubview:), r8);
    r51 = DYMsg(self, @selector(view));
    r52 = DYMsg(r51, @selector(bounds));
    r53 = DYCallSDK(CGRectGetWidth, r52, 0xf5f5f7, r8, (*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget))));
    r54 = DYMsg(self, @selector(view));
    r55 = DYMsg(r54, @selector(bounds));
    r56 = DYCallSDK(CGRectGetHeight, r55, 0xf5f5f7, r8, (*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget))));
    r57 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, (*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget))));
    self->_tableView = r57;
    r58 = DYMsg(self->_tableView, @selector(setAutoresizingMask:), 18);
    r59 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r60 = DYMsg(self->_tableView, @selector(setBackgroundColor:), r59);
    r61 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r62 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r63 = DYMsg(self, @selector(view));
    r64 = DYMsg(r63, @selector(addSubview:), self->_tableView);
    r65 = DYMsg(self, @selector(reloadDataList));
    return;
}

// [0x1f299c..0x1f29fc]
- (void)reloadDataList {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(isEventsMode));
    if (!r1) goto label_0x1f29c4;
    r2 = hook_or_fn_0x1f4d10(r1);
    goto label_0x1f29d0;

label_0x1f29c4: ;
    r3 = hook_or_fn_0x1f3cc8();
    r4 = DYMsg(self, @selector(setRows:), r3);
    r5 = DYMsg(self, @selector(tableView));
    r6 = DYMsg(r5, @selector(reloadData));
    return;

label_0x1f29d0: ;
    return;
}

// [0x1f29fc..0x1f2a00]
- (void)onClose {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

// [0x1f2a00..0x1f2a48] // Keys: DYInsPro_SFEvents_v1
- (void)onClearEvents {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), NSArray0__struct, @"DYInsPro_SFEvents_v1");
    DYMsg(self, @selector(reloadDataList));
    return;
}

// [0x1f2a48..0x1f31b8]
- (void)onAddTarget {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x270, local_0x50, local_0x80, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(g_data_0x88ddf8, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (!r3) goto label_0x1f2b28;

label_0x1f2ac4: ;

label_0x1f2ac8: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1f2ad8;
    r4 = DYCallSDK(objc_enumerationMutation, g_data_0x88ddf8);

label_0x1f2ad8: ;
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x1f2b0c;
    r7 = DYMsg(r2, @selector(containsObject:), r5);
    if ((r7 & 1)) goto label_0x1f2b0c;
    r8 = DYMsg(r2, @selector(addObject:), r5);
    r9 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r3) goto label_0x1f2ac8;
    r10 = DYMsg(g_data_0x88ddf8, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xf0), 16);
    if (r10) goto label_0x1f2ac4;
    if (!DYCallSDK(NSClassFromString, @"AWEIMUserDBManager")) goto label_0x1f2f34;
    r11 = DYMsg(@[@"sharedInstance", @"defaultManager", @"manager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x270, 16);
    if (!r11) goto label_0x1f2f34;

label_0x1f2b68: ;

label_0x1f2b6c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1f2b7c;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"sharedInstance", @"defaultManager", @"manager"]);

label_0x1f2b7c: ;
    r13 = DYCallSDK(NSSelectorFromString, v8[0]);
    r14 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEIMUserDBManager"), r13);
    if (!(r14 & 1)) goto label_0x1f2ba8;
    r15 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMUserDBManager"), r13, v2);
    if (r15) goto label_0x1f2bdc;
    if ((0 + 1) < r11) goto label_0x1f2b6c;
    goto label_0x1f2bc8;
    if (r13 != 1) goto label_0x1f31b4;
    r16 = DYCallSDK(objc_begin_catch, r15, r13);
    r17 = DYCallSDK(objc_end_catch, r16, r13);
    goto label_0x1f2ba8;
    r18 = DYMsg(@[@"sharedInstance", @"defaultManager", @"manager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x270, 16);
    if (r18) goto label_0x1f2b68;
    goto label_0x1f2f34;

label_0x1f2bdc: ;
    r19 = DYCallSDK(NSSelectorFromString, @"localContactList");
    r20 = DYCallSDK(objc_opt_respondsToSelector, v0, r19);
    if (!(r20 & 1)) goto label_0x1f2c24;
    r21 = DYMsg(v0, r19, v2);
    goto label_0x1f2c28;
    if (r19 != 1) goto label_0x1f31b4;
    r22 = DYCallSDK(objc_begin_catch, r21, r19);
    r23 = DYCallSDK(objc_end_catch, r22, r19);

label_0x1f2c24: ;

label_0x1f2c28: ;
    r24 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, 0, r24);
    if (!(r25 & 1)) goto label_0x1f2f2c;
    r26 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1f0, 16);
    if (!r26) goto label_0x1f2f28;

label_0x1f2c64: ;

label_0x1f2c68: ;
    if ((*DYVal(v8)) == (*DYVal(r26))) goto label_0x1f2c78;
    r27 = DYCallSDK(objc_enumerationMutation, 0);

label_0x1f2c78: ;
    r28 = hook_or_fn_0x1f4838(v8[0], @"uid");
    if (r28) goto label_0x1f2cbc;
    r29 = hook_or_fn_0x1f4838(v8[0], @"userID");

label_0x1f2cbc: ;
    r30 = hook_or_fn_0x1f4894();
    if (!(r28 == 0)) goto label_0x1f2cdc;
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x1f2ef4;
    r32 = DYMsg(r30, @selector(isEqualToString:), @"0");
    if ((r32 & 1)) goto label_0x1f2ef4;
    r33 = DYMsg(r2, @selector(containsObject:), r30);
    if ((r33 & 1)) goto label_0x1f2ef4;
    r34 = hook_or_fn_0x1f4838(v8[0], @"nickname", r30);
    if (r34) goto label_0x1f2d44;
    r35 = hook_or_fn_0x1f4838(v8[0], @"alias", r30);

label_0x1f2d44: ;
    r36 = hook_or_fn_0x1f4894();
    if (!(r34 == 0)) goto label_0x1f2d64;
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x1f2ef0;
    r38 = hook_or_fn_0x1f4838(v8[0], @"secUserID");
    if (r38) goto label_0x1f2db0;
    r39 = hook_or_fn_0x1f4838(v8[0], @"secUid");

label_0x1f2db0: ;
    r40 = hook_or_fn_0x1f4894();
    if (!(r38 == 0)) goto label_0x1f2dd0;
    r41 = hook_or_fn_0x1f4838(v8[0], @"customID");
    if (r41) goto label_0x1f2e14;
    r42 = hook_or_fn_0x1f4838(v8[0], @"shortID");

label_0x1f2e14: ;
    r43 = hook_or_fn_0x1f4894();
    if (!(r41 == 0)) goto label_0x1f2e34;
    r44 = DYMsg(r2, @selector(addObject:), r30);
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1b0, &local_0x170, 8);
    r46 = DYMsg(r1, @selector(addObject:), r45);
    r47 = DYMsg(r1, @selector(count));
    if (((r47 > 0x4f) & 1)) goto label_0x1f2f20;
    if ((0 + 1) < r26) goto label_0x1f2c68;
    r48 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1f0, 16);
    if (r48) goto label_0x1f2c64;
    goto label_0x1f2f28;
    r49 = DYMsg(r1, @selector(count));
    r50 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"添加特别关注", ((r49 == 0) ? DYVal(@"先打开对方主页一次即可自动识别，也可手动输入 UID" ) : DYVal(@"可直接从最近访问/好友中快速添加，或手动输入 UID")), 1);
    *(v29 - 0xf0) = /* weak */ self;
    r51 = DYMsg(r1, @selector(count));

label_0x1f2fb0: ;
    if (((r51 < 5) ? DYVal(r51 ) : DYVal(5)) == 0) goto label_0x1f30ac;
    r52 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r53 = DYMsg(r52, @selector(objectForKeyedSubscript:), @"nick");
    r54 = DYMsg(r52, @selector(objectForKeyedSubscript:), @"uid");
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (%@)");
    r56 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), r55, 0, &local_0x80);
    r57 = DYMsg(r50, @selector(addAction:), r56);
    goto label_0x1f2fb0;

label_0x1f30ac: ;
    r58 = DYMsg(r50, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x1f5588);
    r59 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"按 UID 添加", 0, &local_0x50);
    r60 = DYMsg(r50, @selector(addAction:), r59);
    r61 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r62 = DYMsg(r50, @selector(addAction:), r61);
    r63 = DYMsg(self, @selector(presentViewController:animated:completion:), r50, 1, 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1f3170;
    return;

label_0x1f3170: ;
    goto label_0x1f31a4;
    goto label_0x1f31a4;
    goto label_0x1f31a8;
    goto label_0x1f31a8;
    goto label_0x1f31a4;
    goto label_0x1f31a8;

label_0x1f31a4: ;
    goto label_0x1f31b4;
    r64 = __Unwind_Resume((v29 - 0xf0));

label_0x1f2b0c: ;
label_0x1f2b28: ;
label_0x1f2ba8: ;
label_0x1f2bc8: ;
label_0x1f2cdc: ;
label_0x1f2d64: ;
label_0x1f2dd0: ;
label_0x1f2e34: ;
label_0x1f2ef0: ;
label_0x1f2ef4: ;
label_0x1f2f20: ;
label_0x1f2f28: ;
label_0x1f2f2c: ;
label_0x1f2f34: ;
label_0x1f31a8: ;
label_0x1f31b4: ;
    return;
}

// [0x1f31b8..0x1f33a8]
- (void)addUserDict:(id)addUserDict {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(addUserDict, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1f338c;
    r3 = hook_or_fn_0x1f3cc8(r2, v30, @"uid");
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x1f3264;

label_0x1f321c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1f322c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"uid");
    r7 = DYMsg(r6, @selector(isEqualToString:), r1);
    if (r7) goto label_0x1f3374;
    if ((0 + 1) < r4) goto label_0x1f3220;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r8) goto label_0x1f321c;
    r9 = DYMsg(addUserDict, @selector(mutableCopy));
    r10 = DYMsg(addUserDict, @selector(objectForKeyedSubscript:), @"awemeCount");
    r11 = DYMsg(r10, @selector(longLongValue));
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), @"awemeCount");
    r13 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r12, @"hasBaseline");
    r14 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r15 = DYMsg(r14, @selector(timeIntervalSince1970));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r12);
    r17 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r16, @"lastCheckTS");
    r18 = DYMsg(r3, @selector(insertObject:atIndex:), r9, 0);
    r19 = hook_or_fn_0x1f3d34(r3, r9, 0);
    r20 = DYMsg(self, @selector(reloadDataList));
    r21 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"nick");
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已将「%@」加入特别关注");
    r23 = hook_or_fn_0x1f7510(r22, @"已将「%@」加入特别关注", 0);
    goto label_0x1f3384;

label_0x1f3374: ;
    r24 = hook_or_fn_0x1f7510(@"该用户已在特别关注名单中");
    if (stack_chk_guard != v8) goto label_0x1f33a4;
    return;

label_0x1f33a4: ;

label_0x1f3220: ;
label_0x1f322c: ;
label_0x1f3264: ;
label_0x1f3384: ;
label_0x1f338c: ;
    return;
}

// [0x1f33a8..0x1f33c4]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1;
    r1 = DYMsg(self, @selector(isEventsMode));
    return ((r1 != 0) ? 1 : (1 + 1));
}

// [0x1f33c4..0x1f3410]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(self, @selector(isEventsMode));
    if (numberOfRowsInSection) goto label_0x1f33e8;
    if (r1) goto label_0x1f33e8;
    goto label_0x1f3408;

label_0x1f33e8: ;
    r2 = DYMsg(self, @selector(rows));
    r3 = DYMsg(r2, @selector(count));

label_0x1f3408: ;
    return v0;
}

// [0x1f3410..0x1f39c8]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal v0;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"sf");
    if (r1) goto label_0x1f346c;
    r2 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"sf");
    r3 = hook_or_fn_0x1f7a30(16777215, 0x161618, 3, @"sf");
    r4 = DYMsg(r2, @selector(setBackgroundColor:), r3);
    r5 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, r3, @"sf");
    r6 = DYMsg(r2, @selector(textLabel));
    r7 = DYMsg(r6, @selector(setTextColor:), r5);
    r8 = hook_or_fn_0x1f7a30(0x767676, 0x8e8e93, r5, @"sf");
    r9 = DYMsg(r2, @selector(detailTextLabel));
    r10 = DYMsg(r9, @selector(setTextColor:), r8);
    r11 = DYMsg(r2, @selector(setAccessoryType:), 0);
    r12 = DYMsg(self, @selector(isEventsMode));
    if ((r12 & 1)) goto label_0x1f3500;
    r13 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r13) goto label_0x1f3880;

label_0x1f3500: ;
    r14 = DYMsg(self, @selector(rows));
    r15 = DYMsg(r14, @selector(count));
    if (!r15) goto label_0x1f35d4;
    r16 = DYMsg(self, @selector(rows));
    r17 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r18 = DYMsg(r16, @selector(objectAtIndexedSubscript:), r17);
    r19 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r20 = DYMsg(r19, @selector(setDateFormat:), @"MM-dd HH:mm");
    r21 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"lastCheckTS");
    r22 = DYMsg(r21, @selector(longLongValue));
    if (r22 <= 0) goto label_0x1f3638;
    r23 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"lastCheckTS");
    r24 = DYMsg(r23, @selector(doubleValue));
    r25 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), @"lastCheckTS");
    r26 = DYMsg(r19, @selector(stringFromDate:), r25);
    goto label_0x1f36a8;

label_0x1f35d4: ;
    r27 = DYMsg(v0, @selector(isEventsMode));
    r28 = DYMsg(r2, @selector(textLabel));
    r29 = DYMsg(r28, @selector(setText:), ((r27 != 0) ? DYVal(@"暂无动态变化记录" ) : DYVal(@"暂无监控用户")));
    r30 = DYMsg(self, @selector(isEventsMode));
    r31 = DYMsg(r2, @selector(detailTextLabel));
    r32 = DYMsg(r31, @selector(setText:), ((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")));
    goto label_0x1f3908;

label_0x1f3638: ;
    r33 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"ts");
    r34 = DYMsg(r33, @selector(longLongValue));
    if (r34 < 1) goto label_0x1f39bc;
    r35 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"ts");
    r36 = DYMsg(r35, @selector(doubleValue));
    r37 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), @"ts");
    r38 = DYMsg(r19, @selector(stringFromDate:), r37);
    r39 = DYMsg(self, @selector(isEventsMode));
    if (!r39) goto label_0x1f377c;
    r40 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"nick");
    r41 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"summary");
    r42 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r43 = DYMsg(r2, @selector(textLabel));
    r44 = DYMsg(r43, @selector(setText:), r42);
    r45 = DYMsg(r2, @selector(detailTextLabel));
    r46 = DYMsg(r45, @selector(setText:), r38);
    goto label_0x1f3994;
    r47 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"nick");
    if (r47) goto label_0x1f37b0;
    r48 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"uid");

label_0x1f37b0: ;
    r49 = DYMsg(r2, @selector(textLabel));
    r50 = DYMsg(r49, @selector(setText:), r48);
    if (r47) goto label_0x1f37d4;
    r51 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"awemeCount");
    r52 = DYMsg(r51, @selector(longLongValue));
    r53 = DYMsg(((r30 != 0) ? DYVal(@"检测到新作品、新喜欢或资料变化后将记录于此" ) : DYVal(@"打开对方主页一次，再点右上角「添加」即可导入")), @selector(objectForKeyedSubscript:), @"favCount");
    r54 = DYMsg(r53, @selector(longLongValue));
    if (((r52 >> 63) & 1)) goto label_0x1f3910;
    r55 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r52);
    r56 = DYMsg(r55, @selector(stringValue));
    if (((r54 >> 63) & 1)) goto label_0x1f391c;

label_0x1f3854: ;
    r57 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r54);
    r58 = DYMsg(r57, @selector(stringValue));
    goto label_0x1f3924;

label_0x1f3880: ;
    r59 = DYMsg(r2, @selector(textLabel));
    r60 = DYMsg(r59, @selector(setText:), @"立即检测一次全部特别关注");
    r61 = DYMsg(r52, @selector(rows));
    r62 = DYMsg(r61, @selector(count));
    r63 = hook_or_fn_0x1f5378(r62, @"立即检测一次全部特别关注");
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前监控 %lu 人 · 周期 %ld 分钟");
    r65 = DYMsg(r2, @selector(detailTextLabel));
    r66 = DYMsg(r65, @selector(setText:), r64);
    r67 = DYMsg(r2, @selector(setAccessoryType:), 1);
    goto label_0x1f39a8;

label_0x1f3910: ;
    if (!((r54 >> 63) & 1)) goto label_0x1f3854;

label_0x1f391c: ;

label_0x1f3924: ;
    r68 = DYMsg(r38, @selector(length));
    r69 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"作品 %@ · 喜欢 %@ · 上次检测 %@");
    r70 = DYMsg(r2, @selector(detailTextLabel));
    r71 = DYMsg(r70, @selector(setText:), r69);
    if (((r54 >> 63) & 1)) goto label_0x1f3988;

label_0x1f3988: ;
    if (((r65 >> 63) & 1)) goto label_0x1f3998;
    return r2;
    goto label_0x1f36ac;

label_0x1f346c: ;
label_0x1f36a8: ;
label_0x1f36ac: ;
label_0x1f377c: ;
label_0x1f37d4: ;
label_0x1f3908: ;
label_0x1f3994: ;
label_0x1f3998: ;
label_0x1f39a8: ;
label_0x1f39bc: ;
    return (id)DYVal();
}

// [0x1f39c8..0x1f3a5c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(isEventsMode));
    if ((r2 & 1)) goto label_0x1f3a38;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r3) goto label_0x1f3a38;
    *&local_0x28 = /* weak */ self;
    r4 = hook_or_fn_0x1f7510(@"正在检测特别关注动态...", self, didSelectRowAtIndexPath, 1);
    r5 = hook_or_fn_0x1f3da8(1, &local_0x0, didSelectRowAtIndexPath, 1);
    return;
    goto label_0x1f3a54;
    r6 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x0, didSelectRowAtIndexPath, 1);

label_0x1f3a38: ;
label_0x1f3a54: ;
    return;
}

// [0x1f3a5c..0x1f3ba8]
- (id)tableView:(id)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(id)trailingSwipeActionsConfigurationForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x38, local_0x40, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(isEventsMode));
    if ((r1 & 1)) goto label_0x1f3b5c;
    r2 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(section));
    if (!r2) goto label_0x1f3b5c;
    r3 = DYMsg(self, @selector(rows));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x1f3b5c;
    *&local_0x38 = /* weak */ self;
    r5 = DYMsg(objc_getClass("UIContextualAction"), @selector(contextualActionWithStyle:title:handler:), 1, @"移除", &local_0x8);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 1);
    r7 = DYMsg(objc_getClass("UISwipeActionsConfiguration"), @selector(configurationWithActions:), r6);
    goto label_0x1f3b60;

label_0x1f3b5c: ;
    if (stack_chk_guard != v8) goto label_0x1f3b88;
    return 0;

label_0x1f3b88: ;
    goto label_0x1f3b90;

label_0x1f3b90: ;
    goto label_0x1f3ba4;
    r8 = __Unwind_Resume(&local_0x38);

label_0x1f3b60: ;
label_0x1f3ba4: ;
    return (id)DYVal();
}

// [0x1f3ba8..0x1f3bb4]
- (BOOL)isEventsMode {
    return self->_isEventsMode;
}

// [0x1f3bb4..0x1f3bc0]
- (void)setIsEventsMode:(BOOL)isEventsMode {
    self->_isEventsMode = isEventsMode;
    return;
}

// [0x1f3bc0..0x1f3bcc]
- (id)tableView {
    return self->_tableView;
}

// [0x1f3bcc..0x1f3bf8]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1f3bf8..0x1f3c04]
- (id)rows {
    return self->_rows;
}

// [0x1f3c04..0x1f3c30]
- (void)setRows:(id)rows {
    self->_rows = rows;
    return;
}


@end
