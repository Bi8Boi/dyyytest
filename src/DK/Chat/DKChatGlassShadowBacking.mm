// ============================================================================
//  DKChatGlassShadowBacking.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatGlassShadowBacking : NSObject
//  Layout    : Binary Class @ 0x8899b8 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKChatGlassShadowBacking

@implementation DKChatGlassShadowBacking

// [0x4dbc6c..0x4dbc80]
- (id)layer {
    return self->_layer;
}

// [0x4dbc80..0x4dbc84]
- (void)setLayer:(id)layer {
    self->_layer = layer;
    return;
}

// [0x4dbc84..0x4dbc8c]
- (float)opacity {
    return self->_opacity;
}

// [0x4dbc8c..0x4dbc94]
- (void)setOpacity:(float)opacity {
    self->_opacity = opacity;
    return;
}

// [0x4dbc94..0x4dbc98]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
