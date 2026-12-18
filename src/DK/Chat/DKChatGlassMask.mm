// ============================================================================
//  DKChatGlassMask.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatGlassMask : NSObject
//  Layout    : Binary Class @ 0x889ad0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKChatGlassMask

@implementation DKChatGlassMask

// [0x4dbda0..0x4dbdb4]
- (id)view {
    return self->_view;
}

// [0x4dbdb4..0x4dbdb8]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x4dbdb8..0x4dbdbc]
- (id)layer {
    return self->_layer;
}

// [0x4dbdbc..0x4dbdd8]
- (void)setLayer:(id)layer {
    self->_layer = layer;
    return;
}

// [0x4dbdd8..0x4dbdf4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
