// ============================================================================
//  DKChatTopSlot.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatTopSlot : NSObject
//  Layout    : Binary Class @ 0x880250 | Instance Size: 64 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKChatTopSlot

@implementation DKChatTopSlot

// [0x023ac8..0x023adc]
- (id)source {
    return self->_source;
}

// [0x023adc..0x023ae0]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x023ae0..0x023ae4]
- (CGRect)frame {
    return self->_frame;
}

// [0x023ae4..0x023ae8]
- (void)setFrame:(CGRect)frame {
    self->_frame = frame;
    return;
}

// [0x023ae8..0x023aec]
- (double)radius {
    return self->_radius;
}

// [0x023aec..0x023af0]
- (void)setRadius:(double)radius {
    self->_radius = radius;
    return;
}

// [0x023af0..0x023af4]
- (BOOL)glass {
    return self->_glass;
}

// [0x023af4..0x023af8]
- (void)setGlass:(BOOL)glass {
    self->_glass = glass;
    return;
}

// [0x023af8..0x023afc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
