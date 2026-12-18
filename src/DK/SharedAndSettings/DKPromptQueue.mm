// ============================================================================
//  DKPromptQueue.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptQueue : NSObject
//  Layout    : Binary Class @ 0x8805c0 | Instance Size: 75 bytes
//  Members   : 11 ivars, 3 properties, 16 methods, 0 helper/hook funcs
//  Class Refs: DKPromptQueueItem, NSMutableArray
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKPromptQueue

@implementation DKPromptQueue

// [0x031190..0x031200]
- (id)init {
    DYVal r1, r2, r3;
    r1 = [super init];
    if (!r1) goto label_0x0311f4;
    r2 = [NSMutableArray array];
    *(r1 + 0x8) = r2;
    r3 = [NSMutableArray array];
    *(r1 + 0x10) = r3;
    *(r1 + 0x49) = 1;

label_0x0311f4: ;
    return r1;
}

// [0x031200..0x031210]
- (id)identifiers {
    return self->_identifiers;
}

// [0x031210..0x031218]
- (id)currentIdentifier {
    return self->_currentIdentifier;
}

// [0x031218..0x0312b8]
- (id)itemForIdentifier:(id)itemForIdentifier {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x03128c;

label_0x031248: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x031258;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);
    r3 = [(*v8)[0] identifier];
    r4 = [(id)r3 isEqual:itemForIdentifier];
    if ((r4 & 1)) goto label_0x031294;
    if ((0 + 1) < r1) goto label_0x03124c;
    r5 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x031248;

label_0x03128c: ;
    goto label_0x031298;
    if ((*stack_chk_guard) != v8) goto label_0x0312b4;
    return 0;

label_0x0312b4: ;

label_0x03124c: ;
label_0x031258: ;
label_0x031294: ;
label_0x031298: ;
    return (id)DYVal();
}

// [0x0312b8..0x031324]
- (void)accountTo:(double)accountTo {
    DYVal v0, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    if (v8 > 9218868437227405311) goto label_0x031320;
    if (self[0x48] != 1) goto label_0x031314;
    if (self[0x49] != 1) goto label_0x031308;
    if ((self[0x4a] & 1)) goto label_0x031308;
    if (!self[0x18]) goto label_0x031308;
    *(self + 0x40) = (d2 + (accountTo - d1));

label_0x031308: ;

label_0x031314: ;
    *(v0 + 0x38) = d0;
    *(v0 + 0x48) = 1;

label_0x031320: ;
    return;
}

// [0x031324..0x03135c]
- (void)display:(id)display {
    if (self[0x18] == display) goto label_0x031350;
    *(self + 0x18) = display;
    *(self + 0x40) = 0;

label_0x031350: ;
    return;
}

// [0x03135c..0x031530]
- (void)selectCurrent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = [self[0x8] firstObject];
    if (!r1) goto label_0x031438;
    r2 = [(id)r1 sequence];
    if (self[0x28] == r2) goto label_0x0313c4;
    r3 = [(id)r1 sequence];
    *(self + 0x28) = r3;
    r4 = [((self[0x18] == r1) ? r1 : self[0x18]) sequence];
    *(self + 0x30) = r4;

label_0x0313c4: ;
    if (self[0x49] != 1) goto label_0x031444;
    if ((self[0x4a] & 1)) goto label_0x031444;
    if (!self[0x18]) goto label_0x03146c;
    r5 = [self[0x18] duration];
    if (d0 <= 0.0) goto label_0x031458;
    r6 = [self[0x18] duration];
    if (self[0x40] > d0) goto label_0x031444;
    r7 = [(id)r6 identifier];
    r8 = [self[0x28] addObject:r7];
    r9 = [self[0x8] removeObjectIdenticalTo:self[0x18]];
    r10 = [self display:0];
    r11 = [self selectCurrent];
    goto label_0x031444;
    r12 = [self display:0];
    if ((*stack_chk_guard) != self[0x4a]) goto label_0x03152c;
    return;
    if (self[0x40] > 5) goto label_0x031444;
    if (self[0x18] == r1) goto label_0x031478;
    r13 = [self display:r1];
    goto label_0x031444;
    r14 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x0314d0;

label_0x031490: ;
    if ((*v8) == (*self[0x18])) goto label_0x0314a0;
    r15 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);
    if ((*v8)[0] == r1) goto label_0x0314bc;
    r16 = [(*v8)[0] sequence];
    if (r16 hi self[0x30]) goto label_0x0314d8;
    if ((0 + 1) < r14) goto label_0x031494;
    r17 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r17) goto label_0x031490;
    goto label_0x0314e4;
    if ((*v8)[0]) goto label_0x031510;

label_0x0314e4: ;
    r18 = [self[0x8] count];
    if (r18 < 2) goto label_0x031444;
    r19 = [self[0x8] objectAtIndexedSubscript:1];
    if (!r19) goto label_0x031444;

label_0x031510: ;
    r20 = [(id)r19 sequence];
    *(self + 0x30) = r20;
    r21 = [self display:r19];
    goto label_0x031444;

label_0x03152c: ;

label_0x031438: ;
label_0x031444: ;
label_0x031458: ;
label_0x03146c: ;
label_0x031478: ;
label_0x031494: ;
label_0x0314a0: ;
label_0x0314bc: ;
label_0x0314d0: ;
label_0x0314d8: ;
    return;
}

// [0x031530..0x0315bc]
- (void)enqueueIdentifier:(id)enqueueIdentifier resultDuration:(double)resultDuration atTime:(double)atTime {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self accountTo:enqueueIdentifier];
    r2 = [self itemForIdentifier:enqueueIdentifier];
    if (r2) goto label_0x0315b0;
    r3 = [DKPromptQueueItem new];
    r4 = [(id)r3 setIdentifier:enqueueIdentifier];
    *(self + 0x20) = (self[0x20] + 1);
    r5 = [(id)r3 setSequence:(self[0x20] + 1)];
    r6 = [(id)r3 setDuration:(self[0x20] + 1)];
    r7 = [self[0x8] addObject:r3];
    r8 = [self selectCurrent];

label_0x0315b0: ;
    return;
}

// [0x0315bc..0x03163c]
- (void)finishIdentifier:(id)finishIdentifier duration:(double)duration atTime:(double)atTime {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self accountTo:finishIdentifier];
    r2 = [self itemForIdentifier:finishIdentifier];
    if (!r2) goto label_0x031630;
    r3 = [(id)r2 duration];
    if (finishIdentifier > 0.0) goto label_0x031630;
    r4 = [(id)r2 setDuration:finishIdentifier];
    if (r2 != self[0x18]) goto label_0x031628;
    *(self + 0x40) = 0;

label_0x031628: ;
    r5 = [self selectCurrent];

label_0x031630: ;
    return;
}

// [0x03163c..0x0316ac]
- (void)withdrawIdentifier:(id)withdrawIdentifier atTime:(double)atTime {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self accountTo:withdrawIdentifier];
    r2 = [self itemForIdentifier:withdrawIdentifier];
    if (!r2) goto label_0x0316a0;
    r3 = [self[0x8] removeObjectIdenticalTo:r2];
    if (self[0x18] != r2) goto label_0x031698;
    r4 = [self display:0];

label_0x031698: ;
    r5 = [self selectCurrent];

label_0x0316a0: ;
    return;
}

// [0x0316ac..0x0316cc]
- (void)advanceTo:(double)advanceTo {
    DYVal r1;
    r1 = [self accountTo:advanceTo];
    [self selectCurrent];
    return;
}

// [0x0316cc..0x0316f0]
- (void)setActive:(BOOL)active atTime:(double)atTime {
    DYVal r1;
    r1 = [self accountTo:active];
    *(self + 0x49) = active;
    [self selectCurrent];
    return;
}

// [0x0316f0..0x031714]
- (void)setInteracting:(BOOL)interacting atTime:(double)atTime {
    DYVal r1;
    r1 = [self accountTo:interacting];
    *(self + 0x4a) = interacting;
    [self selectCurrent];
    return;
}

// [0x031714..0x0317bc]
- (double)nextDelay {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    double d0 = 0.0;
    if (!self[0x18]) goto label_0x031740;
    if (self[0x49] != 1) goto label_0x031740;
    if (!(self[0x4a] & 1)) goto label_0x031750;

label_0x031740: ;

label_0x031748: ;
    return d0;

label_0x031750: ;
    r1 = [(id)v0 duration];
    if (d0 <= 0.0) goto label_0x03176c;
    r2 = [self[0x18] duration];
    goto label_0x0317ac;

label_0x03176c: ;
    r3 = [self[0x8] firstObject];
    if (self[0x18] == r3) goto label_0x031794;
    goto label_0x0317ac;

label_0x031794: ;
    r4 = [self[0x8] count];
    if (r4 ls 1) goto label_0x031740;

label_0x0317ac: ;
    goto label_0x031748;
    return (double)DYVal();
}

// [0x0317bc..0x0317ec]
- (id)takeExpiredIdentifiers {
    DYVal r1, r2;
    r1 = [self[0x10] copy];
    r2 = [self[0x10] removeAllObjects];
    return r1;
}

// [0x0317ec..0x03180c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
