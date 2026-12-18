// ============================================================================
//  DY778REModernPage.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REModernPage : NSObject
//  Layout    : Binary Class @ 0x886768 | Instance Size: 112 bytes
//  Members   : 15 ivars, 15 properties, 31 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778REModernPage

@implementation DY778REModernPage

// [0x319620..0x319624]
- (id)scan {
    return self->_scan;
}

// [0x319624..0x319640]
- (void)setScan:(id)scan {
    self->_scan = scan;
    return;
}

// [0x319640..0x319644]
- (id)card {
    return self->_card;
}

// [0x319644..0x319660]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x319660..0x319664]
- (id)swiper {
    return self->_swiper;
}

// [0x319664..0x319680]
- (void)setSwiper:(id)swiper {
    self->_swiper = swiper;
    return;
}

// [0x319680..0x319684]
- (id)webPage {
    return self->_webPage;
}

// [0x319684..0x3196a0]
- (void)setWebPage:(id)webPage {
    self->_webPage = webPage;
    return;
}

// [0x3196a0..0x3196a4]
- (NSInteger)index {
    return self->_index;
}

// [0x3196a4..0x3196a8]
- (void)setIndex:(NSInteger)index {
    self->_index = index;
    return;
}

// [0x3196a8..0x3196ac]
- (id)issue {
    return self->_issue;
}

// [0x3196ac..0x3196b0]
- (void)setIssue:(id)issue {
    self->_issue = issue;
    return;
}

// [0x3196b0..0x3196b4]
- (NSUInteger)nodeCount {
    return self->_nodeCount;
}

// [0x3196b4..0x3196b8]
- (void)setNodeCount:(NSUInteger)nodeCount {
    self->_nodeCount = nodeCount;
    return;
}

// [0x3196b8..0x3196bc]
- (NSUInteger)cardCount {
    return self->_cardCount;
}

// [0x3196bc..0x3196c0]
- (void)setCardCount:(NSUInteger)cardCount {
    self->_cardCount = cardCount;
    return;
}

// [0x3196c0..0x3196c4]
- (NSUInteger)invalidCards {
    return self->_invalidCards;
}

// [0x3196c4..0x3196c8]
- (void)setInvalidCards:(NSUInteger)invalidCards {
    self->_invalidCards = invalidCards;
    return;
}

// [0x3196c8..0x3196cc]
- (NSUInteger)unmatchedCards {
    return self->_unmatchedCards;
}

// [0x3196cc..0x3196d0]
- (void)setUnmatchedCards:(NSUInteger)unmatchedCards {
    self->_unmatchedCards = unmatchedCards;
    return;
}

// [0x3196d0..0x3196d4]
- (NSInteger)state {
    return self->_state;
}

// [0x3196d4..0x3196d8]
- (void)setState:(NSInteger)state {
    self->_state = state;
    return;
}

// [0x3196d8..0x3196dc]
- (BOOL)identified {
    return self->_identified;
}

// [0x3196dc..0x3196e0]
- (void)setIdentified:(BOOL)identified {
    self->_identified = identified;
    return;
}

// [0x3196e0..0x3196e4]
- (BOOL)visible {
    return self->_visible;
}

// [0x3196e4..0x3196e8]
- (void)setVisible:(BOOL)visible {
    self->_visible = visible;
    return;
}

// [0x3196e8..0x3196ec]
- (BOOL)waitsForClaim {
    return self->_waitsForClaim;
}

// [0x3196ec..0x3196f0]
- (void)setWaitsForClaim:(BOOL)waitsForClaim {
    self->_waitsForClaim = waitsForClaim;
    return;
}

// [0x3196f0..0x3196f4]
- (double)countdown {
    return self->_countdown;
}

// [0x3196f4..0x3196f8]
- (void)setCountdown:(double)countdown {
    self->_countdown = countdown;
    return;
}

// [0x3196f8..0x319720]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
