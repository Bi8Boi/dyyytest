// ============================================================================
//  DKChatGlassView.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatGlassView : DKGlassFlexView
//  Layout    : Binary Class @ 0x8899e0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKChatGlassView

@implementation DKChatGlassView

// [0x4dbc98..0x4dbc9c]
- (void)setEffect:(id)effect {
    return;
}

// [0x4dbc9c..0x4dbcc8]
- (void)applyEffect:(id)applyEffect {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKChatGlassView")), @selector(setEffect:), applyEffect);
    return;
}

@end
