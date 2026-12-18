// ============================================================================
//  DKChatGlassLayerBacking.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatGlassLayerBacking : NSObject
//  Layout    : Binary Class @ 0x889968 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKChatGlassLayerBacking

@implementation DKChatGlassLayerBacking

// [0x4dbc18..0x4dbc2c]
- (id)layer {
    return self->_layer;
}

// [0x4dbc2c..0x4dbc30]
- (void)setLayer:(id)layer {
    self->_layer = layer;
    return;
}

// [0x4dbc30..0x4dbc34]
- (id)color {
    return self->_color;
}

// [0x4dbc34..0x4dbc50]
- (void)setColor:(id)color {
    self->_color = color;
    return;
}

// [0x4dbc50..0x4dbc6c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
