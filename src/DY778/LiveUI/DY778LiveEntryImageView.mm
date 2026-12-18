// ============================================================================
//  DY778LiveEntryImageView.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveEntryImageView : UIImageView
//  Layout    : Binary Class @ 0x8859f8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 7 methods, 17 helper/hook funcs
//  Class Refs: CAKeyframeAnimation, NSData, NSDictionary, NSFileManager, NSMutableArray, NSNotificationCenter, NSNumber, NSUUID (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2d052c..0x2d05b0]
DYVal hook_or_fn_0x2d052c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x2ac118(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d0570;
    r2 = hook_or_fn_0x2abd80(arg0, arg2, arg2, arg3);
    return (g_data_0x88e720)(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2abff4(arg0, arg1, arg2, arg3);
    if (!0) goto label_0x2d057c;
    r4 = DYCallSDK(objc_exception_rethrow, r3, arg1, arg2, arg3);

label_0x2d0570: ;
    return (g_data_0x88e720)(arg0, 0, arg2);

label_0x2d057c: ;
    return arg2;
    goto label_0x2d0598;
    if (!0) goto label_0x2d059c;

label_0x2d0598: ;
    r5 = DYCallSDK(objc_end_catch);
    r6 = __Unwind_Resume(arg2);
    r7 = hook_or_fn_0x53d99c(r6);
    r8 = DYCallSDK(objc_begin_catch, r7);
    goto label_0x2d0560;

label_0x2d0560: ;
label_0x2d059c: ;
    return (DYVal)DYVal();
}

// [0x2d05b0..0x2d0634]
DYVal hook_or_fn_0x2d05b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x2ac118(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d05f4;
    r2 = hook_or_fn_0x2abd80(arg0, arg2, arg2, arg3);
    return (g_data_0x88e730)(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2abff4(arg0, arg1, arg2, arg3);
    if (!0) goto label_0x2d0600;
    r4 = DYCallSDK(objc_exception_rethrow, r3, arg1, arg2, arg3);

label_0x2d05f4: ;
    return (g_data_0x88e730)(arg0, 0, arg2);

label_0x2d0600: ;
    return arg2;
    goto label_0x2d061c;
    if (!0) goto label_0x2d0620;

label_0x2d061c: ;
    r5 = DYCallSDK(objc_end_catch);
    r6 = __Unwind_Resume(arg2);
    r7 = hook_or_fn_0x53d99c(r6);
    r8 = DYCallSDK(objc_begin_catch, r7);
    goto label_0x2d05e4;

label_0x2d05e4: ;
label_0x2d0620: ;
    return (DYVal)DYVal();
}

// [0x2d0634..0x2d06b8]
DYVal hook_or_fn_0x2d0634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x2ac118(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2d0678;
    r2 = hook_or_fn_0x2abd80(arg0, arg2, arg2, arg3);
    return (g_data_0x88e740)(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2abff4(arg0, arg1, arg2, arg3);
    if (!0) goto label_0x2d0684;
    r4 = DYCallSDK(objc_exception_rethrow, r3, arg1, arg2, arg3);

label_0x2d0678: ;
    return (g_data_0x88e740)(arg0, 0, arg2);

label_0x2d0684: ;
    return arg2;
    goto label_0x2d06a0;
    if (!0) goto label_0x2d06a4;

label_0x2d06a0: ;
    r5 = DYCallSDK(objc_end_catch);
    r6 = __Unwind_Resume(arg2);
    r7 = hook_or_fn_0x53d99c(r6);
    r8 = DYCallSDK(objc_begin_catch, r7);
    goto label_0x2d0668;

label_0x2d0668: ;
label_0x2d06a4: ;
    return (DYVal)DYVal();
}

// [0x2d06b8..0x2d0754]
DYVal hook_or_fn_0x2d06b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2aa680(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d0704;
    r2 = hook_or_fn_0x2ac118(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2d0704;
    r3 = hook_or_fn_0x2abe58(r1, 0, arg2, arg3);
    return (g_data_0x88e750)(arg0, arg1, arg2, arg3);
    goto label_0x2d071c;

label_0x2d0704: ;
    return (g_data_0x88e750)(arg0, 0);
    goto label_0x2d0724;
    r4 = DYCallSDK(objc_begin_catch, arg0, 0);
    r5 = hook_or_fn_0x2abff4(r1, 0);
    if (1) goto label_0x2d0730;

label_0x2d0724: ;
    return r1;

label_0x2d0730: ;
    r6 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0748;
    if (!1) goto label_0x2d074c;

label_0x2d0748: ;
    r7 = DYCallSDK(objc_end_catch);
    r8 = __Unwind_Resume(r6);
    r9 = hook_or_fn_0x53d99c(r8);

label_0x2d071c: ;
label_0x2d074c: ;
    return (DYVal)DYVal();
}

// [0x2d0754..0x2d0800]
DYVal hook_or_fn_0x2d0754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2aa680(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d07a8;
    r2 = hook_or_fn_0x2ac118(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2d07a8;
    r3 = hook_or_fn_0x2abe58(r1, 0, arg2, arg3);
    return (g_data_0x88e758)(arg0, arg1, arg2, arg3);
    goto label_0x2d07c4;

label_0x2d07a8: ;
    return (g_data_0x88e758)(arg0, 0, arg2);
    goto label_0x2d07cc;
    r4 = DYCallSDK(objc_begin_catch, arg0, 0, arg2);
    r5 = hook_or_fn_0x2abff4(r1, 0, arg2);
    if (1) goto label_0x2d07dc;
    return arg2;

label_0x2d07dc: ;
    r6 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d07f4;
    if (!1) goto label_0x2d07f8;

label_0x2d07f4: ;
    r7 = DYCallSDK(objc_end_catch);
    r8 = __Unwind_Resume(r6);
    r9 = hook_or_fn_0x53d99c(r8);

label_0x2d07c4: ;
label_0x2d07cc: ;
label_0x2d07f8: ;
    return (DYVal)DYVal();
}

// [0x2d0800..0x2d089c]
DYVal hook_or_fn_0x2d0800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2aa680(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d084c;
    r2 = hook_or_fn_0x2ac118(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2d084c;
    r3 = hook_or_fn_0x2abe58(r1, 0, arg2, arg3);
    return (g_data_0x88e760)(arg0, arg1, arg2, arg3);
    goto label_0x2d0864;

label_0x2d084c: ;
    return (g_data_0x88e760)(arg0, 0);
    goto label_0x2d086c;
    r4 = DYCallSDK(objc_begin_catch, arg0, 0);
    r5 = hook_or_fn_0x2abff4(r1, 0);
    if (1) goto label_0x2d0878;

label_0x2d086c: ;
    return r1;

label_0x2d0878: ;
    r6 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0890;
    if (!1) goto label_0x2d0894;

label_0x2d0890: ;
    r7 = DYCallSDK(objc_end_catch);
    r8 = __Unwind_Resume(r6);
    r9 = hook_or_fn_0x53d99c(r8);

label_0x2d0864: ;
label_0x2d0894: ;
    return (DYVal)DYVal();
}

// [0x2d089c..0x2d0900]
DYVal hook_or_fn_0x2d089c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88e768)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2aa680(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2d08f4;
    r3 = hook_or_fn_0x2ac118(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x2d08f4;
    r4 = hook_or_fn_0x2aa680(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x2aa710(r4, 0, arg2, arg3);

label_0x2d08f4: ;
    return r2;
}

// [0x2d0900..0x2d098c]
DYVal hook_or_fn_0x2d0900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2ac168(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d0924;
    r2 = hook_or_fn_0x2ac1b0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2d0934;

label_0x2d0924: ;
    return (g_data_0x88e778)(arg0, arg1, arg2);
    goto label_0x2d0950;
    r3 = hook_or_fn_0x2ac274(arg0, arg1, arg2);
    return (g_data_0x88e778)(arg0, arg1, arg2);
    r4 = hook_or_fn_0x2ac2c0(arg0, arg1, arg2);
    if (0) goto label_0x2d095c;

label_0x2d0950: ;
    return arg2;

label_0x2d095c: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0974;
    if (!0) goto label_0x2d0978;

label_0x2d0974: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x2d0948;

label_0x2d0934: ;
label_0x2d0948: ;
label_0x2d0978: ;
    return (DYVal)DYVal();
}

// [0x2d098c..0x2d0a18]
DYVal hook_or_fn_0x2d098c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2ac168(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d09b0;
    r2 = hook_or_fn_0x2ac1b0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2d09c0;

label_0x2d09b0: ;
    return (g_data_0x88e780)(arg0, arg1, arg2);
    goto label_0x2d09dc;
    r3 = hook_or_fn_0x2ac274(arg0, arg1, arg2);
    return (g_data_0x88e780)(arg0, arg1, arg2);
    r4 = hook_or_fn_0x2ac2c0(arg0, arg1, arg2);
    if (0) goto label_0x2d09e8;

label_0x2d09dc: ;
    return arg2;

label_0x2d09e8: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0a00;
    if (!0) goto label_0x2d0a04;

label_0x2d0a00: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x2d09d4;

label_0x2d09c0: ;
label_0x2d09d4: ;
label_0x2d0a04: ;
    return (DYVal)DYVal();
}

// [0x2d0a18..0x2d0aa4]
DYVal hook_or_fn_0x2d0a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2ac168(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d0a3c;
    r2 = hook_or_fn_0x2ac1b0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2d0a4c;

label_0x2d0a3c: ;
    return (g_data_0x88e788)(arg0, arg1, arg2);
    goto label_0x2d0a68;
    r3 = hook_or_fn_0x2ac274(arg0, arg1, arg2);
    return (g_data_0x88e788)(arg0, arg1, arg2);
    r4 = hook_or_fn_0x2ac2c0(arg0, arg1, arg2);
    if (0) goto label_0x2d0a74;

label_0x2d0a68: ;
    return arg2;

label_0x2d0a74: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0a8c;
    if (!0) goto label_0x2d0a90;

label_0x2d0a8c: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x2d0a60;

label_0x2d0a4c: ;
label_0x2d0a60: ;
label_0x2d0a90: ;
    return (DYVal)DYVal();
}

// [0x2d0aa4..0x2d0b44]
DYVal hook_or_fn_0x2d0aa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2ac168(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d0acc;
    r2 = hook_or_fn_0x2ac1b0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2d0ae4;

label_0x2d0acc: ;
    return (g_data_0x88e790)(arg0, arg1, g_data_0x88e790);

label_0x2d0ae4: ;
    r3 = hook_or_fn_0x2ac274(arg0);
    return (g_data_0x88e790)(arg0, arg1);

label_0x2d0b00: ;
    r4 = hook_or_fn_0x2ac2c0(arg0);
    if (0) goto label_0x2d0b14;
    return r4;

label_0x2d0b14: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0b2c;
    if (!0) goto label_0x2d0b30;

label_0x2d0b2c: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x2d0b00;

label_0x2d0b30: ;
    return (DYVal)DYVal();
}

// [0x2d0b44..0x2d0bd0]
DYVal hook_or_fn_0x2d0b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x2ac168(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2d0b68;
    r2 = hook_or_fn_0x2ac1b0(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x2d0b78;

label_0x2d0b68: ;
    return (g_data_0x88e798)(arg0, arg1, arg2);
    goto label_0x2d0b94;
    r3 = hook_or_fn_0x2ac274(arg0, arg1, arg2);
    return (g_data_0x88e798)(arg0, arg1, arg2);
    r4 = hook_or_fn_0x2ac2c0(arg0, arg1, arg2);
    if (0) goto label_0x2d0ba0;

label_0x2d0b94: ;
    return arg2;

label_0x2d0ba0: ;
    r5 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0bb8;
    if (!0) goto label_0x2d0bbc;

label_0x2d0bb8: ;
    r6 = DYCallSDK(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DYCallSDK(objc_begin_catch, r8);
    goto label_0x2d0b8c;

label_0x2d0b78: ;
label_0x2d0b8c: ;
label_0x2d0bbc: ;
    return (DYVal)DYVal();
}

// [0x2d0bd0..0x2d0d0c] // Refs: NSNumber
DYVal hook_or_fn_0x2d0bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal cond, v30;
    r1 = hook_or_fn_0x2ac168(arg0, arg1, v30, arg3);
    if (!(r1 & 1)) goto label_0x2d0cb8;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be6b, v30, arg3);
    r3 = DYMsg(r2, @selector(unsignedIntegerValue));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r3 + 1));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6b, r4, 1);
    r6 = (g_data_0x88e7a0)(arg0, arg1, r4, 1);
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be6b, r4, 1);
    r8 = DYMsg(r7, @selector(unsignedIntegerValue));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), ((cond < 0) ? 0 : (r8 - 1)));
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be6b, r9, 1);
    if (0) goto label_0x2d0cdc;
    return r9;

label_0x2d0cb8: ;
    return (g_data_0x88e7a0)(arg0, r9, g_data_0x88e7a0, v30);

label_0x2d0cdc: ;
    r11 = DYCallSDK(objc_exception_rethrow);
    goto label_0x2d0d00;
    r12 = DYCallSDK(objc_begin_catch, r11);
    goto label_0x2d0c58;
    if (!1) goto label_0x2d0d04;

label_0x2d0d00: ;
    r13 = DYCallSDK(objc_end_catch);
    r14 = __Unwind_Resume(r12);
    r15 = hook_or_fn_0x53d99c(r14);

label_0x2d0c58: ;
label_0x2d0d04: ;
    return (DYVal)DYVal();
}

// [0x2d1038..0x2d10b0] // Refs: NSUUID
DYVal hook_or_fn_0x2d1038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(length));
    if (r1 != 42) goto label_0x2d109c;
    r2 = DYMsg(arg0, @selector(hasPrefix:), @"asset:");
    if (!r2) goto label_0x2d109c;
    r3 = DYMsg(arg0, @selector(substringFromIndex:), 6);
    r4 = DYMsg(DYMsg(objc_getClass("NSUUID"), @selector(alloc)), @selector(initWithUUIDString:), r3);
    goto label_0x2d10a0;

label_0x2d109c: ;
    return 0;

label_0x2d10a0: ;
    return (DYVal)DYVal();
}

// [0x2d10b0..0x2d11e8] // Refs: NSFileManager, NSUUID
DYVal hook_or_fn_0x2d10b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    r1 = hook_or_fn_0x2d11e8(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x2d12cc(r1, arg1, v30, arg3);
    if (!r2) goto label_0x2d11a4;
    r3 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r4 = DYMsg(r3, @selector(UUIDString));
    r5 = DYMsg(@"asset:", @selector(stringByAppendingString:), r4);
    r6 = hook_or_fn_0x2d1e14(r5, arg1, r4, arg3);
    if (!r6) goto label_0x2d11c0;
    r7 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r8 = DYMsg(r6, @selector(URLByDeletingLastPathComponent));
    r9 = DYMsg(r7, @selector(createDirectoryAtURL:withIntermediateDirectories:attributes:error:), r8, 1, 0, 0);
    if (!r9) goto label_0x2d11b8;
    r10 = DYMsg(r1, @selector(writeToURL:options:error:), r6, 1, 0);
    if (!(r10 & 1)) goto label_0x2d11c0;
    goto label_0x2d11d0;

label_0x2d11a4: ;
    *arg1 = @"图片损坏、格式不支持或超限。图片最长边 2048 像素，动图最多 120 帧。";
    goto label_0x2d11d8;

label_0x2d11c0: ;
    *arg1 = @"无法将图标保存到本地。";
    return 0;

label_0x2d11b8: ;
label_0x2d11d0: ;
label_0x2d11d8: ;
    return (DYVal)DYVal();
}

// [0x2d11e8..0x2d12cc] // Refs: NSData
DYVal hook_or_fn_0x2d11e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x8;
    r1 = DYMsg(arg0, @selector(isFileURL));
    if (!r1) goto label_0x2d12a0;
    r2 = DYMsg(arg0, @selector(getResourceValue:forKey:error:), &local_0x8, DYVal(NSURLIsRegularFileKey), 0);
    if (!r2) goto label_0x2d12ac;
    r3 = DYMsg(0, @selector(boolValue));
    if (!r3) goto label_0x2d12ac;
    r4 = DYMsg(arg0, @selector(getResourceValue:forKey:error:), &local_0x0, DYVal(NSURLFileSizeKey), 0);
    if (!r4) goto label_0x2d12b0;
    r5 = DYMsg(0, @selector(unsignedLongLongValue));
    if (!r5) goto label_0x2d12b0;
    r6 = DYMsg(0, @selector(unsignedLongLongValue));
    if (r6 > 0xf00000) goto label_0x2d12b0;
    r7 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:options:error:), arg0, 1, 0);
    r8 = DYMsg(r7, @selector(length));
    goto label_0x2d12b4;

label_0x2d12a0: ;
    goto label_0x2d12b0;

label_0x2d12ac: ;

label_0x2d12b0: ;
    return 0;

label_0x2d12b4: ;
    return (DYVal)DYVal();
}

// [0x2d12cc..0x2d1e14] // Refs: CAKeyframeAnimation, NSDictionary, NSMutableArray, NSNumber
DYVal hook_or_fn_0x2d12cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, tmp43;
    DYVal local_0x90, local_0xb0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8, w8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2d1300;
    r2 = DYMsg(arg0, @selector(length));
    if (r2 <= 0xf00000) goto label_0x2d1308;

label_0x2d1300: ;
    goto label_0x2d14d0;

label_0x2d1308: ;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), (v29 - 0xa0), 1);
    r4 = DYCallSDK(CGImageSourceCreateWithData, arg0, r3, (v29 - 0x98), (v29 - 0xa0));
    if (!r4) goto label_0x2d134c;
    r5 = DYCallSDK(CGImageSourceGetStatus, r4, r3, (v29 - 0x98), (v29 - 0xa0));
    if (!r5) goto label_0x2d1354;

label_0x2d134c: ;
    goto label_0x2d14cc;

label_0x2d1354: ;
    r6 = DYCallSDK(CGImageSourceGetType, r4);
    r7 = DYMsg(arg0, @selector(length));
    if (r7 < 8) goto label_0x2d139c;
    r8 = DYMsg(arg0, @selector(bytes));
    goto label_0x2d13a0;

label_0x2d139c: ;

label_0x2d13a0: ;
    r9 = DYMsg(r6, @selector(isEqual:), @"com.compuserve.gif");
    if ((0 & 1)) goto label_0x2d13d8;
    if ((r9 & 1)) goto label_0x2d13d8;
    r10 = DYMsg(@[@"public.jpeg", @"public.heic", @"public.heif"], @selector(containsObject:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    if (!r10) goto label_0x2d1498;

label_0x2d13d8: ;
    r11 = DYCallSDK(CGImageSourceGetCount, r4);
    r12 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    if ((r11 - 0x7a) < -0x79) goto label_0x2d14c0;
    if (!0) goto label_0x2d14a0;
    r13 = DYMsg(arg0, @selector(length));
    if (r13 < 33) goto label_0x2d1434;
    r14 = DYMsg(arg0, @selector(bytes));
    if ((*DYVal(r14)) == 0xa1a0a0d474e5089) goto label_0x2d159c;

label_0x2d1434: ;

label_0x2d1448: ;
    if (!0) goto label_0x2d1590;
    if (!0) goto label_0x2d18d8;
    if ((r11 - ((r11 != (0 + 1)) ? 0 : (0 != 0))) == 0) goto label_0x2d14b4;
    goto label_0x2d14c0;

label_0x2d1498: ;
    goto label_0x2d14c8;

label_0x2d14a0: ;

label_0x2d14b4: ;
    if ((r11 - 0) <= 0x78) goto label_0x2d14e8;

label_0x2d14c0: ;
    if (stack_chk_guard != v8) goto label_0x2d1e10;
    return 0;

label_0x2d14e8: ;
    if (((v10 < 2) & 1)) goto label_0x2d1500;
    if (!0) goto label_0x2d14c4;

label_0x2d1500: ;
    if (v10 != 1) goto label_0x2d1518;
    r15 = DYMsg(arg0, @selector(length));
    if (r15 > 0x500000) goto label_0x2d14c0;

label_0x2d1518: ;
    r16 = DYCallSDK(CGImageSourceCopyProperties, r4, 0);
    if (!@selector(iconOnlyMode)) goto label_0x2d1920;
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFDictionary));
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFLoopCount));
    if (!r18) goto label_0x2d18f8;
    r19 = DYMsg(r18, @selector(unsignedIntegerValue));
    if (!r19) goto label_0x2d190c;
    r20 = DYMsg(r18, @selector(unsignedIntegerValue));
    goto label_0x2d1910;

label_0x2d1590: ;
    goto label_0x2d14c4;
    r21 = DYMsg(arg0, @selector(bytes));
    r22 = DYMsg(arg0, @selector(length));
    if ((r22 - 8) < 12) goto label_0x2d18e0;
    r23 = hook_or_fn_0x2d1ee4((r21 + 8));
    r24 = DYMsg(arg0, @selector(length));
    if ((r22 - 8) < 12) goto label_0x2d1900;
    r25 = DYCallSDK(crc32, 0, ((r21 + 8) + 4), (r23 + 4));
    r26 = hook_or_fn_0x2d1ee4((((r21 + 8) + 8) + r23), ((r21 + 8) + 4), (r23 + 4));
    if ((r22 - 8) != 12) goto label_0x2d18e8;
    if (8 != 8) goto label_0x2d169c;
    if (((r24 - 8) - 12) != 0x52444849) goto label_0x2d1ddc;
    r27 = hook_or_fn_0x2d1ee4(((r21 + 8) + 8), ((r21 + 8) + 4), (r23 + 4));
    r28 = hook_or_fn_0x2d1ee4(((r21 + 8) + 12), ((r21 + 8) + 4), (r23 + 4));
    if ((r27 - 0x801) < -0x800) goto label_0x2d1ddc;
    if ((r28 - 0x801) >= -0x800) goto label_0x2d18cc;
    goto label_0x2d18e0;

label_0x2d169c: ;
    if (w8 == 0x4c546361) goto label_0x2d170c;
    if (w8 == 0x4c546366) goto label_0x2d1760;
    if (w8 == 0x54414449) goto label_0x2d186c;
    if (w8 == 0x54416466) goto label_0x2d1898;
    if (w8 != 0x444e4549) goto label_0x2d18c8;
    goto label_0x2d1dec;
    if (((0 != 0) & 1)) goto label_0x2d1ddc;
    if (r23 != 8) goto label_0x2d1900;
    r29 = hook_or_fn_0x2d1ee4(r17);
    r30 = hook_or_fn_0x2d1ee4(((r21 + 8) + 12));
    if ((r29 - 0x79) < -0x78) goto label_0x2d1448;
    goto label_0x2d18cc;

label_0x2d1760: ;
    if (r23 != 26) goto label_0x2d1ddc;
    if (!r29) goto label_0x2d1dd8;
    if ((0 + 1) > r29) goto label_0x2d1ddc;
    r31 = hook_or_fn_0x2d1ee4(r17);
    if (r31 != 0) goto label_0x2d18e8;
    r32 = hook_or_fn_0x2d1ee4((0 + 12));
    r33 = hook_or_fn_0x2d1ee4((0 + 16));
    if (!r32) goto label_0x2d18e8;
    if (!r33) goto label_0x2d18e8;
    if (r31 < 0) goto label_0x2d18e8;
    r34 = hook_or_fn_0x2d1ee4((0 + 0x14));
    if (r34 hi (r27 - r32)) goto label_0x2d18e8;
    r35 = hook_or_fn_0x2d1ee4((0 + 0x18));
    if (r35 hi (r28 - r33)) goto label_0x2d1ddc;
    if (DYVal(0)[0x20] > 2) goto label_0x2d18e0;
    if (DYVal(0)[0x21] > 1) goto label_0x2d18e0;
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 / d1));
    r37 = DYMsg(r12, @selector(addObject:), r36);
    goto label_0x2d18cc;

label_0x2d186c: ;
    if ((0 & 1)) goto label_0x2d188c;

label_0x2d188c: ;
    goto label_0x2d18c8;

label_0x2d1898: ;
    if (!(1 & 1)) goto label_0x2d1900;
    if (!(0 + 1)) goto label_0x2d1900;
    if (r23 < 4) goto label_0x2d1900;
    r38 = hook_or_fn_0x2d1ee4(r17);
    if (r38 != (0 + 1)) goto label_0x2d1900;

label_0x2d18c8: ;

label_0x2d18cc: ;
    goto label_0x2d15d4;

label_0x2d18d8: ;
    goto label_0x2d14b4;

label_0x2d18e0: ;
    goto label_0x2d1448;

label_0x2d18e8: ;
    goto label_0x2d1de4;

label_0x2d18f8: ;
    goto label_0x2d1910;

label_0x2d1900: ;

label_0x2d1904: ;
    goto label_0x2d1448;

label_0x2d190c: ;

label_0x2d1910: ;

label_0x2d1920: ;
    r39 = DYMsg(((r11 != (0 + 1)) ? 0 : (0 != 0))[0xbe0], @selector(new));
    r40 = DYMsg(((r11 != (0 + 1)) ? 0 : (0 != 0))[0xbe0], @selector(new));
    if ((0 + 1) != 1) goto label_0x2d194c;
    goto label_0x2d1970;

label_0x2d194c: ;

label_0x2d1970: ;
    r41 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), v2);
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xb0, &local_0x90, 4);
    tmp43 = ((r21 != 0) ? DYVal(kCGImagePropertyGIFUnclampedDelayTime ) : DYVal(kCGImagePropertyAPNGUnclampedDelayTime));

label_0x2d1a74: ;
    if (((r11 != (0 + 1)) ? 0 : (0 != 0)) >= ((r11 != (0 + 1)) ? 0 : (0 != 0))) goto label_0x2d1c58;
    r44 = DYCallSDK(CGImageSourceCopyPropertiesAtIndex, r4, ((r11 != (0 + 1)) ? 0 : (0 != 0)), 0);
    r45 = DYMsg(r44, @selector(objectForKeyedSubscript:), (r29 == 0));
    r46 = DYMsg(r45, @selector(unsignedIntegerValue));
    r47 = DYMsg(r44, @selector(objectForKeyedSubscript:), r28);
    r48 = DYMsg(r47, @selector(unsignedIntegerValue));
    if ((r46 - 0x801) < -0x800) goto label_0x2d1c28;
    if ((r48 - 0x801) < -0x800) goto label_0x2d1c28;
    if (0 <= 0x4000000) goto label_0x2d1b04;
    goto label_0x2d1c28;
    r49 = DYCallSDK(CGImageSourceCreateThumbnailAtIndex, r4, ((r11 != (0 + 1)) ? 0 : (0 != 0)), r42);
    if (!r49) goto label_0x2d1b24;
    r50 = DYCallSDK(CGImageSourceGetStatusAtIndex, r4, ((r11 != (0 + 1)) ? 0 : (0 != 0)), r42);
    if (!r50) goto label_0x2d1b2c;

label_0x2d1b24: ;
    goto label_0x2d1c24;

label_0x2d1b2c: ;
    r51 = DYMsg(r39, @selector(addObject:), r49);
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r53 = DYMsg(r40, @selector(addObject:), r52);
    r54 = DYMsg(r44, @selector(objectForKeyedSubscript:), (*((r21 != 0) ? DYVal(kCGImagePropertyGIFDictionary ) : DYVal(kCGImagePropertyPNGDictionary))));
    r55 = DYMsg(r54, @selector(objectForKeyedSubscript:), (*DYVal(tmp43)));
    if (!r55) goto label_0x2d1b98;
    goto label_0x2d1bb0;

label_0x2d1b98: ;
    r56 = DYMsg(r55, @selector(objectForKeyedSubscript:), (*((r21 != 0) ? DYVal(kCGImagePropertyGIFDelayTime ) : DYVal(kCGImagePropertyAPNGDelayTime))));
    if (!r29) goto label_0x2d1bdc;
    r57 = DYMsg(r12, @selector(objectAtIndexedSubscript:), 0);

label_0x2d1bdc: ;
    r58 = DYMsg(v0, @selector(doubleValue));
    if (!r29) goto label_0x2d1c10;

label_0x2d1c10: ;
    if ((((d8 + d12) <= d11) & 1)) goto label_0x2d1a74;
    goto label_0x2d1dc4;

label_0x2d1c58: ;
    r59 = DYMsg(r39, @selector(firstObject));
    r60 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:), r59);
    r61 = DYMsg(r60, @selector(imageWithRenderingMode:), 1);
    if (@selector(iconOnlyMode) < 2) goto label_0x2d1d04;
    r62 = DYMsg(r40, @selector(count));
    if (0 >= r62) goto label_0x2d1d0c;
    r63 = DYMsg(r40, @selector(objectAtIndexedSubscript:), 0);
    r64 = DYMsg(r63, @selector(doubleValue));
    r65 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 / d8));
    r66 = DYMsg(r40, @selector(setObject:atIndexedSubscript:), r65, 0);
    goto label_0x2d1cb4;

label_0x2d1d04: ;
    goto label_0x2d1dc4;

label_0x2d1d0c: ;
    r67 = DYMsg(r40, @selector(addObject:), @(9007199261256542));
    r68 = DYMsg(r39, @selector(lastObject));
    r69 = DYMsg(r39, @selector(addObject:), r68);
    r70 = DYMsg(objc_getClass("CAKeyframeAnimation"), @selector(animationWithKeyPath:), @"contents");
    r71 = DYMsg(r70, @selector(setCalculationMode:), DYVal(kCAAnimationDiscrete));
    r72 = DYMsg(r70, @selector(setValues:), r39);
    r73 = DYMsg(r70, @selector(setKeyTimes:), r40);
    r74 = DYMsg(r70, @selector(setDuration:), r40);
    r75 = DYMsg(r70, @selector(setRepeatCount:), r40);
    r76 = DYMsg(r70, @selector(setFillMode:), DYVal(kCAFillModeForwards));
    r77 = DYMsg(r70, @selector(setRemovedOnCompletion:), 0);
    r78 = DYCallSDK(objc_setAssociatedObject, r61, 0x88bb94, r70, 1);
    goto label_0x2d14c4;

label_0x2d1dd8: ;

label_0x2d1ddc: ;

label_0x2d1de4: ;
    goto label_0x2d1448;

label_0x2d1dec: ;
    goto label_0x2d1904;

label_0x2d1e10: ;

label_0x2d14c4: ;
label_0x2d14c8: ;
label_0x2d14cc: ;
label_0x2d14d0: ;
label_0x2d159c: ;
label_0x2d15d4: ;
label_0x2d170c: ;
label_0x2d1b04: ;
label_0x2d1bb0: ;
label_0x2d1c24: ;
label_0x2d1c28: ;
label_0x2d1cb4: ;
label_0x2d1dc4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveEntryImageView

@implementation DY778LiveEntryImageView

// [0x2d0d0c..0x2d0dcc]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveEntryImageView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x2d0dc0;
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setContentMode:), 1);
    r6 = DYMsg(r1, @selector(setIsAccessibilityElement:), 0);
    r7 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r9 = DYMsg(r8, @selector(addObserver:selector:name:object:), r1, @selector(pauseAnimation:), DYVal(UIApplicationWillResignActiveNotification), 0);
    r10 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r11 = DYMsg(r10, @selector(addObserver:selector:name:object:), r1, @selector(resumeAnimation:), DYVal(UIApplicationDidBecomeActiveNotification), 0);

label_0x2d0dc0: ;
    return r1;
}

// [0x2d0dcc..0x2d0df8]
- (void)pauseAnimation:(id)pauseAnimation {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(layer));
    r2 = DYMsg(r1, @selector(removeAnimationForKey:), @"entryFrames");
    return;
}

// [0x2d0df8..0x2d0dfc]
- (void)resumeAnimation:(id)resumeAnimation {
    DYMsg(self, @selector(refreshPlayback));
    return;
}

// [0x2d0dfc..0x2d0e30]
- (void)didMoveToWindow {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveEntryImageView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(refreshPlayback));
    return;
}

// [0x2d0e30..0x2d0e64]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveEntryImageView")), @selector(setHidden:), hidden);
    r2 = DYMsg(self, @selector(refreshPlayback));
    return;
}

// [0x2d0e64..0x2d0ee0]
- (void)setImage:(id)image {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(image));
    if (r1 == image) goto label_0x2d0ed4;
    r2 = DYMsg(self, @selector(layer));
    r3 = DYMsg(r2, @selector(removeAnimationForKey:), @"entryFrames");
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveEntryImageView")), @selector(setImage:), image);
    r5 = DYMsg(self, @selector(refreshPlayback));
    return;

label_0x2d0ed4: ;
    return;
}

// [0x2d0ee0..0x2d1038]
- (void)refreshPlayback {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(image));
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bb94);
    if (!r2) goto label_0x2d0f60;
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x2d0f68;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(applicationState));
    goto label_0x2d0f6c;

label_0x2d0f60: ;
    goto label_0x2d0f70;

label_0x2d0f68: ;
    if (!(0 & 1)) goto label_0x2d0fc0;

label_0x2d0f84: ;
    if (!self) goto label_0x2d0fc0;
    r6 = DYMsg(self, @selector(isHidden));
    if (!(r6 & 1)) goto label_0x2d0f98;
    goto label_0x2d0fa4;
    r7 = DYMsg(self, @selector(alpha));

label_0x2d0fa4: ;
    r8 = DYMsg(self, @selector(superview));
    if (((d0 > d8) & 1)) goto label_0x2d0f84;
    r9 = DYMsg(self, @selector(layer));
    if (!((d0 > d8) & 1)) goto label_0x2d1024;
    r10 = DYMsg(r9, @selector(animationForKey:), @"entryFrames");
    if (r10) goto label_0x2d102c;
    r11 = DYMsg(self, @selector(layer));
    r12 = DYMsg(r11, @selector(addAnimation:forKey:), r2, @"entryFrames");
    goto label_0x2d1028;

label_0x2d1024: ;
    r13 = DYMsg(v0, @selector(removeAnimationForKey:), v2);

label_0x2d102c: ;
    return;

label_0x2d0f6c: ;
label_0x2d0f70: ;
label_0x2d0f98: ;
label_0x2d0fc0: ;
label_0x2d1028: ;
    return;
}

@end
