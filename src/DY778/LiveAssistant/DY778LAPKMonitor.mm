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
    r1 = [(id)*(arg0 + 0x28) connections];
    r2 = [(id)r1 objectForKeyedSubscript:arg0[0x20]];
    if (r2 == *(arg0 + 0x30)) goto label_0x2beae4;
    return *(arg0 + 0x28);
    r3 = [(id)*(arg0 + 0x28) inspectRoom:arg0[0x20]];
    return *(arg0 + 0x28);

label_0x2beae4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPKMonitor

@implementation DY778LAPKMonitor

// [0x2bdf10..0x2bdf70]
- (id)init {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super init];
    if (!r1) goto label_0x2bdf64;
    r2 = [NSMutableDictionary new];
    *(r1 + 0x10) = r2;
    r3 = [NSMutableDictionary new];
    *(r1 + 0x18) = r3;
    r4 = [NSMutableDictionary new];
    *(r1 + 0x20) = r4;
    r5 = [NSMutableDictionary new];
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
    r1 = [self connections];
    r2 = [(id)r1 objectForKeyedSubscript:finishRoom];
    if (!r2) goto label_0x2be110;
    r3 = [(id)r2 setChanged:0];
    r4 = [(id)r2 close];
    r5 = [self connections];
    r6 = [(id)r5 removeObjectForKey:finishRoom];
    r7 = [self startedAt];
    r8 = [(id)r7 removeObjectForKey:finishRoom];
    r9 = [self receivingAt];
    r10 = [(id)r9 removeObjectForKey:finishRoom];
    r11 = [NSProcessInfo processInfo];
    r12 = [(id)r11 systemUptime];
    r13 = [NSNumber numberWithDouble:finishRoom];
    r14 = [self checkedAt];
    r15 = [(id)r14 setObject:r13 forKeyedSubscript:finishRoom];
    r16 = [self changed];
    if (!active) goto label_0x2be110;
    if (!r16) goto label_0x2be110;
    r17 = [self changed];
    r18 = [NSDate date];
    r19 = [(id)r18 timeIntervalSince1970];
    r20 = [NSNumber numberWithDouble:finishRoom];
    r21 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    (r17[0x10])(r17, finishRoom, r21, &local_0x8);
    return;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2be12c;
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
    r1 = [self connections];
    r2 = [(id)r1 objectForKeyedSubscript:inspectRoom];
    if (!r2) goto label_0x2be320;
    r3 = [NSProcessInfo processInfo];
    r4 = [(id)r3 systemUptime];
    r5 = [(id)r2 pkActive];
    if (!r5) goto label_0x2be208;
    r6 = [(id)r2 pkUpdated];
    if (!r6) goto label_0x2be204;
    r7 = [(id)r2 pkUpdated];
    r8 = [(id)r7 timeIntervalSinceNow];
    if (d9 < -15) goto label_0x2be208;
    r9 = [(id)r2 pkActive];
    r10 = [self finishRoom:inspectRoom active:r9];
    goto label_0x2be320;
    r11 = [(id)r2 receiving];
    if (!r11) goto label_0x2be270;
    r12 = [self receivingAt];
    r13 = [(id)r12 objectForKeyedSubscript:inspectRoom];
    if (r13) goto label_0x2be270;
    r14 = [NSNumber numberWithDouble:-15];
    r15 = [self receivingAt];
    r16 = [(id)r15 setObject:r14 forKeyedSubscript:inspectRoom];

label_0x2be270: ;
    r17 = [self receivingAt];
    r18 = [(id)r17 objectForKeyedSubscript:inspectRoom];
    if (!r18) goto label_0x2be2cc;
    r19 = [self receivingAt];
    r20 = [(id)r19 objectForKeyedSubscript:inspectRoom];
    r21 = [(id)r20 doubleValue];
    if ((d8 - d0) < 5) goto label_0x2be2cc;
    goto label_0x2be304;

label_0x2be2cc: ;
    r22 = [self startedAt];
    r23 = [(id)r22 objectForKeyedSubscript:inspectRoom];
    r24 = [(id)r23 doubleValue];
    if (!r18) goto label_0x2be30c;
    if (!((d8 - d0) >= 15)) goto label_0x2be320;
    r25 = [self finishRoom:inspectRoom active:0];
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
    r1 = [NSMutableOrderedSet new];
    r2 = [updateRooms countByEnumeratingWithState:&local_0x120 objects:&local_0x2e8 count:16];
    if (!r2) goto label_0x2be3f0;

label_0x2be38c: ;

label_0x2be390: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x2be3a0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, updateRooms);

label_0x2be3a0: ;
    r4 = hook_or_fn_0x2a1c1c(v8[0]);
    if (!r4) goto label_0x2be3c0;
    r5 = [(id)r1 addObject:r4];
    r6 = [(id)r1 count];
    if (!(r6 < 0x65)) goto label_0x2be3f0;
    if ((0 + 1) < r2) goto label_0x2be390;
    r7 = [updateRooms countByEnumeratingWithState:&local_0x120 objects:&local_0x2e8 count:16];
    if (r7) goto label_0x2be38c;
    r8 = [self connections];
    r9 = [(id)r8 allKeys];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0xe0 objects:&local_0x268 count:16];
    if (!r10) goto label_0x2be50c;

label_0x2be438: ;

label_0x2be43c: ;
    if ((*v8) == (*v8)) goto label_0x2be44c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x2be44c: ;
    r12 = [(id)r1 containsObject:v8[0]];
    if (!(r12 & 1)) goto label_0x2be468;
    r13 = [self inspectRoom:v8[0]];
    goto label_0x2be4f4;

label_0x2be468: ;
    r14 = [self connections];
    r15 = [(id)r14 objectForKeyedSubscript:v8[0]];
    r16 = [(id)r15 setChanged:0];
    r17 = [(id)r15 close];
    r18 = [self connections];
    r19 = [(id)r18 removeObjectForKey:v8[0]];
    r20 = [self startedAt];
    r21 = [(id)r20 removeObjectForKey:v8[0]];
    r22 = [self receivingAt];
    r23 = [(id)r22 removeObjectForKey:v8[0]];
    if ((0 + 1) < r10) goto label_0x2be43c;
    r24 = [(id)r9 countByEnumeratingWithState:&local_0xe0 objects:&local_0x268 count:16];
    if (r24) goto label_0x2be438;
    r25 = [self checkedAt];
    r26 = [(id)r25 allKeys];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e8 count:16];
    if (!r27) goto label_0x2be5a4;

label_0x2be554: ;
    if ((*v8) == (*v8)) goto label_0x2be564;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x2be564: ;
    r29 = [(id)r1 containsObject:v8[0]];
    if ((r29 & 1)) goto label_0x2be58c;
    r30 = [self checkedAt];
    r31 = [(id)r30 removeObjectForKey:v8[0]];
    if ((0 + 1) < r27) goto label_0x2be558;
    r32 = [(id)r26 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e8 count:16];
    if (r32) goto label_0x2be554;
    r33 = [NSProcessInfo processInfo];
    r34 = [(id)r33 systemUptime];
    r35 = [(id)r1 countByEnumeratingWithState:&local_0x60 objects:&local_0x168 count:16];
    if (!r35) goto label_0x2be7d0;

label_0x2be5f0: ;

label_0x2be5f4: ;
    if ((*v8) == (*r35)) goto label_0x2be604;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2be604: ;
    r37 = [self connections];
    r38 = [(id)r37 count];
    if (((r38 hi 2) & 1)) goto label_0x2be7d0;
    r39 = [self connections];
    r40 = [(id)r39 objectForKeyedSubscript:v8[0]];
    if (!r40) goto label_0x2be65c;
    goto label_0x2be7a8;

label_0x2be65c: ;
    r41 = [self checkedAt];
    r42 = [(id)r41 objectForKeyedSubscript:v8[0]];
    if (!r42) goto label_0x2be6d0;
    r43 = [self checkedAt];
    r44 = [(id)r43 objectForKeyedSubscript:v8[0]];
    r45 = [(id)r44 doubleValue];
    if (!(((d8 - d0) > d10) & 1)) goto label_0x2be6d8;
    goto label_0x2be7ac;

label_0x2be6d8: ;
    r46 = [DY778LAPush new];
    r47 = [self connections];
    r48 = [(id)r47 setObject:r46 forKeyedSubscript:v8[0]];
    r49 = [NSNumber numberWithDouble:d0];
    r50 = [self startedAt];
    r51 = [(id)r50 setObject:r49 forKeyedSubscript:v8[0]];
    *&local_0x58 = /* weak */ self;
    *&local_0x50 = /* weak */ r46;
    r52 = [(id)r46 setChanged:&local_0x18];
    r53 = [(id)r46 connectRoom:v8[0]];

label_0x2be7ac: ;
    if ((0 + 1) < r35) goto label_0x2be5f4;
    r54 = [(id)r1 countByEnumeratingWithState:&local_0x60 objects:&local_0x168 count:16];
    if (r54) goto label_0x2be5f0;
    if ((*stack_chk_guard) != r54) goto label_0x2be7f4;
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
    r1 = [self checkedAt];
    r2 = [(id)r1 removeAllObjects];
    return;
}

// [0x2be84c..0x2be940]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self connections];
    r2 = [(id)r1 allValues];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2be8c8;

label_0x2be894: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2be8a4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] setChanged:0];
    r6 = [(*v8)[0] close];
    if ((0 + 1) < r3) goto label_0x2be898;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x2be894;
    r8 = [self connections];
    r9 = [(id)r8 removeAllObjects];
    r10 = [self startedAt];
    r11 = [(id)r10 removeAllObjects];
    r12 = [self receivingAt];
    r13 = [(id)r12 removeAllObjects];
    r14 = [self checkedAt];
    r15 = [(id)r14 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x2be93c;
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
    r1 = [self[0x10] allValues];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r2) goto label_0x2be9b0;

label_0x2be980: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2be990;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2be990: ;
    r4 = [v8[0] setChanged:0];
    r5 = [v8[0] close];
    if ((0 + 1) < r2) goto label_0x2be984;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r6) goto label_0x2be980;
    r7 = [super dealloc];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x2be9d0;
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

// [0x2bea5c..0x2bea84]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
