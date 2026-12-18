// ============================================================================
//  DIWrenchCaptureContext.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIWrenchCaptureContext : NSObject
//  Layout    : Binary Class @ 0x887078 | Instance Size: 104 bytes
//  Members   : 12 ivars, 12 properties, 25 methods, 21 helper/hook funcs
//  Pref Keys : DYInsAuthorDiagPill
//  Class Refs: DIDiagFloatingPill, NSDictionary, NSJSONSerialization, NSMutableArray, NSMutableDictionary, NSNumber, NSString, NSThread (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3746c8..0x374748] // Refs: NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x3746c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    if (!g_data_0x88ef00) goto label_0x3746d8;
    return arg0;

label_0x3746d8: ;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 320);
    g_data_0x88ef00 = r1;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 64);
    g_data_0x88ef08 = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88ef10 = r3;
    r4 = DYCallSDK(CFAbsoluteTimeGetCurrent, g_data_0x88ef10, 64);
    g_data_0x88ef18 = d0;
    return r4;
}

// [0x374748..0x3747c0] // Refs: NSString
DYVal hook_or_fn_0x374748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = DYCallSDK(uname, &local_0x8, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), (&local_0x8 + 0x400));
    if (stack_chk_guard != @"iPhone") goto label_0x3747bc;
    return ((r2 == 0) ? DYVal(@"iPhone" ) : DYVal(r2));

label_0x3747bc: ;
    return (DYVal)DYVal();
}

// [0x3747c0..0x374820]
DYVal hook_or_fn_0x3747c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8, local_0xc;
    r1 = DYCallSDK(task_info, DYVal(mach_task_self_), 22, &local_0xc, &local_0x8);
    return r1;
}

// [0x3748f8..0x374a00] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x3748f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3749e4;
    r2 = DYCallSDK(CFAbsoluteTimeGetCurrent, r1, arg1, v30, arg3);
    r3 = DYCallSDK(os_unfair_lock_lock, 0x88bfcc, arg1, v30, arg3);
    r4 = hook_or_fn_0x3746c8(r3, arg1, v30, arg3);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v30);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r7 = DYMsg(g_data_0x88ef00, @selector(addObject:), r6);
    r8 = DYMsg(g_data_0x88ef00, @selector(count));
    if (r8 < 0x12d) goto label_0x3749e0;
    r9 = DYMsg(g_data_0x88ef00, @selector(removeObjectAtIndex:), 0);
    r10 = DYCallSDK(os_unfair_lock_unlock, 0x88bfcc, arg1, 0, &local_0x8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3749fc;
    return arg0;

label_0x3749fc: ;

label_0x3749e0: ;
label_0x3749e4: ;
    return (DYVal)DYVal();
}

// [0x374a00..0x374a3c] // GlobalBlock struct @ 0x748800
DYVal __global_block_invoke_0x374a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x380e08(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x374a34;
    r2 = hook_or_fn_0x374a3c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x374abc(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x374a24;
    r4 = hook_or_fn_0x374b00(1, arg1, arg2, arg3);

label_0x374a24: ;
    r5 = hook_or_fn_0x3803ec();
    if (!r5) goto label_0x374a34;
    return hook_or_fn_0x3801bc(r5);

label_0x374a34: ;
    return v0;
}

// [0x374a3c..0x374abc] // Refs: NSThread
DYVal hook_or_fn_0x374a3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if ((g_data_0x88bea6 & 1)) goto label_0x374ab4;
    r1 = hook_or_fn_0x380e08(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x374ab4;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x374a80;
    if (g_data_0x88bfd0) goto label_0x374a80;
    r3 = DYCallSDK(mach_thread_self, r2, arg1, arg2, arg3);
    g_data_0x88bfd0 = r3;

label_0x374a80: ;
    g_data_0x88bea6 = 1;
    r4 = DYCallSDK(dispatch_get_global_queue, 17, 0);
    r5 = DYCallSDK(dispatch_async, r4, __global_block_0x374c50);
    return r4;

label_0x374ab4: ;
    return v0;
}

// [0x374abc..0x374b00] // Keys: DYInsAuthorDiagPill | Refs: NSUserDefaults
DYVal hook_or_fn_0x374abc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x380e08(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x374af8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsAuthorDiagPill");

label_0x374af8: ;
    return v0;
}

// [0x374b00..0x374b68] // Keys: DYInsAuthorDiagPill | Refs: NSUserDefaults
DYVal hook_or_fn_0x374b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = hook_or_fn_0x380e08(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setBool:forKey:), arg0, @"DYInsAuthorDiagPill");
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg0, @"DYInsAuthorDiagPill");
    return r4;
}

// [0x374b68..0x374c50] // Refs: DIDiagFloatingPill
DYVal hook_or_fn_0x374b68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0;
    double d0 = 0.0;
    if (!(arg0[0x20] & 1)) goto label_0x374c18;
    r1 = hook_or_fn_0x374a3c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x372ebc(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x374c44;
    if (g_data_0x88bbf0) goto label_0x374bec;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, arg1, arg2, arg3);
    r5 = DYMsg(DYMsg(objc_getClass("DIDiagFloatingPill"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d0 + -126), 118, 116, 30));
    g_data_0x88bbf0 = r5;

label_0x374bec: ;
    r6 = DYMsg(v0, @selector(superview));
    if (r6 == r2) goto label_0x374c0c;
    r7 = DYMsg(r2, @selector(addSubview:), g_data_0x88bbf0);

label_0x374c0c: ;
    r8 = DYMsg(r2, @selector(bringSubviewToFront:), g_data_0x88bbf0);
    goto label_0x374c44;

label_0x374c18: ;
    r9 = DYMsg(g_data_0x88bbf0, @selector(link));
    r10 = DYMsg(r9, @selector(invalidate));
    r11 = DYMsg(g_data_0x88bbf0, @selector(removeFromSuperview));
    g_data_0x88bbf0 = 0;

label_0x374c44: ;
    return g_data_0x88bbf0;
}

// [0x374c50..0x375168] // GlobalBlock struct @ 0x748730 | Refs: NSDictionary, NSMutableArray, NSNumber, NSString
DYVal __global_block_invoke_0x374c50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x190, local_0x1c0, local_0x1f0, local_0x20, local_0x210, local_0x50, local_0x7c, local_0x80;
    DYVal v0, v2, v30, v8, v9;
    r1 = DYCallSDK(dispatch_semaphore_create, 0, arg1, arg2, arg3);

label_0x374c9c: ;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(sleepForTimeInterval:), v2);
    r3 = DYCallSDK(CFAbsoluteTimeGetCurrent, r2);
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x20);
    r5 = DYCallSDK(dispatch_time, 0, 0xf7f4900);
    r6 = DYCallSDK(dispatch_semaphore_wait, r1, r5, v30);
    if (!r6) goto label_0x374f5c;
    if ((g_data_0x748768 & 1)) goto label_0x374f5c;
    if (!g_data_0x88bfd0) goto label_0x374d40;
    r7 = DYCallSDK(mach_thread_self, r6, r5, v30);
    if (g_data_0x88bfd0 != r7) goto label_0x374d50;

label_0x374d40: ;
    goto label_0x374d68;

label_0x374d50: ;
    r8 = DYCallSDK(thread_suspend, g_data_0x88bfd0);
    if (!r8) goto label_0x374f6c;

label_0x374d68: ;
    r9 = DYCallSDK(dispatch_time, 0, 0x165a0bc00);
    r10 = DYCallSDK(dispatch_semaphore_wait, r1, r9, v30);
    r11 = DYCallSDK(CFAbsoluteTimeGetCurrent, r10, r9, v30);
    r12 = DYCallSDK(os_unfair_lock_lock, 0x88bfcc, r9, v30);
    r13 = hook_or_fn_0x3746c8(r12, r9, v30);
    r14 = DYMsg(g_data_0x88ef00, @selector(count));
    if (r14 >= 6) goto label_0x374dc0;
    r15 = DYMsg(g_data_0x88ef00, @selector(copy));
    goto label_0x374dd4;

label_0x374dc0: ;
    r16 = DYMsg(v0, @selector(subarrayWithRange:), (v8 - 5));

label_0x374dd4: ;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v30);
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v30);
    r20 = hook_or_fn_0x3747c0(r19, v30);
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v30);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1c0, &local_0x190, 6);
    r23 = DYMsg(g_data_0x88ef08, @selector(addObject:), r22);
    r24 = DYMsg(g_data_0x88ef08, @selector(count));
    if (r24 < 41) goto label_0x374f50;
    r25 = DYMsg(g_data_0x88ef08, @selector(removeObjectAtIndex:), 0);
    r26 = DYCallSDK(os_unfair_lock_unlock, 0x88bfcc, 0, &local_0x190);

label_0x374f5c: ;
    r27 = __Block_object_dispose(&local_0x50, 8);
    goto label_0x374c9c;

label_0x374f6c: ;
    r28 = DYCallSDK(thread_get_state, v0, 6, &local_0x80, &local_0x7c);
    if (!r28) goto label_0x37507c;

label_0x374f90: ;
    r29 = DYCallSDK(thread_resume, v0);
    r30 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 0);
    if (!0) goto label_0x374d68;

label_0x374fbc: ;
    r31 = DYCallSDK(dladdr, (*&local_0x210), &local_0x1f0);
    if (!r31) goto label_0x375040;
    if (!r22) goto label_0x375040;
    r32 = DYCallSDK(strrchr, r22, 47);
    r33 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%s %s+0x%lx");
    goto label_0x375060;

label_0x375040: ;
    r34 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"0x%lx");

label_0x375060: ;
    r35 = DYMsg(r30, @selector(addObject:), v0);
    if (!(0 - 1)) goto label_0x374d68;
    goto label_0x374fbc;

label_0x37507c: ;
    if ("<stripped>" == 0) goto label_0x375094;
    goto label_0x375098;

label_0x375094: ;

label_0x375098: ;
    if (!v9) goto label_0x3750b8;
    if (v9 == v8) goto label_0x3750b8;
    (&local_0x210)[0] = v9;

label_0x3750b8: ;

label_0x3750c0: ;
    if (v0 <= 0x1000) goto label_0x374f90;
    if (v0 != 0x1000) goto label_0x374f90;
    if ((0 + 1) > 17) goto label_0x374f90;
    r36 = DYCallSDK(vm_read_overwrite, DYVal(mach_task_self_), v0, 16, &local_0x1f0);
    if (r36 != 0) goto label_0x374f90;
    if (r36 == 0) goto label_0x374f90;
    if (v9 <= v0) goto label_0x374f90;
    (&local_0x210)[(0 + 1)] = 0;
    goto label_0x3750c0;
    goto label_0x375158;
    goto label_0x375158;
    goto label_0x375158;
    goto label_0x375158;
    goto label_0x375158;
    goto label_0x375158;
    r37 = __Block_object_dispose(&local_0x50, 8, 16, &local_0x1f0);
    goto label_0x375164;
    r38 = __Unwind_Resume(r37, 8, 16, &local_0x1f0);

label_0x374f50: ;
label_0x375158: ;
label_0x375164: ;
    return (DYVal)DYVal();
}

// [0x375168..0x375180]
DYVal hook_or_fn_0x375168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30;
    *(arg0[0x28][0x8] + 0x18) = 1;
    return DYCallSDK(dispatch_semaphore_signal, arg0[0x20], v30, arg2, arg3);
}

// [0x375180..0x3751a8] // GlobalBlock struct @ 0x7487e0
DYVal __global_block_invoke_0x375180(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x88bfd0) goto label_0x3751a0;
    r1 = DYCallSDK(mach_thread_self, arg0, arg1, arg2, arg3);
    g_data_0x88bfd0 = r1;

label_0x3751a0: ;
    return v0;
}

// [0x3751a8..0x375214]
DYVal hook_or_fn_0x3751a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(length));
    if (!arg1) goto label_0x375204;
    if (!r1) goto label_0x375204;
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfcc, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3746c8(r2, arg1, arg2, arg3);
    r4 = DYMsg(arg1, @selector(copy));
    r5 = DYMsg(g_data_0x88ef10, @selector(setObject:forKeyedSubscript:), r4, arg0);
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfcc, arg1, r4, arg0);
    return arg0;

label_0x375204: ;
    return (DYVal)DYVal();
}

// [0x375214..0x375574] // Refs: NSString, UIAlertAction, UIAlertController
DYVal hook_or_fn_0x375214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x18, local_0x40, local_0x68, local_0x90;
    DYVal v0, v29, v30;
    r1 = hook_or_fn_0x380e08(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x375568;
    if (arg0) goto label_0x375298;
    r2 = hook_or_fn_0x372ebc(arg0, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(rootViewController));

label_0x37525c: ;
    r4 = DYMsg(v0, @selector(presentedViewController));
    if (!r4) goto label_0x375294;
    r5 = DYMsg(v0, @selector(presentedViewController));
    goto label_0x37525c;

label_0x375294: ;
    if (!v0) goto label_0x375568;

label_0x375298: ;
    r6 = DYCallSDK(os_unfair_lock_lock, 0x88bfcc);
    r7 = DYMsg(g_data_0x88ef08, @selector(count));
    r8 = DYMsg(g_data_0x88ef00, @selector(count));
    r9 = DYCallSDK(os_unfair_lock_unlock, 0x88bfcc);
    r10 = hook_or_fn_0x3747c0(r9);
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已记录 %lu 条运行日志 · 捕获 %lu 次主线程卡顿 · 内存 %.0.0f MB\n悬浮扳手支持整页/点选元素/延迟 3 秒采集排障 ZIP。");
    r12 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"★ 作者专属诊断与采集中心", r11, 0);
    r13 = hook_or_fn_0x3803ec(r12, @"★ 作者专属诊断与采集中心", r11);
    r14 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), ((r13 != 0) ? DYVal(@"关闭全局悬浮扳手采集" ) : DYVal(@"开启全局悬浮扳手采集（整页/点选/延迟）")), 0, (v29 - 0x88));
    r15 = DYMsg(r12, @selector(addAction:), r14);
    r16 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"立即采集当前页面排障 ZIP", 0, &local_0x90);
    r17 = DYMsg(r12, @selector(addAction:), r16);
    r18 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"一键导出轻量诊断 JSON 文件", 0, &local_0x68);
    r19 = DYMsg(r12, @selector(addAction:), r18);
    r20 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"复制诊断文本到剪贴板", 0, __global_block_0x375654);
    r21 = DYMsg(r12, @selector(addAction:), r20);
    r22 = hook_or_fn_0x374abc(r20, r20, 0);
    r23 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), ((r22 != 0) ? DYVal(@"关闭悬浮 FPS 诊断胶囊" ) : DYVal(@"开启悬浮 FPS + 一键导出胶囊")), 0, &local_0x40);
    r24 = DYMsg(r12, @selector(addAction:), r23);
    r25 = hook_or_fn_0x380e08(r23, r23, 0);
    if (!r25) goto label_0x3754fc;
    r26 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"查看作者特权 / 手动授权他人", 0, &local_0x18);
    r27 = DYMsg(r12, @selector(addAction:), r26);

label_0x3754fc: ;
    r28 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"清空日志与卡顿记录", 2, __global_block_0x37561c);
    r29 = DYMsg(r12, @selector(addAction:), r28);
    r30 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r31 = DYMsg(r12, @selector(addAction:), r30);
    r32 = DYMsg(v0, @selector(presentViewController:animated:completion:), r12, 1, 0);
    return arg0;

label_0x375568: ;
    return (DYVal)DYVal();
}

// [0x375574..0x375584]
DYVal hook_or_fn_0x375574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x380090(arg0, arg1, arg2, arg3);
}

// [0x375584..0x3755fc]
DYVal hook_or_fn_0x375584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(view));
    r2 = hook_or_fn_0x380e08(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3755e8;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return r1;

label_0x3755e8: ;
    return (DYVal)DYVal();
}

// [0x3755fc..0x375604]
DYVal hook_or_fn_0x3755fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x37300c(arg0[0x20], arg1, arg2, arg3);
}

// [0x375604..0x375614]
DYVal hook_or_fn_0x375604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x374b00(arg0, arg1, arg2, arg3);
}

// [0x375614..0x37561c]
DYVal hook_or_fn_0x375614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x47c788(arg0[0x20], arg1, arg2, arg3);
}

// [0x37561c..0x375654] // GlobalBlock struct @ 0x7487c0
DYVal __global_block_invoke_0x37561c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfcc, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88ef00, @selector(removeAllObjects));
    r3 = DYMsg(g_data_0x88ef08, @selector(removeAllObjects));
    return DYCallSDK(os_unfair_lock_unlock, 0x88bfcc, arg1, arg2, arg3);
}

// [0x375654..0x3756d8] // GlobalBlock struct @ 0x7487a0 | Refs: NSJSONSerialization, NSString, UIPasteboard
DYVal __global_block_invoke_0x375654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x37329c(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r1, 1, 0);
    if (!r2) goto label_0x3756cc;
    r3 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r2, 4);
    r4 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r5 = DYMsg(r4, @selector(setString:), r3);

label_0x3756cc: ;
    return r2;
}

#pragma mark - @implementation DIWrenchCaptureContext

@implementation DIWrenchCaptureContext

// [0x3756d8..0x3756dc]
- (id)metadata {
    return self->_metadata;
}

// [0x3756dc..0x3756e0]
- (void)setMetadata:(id)metadata {
    self->_metadata = metadata;
    return;
}

// [0x3756e0..0x3756e4]
- (id)windowsJSON {
    return self->_windowsJSON;
}

// [0x3756e4..0x3756e8]
- (void)setWindowsJSON:(id)windowsJSON {
    self->_windowsJSON = windowsJSON;
    return;
}

// [0x3756e8..0x3756ec]
- (id)viewTreeJSON {
    return self->_viewTreeJSON;
}

// [0x3756ec..0x3756f0]
- (void)setViewTreeJSON:(id)viewTreeJSON {
    self->_viewTreeJSON = viewTreeJSON;
    return;
}

// [0x3756f0..0x3756f4]
- (id)viewTreeText {
    return self->_viewTreeText;
}

// [0x3756f4..0x3756f8]
- (void)setViewTreeText:(id)viewTreeText {
    self->_viewTreeText = viewTreeText;
    return;
}

// [0x3756f8..0x3756fc]
- (id)selectedViewJSON {
    return self->_selectedViewJSON;
}

// [0x3756fc..0x375700]
- (void)setSelectedViewJSON:(id)selectedViewJSON {
    self->_selectedViewJSON = selectedViewJSON;
    return;
}

// [0x375700..0x375704]
- (id)viewControllersText {
    return self->_viewControllersText;
}

// [0x375704..0x375708]
- (void)setViewControllersText:(id)viewControllersText {
    self->_viewControllersText = viewControllersText;
    return;
}

// [0x375708..0x37570c]
- (id)layersJSON {
    return self->_layersJSON;
}

// [0x37570c..0x375710]
- (void)setLayersJSON:(id)layersJSON {
    self->_layersJSON = layersJSON;
    return;
}

// [0x375710..0x375714]
- (id)screenshotPNG {
    return self->_screenshotPNG;
}

// [0x375714..0x375718]
- (void)setScreenshotPNG:(id)screenshotPNG {
    self->_screenshotPNG = screenshotPNG;
    return;
}

// [0x375718..0x37571c]
- (id)pageClassNames {
    return self->_pageClassNames;
}

// [0x37571c..0x375720]
- (void)setPageClassNames:(id)pageClassNames {
    self->_pageClassNames = pageClassNames;
    return;
}

// [0x375720..0x375724]
- (id)dyinsDiagnosticsJSON {
    return self->_dyinsDiagnosticsJSON;
}

// [0x375724..0x375728]
- (void)setDyinsDiagnosticsJSON:(id)dyinsDiagnosticsJSON {
    self->_dyinsDiagnosticsJSON = dyinsDiagnosticsJSON;
    return;
}

// [0x375728..0x37572c]
- (id)dyinsProbesText {
    return self->_dyinsProbesText;
}

// [0x37572c..0x375730]
- (void)setDyinsProbesText:(id)dyinsProbesText {
    self->_dyinsProbesText = dyinsProbesText;
    return;
}

// [0x375730..0x375734]
- (id)captureTag {
    return self->_captureTag;
}

// [0x375734..0x375738]
- (void)setCaptureTag:(id)captureTag {
    self->_captureTag = captureTag;
    return;
}


@end
