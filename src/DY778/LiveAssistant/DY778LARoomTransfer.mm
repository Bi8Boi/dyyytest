// ============================================================================
//  DY778LARoomTransfer.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LARoomTransfer : NSObject
//  Layout    : Binary Class @ 0x884940 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 23 methods, 3 helper/hook funcs
//  Class Refs: NSError, NSNotificationCenter, NSNumber, NSProcessInfo, UIApplication
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2722f0..0x272380]
DYVal hook_or_fn_0x2722f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x10;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, arg2, arg3);
    return arg1;
}

// [0x272380..0x272610] // Refs: NSError, NSNumber
DYVal hook_or_fn_0x272380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0;
    DYVal v0, w1;
    r1 = DYMsg(arg0[0x20], @selector(received));
    if ((r1 & 1)) goto label_0x2725cc;
    r2 = DYMsg(arg0[0x20], @selector(setReceived:), 1);
    r3 = DYMsg(arg0[0x20], @selector(setTask:), 0);
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], arg0[0x40], 0, arg3);
    if (!(r4 & 1)) goto label_0x2723c8;
    goto label_0x2723e4;

label_0x2723c8: ;
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x30], arg0[0x40]);
    if (!(r5 & 1)) goto label_0x2723e0;
    goto label_0x2723e4;

label_0x2723e0: ;
    r6 = DYMsg(objc_getClass("NSError"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r6);
    if (!(r7 & 1)) goto label_0x272408;
    goto label_0x272428;

label_0x272408: ;
    r8 = DYMsg(objc_getClass("NSError"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x30], r8);
    if (!(r9 & 1)) goto label_0x272424;
    goto label_0x272428;

label_0x272424: ;
    r10 = DYMsg(arg0[0x20], @selector(account));
    r11 = hook_or_fn_0x191df0(r10);
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    if (!arg0[0x38]) goto label_0x272478;
    if (!r12) goto label_0x272478;
    r13 = (arg0[0x38][0x10])(arg0[0x38], r11);
    goto label_0x2724a0;

label_0x272478: ;
    if (!arg0[0x38]) goto label_0x2724a0;
    r14 = hook_or_fn_0x271720(@"账号已切换");
    return (arg0[0x38][0x10])(arg0[0x38], 0, r14);

label_0x2724a0: ;
    r15 = DYMsg(arg0[0x20], @selector(finished));
    if ((r15 & 1)) goto label_0x2725c4;
    r16 = DYMsg(arg0[0x20], @selector(setFinished:), 1);
    if ((r12 & 1)) goto label_0x2724d4;
    r17 = hook_or_fn_0x271720(@"账号已切换", 1);

label_0x2724d4: ;
    r18 = hook_or_fn_0x190d78(0, @"statusCode");
    r19 = hook_or_fn_0x190d78(0, @"favoriteStatusCode");
    if (r17) goto label_0x272554;
    if (arg0[0x48] != 1) goto label_0x27253c;
    if (!0) goto label_0x27253c;
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r18, r20);
    if (!(r21 & 1)) goto label_0x27253c;
    r22 = DYMsg(r18, @selector(longLongValue));
    if (!r22) goto label_0x2725d4;

label_0x27253c: ;
    r23 = hook_or_fn_0x271720(@"官方请求未成功，进度已保留，请稍后继续");

label_0x272554: ;
    r24 = DYMsg(arg0[0x20], @selector(completion));
    r25 = DYMsg(arg0[0x20], @selector(setCompletion:), 0);
    r26 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 0);

label_0x2725cc: ;
    return v0;

label_0x2725d4: ;
    if (!r19) goto label_0x2725f0;
    r27 = DYMsg(r23[0xba0], @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r19, r27);
    if (!(r28 & 1)) goto label_0x27253c;
    r29 = DYMsg(r19, @selector(longLongValue));
    if (r29) goto label_0x27253c;

label_0x2725f0: ;
    goto label_0x272554;
    if (w1 != 1) goto label_0x27260c;
    r30 = DYCallSDK(objc_begin_catch);
    r31 = DYCallSDK(objc_end_catch, r30);
    goto label_0x2724a0;

label_0x27260c: ;
    r32 = __Unwind_Resume();

label_0x2723e4: ;
label_0x272428: ;
label_0x2725c4: ;
    return (DYVal)DYVal();
}

// [0x272610..0x2726b8]
DYVal hook_or_fn_0x272610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v22;
    if (!arg0[0x38]) goto label_0x27263c;
    r1 = DYMsg(arg0[0x20], @selector(cancelled));
    if (!(r1 & 1)) goto label_0x272644;

label_0x27263c: ;
    return v0;

label_0x272644: ;
    r2 = DYMsg(v0, @selector(account));
    r3 = hook_or_fn_0x191df0(r2);
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if (!r4) goto label_0x272680;
    goto label_0x272698;

label_0x272680: ;
    r5 = hook_or_fn_0x271720(@"账号已切换");
    return (arg0[0x38][0x10])(arg0[0x38], v22, r5);
    if ((r4 & 1)) goto label_0x2726a8;
    return r2;

label_0x272698: ;
label_0x2726a8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LARoomTransfer

@implementation DY778LARoomTransfer

// [0x2726b8..0x27272c]
- (void)finishToast:(id)finishToast success:(BOOL)success {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(toastToken));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x272720;
    r3 = DYMsg(self, @selector(toastToken));
    r4 = hook_or_fn_0x192d90(@"liveJump", r3, finishToast, success);
    r5 = DYMsg(self, @selector(setToastToken:), 0);

label_0x272720: ;
    return;
}

// [0x27272c..0x2727c4]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v8;
    r1 = DYMsg(self, @selector(route));
    r2 = DYMsg(r1, @selector(cancel));
    r3 = DYMsg(self, @selector(setRoute:), 0);
    r4 = DYMsg(self, @selector(toastToken));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x272798;
    r6 = DYMsg(self, @selector(toastToken));
    r7 = hook_or_fn_0x192e34(@"liveJump", r6, 0);
    r8 = DYMsg(self, @selector(setToastToken:), 0);
    if (g_data_0x88e5f0 == self) goto label_0x2727b8;
    return;

label_0x2727b8: ;
    *(v8 + 0x5f0) = 0;
    return;

label_0x272798: ;
    return;
}

// [0x2727c4..0x272810]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LARoomTransfer")), @selector(dealloc));
    return;
}

// [0x272810..0x272a10]
- (void)check {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x28;
    DYVal v0, v2, v3;
    double d8 = 0.0, d9 = 0.0;
    if (g_data_0x88e5f0 == self) goto label_0x27283c;

label_0x272834: ;
    return;

label_0x27283c: ;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(applicationState));
    if (r2) goto label_0x272970;
    r3 = DYMsg(v0, @selector(window));
    if (!r3) goto label_0x272970;
    r4 = DYMsg(v0, @selector(account));
    r5 = hook_or_fn_0x191df0(r4);
    r6 = DYMsg(r4, @selector(isEqual:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r6) goto label_0x272964;
    r7 = DYMsg(v0, @selector(revision));
    if (r7 != g_data_0x88e660) goto label_0x272964;
    r8 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!(r8 & 1)) goto label_0x272974;
    r9 = DYMsg(v0, @selector(route));
    r10 = DYMsg(r9, @selector(arrived));
    r11 = DYMsg(v0, @selector(route));
    r12 = DYMsg(r11, @selector(finished));
    if ((r12 & 1)) goto label_0x272990;
    if (r10) goto label_0x272990;
    r13 = DYMsg(v0, @selector(route));
    r14 = DYMsg(r13, @selector(sourceAvailable));
    if (!(r14 & 1)) goto label_0x272974;
    r15 = DYMsg(v0, @selector(route));
    r16 = DYMsg(r15, @selector(error));
    if (!r16) goto label_0x2729a4;
    goto label_0x272a04;

label_0x272974: ;
    DYMsg(v0, @selector(cancel));
    return;

label_0x272990: ;
    if (!r15) goto label_0x272974;
    goto label_0x272a08;
    r17 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r18 = DYMsg(r17, @selector(systemUptime));
    r19 = DYMsg(v0, @selector(deadline));
    if (d8 >= d9) goto label_0x2729fc;
    *&local_0x28 = /* weak */ v0;
    r20 = DYCallSDK(dispatch_time, 0, 0x2faf080, @"跳转成功，已进入所选直播间", 1);
    r21 = DYCallSDK(dispatch_after, r20, dispatch_main_q, &local_0x0, 1);
    goto label_0x272834;

label_0x2729fc: ;

label_0x272a08: ;
    r22 = DYMsg(v0, @selector(finishToast:success:), v2, v3);
    goto label_0x272974;

label_0x272964: ;
label_0x272970: ;
label_0x2729a4: ;
label_0x272a04: ;
    return;
}

// [0x272a10..0x272a24]
- (id)source {
    return self->_source;
}

// [0x272a24..0x272a28]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x272a28..0x272a3c]
- (id)window {
    return self->_window;
}

// [0x272a3c..0x272a40]
- (void)setWindow:(id)window {
    self->_window = window;
    return;
}

// [0x272a40..0x272a44]
- (id)room {
    return self->_room;
}

// [0x272a44..0x272a48]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x272a48..0x272a4c]
- (id)account {
    return self->_account;
}

// [0x272a4c..0x272a50]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x272a50..0x272a54]
- (id)target {
    return self->_target;
}

// [0x272a54..0x272a58]
- (void)setTarget:(id)target {
    self->_target = target;
    return;
}

// [0x272a58..0x272a5c]
- (id)route {
    return self->_route;
}

// [0x272a5c..0x272a78]
- (void)setRoute:(id)route {
    self->_route = route;
    return;
}

// [0x272a78..0x272a7c]
- (id)toastToken {
    return self->_toastToken;
}

// [0x272a7c..0x272a80]
- (void)setToastToken:(id)toastToken {
    self->_toastToken = toastToken;
    return;
}

// [0x272a80..0x272a84]
- (double)deadline {
    return self->_deadline;
}

// [0x272a84..0x272a88]
- (void)setDeadline:(double)deadline {
    self->_deadline = deadline;
    return;
}

// [0x272a88..0x272a8c]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x272a8c..0x272a90]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}


@end
