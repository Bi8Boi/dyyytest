// ============================================================================
//  DKDanmakuLabelState.mm
//  Subsystem : DK / Features
//  Hierarchy : DKDanmakuLabelState : NSObject
//  Layout    : Binary Class @ 0x884f58 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 19 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKDanmakuLabelState

@implementation DKDanmakuLabelState

// [0x2aa570..0x2aa574]
- (id)nativeAttributed {
    return self->_nativeAttributed;
}

// [0x2aa574..0x2aa578]
- (void)setNativeAttributed:(id)nativeAttributed {
    self->_nativeAttributed = nativeAttributed;
    return;
}

// [0x2aa578..0x2aa57c]
- (id)nativeText {
    return self->_nativeText;
}

// [0x2aa57c..0x2aa580]
- (void)setNativeText:(id)nativeText {
    self->_nativeText = nativeText;
    return;
}

// [0x2aa580..0x2aa584]
- (id)nativeColor {
    return self->_nativeColor;
}

// [0x2aa584..0x2aa5a0]
- (void)setNativeColor:(id)nativeColor {
    self->_nativeColor = nativeColor;
    return;
}

// [0x2aa5a0..0x2aa5a4]
- (id)nativeStrokeColor {
    return self->_nativeStrokeColor;
}

// [0x2aa5a4..0x2aa5c0]
- (void)setNativeStrokeColor:(id)nativeStrokeColor {
    self->_nativeStrokeColor = nativeStrokeColor;
    return;
}

// [0x2aa5c0..0x2aa5c4]
- (double)nativeStrokeWidth {
    return self->_nativeStrokeWidth;
}

// [0x2aa5c4..0x2aa5c8]
- (void)setNativeStrokeWidth:(double)nativeStrokeWidth {
    self->_nativeStrokeWidth = nativeStrokeWidth;
    return;
}

// [0x2aa5c8..0x2aa5cc]
- (id)palette {
    return self->_palette;
}

// [0x2aa5cc..0x2aa5d0]
- (void)setPalette:(id)palette {
    self->_palette = palette;
    return;
}

// [0x2aa5d0..0x2aa5d4]
- (id)configuration {
    return self->_configuration;
}

// [0x2aa5d4..0x2aa5d8]
- (void)setConfiguration:(id)configuration {
    self->_configuration = configuration;
    return;
}

// [0x2aa5d8..0x2aa5dc]
- (id)renderKey {
    return self->_renderKey;
}

// [0x2aa5dc..0x2aa5e0]
- (void)setRenderKey:(id)renderKey {
    self->_renderKey = renderKey;
    return;
}

// [0x2aa5e0..0x2aa5e4]
- (BOOL)applied {
    return self->_applied;
}

// [0x2aa5e4..0x2aa5e8]
- (void)setApplied:(BOOL)applied {
    self->_applied = applied;
    return;
}

// [0x2aa5e8..0x2aa618]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
