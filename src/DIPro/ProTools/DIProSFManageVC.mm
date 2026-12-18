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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [NSOperationQueue mainQueue];
    r3 = [(id)r1 addObserverForName:(*UIApplicationWillResignActiveNotification) object:0 queue:r2 usingBlock:__global_block_0x1f188c];
    return r1;
}

// [0x1f188c..0x1f18bc] // GlobalBlock struct @ 0x742148 | Refs: DIProLiveLikeEngine
DYVal __global_block_invoke_0x1f188c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DIProLiveLikeEngine shared];
    r2 = [(id)r1 stopSilent:1 reason:0];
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x1f192c;
    r2 = [DIProLiveLikeEngine shared];
    r3 = [(id)r2 stopSilent:1 reason:0];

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
    if (!*0x88dd58) goto label_0x1f1a38;
    if ((*arg1) >= g_data_0x8920d8) goto label_0x1f1b2c;

label_0x1f1a38: ;
    *0x88dd58 = /* weak */ arg0;
    g_data_0x892108 = arg1[0x30];
    g_data_0x88dd60 = arg2;

label_0x1f1a6c: ;
    goto label_0x1f1b2c;

label_0x1f1a74: ;
    r1 = hook_or_fn_0x3812a4();
    if (!r1) goto label_0x1f1b2c;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsPro_LiveAutoLikeEnabled"];
    if (!r3) goto label_0x1f1b2c;
    r4 = DY_SDK_CALL(CACurrentMediaTime, r2, @"DYInsPro_LiveAutoLikeEnabled");
    if ((d0 - d1) > 0.75) goto label_0x1f1b2c;
    if ((d0 - (d0 - d1)) <= 0.55) goto label_0x1f1b28;
    if ((d0 - (d0 - d1)) <= 0.04) goto label_0x1f1b28;
    g_data_0x88ddf0 = 0;
    g_data_0x88dde0 = d0;
    r5 = [DIProLiveLikeEngine shared];
    r6 = [(id)r5 timer];
    if (!r6) goto label_0x1f1b3c;
    r7 = [(id)r5 stopSilent:1 reason:0];
    goto label_0x1f1b58;

label_0x1f1b28: ;
    *(v8 + 0xdf0) = d0;
    return arg0;
    r8 = [(id)r5 startWithStore:arg0 info:&local_0x0 diggObj:arg2];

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
    r2 = [NSValue class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1f21b0;
    r4 = [(id)arg3 CGPointValue];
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
    r1 = [NSValue class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, v4, r1);
    if (!(r2 & 1)) goto label_0x1f2338;
    r3 = [(id)v4 CGPointValue];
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x1f2460;
    if ((g_data_0x88be24 & 1)) goto label_0x1f2460;
    if ((g_data_0x88be25 & 1)) goto label_0x1f2460;
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, v30);
    if (!r2) goto label_0x1f2460;
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 boolForKey:@"DYInsPro_LiveAutoLikeEnabled"];
    if (!(r4 & 1)) goto label_0x1f245c;
    r5 = [UITapGestureRecognizer class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r5, @"DYInsPro_LiveAutoLikeEnabled", v30);
    if (!(r6 & 1)) goto label_0x1f2460;
    r7 = [(id)arg2 numberOfTapsRequired];
    if (r7 != 2) goto label_0x1f2448;
    r8 = [(id)arg2 state];
    if (r8 != 3) goto label_0x1f2448;
    r9 = DY_SDK_CALL(CACurrentMediaTime, r8, r5, @"DYInsPro_LiveAutoLikeEnabled", v30);
    if ((d0 - d1) <= 0.75) goto label_0x1f247c;
    if (!(*arg0[0x20])) goto label_0x1f2454;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, v30);
    goto label_0x1f246c;
    if (!(*arg0[0x20])) goto label_0x1f246c;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2, v30);
    return arg1;

label_0x1f247c: ;
    r10 = [DIProLiveLikeEngine shared];
    r11 = [(id)r10 timer];
    if (!r11) goto label_0x1f24d0;
    r12 = DY_SDK_CALL(CACurrentMediaTime, r10);
    g_data_0x88dde0 = d0;
    r13 = [DIProLiveLikeEngine shared];
    r14 = [(id)r13 stopSilent:1 reason:0];

label_0x1f24d0: ;
    *0x88dd58 = /* weak */ 0;
    g_data_0x88dd60 = 0;
    g_data_0x892108 = 0;
    g_data_0x88be25 = 1;
    if (!(*arg0[0x20])) goto label_0x1f2518;
    return ((*arg0[0x20]))(arg1, arg0[0x28], arg2);

label_0x1f2518: ;
    g_data_0x88be25 = 0;
    if (r11) goto label_0x1f2588;
    if (!*0x88dd58) goto label_0x1f2588;
    r15 = DY_SDK_CALL(CACurrentMediaTime, *0x88dd58);
    g_data_0x88dde0 = d0;
    r16 = [DIProLiveLikeEngine shared];
    r17 = [(id)r16 startWithStore:*0x88dd58 info:&local_0x0 diggObj:g_data_0x88dd60];

label_0x1f2588: ;
    *0x88dd58 = /* weak */ 0;
    g_data_0x88dd60 = 0;
    goto label_0x1f2454;
    r18 = DY_SDK_CALL(objc_begin_catch, g_data_0x88dd60, 0);
    g_data_0x88be25 = 0;
    r19 = DY_SDK_CALL(objc_exception_rethrow, r18, 0);
    r20 = DY_SDK_CALL(objc_end_catch, r19, 0);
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
    r2 = [arg0[0x20] row];
    r3 = [(id)r1 count];
    if (r2 >= r3) goto label_0x1f3ca4;
    r4 = [arg0[0x20] row];
    r5 = [(id)r1 removeObjectAtIndex:r4];
    r6 = hook_or_fn_0x1f3d34(r1, arg1, r4, arg3);
    r7 = [(id)*(arg0 + 0x28) reloadDataList];
    return (arg3[0x10])(arg3, 1, r4, arg3);
    return r1;

label_0x1f3ca4: ;
    return (DYVal)DYVal();
}

// [0x1f3cc8..0x1f3d34] // Keys: DYInsPro_SFTargets_v1 | Refs: NSArray, NSMutableArray, NSUserDefaults
DYVal hook_or_fn_0x1f3cc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsPro_SFTargets_v1"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsPro_SFTargets_v1", arg3);
    if (!(r4 & 1)) goto label_0x1f3d14;
    r5 = [(id)r2 mutableCopy];
    goto label_0x1f3d24;
    r6 = [NSMutableArray array];
    return r6;

label_0x1f3d14: ;
label_0x1f3d24: ;
    return (DYVal)DYVal();
}

// [0x1f3d34..0x1f3d84] // Keys: DYInsPro_SFTargets_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f3d34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setObject:((arg0 == 0) ? NSArray0__struct : arg0) forKey:@"DYInsPro_SFTargets_v1"];
    return r1;
}

// [0x1f3d84..0x1f3da8]
DYVal hook_or_fn_0x1f3d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) reloadDataList];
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
    r2 = [(id)r1 count];
    if (!r2) goto label_0x1f3e1c;
    g_data_0x88bad8 = 1;
    r3 = [(id)arg1 copy];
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
    r1 = [(id)arg0 count];
    if (arg1 >= r1) goto label_0x1f406c;
    r2 = [(id)arg0 objectAtIndexedSubscript:arg1];
    r3 = DY_SDK_CALL(dispatch_time, 0, 0x2cb417800, arg1, arg3);
    r4 = DY_SDK_CALL(dispatch_after, r3, dispatch_main_q, &local_0x10, arg3);
    r5 = [(id)r2 objectForKeyedSubscript:@"uid"];
    r6 = [(id)r2 objectForKeyedSubscript:@"secUid"];
    r7 = [(id)r5 length];
    if (!r7) goto label_0x1f41c4;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:", dispatch_main_q, @"secUid", arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x1f40bc;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r8, @"secUid", arg3);
    if (!(r9 & 1)) goto label_0x1f40bc;
    r10 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0x90) count:2];
    r11 = [(id)r10 mutableCopy];
    r12 = [(id)r6 length];
    if (!r12) goto label_0x1f3ff4;
    r13 = [(id)r11 setObject:r6 forKeyedSubscript:@"sec_user_id"];

label_0x1f3ff4: ;
    r14 = [(v29 - 0xc0) copy];
    r15 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r8, @"https://aweme.snssdk.com/aweme/v1/user/profile/other/");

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
    r17 = DY_SDK_CALL(objc_begin_catch, arg3);
    r18 = DY_SDK_CALL(objc_end_catch, r17);

label_0x1f40bc: ;
    r19 = DY_SDK_CALL(NSSelectorFromString, @"initWithUserID:");
    r20 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:");
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserLikesDataManager")) goto label_0x1f41c4;
    r21 = [DY_SDK_CALL(NSClassFromString, @"AWEUserLikesDataManager") instancesRespondToSelector:r19];
    if (!r21) goto label_0x1f41c4;
    r22 = [DY_SDK_CALL(NSClassFromString, @"AWEUserLikesDataManager") instancesRespondToSelector:r20];
    if (!r22) goto label_0x1f41c4;
    r23 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWEUserLikesDataManager") alloc], r19, r5);
    if (!r23) goto label_0x1f41c4;
    r24 = [&local_0xa0 copy];
    r25 = objc_msgSend(r23, r20, r24);
    goto label_0x1f4060;
    if (r20 != 1) goto label_0x1f4224;
    r26 = DY_SDK_CALL(objc_begin_catch, r5, r20, r24);
    r27 = DY_SDK_CALL(objc_end_catch, r26, r20, r24);
    goto label_0x1f41c4;
    if (r20 != 1) goto label_0x1f4224;
    r28 = DY_SDK_CALL(objc_begin_catch, r23, r20, r24);
    r29 = DY_SDK_CALL(objc_end_catch, r28, r20, r24);

label_0x1f41c4: ;
    if (!&local_0x38) goto label_0x1f41d0;
    return (&local_0x38[0x10])(&local_0x38);
    r30 = __Block_object_dispose(&local_0x80, 8);
    if ((*stack_chk_guard) != &local_0x38[0x10]) goto label_0x1f421c;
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
    r1 = DY_SDK_CALL(dispatch_time, 0, 0x3b9aca00, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_after, r1, dispatch_main_q, &local_0x0, arg3);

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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1f4474;
    r3 = [(id)arg1 objectForKeyedSubscript:@"data"];
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"data", v30);
    r6 = [(id)arg1 objectForKeyedSubscript:@"user"];
    if (!r6) goto label_0x1f4358;
    goto label_0x1f4374;

label_0x1f4358: ;
    r7 = [((cond != 0) ? r3 : 0) objectForKeyedSubscript:@"user"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"user");
    if (!((cond != 0) ? r7 : 0)) goto label_0x1f4468;
    r10 = [(id)r7 objectForKeyedSubscript:@"nickname"];
    r11 = hook_or_fn_0x1f4894(r10, r8, @"nickname");
    r12 = [(id)r7 objectForKeyedSubscript:@"sec_uid"];
    r13 = hook_or_fn_0x1f4894(r12, r8, @"sec_uid");
    r14 = [(id)r7 objectForKeyedSubscript:@"aweme_count"];
    if (!r14) goto label_0x1f44c8;
    r15 = [(id)r7 objectForKeyedSubscript:@"aweme_count"];
    r16 = hook_or_fn_0x1f4d7c(r15, r8, @"aweme_count");
    goto label_0x1f44cc;
    r17 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x60, r16);
    if ((*stack_chk_guard) != &hook_or_fn_0x1f4df0) goto label_0x1f46d0;
    return arg1;

label_0x1f44c8: ;

label_0x1f44cc: ;
    r18 = [NSNumber numberWithLongLong:v2];
    r19 = [(id)r7 objectForKeyedSubscript:@"favoriting_count"];
    if (!r19) goto label_0x1f453c;
    r20 = [(id)r7 objectForKeyedSubscript:@"favoriting_count"];
    r21 = hook_or_fn_0x1f4d7c(r20, @"favoriting_count");
    goto label_0x1f4540;

label_0x1f453c: ;

label_0x1f4540: ;
    r22 = [NSNumber numberWithLongLong:v2];
    r23 = [(id)r7 objectForKeyedSubscript:@"following_count"];
    if (!r23) goto label_0x1f45b0;
    r24 = [(id)r7 objectForKeyedSubscript:@"following_count"];
    r25 = hook_or_fn_0x1f4d7c(r24, @"following_count");
    goto label_0x1f45b4;

label_0x1f45b0: ;

label_0x1f45b4: ;
    r26 = [NSNumber numberWithLongLong:v2];
    r27 = [(id)r7 objectForKeyedSubscript:@"signature"];
    r28 = hook_or_fn_0x1f4894(r27, @"signature");
    r29 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:&local_0xc0 count:6];
    if (!r23) goto label_0x1f4628;
    if (!r19) goto label_0x1f4644;
    if (!r14) goto label_0x1f4654;
    r30 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x88, (v29 - 0x90), &local_0xc0);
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
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1f47fc;
    r3 = [(id)arg1 firstObject];
    r4 = hook_or_fn_0x1f4838(r3, @"itemID", arg2, v30);
    r5 = hook_or_fn_0x1f4894(r4, @"itemID", arg2, v30);
    r6 = hook_or_fn_0x1f4838(r3, @"descriptionString", arg2, v30);
    if (r6) goto label_0x1f4778;
    r7 = hook_or_fn_0x1f4838(r3, @"desc", arg2, v30);

label_0x1f4778: ;
    r8 = hook_or_fn_0x1f4894(r7);
    if (r6) goto label_0x1f4794;
    r9 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30);
    goto label_0x1f4824;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1f487c;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x1f4880;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

label_0x1f487c: ;
    return 0;

label_0x1f4880: ;
    return (DYVal)DYVal();
}

// [0x1f4894..0x1f4900] // Refs: NSString
DYVal hook_or_fn_0x1f4894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1f48c0;
    goto label_0x1f48f0;

label_0x1f48c0: ;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(stringValue));
    if (!(r3 & 1)) goto label_0x1f48e8;
    r4 = [(id)arg0 stringValue];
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
    r2 = [(id)r1 indexOfObjectPassingTest:&local_0x8];
    if (r2 == 9223372036854775807) goto label_0x1f4af4;
    r3 = [(id)r1 objectAtIndexedSubscript:r2];
    r4 = [(id)r3 mutableCopy];
    r5 = [(id)r4 objectForKeyedSubscript:@"lastTopLikeID"];
    r6 = [arg0[0x28] length];
    if (!r6) goto label_0x1f4a68;
    r7 = [((r5 == 0) ? @"" : r5) length];
    if (!r7) goto label_0x1f4a68;
    r8 = [((r5 == 0) ? @"" : r5) isEqualToString:arg0[0x28]];
    if ((r8 & 1)) goto label_0x1f4a68;
    r9 = [arg0[0x30] length];
    if (r9 ls 20) goto label_0x1f4a00;
    r10 = [arg0[0x30] substringToIndex:20];
    r11 = [(id)r10 stringByAppendingString:@"..."];
    goto label_0x1f4a1c;

label_0x1f4a00: ;
    r12 = [(id)v0 length];
    if (!r12) goto label_0x1f4a10;
    goto label_0x1f4a18;

label_0x1f4a10: ;

label_0x1f4a1c: ;
    r13 = [(id)r4 objectForKeyedSubscript:@"nick"];
    r14 = [NSString stringWithFormat:@"新喜欢了：%@"];
    r15 = hook_or_fn_0x1f4b54(arg0[0x20], r13, r14);
    r16 = [arg0[0x28] length];
    if (!r16) goto label_0x1f4a80;
    r17 = [(id)r4 setObject:arg0[0x28] forKeyedSubscript:@"lastTopLikeID"];

label_0x1f4a80: ;
    r18 = [NSDate date];
    r19 = [(id)r18 timeIntervalSince1970];
    r20 = [NSNumber numberWithLongLong:v2];
    r21 = [(id)r4 setObject:r20 forKeyedSubscript:@"lastCheckTS"];
    r22 = [(id)r4 setObject:kCFBooleanTrue forKeyedSubscript:@"hasBaseline"];
    r23 = [(id)r1 setObject:r4 atIndexedSubscript:r2];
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    return r2;
}

// [0x1f4b54..0x1f4d10] // Keys: DYInsPro_SFEvents_v1, DYInsPro_SpecialFollowAlerts | Refs: NSDate, NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x1f4b54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18, local_0x38;
    DYVal stack_chk_guard, v30;
    r1 = [(id)arg2 length];
    if (!r1) goto label_0x1f4cf0;
    r2 = hook_or_fn_0x1f4d10(r1, arg1, arg2, v30);
    r3 = [(id)arg1 length];
    r4 = [NSDate date];
    r5 = [(id)r4 timeIntervalSince1970];
    r6 = [NSNumber numberWithLongLong:arg2];
    r7 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x18 count:4];
    r8 = [(id)r2 insertObject:r7 atIndex:0];
    r9 = [(id)r2 count];
    if (r9 < 0xc9) goto label_0x1f4c58;
    r10 = [(id)r2 removeLastObject];
    goto label_0x1f4c40;

label_0x1f4c58: ;
    r11 = NSUserDefaults.standardUserDefaults;
    r12 = [(id)r11 setObject:r2 forKey:@"DYInsPro_SFEvents_v1"];
    r13 = NSUserDefaults.standardUserDefaults;
    r14 = [(id)r13 boolForKey:@"DYInsPro_SpecialFollowAlerts"];
    if (!r14) goto label_0x1f4cec;
    r15 = [(id)arg1 length];
    r16 = [NSString stringWithFormat:@"特别关注 · %@：%@"];
    r17 = hook_or_fn_0x1f7510(r16, @"特别关注 · %@：%@", @"DYInsPro_SFEvents_v1");
    if ((*stack_chk_guard) != ((r15 == 0) ? @"TA" : arg1)) goto label_0x1f4d0c;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsPro_SFEvents_v1"];
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"DYInsPro_SFEvents_v1", arg3);
    if (!(r4 & 1)) goto label_0x1f4d5c;
    r5 = [(id)r2 mutableCopy];
    goto label_0x1f4d6c;
    r6 = [NSMutableArray array];
    return r6;

label_0x1f4d5c: ;
label_0x1f4d6c: ;
    return (DYVal)DYVal();
}

// [0x1f4d7c..0x1f4dbc]
DYVal hook_or_fn_0x1f4d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f4da8;
    r2 = [(id)arg0 longLongValue];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1f5310;
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x1f5310;
    r4 = hook_or_fn_0x1f3cc8(r3, r2, v30, arg3);
    r5 = [(id)r4 indexOfObjectPassingTest:&local_0x48];
    if (r5 == 9223372036854775807) goto label_0x1f5308;
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [(id)r6 mutableCopy];
    r8 = [(id)r7 objectForKeyedSubscript:@"nick"];
    r9 = [(id)arg1 objectForKeyedSubscript:@"nick"];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x1f4f04;
    r11 = [(id)arg1 objectForKeyedSubscript:@"nick"];
    goto label_0x1f4f08;
    r12 = [(id)r7 objectForKeyedSubscript:@"awemeCount"];
    r13 = [(id)r12 longLongValue];
    r14 = [(id)arg1 objectForKeyedSubscript:@"awemeCount"];
    r15 = [(id)r14 longLongValue];
    r16 = [(id)r7 objectForKeyedSubscript:@"favCount"];
    r17 = [(id)r16 longLongValue];
    r18 = [(id)arg1 objectForKeyedSubscript:@"favCount"];
    r19 = [(id)r18 longLongValue];
    r20 = [(id)r7 objectForKeyedSubscript:@"followingCount"];
    r21 = [(id)r20 longLongValue];
    r22 = [(id)arg1 objectForKeyedSubscript:@"followingCount"];
    r23 = [(id)r22 longLongValue];
    r24 = [(id)r7 objectForKeyedSubscript:@"signature"];
    r25 = [(id)arg1 objectForKeyedSubscript:@"signature"];
    r26 = [(id)r7 objectForKeyedSubscript:@"hasBaseline"];
    r27 = [(id)r26 boolValue];
    if (!r27) goto label_0x1f5194;
    if (((@"" >> 63) & 1)) goto label_0x1f506c;
    if (r25 <= 0) goto label_0x1f506c;
    goto label_0x1f509c;

label_0x1f506c: ;
    if (((v10 >= r13) ? 0 : w8) != 1) goto label_0x1f50b0;

label_0x1f509c: ;
    r28 = [(id)v0 stringWithFormat:v2];
    r29 = hook_or_fn_0x1f4b54(arg0, r11, r28);

label_0x1f50b0: ;
    if (((r19 >> 63) & 1)) goto label_0x1f50ec;
    if (((r17 >> 63) & 1)) goto label_0x1f50ec;
    if (((v10 >= r13) ? 0 : w8) <= 1) goto label_0x1f50ec;
    r30 = [NSString stringWithFormat:@"新增 %lld 条喜欢作品（总计 %lld）"];
    r31 = hook_or_fn_0x1f4b54(arg0, r11, r30);

label_0x1f50ec: ;
    if (((r23 >> 63) & 1)) goto label_0x1f5128;
    if (((r21 >> 63) & 1)) goto label_0x1f5128;
    if (r23 == r21) goto label_0x1f5128;
    r32 = [NSString stringWithFormat:@"关注数变化 %lld → %lld"];
    r33 = hook_or_fn_0x1f4b54(arg0, r11, r32);
    r34 = [((r8 == 0) ? @"" : r8) length];
    if (!r34) goto label_0x1f5168;
    r35 = [(id)r11 length];
    if (!r35) goto label_0x1f5168;
    r36 = [((r8 == 0) ? @"" : r8) isEqualToString:r11];
    if ((r36 & 1)) goto label_0x1f5168;
    r37 = [NSString stringWithFormat:@"修改昵称：%@ → %@"];
    r38 = hook_or_fn_0x1f4b54(arg0, r11, r37);
    r39 = [((r24 == 0) ? @"" : r24) length];
    if (!r39) goto label_0x1f5194;
    r40 = [((r25 == 0) ? ((r24 == 0) ? @"" : r24) : r25) length];
    if (!r40) goto label_0x1f5194;
    r41 = [((r24 == 0) ? @"" : r24) isEqualToString:((r25 == 0) ? ((r24 == 0) ? @"" : r24) : r25)];
    if ((r41 & 1)) goto label_0x1f5194;
    r42 = hook_or_fn_0x1f4b54(arg0, r11, @"更新了个人简介");

label_0x1f5194: ;
    r43 = [(id)r7 setObject:r11 forKeyedSubscript:@"nick"];
    r44 = [(id)arg1 objectForKeyedSubscript:@"secUid"];
    r45 = [(id)r44 length];
    if (!r45) goto label_0x1f51ec;
    r46 = [(id)arg1 objectForKeyedSubscript:@"secUid"];
    r47 = [(id)r7 setObject:r46 forKeyedSubscript:@"secUid"];

label_0x1f51ec: ;
    if (((r15 >> 63) & 1)) goto label_0x1f521c;
    r48 = [NSNumber numberWithLongLong:r15];
    r49 = [(id)r7 setObject:r48 forKeyedSubscript:@"awemeCount"];

label_0x1f521c: ;
    if (((r19 >> 63) & 1)) goto label_0x1f5248;
    r50 = [NSNumber numberWithLongLong:r19];
    r51 = [(id)r7 setObject:r50 forKeyedSubscript:@"favCount"];

label_0x1f5248: ;
    if (((r23 >> 63) & 1)) goto label_0x1f5274;
    r52 = [NSNumber numberWithLongLong:r23];
    r53 = [(id)r7 setObject:r52 forKeyedSubscript:@"followingCount"];
    r54 = [((r25 == 0) ? ((r24 == 0) ? @"" : r24) : r25) length];
    if (!r54) goto label_0x1f528c;
    r55 = [(id)r7 setObject:((r25 == 0) ? ((r24 == 0) ? @"" : r24) : r25) forKeyedSubscript:@"signature"];
    r56 = [(id)r7 setObject:kCFBooleanTrue forKeyedSubscript:@"hasBaseline"];
    r57 = [NSDate date];
    r58 = [(id)r57 timeIntervalSince1970];
    r59 = [NSNumber numberWithLongLong:kCFBooleanTrue];
    r60 = [(id)r7 setObject:r59 forKeyedSubscript:@"lastCheckTS"];
    r61 = [(id)r4 setObject:r7 atIndexedSubscript:r5];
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsPro_SpecialFollowInterval"];
    if (!r2) goto label_0x1f53d4;
    r3 = [(id)r1 integerForKey:@"DYInsPro_SpecialFollowInterval"];
    goto label_0x1f53d8;

label_0x1f53d4: ;
    return 5;

label_0x1f53d8: ;
    return (DYVal)DYVal();
}

// [0x1f53e8..0x1f540c]
DYVal hook_or_fn_0x1f53e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) addUserDict:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x1f540c..0x1f5588] // Refs: NSCharacterSet, NSDictionary, NSString
DYVal hook_or_fn_0x1f540c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x40, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    r6 = [(id)r5 length];
    if (r6 < 4) goto label_0x1f5564;
    r7 = [NSString stringWithFormat:@"用户 %@"];
    r8 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x8 count:7];
    r9 = [(id)*(arg0 + 0x28) addUserDict:r8];
    goto label_0x1f5570;

label_0x1f5564: ;
    r10 = hook_or_fn_0x1f7510(@"请输入有效的数字 UID");
    if ((*stack_chk_guard) != v8) goto label_0x1f5584;
    return r5;

label_0x1f5584: ;

label_0x1f5570: ;
    return (DYVal)DYVal();
}

// [0x1f5588..0x1f55b4] // GlobalBlock struct @ 0x7424c0
DYVal __global_block_invoke_0x1f5588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg1 setPlaceholder:@"或输入对方 UID（纯数字）"];
    r2 = [(id)arg1 setKeyboardType:4];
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
    r7 = [(id)r6 length];
    if (!r7) goto label_0x1f5b48;
    r8 = [(id)r6 isEqualToString:@"0"];
    if ((r8 & 1)) goto label_0x1f5b48;
    r9 = hook_or_fn_0x1f4838(v0, @"secUid", @"0");
    if (r9) goto label_0x1f57d0;
    r10 = hook_or_fn_0x1f4838(v0, @"secUserID", @"0");

label_0x1f57d0: ;
    r11 = hook_or_fn_0x1f4894(r10);
    if (r9) goto label_0x1f57ec;
    r12 = hook_or_fn_0x1f4838(v0, @"nickname");
    r13 = hook_or_fn_0x1f4894(r12, @"nickname");
    r14 = [(id)r13 length];
    if (!r14) goto label_0x1f5870;
    goto label_0x1f5894;

label_0x1f582c: ;
    r15 = hook_or_fn_0x1f4838(r12, @"dataController");
    r16 = hook_or_fn_0x1f4838(r15, @"user");
    if (!r16) goto label_0x1f5d74;
    goto label_0x1f5d94;
    r17 = [NSString stringWithFormat:@"用户 %@"];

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
    r29 = [NSNumber numberWithLongLong:r22];
    r30 = [NSNumber numberWithLongLong:r24];
    r31 = [NSNumber numberWithLongLong:r26];
    r32 = [NSDictionary dictionaryWithObjects:(v29 - 0xa0) forKeys:&local_0xc0 count:8];
    if (g_data_0x88ddf8) goto label_0x1f5a94;
    r33 = [NSMutableArray array];
    g_data_0x88ddf8 = r33;
    r34 = [(id)g_data_0x88ddf8 indexOfObjectPassingTest:&local_0x38];
    if (r34 == 9223372036854775807) goto label_0x1f5adc;
    r35 = [(id)g_data_0x88ddf8 removeObjectAtIndex:r34];

label_0x1f5adc: ;
    r36 = [(id)g_data_0x88ddf8 insertObject:r32 atIndex:0];

label_0x1f5afc: ;
    r37 = [(id)g_data_0x88ddf8 count];
    if (r37 < 26) goto label_0x1f5b18;
    r38 = [(id)g_data_0x88ddf8 removeLastObject];
    goto label_0x1f5afc;
    r39 = hook_or_fn_0x1f4838(r16, @"userID");
    if (r39) goto label_0x1f5b8c;
    r40 = hook_or_fn_0x1f4838(r16, @"uid");

label_0x1f5b8c: ;
    r41 = hook_or_fn_0x1f4894(r40);
    if (r39) goto label_0x1f5ba8;
    r42 = [(id)r41 length];
    if (!r42) goto label_0x1f5d5c;
    r43 = hook_or_fn_0x1f4838(r16, @"nickname");
    r44 = hook_or_fn_0x1f4894(r43, @"nickname");
    r45 = hook_or_fn_0x1f4838(r16, @"secUid");
    r46 = hook_or_fn_0x1f4894(r45, @"secUid");
    r47 = hook_or_fn_0x1f4838(r16, @"awemeCount");
    r48 = hook_or_fn_0x1f4d7c(r47, @"awemeCount");
    r49 = [NSNumber numberWithLongLong:r48];
    r50 = hook_or_fn_0x1f4838(r16, @"favoritingCount", r48);
    r51 = hook_or_fn_0x1f4d7c(r50, @"favoritingCount", r48);
    r52 = [NSNumber numberWithLongLong:r51];
    r53 = hook_or_fn_0x1f4838(r16, @"followingCount", r51);
    r54 = hook_or_fn_0x1f4d7c(r53, @"followingCount", r51);
    r55 = [NSNumber numberWithLongLong:r54];
    r56 = hook_or_fn_0x1f4838(r16, @"signature", r54);
    r57 = hook_or_fn_0x1f4894(r56, @"signature", r54);
    r58 = [NSDictionary dictionaryWithObjects:&local_0x90 forKeys:&local_0x60 count:6];
    r59 = hook_or_fn_0x1f4e00(r41, r58, &local_0x90, &local_0x60);
    if ((*stack_chk_guard) != @"nick") goto label_0x1f5da4;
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    return r2;
}

// [0x1f5ddc..0x1f5de0] // GlobalBlock struct @ 0x742600
DYVal __global_block_invoke_0x1f5ddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1f5de0(arg0, arg1, arg2, arg3);
}

// [0x1f5de0..0x1f5df8]
DYVal hook_or_fn_0x1f5de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x1f5df8, arg2, arg3);
}

// [0x1f5df8..0x1f5e68] // GlobalBlock struct @ 0x742680 | Refs: NSTimer
DYVal __global_block_invoke_0x1f5df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v4;
    r1 = [(id)g_data_0x88bad0 invalidate];
    g_data_0x88bad0 = 0;
    r2 = hook_or_fn_0x1f5e68(g_data_0x88bad0, arg1, arg2, arg3);
    if (!r2) goto label_0x1f5e60;
    r3 = hook_or_fn_0x1f5378(r2, arg1, arg2, arg3);
    r4 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:__global_block_0x1f5eac block:v4];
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
    r1 = [super viewDidLoad];
    r2 = hook_or_fn_0x1f7a30(0xf6f6f6, 0xb0b0d);
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, 0xb0b0d, r2);
    r8 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r9 = [(id)r8 setAutoresizingMask:2];
    r10 = [self view];
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, 0xb0b0d, 2);
    r13 = [[UILabel alloc] initWithFrame:CGRectMake(64, 14, (0.0 + -128), 28)];
    r14 = [(id)r13 setAutoresizingMask:2];
    r15 = [(id)r13 setTextAlignment:1];
    r16 = [UIFont systemFontOfSize:1 weight:v3];
    r17 = [(id)r13 setFont:r16];
    r18 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, r16);
    r19 = [(id)r13 setTextColor:r18];
    r20 = [self isEventsMode];
    r21 = [(id)r13 setText:((r20 != 0) ? @"特别关注动态记录" : @"特别关注监控名单")];
    r22 = [(id)r8 addSubview:r13];
    r23 = [UIButton buttonWithType:1];
    r24 = [(id)r23 setFrame:CGRectMake(12, 12, 44, 28)];
    r25 = [(id)r23 setTitle:@"关闭" forState:0];
    r26 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, @"关闭", 0);
    r27 = [(id)r23 setTitleColor:r26 forState:0];
    r28 = [UIFont systemFontOfSize:r26 weight:0];
    r29 = [(id)r23 titleLabel];
    r30 = [(id)r29 setFont:r28];
    r31 = [(id)r23 addTarget:self action:@selector(onClose) forControlEvents:64];
    r32 = [(id)r8 addSubview:r23];
    r33 = [UIButton buttonWithType:1];
    r34 = [self view];
    r35 = [(id)r34 bounds];
    r36 = DY_SDK_CALL(CGRectGetWidth, r35, 0xf5f5f7, 1, @selector(onClose));
    r37 = [(id)r33 setFrame:CGRectMake((14.5 + -62), 12, 50, 28)];
    r38 = [(id)r33 setAutoresizingMask:1];
    r39 = [self isEventsMode];
    r40 = [(id)r33 setTitle:((r39 != 0) ? @"清空" : @"添加") forState:0];
    r41 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, ((r39 != 0) ? @"清空" : @"添加"), 0);
    r42 = [(id)r33 setTitleColor:r41 forState:0];
    r43 = [UIFont systemFontOfSize:r41 weight:0];
    r44 = [(id)r33 titleLabel];
    r45 = [(id)r44 setFont:r43];
    r46 = [self isEventsMode];
    r47 = [(id)r33 addTarget:self action:(*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget))) forControlEvents:64];
    r48 = [(id)r8 addSubview:r33];
    r49 = [self view];
    r50 = [(id)r49 addSubview:r8];
    r51 = [self view];
    r52 = [(id)r51 bounds];
    r53 = DY_SDK_CALL(CGRectGetWidth, r52, 0xf5f5f7, r8, (*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget))));
    r54 = [self view];
    r55 = [(id)r54 bounds];
    r56 = DY_SDK_CALL(CGRectGetHeight, r55, 0xf5f5f7, r8, (*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget))));
    r57 = [[UITableView alloc] initWithFrame:2 style:(*((r46 != 0) ? @selector(onClearEvents) : @selector(onAddTarget)))];
    self->_tableView = r57;
    r58 = [self->_tableView setAutoresizingMask:18];
    r59 = [UIColor clearColor];
    r60 = [self->_tableView setBackgroundColor:r59];
    r61 = [self->_tableView setDataSource:self];
    r62 = [self->_tableView setDelegate:self];
    r63 = [self view];
    r64 = [(id)r63 addSubview:self->_tableView];
    r65 = [self reloadDataList];
    return;
}

// [0x1f299c..0x1f29fc]
- (void)reloadDataList {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self isEventsMode];
    if (!r1) goto label_0x1f29c4;
    r2 = hook_or_fn_0x1f4d10(r1);
    goto label_0x1f29d0;

label_0x1f29c4: ;
    r3 = hook_or_fn_0x1f3cc8();
    r4 = [self setRows:r3];
    r5 = [self tableView];
    r6 = [(id)r5 reloadData];
    return;

label_0x1f29d0: ;
    return;
}

// [0x1f29fc..0x1f2a00]
- (void)onClose {
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x1f2a00..0x1f2a48] // Keys: DYInsPro_SFEvents_v1
- (void)onClearEvents {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setObject:NSArray0__struct forKey:@"DYInsPro_SFEvents_v1"];
    [self reloadDataList];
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
    r1 = [NSMutableArray array];
    r2 = [NSMutableSet set];
    r3 = [(id)g_data_0x88ddf8 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x1f2b28;

label_0x1f2ac4: ;

label_0x1f2ac8: ;
    if ((*v8) == g_data_0x88d000) goto label_0x1f2ad8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88ddf8);

label_0x1f2ad8: ;
    r5 = [v8[0] objectForKeyedSubscript:@"uid"];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x1f2b0c;
    r7 = [(id)r2 containsObject:r5];
    if ((r7 & 1)) goto label_0x1f2b0c;
    r8 = [(id)r2 addObject:r5];
    r9 = [(id)r1 addObject:v8[0]];
    if ((0 + 1) < r3) goto label_0x1f2ac8;
    r10 = [(id)g_data_0x88ddf8 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (r10) goto label_0x1f2ac4;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMUserDBManager")) goto label_0x1f2f34;
    r11 = [@[@"sharedInstance", @"defaultManager", @"manager"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x270 count:16];
    if (!r11) goto label_0x1f2f34;

label_0x1f2b68: ;

label_0x1f2b6c: ;
    if ((*v8) == (*v8)) goto label_0x1f2b7c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedInstance", @"defaultManager", @"manager"]);

label_0x1f2b7c: ;
    r13 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEIMUserDBManager"), r13);
    if (!(r14 & 1)) goto label_0x1f2ba8;
    r15 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEIMUserDBManager"), r13, v2);
    if (r15) goto label_0x1f2bdc;
    if ((0 + 1) < r11) goto label_0x1f2b6c;
    goto label_0x1f2bc8;
    if (r13 != 1) goto label_0x1f31b4;
    r16 = DY_SDK_CALL(objc_begin_catch, r15, r13);
    r17 = DY_SDK_CALL(objc_end_catch, r16, r13);
    goto label_0x1f2ba8;
    r18 = [@[@"sharedInstance", @"defaultManager", @"manager"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x270 count:16];
    if (r18) goto label_0x1f2b68;
    goto label_0x1f2f34;

label_0x1f2bdc: ;
    r19 = DY_SDK_CALL(NSSelectorFromString, @"localContactList");
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, v0, r19);
    if (!(r20 & 1)) goto label_0x1f2c24;
    r21 = objc_msgSend(v0, r19, v2);
    goto label_0x1f2c28;
    if (r19 != 1) goto label_0x1f31b4;
    r22 = DY_SDK_CALL(objc_begin_catch, r21, r19);
    r23 = DY_SDK_CALL(objc_end_catch, r22, r19);

label_0x1f2c24: ;

label_0x1f2c28: ;
    r24 = [NSArray class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r24);
    if (!(r25 & 1)) goto label_0x1f2f2c;
    r26 = [0 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1f0 count:16];
    if (!r26) goto label_0x1f2f28;

label_0x1f2c64: ;

label_0x1f2c68: ;
    if ((*v8) == (*r26)) goto label_0x1f2c78;
    r27 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x1f2c78: ;
    r28 = hook_or_fn_0x1f4838(v8[0], @"uid");
    if (r28) goto label_0x1f2cbc;
    r29 = hook_or_fn_0x1f4838(v8[0], @"userID");

label_0x1f2cbc: ;
    r30 = hook_or_fn_0x1f4894();
    if (!(r28 == 0)) goto label_0x1f2cdc;
    r31 = [(id)r30 length];
    if (!r31) goto label_0x1f2ef4;
    r32 = [(id)r30 isEqualToString:@"0"];
    if ((r32 & 1)) goto label_0x1f2ef4;
    r33 = [(id)r2 containsObject:r30];
    if ((r33 & 1)) goto label_0x1f2ef4;
    r34 = hook_or_fn_0x1f4838(v8[0], @"nickname", r30);
    if (r34) goto label_0x1f2d44;
    r35 = hook_or_fn_0x1f4838(v8[0], @"alias", r30);

label_0x1f2d44: ;
    r36 = hook_or_fn_0x1f4894();
    if (!(r34 == 0)) goto label_0x1f2d64;
    r37 = [(id)r36 length];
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
    r44 = [(id)r2 addObject:r30];
    r45 = [NSDictionary dictionaryWithObjects:&local_0x1b0 forKeys:&local_0x170 count:8];
    r46 = [(id)r1 addObject:r45];
    r47 = [(id)r1 count];
    if (((r47 hi 0x4f) & 1)) goto label_0x1f2f20;
    if ((0 + 1) < r26) goto label_0x1f2c68;
    r48 = [0 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1f0 count:16];
    if (r48) goto label_0x1f2c64;
    goto label_0x1f2f28;
    r49 = [(id)r1 count];
    r50 = [UIAlertController alertControllerWithTitle:@"添加特别关注" message:((r49 == 0) ? @"先打开对方主页一次即可自动识别，也可手动输入 UID" : @"可直接从最近访问/好友中快速添加，或手动输入 UID") preferredStyle:1];
    *(v29 - 0xf0) = /* weak */ self;
    r51 = [(id)r1 count];

label_0x1f2fb0: ;
    if (((r51 < 5) ? r51 : 5) == 0) goto label_0x1f30ac;
    r52 = [(id)r1 objectAtIndexedSubscript:0];
    r53 = [(id)r52 objectForKeyedSubscript:@"nick"];
    r54 = [(id)r52 objectForKeyedSubscript:@"uid"];
    r55 = [NSString stringWithFormat:@"%@ (%@)"];
    r56 = [UIAlertAction actionWithTitle:r55 style:0 handler:&local_0x80];
    r57 = [(id)r50 addAction:r56];
    goto label_0x1f2fb0;

label_0x1f30ac: ;
    r58 = [(id)r50 addTextFieldWithConfigurationHandler:__global_block_0x1f5588];
    r59 = [UIAlertAction actionWithTitle:@"按 UID 添加" style:0 handler:&local_0x50];
    r60 = [(id)r50 addAction:r59];
    r61 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r62 = [(id)r50 addAction:r61];
    r63 = [self presentViewController:r50 animated:1 completion:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1f3170;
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
    r1 = [addUserDict objectForKeyedSubscript:@"uid"];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x1f338c;
    r3 = hook_or_fn_0x1f3cc8(r2, v30, @"uid");
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x1f3264;

label_0x1f321c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1f322c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] objectForKeyedSubscript:@"uid"];
    r7 = [(id)r6 isEqualToString:r1];
    if (r7) goto label_0x1f3374;
    if ((0 + 1) < r4) goto label_0x1f3220;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r8) goto label_0x1f321c;
    r9 = addUserDict.mutableCopy;
    r10 = [addUserDict objectForKeyedSubscript:@"awemeCount"];
    r11 = [(id)r10 longLongValue];
    r12 = [NSNumber numberWithBool:@"awemeCount"];
    r13 = [(id)r9 setObject:r12 forKeyedSubscript:@"hasBaseline"];
    r14 = [NSDate date];
    r15 = [(id)r14 timeIntervalSince1970];
    r16 = [NSNumber numberWithLongLong:r12];
    r17 = [(id)r9 setObject:r16 forKeyedSubscript:@"lastCheckTS"];
    r18 = [(id)r3 insertObject:r9 atIndex:0];
    r19 = hook_or_fn_0x1f3d34(r3, r9, 0);
    r20 = [self reloadDataList];
    r21 = [(id)r9 objectForKeyedSubscript:@"nick"];
    r22 = [NSString stringWithFormat:@"已将「%@」加入特别关注"];
    r23 = hook_or_fn_0x1f7510(r22, @"已将「%@」加入特别关注", 0);
    goto label_0x1f3384;

label_0x1f3374: ;
    r24 = hook_or_fn_0x1f7510(@"该用户已在特别关注名单中");
    if ((*stack_chk_guard) != v8) goto label_0x1f33a4;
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
    r1 = [self isEventsMode];
    return ((r1 != 0) ? 1 : (1 + 1));
}

// [0x1f33c4..0x1f3410]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [self isEventsMode];
    if (numberOfRowsInSection) goto label_0x1f33e8;
    if (r1) goto label_0x1f33e8;
    goto label_0x1f3408;

label_0x1f33e8: ;
    r2 = [self rows];
    r3 = [(id)r2 count];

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
    r1 = [tableView dequeueReusableCellWithIdentifier:@"sf"];
    if (r1) goto label_0x1f346c;
    r2 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"sf"];
    r3 = hook_or_fn_0x1f7a30(16777215, 0x161618, 3, @"sf");
    r4 = [(id)r2 setBackgroundColor:r3];
    r5 = hook_or_fn_0x1f7a30(0x111111, 0xf5f5f7, r3, @"sf");
    r6 = [(id)r2 textLabel];
    r7 = [(id)r6 setTextColor:r5];
    r8 = hook_or_fn_0x1f7a30(0x767676, 0x8e8e93, r5, @"sf");
    r9 = [(id)r2 detailTextLabel];
    r10 = [(id)r9 setTextColor:r8];
    r11 = [(id)r2 setAccessoryType:0];
    r12 = [self isEventsMode];
    if ((r12 & 1)) goto label_0x1f3500;
    r13 = [cellForRowAtIndexPath section];
    if (!r13) goto label_0x1f3880;

label_0x1f3500: ;
    r14 = [self rows];
    r15 = [(id)r14 count];
    if (!r15) goto label_0x1f35d4;
    r16 = [self rows];
    r17 = [cellForRowAtIndexPath row];
    r18 = [(id)r16 objectAtIndexedSubscript:r17];
    r19 = [NSDateFormatter new];
    r20 = [(id)r19 setDateFormat:@"MM-dd HH:mm"];
    r21 = [(id)r18 objectForKeyedSubscript:@"lastCheckTS"];
    r22 = [(id)r21 longLongValue];
    if (r22 <= 0) goto label_0x1f3638;
    r23 = [(id)r18 objectForKeyedSubscript:@"lastCheckTS"];
    r24 = [(id)r23 doubleValue];
    r25 = [NSDate dateWithTimeIntervalSince1970:@"lastCheckTS"];
    r26 = [(id)r19 stringFromDate:r25];
    goto label_0x1f36a8;

label_0x1f35d4: ;
    r27 = [(id)v0 isEventsMode];
    r28 = [(id)r2 textLabel];
    r29 = [(id)r28 setText:((r27 != 0) ? @"暂无动态变化记录" : @"暂无监控用户")];
    r30 = [self isEventsMode];
    r31 = [(id)r2 detailTextLabel];
    r32 = [(id)r31 setText:((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入")];
    goto label_0x1f3908;

label_0x1f3638: ;
    r33 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"ts"];
    r34 = [(id)r33 longLongValue];
    if (r34 < 1) goto label_0x1f39bc;
    r35 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"ts"];
    r36 = [(id)r35 doubleValue];
    r37 = [NSDate dateWithTimeIntervalSince1970:@"ts"];
    r38 = [(id)r19 stringFromDate:r37];
    r39 = [self isEventsMode];
    if (!r39) goto label_0x1f377c;
    r40 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"nick"];
    r41 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"summary"];
    r42 = [NSString stringWithFormat:@"%@ · %@"];
    r43 = [(id)r2 textLabel];
    r44 = [(id)r43 setText:r42];
    r45 = [(id)r2 detailTextLabel];
    r46 = [(id)r45 setText:r38];
    goto label_0x1f3994;
    r47 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"nick"];
    if (r47) goto label_0x1f37b0;
    r48 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"uid"];

label_0x1f37b0: ;
    r49 = [(id)r2 textLabel];
    r50 = [(id)r49 setText:r48];
    if (r47) goto label_0x1f37d4;
    r51 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"awemeCount"];
    r52 = [(id)r51 longLongValue];
    r53 = [((r30 != 0) ? @"检测到新作品、新喜欢或资料变化后将记录于此" : @"打开对方主页一次，再点右上角「添加」即可导入") objectForKeyedSubscript:@"favCount"];
    r54 = [(id)r53 longLongValue];
    if (((r52 >> 63) & 1)) goto label_0x1f3910;
    r55 = [NSNumber numberWithLongLong:r52];
    r56 = [(id)r55 stringValue];
    if (((r54 >> 63) & 1)) goto label_0x1f391c;

label_0x1f3854: ;
    r57 = [NSNumber numberWithLongLong:r54];
    r58 = [(id)r57 stringValue];
    goto label_0x1f3924;

label_0x1f3880: ;
    r59 = [(id)r2 textLabel];
    r60 = [(id)r59 setText:@"立即检测一次全部特别关注"];
    r61 = [(id)r52 rows];
    r62 = [(id)r61 count];
    r63 = hook_or_fn_0x1f5378(r62, @"立即检测一次全部特别关注");
    r64 = [NSString stringWithFormat:@"当前监控 %lu 人 · 周期 %ld 分钟"];
    r65 = [(id)r2 detailTextLabel];
    r66 = [(id)r65 setText:r64];
    r67 = [(id)r2 setAccessoryType:1];
    goto label_0x1f39a8;

label_0x1f3910: ;
    if (!((r54 >> 63) & 1)) goto label_0x1f3854;

label_0x1f391c: ;

label_0x1f3924: ;
    r68 = [(id)r38 length];
    r69 = [NSString stringWithFormat:@"作品 %@ · 喜欢 %@ · 上次检测 %@"];
    r70 = [(id)r2 detailTextLabel];
    r71 = [(id)r70 setText:r69];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self isEventsMode];
    if ((r2 & 1)) goto label_0x1f3a38;
    r3 = [didSelectRowAtIndexPath section];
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
    r1 = [self isEventsMode];
    if ((r1 & 1)) goto label_0x1f3b5c;
    r2 = [trailingSwipeActionsConfigurationForRowAtIndexPath section];
    if (!r2) goto label_0x1f3b5c;
    r3 = [self rows];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x1f3b5c;
    *&local_0x38 = /* weak */ self;
    r5 = [UIContextualAction contextualActionWithStyle:1 title:@"移除" handler:&local_0x8];
    r6 = [NSArray arrayWithObjects:&local_0x40 count:1];
    r7 = [UISwipeActionsConfiguration configurationWithActions:r6];
    goto label_0x1f3b60;

label_0x1f3b5c: ;
    if ((*stack_chk_guard) != v8) goto label_0x1f3b88;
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

// [0x1f3c30..0x1f3c58]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
