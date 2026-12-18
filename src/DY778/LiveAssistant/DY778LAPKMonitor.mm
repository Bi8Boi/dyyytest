// ============================================================================
//  DY778LAPKMonitor.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPKMonitor : NSObject
//  Layout    : Binary Class @ 0x885200 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 18 methods, 1 helper/hook funcs
//  Class Refs: DY778LAPush, NSDate, NSDictionary, NSMutableDictionary, NSMutableOrderedSet, NSNumber, NSProcessInfo, TKKSChatBackingState
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2bea84..0x2beafc]
DYVal hook_or_fn_0x2bea84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x28), @selector(connections));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (r2 == *(arg0 + 0x30)) goto label_0x2beae4;
    return *(arg0 + 0x28);
    r3 = DYMsg(*(arg0 + 0x28), @selector(inspectRoom:), arg0[0x20]);
    return *(arg0 + 0x28);

label_0x2beae4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPKMonitor

@implementation DY778LAPKMonitor

// [0x2bdf10..0x2bdf70]
- (id)init {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKMonitor")), @selector(init));
    if (!r1) goto label_0x2bdf64;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x10) = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x20) = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x28) = r5;

label_0x2bdf64: ;
    return r1;
}

// [0x2bdf70..0x2be130]
- (void)finishRoom:(id)finishRoom active:(id)active {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(connections));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), finishRoom);
    if (!r2) goto label_0x2be110;
    r3 = DYMsg(r2, @selector(setChanged:), 0);
    r4 = DYMsg(r2, @selector(close));
    r5 = DYMsg(self, @selector(connections));
    r6 = DYMsg(r5, @selector(removeObjectForKey:), finishRoom);
    r7 = DYMsg(self, @selector(startedAt));
    r8 = DYMsg(r7, @selector(removeObjectForKey:), finishRoom);
    r9 = DYMsg(self, @selector(receivingAt));
    r10 = DYMsg(r9, @selector(removeObjectForKey:), finishRoom);
    r11 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r12 = DYMsg(r11, @selector(systemUptime));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), finishRoom);
    r14 = DYMsg(self, @selector(checkedAt));
    r15 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r13, finishRoom);
    r16 = DYMsg(self, @selector(changed));
    if (!active) goto label_0x2be110;
    if (!r16) goto label_0x2be110;
    r17 = DYMsg(self, @selector(changed));
    r18 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r19 = DYMsg(r18, @selector(timeIntervalSince1970));
    r20 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), finishRoom);
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    (r17[0x10])(r17, finishRoom, r21, &local_0x8);
    return;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2be12c;
    return;

label_0x2be12c: ;

label_0x2be110: ;
    return;
}

// [0x2be130..0x2be330]
- (void)inspectRoom:(id)inspectRoom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(connections));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), inspectRoom);
    if (!r2) goto label_0x2be320;
    r3 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r4 = DYMsg(r3, @selector(systemUptime));
    r5 = DYMsg(r2, @selector(pkActive));
    if (!r5) goto label_0x2be208;
    r6 = DYMsg(r2, @selector(pkUpdated));
    if (!r6) goto label_0x2be204;
    r7 = DYMsg(r2, @selector(pkUpdated));
    r8 = DYMsg(r7, @selector(timeIntervalSinceNow));
    if (d9 < -15) goto label_0x2be208;
    r9 = DYMsg(r2, @selector(pkActive));
    r10 = DYMsg(self, @selector(finishRoom:active:), inspectRoom, r9);
    goto label_0x2be320;
    r11 = DYMsg(r2, @selector(receiving));
    if (!r11) goto label_0x2be270;
    r12 = DYMsg(self, @selector(receivingAt));
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), inspectRoom);
    if (r13) goto label_0x2be270;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), -15);
    r15 = DYMsg(self, @selector(receivingAt));
    r16 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r14, inspectRoom);

label_0x2be270: ;
    r17 = DYMsg(self, @selector(receivingAt));
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), inspectRoom);
    if (!r18) goto label_0x2be2cc;
    r19 = DYMsg(self, @selector(receivingAt));
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), inspectRoom);
    r21 = DYMsg(r20, @selector(doubleValue));
    if ((d8 - d0) < 5) goto label_0x2be2cc;
    goto label_0x2be304;

label_0x2be2cc: ;
    r22 = DYMsg(self, @selector(startedAt));
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), inspectRoom);
    r24 = DYMsg(r23, @selector(doubleValue));
    if (!r18) goto label_0x2be30c;
    if (!((d8 - d0) >= 15)) goto label_0x2be320;
    r25 = DYMsg(self, @selector(finishRoom:active:), inspectRoom, 0);
    return;

label_0x2be204: ;
label_0x2be208: ;
label_0x2be304: ;
label_0x2be30c: ;
label_0x2be320: ;
    return;
}

// [0x2be330..0x2be824]
- (void)updateRooms:(id)updateRooms {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x120, local_0x168, local_0x18, local_0x1e8, local_0x268, local_0x2e8, local_0x50, local_0x58, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r2 = DYMsg(updateRooms, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2e8, 16);
    if (!r2) goto label_0x2be3f0;

label_0x2be38c: ;

label_0x2be390: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x2be3a0;
    r3 = DYCallSDK(objc_enumerationMutation, updateRooms);

label_0x2be3a0: ;
    r4 = hook_or_fn_0x2a1c1c(v8[0]);
    if (!r4) goto label_0x2be3c0;
    r5 = DYMsg(r1, @selector(addObject:), r4);
    r6 = DYMsg(r1, @selector(count));
    if (!(r6 < 0x65)) goto label_0x2be3f0;
    if ((0 + 1) < r2) goto label_0x2be390;
    r7 = DYMsg(updateRooms, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2e8, 16);
    if (r7) goto label_0x2be38c;
    r8 = DYMsg(self, @selector(connections));
    r9 = DYMsg(r8, @selector(allKeys));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x268, 16);
    if (!r10) goto label_0x2be50c;

label_0x2be438: ;

label_0x2be43c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2be44c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x2be44c: ;
    r12 = DYMsg(r1, @selector(containsObject:), v8[0]);
    if (!(r12 & 1)) goto label_0x2be468;
    r13 = DYMsg(self, @selector(inspectRoom:), v8[0]);
    goto label_0x2be4f4;

label_0x2be468: ;
    r14 = DYMsg(self, @selector(connections));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), v8[0]);
    r16 = DYMsg(r15, @selector(setChanged:), 0);
    r17 = DYMsg(r15, @selector(close));
    r18 = DYMsg(self, @selector(connections));
    r19 = DYMsg(r18, @selector(removeObjectForKey:), v8[0]);
    r20 = DYMsg(self, @selector(startedAt));
    r21 = DYMsg(r20, @selector(removeObjectForKey:), v8[0]);
    r22 = DYMsg(self, @selector(receivingAt));
    r23 = DYMsg(r22, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r10) goto label_0x2be43c;
    r24 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x268, 16);
    if (r24) goto label_0x2be438;
    r25 = DYMsg(self, @selector(checkedAt));
    r26 = DYMsg(r25, @selector(allKeys));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e8, 16);
    if (!r27) goto label_0x2be5a4;

label_0x2be554: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2be564;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x2be564: ;
    r29 = DYMsg(r1, @selector(containsObject:), v8[0]);
    if ((r29 & 1)) goto label_0x2be58c;
    r30 = DYMsg(self, @selector(checkedAt));
    r31 = DYMsg(r30, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r27) goto label_0x2be558;
    r32 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e8, 16);
    if (r32) goto label_0x2be554;
    r33 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r34 = DYMsg(r33, @selector(systemUptime));
    r35 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x168, 16);
    if (!r35) goto label_0x2be7d0;

label_0x2be5f0: ;

label_0x2be5f4: ;
    if ((*DYVal(v8)) == (*DYVal(r35))) goto label_0x2be604;
    r36 = DYCallSDK(objc_enumerationMutation, r1);

label_0x2be604: ;
    r37 = DYMsg(self, @selector(connections));
    r38 = DYMsg(r37, @selector(count));
    if (((r38 > 2) & 1)) goto label_0x2be7d0;
    r39 = DYMsg(self, @selector(connections));
    r40 = DYMsg(r39, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r40) goto label_0x2be65c;
    goto label_0x2be7a8;

label_0x2be65c: ;
    r41 = DYMsg(self, @selector(checkedAt));
    r42 = DYMsg(r41, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r42) goto label_0x2be6d0;
    r43 = DYMsg(self, @selector(checkedAt));
    r44 = DYMsg(r43, @selector(objectForKeyedSubscript:), v8[0]);
    r45 = DYMsg(r44, @selector(doubleValue));
    if (!(((d8 - d0) > d10) & 1)) goto label_0x2be6d8;
    goto label_0x2be7ac;

label_0x2be6d8: ;
    r46 = DYMsg(objc_getClass("DY778LAPush"), @selector(new));
    r47 = DYMsg(self, @selector(connections));
    r48 = DYMsg(r47, @selector(setObject:forKeyedSubscript:), r46, v8[0]);
    r49 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r50 = DYMsg(self, @selector(startedAt));
    r51 = DYMsg(r50, @selector(setObject:forKeyedSubscript:), r49, v8[0]);
    *&local_0x58 = /* weak */ self;
    *&local_0x50 = /* weak */ r46;
    r52 = DYMsg(r46, @selector(setChanged:), &local_0x18);
    r53 = DYMsg(r46, @selector(connectRoom:), v8[0]);

label_0x2be7ac: ;
    if ((0 + 1) < r35) goto label_0x2be5f4;
    r54 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x168, 16);
    if (r54) goto label_0x2be5f0;
    if (stack_chk_guard != r54) goto label_0x2be7f4;
    return;

label_0x2be7f4: ;
    goto label_0x2be7fc;

label_0x2be7fc: ;
    goto label_0x2be820;
    r55 = __Unwind_Resume(&local_0x58);

label_0x2be3c0: ;
label_0x2be3f0: ;
label_0x2be4f4: ;
label_0x2be50c: ;
label_0x2be558: ;
label_0x2be58c: ;
label_0x2be5a4: ;
label_0x2be6d0: ;
label_0x2be7a8: ;
label_0x2be7d0: ;
label_0x2be820: ;
    return;
}

// [0x2be824..0x2be84c]
- (void)refresh {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(checkedAt));
    r2 = DYMsg(r1, @selector(removeAllObjects));
    return;
}

// [0x2be84c..0x2be940]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(connections));
    r2 = DYMsg(r1, @selector(allValues));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x2be8c8;

label_0x2be894: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2be8a4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(setChanged:), 0);
    r6 = DYMsg((*DYVal(v8))[0], @selector(close));
    if ((0 + 1) < r3) goto label_0x2be898;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x2be894;
    r8 = DYMsg(self, @selector(connections));
    r9 = DYMsg(r8, @selector(removeAllObjects));
    r10 = DYMsg(self, @selector(startedAt));
    r11 = DYMsg(r10, @selector(removeAllObjects));
    r12 = DYMsg(self, @selector(receivingAt));
    r13 = DYMsg(r12, @selector(removeAllObjects));
    r14 = DYMsg(self, @selector(checkedAt));
    r15 = DYMsg(r14, @selector(removeAllObjects));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2be93c;
    return;

label_0x2be93c: ;

label_0x2be898: ;
label_0x2be8a4: ;
label_0x2be8c8: ;
    return;
}

// [0x2be940..0x2be9d4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self[0x10], @selector(allValues));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r2) goto label_0x2be9b0;

label_0x2be980: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2be990;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x2be990: ;
    r4 = DYMsg(v8[0], @selector(setChanged:), 0);
    r5 = DYMsg(v8[0], @selector(close));
    if ((0 + 1) < r2) goto label_0x2be984;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r6) goto label_0x2be980;
    r7 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKMonitor")), @selector(dealloc));
    if (stack_chk_guard != 0x85e000) goto label_0x2be9d0;
    return;

label_0x2be9d0: ;

label_0x2be984: ;
label_0x2be9b0: ;
    return;
}

// [0x2be9d4..0x2be9d8]
- (id /* block */)changed {
    return self->_changed;
}

// [0x2be9d8..0x2be9dc]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x2be9dc..0x2be9e0]
- (id)connections {
    return self->_connections;
}

// [0x2be9e0..0x2be9fc]
- (void)setConnections:(id)connections {
    self->_connections = connections;
    return;
}

// [0x2be9fc..0x2bea00]
- (id)startedAt {
    return self->_startedAt;
}

// [0x2bea00..0x2bea1c]
- (void)setStartedAt:(id)startedAt {
    self->_startedAt = startedAt;
    return;
}

// [0x2bea1c..0x2bea20]
- (id)receivingAt {
    return self->_receivingAt;
}

// [0x2bea20..0x2bea3c]
- (void)setReceivingAt:(id)receivingAt {
    self->_receivingAt = receivingAt;
    return;
}

// [0x2bea3c..0x2bea40]
- (id)checkedAt {
    return self->_checkedAt;
}

// [0x2bea40..0x2bea5c]
- (void)setCheckedAt:(id)checkedAt {
    self->_checkedAt = checkedAt;
    return;
}


@end
