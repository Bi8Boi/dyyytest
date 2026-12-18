// ============================================================================
//  DKChatGlassSlot.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatGlassSlot : NSObject
//  Layout    : Binary Class @ 0x889a80 | Instance Size: 80 bytes
//  Members   : 11 ivars, 11 properties, 23 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKChatGlassSlot

@implementation DKChatGlassSlot

// [0x4dbcc8..0x4dbcdc]
- (id)source {
    return self->_source;
}

// [0x4dbcdc..0x4dbce0]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x4dbce0..0x4dbce4]
- (id)glass {
    return self->_glass;
}

// [0x4dbce4..0x4dbd00]
- (void)setGlass:(id)glass {
    self->_glass = glass;
    return;
}

// [0x4dbd00..0x4dbd04]
- (NSInteger)shape {
    return self->_shape;
}

// [0x4dbd04..0x4dbd08]
- (void)setShape:(NSInteger)shape {
    self->_shape = shape;
    return;
}

// [0x4dbd08..0x4dbd0c]
- (double)radius {
    return self->_radius;
}

// [0x4dbd0c..0x4dbd10]
- (void)setRadius:(double)radius {
    self->_radius = radius;
    return;
}

// [0x4dbd10..0x4dbd14]
- (BOOL)interactive {
    return self->_interactive;
}

// [0x4dbd14..0x4dbd18]
- (void)setInteractive:(BOOL)interactive {
    self->_interactive = interactive;
    return;
}

// [0x4dbd18..0x4dbd1c]
- (id)tint {
    return self->_tint;
}

// [0x4dbd1c..0x4dbd38]
- (void)setTint:(id)tint {
    self->_tint = tint;
    return;
}

// [0x4dbd38..0x4dbd3c]
- (BOOL)clear {
    return self->_clear;
}

// [0x4dbd3c..0x4dbd40]
- (void)setClear:(BOOL)clear {
    self->_clear = clear;
    return;
}

// [0x4dbd40..0x4dbd44]
- (NSInteger)style {
    return self->_style;
}

// [0x4dbd44..0x4dbd48]
- (void)setStyle:(NSInteger)style {
    self->_style = style;
    return;
}

// [0x4dbd48..0x4dbd4c]
- (BOOL)configured {
    return self->_configured;
}

// [0x4dbd4c..0x4dbd50]
- (void)setConfigured:(BOOL)configured {
    self->_configured = configured;
    return;
}

// [0x4dbd50..0x4dbd54]
- (id)pins {
    return self->_pins;
}

// [0x4dbd54..0x4dbd58]
- (void)setPins:(id)pins {
    self->_pins = pins;
    return;
}

// [0x4dbd58..0x4dbd5c]
- (id)retirement {
    return self->_retirement;
}

// [0x4dbd5c..0x4dbd78]
- (void)setRetirement:(id)retirement {
    self->_retirement = retirement;
    return;
}

// [0x4dbd78..0x4dbda0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
