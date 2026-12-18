// ============================================================================
//  DY778PreviewPassThroughContainer.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PreviewPassThroughContainer : UIView
//  Layout    : Binary Class @ 0x885fe8 | Instance Size: 9 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778PreviewPassThroughContainer

@implementation DY778PreviewPassThroughContainer

// [0x2ebaa0..0x2ebb10]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778PreviewPassThroughContainer")), @selector(hitTest:withEvent:), hitTest, withEvent);
    if (r1 != self) goto label_0x2ebaf8;
    r2 = DYMsg(self, @selector(passesBackgroundTouches));
    if (!(r2 & 1)) goto label_0x2ebaf8;
    goto label_0x2ebafc;

label_0x2ebaf8: ;
    return r1;

label_0x2ebafc: ;
    return (id)DYVal();
}

// [0x2ebb10..0x2ebb1c]
- (BOOL)passesBackgroundTouches {
    return self->_passesBackgroundTouches;
}

// [0x2ebb1c..0x2ebb28]
- (void)setPassesBackgroundTouches:(BOOL)passesBackgroundTouches {
    self->_passesBackgroundTouches = passesBackgroundTouches;
    return;
}

@end
