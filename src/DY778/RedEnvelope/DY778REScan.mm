// ============================================================================
//  DY778REScan.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REScan : NSObject
//  Layout    : Binary Class @ 0x886718 | Instance Size: 72 bytes
//  Members   : 13 ivars, 13 properties, 27 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778REScan

@implementation DY778REScan

// [0x319578..0x319580]
- (void *)proof {
    return self->_proof;
}

// [0x319580..0x319588]
- (void)setProof:(void *)proof {
    self->_proof = proof;
    return;
}

// [0x319588..0x31958c]
- (BOOL)complete {
    return self->_complete;
}

// [0x31958c..0x319590]
- (void)setComplete:(BOOL)complete {
    self->_complete = complete;
    return;
}

// [0x319590..0x319594]
- (BOOL)failed {
    return self->_failed;
}

// [0x319594..0x319598]
- (void)setFailed:(BOOL)failed {
    self->_failed = failed;
    return;
}

// [0x319598..0x31959c]
- (BOOL)visiblePrice {
    return self->_visiblePrice;
}

// [0x31959c..0x3195a0]
- (void)setVisiblePrice:(BOOL)visiblePrice {
    self->_visiblePrice = visiblePrice;
    return;
}

// [0x3195a0..0x3195a4]
- (BOOL)rushLabel {
    return self->_rushLabel;
}

// [0x3195a4..0x3195a8]
- (void)setRushLabel:(BOOL)rushLabel {
    self->_rushLabel = rushLabel;
    return;
}

// [0x3195a8..0x3195ac]
- (BOOL)incompatibleLabel {
    return self->_incompatibleLabel;
}

// [0x3195ac..0x3195b0]
- (void)setIncompatibleLabel:(BOOL)incompatibleLabel {
    self->_incompatibleLabel = incompatibleLabel;
    return;
}

// [0x3195b0..0x3195b4]
- (BOOL)ticketSatisfied {
    return self->_ticketSatisfied;
}

// [0x3195b4..0x3195b8]
- (void)setTicketSatisfied:(BOOL)ticketSatisfied {
    self->_ticketSatisfied = ticketSatisfied;
    return;
}

// [0x3195b8..0x3195bc]
- (BOOL)explicitlyFree {
    return self->_explicitlyFree;
}

// [0x3195bc..0x3195c0]
- (void)setExplicitlyFree:(BOOL)explicitlyFree {
    self->_explicitlyFree = explicitlyFree;
    return;
}

// [0x3195c0..0x3195c4]
- (NSUInteger)labelCount {
    return self->_labelCount;
}

// [0x3195c4..0x3195c8]
- (void)setLabelCount:(NSUInteger)labelCount {
    self->_labelCount = labelCount;
    return;
}

// [0x3195c8..0x3195cc]
- (NSUInteger)rawTargets {
    return self->_rawTargets;
}

// [0x3195cc..0x3195d0]
- (void)setRawTargets:(NSUInteger)rawTargets {
    self->_rawTargets = rawTargets;
    return;
}

// [0x3195d0..0x3195d4]
- (NSUInteger)hitMisses {
    return self->_hitMisses;
}

// [0x3195d4..0x3195d8]
- (void)setHitMisses:(NSUInteger)hitMisses {
    self->_hitMisses = hitMisses;
    return;
}

// [0x3195d8..0x3195dc]
- (id)targets {
    return self->_targets;
}

// [0x3195dc..0x3195f8]
- (void)setTargets:(id)targets {
    self->_targets = targets;
    return;
}

// [0x3195f8..0x3195fc]
- (id)conditionText {
    return self->_conditionText;
}

// [0x3195fc..0x319600]
- (void)setConditionText:(id)conditionText {
    self->_conditionText = conditionText;
    return;
}

// [0x319600..0x319620]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
