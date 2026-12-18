// ============================================================================
//  DY778ListClearReceipt.mm
//  Subsystem : DY778 / ListClear
//  Hierarchy : DY778ListClearReceipt : NSObject
//  Layout    : Binary Class @ 0x884788 | Instance Size: 64 bytes
//  Members   : 10 ivars, 10 properties, 21 methods, 10 helper/hook funcs
//  Class Refs: IESLiveChargeAPIImpl, NSError, NSMutableArray, NSObject, NSString
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x263c18..0x263db8] // Refs: NSMutableArray
DYVal hook_or_fn_0x263c18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x20;
    DYVal stack_chk_guard, v30;
    r1 = DYCallSDK(NSSelectorFromString, @"forwardingTargetForSelector:", arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));

label_0x263c60: ;
    if (!arg0) goto label_0x263d90;
    if (0 > 4) goto label_0x263d90;
    r3 = DYMsg(r2, @selector(indexOfObjectIdenticalTo:), arg0);
    if (r3 != 9223372036854775807) goto label_0x263d7c;
    r4 = DYMsg(r2, @selector(addObject:), arg0);
    r5 = DYMsg(arg1, @selector(isEqual:), @"totalGiftWithId:");
    r6 = DYCallSDK(NSSelectorFromString, arg1, @"totalGiftWithId:");
    r7 = DYCallSDK(object_getClass, arg0, @"totalGiftWithId:");
    r8 = DYCallSDK(class_getInstanceMethod, r7, r6, @"totalGiftWithId:");
    if (!r8) goto label_0x263cf4;
    r9 = DYCallSDK(object_getClass, arg0, r6, @"totalGiftWithId:");
    r10 = hook_or_fn_0x261df4(r9, arg1, ((r5 != 0) ? DYVal("@" ) : DYVal("v")), ((r5 != 0) ? DYVal(@[@"@"] ) : DYVal(@[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"])));
    if (r10) goto label_0x263d84;
    r11 = DYCallSDK(object_getClass, arg0, arg1, ((r5 != 0) ? DYVal("@" ) : DYVal("v")), ((r5 != 0) ? DYVal(@[@"@"] ) : DYVal(@[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"])));
    r12 = DYCallSDK(class_getInstanceMethod, r11, r1, ((r5 != 0) ? DYVal("@" ) : DYVal("v")), ((r5 != 0) ? DYVal(@[@"@"] ) : DYVal(@[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"])));
    if (!r12) goto label_0x263d8c;
    r13 = DYCallSDK(method_getNumberOfArguments, r12, r1, ((r5 != 0) ? DYVal("@" ) : DYVal("v")), ((r5 != 0) ? DYVal(@[@"@"] ) : DYVal(@[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"])));
    if (r13 != 3) goto label_0x263d74;
    r14 = DYCallSDK(method_getReturnType, r12, &local_0x20, 32, ((r5 != 0) ? DYVal(@[@"@"] ) : DYVal(@[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"])));
    r15 = DYCallSDK(method_getArgumentType, r12, 2, &local_0x0, 32);
    if ("v" != 64) goto label_0x263d74;
    if ("v" != 58) goto label_0x263d74;
    r16 = DYCallSDK(NSSelectorFromString, arg1, 2, &local_0x0, 32);
    r17 = DYMsg(arg0, r1, r16);
    goto label_0x263c60;

label_0x263d74: ;
    goto label_0x263d8c;

label_0x263d7c: ;
    goto label_0x263d90;
    if (stack_chk_guard != stack_chk_guard) goto label_0x263db4;
    return r17;

label_0x263db4: ;

label_0x263cf4: ;
label_0x263d84: ;
label_0x263d8c: ;
label_0x263d90: ;
    return (DYVal)DYVal();
}

// [0x263db8..0x263e44] // Refs: NSString
DYVal hook_or_fn_0x263db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x263e28;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(class_getInstanceMethod, r1, r2, arg2, arg3);
    if (!r3) goto label_0x263e28;
    r4 = DYCallSDK(method_getTypeEncoding, r3, r2, arg2, arg3);
    if (!r4) goto label_0x263e28;
    r5 = DYCallSDK(strnlen, r4, 320, arg2, arg3);
    if (r5 > 0x13f) goto label_0x263e28;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r4);
    goto label_0x263e30;

label_0x263e28: ;
    return @"unavailable";

label_0x263e30: ;
    return (DYVal)DYVal();
}

// [0x263e44..0x263f28] // Refs: NSString
DYVal hook_or_fn_0x263e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = DYMsg(arg1, @selector(substringToIndex:), 1);
    r2 = DYMsg(r1, @selector(uppercaseString));
    r3 = DYMsg(arg1, @selector(substringFromIndex:), 1);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r5 = DYCallSDK(NSSelectorFromString, r4, arg1, @"set%@%@:", v30);
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, @"set%@%@:", v30);
    if (!(r6 & 1)) goto label_0x263f04;
    r7 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    r8 = hook_or_fn_0x2f751c(arg0, arg1, arg2, arg1);
    r9 = DYMsg(r8, @selector(isEqual:), arg2);
    goto label_0x263f08;
    if (arg1 != 1) goto label_0x263f24;
    r10 = DYCallSDK(objc_begin_catch, r8, arg1, arg2, arg1);
    r11 = DYCallSDK(objc_end_catch, r10, arg1, arg2, arg1);

label_0x263f04: ;
    return 0;

label_0x263f24: ;
    r12 = __Unwind_Resume();

label_0x263f08: ;
    return (DYVal)DYVal();
}

// [0x263f28..0x263fd8] // Refs: NSError
DYVal hook_or_fn_0x263f28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v4;
    r1 = DYMsg(arg0[0x20], @selector(class));
    r2 = DYMsg(objc_getClass("NSError"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, v4, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x263f7c;
    goto label_0x263fb0;

label_0x263f7c: ;
    if (!v4) goto label_0x263fa8;
    r4 = DYMsg(v4[0x558], @selector(errorWithDomain:code:userInfo:), @"DY778Lamp", 1, 0);
    goto label_0x263fb0;

label_0x263fa8: ;
    r5 = (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, 0);
    if (!0) goto label_0x263fc8;
    return arg2;

label_0x263fb0: ;
label_0x263fc8: ;
    return (DYVal)DYVal();
}

// [0x263fd8..0x2640f4] // Refs: IESLiveChargeAPIImpl
DYVal hook_or_fn_0x263fd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal w1;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveChargeAPIImpl"), @selector(new));
    r2 = hook_or_fn_0x261da8(r1, @"fetchLiveWalletInfoFromSituation:secUserID:extraDict:tintTags:withCompletion:", "v", @[@"@", @"@", @"@", @"@", @"@?"]);
    if (!(r2 & 1)) goto label_0x2640b8;
    r3 = DYMsg(arg0, @selector(copy));
    r4 = DYMsg(&local_0x0, @selector(copy));
    r5 = DYCallSDK(NSSelectorFromString, @"fetchLiveWalletInfoFromSituation:secUserID:extraDict:tintTags:withCompletion:", @"fetchLiveWalletInfoFromSituation:secUserID:extraDict:tintTags:withCompletion:", "v", @[@"@", @"@", @"@", @"@", @"@?"]);
    r6 = DYMsg(r1, r5, @"other");
    return r2;
    goto label_0x2640d8;
    goto label_0x2640d8;
    goto label_0x2640d8;

label_0x2640d8: ;
    if (w1 != 1) goto label_0x2640f0;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);
    goto label_0x2640bc;

label_0x2640f0: ;
    r9 = __Unwind_Resume();

label_0x2640b8: ;
label_0x2640bc: ;
    return (DYVal)DYVal();
}

// [0x2640f4..0x264194] // Refs: NSError
DYVal hook_or_fn_0x2640f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(class));
    r2 = DYMsg(objc_getClass("NSError"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x26413c;
    goto label_0x264170;

label_0x26413c: ;
    if (!arg2) goto label_0x264168;
    r4 = DYMsg(arg2[0x558], @selector(errorWithDomain:code:userInfo:), @"DY778Lamp", 2, 0);
    goto label_0x264170;

label_0x264168: ;

label_0x264170: ;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, 0);
    if (!0) goto label_0x264184;
    return arg1;

label_0x264184: ;
    return (DYVal)DYVal();
}

// [0x264194..0x264370] // Refs: NSObject
DYVal hook_or_fn_0x264194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x30, local_0x60;
    DYVal v0, v29, w10;
    return (g_data_0x88b708)(0x88b708, arg1, arg2, arg3);
    if ((g_data_0x88b708 & 1)) goto label_0x2641fc;
    if (w10) goto label_0x2641f4;

label_0x264200: ;
    if (w10) goto label_0x264200;
    r1 = DYMsg(v29[0x10], @selector(copy));
    r2 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r3 = DYMsg(&local_0x60, @selector(copy));
    r4 = DYMsg(&local_0x30, @selector(copy));
    r5 = (g_data_0x26440c[0x18])(arg1, g_data_0x88b708, g_data_0x88b708, arg3);
    r6 = __Block_object_dispose((v29 - 0x88), 8, g_data_0x88b708, arg3);
    return arg1;
    if (8 != 1) goto label_0x264368;
    r7 = DYCallSDK(objc_begin_catch, arg1, 8, g_data_0x88b708, arg3);
    return (r3[0x10])(r3, 8, g_data_0x88b708, arg3);
    r8 = DYCallSDK(objc_exception_throw, r7, 8, g_data_0x88b708, arg3);
    r9 = DYCallSDK(objc_end_catch, r8, 8, g_data_0x88b708, arg3);
    goto label_0x264368;
    goto label_0x264364;

label_0x264364: ;
    r10 = __Block_object_dispose((v29 - 0x88), 8);
    r11 = __Unwind_Resume(v0, 8);

label_0x2641f4: ;
label_0x2641fc: ;
label_0x264368: ;
    return (DYVal)DYVal();
}

// [0x264370..0x2643a0]
DYVal hook_or_fn_0x264370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9, w11;

label_0x26437c: ;
    if (w11) goto label_0x26437c;
    return (v9[0x8][0x18])(v8, v9[0x8][0x18]);
}

// [0x2643a0..0x264404]
DYVal hook_or_fn_0x2643a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal w10;
    r1 = DYCallSDK(objc_sync_enter, arg0[0x20], arg1, arg2, arg3);
    if ((arg0[0x28][0x8][0x18] & 1)) goto label_0x2643f4;
    *(arg0[0x28][0x8] + 0x18) = 1;

label_0x2643cc: ;
    if (w10) goto label_0x2643cc;
    if ((arg0[0x30] & 1)) goto label_0x2643f4;
    if (w10) goto label_0x2643ec;
    r2 = DYCallSDK(objc_sync_exit, arg0[0x20]);
    return arg0[0x20];

label_0x2643ec: ;
label_0x2643f4: ;
    return (DYVal)DYVal();
}

// [0x264404..0x264460]
DYVal hook_or_fn_0x264404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x26444c;
    r1 = (arg0[0x28][0x10])(arg0[0x28], arg1, arg2, arg3);
    return arg2;

label_0x26444c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778ListClearReceipt

@implementation DY778ListClearReceipt

// [0x264460..0x264464]
- (NSUInteger)kind {
    return self->_kind;
}

// [0x264464..0x264468]
- (void)setKind:(NSUInteger)kind {
    self->_kind = kind;
    return;
}

// [0x264468..0x26446c]
- (id)expectedIDs {
    return self->_expectedIDs;
}

// [0x26446c..0x264470]
- (void)setExpectedIDs:(id)expectedIDs {
    self->_expectedIDs = expectedIDs;
    return;
}

// [0x264470..0x264474]
- (id)failedIDs {
    return self->_failedIDs;
}

// [0x264474..0x264478]
- (void)setFailedIDs:(id)failedIDs {
    self->_failedIDs = failedIDs;
    return;
}

// [0x264478..0x26447c]
- (id /* block */)current {
    return self->_current;
}

// [0x26447c..0x264480]
- (void)setCurrent:(id /* block */)current {
    self->_current = current;
    return;
}

// [0x264480..0x264484]
- (id)task {
    return self->_task;
}

// [0x264484..0x2644a0]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x2644a0..0x2644a4]
- (BOOL)intercepted {
    return self->_intercepted;
}

// [0x2644a4..0x2644a8]
- (void)setIntercepted:(BOOL)intercepted {
    self->_intercepted = intercepted;
    return;
}

// [0x2644a8..0x2644ac]
- (BOOL)submitted {
    return self->_submitted;
}

// [0x2644ac..0x2644b0]
- (void)setSubmitted:(BOOL)submitted {
    self->_submitted = submitted;
    return;
}

// [0x2644b0..0x2644b4]
- (BOOL)received {
    return self->_received;
}

// [0x2644b4..0x2644b8]
- (void)setReceived:(BOOL)received {
    self->_received = received;
    return;
}

// [0x2644b8..0x2644bc]
- (BOOL)verified {
    return self->_verified;
}

// [0x2644bc..0x2644c0]
- (void)setVerified:(BOOL)verified {
    self->_verified = verified;
    return;
}

// [0x2644c0..0x2644c4]
- (id)failureReason {
    return self->_failureReason;
}

// [0x2644c4..0x2644c8]
- (void)setFailureReason:(id)failureReason {
    self->_failureReason = failureReason;
    return;
}


@end
