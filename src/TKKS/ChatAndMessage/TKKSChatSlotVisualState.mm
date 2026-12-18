// ============================================================================
//  TKKSChatSlotVisualState.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatSlotVisualState : NSObject
//  Layout    : Binary Class @ 0x8809a8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSChatSlotVisualState

@implementation TKKSChatSlotVisualState

// [0x0565fc..0x056610]
- (id)inputController {
    return self->_inputController;
}

// [0x056610..0x056614]
- (void)setInputController:(id)inputController {
    self->_inputController = inputController;
    return;
}

// [0x056614..0x056618]
- (id)mask {
    return self->_mask;
}

// [0x056618..0x056634]
- (void)setMask:(id)mask {
    self->_mask = mask;
    return;
}

// [0x056634..0x056638]
- (id)nativeMaskView {
    return self->_nativeMaskView;
}

// [0x056638..0x056654]
- (void)setNativeMaskView:(id)nativeMaskView {
    self->_nativeMaskView = nativeMaskView;
    return;
}

// [0x056654..0x056658]
- (id)nativeLayerMask {
    return self->_nativeLayerMask;
}

// [0x056658..0x056674]
- (void)setNativeLayerMask:(id)nativeLayerMask {
    self->_nativeLayerMask = nativeLayerMask;
    return;
}

// [0x056674..0x056678]
- (id)appliedLayerMask {
    return self->_appliedLayerMask;
}

// [0x056678..0x056694]
- (void)setAppliedLayerMask:(id)appliedLayerMask {
    self->_appliedLayerMask = appliedLayerMask;
    return;
}

// [0x056694..0x0566bc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
