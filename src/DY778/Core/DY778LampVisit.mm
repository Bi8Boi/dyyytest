// ============================================================================
//  DY778LampVisit.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778LampVisit : NSObject
//  Layout    : Binary Class @ 0x884698 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 13 methods, 8 helper/hook funcs
//  Class Refs: DY778FollowJob, DY778FollowViewController
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x25c08c..0x25c0c0]
DYVal hook_or_fn_0x25c08c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) job];
    r2 = [(id)r1 stop];
    return *(arg0 + 0x20);
}

// [0x25c0c0..0x25c0f4]
DYVal hook_or_fn_0x25c0c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) job];
    r2 = [(id)r1 resume];
    return *(arg0 + 0x20);
}

// [0x25c0f4..0x25c150]
DYVal hook_or_fn_0x25c0f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x25c144;
    r1 = hook_or_fn_0x192fe4(*(arg0 + 0x20), @"解除待核对保护？", @"请先在抖音刷新关注列表，确认这些用户的关注状态。解除保护后可重新选择操作。", @"解除保护");
    return *(arg0 + 0x20);

label_0x25c144: ;
    return (DYVal)DYVal();
}

// [0x25c150..0x25c1b4]
DYVal hook_or_fn_0x25c150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] job];
    r2 = [(id)r1 uncertain];
    r3 = [(id)r2 removeAllObjects];
    r4 = [arg0[0x20] job];
    r5 = [(id)r4 saveUncertain];
    return [arg0[0x20] render];
}

// [0x25c1b4..0x25c2e4]
DYVal hook_or_fn_0x25c1b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2;
    if (!*(arg0 + 0x28)) goto label_0x25c2d0;
    r1 = [(id)*(arg0 + 0x28) job];
    r2 = [(id)r1 removing];
    if (!r2) goto label_0x25c1fc;
    goto label_0x25c2d0;

label_0x25c1fc: ;
    r3 = [(id)*(arg0 + 0x28) job];
    r4 = [(id)r3 account];
    r5 = hook_or_fn_0x191df0(r4);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x25c2d0;
    r7 = [(id)*(arg0 + 0x28) job];
    r8 = [(id)r7 excluded];
    if (arg0[0x30] == 1) goto label_0x25c2a4;
    r9 = [(id)r8 addObject:arg0[0x20]];
    r10 = [(id)*(arg0 + 0x28) job];
    r11 = [(id)r10 selected];

label_0x25c2a4: ;
    r12 = [(id)v0 removeObject:v2];
    r13 = [(id)*(arg0 + 0x28) job];
    r14 = [(id)r13 saveExcluded];
    r15 = [(id)*(arg0 + 0x28) render];
    return (arg3[0x10])(arg3, 1);
    return arg3;

label_0x25c2d0: ;
    return (DYVal)DYVal();
}

// [0x25c2e4..0x25c304]
DYVal hook_or_fn_0x25c2e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) render];
    return *(arg0 + 0x20);
}

// [0x25c304..0x25c320] // Refs: DY778FollowViewController
DYVal hook_or_fn_0x25c304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [DY778FollowViewController new];
    return r1;
}

// [0x25c320..0x25c354] // Refs: DY778FollowJob
DYVal hook_or_fn_0x25c320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DY778FollowJob shared];
    r2 = [(id)r1 removing];
    return r2;
}

#pragma mark - @implementation DY778LampVisit

@implementation DY778LampVisit

// [0x25c354..0x25c358]
- (id)room {
    return self->_room;
}

// [0x25c358..0x25c35c]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x25c35c..0x25c360]
- (id)account {
    return self->_account;
}

// [0x25c360..0x25c364]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x25c364..0x25c368]
- (id)day {
    return self->_day;
}

// [0x25c368..0x25c36c]
- (void)setDay:(id)day {
    self->_day = day;
    return;
}

// [0x25c36c..0x25c370]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x25c370..0x25c374]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x25c374..0x25c378]
- (NSUInteger)mask {
    return self->_mask;
}

// [0x25c378..0x25c37c]
- (void)setMask:(NSUInteger)mask {
    self->_mask = mask;
    return;
}

// [0x25c37c..0x25c380]
- (id)run {
    return self->_run;
}

// [0x25c380..0x25c39c]
- (void)setRun:(id)run {
    self->_run = run;
    return;
}

// [0x25c39c..0x25c3c0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
