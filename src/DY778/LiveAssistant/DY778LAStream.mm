// ============================================================================
//  DY778LAStream.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAStream : NSObject <NSURLSessionWebSocketDelegate, NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x885138 | Instance Size: 368 bytes
//  Members   : 51 ivars, 65 properties, 147 methods, 14 helper/hook funcs
//  Class Refs: DY778LABattle, DY778LAGiftLedger, NSArray, NSDate, NSDictionary, NSHTTPURLResponse, NSMutableData, NSMutableDictionary (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2b890c..0x2b8984]
DYVal hook_or_fn_0x2b890c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x20)) goto label_0x2b8978;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2b8978;
    r2 = DYMsg(*(arg0 + 0x20), @selector(reply));
    if (!r2) goto label_0x2b8978;
    r3 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!(r3 & 1)) goto label_0x2b8960;
    r4 = DYMsg(*(arg0 + 0x20), @selector(readWeb:), arg0[0x28]);
    goto label_0x2b8978;
    r5 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化", arg0[0x28], arg3);
    r6 = DYMsg(*(arg0 + 0x20), @selector(finish:error:), 0, r5);

label_0x2b8978: ;
    return *(arg0 + 0x20);

label_0x2b8960: ;
    return (DYVal)DYVal();
}

// [0x2b8984..0x2b89fc]
DYVal hook_or_fn_0x2b8984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x30);
}

// [0x2b89fc..0x2b8a7c]
DYVal hook_or_fn_0x2b89fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2b8a70;
    r2 = DYMsg(*(arg0 + 0x20), @selector(attempt));
    if (r2 != arg0[0x30]) goto label_0x2b8a70;
    r3 = DYMsg(*(arg0 + 0x20), @selector(reply));
    if (!r3) goto label_0x2b8a70;
    r4 = DYMsg(*(arg0 + 0x20), @selector(attempt));
    r5 = DYMsg(*(arg0 + 0x20), @selector(setAttempt:), (r4 + 1));
    r6 = DYMsg(*(arg0 + 0x20), @selector(nativeTask));
    r7 = hook_or_fn_0x2a77dc(r6, arg1, (r4 + 1), arg3);
    r8 = DYMsg(*(arg0 + 0x20), @selector(setNativeTask:), 0);
    r9 = DYMsg(*(arg0 + 0x20), @selector(startWeb));

label_0x2b8a70: ;
    return *(arg0 + 0x20);
}

// [0x2b8a7c..0x2b8d54]
DYVal hook_or_fn_0x2b8a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v30;
    if (!*(arg0 + 0x30)) goto label_0x2b8d48;
    r1 = DYMsg(*(arg0 + 0x30), @selector(generation));
    if (r1 != arg0[0x38]) goto label_0x2b8d48;
    r2 = DYMsg(*(arg0 + 0x30), @selector(attempt));
    if (r2 != arg0[0x40]) goto label_0x2b8d48;
    r3 = DYMsg(*(arg0 + 0x30), @selector(reply));
    if (!r3) goto label_0x2b8d48;
    r4 = DYMsg(*(arg0 + 0x30), @selector(attempt));
    r5 = DYMsg(*(arg0 + 0x30), @selector(setAttempt:), (r4 + 1));
    r6 = DYMsg(*(arg0 + 0x30), @selector(setNativeTask:), 0);
    r7 = DYMsg(*(arg0 + 0x30), @selector(current));
    if (!(r7 & 1)) goto label_0x2b8b40;
    r8 = DYMsg(*(arg0 + 0x30), @selector(params));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"room_id");
    r10 = hook_or_fn_0x2a1c1c(r9, v30, @"room_id", arg3);
    if (!arg0[0x20]) goto label_0x2b8b58;
    goto label_0x2b8b8c;
    r11 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化", @"room_id", arg3);
    r12 = DYMsg(*(arg0 + 0x30), @selector(finish:error:), 0, r11);
    goto label_0x2b8d44;

label_0x2b8b58: ;
    r13 = DYMsg(*(arg0 + 0x30), @selector(route));
    r14 = DYMsg(*(arg0 + 0x30), @selector(authenticated));
    r15 = hook_or_fn_0x2a8ce0(DYVal(0)[0x28], r13, r11, r14);

label_0x2b8b8c: ;
    r16 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"data");
    r17 = hook_or_fn_0x2a1934(r16, @"data");
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"rank_type");
    r19 = hook_or_fn_0x2a19ac(r18, @"rank_type");
    r20 = DYMsg(*(arg0 + 0x30), @selector(params));
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"rank_type");
    r22 = hook_or_fn_0x2a19ac(r21, @"rank_type");
    r23 = DYMsg(*(arg0 + 0x30), @selector(route));
    r24 = DYMsg(r23, @selector(isEqual:), @"audience");
    if (!r24) goto label_0x2b8c64;
    r25 = DYMsg(r22, @selector(length));
    if (!r25) goto label_0x2b8c64;
    r26 = DYMsg(r19, @selector(length));
    if (!r26) goto label_0x2b8c64;
    r27 = DYMsg(r19, @selector(isEqual:), r22);
    if ((r27 & 1)) goto label_0x2b8c68;
    goto label_0x2b8d34;

label_0x2b8c68: ;
    if (!r15) goto label_0x2b8d34;
    r28 = DYMsg(r15, @selector(mutableCopy));
    r29 = DYMsg(*(arg0 + 0x30), @selector(route));
    r30 = DYMsg(r29, @selector(isEqual:), @"rank");
    if (!r30) goto label_0x2b8ca4;
    r31 = DYMsg(r28, @selector(setObject:forKeyedSubscript:), @"hour_detail", @"dy778_source");

label_0x2b8ca4: ;
    r32 = DYMsg(*(arg0 + 0x30), @selector(route));
    r33 = DYMsg(r32, @selector(isEqual:), @"audience");
    if (!r33) goto label_0x2b8d20;
    r34 = DYMsg(*(arg0 + 0x30), @selector(params));
    r35 = DYMsg(r34, @selector(objectForKeyedSubscript:), @"rank_type");
    r36 = hook_or_fn_0x2a19ac(r35, @"rank_type");
    r37 = DYMsg(r28, @selector(setObject:forKeyedSubscript:), ((r36 == 0) ? DYVal(@"" ) : DYVal(r36)), @"dy778_rank_type");
    r38 = DYMsg(*(arg0 + 0x30), @selector(finish:error:), r28, 0);
    goto label_0x2b8d3c;

label_0x2b8d34: ;
    r39 = DYMsg(*(arg0 + 0x30), @selector(startWeb));

label_0x2b8d48: ;
    return *(arg0 + 0x30);

label_0x2b8b40: ;
label_0x2b8c64: ;
label_0x2b8d20: ;
label_0x2b8d3c: ;
label_0x2b8d44: ;
    return (DYVal)DYVal();
}

// [0x2b8d54..0x2b8dd4]
DYVal hook_or_fn_0x2b8d54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2b8dc0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(reply));
    if (!r2) goto label_0x2b8dcc;
    r3 = hook_or_fn_0x2b82a4(408, @"读取超时，请点击重试", arg2, arg3);
    r4 = DYMsg(*(arg0 + 0x20), @selector(finish:error:), 0, r3);

label_0x2b8dc0: ;
    return *(arg0 + 0x20);

label_0x2b8dcc: ;
    return v0;
}

// [0x2b8dd4..0x2b8e38]
DYVal hook_or_fn_0x2b8dd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2b8e24;
    r2 = DYMsg(*(arg0 + 0x20), @selector(reply));
    if (!r2) goto label_0x2b8e30;
    r3 = DYMsg(*(arg0 + 0x20), @selector(startNative:), arg0[0x28]);

label_0x2b8e24: ;
    return *(arg0 + 0x20);

label_0x2b8e30: ;
    return v0;
}

// [0x2b8e38..0x2b8ea4]
DYVal hook_or_fn_0x2b8e38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(reply));
    if (!r1) goto label_0x2b8e9c;
    r2 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化，请重新打开面板", arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x20), @selector(finish:error:), 0, r2);
    return *(arg0 + 0x20);

label_0x2b8e9c: ;
    return v0;
}

// [0x2bce60..0x2bcedc]
DYVal hook_or_fn_0x2bce60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x38);
}

// [0x2bcedc..0x2bcfc0]
DYVal hook_or_fn_0x2bcedc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!*(arg0 + 0x38)) goto label_0x2bcf50;
    r1 = DYMsg(*(arg0 + 0x38), @selector(generation));
    if (r1 != arg0[0x40]) goto label_0x2bcf50;
    r2 = DYMsg(*(arg0 + 0x38), @selector(socket));
    if (r2 != arg0[0x20]) goto label_0x2bcf50;
    r3 = DYMsg(*(arg0 + 0x38), @selector(current));
    if (!(r3 & 1)) goto label_0x2bcf44;
    if (!arg0[0x28]) goto label_0x2bcf5c;
    r4 = DYMsg(*(arg0 + 0x38), @selector(socketFailed:retry:), @"推送连接中断，点击重新连接", 1);
    goto label_0x2bcf50;

label_0x2bcf44: ;
    r5 = DYMsg(*(arg0 + 0x38), @selector(stop:), @"账号或会话已变化，请重新打开详情");

label_0x2bcf50: ;
    return *(arg0 + 0x38);

label_0x2bcf5c: ;
    r6 = DYMsg(arg0[0x30], @selector(type));
    if (r6) goto label_0x2bcf84;
    r7 = DYMsg(arg0[0x30], @selector(data));
    r8 = DYMsg(*(arg0 + 0x38), @selector(consume:), r7);
    r9 = DYMsg(*(arg0 + 0x38), @selector(generation));
    if (r9 != arg0[0x40]) goto label_0x2bcf50;
    r10 = DYMsg(*(arg0 + 0x38), @selector(socket));
    if (r10 != arg0[0x20]) goto label_0x2bcf50;
    r11 = DYMsg(*(arg0 + 0x38), @selector(receive:socket:), arg0[0x40], arg0[0x20]);
    goto label_0x2bcf50;

label_0x2bcf84: ;
    return (DYVal)DYVal();
}

// [0x2bcfc0..0x2bd024]
DYVal hook_or_fn_0x2bcfc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v0;
    if (!arg1) goto label_0x2bd020;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);

label_0x2bd020: ;
    return v0;
}

// [0x2bd024..0x2bd09c]
DYVal hook_or_fn_0x2bd024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x28), @selector(generation));
    if (r1 != arg0[0x30]) goto label_0x2bd090;
    r2 = DYMsg(*(arg0 + 0x28), @selector(socket));
    if (r2 == arg0[0x20]) goto label_0x2bd07c;
    return *(arg0 + 0x28);
    r3 = DYMsg(*(arg0 + 0x28), @selector(socketFailed:retry:), @"推送连接中断，点击重新连接", 1);

label_0x2bd090: ;
    return *(arg0 + 0x28);

label_0x2bd07c: ;
    return (DYVal)DYVal();
}

// [0x2bd09c..0x2bd114]
DYVal hook_or_fn_0x2bd09c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x20), @selector(socketOpen));
    if (!(r1 & 1)) goto label_0x2bd0f0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!(r2 & 1)) goto label_0x2bd0f8;
    r3 = hook_or_fn_0x2a65d8(@"hb", 0, 0, arg3);
    r4 = DYMsg(*(arg0 + 0x20), @selector(send:), r3);
    goto label_0x2bd104;
    r5 = DYMsg(arg1, @selector(invalidate));
    goto label_0x2bd104;

label_0x2bd0f8: ;
    r6 = DYMsg(*(arg0 + 0x20), @selector(stop:), @"会话已暂停，请重新连接");
    return arg1;

label_0x2bd0f0: ;
label_0x2bd104: ;
    return (DYVal)DYVal();
}

// [0x2bd114..0x2bd1bc]
DYVal hook_or_fn_0x2bd114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2bd164;
    r2 = DYMsg(*(arg0 + 0x20), @selector(socketAttempt));
    if (r2 != arg0[0x30]) goto label_0x2bd160;
    r3 = DYMsg(*(arg0 + 0x20), @selector(socketOpen));
    if (!(r3 & 1)) goto label_0x2bd170;

label_0x2bd164: ;
    return *(arg0 + 0x20);
    r4 = DYMsg(*(arg0 + 0x20), @selector(socket));
    if (!r4) goto label_0x2bd1b4;
    r5 = DYMsg(*(arg0 + 0x20), @selector(socketFailed:retry:), @"推送连接超时，点击重新连接", 1);
    goto label_0x2bd164;

label_0x2bd1b4: ;
    return v0;

label_0x2bd160: ;
label_0x2bd170: ;
    return (DYVal)DYVal();
}

// [0x2bd1bc..0x2bd290] // Refs: NSURL
DYVal hook_or_fn_0x2bd1bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2bd274;
    r2 = DYMsg(*(arg0 + 0x20), @selector(pollTicket));
    if (r2 != arg0[0x30]) goto label_0x2bd26c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(polling));
    if (!r3) goto label_0x2bd280;
    if (arg0[0x38] != 1) goto label_0x2bd288;
    r4 = DYMsg(*(arg0 + 0x20), @selector(socketEndpoint));
    if (r4) goto label_0x2bd250;
    r5 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"wss://webcast100-ws-web-lf.douyin.com/webcast/im/push/v2/");
    r6 = DYMsg(*(arg0 + 0x20), @selector(startSocket:), r5);
    if (r4) goto label_0x2bd260;
    goto label_0x2bd270;

label_0x2bd26c: ;

label_0x2bd270: ;

label_0x2bd274: ;
    return *(arg0 + 0x20);

label_0x2bd280: ;
    return v0;

label_0x2bd288: ;
    r7 = DYMsg(v0, @selector(startFetch));
    goto label_0x2bd274;

label_0x2bd250: ;
label_0x2bd260: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAStream

@implementation DY778LAStream

// [0x2b8ea4..0x2b9028]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x58, local_0x8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAStream")), @selector(init));
    if (!r1) goto label_0x2b8fec;
    *&local_0x58 = /* weak */ r1;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r4 = DYMsg(r2, @selector(addObserverForName:object:queue:usingBlock:), @"DY778LAWillInvalidateCredentialsNotification", 0, r3, &local_0x30);
    r5 = DYMsg(r1, @selector(setCredentialObserver:), r4);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidEnterBackgroundNotification), 0, r7, &local_0x8);
    r9 = DYMsg(r1, @selector(setBackgroundObserver:), r8);

label_0x2b8fec: ;
    return r1;
    goto label_0x2b9014;
    goto label_0x2b9010;

label_0x2b9010: ;
    goto label_0x2b9020;
    r10 = __Unwind_Resume((&local_0x30 + 0x20));

label_0x2b9014: ;
label_0x2b9020: ;
    return (id)DYVal();
}

// [0x2b9028..0x2b9060]
- (id)battle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(battle));
    return r2;
}

// [0x2b9060..0x2b9098]
- (id)teams {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(teams));
    return r2;
}

// [0x2b9098..0x2b90d0]
- (id)seats {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(seats));
    return r2;
}

// [0x2b90d0..0x2b9108]
- (id)teamScores {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(teamScores));
    return r2;
}

// [0x2b9108..0x2b9138]
- (BOOL)battleSettled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(settled));
    return r2;
}

// [0x2b9138..0x2b9164]
- (BOOL)battleFinished {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(finished));
    return r2;
}

// [0x2b9164..0x2b919c]
- (id)profiles {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(profiles));
    return r2;
}

// [0x2b919c..0x2b91d4]
- (id)updated {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(snapshot));
    r2 = DYMsg(r1, @selector(updated));
    return r2;
}

// [0x2b91d4..0x2b9290]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(room));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2b926c;
    r3 = hook_or_fn_0x2b5f24(r2);
    if (!r3) goto label_0x2b926c;
    r4 = DYMsg(self, @selector(owner));
    r5 = hook_or_fn_0x191df0(r4);
    r6 = DYMsg(r4, @selector(isEqual:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r6) goto label_0x2b9274;
    r7 = DYMsg(self, @selector(revision));
    if (r7 != g_data_0x88e660) goto label_0x2b9274;
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(applicationState));
    goto label_0x2b9278;

label_0x2b926c: ;
    goto label_0x2b9280;

label_0x2b9274: ;
    return 0;

label_0x2b9278: ;
label_0x2b9280: ;
    return (BOOL)DYVal();
}

// [0x2b9290..0x2b936c]
- (BOOL)receiving {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x2b92c0;
    r2 = DYMsg(self, @selector(socketOpen));
    if (!(r2 & 1)) goto label_0x2b92c8;
    goto label_0x2b9354;

label_0x2b92c0: ;
    goto label_0x2b9354;

label_0x2b92c8: ;
    r3 = DYMsg(0, @selector(nativeUpdated));
    if (!r3) goto label_0x2b930c;
    r4 = DYMsg(0, @selector(nativeUpdated));
    r5 = DYMsg(r4, @selector(timeIntervalSinceNow));
    if (d0 <= -30) goto label_0x2b930c;
    goto label_0x2b934c;

label_0x2b930c: ;
    r6 = DYMsg(1, @selector(httpUpdated));
    if (!r6) goto label_0x2b9360;
    r7 = DYMsg(1, @selector(httpUpdated));
    r8 = DYMsg(r7, @selector(timeIntervalSinceNow));
    if (!r3) goto label_0x2b9350;

label_0x2b9354: ;
    return (d0 > -15);

label_0x2b9360: ;
    if (r3) goto label_0x2b934c;
    goto label_0x2b9350;

label_0x2b934c: ;
label_0x2b9350: ;
    return (BOOL)DYVal();
}

// [0x2b936c..0x2b940c]
- (BOOL)connecting {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(preparing));
    if (!(r1 & 1)) goto label_0x2b9390;
    goto label_0x2b9400;

label_0x2b9390: ;
    r2 = DYMsg(1, @selector(socket));
    if (!r2) goto label_0x2b93b0;
    r3 = DYMsg(1, @selector(socketOpen));
    if (!r3) goto label_0x2b93e8;
    r4 = DYMsg(1, @selector(polling));
    if (!r4) goto label_0x2b93e0;
    r5 = DYMsg(1, @selector(fetchTask));
    if (!r5) goto label_0x2b93d8;
    r6 = DYMsg(1, @selector(fetchFailures));
    if (!r6) goto label_0x2b93f0;

label_0x2b93d8: ;
    goto label_0x2b93f8;

label_0x2b93e0: ;
    goto label_0x2b93fc;

label_0x2b93e8: ;
    goto label_0x2b93fc;
    r7 = DYMsg(1, @selector(receiving));

label_0x2b9400: ;
    return 1;

label_0x2b93b0: ;
label_0x2b93f0: ;
label_0x2b93f8: ;
label_0x2b93fc: ;
    return (BOOL)DYVal();
}

// [0x2b940c..0x2b9480]
- (void)emit {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(notificationPending));
    if ((r1 & 1)) goto label_0x2b9478;
    r2 = DYMsg(self, @selector(setNotificationPending:), 1);
    r3 = DYMsg(self, @selector(generation));
    *(v29 - 0x28) = /* weak */ self;
    r4 = DYCallSDK(dispatch_time, 0, 0xee6b280, 1);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, &local_0x8);

label_0x2b9478: ;
    return;
}

// [0x2b9480..0x2b9518]
- (void)endSocket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(socketAttempt));
    r2 = DYMsg(self, @selector(setSocketAttempt:), (r1 + 1));
    r3 = DYMsg(self, @selector(setSocketOpen:), 0);
    r4 = DYMsg(self, @selector(heartbeat));
    r5 = DYMsg(r4, @selector(invalidate));
    r6 = DYMsg(self, @selector(setHeartbeat:), 0);
    r7 = DYMsg(self, @selector(socket));
    r8 = DYMsg(self, @selector(setSocket:), 0);
    r9 = DYMsg(r7, @selector(cancelWithCloseCode:reason:), 1000, 0);
    r10 = DYMsg(self, @selector(session));
    r11 = DYMsg(self, @selector(setSession:), 0);
    r12 = DYMsg(r10, @selector(invalidateAndCancel));
    return;
}

// [0x2b9518..0x2b9578]
- (void)endFetch {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(fetchTask));
    r2 = DYMsg(r1, @selector(cancel));
    r3 = DYMsg(self, @selector(setFetchTask:), 0);
    r4 = DYMsg(self, @selector(setFetchData:), 0);
    r5 = DYMsg(self, @selector(fetchSession));
    r6 = DYMsg(self, @selector(setFetchSession:), 0);
    r7 = DYMsg(r5, @selector(invalidateAndCancel));
    return;
}

// [0x2b9578..0x2b96c8]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(preparationTicket));
    r4 = DYMsg(self, @selector(setPreparationTicket:), (r3 + 1));
    r5 = DYMsg(self, @selector(pollTicket));
    r6 = DYMsg(self, @selector(setPollTicket:), (r5 + 1));
    r7 = DYMsg(self, @selector(setPolling:), 0);
    r8 = DYMsg(self, @selector(setWarming:), 0);
    r9 = DYMsg(self, @selector(setPreparing:), 0);
    r10 = DYMsg(self, @selector(setNotificationPending:), 0);
    r11 = DYMsg(self, @selector(endFetch));
    r12 = DYMsg(self, @selector(endSocket));
    r13 = DYMsg(self, @selector(nativeObserver));
    if (!r13) goto label_0x2b9634;
    r14 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r15 = DYMsg(self, @selector(nativeObserver));
    r16 = DYMsg(r14, @selector(removeObserver:), r15);
    r17 = DYMsg(self, @selector(setNativeObserver:), 0);
    r18 = hook_or_fn_0x2a7834(0, 0);
    r19 = DYMsg(self, @selector(setPkActive:), 0);
    r20 = DYMsg(self, @selector(setPkUpdated:), 0);
    r21 = DYMsg(self, @selector(setPkClock:), 0);
    r22 = DYMsg(self, @selector(setRoomScoreOrder:), 0);
    r23 = DYMsg(self, @selector(setRoomScoreTimes:), 0);
    r24 = DYMsg(self, @selector(setGiftLedger:), 0);
    r25 = DYMsg(self, @selector(setSnapshot:), 0);
    r26 = DYMsg(self, @selector(setMessageKeys:), 0);
    r27 = DYMsg(self, @selector(setAudienceScores:), 0);
    r28 = DYMsg(self, @selector(setRoomScores:), 0);
    r29 = DYMsg(self, @selector(setNativeUpdated:), 0);
    r30 = DYMsg(self, @selector(setHttpUpdated:), 0);
    r31 = DYMsg(self, @selector(setRoom:), 0);
    r32 = DYMsg(self, @selector(setVisitorID:), 0);
    r33 = DYMsg(self, @selector(setAudienceAnchor:), 0);
    DYMsg(self, @selector(setStatus:), @"连接已暂停，点击重新连接");
    return;

label_0x2b9634: ;
    return;
}

// [0x2b96c8..0x2b96f8]
- (void)stop:(id)stop {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(close));
    r2 = DYMsg(self, @selector(setStatus:), stop);
    DYMsg(self, @selector(emit));
    return;
}

// [0x2b96f8..0x2b9700]
- (void)connectRoom:(id)connectRoom {
    DYMsg(self, @selector(openRoom:audience:), connectRoom, 0);
    return;
}

// [0x2b9700..0x2b9708]
- (void)connectAudienceRoom:(id)connectAudienceRoom {
    DYMsg(self, @selector(connectAudienceRoom:anchor:), connectAudienceRoom, 0);
    return;
}

// [0x2b9708..0x2b975c]
- (void)connectAudienceRoom:(id)connectAudienceRoom anchor:(id)anchor {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(openRoom:audience:), connectAudienceRoom, 1);
    r2 = hook_or_fn_0x2a1c1c(anchor, connectAudienceRoom, 1);
    r3 = DYMsg(self, @selector(setAudienceAnchor:), r2);
    DYMsg(self, @selector(mergeAudienceScores));
    return;
}

// [0x2b975c..0x2b9ba4]
- (void)openRoom:(id)openRoom audience:(BOOL)audience {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x40, local_0x78, local_0x8;
    DYVal v0, v2, v29;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(room));
    r2 = DYMsg(openRoom, @selector(isEqual:), r1);
    if (!(r2 & 1)) goto label_0x2b9820;
    r3 = DYMsg(self, @selector(current));
    if (!r3) goto label_0x2b9824;
    r4 = DYMsg(self, @selector(connecting));
    if ((r4 & 1)) goto label_0x2b97bc;
    r5 = DYMsg(self, @selector(receiving));
    if ((r5 & 1)) goto label_0x2b97bc;
    r6 = DYMsg(self, @selector(polling));
    if (!r6) goto label_0x2b9978;
    r7 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r8 = DYMsg(r7, @selector(systemUptime));
    r9 = DYMsg(self, @selector(polling));
    if (!r9) goto label_0x2b9b34;
    r10 = DYMsg(self, @selector(fetchTask));
    if (r10) goto label_0x2b9818;
    r11 = DYMsg(self, @selector(socket));
    if (r11) goto label_0x2b9814;
    r12 = DYMsg(self, @selector(preparing));
    if (!(r12 & 1)) goto label_0x2b9b40;

label_0x2b9814: ;

label_0x2b9818: ;
    goto label_0x2b9b34;
    r13 = DYMsg(self, @selector(close));
    r14 = hook_or_fn_0x2a1c1c(openRoom);
    r15 = DYMsg(self, @selector(setRoom:), r14);
    r16 = DYMsg(self, @selector(setAudienceMode:), r11);
    r17 = DYMsg(self, @selector(setAudienceClock:), 0);
    r18 = hook_or_fn_0x191df0(r17, 0);
    r19 = DYMsg(self, @selector(setOwner:), ((r18 == 0) ? DYVal(@"" ) : DYVal(r18)));
    r20 = DYMsg(self, @selector(setRevision:), g_data_0x88e660);
    r21 = DYMsg(objc_getClass("DY778LABattle"), @selector(new));
    r22 = DYMsg(self, @selector(setSnapshot:), r21);
    r23 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r24 = DYMsg(self, @selector(setMessageKeys:), r23);
    r25 = DYMsg(self, @selector(room));
    r26 = DYMsg(DYMsg(objc_getClass("DY778LAGiftLedger"), @selector(alloc)), @selector(initWithRoom:), r25);
    r27 = DYMsg(self, @selector(setGiftLedger:), r26);
    r28 = DYMsg(self, @selector(setFallbackUsed:), 0);
    r29 = DYMsg(self, @selector(setFetchFailures:), 0);
    r30 = DYMsg(self, @selector(setPollInterval:), 0);
    r31 = DYMsg(self, @selector(setCursor:), @"");
    r32 = DYMsg(self, @selector(setInternalExt:), @"");
    r33 = DYMsg(self, @selector(setCursorRevision:), 0);
    r34 = DYMsg(self, @selector(setHeartbeatInterval:), 0);
    r35 = DYCallSDK(arc4random, r34, 0);
    r36 = DYCallSDK(arc4random, r35, 0);
    r37 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"73%017llu");
    r38 = DYMsg(self, @selector(setWebID:), r37);

label_0x2b9978: ;
    r39 = DYMsg(self, @selector(room));
    if (!r39) goto label_0x2b9b14;
    r40 = DYMsg(self, @selector(current));
    if (!(r40 & 1)) goto label_0x2b9b28;
    r41 = DYMsg(self, @selector(generation));
    *(v29 - 0x68) = /* weak */ self;
    r42 = DYMsg(self, @selector(nativeObserver));
    if (r42) goto label_0x2b9a60;
    r43 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r44 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r45 = DYMsg(r43, @selector(addObserverForName:object:queue:usingBlock:), @"DY778LANativeMessageNotification", 0, r44, &local_0x78);
    r46 = DYMsg(self, @selector(setNativeObserver:), r45);
    r47 = hook_or_fn_0x2a7834(1, (v29 - 0x68), r45, 0);

label_0x2b9a60: ;
    r48 = DYMsg(self, @selector(preparationTicket));
    r49 = DYMsg(self, @selector(setPreparationTicket:), (r48 + 1));
    r50 = DYMsg(self, @selector(setPreparing:), 1);
    r51 = DYMsg(self, @selector(setStatus:), @"正在准备直播会话…");
    r52 = DYMsg(self, @selector(emit));
    r53 = DYCallSDK(dispatch_time, 0, 0x773594000, @"正在准备直播会话…");
    r54 = DYCallSDK(dispatch_after, r53, dispatch_main_q, &local_0x40);
    r55 = hook_or_fn_0x2b637c(&local_0x8, (v29 - 0x68), &local_0x40);
    goto label_0x2b9b34;

label_0x2b9b14: ;
    r56 = DYMsg(&local_0x8, @selector(setStatus:), @"请确认主播正在直播");
    r57 = DYMsg(&local_0x8, @selector(emit));
    goto label_0x2b9b34;

label_0x2b9b28: ;
    r58 = DYMsg(&local_0x8, @selector(stop:), @"直播会话暂不可用，请稍后重试");
    return;

label_0x2b9b40: ;
    r59 = DYMsg(&local_0x8, @selector(lastManualRetry));
    if ((d8 - d0) < 2) goto label_0x2b9b34;
    r60 = DYMsg(&local_0x8, @selector(setLastManualRetry:), v2);
    r61 = DYMsg(&local_0x8, @selector(pollTicket));
    r62 = DYMsg(&local_0x8, @selector(setPollTicket:), (r61 + 1));
    r63 = DYMsg(&local_0x8, @selector(startFetch));
    goto label_0x2b9b34;
    goto label_0x2b9b8c;

label_0x2b9b8c: ;
    goto label_0x2b9b9c;
    goto label_0x2b9b98;

label_0x2b9b98: ;
    r64 = __Unwind_Resume(v0);

label_0x2b97bc: ;
label_0x2b9820: ;
label_0x2b9824: ;
label_0x2b9b34: ;
label_0x2b9b9c: ;
    return;
}

// [0x2b9ba4..0x2b9e68]
- (id)baseQuery {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8, local_0xe0;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(visitorID));
    r2 = DYMsg(self, @selector(webID));
    r3 = DYMsg(self, @selector(room));
    r4 = DYMsg(self, @selector(cursor));
    r5 = DYMsg(self, @selector(internalExt));
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xe0, &local_0x8, 27);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2b9e64;
    return r6;

label_0x2b9e64: ;
    return (id)DYVal();
}

// [0x2b9e68..0x2ba0f0]
- (void)startFetch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    r1 = DYMsg(self, @selector(fetchTask));
    if (!r1) goto label_0x2b9ea0;

label_0x2b9e94: ;
    return;

label_0x2b9ea0: ;
    r2 = DYMsg(self, @selector(polling));
    if ((r2 & 1)) goto label_0x2b9eb8;
    r3 = DYMsg(self, @selector(warming));
    if (!r3) goto label_0x2ba0e8;
    r4 = DYMsg(self, @selector(current));
    if (!r4) goto label_0x2ba0e0;
    r5 = DYMsg(self, @selector(cursorRevision));
    r6 = DYMsg(self, @selector(setFetchCursorRevision:), r5);
    r7 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://live.douyin.com/webcast/im/fetch/");
    r8 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r9 = DYMsg(r8, @selector(setURLCache:), 0);
    r10 = DYMsg(r8, @selector(setURLCredentialStorage:), 0);
    r11 = DYMsg(r8, @selector(setTimeoutIntervalForRequest:), 0);
    r12 = DYMsg(r8, @selector(setTimeoutIntervalForResource:), 0);
    r13 = hook_or_fn_0x2b5f2c(r8, r7, 0);
    r14 = DYMsg(r7, @selector(absoluteString));
    r15 = DYMsg(self, @selector(fetchQuery));
    r16 = hook_or_fn_0x2b832c(r15, r7, 0);
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@?%@");
    r18 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r17);
    r19 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r18);
    r20 = DYMsg(r19, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36", @"User-Agent");
    r21 = DYMsg(r19, @selector(setValue:forHTTPHeaderField:), @"https://live.douyin.com/", @"Referer");
    r22 = DYMsg(r19, @selector(setValue:forHTTPHeaderField:), @"application/x-protobuf, application/octet-stream, application/json", @"Accept");
    r23 = hook_or_fn_0x2b8864(r19, r8, r7, @"Accept");
    r24 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r25 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:delegate:delegateQueue:), r8, self, r24);
    r26 = DYMsg(self, @selector(setFetchSession:), r25);
    r27 = DYMsg(objc_getClass("NSMutableData"), @selector(new));
    r28 = DYMsg(self, @selector(setFetchData:), r27);
    r29 = DYMsg(self, @selector(fetchSession));
    r30 = DYMsg(r29, @selector(dataTaskWithRequest:), r19);
    r31 = DYMsg(self, @selector(setFetchTask:), r30);
    r32 = DYMsg(self, @selector(receiving));
    if ((r32 & 1)) goto label_0x2ba0b4;
    r33 = DYMsg(self, @selector(snapshot));
    r34 = DYMsg(r33, @selector(updated));
    if (r34) goto label_0x2ba0b4;
    r35 = DYMsg(self, @selector(setStatus:), @"正在获取直播消息…");

label_0x2ba0b4: ;
    r36 = DYMsg(self, @selector(emit));
    r37 = DYMsg(self, @selector(fetchTask));
    r38 = DYMsg(r37, @selector(resume));
    goto label_0x2b9e94;

label_0x2ba0e0: ;
    return;

label_0x2ba0e8: ;
    goto label_0x2b9e94;

label_0x2b9eb8: ;
    return;
}

// [0x2ba0f0..0x2ba12c]
- (id)fetchQuery {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(baseQuery));
    r2 = DYMsg(r1, @selector(mutableCopy));
    r3 = DYMsg(r2, @selector(addEntriesFromDictionary:), @{@"endpoint": @"live_pc", @"fetch_rule": @"1", @"insert_task_id": @"", @"last_rtt": @"2000", @"live_reason": @"", @"msToken": @"", @"resp_content_type": @"protobuf", @"support_wrds": @"1"});
    return r2;
}

// [0x2ba12c..0x2ba3b4]
- (void)fetchFinished:(id)fetchFinished {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x48, local_0x8;
    DYVal v0, v8;
    r1 = DYMsg(self, @selector(warming));
    r2 = DYMsg(self, @selector(setWarming:), 0);
    if (!fetchFinished) goto label_0x2ba198;
    r3 = DYMsg(self, @selector(socketOpen));
    if (!r3) goto label_0x2ba198;
    r4 = DYMsg(self, @selector(fetchCursorRevision));
    r5 = DYMsg(self, @selector(cursorRevision));
    if (r4 == r5) goto label_0x2ba198;
    r6 = DYMsg(fetchFinished, @selector(mutableCopy));
    r7 = DYMsg(r6, @selector(removeObjectsForKeys:), @[@"cursor", @"internal_ext"]);

label_0x2ba198: ;
    r8 = DYMsg(self, @selector(endFetch));
    r9 = DYMsg(self, @selector(current));
    if (!(r9 & 1)) goto label_0x2ba238;
    r10 = DYMsg(self, @selector(polling));
    if (!(v8 & 1)) goto label_0x2ba3a8;
    if (!r6) goto label_0x2ba248;
    r11 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r12 = DYMsg(self, @selector(setHttpUpdated:), r11);
    r13 = DYMsg(self, @selector(setFetchFailures:), 0);
    r14 = DYMsg(self, @selector(consumeEnvelope:acknowledge:), r6, 0);
    r15 = DYMsg(self, @selector(snapshot));
    r16 = DYMsg(r15, @selector(updated));
    if (!r16) goto label_0x2ba29c;
    r17 = DYMsg(self, @selector(snapshot));
    r18 = DYMsg(r17, @selector(status));
    goto label_0x2ba2a4;

label_0x2ba238: ;
    r19 = DYMsg(self, @selector(stop:), @"会话已变化，请重新打开详情");
    goto label_0x2ba3a8;
    r20 = DYMsg(self, @selector(fetchFailures));
    r21 = DYMsg(self, @selector(setFetchFailures:), (r20 + 1));
    r22 = DYMsg(self, @selector(receiving));
    if ((r22 & 1)) goto label_0x2ba2c0;
    r23 = DYMsg(self, @selector(snapshot));
    r24 = DYMsg(r23, @selector(updated));
    r25 = DYMsg(self, @selector(setStatus:), ((r24 == 0) ? DYVal(@"直播消息暂未返回，正在重试…" ) : DYVal(@"连接暂未恢复，保留最后快照")));
    goto label_0x2ba2b8;

label_0x2ba29c: ;
    r26 = DYMsg(self, @selector(setStatus:), @"已接入直播消息，等待本场榜单");
    if (!r24) goto label_0x2ba2b8;
    r27 = DYMsg(self, @selector(emit));
    if (!r1) goto label_0x2ba2d0;
    r28 = DYMsg(self, @selector(polling));
    if (!r28) goto label_0x2ba3a8;

label_0x2ba2d0: ;
    if (!r6) goto label_0x2ba2e4;
    r29 = DYMsg(self, @selector(pollInterval));
    goto label_0x2ba338;

label_0x2ba2e4: ;
    r30 = DYMsg(v0, @selector(fetchFailures));
    r31 = DYMsg(self, @selector(fetchFailures));
    if (r31 < 3) goto label_0x2ba338;
    r32 = DYMsg(self, @selector(fetchFailures));
    goto label_0x2ba33c;

label_0x2ba338: ;
    r33 = DYMsg(self, @selector(generation));
    r34 = DYMsg(self, @selector(pollTicket));
    r35 = DYMsg(self, @selector(setPollTicket:), (r34 + 1));
    *&local_0x48 = /* weak */ self;
    r36 = DYCallSDK(dispatch_time, 0, self, (r34 + 1));
    r37 = DYCallSDK(dispatch_after, r36, dispatch_main_q, &local_0x8);
    return;

label_0x2ba248: ;
label_0x2ba2a4: ;
label_0x2ba2b8: ;
label_0x2ba2c0: ;
label_0x2ba33c: ;
label_0x2ba3a8: ;
    return;
}

// [0x2ba3b4..0x2bab24]
- (void)startSocket:(id)startSocket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x100, local_0x18, local_0x50, local_0x98, local_0xe0;
    DYVal stack_chk_guard, v10, v11, v12, v13, v15, v16, v29, v30, v8, v9, w10, w8;
    r1 = DYMsg(self, @selector(endSocket));
    r2 = DYMsg(self, @selector(current));
    if (!(r2 & 1)) goto label_0x2ba658;
    r3 = DYMsg(startSocket, @selector(absoluteString));
    r4 = hook_or_fn_0x2a8b1c(r3, v30, startSocket);
    if (!r4) goto label_0x2baad8;
    r5 = DYMsg(self, @selector(setPreparing:), 0);
    r6 = DYMsg(self, @selector(setSocketEndpoint:), r4);
    r7 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithURL:resolvingAgainstBaseURL:), r4, 0);
    r8 = DYMsg(r7, @selector(setScheme:), @"https");
    r9 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r10 = DYMsg(r9, @selector(setURLCache:), 0);
    r11 = DYMsg(r9, @selector(setURLCredentialStorage:), 0);
    r12 = DYMsg(r9, @selector(setTimeoutIntervalForRequest:), 0);
    r13 = DYMsg(r7, @selector(URL));
    r14 = hook_or_fn_0x2b5f2c(r9, r13, 0, 0);
    r15 = DYMsg(self, @selector(baseQuery));
    r16 = DYMsg(r15, @selector(mutableCopy));
    r17 = DYMsg(self, @selector(room));
    r18 = DYMsg(self, @selector(webID));
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"live_id=1,aid=6383,version_code=180800,webcast_sdk_version=1.0.15,room_id=%@,sub_room_id=,sub_channel_id=,did_rule=3,user_unique_id=%@,device_platform=web,device_type=,ac=,identity=audience");
    r20 = DYMsg(r19, @selector(dataUsingEncoding:), 4);
    r21 = DYMsg(r20, @selector(bytes));
    r22 = DYMsg(r20, @selector(length));
    r23 = DYCallSDK(CC_MD5, r21, r22, (v29 - 0x70), 0);
    r24 = DYCallSDK(CC_MD5, (v29 - 0x70), 16, (v29 - 0x90), 0);
    r25 = DYCallSDK(CC_MD5, "", 0, (v29 - 0x80), 0);
    g_data_0x88bb90 = (g_data_0x88bb90 + 1);
    r26 = DYCallSDK(arc4random_uniform, 256, 0, (v29 - 0x80), 0);

label_0x2ba63c: ;
    if (v8 == 9) goto label_0x2ba67c;
    goto label_0x2ba63c;

label_0x2ba658: ;
    r27 = DYMsg(self, @selector(stop:), @"会话已变化，请重新打开详情");
    if (stack_chk_guard != v8) goto label_0x2bab08;
    return;
    r28 = DYCallSDK(arc4random_uniform, 256, @"会话已变化，请重新打开详情");

label_0x2ba68c: ;
    if (v8 == 0x100) goto label_0x2ba6a0;
    v9[v8] = w8;
    goto label_0x2ba68c;

label_0x2ba6a0: ;

label_0x2ba6ac: ;
    if (v8 == 0x100) goto label_0x2ba6dc;
    v9[v8] = v9[v12];
    v9[v12] = v9[v8];
    goto label_0x2ba6ac;

label_0x2ba6dc: ;
    r29 = DYCallSDK(arc4random_uniform, 100);

label_0x2ba714: ;
    if (v8 == 10) goto label_0x2ba764;
    v11[(w10 + 1)] = v11[v15];
    v11[v15] = v11[(w10 + 1)];
    *((v13 + v8) + 0x2) = v11[(v11[(w10 + 1)] + v11[(w10 + 1)])];
    goto label_0x2ba714;

label_0x2ba764: ;

label_0x2ba784: ;
    if (v8 > 11) goto label_0x2ba7e4;
    *v9 = v11[v11[(*(v10 + v8))]];
    *(v9 + 0x1) = v11[(v10 + v8)[0x2]];
    *(v9 + 0x2) = v11[v16];
    goto label_0x2ba784;

label_0x2ba7e4: ;
    r30 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), &local_0xe0);
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x98, &local_0x50, 9);
    r32 = DYMsg(r16, @selector(addEntriesFromDictionary:), r31);
    r33 = DYMsg(r4, @selector(absoluteString));
    r34 = hook_or_fn_0x2b832c(r16, r31, &local_0x50);
    r35 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@?%@");
    r36 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r35);
    r37 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r36);
    r38 = DYMsg(r37, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36", @"User-Agent");
    r39 = DYMsg(r37, @selector(setValue:forHTTPHeaderField:), @"https://live.douyin.com", @"Origin");
    r40 = DYMsg(r37, @selector(setValue:forHTTPHeaderField:), @"https://live.douyin.com/", @"Referer");
    r41 = DYMsg(r7, @selector(URL));
    r42 = hook_or_fn_0x2b8864(r37, r9, r41, @"Referer");
    r43 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r44 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:delegate:delegateQueue:), r9, self, r43);
    r45 = DYMsg(self, @selector(setSession:), r44);
    r46 = DYMsg(self, @selector(session));
    r47 = DYMsg(r46, @selector(webSocketTaskWithRequest:), r37);
    r48 = DYMsg(self, @selector(setSocket:), r47);
    r49 = DYMsg(self, @selector(socket));
    r50 = DYMsg(r49, @selector(setMaximumMessageSize:), 0x400000);
    r51 = DYMsg(self, @selector(snapshot));
    r52 = DYMsg(r51, @selector(updated));
    if (!(r52 == 0)) goto label_0x2ba9fc;
    r53 = DYMsg(self, @selector(audienceMode));
    r54 = DYMsg(self, @selector(setStatus:), ((r53 != 0) ? DYVal(@"正在连接观众贡献推送…" ) : DYVal(@"正在连接本场 PK 推送…")));

label_0x2ba9fc: ;
    r55 = DYMsg(self, @selector(emit));
    r56 = DYMsg(self, @selector(socket));
    r57 = DYMsg(r56, @selector(resume));
    r58 = DYMsg(self, @selector(generation));
    r59 = DYMsg(self, @selector(socket));
    r60 = DYMsg(self, @selector(receive:socket:), r58, r59);
    *&local_0x100 = /* weak */ self;
    r61 = DYMsg(self, @selector(generation));
    r62 = DYMsg(self, @selector(socketAttempt));
    r63 = DYCallSDK(dispatch_time, 0, 0x218711a00, r58, r59);
    r64 = DYCallSDK(dispatch_after, r63, dispatch_main_q, &local_0x18, r59);
    if (stack_chk_guard != &hook_or_fn_0x2bd114) goto label_0x2bab08;
    return;
    if (stack_chk_guard != &hook_or_fn_0x2bd114) goto label_0x2bab08;
    DYMsg(r62, @selector(socketFailed:retry:), @"未取得可用的推送连接，请重试", 0);
    return;

label_0x2bab08: ;
    goto label_0x2bab10;

label_0x2bab10: ;
    goto label_0x2bab20;
    r65 = __Unwind_Resume(&local_0x100);

label_0x2ba67c: ;
label_0x2baad8: ;
label_0x2bab20: ;
    return;
}

// [0x2bab24..0x2baca0]
- (void)socketFailed:(id)socketFailed retry:(BOOL)retry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r22, r23, r24, tmp21;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(giftLedger));
    r2 = DYMsg(r1, @selector(markGap));
    r3 = DYMsg(self, @selector(socketEndpoint));
    r4 = DYMsg(self, @selector(endFetch));
    r5 = DYMsg(self, @selector(endSocket));
    r6 = DYMsg(self, @selector(setWarming:), 0);
    r7 = DYMsg(self, @selector(setPreparing:), 0);
    r8 = DYMsg(self, @selector(current));
    if (!(r8 & 1)) goto label_0x2babe4;
    if (!retry) goto label_0x2baba4;
    r9 = DYMsg(self, @selector(fallbackUsed));
    if (!(r9 & 1)) goto label_0x2bac0c;

label_0x2baba4: ;
    r10 = DYMsg(self, @selector(visitorID));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x2babf8;
    r12 = DYMsg(self, @selector(setPolling:), 1);
    r13 = DYMsg(self, @selector(setStatus:), @"正在切换直播消息通道…");
    r14 = DYMsg(self, @selector(startFetch));
    goto label_0x2bac00;

label_0x2babe4: ;
    r15 = DYMsg(self, @selector(stop:), @"会话已暂停，请重新打开详情");
    goto label_0x2bac90;

label_0x2babf8: ;
    r16 = DYMsg(v0, @selector(setStatus:), socketFailed);

label_0x2bac00: ;
    r17 = DYMsg(self, @selector(emit));
    goto label_0x2bac90;
    r18 = DYMsg(self, @selector(setFallbackUsed:), 1);
    r19 = DYMsg(r3, @selector(host));
    r20 = DYMsg(r19, @selector(isEqual:), @"webcast100-ws-web-hl.douyin.com");
    tmp21 = ((r20 != 0) ? DYVal(@"webcast100-ws-web-lf.douyin.com" ) : DYVal(@"webcast100-ws-web-hl.douyin.com"));
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"wss://%@/webcast/im/push/v2/");
    r23 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r22);
    r24 = DYMsg(self, @selector(startSocket:), r23);
    return;

label_0x2bac0c: ;
label_0x2bac90: ;
    return;
}

// [0x2baca0..0x2bad1c]
- (void)URLSession:(id)URLSession task:(id)task willPerformHTTPRedirection:(id)willPerformHTTPRedirection newRequest:(id)newRequest completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4;
    (completionHandler[0x10])(completionHandler, 0, URLSession, task);
    return;
    r1 = DYMsg(self, @selector(fetchSession));
    if (URLSession == r1) goto label_0x2bad08;
    r2 = DYMsg(self, @selector(session));
    if (URLSession != r2) goto label_0x2bad10;
    r3 = DYMsg(self, @selector(socketFailed:retry:), @"推送会话未通过校验，点击重新连接", 1);
    goto label_0x2bad10;
    r4 = DYMsg(self, @selector(fetchFinished:), 0);

label_0x2bad10: ;
    return;

label_0x2bad08: ;
    return;
}

// [0x2bad1c..0x2bade4]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x2bad5c;
    r3 = DYMsg(didReceiveResponse, @selector(statusCode));
    goto label_0x2bad60;

label_0x2bad5c: ;

label_0x2bad60: ;
    r4 = DYMsg(self, @selector(fetchSession));
    if (URLSession != r4) goto label_0x2bada4;
    if (!0) goto label_0x2bada4;
    r5 = DYMsg(didReceiveResponse, @selector(expectedContentLength));
    (completionHandler[0x10])(completionHandler, (r5 <= 0x400000));
    return;
    if (r5 > 0x400000) goto label_0x2badac;
    goto label_0x2badd0;
    (completionHandler[0x10])(completionHandler, 0);
    return;

label_0x2badac: ;
    r6 = DYMsg(self, @selector(fetchSession));
    if (URLSession != r6) goto label_0x2badd0;
    r7 = DYMsg(self, @selector(fetchFinished:), 0);
    return;

label_0x2bada4: ;
label_0x2badd0: ;
    return;
}

// [0x2bade4..0x2bae80]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(self, @selector(fetchSession));
    if (URLSession != r1) goto label_0x2bae74;
    r2 = DYMsg(self, @selector(fetchData));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(didReceiveData, @selector(length));
    if ((r4 + r3) <= 0x400000) goto label_0x2bae5c;
    r5 = DYMsg(self, @selector(fetchFinished:), 0);
    goto label_0x2bae74;

label_0x2bae5c: ;
    r6 = DYMsg(v0, @selector(fetchData));
    r7 = DYMsg(r6, @selector(appendData:), didReceiveData);

label_0x2bae74: ;
    return;
}

// [0x2bae80..0x2bafa0]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(fetchSession));
    if (URLSession == r1) goto label_0x2baef0;
    r2 = DYMsg(self, @selector(session));
    if (!didCompleteWithError) goto label_0x2baf04;
    if (URLSession != r2) goto label_0x2baf04;
    r3 = DYMsg(self, @selector(socketFailed:retry:), @"推送连接未完成，点击重新连接", 1);
    goto label_0x2baf04;

label_0x2baef0: ;
    if (!didCompleteWithError) goto label_0x2baf14;
    r4 = DYMsg(self, @selector(fetchFinished:), 0);
    return;

label_0x2baf14: ;
    r5 = DYMsg(self, @selector(fetchData));
    r6 = hook_or_fn_0x2a9954(r5, 0);
    if (!r6) goto label_0x2baef8;
    r7 = DYMsg(self, @selector(current));
    if (!r7) goto label_0x2baef8;
    r8 = DYMsg(task, @selector(response));
    r9 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x2baef8;
    r11 = DYMsg(task, @selector(response));
    r12 = DYMsg(self, @selector(owner));
    r13 = hook_or_fn_0x2b615c(r11, r12);
    goto label_0x2baef8;

label_0x2baef8: ;
label_0x2baf04: ;
    return;
}

// [0x2bafa0..0x2bb080]
- (void)startHeartbeat {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(heartbeat));
    r2 = DYMsg(r1, @selector(invalidate));
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(self, @selector(heartbeatInterval));
    r4 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r5 = DYMsg(self, @selector(setHeartbeat:), r4);
    r6 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r7 = DYMsg(self, @selector(heartbeat));
    r8 = DYMsg(r6, @selector(addTimer:forMode:), r7, DYVal(NSRunLoopCommonModes));
    return;
    goto label_0x2bb078;
    goto label_0x2bb074;
    r9 = __Unwind_Resume(&local_0x28, &local_0x28, r7, DYVal(NSRunLoopCommonModes));

label_0x2bb074: ;
label_0x2bb078: ;
    return;
}

// [0x2bb080..0x2bb260]
- (void)URLSession:(id)URLSession webSocketTask:(id)webSocketTask didOpenWithProtocol:(id)didOpenWithProtocol {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = DYMsg(self, @selector(socket));
    if (webSocketTask == r1) goto label_0x2bb0c4;
    goto label_0x2bb188;

label_0x2bb0c4: ;
    r2 = DYMsg(self, @selector(session));
    if (URLSession != r2) goto label_0x2bb188;
    r3 = DYMsg(self, @selector(current));
    if (!(r3 & 1)) goto label_0x2bb17c;
    r4 = DYMsg(self, @selector(setSocketOpen:), 1);
    r5 = DYMsg(self, @selector(setPolling:), 0);
    r6 = DYMsg(self, @selector(setWarming:), 0);
    r7 = DYMsg(self, @selector(setFetchFailures:), 0);
    r8 = DYMsg(self, @selector(setFallbackUsed:), 0);
    r9 = DYMsg(self, @selector(pollTicket));
    r10 = DYMsg(self, @selector(setPollTicket:), (r9 + 1));
    r11 = DYMsg(self, @selector(endFetch));
    r12 = DYMsg(self, @selector(snapshot));
    r13 = DYMsg(r12, @selector(updated));
    if (!r13) goto label_0x2bb194;
    r14 = DYMsg(self, @selector(snapshot));
    r15 = DYMsg(r14, @selector(status));
    goto label_0x2bb1b4;

label_0x2bb17c: ;
    r16 = DYMsg(self, @selector(stop:), @"会话已暂停，请重新连接");

label_0x2bb188: ;
    return;

label_0x2bb194: ;
    r17 = DYMsg(self, @selector(audienceMode));
    r18 = DYMsg(self, @selector(setStatus:), ((r17 != 0) ? DYVal(@"已连接，等待贡献榜更新" ) : DYVal(@"已连接，等待本场 PK 数据")));
    if (!r13) goto label_0x2bb1c8;
    r19 = DYMsg(self, @selector(startHeartbeat));
    r20 = hook_or_fn_0x2a65d8(@"hb", 0, 0);
    r21 = DYMsg(self, @selector(send:), r20);
    r22 = DYMsg(self, @selector(emit));
    r23 = DYMsg(self, @selector(snapshot));
    r24 = DYMsg(r23, @selector(updated));
    if (!r24) goto label_0x2bb22c;
    goto label_0x2bb0bc;

label_0x2bb22c: ;
    r25 = DYMsg(self, @selector(roomScores));
    r26 = DYMsg(r25, @selector(count));
    if (r26) goto label_0x2bb188;
    r27 = DYMsg(self, @selector(setWarming:), 1);
    r28 = DYMsg(self, @selector(startFetch));
    goto label_0x2bb188;

label_0x2bb0bc: ;
label_0x2bb1b4: ;
label_0x2bb1c8: ;
    return;
}

// [0x2bb260..0x2bb2dc]
- (void)URLSession:(id)URLSession webSocketTask:(id)webSocketTask didCloseWithCode:(NSInteger)didCloseWithCode reason:(id)reason {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(socket));
    if (webSocketTask == r1) goto label_0x2bb2a0;
    goto label_0x2bb2d0;

label_0x2bb2a0: ;
    r2 = DYMsg(self, @selector(session));
    if (URLSession != r2) goto label_0x2bb2d0;
    r3 = DYMsg(self, @selector(socketFailed:retry:), @"推送已断开，点击重新连接", 1);

label_0x2bb2d0: ;
    return;
}

// [0x2bb2dc..0x2bb3b8]
- (void)send:(id)send {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = DYMsg(self, @selector(socket));
    if (!r1) goto label_0x2bb398;
    r2 = DYMsg(send, @selector(length));
    if (!r2) goto label_0x2bb398;
    r3 = DYMsg(self, @selector(generation));
    r4 = DYMsg(self, @selector(socket));
    *&local_0x38 = /* weak */ self;
    r5 = DYMsg(DYMsg(objc_getClass("NSURLSessionWebSocketMessage"), @selector(alloc)), @selector(initWithData:), send);
    r6 = DYMsg(r4, @selector(sendMessage:completionHandler:), r5, &local_0x0);
    return;
    goto label_0x2bb3b0;
    r7 = __Unwind_Resume((&local_0x0 + 0x28), &local_0x38, r5, &local_0x0);

label_0x2bb398: ;
label_0x2bb3b0: ;
    return;
}

// [0x2bb3b8..0x2bb438]
- (void)receive:(NSUInteger)receive socket:(id)socket {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v29;
    *(v29 - 0x28) = /* weak */ self;
    r1 = DYMsg(socket, @selector(receiveMessageWithCompletionHandler:), &local_0x0);
    return;
    r2 = __Unwind_Resume(socket, (v29 - 0x28), &local_0x0, socket);
    return;
}

// [0x2bb438..0x2bb474]
- (void)consume:(id)consume {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a9954(consume, 1, consume);
    if (!r1) goto label_0x2bb468;
    r2 = DYMsg(self, @selector(consumeEnvelope:acknowledge:), r1, 1);

label_0x2bb468: ;
    return;
}

// [0x2bb474..0x2bb794]
- (void)consumeEnvelope:(id)consumeEnvelope acknowledge:(BOOL)acknowledge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x2bb77c;
    r2 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"cursor");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x2bb4b8;
    goto label_0x2bb4d8;
    r4 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"internal_ext");
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2bb4e8;

label_0x2bb4d8: ;
    r6 = DYMsg(self, @selector(cursorRevision));
    r7 = DYMsg(self, @selector(setCursorRevision:), (r6 + 1));
    r8 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"cursor");
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x2bb520;
    r10 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"cursor");
    r11 = DYMsg(self, @selector(setCursor:), r10);
    r12 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"internal_ext");
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2bb558;
    r14 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"internal_ext");
    r15 = DYMsg(self, @selector(setInternalExt:), r14);

label_0x2bb558: ;
    if (!acknowledge) goto label_0x2bb608;
    r16 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"ack_log");
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x2bb608;
    r18 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"ack_log");
    r19 = DYMsg(r18, @selector(UTF8String));
    r20 = DYCallSDK(strtoull, r19, 0, 10);
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r20);
    r22 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"ack_payload");
    r23 = hook_or_fn_0x2a65d8(@"ack", r21, r22);
    r24 = DYMsg(self, @selector(send:), r23);

label_0x2bb608: ;
    r25 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"fetch_interval");
    r26 = DYMsg(r25, @selector(doubleValue));
    if ((d8 / 1000) <= 0.0) goto label_0x2bb660;
    r27 = DYMsg(self, @selector(setPollInterval:), @"fetch_interval");

label_0x2bb660: ;
    r28 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"heartbeat");
    r29 = DYMsg(r28, @selector(doubleValue));
    if (d8 > 5) goto label_0x2bb6d8;
    r30 = DYMsg(self, @selector(heartbeatInterval));
    if (d8 == 30) goto label_0x2bb6d8;
    r31 = DYMsg(self, @selector(setHeartbeatInterval:), @"heartbeat");
    r32 = DYMsg(self, @selector(socketOpen));
    if (!r32) goto label_0x2bb6d8;
    r33 = DYMsg(self, @selector(startHeartbeat));
    r34 = DYMsg(consumeEnvelope, @selector(objectForKeyedSubscript:), @"messages");
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r35) goto label_0x2bb778;

label_0x2bb714: ;
    if ((*DYVal(v8)) == ((*DYVal(0x405e000000000000)))) goto label_0x2bb724;
    r36 = DYCallSDK(objc_enumerationMutation, r34);
    r37 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"method");
    r38 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"payload");
    r39 = DYMsg(self, @selector(consumeMethod:payload:native:), r37, r38, 0);
    if ((0 + 1) < r35) goto label_0x2bb718;
    r40 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r40) goto label_0x2bb714;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2bb790;
    return;

label_0x2bb790: ;

label_0x2bb4b8: ;
label_0x2bb4e8: ;
label_0x2bb520: ;
label_0x2bb6d8: ;
label_0x2bb718: ;
label_0x2bb724: ;
label_0x2bb778: ;
label_0x2bb77c: ;
    return;
}

// [0x2bb794..0x2bb79c]
- (void)consumeMethod:(id)consumeMethod payload:(id)payload native:(BOOL)native {
    DYMsg(self, @selector(consumeMethod:payload:native:appSchema:), consumeMethod, payload, native, 0);
    return;
}

// [0x2bb79c..0x2bc54c]
- (void)consumeMethod:(id)consumeMethod payload:(id)payload native:(BOOL)native appSchema:(BOOL)appSchema {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, tmp51;
    DYVal local_0x70, local_0xb0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8;
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x2bb968;
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, consumeMethod, r2, consumeMethod, payload);
    if (!(r3 & 1)) goto label_0x2bb968;
    r4 = hook_or_fn_0x2a6710(payload, r2, consumeMethod, payload);
    r5 = hook_or_fn_0x2a4d9c(r4, r2, consumeMethod, payload);
    r6 = hook_or_fn_0x2a4ffc(r5, 1, consumeMethod, payload);
    r7 = hook_or_fn_0x2a4d9c(r6, 1, consumeMethod, payload);
    r8 = hook_or_fn_0x2a50d0(r7, 3, consumeMethod, payload);
    r9 = hook_or_fn_0x2a1c1c(r8, 3, consumeMethod, payload);
    r10 = DYMsg(self, @selector(room));
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    if (!r11) goto label_0x2bc508;
    r12 = DYMsg(self, @selector(nativeUpdated));
    if (!native) goto label_0x2bb8c0;
    r13 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r14 = DYMsg(self, @selector(setNativeUpdated:), r13);

label_0x2bb8c0: ;
    r15 = hook_or_fn_0x2a50d0(r7, 2);
    r16 = hook_or_fn_0x2a1c1c(r15, 2);
    if (!r16) goto label_0x2bba28;
    r17 = DYMsg(r4, @selector(bytes));
    r18 = DYMsg(r4, @selector(length));
    r19 = DYCallSDK(CC_MD5, r17, r18, (v29 - 0x70));
    r20 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%@:%@:%d:");

label_0x2bb948: ;
    if (0 == 16) goto label_0x2bb970;
    r21 = DYMsg(r20, @selector(appendFormat:), @"%02x");
    goto label_0x2bb948;

label_0x2bb968: ;
    goto label_0x2bc510;

label_0x2bb970: ;
    r22 = DYMsg(self, @selector(messageKeys));
    r23 = DYMsg(r22, @selector(containsObject:), r20);
    if (!(r23 & 1)) goto label_0x2bb9c0;
    if (!native) goto label_0x2bb9b8;
    if (r12) goto label_0x2bb9b8;
    r24 = DYMsg(self, @selector(emit));
    goto label_0x2bc504;

label_0x2bb9c0: ;
    r25 = DYMsg(self, @selector(messageKeys));
    r26 = DYMsg(r25, @selector(addObject:), r20);
    r27 = DYMsg(self, @selector(messageKeys));
    r28 = DYMsg(r27, @selector(count));
    if (r28 < 0x401) goto label_0x2bba20;
    r29 = DYMsg(self, @selector(messageKeys));
    r30 = DYMsg(r29, @selector(removeObjectAtIndex:), 0);

label_0x2bba28: ;
    r31 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastBattleStatusMessage");
    if (!r31) goto label_0x2bbbe8;
    r32 = hook_or_fn_0x2a50d0(r5, 4, @"WebcastBattleStatusMessage");
    r33 = hook_or_fn_0x2a50d0(r7, 4, @"WebcastBattleStatusMessage");
    r34 = DYMsg(r33, @selector(UTF8String));
    r35 = DYCallSDK(strtoull, r34, 0, 10);
    r36 = DYMsg(self, @selector(pkClock));
    if (((r35 < (0x174876e7ff + 1)) ? 1000 : r35) <= r36) goto label_0x2bbbf0;
    r37 = hook_or_fn_0x2a50d0(r5, 2, 10);
    r38 = hook_or_fn_0x2a1c1c(r37, 2, 10);
    if (!r38) goto label_0x2bbbfc;
    r39 = DYMsg(@[@"1", @"2", @"3", @"4", @"5"], @selector(containsObject:), r32);
    if (!r39) goto label_0x2bbbf0;
    r40 = hook_or_fn_0x2a50d0(r5, 9, r32);
    r41 = DYMsg(r40, @selector(UTF8String));
    r42 = DYCallSDK(strtoull, r41, 0, 10);
    r43 = hook_or_fn_0x2a50d0(r5, 8, 10);
    r44 = DYMsg(r43, @selector(UTF8String));
    r45 = DYCallSDK(strtoull, r44, 0, 10);
    r46 = hook_or_fn_0x2a50d0(r5, 6, 10);
    r47 = DYMsg(r46, @selector(UTF8String));
    r48 = DYCallSDK(strtoull, r47, 0, 10);
    if (!(((r48 - 1) == 0x2a3) ? 1000 : (((r42 - 1) < 0x174876e7ff) ? v10 : r42))) goto label_0x2bbc04;
    r49 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r50 = DYMsg(r49, @selector(timeIntervalSince1970));
    tmp51 = ((((r48 - 1) == 0x2a3) ? 1000 : (((r42 - 1) < 0x174876e7ff) ? v10 : r42)) > 0x5c0000);
    goto label_0x2bbc0c;

label_0x2bbbe8: ;
    goto label_0x2bbc84;

label_0x2bbbf0: ;
    goto label_0x2bbc7c;

label_0x2bbbfc: ;
    goto label_0x2bbc74;

label_0x2bbc04: ;

label_0x2bbc0c: ;
    r52 = DYMsg(self, @selector(setPkClock:), self);
    r53 = DYMsg(r32, @selector(isEqual:), @"1");
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), @"1");
    r55 = DYMsg(self, @selector(setPkActive:), r54);
    r56 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r57 = DYMsg(self, @selector(setPkUpdated:), r56);

label_0x2bbc84: ;
    r58 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastGiftMessage");
    if (!r58) goto label_0x2bbcb8;
    r59 = DYMsg(self, @selector(giftLedger));
    r60 = DYMsg(r59, @selector(consumePayload:), r4);
    if (!(r60 & 1)) goto label_0x2bbdc0;
    goto label_0x2bc4f4;

label_0x2bbcb8: ;
    r61 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastRoomRankMessage");
    if (!r61) goto label_0x2bbd54;
    r62 = DYMsg(self, @selector(room));
    r63 = hook_or_fn_0x2a5274(r4, r62, (v29 - 0x70), appSchema);
    if (!r63) goto label_0x2bbdb8;
    r64 = DYMsg(self, @selector(audienceClock));
    r65 = DYMsg(self, @selector(setAudienceClock:), ((r64 > r16) ? DYVal(r64 ) : DYVal(r16)));
    r66 = DYMsg(self, @selector(roomScores));
    r67 = DYMsg(r66, @selector(mutableCopy));
    if (!r67) goto label_0x2bbed0;
    goto label_0x2bbedc;

label_0x2bbd54: ;
    r68 = DYMsg(self, @selector(snapshot));
    r69 = DYMsg(self, @selector(room));
    r70 = DYMsg(r68, @selector(consume:payload:room:), consumeMethod, r4, r69);
    if (!r70) goto label_0x2bbdac;
    r71 = DYMsg(consumeMethod, @selector(isEqual:), @"LinkMicMethod");
    if (!(r71 & 1)) goto label_0x2bbdf0;
    goto label_0x2bbe00;

label_0x2bbdac: ;
    if (!r67) goto label_0x2bbdc0;
    goto label_0x2bc4f4;

label_0x2bbdb8: ;
    if (r67) goto label_0x2bc178;

label_0x2bbdc0: ;
    if (!native) goto label_0x2bc504;
    if (r12) goto label_0x2bc504;
    r72 = DYMsg(self, @selector(socketOpen));
    if ((r72 & 1)) goto label_0x2bc4fc;
    r73 = DYMsg(self, @selector(setStatus:), @"已接入当前房间消息，等待本场榜单");
    goto label_0x2bc4fc;

label_0x2bbdf0: ;
    r74 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastLinkMicMethod");

label_0x2bbe00: ;
    r75 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastLinkMicBattleFinishMethod");
    if (!(r75 & 1)) goto label_0x2bbe1c;
    goto label_0x2bbe2c;

label_0x2bbe1c: ;
    r76 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastLinkMicBattleFinish");

label_0x2bbe2c: ;
    r77 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastLinkMicArmiesMethod");
    if ((r77 & 1)) goto label_0x2bbe50;
    r78 = DYMsg(consumeMethod, @selector(isEqual:), @"WebcastLinkMicArmiesMessage");
    if (!r78) goto label_0x2bc1b4;

label_0x2bbe50: ;
    r79 = DYMsg(self, @selector(snapshot));
    r80 = DYMsg(r79, @selector(seats));
    r81 = DYMsg(r80, @selector(count));
    if (!r81) goto label_0x2bc1ac;
    r82 = DYMsg(self, @selector(snapshot));
    r83 = DYMsg(r82, @selector(updated));
    if (!r83) goto label_0x2bc1bc;
    r84 = DYMsg(self, @selector(snapshot));
    r85 = DYMsg(r84, @selector(finished));
    goto label_0x2bc1c0;

label_0x2bbed0: ;
    r86 = DYMsg(r74[0xcf8], @selector(new));
    r87 = DYMsg(r74, @selector(roomScoreOrder));
    if (r87) goto label_0x2bbf0c;
    r88 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r89 = DYMsg(r74, @selector(setRoomScoreOrder:), r88);

label_0x2bbf0c: ;
    r90 = DYMsg(r74, @selector(roomScoreTimes));
    if (r90) goto label_0x2bbf40;
    r91 = DYMsg(r74[0xcf8], @selector(new));
    r92 = DYMsg(r74, @selector(setRoomScoreTimes:), r91);
    r93 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r93) goto label_0x2bc088;

label_0x2bbf5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2bbf6c;
    r94 = DYCallSDK(objc_enumerationMutation, r63);

label_0x2bbf6c: ;
    r95 = DYMsg(r74, @selector(roomScoreTimes));
    r96 = DYMsg(r95, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r96) goto label_0x2bbfe0;
    r97 = DYMsg(r74, @selector(roomScoreTimes));
    r98 = DYMsg(r97, @selector(objectForKeyedSubscript:), v8[0]);
    r99 = DYMsg(r98, @selector(unsignedLongLongValue));
    if (r99 < r76) goto label_0x2bbfe4;
    goto label_0x2bc070;
    r100 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r76);
    r101 = DYMsg(self, @selector(roomScoreTimes));
    r102 = DYMsg(r101, @selector(setObject:forKeyedSubscript:), r100, v8[0]);
    r103 = DYMsg(r63, @selector(objectForKeyedSubscript:), v8[0]);
    r104 = DYMsg(r86, @selector(setObject:forKeyedSubscript:), r103, v8[0]);
    r105 = DYMsg(self, @selector(roomScoreOrder));
    r106 = DYMsg(r105, @selector(removeObject:), v8[0]);
    r107 = DYMsg(self, @selector(roomScoreOrder));
    r108 = DYMsg(r107, @selector(addObject:), v8[0]);
    if ((0 + 1) < r93) goto label_0x2bbf60;
    r109 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r109) goto label_0x2bbf5c;

label_0x2bc088: ;
    r110 = DYMsg(self, @selector(roomScoreOrder));
    r111 = DYMsg(r110, @selector(count));
    if (r111 < 0x7d1) goto label_0x2bc148;
    r112 = DYMsg(self, @selector(roomScoreOrder));
    r113 = DYMsg(r112, @selector(firstObject));
    r114 = DYMsg(r86, @selector(removeObjectForKey:), r113);
    r115 = DYMsg(self, @selector(roomScoreTimes));
    r116 = DYMsg(self, @selector(roomScoreOrder));
    r117 = DYMsg(r116, @selector(firstObject));
    r118 = DYMsg(r115, @selector(removeObjectForKey:), r117);
    r119 = DYMsg(self, @selector(roomScoreOrder));
    r120 = DYMsg(r119, @selector(removeObjectAtIndex:), 0);
    goto label_0x2bc094;

label_0x2bc148: ;
    r121 = DYMsg(v0, @selector(roomScores));
    r122 = DYMsg(r86, @selector(isEqual:), r121);
    r123 = DYMsg(self, @selector(setRoomScores:), r86);
    if ((r122 & 1)) goto label_0x2bbdbc;

label_0x2bc178: ;
    r124 = DYMsg(self, @selector(audienceMode));
    if (!r124) goto label_0x2bc1a4;
    r125 = DYMsg(self, @selector(roomRankStatus));
    r126 = DYMsg(self, @selector(setStatus:), r125);
    goto label_0x2bc4f4;

label_0x2bc1ac: ;
    goto label_0x2bc1c8;

label_0x2bc1b4: ;
    goto label_0x2bc1d4;

label_0x2bc1bc: ;

label_0x2bc1d4: ;
    r127 = DYMsg(r5, @selector(isEqual:), @"WebcastLinkmicTeamfightMessage");
    if ((r127 & 1)) goto label_0x2bc1f8;
    r128 = DYMsg(r5, @selector(isEqual:), @"WebcastLinkmicTeamfightScoreMessage");
    if (!(v8 & 1)) goto label_0x2bc2bc;

label_0x2bc1f8: ;
    r129 = hook_or_fn_0x2a50d0(r7, 4);
    r130 = DYMsg(r129, @selector(UTF8String));
    r131 = DYCallSDK(strtoull, r130, 0, 10);
    if (!((r131 < (0x174876e7ff + 1)) ? 1000 : r131)) goto label_0x2bc4b8;
    r132 = DYMsg(self, @selector(pkClock));
    if (((r131 < (0x174876e7ff + 1)) ? 1000 : r131) < r132) goto label_0x2bc4b8;
    r133 = DYMsg(self, @selector(snapshot));
    r134 = DYMsg(r133, @selector(battle));
    r135 = DYMsg(r134, @selector(length));
    if (!r135) goto label_0x2bc4b8;
    r136 = DYMsg(self, @selector(setPkClock:), ((r131 < (0x174876e7ff + 1)) ? 1000 : r131));
    r137 = DYMsg(self, @selector(snapshot));
    r138 = DYMsg(r137, @selector(finished));
    if (!(r138 & 1)) goto label_0x2bc388;
    goto label_0x2bc3a4;

label_0x2bc2bc: ;
    if (!r133) goto label_0x2bc380;
    r139 = DYMsg(self, @selector(snapshot));
    r140 = DYMsg(r139, @selector(battle));
    r141 = DYMsg(r140, @selector(length));
    if (!r141) goto label_0x2bc3f0;
    r142 = DYMsg(self, @selector(snapshot));
    r143 = DYMsg(r142, @selector(seats));
    r144 = DYMsg(r143, @selector(count));
    if (r144 < 2) goto label_0x2bc3f8;
    r145 = DYMsg(self, @selector(snapshot));
    r146 = DYMsg(r145, @selector(updated));
    if (!r146) goto label_0x2bc528;
    r147 = DYMsg(self, @selector(snapshot));
    r148 = DYMsg(r147, @selector(finished));
    if (!(v8 & 1)) goto label_0x2bc534;
    goto label_0x2bc414;
    goto label_0x2bc404;

label_0x2bc388: ;
    r149 = DYMsg(0, @selector(snapshot));
    r150 = DYMsg(r149, @selector(settled));

label_0x2bc3a4: ;
    r151 = DYMsg(r133, @selector(numberWithInt:), v2);
    r152 = DYMsg(0, @selector(setPkActive:), r151);
    if ((r138 & 1)) goto label_0x2bc3c8;
    r153 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r154 = DYMsg(0, @selector(setPkUpdated:), r153);
    goto label_0x2bc4b8;
    goto label_0x2bc400;

label_0x2bc3f8: ;

label_0x2bc400: ;

label_0x2bc404: ;
    if (!r138) goto label_0x2bc478;

label_0x2bc414: ;
    r155 = DYMsg(self, @selector(snapshot));
    r156 = DYMsg(r155, @selector(battle));
    r157 = DYMsg(r156, @selector(length));
    if (!r157) goto label_0x2bc460;
    r158 = DYMsg(self, @selector(snapshot));
    r159 = DYMsg(r158, @selector(settled));
    goto label_0x2bc464;

label_0x2bc460: ;
    if (!0) goto label_0x2bc478;

label_0x2bc478: ;
    if (!(0 & 1)) goto label_0x2bc4a0;
    if (!(1 & 1)) goto label_0x2bc4a8;
    if ((r133 & 1)) goto label_0x2bc4ac;

label_0x2bc498: ;
    if (0) goto label_0x2bc1f8;
    goto label_0x2bc4b8;

label_0x2bc4a0: ;
    if (1) goto label_0x2bc48c;

label_0x2bc4a8: ;
    if (!r133) goto label_0x2bc498;
    if ((0 & 1)) goto label_0x2bc1f8;

label_0x2bc4b8: ;
    r160 = DYMsg(self, @selector(snapshot));
    r161 = DYMsg(r160, @selector(status));
    r162 = DYMsg(self, @selector(setStatus:), r161);

label_0x2bc4f4: ;
    r163 = DYMsg(self, @selector(mergeAudienceScores));

label_0x2bc4fc: ;
    r164 = DYMsg(self, @selector(emit));
    if (stack_chk_guard != v8) goto label_0x2bc548;
    return;

label_0x2bc528: ;
    goto label_0x2bc400;

label_0x2bc534: ;
    goto label_0x2bc47c;

label_0x2bc548: ;

label_0x2bb9b8: ;
label_0x2bba20: ;
label_0x2bbc74: ;
label_0x2bbc7c: ;
label_0x2bbdbc: ;
label_0x2bbedc: ;
label_0x2bbf40: ;
label_0x2bbf60: ;
label_0x2bbfe0: ;
label_0x2bbfe4: ;
label_0x2bc070: ;
label_0x2bc094: ;
label_0x2bc1a4: ;
label_0x2bc1c0: ;
label_0x2bc1c8: ;
label_0x2bc380: ;
label_0x2bc3c8: ;
label_0x2bc3f0: ;
label_0x2bc464: ;
label_0x2bc47c: ;
label_0x2bc48c: ;
label_0x2bc4ac: ;
label_0x2bc504: ;
label_0x2bc508: ;
label_0x2bc510: ;
    return;
}

// [0x2bc54c..0x2bc638]
- (id)roomRankStatus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(roomScores));
    r2 = DYMsg(r1, @selector(allValues));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x2bc614;

label_0x2bc5ac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2bc5bc;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"hidden");
    r6 = DYMsg(r5, @selector(boolValue));
    if (!r6) goto label_0x2bc5e0;
    goto label_0x2bc600;
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"score");
    r8 = DYMsg(r7, @selector(length));
    if (r8) goto label_0x2bc61c;
    if ((0 + 1) < r3) goto label_0x2bc5b0;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x2bc5ac;

label_0x2bc614: ;
    if (stack_chk_guard != v8) goto label_0x2bc634;
    return @"已收到本场名次，贡献值未公开";

label_0x2bc634: ;

label_0x2bc5b0: ;
label_0x2bc5bc: ;
label_0x2bc5e0: ;
label_0x2bc600: ;
label_0x2bc61c: ;
    return (id)DYVal();
}

// [0x2bc638..0x2bc82c]
- (id)scoresForAudienceAnchor:(id)scoresForAudienceAnchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(scoresForAudienceAnchor, @selector(length));
    if (!r1) goto label_0x2bc688;
    r2 = DYMsg(self, @selector(snapshot));
    r3 = DYMsg(r2, @selector(contributionIndexForAnchor:), scoresForAudienceAnchor);
    goto label_0x2bc68c;

label_0x2bc688: ;
    r4 = DYMsg(0, @selector(mutableCopy));
    if (!r4) goto label_0x2bc6a8;
    goto label_0x2bc6b8;

label_0x2bc6a8: ;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r6 = DYMsg(self, @selector(roomScores));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r7) goto label_0x2bc7f4;

label_0x2bc6f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2bc708;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x2bc708: ;
    r9 = DYMsg(self, @selector(roomScores));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), v8[0]);
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"hidden");
    r12 = DYMsg(r11, @selector(boolValue));
    if ((r12 & 1)) goto label_0x2bc770;
    r13 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"score");
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x2bc794;

label_0x2bc774: ;
    r15 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r10, v8[0]);
    if ((0 + 1) < r7) goto label_0x2bc6fc;
    goto label_0x2bc7e4;
    r16 = DYMsg(r5, @selector(objectForKeyedSubscript:), v8[0]);
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"score");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x2bc774;
    goto label_0x2bc77c;
    r19 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r19) goto label_0x2bc6f8;
    r20 = DYMsg(r5, @selector(count));
    if (stack_chk_guard != r18) goto label_0x2bc828;
    return ((r20 == 0) ? DYVal(0 ) : DYVal(r5));

label_0x2bc828: ;

label_0x2bc68c: ;
label_0x2bc6b8: ;
label_0x2bc6fc: ;
label_0x2bc770: ;
label_0x2bc77c: ;
label_0x2bc794: ;
label_0x2bc7e4: ;
label_0x2bc7f4: ;
    return (id)DYVal();
}

// [0x2bc82c..0x2bc874]
- (void)mergeAudienceScores {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(audienceAnchor));
    r2 = DYMsg(self, @selector(scoresForAudienceAnchor:), r1);
    r3 = DYMsg(self, @selector(setAudienceScores:), r2);
    return;
}

// [0x2bc874..0x2bca18]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50, local_0x68;
    DYVal stack_chk_guard, v8;
    if (self[0x158]) goto label_0x2bc8b4;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2bc8b4: ;
    if (self[0x168]) goto label_0x2bc8d8;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2bc8d8: ;
    if (self[0x160]) goto label_0x2bc8fc;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x2bc8fc: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 3);
    if (!self[0x160]) goto label_0x2bc9fc;
    if (!self[0x168]) goto label_0x2bca04;

label_0x2bc924: ;
    if (!self[0x158]) goto label_0x2bca0c;
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x68, 16);
    if (!r5) goto label_0x2bc9a8;

label_0x2bc940: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2bc950;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x2bc950: ;
    r7 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r7) goto label_0x2bc990;
    r8 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r9 = DYMsg(r8, @selector(removeObserver:), v8[0]);
    if ((0 + 1) < r5) goto label_0x2bc944;
    r10 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x68, 16);
    if (r10) goto label_0x2bc940;
    if (!self[0x160]) goto label_0x2bc9b8;
    r11 = hook_or_fn_0x2a7834(0, &local_0x10, &local_0x68);

label_0x2bc9b8: ;
    r12 = DYMsg(self[0x48], @selector(invalidate));
    r13 = DYMsg(self[0x38], @selector(cancel));
    r14 = DYMsg(self[0x28], @selector(invalidateAndCancel));
    r15 = DYMsg(self[0x30], @selector(cancelWithCloseCode:reason:), 1000, 0);
    r16 = DYMsg(self[0x20], @selector(invalidateAndCancel));
    r17 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAStream")), @selector(dealloc));
    if (stack_chk_guard != 0x85e000) goto label_0x2bca14;
    return;
    if (@selector(iconOnlyMode)) goto label_0x2bc924;
    if ((*DYVal(v8))) goto label_0x2bc928;
    goto label_0x2bc928;

label_0x2bca14: ;

label_0x2bc928: ;
label_0x2bc944: ;
label_0x2bc990: ;
label_0x2bc9a8: ;
label_0x2bc9fc: ;
label_0x2bca04: ;
label_0x2bca0c: ;
    return;
}

// [0x2bca18..0x2bca1c]
- (id /* block */)changed {
    return self->_changed;
}

// [0x2bca1c..0x2bca20]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x2bca20..0x2bca24]
- (id)listeners {
    return self->_listeners;
}

// [0x2bca24..0x2bca40]
- (void)setListeners:(id)listeners {
    self->_listeners = listeners;
    return;
}

// [0x2bca40..0x2bca44]
- (id)session {
    return self->_session;
}

// [0x2bca44..0x2bca60]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x2bca60..0x2bca64]
- (id)fetchSession {
    return self->_fetchSession;
}

// [0x2bca64..0x2bca80]
- (void)setFetchSession:(id)fetchSession {
    self->_fetchSession = fetchSession;
    return;
}

// [0x2bca80..0x2bca84]
- (id)socket {
    return self->_socket;
}

// [0x2bca84..0x2bcaa0]
- (void)setSocket:(id)socket {
    self->_socket = socket;
    return;
}

// [0x2bcaa0..0x2bcaa4]
- (id)fetchTask {
    return self->_fetchTask;
}

// [0x2bcaa4..0x2bcac0]
- (void)setFetchTask:(id)fetchTask {
    self->_fetchTask = fetchTask;
    return;
}

// [0x2bcac0..0x2bcac4]
- (id)fetchData {
    return self->_fetchData;
}

// [0x2bcac4..0x2bcae0]
- (void)setFetchData:(id)fetchData {
    self->_fetchData = fetchData;
    return;
}

// [0x2bcae0..0x2bcae4]
- (id)heartbeat {
    return self->_heartbeat;
}

// [0x2bcae4..0x2bcb00]
- (void)setHeartbeat:(id)heartbeat {
    self->_heartbeat = heartbeat;
    return;
}

// [0x2bcb00..0x2bcb04]
- (id)room {
    return self->_room;
}

// [0x2bcb04..0x2bcb08]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x2bcb08..0x2bcb0c]
- (id)owner {
    return self->_owner;
}

// [0x2bcb0c..0x2bcb10]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x2bcb10..0x2bcb14]
- (id)status {
    return self->_status;
}

// [0x2bcb14..0x2bcb18]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x2bcb18..0x2bcb1c]
- (id)webID {
    return self->_webID;
}

// [0x2bcb1c..0x2bcb20]
- (void)setWebID:(id)webID {
    self->_webID = webID;
    return;
}

// [0x2bcb20..0x2bcb24]
- (id)cursor {
    return self->_cursor;
}

// [0x2bcb24..0x2bcb28]
- (void)setCursor:(id)cursor {
    self->_cursor = cursor;
    return;
}

// [0x2bcb28..0x2bcb2c]
- (id)internalExt {
    return self->_internalExt;
}

// [0x2bcb2c..0x2bcb30]
- (void)setInternalExt:(id)internalExt {
    self->_internalExt = internalExt;
    return;
}

// [0x2bcb30..0x2bcb34]
- (id)visitorID {
    return self->_visitorID;
}

// [0x2bcb34..0x2bcb38]
- (void)setVisitorID:(id)visitorID {
    self->_visitorID = visitorID;
    return;
}

// [0x2bcb38..0x2bcb3c]
- (id)audienceAnchor {
    return self->_audienceAnchor;
}

// [0x2bcb3c..0x2bcb40]
- (void)setAudienceAnchor:(id)audienceAnchor {
    self->_audienceAnchor = audienceAnchor;
    return;
}

// [0x2bcb40..0x2bcb44]
- (id)socketEndpoint {
    return self->_socketEndpoint;
}

// [0x2bcb44..0x2bcb60]
- (void)setSocketEndpoint:(id)socketEndpoint {
    self->_socketEndpoint = socketEndpoint;
    return;
}

// [0x2bcb60..0x2bcb64]
- (id)snapshot {
    return self->_snapshot;
}

// [0x2bcb64..0x2bcb80]
- (void)setSnapshot:(id)snapshot {
    self->_snapshot = snapshot;
    return;
}

// [0x2bcb80..0x2bcb84]
- (id)giftLedger {
    return self->_giftLedger;
}

// [0x2bcb84..0x2bcba0]
- (void)setGiftLedger:(id)giftLedger {
    self->_giftLedger = giftLedger;
    return;
}

// [0x2bcba0..0x2bcba4]
- (id)audienceScores {
    return self->_audienceScores;
}

// [0x2bcba4..0x2bcba8]
- (void)setAudienceScores:(id)audienceScores {
    self->_audienceScores = audienceScores;
    return;
}

// [0x2bcba8..0x2bcbac]
- (id)roomScores {
    return self->_roomScores;
}

// [0x2bcbac..0x2bcbb4]
- (void)setRoomScores:(id)roomScores {
    self->_roomScores = roomScores;
    return;
}

// [0x2bcbb4..0x2bcbb8]
- (BOOL)audienceMode {
    return self->_audienceMode;
}

// [0x2bcbb8..0x2bcbbc]
- (void)setAudienceMode:(BOOL)audienceMode {
    self->_audienceMode = audienceMode;
    return;
}

// [0x2bcbbc..0x2bcbc0]
- (BOOL)preparing {
    return self->_preparing;
}

// [0x2bcbc0..0x2bcbc4]
- (void)setPreparing:(BOOL)preparing {
    self->_preparing = preparing;
    return;
}

// [0x2bcbc4..0x2bcbc8]
- (BOOL)socketOpen {
    return self->_socketOpen;
}

// [0x2bcbc8..0x2bcbcc]
- (void)setSocketOpen:(BOOL)socketOpen {
    self->_socketOpen = socketOpen;
    return;
}

// [0x2bcbcc..0x2bcbd0]
- (BOOL)fallbackUsed {
    return self->_fallbackUsed;
}

// [0x2bcbd0..0x2bcbd4]
- (void)setFallbackUsed:(BOOL)fallbackUsed {
    self->_fallbackUsed = fallbackUsed;
    return;
}

// [0x2bcbd4..0x2bcbd8]
- (BOOL)polling {
    return self->_polling;
}

// [0x2bcbd8..0x2bcbdc]
- (void)setPolling:(BOOL)polling {
    self->_polling = polling;
    return;
}

// [0x2bcbdc..0x2bcbe0]
- (BOOL)warming {
    return self->_warming;
}

// [0x2bcbe0..0x2bcbe4]
- (void)setWarming:(BOOL)warming {
    self->_warming = warming;
    return;
}

// [0x2bcbe4..0x2bcbe8]
- (NSUInteger)audienceClock {
    return self->_audienceClock;
}

// [0x2bcbe8..0x2bcbf0]
- (void)setAudienceClock:(NSUInteger)audienceClock {
    self->_audienceClock = audienceClock;
    return;
}

// [0x2bcbf0..0x2bcbf4]
- (NSUInteger)pkClock {
    return self->_pkClock;
}

// [0x2bcbf4..0x2bcbf8]
- (void)setPkClock:(NSUInteger)pkClock {
    self->_pkClock = pkClock;
    return;
}

// [0x2bcbf8..0x2bcbfc]
- (id)roomScoreOrder {
    return self->_roomScoreOrder;
}

// [0x2bcbfc..0x2bcc18]
- (void)setRoomScoreOrder:(id)roomScoreOrder {
    self->_roomScoreOrder = roomScoreOrder;
    return;
}

// [0x2bcc18..0x2bcc1c]
- (id)roomScoreTimes {
    return self->_roomScoreTimes;
}

// [0x2bcc1c..0x2bcc38]
- (void)setRoomScoreTimes:(id)roomScoreTimes {
    self->_roomScoreTimes = roomScoreTimes;
    return;
}

// [0x2bcc38..0x2bcc3c]
- (id)pkActive {
    return self->_pkActive;
}

// [0x2bcc3c..0x2bcc40]
- (void)setPkActive:(id)pkActive {
    self->_pkActive = pkActive;
    return;
}

// [0x2bcc40..0x2bcc44]
- (id)pkUpdated {
    return self->_pkUpdated;
}

// [0x2bcc44..0x2bcc60]
- (void)setPkUpdated:(id)pkUpdated {
    self->_pkUpdated = pkUpdated;
    return;
}

// [0x2bcc60..0x2bcc64]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2bcc64..0x2bcc68]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x2bcc68..0x2bcc6c]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x2bcc6c..0x2bcc70]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}

// [0x2bcc70..0x2bcc74]
- (NSUInteger)socketAttempt {
    return self->_socketAttempt;
}

// [0x2bcc74..0x2bcc7c]
- (void)setSocketAttempt:(NSUInteger)socketAttempt {
    self->_socketAttempt = socketAttempt;
    return;
}

// [0x2bcc7c..0x2bcc80]
- (NSUInteger)pollTicket {
    return self->_pollTicket;
}

// [0x2bcc80..0x2bcc88]
- (void)setPollTicket:(NSUInteger)pollTicket {
    self->_pollTicket = pollTicket;
    return;
}

// [0x2bcc88..0x2bcc8c]
- (NSUInteger)fetchFailures {
    return self->_fetchFailures;
}

// [0x2bcc8c..0x2bcc90]
- (void)setFetchFailures:(NSUInteger)fetchFailures {
    self->_fetchFailures = fetchFailures;
    return;
}

// [0x2bcc90..0x2bcc94]
- (NSUInteger)cursorRevision {
    return self->_cursorRevision;
}

// [0x2bcc94..0x2bcc9c]
- (void)setCursorRevision:(NSUInteger)cursorRevision {
    self->_cursorRevision = cursorRevision;
    return;
}

// [0x2bcc9c..0x2bcca0]
- (NSUInteger)fetchCursorRevision {
    return self->_fetchCursorRevision;
}

// [0x2bcca0..0x2bcca8]
- (void)setFetchCursorRevision:(NSUInteger)fetchCursorRevision {
    self->_fetchCursorRevision = fetchCursorRevision;
    return;
}

// [0x2bcca8..0x2bccac]
- (NSUInteger)preparationTicket {
    return self->_preparationTicket;
}

// [0x2bccac..0x2bccb4]
- (void)setPreparationTicket:(NSUInteger)preparationTicket {
    self->_preparationTicket = preparationTicket;
    return;
}

// [0x2bccb4..0x2bccb8]
- (id)messageKeys {
    return self->_messageKeys;
}

// [0x2bccb8..0x2bccd8]
- (void)setMessageKeys:(id)messageKeys {
    *(self + 0x128) = messageKeys;
    return;
}

// [0x2bccd8..0x2bccdc]
- (BOOL)notificationPending {
    return self->_notificationPending;
}

// [0x2bccdc..0x2bcce0]
- (void)setNotificationPending:(BOOL)notificationPending {
    self->_notificationPending = notificationPending;
    return;
}

// [0x2bcce0..0x2bcce4]
- (double)heartbeatInterval {
    return self->_heartbeatInterval;
}

// [0x2bcce4..0x2bcce8]
- (void)setHeartbeatInterval:(double)heartbeatInterval {
    self->_heartbeatInterval = heartbeatInterval;
    return;
}

// [0x2bcce8..0x2bccf0]
- (double)pollInterval {
    return self->_pollInterval;
}

// [0x2bccf0..0x2bccf8]
- (void)setPollInterval:(double)pollInterval {
    self->_pollInterval = pollInterval;
    return;
}

// [0x2bccf8..0x2bccfc]
- (double)lastManualRetry {
    return self->_lastManualRetry;
}

// [0x2bccfc..0x2bcd00]
- (void)setLastManualRetry:(double)lastManualRetry {
    self->_lastManualRetry = lastManualRetry;
    return;
}

// [0x2bcd00..0x2bcd04]
- (id)nativeUpdated {
    return self->_nativeUpdated;
}

// [0x2bcd04..0x2bcd24]
- (void)setNativeUpdated:(id)nativeUpdated {
    *(self + 0x148) = nativeUpdated;
    return;
}

// [0x2bcd24..0x2bcd28]
- (id)httpUpdated {
    return self->_httpUpdated;
}

// [0x2bcd28..0x2bcd48]
- (void)setHttpUpdated:(id)httpUpdated {
    *(self + 0x150) = httpUpdated;
    return;
}

// [0x2bcd48..0x2bcd4c]
- (id)credentialObserver {
    return self->_credentialObserver;
}

// [0x2bcd4c..0x2bcd6c]
- (void)setCredentialObserver:(id)credentialObserver {
    *(self + 0x158) = credentialObserver;
    return;
}

// [0x2bcd6c..0x2bcd70]
- (id)nativeObserver {
    return self->_nativeObserver;
}

// [0x2bcd70..0x2bcd90]
- (void)setNativeObserver:(id)nativeObserver {
    *(self + 0x160) = nativeObserver;
    return;
}

// [0x2bcd90..0x2bcd94]
- (id)backgroundObserver {
    return self->_backgroundObserver;
}

// [0x2bcd94..0x2bcdb4]
- (void)setBackgroundObserver:(id)backgroundObserver {
    *(self + 0x168) = backgroundObserver;
    return;
}


@end
