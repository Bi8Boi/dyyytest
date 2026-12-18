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
    r4 = DY_SDK_CALL(objc_exception_rethrow, r3, arg1, arg2, arg3);

label_0x2d0570: ;
    return (g_data_0x88e720)(arg0, 0, arg2);

label_0x2d057c: ;
    return arg2;
    goto label_0x2d0598;
    if (!0) goto label_0x2d059c;

label_0x2d0598: ;
    r5 = DY_SDK_CALL(objc_end_catch);
    r6 = __Unwind_Resume(arg2);
    r7 = hook_or_fn_0x53d99c(r6);
    r8 = DY_SDK_CALL(objc_begin_catch, r7);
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
    r4 = DY_SDK_CALL(objc_exception_rethrow, r3, arg1, arg2, arg3);

label_0x2d05f4: ;
    return (g_data_0x88e730)(arg0, 0, arg2);

label_0x2d0600: ;
    return arg2;
    goto label_0x2d061c;
    if (!0) goto label_0x2d0620;

label_0x2d061c: ;
    r5 = DY_SDK_CALL(objc_end_catch);
    r6 = __Unwind_Resume(arg2);
    r7 = hook_or_fn_0x53d99c(r6);
    r8 = DY_SDK_CALL(objc_begin_catch, r7);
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
    r4 = DY_SDK_CALL(objc_exception_rethrow, r3, arg1, arg2, arg3);

label_0x2d0678: ;
    return (g_data_0x88e740)(arg0, 0, arg2);

label_0x2d0684: ;
    return arg2;
    goto label_0x2d06a0;
    if (!0) goto label_0x2d06a4;

label_0x2d06a0: ;
    r5 = DY_SDK_CALL(objc_end_catch);
    r6 = __Unwind_Resume(arg2);
    r7 = hook_or_fn_0x53d99c(r6);
    r8 = DY_SDK_CALL(objc_begin_catch, r7);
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
    r4 = DY_SDK_CALL(objc_begin_catch, arg0, 0);
    r5 = hook_or_fn_0x2abff4(r1, 0);
    if (1) goto label_0x2d0730;

label_0x2d0724: ;
    return r1;

label_0x2d0730: ;
    r6 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0748;
    if (!1) goto label_0x2d074c;

label_0x2d0748: ;
    r7 = DY_SDK_CALL(objc_end_catch);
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
    r4 = DY_SDK_CALL(objc_begin_catch, arg0, 0, arg2);
    r5 = hook_or_fn_0x2abff4(r1, 0, arg2);
    if (1) goto label_0x2d07dc;
    return arg2;

label_0x2d07dc: ;
    r6 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d07f4;
    if (!1) goto label_0x2d07f8;

label_0x2d07f4: ;
    r7 = DY_SDK_CALL(objc_end_catch);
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
    r4 = DY_SDK_CALL(objc_begin_catch, arg0, 0);
    r5 = hook_or_fn_0x2abff4(r1, 0);
    if (1) goto label_0x2d0878;

label_0x2d086c: ;
    return r1;

label_0x2d0878: ;
    r6 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0890;
    if (!1) goto label_0x2d0894;

label_0x2d0890: ;
    r7 = DY_SDK_CALL(objc_end_catch);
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
    r5 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0974;
    if (!0) goto label_0x2d0978;

label_0x2d0974: ;
    r6 = DY_SDK_CALL(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DY_SDK_CALL(objc_begin_catch, r8);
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
    r5 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0a00;
    if (!0) goto label_0x2d0a04;

label_0x2d0a00: ;
    r6 = DY_SDK_CALL(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DY_SDK_CALL(objc_begin_catch, r8);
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
    r5 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0a8c;
    if (!0) goto label_0x2d0a90;

label_0x2d0a8c: ;
    r6 = DY_SDK_CALL(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DY_SDK_CALL(objc_begin_catch, r8);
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
    r5 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0b2c;
    if (!0) goto label_0x2d0b30;

label_0x2d0b2c: ;
    r6 = DY_SDK_CALL(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DY_SDK_CALL(objc_begin_catch, r8);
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
    r5 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0bb8;
    if (!0) goto label_0x2d0bbc;

label_0x2d0bb8: ;
    r6 = DY_SDK_CALL(objc_end_catch);
    r7 = __Unwind_Resume(r5);
    r8 = hook_or_fn_0x53d99c(r7);
    r9 = DY_SDK_CALL(objc_begin_catch, r8);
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
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be6b, v30, arg3);
    r3 = [(id)r2 unsignedIntegerValue];
    r4 = [NSNumber numberWithUnsignedInteger:(r3 + 1)];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6b, r4, 1);
    r6 = (g_data_0x88e7a0)(arg0, arg1, r4, 1);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be6b, r4, 1);
    r8 = [(id)r7 unsignedIntegerValue];
    r9 = [NSNumber numberWithUnsignedInteger:((cond < 0) ? 0 : (r8 - 1))];
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be6b, r9, 1);
    if (0) goto label_0x2d0cdc;
    return r9;

label_0x2d0cb8: ;
    return (g_data_0x88e7a0)(arg0, r9, g_data_0x88e7a0, v30);

label_0x2d0cdc: ;
    r11 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x2d0d00;
    r12 = DY_SDK_CALL(objc_begin_catch, r11);
    goto label_0x2d0c58;
    if (!1) goto label_0x2d0d04;

label_0x2d0d00: ;
    r13 = DY_SDK_CALL(objc_end_catch);
    r14 = __Unwind_Resume(r12);
    r15 = hook_or_fn_0x53d99c(r14);

label_0x2d0c58: ;
label_0x2d0d04: ;
    return (DYVal)DYVal();
}

// [0x2d1038..0x2d10b0] // Refs: NSUUID
DYVal hook_or_fn_0x2d1038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 length];
    if (r1 != 42) goto label_0x2d109c;
    r2 = [(id)arg0 hasPrefix:@"asset:"];
    if (!r2) goto label_0x2d109c;
    r3 = [(id)arg0 substringFromIndex:6];
    r4 = [[NSUUID alloc] initWithUUIDString:r3];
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
    r3 = [NSUUID UUID];
    r4 = [(id)r3 UUIDString];
    r5 = [@"asset:" stringByAppendingString:r4];
    r6 = hook_or_fn_0x2d1e14(r5, arg1, r4, arg3);
    if (!r6) goto label_0x2d11c0;
    r7 = [NSFileManager defaultManager];
    r8 = [(id)r6 URLByDeletingLastPathComponent];
    r9 = [(id)r7 createDirectoryAtURL:r8 withIntermediateDirectories:1 attributes:0 error:0];
    if (!r9) goto label_0x2d11b8;
    r10 = [(id)r1 writeToURL:r6 options:1 error:0];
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
    r1 = [(id)arg0 isFileURL];
    if (!r1) goto label_0x2d12a0;
    r2 = [(id)arg0 getResourceValue:&local_0x8 forKey:(*NSURLIsRegularFileKey) error:0];
    if (!r2) goto label_0x2d12ac;
    r3 = [0 boolValue];
    if (!r3) goto label_0x2d12ac;
    r4 = [(id)arg0 getResourceValue:&local_0x0 forKey:(*NSURLFileSizeKey) error:0];
    if (!r4) goto label_0x2d12b0;
    r5 = [0 unsignedLongLongValue];
    if (!r5) goto label_0x2d12b0;
    r6 = [0 unsignedLongLongValue];
    if (r6 hi 0xf00000) goto label_0x2d12b0;
    r7 = [NSData dataWithContentsOfURL:arg0 options:1 error:0];
    r8 = [(id)r7 length];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2d1300;
    r2 = [(id)arg0 length];
    if (r2 ls 0xf00000) goto label_0x2d1308;

label_0x2d1300: ;
    goto label_0x2d14d0;

label_0x2d1308: ;
    r3 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:(v29 - 0xa0) count:1];
    r4 = DY_SDK_CALL(CGImageSourceCreateWithData, arg0, r3, (v29 - 0x98), (v29 - 0xa0));
    if (!r4) goto label_0x2d134c;
    r5 = DY_SDK_CALL(CGImageSourceGetStatus, r4, r3, (v29 - 0x98), (v29 - 0xa0));
    if (!r5) goto label_0x2d1354;

label_0x2d134c: ;
    goto label_0x2d14cc;

label_0x2d1354: ;
    r6 = DY_SDK_CALL(CGImageSourceGetType, r4);
    r7 = [(id)arg0 length];
    if (r7 < 8) goto label_0x2d139c;
    r8 = [(id)arg0 bytes];
    goto label_0x2d13a0;

label_0x2d139c: ;

label_0x2d13a0: ;
    r9 = [(id)r6 isEqual:@"com.compuserve.gif"];
    if ((0 & 1)) goto label_0x2d13d8;
    if ((r9 & 1)) goto label_0x2d13d8;
    r10 = [@[@"public.jpeg", @"public.heic", @"public.heif"] containsObject:((r6 == 0) ? @"" : r6)];
    if (!r10) goto label_0x2d1498;

label_0x2d13d8: ;
    r11 = DY_SDK_CALL(CGImageSourceGetCount, r4);
    r12 = [NSMutableArray new];
    if ((r11 - 0x7a) < -0x79) goto label_0x2d14c0;
    if (!0) goto label_0x2d14a0;
    r13 = [(id)arg0 length];
    if (r13 < 33) goto label_0x2d1434;
    r14 = [(id)arg0 bytes];
    if ((*r14) == 0xa1a0a0d474e5089) goto label_0x2d159c;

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
    if ((r11 - 0) ls 0x78) goto label_0x2d14e8;

label_0x2d14c0: ;
    if ((*stack_chk_guard) != v8) goto label_0x2d1e10;
    return 0;

label_0x2d14e8: ;
    if (((v10 < 2) & 1)) goto label_0x2d1500;
    if (!0) goto label_0x2d14c4;

label_0x2d1500: ;
    if (v10 != 1) goto label_0x2d1518;
    r15 = [(id)arg0 length];
    if (r15 hi 0x500000) goto label_0x2d14c0;

label_0x2d1518: ;
    r16 = DY_SDK_CALL(CGImageSourceCopyProperties, r4, 0);
    if (!@selector(iconOnlyMode)) goto label_0x2d1920;
    r17 = [(id)r16 objectForKeyedSubscript:(*kCGImagePropertyGIFDictionary)];
    r18 = [(id)r17 objectForKeyedSubscript:(*kCGImagePropertyGIFLoopCount)];
    if (!r18) goto label_0x2d18f8;
    r19 = [(id)r18 unsignedIntegerValue];
    if (!r19) goto label_0x2d190c;
    r20 = [(id)r18 unsignedIntegerValue];
    goto label_0x2d1910;

label_0x2d1590: ;
    goto label_0x2d14c4;
    r21 = [(id)arg0 bytes];
    r22 = [(id)arg0 length];
    if ((r22 - 8) < 12) goto label_0x2d18e0;
    r23 = hook_or_fn_0x2d1ee4((r21 + 8));
    r24 = [(id)arg0 length];
    if ((r22 - 8) < 12) goto label_0x2d1900;
    r25 = DY_SDK_CALL(crc32, 0, ((r21 + 8) + 4), (r23 + 4));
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
    if ((0 + 1) hi r29) goto label_0x2d1ddc;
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
    if (0[0x20] hi 2) goto label_0x2d18e0;
    if (0[0x21] hi 1) goto label_0x2d18e0;
    r36 = [NSNumber numberWithDouble:(d0 / d1)];
    r37 = [(id)r12 addObject:r36];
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
    r39 = [((r11 != (0 + 1)) ? 0 : (0 != 0))[0xbe0] new];
    r40 = [((r11 != (0 + 1)) ? 0 : (0 != 0))[0xbe0] new];
    if ((0 + 1) != 1) goto label_0x2d194c;
    goto label_0x2d1970;

label_0x2d194c: ;

label_0x2d1970: ;
    r41 = [NSNumber numberWithUnsignedInteger:v2];
    r42 = [NSDictionary dictionaryWithObjects:&local_0xb0 forKeys:&local_0x90 count:4];
    tmp43 = ((r21 != 0) ? kCGImagePropertyGIFUnclampedDelayTime : kCGImagePropertyAPNGUnclampedDelayTime);

label_0x2d1a74: ;
    if (((r11 != (0 + 1)) ? 0 : (0 != 0)) >= ((r11 != (0 + 1)) ? 0 : (0 != 0))) goto label_0x2d1c58;
    r44 = DY_SDK_CALL(CGImageSourceCopyPropertiesAtIndex, r4, ((r11 != (0 + 1)) ? 0 : (0 != 0)), 0);
    r45 = [(id)r44 objectForKeyedSubscript:(r29 == 0)];
    r46 = [(id)r45 unsignedIntegerValue];
    r47 = [(id)r44 objectForKeyedSubscript:r28];
    r48 = [(id)r47 unsignedIntegerValue];
    if ((r46 - 0x801) < -0x800) goto label_0x2d1c28;
    if ((r48 - 0x801) < -0x800) goto label_0x2d1c28;
    if (0 ls 0x4000000) goto label_0x2d1b04;
    goto label_0x2d1c28;
    r49 = DY_SDK_CALL(CGImageSourceCreateThumbnailAtIndex, r4, ((r11 != (0 + 1)) ? 0 : (0 != 0)), r42);
    if (!r49) goto label_0x2d1b24;
    r50 = DY_SDK_CALL(CGImageSourceGetStatusAtIndex, r4, ((r11 != (0 + 1)) ? 0 : (0 != 0)), r42);
    if (!r50) goto label_0x2d1b2c;

label_0x2d1b24: ;
    goto label_0x2d1c24;

label_0x2d1b2c: ;
    r51 = [(id)r39 addObject:r49];
    r52 = [NSNumber numberWithDouble:d0];
    r53 = [(id)r40 addObject:r52];
    r54 = [(id)r44 objectForKeyedSubscript:(*((r21 != 0) ? kCGImagePropertyGIFDictionary : kCGImagePropertyPNGDictionary))];
    r55 = [(id)r54 objectForKeyedSubscript:(*tmp43)];
    if (!r55) goto label_0x2d1b98;
    goto label_0x2d1bb0;

label_0x2d1b98: ;
    r56 = [(id)r55 objectForKeyedSubscript:(*((r21 != 0) ? kCGImagePropertyGIFDelayTime : kCGImagePropertyAPNGDelayTime))];
    if (!r29) goto label_0x2d1bdc;
    r57 = [(id)r12 objectAtIndexedSubscript:0];

label_0x2d1bdc: ;
    r58 = [(id)v0 doubleValue];
    if (!r29) goto label_0x2d1c10;

label_0x2d1c10: ;
    if ((((d8 + d12) <= d11) & 1)) goto label_0x2d1a74;
    goto label_0x2d1dc4;

label_0x2d1c58: ;
    r59 = [(id)r39 firstObject];
    r60 = [UIImage imageWithCGImage:r59];
    r61 = [(id)r60 imageWithRenderingMode:1];
    if (@selector(iconOnlyMode) < 2) goto label_0x2d1d04;
    r62 = [(id)r40 count];
    if (0 >= r62) goto label_0x2d1d0c;
    r63 = [(id)r40 objectAtIndexedSubscript:0];
    r64 = [(id)r63 doubleValue];
    r65 = [NSNumber numberWithDouble:(d0 / d8)];
    r66 = [(id)r40 setObject:r65 atIndexedSubscript:0];
    goto label_0x2d1cb4;

label_0x2d1d04: ;
    goto label_0x2d1dc4;

label_0x2d1d0c: ;
    r67 = [(id)r40 addObject:@(9007199261256542)];
    r68 = [(id)r39 lastObject];
    r69 = [(id)r39 addObject:r68];
    r70 = [CAKeyframeAnimation animationWithKeyPath:@"contents"];
    r71 = [(id)r70 setCalculationMode:(*kCAAnimationDiscrete)];
    r72 = [(id)r70 setValues:r39];
    r73 = [(id)r70 setKeyTimes:r40];
    r74 = [(id)r70 setDuration:r40];
    r75 = [(id)r70 setRepeatCount:r40];
    r76 = [(id)r70 setFillMode:(*kCAFillModeForwards)];
    r77 = [(id)r70 setRemovedOnCompletion:0];
    r78 = DY_SDK_CALL(objc_setAssociatedObject, r61, 0x88bb94, r70, 1);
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x2d0dc0;
    r2 = [(id)r1 setOpaque:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setContentMode:1];
    r6 = [(id)r1 setIsAccessibilityElement:0];
    r7 = [(id)r1 setUserInteractionEnabled:0];
    r8 = NSNotificationCenter.defaultCenter;
    r9 = [(id)r8 addObserver:r1 selector:@selector(pauseAnimation:) name:(*UIApplicationWillResignActiveNotification) object:0];
    r10 = NSNotificationCenter.defaultCenter;
    r11 = [(id)r10 addObserver:r1 selector:@selector(resumeAnimation:) name:(*UIApplicationDidBecomeActiveNotification) object:0];

label_0x2d0dc0: ;
    return r1;
}

// [0x2d0dcc..0x2d0df8]
- (void)pauseAnimation:(id)pauseAnimation {
    DYVal r1, r2;
    r1 = [self layer];
    r2 = [(id)r1 removeAnimationForKey:@"entryFrames"];
    return;
}

// [0x2d0df8..0x2d0dfc]
- (void)resumeAnimation:(id)resumeAnimation {
    [self refreshPlayback];
    return;
}

// [0x2d0dfc..0x2d0e30]
- (void)didMoveToWindow {
    DYVal r1, r2;
    r1 = [super didMoveToWindow];
    r2 = [self refreshPlayback];
    return;
}

// [0x2d0e30..0x2d0e64]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2;
    r1 = [super setHidden:hidden];
    r2 = [self refreshPlayback];
    return;
}

// [0x2d0e64..0x2d0ee0]
- (void)setImage:(id)image {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self image];
    if (r1 == image) goto label_0x2d0ed4;
    r2 = [self layer];
    r3 = [(id)r2 removeAnimationForKey:@"entryFrames"];
    r4 = [super setImage:image];
    r5 = [self refreshPlayback];
    return;

label_0x2d0ed4: ;
    return;
}

// [0x2d0ee0..0x2d1038]
- (void)refreshPlayback {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self image];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bb94);
    if (!r2) goto label_0x2d0f60;
    r3 = [self window];
    if (!r3) goto label_0x2d0f68;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 applicationState];
    goto label_0x2d0f6c;

label_0x2d0f60: ;
    goto label_0x2d0f70;

label_0x2d0f68: ;
    if (!(0 & 1)) goto label_0x2d0fc0;

label_0x2d0f84: ;
    if (!self) goto label_0x2d0fc0;
    r6 = [self isHidden];
    if (!(r6 & 1)) goto label_0x2d0f98;
    goto label_0x2d0fa4;
    r7 = [self alpha];

label_0x2d0fa4: ;
    r8 = [self superview];
    if (((d0 > d8) & 1)) goto label_0x2d0f84;
    r9 = [self layer];
    if (!((d0 > d8) & 1)) goto label_0x2d1024;
    r10 = [(id)r9 animationForKey:@"entryFrames"];
    if (r10) goto label_0x2d102c;
    r11 = [self layer];
    r12 = [(id)r11 addAnimation:r2 forKey:@"entryFrames"];
    goto label_0x2d1028;

label_0x2d1024: ;
    r13 = [(id)v0 removeAnimationForKey:v2];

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
