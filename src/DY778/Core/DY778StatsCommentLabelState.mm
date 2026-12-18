// ============================================================================
//  DY778StatsCommentLabelState.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778StatsCommentLabelState : NSObject
//  Layout    : Binary Class @ 0x883dd8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 1 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x216bec..0x216c10]
DYVal hook_or_fn_0x216bec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) save];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DY778StatsCommentLabelState

@implementation DY778StatsCommentLabelState

// [0x216c10..0x216c14]
- (id)owner {
    return self->_owner;
}

// [0x216c14..0x216c18]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x216c18..0x216c1c]
- (id)videoID {
    return self->_videoID;
}

// [0x216c1c..0x216c20]
- (void)setVideoID:(id)videoID {
    self->_videoID = videoID;
    return;
}

// [0x216c20..0x216c24]
- (id)rawText {
    return self->_rawText;
}

// [0x216c24..0x216c28]
- (void)setRawText:(id)rawText {
    self->_rawText = rawText;
    return;
}

// [0x216c28..0x216c2c]
- (id)rawAttributed {
    return self->_rawAttributed;
}

// [0x216c2c..0x216c30]
- (void)setRawAttributed:(id)rawAttributed {
    self->_rawAttributed = rawAttributed;
    return;
}

// [0x216c30..0x216c34]
- (id)appliedText {
    return self->_appliedText;
}

// [0x216c34..0x216c38]
- (void)setAppliedText:(id)appliedText {
    self->_appliedText = appliedText;
    return;
}

// [0x216c38..0x216c60]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
