// ============================================================================
//  DY778LAPush.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPush : NSObject
//  Layout    : Binary Class @ 0x885ea8 | Instance Size: 40 bytes
//  Members   : 4 ivars, 19 properties, 30 methods, 7 helper/hook funcs
//  Class Refs: DY778LAStream, NSHashTable, NSMapTable, NSString, NSURL
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2bd290..0x2bd380]
DYVal hook_or_fn_0x2bd290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x20)) goto label_0x2bd370;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2bd370;
    r2 = [(id)*(arg0 + 0x20) current];
    if (!r2) goto label_0x2bd370;
    r3 = [(id)arg1 userInfo];
    r4 = [(id)r3 objectForKeyedSubscript:@"method"];
    r5 = [(id)arg1 userInfo];
    r6 = [(id)r5 objectForKeyedSubscript:@"payload"];
    r7 = [(id)arg1 userInfo];
    r8 = [(id)r7 objectForKeyedSubscript:@"appSchema"];
    r9 = [(id)r8 boolValue];
    r10 = [(id)*(arg0 + 0x20) consumeMethod:r4 payload:r6 native:1 appSchema:r9];
    return arg1;

label_0x2bd370: ;
    return (DYVal)DYVal();
}

// [0x2bd380..0x2bd408]
DYVal hook_or_fn_0x2bd380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2bd3f4;
    r2 = [(id)*(arg0 + 0x20) preparationTicket];
    if (r2 != arg0[0x30]) goto label_0x2bd3f0;
    r3 = [(id)*(arg0 + 0x20) preparing];
    if (!r3) goto label_0x2bd400;
    r4 = [(id)*(arg0 + 0x20) socketFailed:@"连接超时，点击重新连接" retry:0];
    goto label_0x2bd3f4;

label_0x2bd3f4: ;
    return *(arg0 + 0x20);

label_0x2bd400: ;
    return v0;

label_0x2bd3f0: ;
    return (DYVal)DYVal();
}

// [0x2bd408..0x2bd4e0] // Refs: NSURL
DYVal hook_or_fn_0x2bd408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v2;
    if (!*(arg0 + 0x20)) goto label_0x2bd4d4;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2bd4d4;
    r2 = [(id)*(arg0 + 0x20) preparationTicket];
    if (r2 != arg0[0x30]) goto label_0x2bd4d4;
    r3 = [(id)*(arg0 + 0x20) preparing];
    if (!r3) goto label_0x2bd4d4;
    r4 = [(id)*(arg0 + 0x20) current];
    if (!(r4 & 1)) goto label_0x2bd4a8;
    r5 = hook_or_fn_0x2b60cc(r4, arg1, arg2, arg3);
    r6 = [(id)*(arg0 + 0x20) setVisitorID:r5];
    r7 = [(id)*(arg0 + 0x20) visitorID];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x2bd4b8;
    r9 = [NSURL URLWithString:@"wss://webcast100-ws-web-lf.douyin.com/webcast/im/push/v2/"];
    r10 = [(id)*(arg0 + 0x20) startSocket:r9];
    goto label_0x2bd4d4;

label_0x2bd4a8: ;
    r11 = [(id)*(arg0 + 0x20) stop:@"会话已变化，请重新打开详情"];
    goto label_0x2bd4d4;
    r12 = [(id)*(arg0 + 0x20) setPreparing:0];
    r13 = [(id)*(arg0 + 0x20) setStatus:@"直播消息暂未就绪，点击重新连接"];
    r14 = [(id)*(arg0 + 0x20) emit];

label_0x2bd4d4: ;
    return *(arg0 + 0x20);

label_0x2bd4b8: ;
    return (DYVal)DYVal();
}

// [0x2bd4e0..0x2bd57c]
DYVal hook_or_fn_0x2bd4e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x2bd574;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x2bd574;
    r2 = [(id)*(arg0 + 0x20) setNotificationPending:0];
    r3 = [(id)*(arg0 + 0x20) changed];
    if (!r3) goto label_0x2bd574;
    r4 = [(id)*(arg0 + 0x20) changed];
    return (r4[0x10])(r4, arg1, 0, arg3);
    return *(arg0 + 0x20);

label_0x2bd574: ;
    return v0;
}

// [0x2bd57c..0x2bd5c4]
DYVal hook_or_fn_0x2bd57c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) close];
    r2 = [(id)*(arg0 + 0x20) setStatus:@"账号或会话已变化，请重新打开详情"];
    r3 = [(id)*(arg0 + 0x20) emit];
    return *(arg0 + 0x20);
}

// [0x2bd5c4..0x2bd60c]
DYVal hook_or_fn_0x2bd5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) close];
    r2 = [(id)*(arg0 + 0x20) setStatus:@"已暂停，返回后可重新连接"];
    r3 = [(id)*(arg0 + 0x20) emit];
    return *(arg0 + 0x20);
}

// [0x2bde50..0x2bdf10]
DYVal hook_or_fn_0x2bde50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)*(arg0 + 0x20) listeners];
    r2 = [(id)r1 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2bdef8;

label_0x2bdea0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2bdeb0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x2bdeb0: ;
    r5 = [v8[0] changed];
    if (!r5) goto label_0x2bdee4;
    r6 = [v8[0] changed];
    return (r6[0x10])(r6);
    if ((0 + 1) < r3) goto label_0x2bdea4;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x2bdea0;
    if ((*stack_chk_guard) != r6[0x10]) goto label_0x2bdf0c;
    return r2;

label_0x2bdf0c: ;

label_0x2bdea4: ;
label_0x2bdee4: ;
label_0x2bdef8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPush

@implementation DY778LAPush

// [0x2bd60c..0x2bd6ec]
- (id)status {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self audienceMode];
    if (!r1) goto label_0x2bd6a8;
    r2 = [self stream];
    r3 = [(id)r2 roomScores];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x2bd6a0;
    r5 = [self stream];
    r6 = [(id)r5 receiving];
    if (!r6) goto label_0x2bd6a8;
    r7 = [self stream];
    r8 = [(id)r7 roomRankStatus];
    goto label_0x2bd6dc;

label_0x2bd6a8: ;
    r9 = [(id)r7 stream];
    r10 = [(id)r9 status];
    return ((r10 == 0) ? @"连接已暂停，点击重新连接" : r10);

label_0x2bd6a0: ;
label_0x2bd6dc: ;
    return (id)DYVal();
}

// [0x2bd6ec..0x2bd724]
- (id)battle {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 battle];
    return r2;
}

// [0x2bd724..0x2bd75c]
- (id)teams {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 teams];
    return r2;
}

// [0x2bd75c..0x2bd794]
- (id)seats {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 seats];
    return r2;
}

// [0x2bd794..0x2bd7cc]
- (id)teamScores {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 teamScores];
    return r2;
}

// [0x2bd7cc..0x2bd7f8]
- (BOOL)battleSettled {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 battleSettled];
    return r2;
}

// [0x2bd7f8..0x2bd824]
- (BOOL)battleFinished {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 battleFinished];
    return r2;
}

// [0x2bd824..0x2bd85c]
- (id)pkActive {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 pkActive];
    return r2;
}

// [0x2bd85c..0x2bd894]
- (id)pkUpdated {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 pkUpdated];
    return r2;
}

// [0x2bd894..0x2bd8cc]
- (id)profiles {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 profiles];
    return r2;
}

// [0x2bd8cc..0x2bd904]
- (id)giftLedger {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 giftLedger];
    return r2;
}

// [0x2bd904..0x2bd93c]
- (id)updated {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 updated];
    return r2;
}

// [0x2bd93c..0x2bd968]
- (BOOL)receiving {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 receiving];
    return r2;
}

// [0x2bd968..0x2bd994]
- (BOOL)connecting {
    DYVal r1, r2;
    r1 = [self stream];
    r2 = [(id)r1 connecting];
    return r2;
}

// [0x2bd994..0x2bd9e8]
- (id)audienceScores {
    DYVal r1, r2, r3;
    r1 = [self stream];
    r2 = [self audienceAnchor];
    r3 = [(id)r1 scoresForAudienceAnchor:r2];
    return r3;
}

// [0x2bd9e8..0x2bda1c]
- (void)connectRoom:(id)connectRoom {
    DYVal r1, r2, r3;
    r1 = [self setAudienceMode:0];
    r2 = [self setAudienceAnchor:0];
    r3 = [self subscribeRoom:connectRoom];
    return;
}

// [0x2bda1c..0x2bda24]
- (void)connectAudienceRoom:(id)connectAudienceRoom {
    [self connectAudienceRoom:connectAudienceRoom anchor:0];
    return;
}

// [0x2bda24..0x2bda78]
- (void)connectAudienceRoom:(id)connectAudienceRoom anchor:(id)anchor {
    DYVal r1, r2, r3, r4;
    r1 = [self setAudienceMode:1];
    r2 = hook_or_fn_0x2a1c1c(anchor, 1, anchor);
    r3 = [self setAudienceAnchor:r2];
    r4 = [self subscribeRoom:connectAudienceRoom];
    return;
}

// [0x2bda78..0x2bdd0c]
- (void)subscribeRoom:(id)subscribeRoom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x20, local_0x48;
    DYVal v30;
    r1 = hook_or_fn_0x2a1c1c(subscribeRoom, v30, subscribeRoom);
    if (!r1) goto label_0x2bdb48;
    r2 = [self stream];
    r3 = [(id)r2 room];
    r4 = [(id)r3 isEqual:r1];
    if (!r4) goto label_0x2bdb40;
    r5 = [self stream];
    r6 = [(id)r5 current];
    if (!r6) goto label_0x2bdb48;
    r7 = [self stream];
    r8 = [self audienceMode];
    r9 = [(id)r7 openRoom:r1 audience:r8];
    r10 = [self stream];
    r11 = [(id)r10 emit];
    goto label_0x2bdce8;

label_0x2bdb48: ;
    r12 = [(id)r10 audienceAnchor];
    r13 = [(id)r10 audienceMode];
    r14 = [(id)r10 close];
    r15 = [(id)r10 setAudienceAnchor:r12];
    r16 = [(id)r10 setAudienceMode:r13];
    if (!r1) goto label_0x2bdce4;
    if (g_data_0x88e698) goto label_0x2bdba8;
    r17 = [NSMapTable strongToWeakObjectsMapTable];
    g_data_0x88e698 = r17;

label_0x2bdba8: ;
    r18 = hook_or_fn_0x191df0();
    r19 = [NSString stringWithFormat:@"%@:%lu:%@"];
    r20 = [(id)g_data_0x88e698 objectForKey:r19];
    if (!r20) goto label_0x2bdc28;
    r21 = [(id)r20 current];
    if (!(r21 & 1)) goto label_0x2bdc28;
    goto label_0x2bdca4;

label_0x2bdc28: ;
    r22 = [DY778LAStream new];
    r23 = [NSHashTable weakObjectsHashTable];
    r24 = [(id)r22 setListeners:r23];
    *&local_0x48 = /* weak */ r22;
    r25 = [(id)r22 setChanged:&local_0x20];
    r26 = [(id)g_data_0x88e698 setObject:r22 forKey:r19];
    r27 = [(id)r10 setStream:r22];
    r28 = [(id)r22 listeners];
    r29 = [(id)r28 addObject:r10];
    r30 = [(id)r22 openRoom:r1 audience:r13];
    r31 = [(id)r22 emit];

label_0x2bdce4: ;

label_0x2bdce8: ;
    return;
    goto label_0x2bdd00;
    r32 = __Unwind_Resume(subscribeRoom);

label_0x2bdb40: ;
label_0x2bdca4: ;
label_0x2bdd00: ;
    return;
}

// [0x2bdd0c..0x2bdd8c]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self stream];
    r2 = [self setStream:0];
    r3 = [self setAudienceAnchor:0];
    r4 = [(id)r1 listeners];
    r5 = [(id)r4 removeObject:self];
    if (!r1) goto label_0x2bdd80;
    r6 = [(id)r1 listeners];
    r7 = [(id)r6 count];
    if (r7) goto label_0x2bdd80;
    r8 = [(id)r1 close];

label_0x2bdd80: ;
    return;
}

// [0x2bdd8c..0x2bddf8]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self[0x18] listeners];
    r2 = [(id)r1 removeObject:self];
    if (!self[0x18]) goto label_0x2bdde4;
    r3 = [self[0x18] listeners];
    r4 = [(id)r3 count];
    if (r4) goto label_0x2bdde4;
    r5 = [self[0x18] close];

label_0x2bdde4: ;
    r6 = [super dealloc];
    return;
}

// [0x2bddf8..0x2bddfc]
- (id /* block */)changed {
    return self->_changed;
}

// [0x2bddfc..0x2bde00]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x2bde00..0x2bde04]
- (id)stream {
    return self->_stream;
}

// [0x2bde04..0x2bde20]
- (void)setStream:(id)stream {
    self->_stream = stream;
    return;
}

// [0x2bde20..0x2bde24]
- (id)audienceAnchor {
    return self->_audienceAnchor;
}

// [0x2bde24..0x2bde28]
- (void)setAudienceAnchor:(id)audienceAnchor {
    self->_audienceAnchor = audienceAnchor;
    return;
}

// [0x2bde28..0x2bde2c]
- (BOOL)audienceMode {
    return self->_audienceMode;
}

// [0x2bde2c..0x2bde30]
- (void)setAudienceMode:(BOOL)audienceMode {
    self->_audienceMode = audienceMode;
    return;
}

// [0x2bde30..0x2bde50]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
