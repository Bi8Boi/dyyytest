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
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2bd370;
    r2 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!r2) goto label_0x2bd370;
    r3 = DYMsg(arg1, @selector(userInfo));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"method");
    r5 = DYMsg(arg1, @selector(userInfo));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"payload");
    r7 = DYMsg(arg1, @selector(userInfo));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"appSchema");
    r9 = DYMsg(r8, @selector(boolValue));
    r10 = DYMsg(*(arg0 + 0x20), @selector(consumeMethod:payload:native:appSchema:), r4, r6, 1, r9);
    return arg1;

label_0x2bd370: ;
    return (DYVal)DYVal();
}

// [0x2bd380..0x2bd408]
DYVal hook_or_fn_0x2bd380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2bd3f4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(preparationTicket));
    if (r2 != arg0[0x30]) goto label_0x2bd3f0;
    r3 = DYMsg(*(arg0 + 0x20), @selector(preparing));
    if (!r3) goto label_0x2bd400;
    r4 = DYMsg(*(arg0 + 0x20), @selector(socketFailed:retry:), @"连接超时，点击重新连接", 0);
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2bd4d4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(preparationTicket));
    if (r2 != arg0[0x30]) goto label_0x2bd4d4;
    r3 = DYMsg(*(arg0 + 0x20), @selector(preparing));
    if (!r3) goto label_0x2bd4d4;
    r4 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!(r4 & 1)) goto label_0x2bd4a8;
    r5 = hook_or_fn_0x2b60cc(r4, arg1, arg2, arg3);
    r6 = DYMsg(*(arg0 + 0x20), @selector(setVisitorID:), r5);
    r7 = DYMsg(*(arg0 + 0x20), @selector(visitorID));
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x2bd4b8;
    r9 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"wss://webcast100-ws-web-lf.douyin.com/webcast/im/push/v2/");
    r10 = DYMsg(*(arg0 + 0x20), @selector(startSocket:), r9);
    goto label_0x2bd4d4;

label_0x2bd4a8: ;
    r11 = DYMsg(*(arg0 + 0x20), @selector(stop:), @"会话已变化，请重新打开详情");
    goto label_0x2bd4d4;
    r12 = DYMsg(*(arg0 + 0x20), @selector(setPreparing:), 0);
    r13 = DYMsg(*(arg0 + 0x20), @selector(setStatus:), @"直播消息暂未就绪，点击重新连接");
    r14 = DYMsg(*(arg0 + 0x20), @selector(emit));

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
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2bd574;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setNotificationPending:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(changed));
    if (!r3) goto label_0x2bd574;
    r4 = DYMsg(*(arg0 + 0x20), @selector(changed));
    return (r4[0x10])(r4, arg1, 0, arg3);
    return *(arg0 + 0x20);

label_0x2bd574: ;
    return v0;
}

// [0x2bd57c..0x2bd5c4]
DYVal hook_or_fn_0x2bd57c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(close));
    r2 = DYMsg(*(arg0 + 0x20), @selector(setStatus:), @"账号或会话已变化，请重新打开详情");
    r3 = DYMsg(*(arg0 + 0x20), @selector(emit));
    return *(arg0 + 0x20);
}

// [0x2bd5c4..0x2bd60c]
DYVal hook_or_fn_0x2bd5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(close));
    r2 = DYMsg(*(arg0 + 0x20), @selector(setStatus:), @"已暂停，返回后可重新连接");
    r3 = DYMsg(*(arg0 + 0x20), @selector(emit));
    return *(arg0 + 0x20);
}

// [0x2bde50..0x2bdf10]
DYVal hook_or_fn_0x2bde50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(listeners));
    r2 = DYMsg(r1, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x2bdef8;

label_0x2bdea0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2bdeb0;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2bdeb0: ;
    r5 = DYMsg(v8[0], @selector(changed));
    if (!r5) goto label_0x2bdee4;
    r6 = DYMsg(v8[0], @selector(changed));
    return (r6[0x10])(r6);
    if ((0 + 1) < r3) goto label_0x2bdea4;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x2bdea0;
    if (stack_chk_guard != r6[0x10]) goto label_0x2bdf0c;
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
    r1 = DYMsg(self, @selector(audienceMode));
    if (!r1) goto label_0x2bd6a8;
    r2 = DYMsg(self, @selector(stream));
    r3 = DYMsg(r2, @selector(roomScores));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x2bd6a0;
    r5 = DYMsg(self, @selector(stream));
    r6 = DYMsg(r5, @selector(receiving));
    if (!r6) goto label_0x2bd6a8;
    r7 = DYMsg(self, @selector(stream));
    r8 = DYMsg(r7, @selector(roomRankStatus));
    goto label_0x2bd6dc;

label_0x2bd6a8: ;
    r9 = DYMsg(r7, @selector(stream));
    r10 = DYMsg(r9, @selector(status));
    return ((r10 == 0) ? DYVal(@"连接已暂停，点击重新连接" ) : DYVal(r10));

label_0x2bd6a0: ;
label_0x2bd6dc: ;
    return (id)DYVal();
}

// [0x2bd6ec..0x2bd724]
- (id)battle {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(battle));
    return r2;
}

// [0x2bd724..0x2bd75c]
- (id)teams {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(teams));
    return r2;
}

// [0x2bd75c..0x2bd794]
- (id)seats {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(seats));
    return r2;
}

// [0x2bd794..0x2bd7cc]
- (id)teamScores {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(teamScores));
    return r2;
}

// [0x2bd7cc..0x2bd7f8]
- (BOOL)battleSettled {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(battleSettled));
    return r2;
}

// [0x2bd7f8..0x2bd824]
- (BOOL)battleFinished {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(battleFinished));
    return r2;
}

// [0x2bd824..0x2bd85c]
- (id)pkActive {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(pkActive));
    return r2;
}

// [0x2bd85c..0x2bd894]
- (id)pkUpdated {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(pkUpdated));
    return r2;
}

// [0x2bd894..0x2bd8cc]
- (id)profiles {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(profiles));
    return r2;
}

// [0x2bd8cc..0x2bd904]
- (id)giftLedger {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(giftLedger));
    return r2;
}

// [0x2bd904..0x2bd93c]
- (id)updated {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(updated));
    return r2;
}

// [0x2bd93c..0x2bd968]
- (BOOL)receiving {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(receiving));
    return r2;
}

// [0x2bd968..0x2bd994]
- (BOOL)connecting {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(r1, @selector(connecting));
    return r2;
}

// [0x2bd994..0x2bd9e8]
- (id)audienceScores {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(self, @selector(audienceAnchor));
    r3 = DYMsg(r1, @selector(scoresForAudienceAnchor:), r2);
    return r3;
}

// [0x2bd9e8..0x2bda1c]
- (void)connectRoom:(id)connectRoom {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(setAudienceMode:), 0);
    r2 = DYMsg(self, @selector(setAudienceAnchor:), 0);
    r3 = DYMsg(self, @selector(subscribeRoom:), connectRoom);
    return;
}

// [0x2bda1c..0x2bda24]
- (void)connectAudienceRoom:(id)connectAudienceRoom {
    DYMsg(self, @selector(connectAudienceRoom:anchor:), connectAudienceRoom, 0);
    return;
}

// [0x2bda24..0x2bda78]
- (void)connectAudienceRoom:(id)connectAudienceRoom anchor:(id)anchor {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(setAudienceMode:), 1);
    r2 = hook_or_fn_0x2a1c1c(anchor, 1, anchor);
    r3 = DYMsg(self, @selector(setAudienceAnchor:), r2);
    r4 = DYMsg(self, @selector(subscribeRoom:), connectAudienceRoom);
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
    r2 = DYMsg(self, @selector(stream));
    r3 = DYMsg(r2, @selector(room));
    r4 = DYMsg(r3, @selector(isEqual:), r1);
    if (!r4) goto label_0x2bdb40;
    r5 = DYMsg(self, @selector(stream));
    r6 = DYMsg(r5, @selector(current));
    if (!r6) goto label_0x2bdb48;
    r7 = DYMsg(self, @selector(stream));
    r8 = DYMsg(self, @selector(audienceMode));
    r9 = DYMsg(r7, @selector(openRoom:audience:), r1, r8);
    r10 = DYMsg(self, @selector(stream));
    r11 = DYMsg(r10, @selector(emit));
    goto label_0x2bdce8;

label_0x2bdb48: ;
    r12 = DYMsg(r10, @selector(audienceAnchor));
    r13 = DYMsg(r10, @selector(audienceMode));
    r14 = DYMsg(r10, @selector(close));
    r15 = DYMsg(r10, @selector(setAudienceAnchor:), r12);
    r16 = DYMsg(r10, @selector(setAudienceMode:), r13);
    if (!r1) goto label_0x2bdce4;
    if (g_data_0x88e698) goto label_0x2bdba8;
    r17 = DYMsg(objc_getClass("NSMapTable"), @selector(strongToWeakObjectsMapTable));
    g_data_0x88e698 = r17;

label_0x2bdba8: ;
    r18 = hook_or_fn_0x191df0();
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%lu:%@");
    r20 = DYMsg(g_data_0x88e698, @selector(objectForKey:), r19);
    if (!r20) goto label_0x2bdc28;
    r21 = DYMsg(r20, @selector(current));
    if (!(r21 & 1)) goto label_0x2bdc28;
    goto label_0x2bdca4;

label_0x2bdc28: ;
    r22 = DYMsg(objc_getClass("DY778LAStream"), @selector(new));
    r23 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r24 = DYMsg(r22, @selector(setListeners:), r23);
    *&local_0x48 = /* weak */ r22;
    r25 = DYMsg(r22, @selector(setChanged:), &local_0x20);
    r26 = DYMsg(g_data_0x88e698, @selector(setObject:forKey:), r22, r19);
    r27 = DYMsg(r10, @selector(setStream:), r22);
    r28 = DYMsg(r22, @selector(listeners));
    r29 = DYMsg(r28, @selector(addObject:), r10);
    r30 = DYMsg(r22, @selector(openRoom:audience:), r1, r13);
    r31 = DYMsg(r22, @selector(emit));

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
    r1 = DYMsg(self, @selector(stream));
    r2 = DYMsg(self, @selector(setStream:), 0);
    r3 = DYMsg(self, @selector(setAudienceAnchor:), 0);
    r4 = DYMsg(r1, @selector(listeners));
    r5 = DYMsg(r4, @selector(removeObject:), self);
    if (!r1) goto label_0x2bdd80;
    r6 = DYMsg(r1, @selector(listeners));
    r7 = DYMsg(r6, @selector(count));
    if (r7) goto label_0x2bdd80;
    r8 = DYMsg(r1, @selector(close));

label_0x2bdd80: ;
    return;
}

// [0x2bdd8c..0x2bddf8]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self[0x18], @selector(listeners));
    r2 = DYMsg(r1, @selector(removeObject:), self);
    if (!self[0x18]) goto label_0x2bdde4;
    r3 = DYMsg(self[0x18], @selector(listeners));
    r4 = DYMsg(r3, @selector(count));
    if (r4) goto label_0x2bdde4;
    r5 = DYMsg(self[0x18], @selector(close));

label_0x2bdde4: ;
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPush")), @selector(dealloc));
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


@end
