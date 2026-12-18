// ============================================================================
//  TKKSChatEditorInk.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatEditorInk : NSObject
//  Layout    : Binary Class @ 0x8809f8 | Instance Size: 80 bytes
//  Members   : 14 ivars, 14 properties, 29 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSChatEditorInk

@implementation TKKSChatEditorInk

// [0x0566bc..0x0566d0]
- (id)inputController {
    return self->_inputController;
}

// [0x0566d0..0x0566d4]
- (void)setInputController:(id)inputController {
    self->_inputController = inputController;
    return;
}

// [0x0566d4..0x0566d8]
- (BOOL)composing {
    return self->_composing;
}

// [0x0566d8..0x0566dc]
- (void)setComposing:(BOOL)composing {
    self->_composing = composing;
    return;
}

// [0x0566dc..0x0566e0]
- (BOOL)hadText {
    return self->_hadText;
}

// [0x0566e0..0x0566e4]
- (void)setHadText:(BOOL)hadText {
    self->_hadText = hadText;
    return;
}

// [0x0566e4..0x0566e8]
- (id)ink {
    return self->_ink;
}

// [0x0566e8..0x056704]
- (void)setInk:(id)ink {
    self->_ink = ink;
    return;
}

// [0x056704..0x056708]
- (id)nativeText {
    return self->_nativeText;
}

// [0x056708..0x056724]
- (void)setNativeText:(id)nativeText {
    self->_nativeText = nativeText;
    return;
}

// [0x056724..0x056728]
- (id)nativeTint {
    return self->_nativeTint;
}

// [0x056728..0x056744]
- (void)setNativeTint:(id)nativeTint {
    self->_nativeTint = nativeTint;
    return;
}

// [0x056744..0x056748]
- (id)nativeTyping {
    return self->_nativeTyping;
}

// [0x056748..0x056764]
- (void)setNativeTyping:(id)nativeTyping {
    self->_nativeTyping = nativeTyping;
    return;
}

// [0x056764..0x056768]
- (id)nativeBackground {
    return self->_nativeBackground;
}

// [0x056768..0x056784]
- (void)setNativeBackground:(id)nativeBackground {
    self->_nativeBackground = nativeBackground;
    return;
}

// [0x056784..0x056788]
- (BOOL)applying {
    return self->_applying;
}

// [0x056788..0x05678c]
- (void)setApplying:(BOOL)applying {
    self->_applying = applying;
    return;
}

// [0x05678c..0x056790]
- (BOOL)editing {
    return self->_editing;
}

// [0x056790..0x056794]
- (void)setEditing:(BOOL)editing {
    self->_editing = editing;
    return;
}

// [0x056794..0x056798]
- (BOOL)light {
    return self->_light;
}

// [0x056798..0x05679c]
- (void)setLight:(BOOL)light {
    self->_light = light;
    return;
}

// [0x05679c..0x0567a0]
- (BOOL)needsInk {
    return self->_needsInk;
}

// [0x0567a0..0x0567a4]
- (void)setNeedsInk:(BOOL)needsInk {
    self->_needsInk = needsInk;
    return;
}

// [0x0567a4..0x0567a8]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x0567a8..0x0567ac]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}

// [0x0567ac..0x0567b0]
- (NSInteger)style {
    return self->_style;
}

// [0x0567b0..0x0567b4]
- (void)setStyle:(NSInteger)style {
    self->_style = style;
    return;
}

// [0x0567b4..0x0567e0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
