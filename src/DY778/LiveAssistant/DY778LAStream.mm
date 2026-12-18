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
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2b8978;
    r2 = [(id)*(arg0 + 0x20) reply];
    if (!r2) goto label_0x2b8978;
    r3 = [(id)*(arg0 + 0x20) current];
    if (!(r3 & 1)) goto label_0x2b8960;
    r4 = [(id)*(arg0 + 0x20) readWeb:arg0[0x28]];
    goto label_0x2b8978;
    r5 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化", arg0[0x28], arg3);
    r6 = [(id)*(arg0 + 0x20) finish:0 error:r5];

label_0x2b8978: ;
    return *(arg0 + 0x20);

label_0x2b8960: ;
    return (DYVal)DYVal();
}

// [0x2b8984..0x2b89fc]
DYVal hook_or_fn_0x2b8984(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x30);
}

// [0x2b89fc..0x2b8a7c]
DYVal hook_or_fn_0x2b89fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2b8a70;
    r2 = [(id)*(arg0 + 0x20) attempt];
    if (r2 != arg0[0x30]) goto label_0x2b8a70;
    r3 = [(id)*(arg0 + 0x20) reply];
    if (!r3) goto label_0x2b8a70;
    r4 = [(id)*(arg0 + 0x20) attempt];
    r5 = [(id)*(arg0 + 0x20) setAttempt:(r4 + 1)];
    r6 = [(id)*(arg0 + 0x20) nativeTask];
    r7 = hook_or_fn_0x2a77dc(r6, arg1, (r4 + 1), arg3);
    r8 = [(id)*(arg0 + 0x20) setNativeTask:0];
    r9 = [(id)*(arg0 + 0x20) startWeb];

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
    r1 = [(id)*(arg0 + 0x30) generation];
    if (r1 != arg0[0x38]) goto label_0x2b8d48;
    r2 = [(id)*(arg0 + 0x30) attempt];
    if (r2 != arg0[0x40]) goto label_0x2b8d48;
    r3 = [(id)*(arg0 + 0x30) reply];
    if (!r3) goto label_0x2b8d48;
    r4 = [(id)*(arg0 + 0x30) attempt];
    r5 = [(id)*(arg0 + 0x30) setAttempt:(r4 + 1)];
    r6 = [(id)*(arg0 + 0x30) setNativeTask:0];
    r7 = [(id)*(arg0 + 0x30) current];
    if (!(r7 & 1)) goto label_0x2b8b40;
    r8 = [(id)*(arg0 + 0x30) params];
    r9 = [(id)r8 objectForKeyedSubscript:@"room_id"];
    r10 = hook_or_fn_0x2a1c1c(r9, v30, @"room_id", arg3);
    if (!arg0[0x20]) goto label_0x2b8b58;
    goto label_0x2b8b8c;
    r11 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化", @"room_id", arg3);
    r12 = [(id)*(arg0 + 0x30) finish:0 error:r11];
    goto label_0x2b8d44;

label_0x2b8b58: ;
    r13 = [(id)*(arg0 + 0x30) route];
    r14 = [(id)*(arg0 + 0x30) authenticated];
    r15 = hook_or_fn_0x2a8ce0(0[0x28], r13, r11, r14);

label_0x2b8b8c: ;
    r16 = [(id)r15 objectForKeyedSubscript:@"data"];
    r17 = hook_or_fn_0x2a1934(r16, @"data");
    r18 = [(id)r17 objectForKeyedSubscript:@"rank_type"];
    r19 = hook_or_fn_0x2a19ac(r18, @"rank_type");
    r20 = [(id)*(arg0 + 0x30) params];
    r21 = [(id)r20 objectForKeyedSubscript:@"rank_type"];
    r22 = hook_or_fn_0x2a19ac(r21, @"rank_type");
    r23 = [(id)*(arg0 + 0x30) route];
    r24 = [(id)r23 isEqual:@"audience"];
    if (!r24) goto label_0x2b8c64;
    r25 = [(id)r22 length];
    if (!r25) goto label_0x2b8c64;
    r26 = [(id)r19 length];
    if (!r26) goto label_0x2b8c64;
    r27 = [(id)r19 isEqual:r22];
    if ((r27 & 1)) goto label_0x2b8c68;
    goto label_0x2b8d34;

label_0x2b8c68: ;
    if (!r15) goto label_0x2b8d34;
    r28 = [(id)r15 mutableCopy];
    r29 = [(id)*(arg0 + 0x30) route];
    r30 = [(id)r29 isEqual:@"rank"];
    if (!r30) goto label_0x2b8ca4;
    r31 = [(id)r28 setObject:@"hour_detail" forKeyedSubscript:@"dy778_source"];

label_0x2b8ca4: ;
    r32 = [(id)*(arg0 + 0x30) route];
    r33 = [(id)r32 isEqual:@"audience"];
    if (!r33) goto label_0x2b8d20;
    r34 = [(id)*(arg0 + 0x30) params];
    r35 = [(id)r34 objectForKeyedSubscript:@"rank_type"];
    r36 = hook_or_fn_0x2a19ac(r35, @"rank_type");
    r37 = [(id)r28 setObject:((r36 == 0) ? @"" : r36) forKeyedSubscript:@"dy778_rank_type"];
    r38 = [(id)*(arg0 + 0x30) finish:r28 error:0];
    goto label_0x2b8d3c;

label_0x2b8d34: ;
    r39 = [(id)*(arg0 + 0x30) startWeb];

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
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2b8dc0;
    r2 = [(id)*(arg0 + 0x20) reply];
    if (!r2) goto label_0x2b8dcc;
    r3 = hook_or_fn_0x2b82a4(408, @"读取超时，请点击重试", arg2, arg3);
    r4 = [(id)*(arg0 + 0x20) finish:0 error:r3];

label_0x2b8dc0: ;
    return *(arg0 + 0x20);

label_0x2b8dcc: ;
    return v0;
}

// [0x2b8dd4..0x2b8e38]
DYVal hook_or_fn_0x2b8dd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2b8e24;
    r2 = [(id)*(arg0 + 0x20) reply];
    if (!r2) goto label_0x2b8e30;
    r3 = [(id)*(arg0 + 0x20) startNative:arg0[0x28]];

label_0x2b8e24: ;
    return *(arg0 + 0x20);

label_0x2b8e30: ;
    return v0;
}

// [0x2b8e38..0x2b8ea4]
DYVal hook_or_fn_0x2b8e38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) reply];
    if (!r1) goto label_0x2b8e9c;
    r2 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化，请重新打开面板", arg2, arg3);
    r3 = [(id)*(arg0 + 0x20) finish:0 error:r2];
    return *(arg0 + 0x20);

label_0x2b8e9c: ;
    return v0;
}

// [0x2bce60..0x2bcedc]
DYVal hook_or_fn_0x2bce60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x38);
}

// [0x2bcedc..0x2bcfc0]
DYVal hook_or_fn_0x2bcedc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!*(arg0 + 0x38)) goto label_0x2bcf50;
    r1 = [(id)*(arg0 + 0x38) generation];
    if (r1 != arg0[0x40]) goto label_0x2bcf50;
    r2 = [(id)*(arg0 + 0x38) socket];
    if (r2 != arg0[0x20]) goto label_0x2bcf50;
    r3 = [(id)*(arg0 + 0x38) current];
    if (!(r3 & 1)) goto label_0x2bcf44;
    if (!arg0[0x28]) goto label_0x2bcf5c;
    r4 = [(id)*(arg0 + 0x38) socketFailed:@"推送连接中断，点击重新连接" retry:1];
    goto label_0x2bcf50;

label_0x2bcf44: ;
    r5 = [(id)*(arg0 + 0x38) stop:@"账号或会话已变化，请重新打开详情"];

label_0x2bcf50: ;
    return *(arg0 + 0x38);

label_0x2bcf5c: ;
    r6 = [arg0[0x30] type];
    if (r6) goto label_0x2bcf84;
    r7 = [arg0[0x30] data];
    r8 = [(id)*(arg0 + 0x38) consume:r7];
    r9 = [(id)*(arg0 + 0x38) generation];
    if (r9 != arg0[0x40]) goto label_0x2bcf50;
    r10 = [(id)*(arg0 + 0x38) socket];
    if (r10 != arg0[0x20]) goto label_0x2bcf50;
    r11 = [(id)*(arg0 + 0x38) receive:arg0[0x40] socket:arg0[0x20]];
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
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);

label_0x2bd020: ;
    return v0;
}

// [0x2bd024..0x2bd09c]
DYVal hook_or_fn_0x2bd024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x28) generation];
    if (r1 != arg0[0x30]) goto label_0x2bd090;
    r2 = [(id)*(arg0 + 0x28) socket];
    if (r2 == arg0[0x20]) goto label_0x2bd07c;
    return *(arg0 + 0x28);
    r3 = [(id)*(arg0 + 0x28) socketFailed:@"推送连接中断，点击重新连接" retry:1];

label_0x2bd090: ;
    return *(arg0 + 0x28);

label_0x2bd07c: ;
    return (DYVal)DYVal();
}

// [0x2bd09c..0x2bd114]
DYVal hook_or_fn_0x2bd09c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)*(arg0 + 0x20) socketOpen];
    if (!(r1 & 1)) goto label_0x2bd0f0;
    r2 = [(id)*(arg0 + 0x20) current];
    if (!(r2 & 1)) goto label_0x2bd0f8;
    r3 = hook_or_fn_0x2a65d8(@"hb", 0, 0, arg3);
    r4 = [(id)*(arg0 + 0x20) send:r3];
    goto label_0x2bd104;
    r5 = [(id)arg1 invalidate];
    goto label_0x2bd104;

label_0x2bd0f8: ;
    r6 = [(id)*(arg0 + 0x20) stop:@"会话已暂停，请重新连接"];
    return arg1;

label_0x2bd0f0: ;
label_0x2bd104: ;
    return (DYVal)DYVal();
}

// [0x2bd114..0x2bd1bc]
DYVal hook_or_fn_0x2bd114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2bd164;
    r2 = [(id)*(arg0 + 0x20) socketAttempt];
    if (r2 != arg0[0x30]) goto label_0x2bd160;
    r3 = [(id)*(arg0 + 0x20) socketOpen];
    if (!(r3 & 1)) goto label_0x2bd170;

label_0x2bd164: ;
    return *(arg0 + 0x20);
    r4 = [(id)*(arg0 + 0x20) socket];
    if (!r4) goto label_0x2bd1b4;
    r5 = [(id)*(arg0 + 0x20) socketFailed:@"推送连接超时，点击重新连接" retry:1];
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
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2bd274;
    r2 = [(id)*(arg0 + 0x20) pollTicket];
    if (r2 != arg0[0x30]) goto label_0x2bd26c;
    r3 = [(id)*(arg0 + 0x20) polling];
    if (!r3) goto label_0x2bd280;
    if (arg0[0x38] != 1) goto label_0x2bd288;
    r4 = [(id)*(arg0 + 0x20) socketEndpoint];
    if (r4) goto label_0x2bd250;
    r5 = [NSURL URLWithString:@"wss://webcast100-ws-web-lf.douyin.com/webcast/im/push/v2/"];
    r6 = [(id)*(arg0 + 0x20) startSocket:r5];
    if (r4) goto label_0x2bd260;
    goto label_0x2bd270;

label_0x2bd26c: ;

label_0x2bd270: ;

label_0x2bd274: ;
    return *(arg0 + 0x20);

label_0x2bd280: ;
    return v0;

label_0x2bd288: ;
    r7 = [(id)v0 startFetch];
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
    r1 = [super init];
    if (!r1) goto label_0x2b8fec;
    *&local_0x58 = /* weak */ r1;
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [NSOperationQueue mainQueue];
    r4 = [(id)r2 addObserverForName:@"DY778LAWillInvalidateCredentialsNotification" object:0 queue:r3 usingBlock:&local_0x30];
    r5 = [(id)r1 setCredentialObserver:r4];
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [NSOperationQueue mainQueue];
    r8 = [(id)r6 addObserverForName:(*UIApplicationDidEnterBackgroundNotification) object:0 queue:r7 usingBlock:&local_0x8];
    r9 = [(id)r1 setBackgroundObserver:r8];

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
    r1 = [self snapshot];
    r2 = [(id)r1 battle];
    return r2;
}

// [0x2b9060..0x2b9098]
- (id)teams {
    DYVal r1, r2;
    r1 = [self snapshot];
    r2 = [(id)r1 teams];
    return r2;
}

// [0x2b9098..0x2b90d0]
- (id)seats {
    DYVal r1, r2;
    r1 = [self snapshot];
    r2 = [(id)r1 seats];
    return r2;
}

// [0x2b90d0..0x2b9108]
- (id)teamScores {
    DYVal r1, r2;
    r1 = [self snapshot];
    r2 = [(id)r1 teamScores];
    return r2;
}

// [0x2b9108..0x2b9138]
- (BOOL)battleSettled {
    DYVal r1, r2;
    r1 = [self snapshot];
    r2 = [(id)r1 settled];
    return r2;
}

// [0x2b9138..0x2b9164]
- (BOOL)battleFinished {
    DYVal r1, r2;
    r1 = [self snapshot];
    r2 = [(id)r1 finished];
    return r2;
}

// [0x2b9164..0x2b919c]
- (id)profiles {
    DYVal r1, r2;
    r1 = [self snapshot];
    r2 = [(id)r1 profiles];
    return r2;
}

// [0x2b919c..0x2b91d4]
- (id)updated {
    DYVal r1, r2;
    r1 = [self snapshot];
    r2 = [(id)r1 updated];
    return r2;
}

// [0x2b91d4..0x2b9290]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self room];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x2b926c;
    r3 = hook_or_fn_0x2b5f24(r2);
    if (!r3) goto label_0x2b926c;
    r4 = [self owner];
    r5 = hook_or_fn_0x191df0(r4);
    r6 = [(id)r4 isEqual:((r5 == 0) ? @"" : r5)];
    if (!r6) goto label_0x2b9274;
    r7 = [self revision];
    if (r7 != g_data_0x88e660) goto label_0x2b9274;
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 applicationState];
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
    r1 = [self current];
    if (!r1) goto label_0x2b92c0;
    r2 = [self socketOpen];
    if (!(r2 & 1)) goto label_0x2b92c8;
    goto label_0x2b9354;

label_0x2b92c0: ;
    goto label_0x2b9354;

label_0x2b92c8: ;
    r3 = [0 nativeUpdated];
    if (!r3) goto label_0x2b930c;
    r4 = [0 nativeUpdated];
    r5 = [(id)r4 timeIntervalSinceNow];
    if (d0 <= -30) goto label_0x2b930c;
    goto label_0x2b934c;

label_0x2b930c: ;
    r6 = [1 httpUpdated];
    if (!r6) goto label_0x2b9360;
    r7 = [1 httpUpdated];
    r8 = [(id)r7 timeIntervalSinceNow];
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
    r1 = [self preparing];
    if (!(r1 & 1)) goto label_0x2b9390;
    goto label_0x2b9400;

label_0x2b9390: ;
    r2 = [1 socket];
    if (!r2) goto label_0x2b93b0;
    r3 = [1 socketOpen];
    if (!r3) goto label_0x2b93e8;
    r4 = [1 polling];
    if (!r4) goto label_0x2b93e0;
    r5 = [1 fetchTask];
    if (!r5) goto label_0x2b93d8;
    r6 = [1 fetchFailures];
    if (!r6) goto label_0x2b93f0;

label_0x2b93d8: ;
    goto label_0x2b93f8;

label_0x2b93e0: ;
    goto label_0x2b93fc;

label_0x2b93e8: ;
    goto label_0x2b93fc;
    r7 = [1 receiving];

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
    r1 = [self notificationPending];
    if ((r1 & 1)) goto label_0x2b9478;
    r2 = [self setNotificationPending:1];
    r3 = [self generation];
    *(v29 - 0x28) = /* weak */ self;
    r4 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, 1);
    r5 = DY_SDK_CALL(dispatch_after, r4, dispatch_main_q, &local_0x8);

label_0x2b9478: ;
    return;
}

// [0x2b9480..0x2b9518]
- (void)endSocket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self socketAttempt];
    r2 = [self setSocketAttempt:(r1 + 1)];
    r3 = [self setSocketOpen:0];
    r4 = [self heartbeat];
    r5 = [(id)r4 invalidate];
    r6 = [self setHeartbeat:0];
    r7 = [self socket];
    r8 = [self setSocket:0];
    r9 = [(id)r7 cancelWithCloseCode:1000 reason:0];
    r10 = [self session];
    r11 = [self setSession:0];
    r12 = [(id)r10 invalidateAndCancel];
    return;
}

// [0x2b9518..0x2b9578]
- (void)endFetch {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self fetchTask];
    r2 = [(id)r1 cancel];
    r3 = [self setFetchTask:0];
    r4 = [self setFetchData:0];
    r5 = [self fetchSession];
    r6 = [self setFetchSession:0];
    r7 = [(id)r5 invalidateAndCancel];
    return;
}

// [0x2b9578..0x2b96c8]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = [self generation];
    r2 = [self setGeneration:(r1 + 1)];
    r3 = [self preparationTicket];
    r4 = [self setPreparationTicket:(r3 + 1)];
    r5 = [self pollTicket];
    r6 = [self setPollTicket:(r5 + 1)];
    r7 = [self setPolling:0];
    r8 = [self setWarming:0];
    r9 = [self setPreparing:0];
    r10 = [self setNotificationPending:0];
    r11 = [self endFetch];
    r12 = [self endSocket];
    r13 = [self nativeObserver];
    if (!r13) goto label_0x2b9634;
    r14 = NSNotificationCenter.defaultCenter;
    r15 = [self nativeObserver];
    r16 = [(id)r14 removeObserver:r15];
    r17 = [self setNativeObserver:0];
    r18 = hook_or_fn_0x2a7834(0, 0);
    r19 = [self setPkActive:0];
    r20 = [self setPkUpdated:0];
    r21 = [self setPkClock:0];
    r22 = [self setRoomScoreOrder:0];
    r23 = [self setRoomScoreTimes:0];
    r24 = [self setGiftLedger:0];
    r25 = [self setSnapshot:0];
    r26 = [self setMessageKeys:0];
    r27 = [self setAudienceScores:0];
    r28 = [self setRoomScores:0];
    r29 = [self setNativeUpdated:0];
    r30 = [self setHttpUpdated:0];
    r31 = [self setRoom:0];
    r32 = [self setVisitorID:0];
    r33 = [self setAudienceAnchor:0];
    [self setStatus:@"连接已暂停，点击重新连接"];
    return;

label_0x2b9634: ;
    return;
}

// [0x2b96c8..0x2b96f8]
- (void)stop:(id)stop {
    DYVal r1, r2;
    r1 = [self close];
    r2 = [self setStatus:stop];
    [self emit];
    return;
}

// [0x2b96f8..0x2b9700]
- (void)connectRoom:(id)connectRoom {
    [self openRoom:connectRoom audience:0];
    return;
}

// [0x2b9700..0x2b9708]
- (void)connectAudienceRoom:(id)connectAudienceRoom {
    [self connectAudienceRoom:connectAudienceRoom anchor:0];
    return;
}

// [0x2b9708..0x2b975c]
- (void)connectAudienceRoom:(id)connectAudienceRoom anchor:(id)anchor {
    DYVal r1, r2, r3;
    r1 = [self openRoom:connectAudienceRoom audience:1];
    r2 = hook_or_fn_0x2a1c1c(anchor, connectAudienceRoom, 1);
    r3 = [self setAudienceAnchor:r2];
    [self mergeAudienceScores];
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
    r1 = [self room];
    r2 = [openRoom isEqual:r1];
    if (!(r2 & 1)) goto label_0x2b9820;
    r3 = [self current];
    if (!r3) goto label_0x2b9824;
    r4 = [self connecting];
    if ((r4 & 1)) goto label_0x2b97bc;
    r5 = [self receiving];
    if ((r5 & 1)) goto label_0x2b97bc;
    r6 = [self polling];
    if (!r6) goto label_0x2b9978;
    r7 = [NSProcessInfo processInfo];
    r8 = [(id)r7 systemUptime];
    r9 = [self polling];
    if (!r9) goto label_0x2b9b34;
    r10 = [self fetchTask];
    if (r10) goto label_0x2b9818;
    r11 = [self socket];
    if (r11) goto label_0x2b9814;
    r12 = [self preparing];
    if (!(r12 & 1)) goto label_0x2b9b40;

label_0x2b9814: ;

label_0x2b9818: ;
    goto label_0x2b9b34;
    r13 = [self close];
    r14 = hook_or_fn_0x2a1c1c(openRoom);
    r15 = [self setRoom:r14];
    r16 = [self setAudienceMode:r11];
    r17 = [self setAudienceClock:0];
    r18 = hook_or_fn_0x191df0(r17, 0);
    r19 = [self setOwner:((r18 == 0) ? @"" : r18)];
    r20 = [self setRevision:g_data_0x88e660];
    r21 = [DY778LABattle new];
    r22 = [self setSnapshot:r21];
    r23 = [NSMutableOrderedSet new];
    r24 = [self setMessageKeys:r23];
    r25 = [self room];
    r26 = [[DY778LAGiftLedger alloc] initWithRoom:r25];
    r27 = [self setGiftLedger:r26];
    r28 = [self setFallbackUsed:0];
    r29 = [self setFetchFailures:0];
    r30 = [self setPollInterval:0];
    r31 = [self setCursor:@""];
    r32 = [self setInternalExt:@""];
    r33 = [self setCursorRevision:0];
    r34 = [self setHeartbeatInterval:0];
    r35 = DY_SDK_CALL(arc4random, r34, 0);
    r36 = DY_SDK_CALL(arc4random, r35, 0);
    r37 = [NSString stringWithFormat:@"73%017llu"];
    r38 = [self setWebID:r37];

label_0x2b9978: ;
    r39 = [self room];
    if (!r39) goto label_0x2b9b14;
    r40 = [self current];
    if (!(r40 & 1)) goto label_0x2b9b28;
    r41 = [self generation];
    *(v29 - 0x68) = /* weak */ self;
    r42 = [self nativeObserver];
    if (r42) goto label_0x2b9a60;
    r43 = NSNotificationCenter.defaultCenter;
    r44 = [NSOperationQueue mainQueue];
    r45 = [(id)r43 addObserverForName:@"DY778LANativeMessageNotification" object:0 queue:r44 usingBlock:&local_0x78];
    r46 = [self setNativeObserver:r45];
    r47 = hook_or_fn_0x2a7834(1, (v29 - 0x68), r45, 0);

label_0x2b9a60: ;
    r48 = [self preparationTicket];
    r49 = [self setPreparationTicket:(r48 + 1)];
    r50 = [self setPreparing:1];
    r51 = [self setStatus:@"正在准备直播会话…"];
    r52 = [self emit];
    r53 = DY_SDK_CALL(dispatch_time, 0, 0x773594000, @"正在准备直播会话…");
    r54 = DY_SDK_CALL(dispatch_after, r53, dispatch_main_q, &local_0x40);
    r55 = hook_or_fn_0x2b637c(&local_0x8, (v29 - 0x68), &local_0x40);
    goto label_0x2b9b34;

label_0x2b9b14: ;
    r56 = [&local_0x8 setStatus:@"请确认主播正在直播"];
    r57 = [&local_0x8 emit];
    goto label_0x2b9b34;

label_0x2b9b28: ;
    r58 = [&local_0x8 stop:@"直播会话暂不可用，请稍后重试"];
    return;

label_0x2b9b40: ;
    r59 = [&local_0x8 lastManualRetry];
    if ((d8 - d0) < 2) goto label_0x2b9b34;
    r60 = [&local_0x8 setLastManualRetry:v2];
    r61 = [&local_0x8 pollTicket];
    r62 = [&local_0x8 setPollTicket:(r61 + 1)];
    r63 = [&local_0x8 startFetch];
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
    r1 = [self visitorID];
    r2 = [self webID];
    r3 = [self room];
    r4 = [self cursor];
    r5 = [self internalExt];
    r6 = [NSDictionary dictionaryWithObjects:&local_0xe0 forKeys:&local_0x8 count:27];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2b9e64;
    return r6;

label_0x2b9e64: ;
    return (id)DYVal();
}

// [0x2b9e68..0x2ba0f0]
- (void)startFetch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    r1 = [self fetchTask];
    if (!r1) goto label_0x2b9ea0;

label_0x2b9e94: ;
    return;

label_0x2b9ea0: ;
    r2 = [self polling];
    if ((r2 & 1)) goto label_0x2b9eb8;
    r3 = [self warming];
    if (!r3) goto label_0x2ba0e8;
    r4 = [self current];
    if (!r4) goto label_0x2ba0e0;
    r5 = [self cursorRevision];
    r6 = [self setFetchCursorRevision:r5];
    r7 = [NSURL URLWithString:@"https://live.douyin.com/webcast/im/fetch/"];
    r8 = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    r9 = [(id)r8 setURLCache:0];
    r10 = [(id)r8 setURLCredentialStorage:0];
    r11 = [(id)r8 setTimeoutIntervalForRequest:0];
    r12 = [(id)r8 setTimeoutIntervalForResource:0];
    r13 = hook_or_fn_0x2b5f2c(r8, r7, 0);
    r14 = [(id)r7 absoluteString];
    r15 = [self fetchQuery];
    r16 = hook_or_fn_0x2b832c(r15, r7, 0);
    r17 = [NSString stringWithFormat:@"%@?%@"];
    r18 = [NSURL URLWithString:r17];
    r19 = [NSMutableURLRequest requestWithURL:r18];
    r20 = [(id)r19 setValue:@"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36" forHTTPHeaderField:@"User-Agent"];
    r21 = [(id)r19 setValue:@"https://live.douyin.com/" forHTTPHeaderField:@"Referer"];
    r22 = [(id)r19 setValue:@"application/x-protobuf, application/octet-stream, application/json" forHTTPHeaderField:@"Accept"];
    r23 = hook_or_fn_0x2b8864(r19, r8, r7, @"Accept");
    r24 = [NSOperationQueue mainQueue];
    r25 = [NSURLSession sessionWithConfiguration:r8 delegate:self delegateQueue:r24];
    r26 = [self setFetchSession:r25];
    r27 = [NSMutableData new];
    r28 = [self setFetchData:r27];
    r29 = [self fetchSession];
    r30 = [(id)r29 dataTaskWithRequest:r19];
    r31 = [self setFetchTask:r30];
    r32 = [self receiving];
    if ((r32 & 1)) goto label_0x2ba0b4;
    r33 = [self snapshot];
    r34 = [(id)r33 updated];
    if (r34) goto label_0x2ba0b4;
    r35 = [self setStatus:@"正在获取直播消息…"];

label_0x2ba0b4: ;
    r36 = [self emit];
    r37 = [self fetchTask];
    r38 = [(id)r37 resume];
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
    r1 = [self baseQuery];
    r2 = [(id)r1 mutableCopy];
    r3 = [(id)r2 addEntriesFromDictionary:@{@"endpoint": @"live_pc", @"fetch_rule": @"1", @"insert_task_id": @"", @"last_rtt": @"2000", @"live_reason": @"", @"msToken": @"", @"resp_content_type": @"protobuf", @"support_wrds": @"1"}];
    return r2;
}

// [0x2ba12c..0x2ba3b4]
- (void)fetchFinished:(id)fetchFinished {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x48, local_0x8;
    DYVal v0, v8;
    r1 = [self warming];
    r2 = [self setWarming:0];
    if (!fetchFinished) goto label_0x2ba198;
    r3 = [self socketOpen];
    if (!r3) goto label_0x2ba198;
    r4 = [self fetchCursorRevision];
    r5 = [self cursorRevision];
    if (r4 == r5) goto label_0x2ba198;
    r6 = fetchFinished.mutableCopy;
    r7 = [(id)r6 removeObjectsForKeys:@[@"cursor", @"internal_ext"]];

label_0x2ba198: ;
    r8 = [self endFetch];
    r9 = [self current];
    if (!(r9 & 1)) goto label_0x2ba238;
    r10 = [self polling];
    if (!(v8 & 1)) goto label_0x2ba3a8;
    if (!r6) goto label_0x2ba248;
    r11 = [NSDate date];
    r12 = [self setHttpUpdated:r11];
    r13 = [self setFetchFailures:0];
    r14 = [self consumeEnvelope:r6 acknowledge:0];
    r15 = [self snapshot];
    r16 = [(id)r15 updated];
    if (!r16) goto label_0x2ba29c;
    r17 = [self snapshot];
    r18 = [(id)r17 status];
    goto label_0x2ba2a4;

label_0x2ba238: ;
    r19 = [self stop:@"会话已变化，请重新打开详情"];
    goto label_0x2ba3a8;
    r20 = [self fetchFailures];
    r21 = [self setFetchFailures:(r20 + 1)];
    r22 = [self receiving];
    if ((r22 & 1)) goto label_0x2ba2c0;
    r23 = [self snapshot];
    r24 = [(id)r23 updated];
    r25 = [self setStatus:((r24 == 0) ? @"直播消息暂未返回，正在重试…" : @"连接暂未恢复，保留最后快照")];
    goto label_0x2ba2b8;

label_0x2ba29c: ;
    r26 = [self setStatus:@"已接入直播消息，等待本场榜单"];
    if (!r24) goto label_0x2ba2b8;
    r27 = [self emit];
    if (!r1) goto label_0x2ba2d0;
    r28 = [self polling];
    if (!r28) goto label_0x2ba3a8;

label_0x2ba2d0: ;
    if (!r6) goto label_0x2ba2e4;
    r29 = [self pollInterval];
    goto label_0x2ba338;

label_0x2ba2e4: ;
    r30 = [(id)v0 fetchFailures];
    r31 = [self fetchFailures];
    if (r31 < 3) goto label_0x2ba338;
    r32 = [self fetchFailures];
    goto label_0x2ba33c;

label_0x2ba338: ;
    r33 = [self generation];
    r34 = [self pollTicket];
    r35 = [self setPollTicket:(r34 + 1)];
    *&local_0x48 = /* weak */ self;
    r36 = DY_SDK_CALL(dispatch_time, 0, self, (r34 + 1));
    r37 = DY_SDK_CALL(dispatch_after, r36, dispatch_main_q, &local_0x8);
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
    r1 = [self endSocket];
    r2 = [self current];
    if (!(r2 & 1)) goto label_0x2ba658;
    r3 = [startSocket absoluteString];
    r4 = hook_or_fn_0x2a8b1c(r3, v30, startSocket);
    if (!r4) goto label_0x2baad8;
    r5 = [self setPreparing:0];
    r6 = [self setSocketEndpoint:r4];
    r7 = [NSURLComponents componentsWithURL:r4 resolvingAgainstBaseURL:0];
    r8 = [(id)r7 setScheme:@"https"];
    r9 = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    r10 = [(id)r9 setURLCache:0];
    r11 = [(id)r9 setURLCredentialStorage:0];
    r12 = [(id)r9 setTimeoutIntervalForRequest:0];
    r13 = [(id)r7 URL];
    r14 = hook_or_fn_0x2b5f2c(r9, r13, 0, 0);
    r15 = [self baseQuery];
    r16 = [(id)r15 mutableCopy];
    r17 = [self room];
    r18 = [self webID];
    r19 = [NSString stringWithFormat:@"live_id=1,aid=6383,version_code=180800,webcast_sdk_version=1.0.15,room_id=%@,sub_room_id=,sub_channel_id=,did_rule=3,user_unique_id=%@,device_platform=web,device_type=,ac=,identity=audience"];
    r20 = [(id)r19 dataUsingEncoding:4];
    r21 = [(id)r20 bytes];
    r22 = [(id)r20 length];
    r23 = DY_SDK_CALL(CC_MD5, r21, r22, (v29 - 0x70), 0);
    r24 = DY_SDK_CALL(CC_MD5, (v29 - 0x70), 16, (v29 - 0x90), 0);
    r25 = DY_SDK_CALL(CC_MD5, "", 0, (v29 - 0x80), 0);
    g_data_0x88bb90 = (g_data_0x88bb90 + 1);
    r26 = DY_SDK_CALL(arc4random_uniform, 256, 0, (v29 - 0x80), 0);

label_0x2ba63c: ;
    if (v8 == 9) goto label_0x2ba67c;
    goto label_0x2ba63c;

label_0x2ba658: ;
    r27 = [self stop:@"会话已变化，请重新打开详情"];
    if ((*stack_chk_guard) != v8) goto label_0x2bab08;
    return;
    r28 = DY_SDK_CALL(arc4random_uniform, 256, @"会话已变化，请重新打开详情");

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
    r29 = DY_SDK_CALL(arc4random_uniform, 100);

label_0x2ba714: ;
    if (v8 == 10) goto label_0x2ba764;
    v11[(w10 + 1)] = v11[v15];
    v11[v15] = v11[(w10 + 1)];
    *((v13 + v8) + 0x2) = v11[(v11[(w10 + 1)] + v11[(w10 + 1)])];
    goto label_0x2ba714;

label_0x2ba764: ;

label_0x2ba784: ;
    if (v8 hi 11) goto label_0x2ba7e4;
    *v9 = v11[v11[(*(v10 + v8))]];
    *(v9 + 0x1) = v11[(v10 + v8)[0x2]];
    *(v9 + 0x2) = v11[v16];
    goto label_0x2ba784;

label_0x2ba7e4: ;
    r30 = [NSString stringWithUTF8String:&local_0xe0];
    r31 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x50 count:9];
    r32 = [(id)r16 addEntriesFromDictionary:r31];
    r33 = [(id)r4 absoluteString];
    r34 = hook_or_fn_0x2b832c(r16, r31, &local_0x50);
    r35 = [NSString stringWithFormat:@"%@?%@"];
    r36 = [NSURL URLWithString:r35];
    r37 = [NSMutableURLRequest requestWithURL:r36];
    r38 = [(id)r37 setValue:@"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36" forHTTPHeaderField:@"User-Agent"];
    r39 = [(id)r37 setValue:@"https://live.douyin.com" forHTTPHeaderField:@"Origin"];
    r40 = [(id)r37 setValue:@"https://live.douyin.com/" forHTTPHeaderField:@"Referer"];
    r41 = [(id)r7 URL];
    r42 = hook_or_fn_0x2b8864(r37, r9, r41, @"Referer");
    r43 = [NSOperationQueue mainQueue];
    r44 = [NSURLSession sessionWithConfiguration:r9 delegate:self delegateQueue:r43];
    r45 = [self setSession:r44];
    r46 = [self session];
    r47 = [(id)r46 webSocketTaskWithRequest:r37];
    r48 = [self setSocket:r47];
    r49 = [self socket];
    r50 = [(id)r49 setMaximumMessageSize:0x400000];
    r51 = [self snapshot];
    r52 = [(id)r51 updated];
    if (!(r52 == 0)) goto label_0x2ba9fc;
    r53 = [self audienceMode];
    r54 = [self setStatus:((r53 != 0) ? @"正在连接观众贡献推送…" : @"正在连接本场 PK 推送…")];

label_0x2ba9fc: ;
    r55 = [self emit];
    r56 = [self socket];
    r57 = [(id)r56 resume];
    r58 = [self generation];
    r59 = [self socket];
    r60 = [self receive:r58 socket:r59];
    *&local_0x100 = /* weak */ self;
    r61 = [self generation];
    r62 = [self socketAttempt];
    r63 = DY_SDK_CALL(dispatch_time, 0, 0x218711a00, r58, r59);
    r64 = DY_SDK_CALL(dispatch_after, r63, dispatch_main_q, &local_0x18, r59);
    if ((*stack_chk_guard) != &hook_or_fn_0x2bd114) goto label_0x2bab08;
    return;
    if ((*stack_chk_guard) != &hook_or_fn_0x2bd114) goto label_0x2bab08;
    [(id)r62 socketFailed:@"未取得可用的推送连接，请重试" retry:0];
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
    r1 = [self giftLedger];
    r2 = [(id)r1 markGap];
    r3 = [self socketEndpoint];
    r4 = [self endFetch];
    r5 = [self endSocket];
    r6 = [self setWarming:0];
    r7 = [self setPreparing:0];
    r8 = [self current];
    if (!(r8 & 1)) goto label_0x2babe4;
    if (!retry) goto label_0x2baba4;
    r9 = [self fallbackUsed];
    if (!(r9 & 1)) goto label_0x2bac0c;

label_0x2baba4: ;
    r10 = [self visitorID];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x2babf8;
    r12 = [self setPolling:1];
    r13 = [self setStatus:@"正在切换直播消息通道…"];
    r14 = [self startFetch];
    goto label_0x2bac00;

label_0x2babe4: ;
    r15 = [self stop:@"会话已暂停，请重新打开详情"];
    goto label_0x2bac90;

label_0x2babf8: ;
    r16 = [(id)v0 setStatus:socketFailed];

label_0x2bac00: ;
    r17 = [self emit];
    goto label_0x2bac90;
    r18 = [self setFallbackUsed:1];
    r19 = [(id)r3 host];
    r20 = [(id)r19 isEqual:@"webcast100-ws-web-hl.douyin.com"];
    tmp21 = ((r20 != 0) ? @"webcast100-ws-web-lf.douyin.com" : @"webcast100-ws-web-hl.douyin.com");
    r22 = [NSString stringWithFormat:@"wss://%@/webcast/im/push/v2/"];
    r23 = [NSURL URLWithString:r22];
    r24 = [self startSocket:r23];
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
    r1 = [self fetchSession];
    if (URLSession == r1) goto label_0x2bad08;
    r2 = [self session];
    if (URLSession != r2) goto label_0x2bad10;
    r3 = [self socketFailed:@"推送会话未通过校验，点击重新连接" retry:1];
    goto label_0x2bad10;
    r4 = [self fetchFinished:0];

label_0x2bad10: ;
    return;

label_0x2bad08: ;
    return;
}

// [0x2bad1c..0x2bade4]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x2bad5c;
    r3 = [didReceiveResponse statusCode];
    goto label_0x2bad60;

label_0x2bad5c: ;

label_0x2bad60: ;
    r4 = [self fetchSession];
    if (URLSession != r4) goto label_0x2bada4;
    if (!0) goto label_0x2bada4;
    r5 = [didReceiveResponse expectedContentLength];
    (completionHandler[0x10])(completionHandler, (r5 <= 0x400000));
    return;
    if (r5 > 0x400000) goto label_0x2badac;
    goto label_0x2badd0;
    (completionHandler[0x10])(completionHandler, 0);
    return;

label_0x2badac: ;
    r6 = [self fetchSession];
    if (URLSession != r6) goto label_0x2badd0;
    r7 = [self fetchFinished:0];
    return;

label_0x2bada4: ;
label_0x2badd0: ;
    return;
}

// [0x2bade4..0x2bae80]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [self fetchSession];
    if (URLSession != r1) goto label_0x2bae74;
    r2 = [self fetchData];
    r3 = [(id)r2 length];
    r4 = didReceiveData.length;
    if ((r4 + r3) ls 0x400000) goto label_0x2bae5c;
    r5 = [self fetchFinished:0];
    goto label_0x2bae74;

label_0x2bae5c: ;
    r6 = [(id)v0 fetchData];
    r7 = [(id)r6 appendData:didReceiveData];

label_0x2bae74: ;
    return;
}

// [0x2bae80..0x2bafa0]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self fetchSession];
    if (URLSession == r1) goto label_0x2baef0;
    r2 = [self session];
    if (!didCompleteWithError) goto label_0x2baf04;
    if (URLSession != r2) goto label_0x2baf04;
    r3 = [self socketFailed:@"推送连接未完成，点击重新连接" retry:1];
    goto label_0x2baf04;

label_0x2baef0: ;
    if (!didCompleteWithError) goto label_0x2baf14;
    r4 = [self fetchFinished:0];
    return;

label_0x2baf14: ;
    r5 = [self fetchData];
    r6 = hook_or_fn_0x2a9954(r5, 0);
    if (!r6) goto label_0x2baef8;
    r7 = [self current];
    if (!r7) goto label_0x2baef8;
    r8 = [task response];
    r9 = [NSHTTPURLResponse class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x2baef8;
    r11 = [task response];
    r12 = [self owner];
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
    r1 = [self heartbeat];
    r2 = [(id)r1 invalidate];
    *&local_0x28 = /* weak */ self;
    r3 = [self heartbeatInterval];
    r4 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r5 = [self setHeartbeat:r4];
    r6 = [NSRunLoop mainRunLoop];
    r7 = [self heartbeat];
    r8 = [(id)r6 addTimer:r7 forMode:(*NSRunLoopCommonModes)];
    return;
    goto label_0x2bb078;
    goto label_0x2bb074;
    r9 = __Unwind_Resume(&local_0x28, &local_0x28, r7, (*NSRunLoopCommonModes));

label_0x2bb074: ;
label_0x2bb078: ;
    return;
}

// [0x2bb080..0x2bb260]
- (void)URLSession:(id)URLSession webSocketTask:(id)webSocketTask didOpenWithProtocol:(id)didOpenWithProtocol {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = [self socket];
    if (webSocketTask == r1) goto label_0x2bb0c4;
    goto label_0x2bb188;

label_0x2bb0c4: ;
    r2 = [self session];
    if (URLSession != r2) goto label_0x2bb188;
    r3 = [self current];
    if (!(r3 & 1)) goto label_0x2bb17c;
    r4 = [self setSocketOpen:1];
    r5 = [self setPolling:0];
    r6 = [self setWarming:0];
    r7 = [self setFetchFailures:0];
    r8 = [self setFallbackUsed:0];
    r9 = [self pollTicket];
    r10 = [self setPollTicket:(r9 + 1)];
    r11 = [self endFetch];
    r12 = [self snapshot];
    r13 = [(id)r12 updated];
    if (!r13) goto label_0x2bb194;
    r14 = [self snapshot];
    r15 = [(id)r14 status];
    goto label_0x2bb1b4;

label_0x2bb17c: ;
    r16 = [self stop:@"会话已暂停，请重新连接"];

label_0x2bb188: ;
    return;

label_0x2bb194: ;
    r17 = [self audienceMode];
    r18 = [self setStatus:((r17 != 0) ? @"已连接，等待贡献榜更新" : @"已连接，等待本场 PK 数据")];
    if (!r13) goto label_0x2bb1c8;
    r19 = [self startHeartbeat];
    r20 = hook_or_fn_0x2a65d8(@"hb", 0, 0);
    r21 = [self send:r20];
    r22 = [self emit];
    r23 = [self snapshot];
    r24 = [(id)r23 updated];
    if (!r24) goto label_0x2bb22c;
    goto label_0x2bb0bc;

label_0x2bb22c: ;
    r25 = [self roomScores];
    r26 = [(id)r25 count];
    if (r26) goto label_0x2bb188;
    r27 = [self setWarming:1];
    r28 = [self startFetch];
    goto label_0x2bb188;

label_0x2bb0bc: ;
label_0x2bb1b4: ;
label_0x2bb1c8: ;
    return;
}

// [0x2bb260..0x2bb2dc]
- (void)URLSession:(id)URLSession webSocketTask:(id)webSocketTask didCloseWithCode:(NSInteger)didCloseWithCode reason:(id)reason {
    DYVal r1, r2, r3;
    r1 = [self socket];
    if (webSocketTask == r1) goto label_0x2bb2a0;
    goto label_0x2bb2d0;

label_0x2bb2a0: ;
    r2 = [self session];
    if (URLSession != r2) goto label_0x2bb2d0;
    r3 = [self socketFailed:@"推送已断开，点击重新连接" retry:1];

label_0x2bb2d0: ;
    return;
}

// [0x2bb2dc..0x2bb3b8]
- (void)send:(id)send {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x38;
    r1 = [self socket];
    if (!r1) goto label_0x2bb398;
    r2 = send.length;
    if (!r2) goto label_0x2bb398;
    r3 = [self generation];
    r4 = [self socket];
    *&local_0x38 = /* weak */ self;
    r5 = [[NSURLSessionWebSocketMessage alloc] initWithData:send];
    r6 = [(id)r4 sendMessage:r5 completionHandler:&local_0x0];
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
    r1 = [socket receiveMessageWithCompletionHandler:&local_0x0];
    return;
    r2 = __Unwind_Resume(socket, (v29 - 0x28), &local_0x0, socket);
    return;
}

// [0x2bb438..0x2bb474]
- (void)consume:(id)consume {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a9954(consume, 1, consume);
    if (!r1) goto label_0x2bb468;
    r2 = [self consumeEnvelope:r1 acknowledge:1];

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
    r1 = [self current];
    if (!r1) goto label_0x2bb77c;
    r2 = [consumeEnvelope objectForKeyedSubscript:@"cursor"];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x2bb4b8;
    goto label_0x2bb4d8;
    r4 = [consumeEnvelope objectForKeyedSubscript:@"internal_ext"];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x2bb4e8;

label_0x2bb4d8: ;
    r6 = [self cursorRevision];
    r7 = [self setCursorRevision:(r6 + 1)];
    r8 = [consumeEnvelope objectForKeyedSubscript:@"cursor"];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x2bb520;
    r10 = [consumeEnvelope objectForKeyedSubscript:@"cursor"];
    r11 = [self setCursor:r10];
    r12 = [consumeEnvelope objectForKeyedSubscript:@"internal_ext"];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x2bb558;
    r14 = [consumeEnvelope objectForKeyedSubscript:@"internal_ext"];
    r15 = [self setInternalExt:r14];

label_0x2bb558: ;
    if (!acknowledge) goto label_0x2bb608;
    r16 = [consumeEnvelope objectForKeyedSubscript:@"ack_log"];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x2bb608;
    r18 = [consumeEnvelope objectForKeyedSubscript:@"ack_log"];
    r19 = [(id)r18 UTF8String];
    r20 = DY_SDK_CALL(strtoull, r19, 0, 10);
    r21 = [NSNumber numberWithUnsignedLongLong:r20];
    r22 = [consumeEnvelope objectForKeyedSubscript:@"ack_payload"];
    r23 = hook_or_fn_0x2a65d8(@"ack", r21, r22);
    r24 = [self send:r23];

label_0x2bb608: ;
    r25 = [consumeEnvelope objectForKeyedSubscript:@"fetch_interval"];
    r26 = [(id)r25 doubleValue];
    if ((d8 / 1000) <= 0.0) goto label_0x2bb660;
    r27 = [self setPollInterval:@"fetch_interval"];

label_0x2bb660: ;
    r28 = [consumeEnvelope objectForKeyedSubscript:@"heartbeat"];
    r29 = [(id)r28 doubleValue];
    if (d8 hi 5) goto label_0x2bb6d8;
    r30 = [self heartbeatInterval];
    if (d8 == 30) goto label_0x2bb6d8;
    r31 = [self setHeartbeatInterval:@"heartbeat"];
    r32 = [self socketOpen];
    if (!r32) goto label_0x2bb6d8;
    r33 = [self startHeartbeat];
    r34 = [consumeEnvelope objectForKeyedSubscript:@"messages"];
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r35) goto label_0x2bb778;

label_0x2bb714: ;
    if ((*v8) == (*0x405e000000000000)) goto label_0x2bb724;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);
    r37 = [(*v8)[0] objectForKeyedSubscript:@"method"];
    r38 = [(*v8)[0] objectForKeyedSubscript:@"payload"];
    r39 = [self consumeMethod:r37 payload:r38 native:0];
    if ((0 + 1) < r35) goto label_0x2bb718;
    r40 = [(id)r34 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r40) goto label_0x2bb714;
    if ((*stack_chk_guard) != (*v8)) goto label_0x2bb790;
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
    [self consumeMethod:consumeMethod payload:payload native:native appSchema:0];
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
    r1 = [self current];
    if (!r1) goto label_0x2bb968;
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, consumeMethod, r2, consumeMethod, payload);
    if (!(r3 & 1)) goto label_0x2bb968;
    r4 = hook_or_fn_0x2a6710(payload, r2, consumeMethod, payload);
    r5 = hook_or_fn_0x2a4d9c(r4, r2, consumeMethod, payload);
    r6 = hook_or_fn_0x2a4ffc(r5, 1, consumeMethod, payload);
    r7 = hook_or_fn_0x2a4d9c(r6, 1, consumeMethod, payload);
    r8 = hook_or_fn_0x2a50d0(r7, 3, consumeMethod, payload);
    r9 = hook_or_fn_0x2a1c1c(r8, 3, consumeMethod, payload);
    r10 = [self room];
    r11 = [(id)r9 isEqual:r10];
    if (!r11) goto label_0x2bc508;
    r12 = [self nativeUpdated];
    if (!native) goto label_0x2bb8c0;
    r13 = [NSDate date];
    r14 = [self setNativeUpdated:r13];

label_0x2bb8c0: ;
    r15 = hook_or_fn_0x2a50d0(r7, 2);
    r16 = hook_or_fn_0x2a1c1c(r15, 2);
    if (!r16) goto label_0x2bba28;
    r17 = [(id)r4 bytes];
    r18 = [(id)r4 length];
    r19 = DY_SDK_CALL(CC_MD5, r17, r18, (v29 - 0x70));
    r20 = [NSMutableString stringWithFormat:@"%@:%@:%d:"];

label_0x2bb948: ;
    if (0 == 16) goto label_0x2bb970;
    r21 = [(id)r20 appendFormat:@"%02x"];
    goto label_0x2bb948;

label_0x2bb968: ;
    goto label_0x2bc510;

label_0x2bb970: ;
    r22 = [self messageKeys];
    r23 = [(id)r22 containsObject:r20];
    if (!(r23 & 1)) goto label_0x2bb9c0;
    if (!native) goto label_0x2bb9b8;
    if (r12) goto label_0x2bb9b8;
    r24 = [self emit];
    goto label_0x2bc504;

label_0x2bb9c0: ;
    r25 = [self messageKeys];
    r26 = [(id)r25 addObject:r20];
    r27 = [self messageKeys];
    r28 = [(id)r27 count];
    if (r28 < 0x401) goto label_0x2bba20;
    r29 = [self messageKeys];
    r30 = [(id)r29 removeObjectAtIndex:0];

label_0x2bba28: ;
    r31 = [consumeMethod isEqual:@"WebcastBattleStatusMessage"];
    if (!r31) goto label_0x2bbbe8;
    r32 = hook_or_fn_0x2a50d0(r5, 4, @"WebcastBattleStatusMessage");
    r33 = hook_or_fn_0x2a50d0(r7, 4, @"WebcastBattleStatusMessage");
    r34 = [(id)r33 UTF8String];
    r35 = DY_SDK_CALL(strtoull, r34, 0, 10);
    r36 = [self pkClock];
    if (((r35 < (0x174876e7ff + 1)) ? 1000 : r35) ls r36) goto label_0x2bbbf0;
    r37 = hook_or_fn_0x2a50d0(r5, 2, 10);
    r38 = hook_or_fn_0x2a1c1c(r37, 2, 10);
    if (!r38) goto label_0x2bbbfc;
    r39 = [@[@"1", @"2", @"3", @"4", @"5"] containsObject:r32];
    if (!r39) goto label_0x2bbbf0;
    r40 = hook_or_fn_0x2a50d0(r5, 9, r32);
    r41 = [(id)r40 UTF8String];
    r42 = DY_SDK_CALL(strtoull, r41, 0, 10);
    r43 = hook_or_fn_0x2a50d0(r5, 8, 10);
    r44 = [(id)r43 UTF8String];
    r45 = DY_SDK_CALL(strtoull, r44, 0, 10);
    r46 = hook_or_fn_0x2a50d0(r5, 6, 10);
    r47 = [(id)r46 UTF8String];
    r48 = DY_SDK_CALL(strtoull, r47, 0, 10);
    if (!(((r48 - 1) == 0x2a3) ? 1000 : (((r42 - 1) < 0x174876e7ff) ? v10 : r42))) goto label_0x2bbc04;
    r49 = [NSDate date];
    r50 = [(id)r49 timeIntervalSince1970];
    tmp51 = ((((r48 - 1) == 0x2a3) ? 1000 : (((r42 - 1) < 0x174876e7ff) ? v10 : r42)) hi 0x5c0000);
    goto label_0x2bbc0c;

label_0x2bbbe8: ;
    goto label_0x2bbc84;

label_0x2bbbf0: ;
    goto label_0x2bbc7c;

label_0x2bbbfc: ;
    goto label_0x2bbc74;

label_0x2bbc04: ;

label_0x2bbc0c: ;
    r52 = [self setPkClock:self];
    r53 = [(id)r32 isEqual:@"1"];
    r54 = [NSNumber numberWithInt:@"1"];
    r55 = [self setPkActive:r54];
    r56 = [NSDate date];
    r57 = [self setPkUpdated:r56];

label_0x2bbc84: ;
    r58 = [consumeMethod isEqual:@"WebcastGiftMessage"];
    if (!r58) goto label_0x2bbcb8;
    r59 = [self giftLedger];
    r60 = [(id)r59 consumePayload:r4];
    if (!(r60 & 1)) goto label_0x2bbdc0;
    goto label_0x2bc4f4;

label_0x2bbcb8: ;
    r61 = [consumeMethod isEqual:@"WebcastRoomRankMessage"];
    if (!r61) goto label_0x2bbd54;
    r62 = [self room];
    r63 = hook_or_fn_0x2a5274(r4, r62, (v29 - 0x70), appSchema);
    if (!r63) goto label_0x2bbdb8;
    r64 = [self audienceClock];
    r65 = [self setAudienceClock:((r64 hi r16) ? r64 : r16)];
    r66 = [self roomScores];
    r67 = [(id)r66 mutableCopy];
    if (!r67) goto label_0x2bbed0;
    goto label_0x2bbedc;

label_0x2bbd54: ;
    r68 = [self snapshot];
    r69 = [self room];
    r70 = [(id)r68 consume:consumeMethod payload:r4 room:r69];
    if (!r70) goto label_0x2bbdac;
    r71 = [consumeMethod isEqual:@"LinkMicMethod"];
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
    r72 = [self socketOpen];
    if ((r72 & 1)) goto label_0x2bc4fc;
    r73 = [self setStatus:@"已接入当前房间消息，等待本场榜单"];
    goto label_0x2bc4fc;

label_0x2bbdf0: ;
    r74 = [consumeMethod isEqual:@"WebcastLinkMicMethod"];

label_0x2bbe00: ;
    r75 = [consumeMethod isEqual:@"WebcastLinkMicBattleFinishMethod"];
    if (!(r75 & 1)) goto label_0x2bbe1c;
    goto label_0x2bbe2c;

label_0x2bbe1c: ;
    r76 = [consumeMethod isEqual:@"WebcastLinkMicBattleFinish"];

label_0x2bbe2c: ;
    r77 = [consumeMethod isEqual:@"WebcastLinkMicArmiesMethod"];
    if ((r77 & 1)) goto label_0x2bbe50;
    r78 = [consumeMethod isEqual:@"WebcastLinkMicArmiesMessage"];
    if (!r78) goto label_0x2bc1b4;

label_0x2bbe50: ;
    r79 = [self snapshot];
    r80 = [(id)r79 seats];
    r81 = [(id)r80 count];
    if (!r81) goto label_0x2bc1ac;
    r82 = [self snapshot];
    r83 = [(id)r82 updated];
    if (!r83) goto label_0x2bc1bc;
    r84 = [self snapshot];
    r85 = [(id)r84 finished];
    goto label_0x2bc1c0;

label_0x2bbed0: ;
    r86 = [r74[0xcf8] new];
    r87 = [(id)r74 roomScoreOrder];
    if (r87) goto label_0x2bbf0c;
    r88 = [NSMutableOrderedSet new];
    r89 = [(id)r74 setRoomScoreOrder:r88];

label_0x2bbf0c: ;
    r90 = [(id)r74 roomScoreTimes];
    if (r90) goto label_0x2bbf40;
    r91 = [r74[0xcf8] new];
    r92 = [(id)r74 setRoomScoreTimes:r91];
    r93 = [(id)r63 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r93) goto label_0x2bc088;

label_0x2bbf5c: ;
    if ((*v8) == (*v8)) goto label_0x2bbf6c;
    r94 = DY_SDK_CALL(objc_enumerationMutation, r63);

label_0x2bbf6c: ;
    r95 = [(id)r74 roomScoreTimes];
    r96 = [(id)r95 objectForKeyedSubscript:v8[0]];
    if (!r96) goto label_0x2bbfe0;
    r97 = [(id)r74 roomScoreTimes];
    r98 = [(id)r97 objectForKeyedSubscript:v8[0]];
    r99 = [(id)r98 unsignedLongLongValue];
    if (r99 < r76) goto label_0x2bbfe4;
    goto label_0x2bc070;
    r100 = [NSNumber numberWithUnsignedLongLong:r76];
    r101 = [self roomScoreTimes];
    r102 = [(id)r101 setObject:r100 forKeyedSubscript:v8[0]];
    r103 = [(id)r63 objectForKeyedSubscript:v8[0]];
    r104 = [(id)r86 setObject:r103 forKeyedSubscript:v8[0]];
    r105 = [self roomScoreOrder];
    r106 = [(id)r105 removeObject:v8[0]];
    r107 = [self roomScoreOrder];
    r108 = [(id)r107 addObject:v8[0]];
    if ((0 + 1) < r93) goto label_0x2bbf60;
    r109 = [(id)r63 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r109) goto label_0x2bbf5c;

label_0x2bc088: ;
    r110 = [self roomScoreOrder];
    r111 = [(id)r110 count];
    if (r111 < 0x7d1) goto label_0x2bc148;
    r112 = [self roomScoreOrder];
    r113 = [(id)r112 firstObject];
    r114 = [(id)r86 removeObjectForKey:r113];
    r115 = [self roomScoreTimes];
    r116 = [self roomScoreOrder];
    r117 = [(id)r116 firstObject];
    r118 = [(id)r115 removeObjectForKey:r117];
    r119 = [self roomScoreOrder];
    r120 = [(id)r119 removeObjectAtIndex:0];
    goto label_0x2bc094;

label_0x2bc148: ;
    r121 = [(id)v0 roomScores];
    r122 = [(id)r86 isEqual:r121];
    r123 = [self setRoomScores:r86];
    if ((r122 & 1)) goto label_0x2bbdbc;

label_0x2bc178: ;
    r124 = [self audienceMode];
    if (!r124) goto label_0x2bc1a4;
    r125 = [self roomRankStatus];
    r126 = [self setStatus:r125];
    goto label_0x2bc4f4;

label_0x2bc1ac: ;
    goto label_0x2bc1c8;

label_0x2bc1b4: ;
    goto label_0x2bc1d4;

label_0x2bc1bc: ;

label_0x2bc1d4: ;
    r127 = [(id)r5 isEqual:@"WebcastLinkmicTeamfightMessage"];
    if ((r127 & 1)) goto label_0x2bc1f8;
    r128 = [(id)r5 isEqual:@"WebcastLinkmicTeamfightScoreMessage"];
    if (!(v8 & 1)) goto label_0x2bc2bc;

label_0x2bc1f8: ;
    r129 = hook_or_fn_0x2a50d0(r7, 4);
    r130 = [(id)r129 UTF8String];
    r131 = DY_SDK_CALL(strtoull, r130, 0, 10);
    if (!((r131 < (0x174876e7ff + 1)) ? 1000 : r131)) goto label_0x2bc4b8;
    r132 = [self pkClock];
    if (((r131 < (0x174876e7ff + 1)) ? 1000 : r131) < r132) goto label_0x2bc4b8;
    r133 = [self snapshot];
    r134 = [(id)r133 battle];
    r135 = [(id)r134 length];
    if (!r135) goto label_0x2bc4b8;
    r136 = [self setPkClock:((r131 < (0x174876e7ff + 1)) ? 1000 : r131)];
    r137 = [self snapshot];
    r138 = [(id)r137 finished];
    if (!(r138 & 1)) goto label_0x2bc388;
    goto label_0x2bc3a4;

label_0x2bc2bc: ;
    if (!r133) goto label_0x2bc380;
    r139 = [self snapshot];
    r140 = [(id)r139 battle];
    r141 = [(id)r140 length];
    if (!r141) goto label_0x2bc3f0;
    r142 = [self snapshot];
    r143 = [(id)r142 seats];
    r144 = [(id)r143 count];
    if (r144 < 2) goto label_0x2bc3f8;
    r145 = [self snapshot];
    r146 = [(id)r145 updated];
    if (!r146) goto label_0x2bc528;
    r147 = [self snapshot];
    r148 = [(id)r147 finished];
    if (!(v8 & 1)) goto label_0x2bc534;
    goto label_0x2bc414;
    goto label_0x2bc404;

label_0x2bc388: ;
    r149 = [0 snapshot];
    r150 = [(id)r149 settled];

label_0x2bc3a4: ;
    r151 = [(id)r133 numberWithInt:v2];
    r152 = [0 setPkActive:r151];
    if ((r138 & 1)) goto label_0x2bc3c8;
    r153 = [NSDate date];
    r154 = [0 setPkUpdated:r153];
    goto label_0x2bc4b8;
    goto label_0x2bc400;

label_0x2bc3f8: ;

label_0x2bc400: ;

label_0x2bc404: ;
    if (!r138) goto label_0x2bc478;

label_0x2bc414: ;
    r155 = [self snapshot];
    r156 = [(id)r155 battle];
    r157 = [(id)r156 length];
    if (!r157) goto label_0x2bc460;
    r158 = [self snapshot];
    r159 = [(id)r158 settled];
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
    r160 = [self snapshot];
    r161 = [(id)r160 status];
    r162 = [self setStatus:r161];

label_0x2bc4f4: ;
    r163 = [self mergeAudienceScores];

label_0x2bc4fc: ;
    r164 = [self emit];
    if ((*stack_chk_guard) != v8) goto label_0x2bc548;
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
    r1 = [self roomScores];
    r2 = [(id)r1 allValues];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x2bc614;

label_0x2bc5ac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2bc5bc;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] objectForKeyedSubscript:@"hidden"];
    r6 = [(id)r5 boolValue];
    if (!r6) goto label_0x2bc5e0;
    goto label_0x2bc600;
    r7 = [(*v8)[0] objectForKeyedSubscript:@"score"];
    r8 = [(id)r7 length];
    if (r8) goto label_0x2bc61c;
    if ((0 + 1) < r3) goto label_0x2bc5b0;
    r9 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x2bc5ac;

label_0x2bc614: ;
    if ((*stack_chk_guard) != v8) goto label_0x2bc634;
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
    r1 = scoresForAudienceAnchor.length;
    if (!r1) goto label_0x2bc688;
    r2 = [self snapshot];
    r3 = [(id)r2 contributionIndexForAnchor:scoresForAudienceAnchor];
    goto label_0x2bc68c;

label_0x2bc688: ;
    r4 = [0 mutableCopy];
    if (!r4) goto label_0x2bc6a8;
    goto label_0x2bc6b8;

label_0x2bc6a8: ;
    r5 = [NSMutableDictionary new];
    r6 = [self roomScores];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r7) goto label_0x2bc7f4;

label_0x2bc6f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2bc708;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x2bc708: ;
    r9 = [self roomScores];
    r10 = [(id)r9 objectForKeyedSubscript:v8[0]];
    r11 = [(id)r10 objectForKeyedSubscript:@"hidden"];
    r12 = [(id)r11 boolValue];
    if ((r12 & 1)) goto label_0x2bc770;
    r13 = [(id)r10 objectForKeyedSubscript:@"score"];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x2bc794;

label_0x2bc774: ;
    r15 = [(id)r5 setObject:r10 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r7) goto label_0x2bc6fc;
    goto label_0x2bc7e4;
    r16 = [(id)r5 objectForKeyedSubscript:v8[0]];
    r17 = [(id)r16 objectForKeyedSubscript:@"score"];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x2bc774;
    goto label_0x2bc77c;
    r19 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r19) goto label_0x2bc6f8;
    r20 = [(id)r5 count];
    if ((*stack_chk_guard) != r18) goto label_0x2bc828;
    return ((r20 == 0) ? 0 : r5);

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
    r1 = [self audienceAnchor];
    r2 = [self scoresForAudienceAnchor:r1];
    r3 = [self setAudienceScores:r2];
    return;
}

// [0x2bc874..0x2bca18]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50, local_0x68;
    DYVal stack_chk_guard, v8;
    if (self[0x158]) goto label_0x2bc8b4;
    r1 = [NSNull null];

label_0x2bc8b4: ;
    if (self[0x168]) goto label_0x2bc8d8;
    r2 = [NSNull null];

label_0x2bc8d8: ;
    if (self[0x160]) goto label_0x2bc8fc;
    r3 = [NSNull null];

label_0x2bc8fc: ;
    r4 = [NSArray arrayWithObjects:&local_0x50 count:3];
    if (!self[0x160]) goto label_0x2bc9fc;
    if (!self[0x168]) goto label_0x2bca04;

label_0x2bc924: ;
    if (!self[0x158]) goto label_0x2bca0c;
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x68 count:16];
    if (!r5) goto label_0x2bc9a8;

label_0x2bc940: ;
    if ((*v8) == (*v8)) goto label_0x2bc950;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x2bc950: ;
    r7 = [NSNull null];
    if (v8[0] == r7) goto label_0x2bc990;
    r8 = NSNotificationCenter.defaultCenter;
    r9 = [(id)r8 removeObserver:v8[0]];
    if ((0 + 1) < r5) goto label_0x2bc944;
    r10 = [(id)r4 countByEnumeratingWithState:&local_0x10 objects:&local_0x68 count:16];
    if (r10) goto label_0x2bc940;
    if (!self[0x160]) goto label_0x2bc9b8;
    r11 = hook_or_fn_0x2a7834(0, &local_0x10, &local_0x68);

label_0x2bc9b8: ;
    r12 = [self[0x48] invalidate];
    r13 = [self[0x38] cancel];
    r14 = [self[0x28] invalidateAndCancel];
    r15 = [self[0x30] cancelWithCloseCode:1000 reason:0];
    r16 = [self[0x20] invalidateAndCancel];
    r17 = [super dealloc];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x2bca14;
    return;
    if (@selector(iconOnlyMode)) goto label_0x2bc924;
    if ((*v8)) goto label_0x2bc928;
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

// [0x2bcdb4..0x2bce60]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
