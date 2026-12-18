// ============================================================================
//  DIInsHomeTextLink.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeTextLink : NSObject
//  Layout    : Binary Class @ 0x887cd0 | Instance Size: 48 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 1 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3e6c98..0x3e6cbc]
DYVal hook_or_fn_0x3e6c98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x88fa18 = r1;
    return g_data_0x88fa18;
}

#pragma mark - @implementation DIInsHomeTextLink

@implementation DIInsHomeTextLink

// [0x3e6cbc..0x3e6cc4]
- (NSRange)range {
    return self->_range;
}

// [0x3e6cc4..0x3e6ccc]
- (void)setRange:(NSRange)range {
    self->_range = range;
    return;
}

// [0x3e6ccc..0x3e6cd0]
- (BOOL)isMention {
    return self->_isMention;
}

// [0x3e6cd0..0x3e6cd4]
- (void)setIsMention:(BOOL)isMention {
    self->_isMention = isMention;
    return;
}

// [0x3e6cd4..0x3e6cd8]
- (id)text {
    return self->_text;
}

// [0x3e6cd8..0x3e6cdc]
- (void)setText:(id)text {
    self->_text = text;
    return;
}

// [0x3e6cdc..0x3e6ce0]
- (id)targetID {
    return self->_targetID;
}

// [0x3e6ce0..0x3e6ce4]
- (void)setTargetID:(id)targetID {
    self->_targetID = targetID;
    return;
}

// [0x3e6ce4..0x3e6d00]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
