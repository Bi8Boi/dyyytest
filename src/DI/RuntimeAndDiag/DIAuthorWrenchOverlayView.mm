// ============================================================================
//  DIAuthorWrenchOverlayView.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIAuthorWrenchOverlayView : UIView
//  Layout    : Binary Class @ 0x8870a0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIAuthorWrenchOverlayView

@implementation DIAuthorWrenchOverlayView

// [0x375780..0x3757cc]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIAuthorWrenchOverlayView")), @selector(hitTest:withEvent:), hitTest, withEvent);
    return ((r1 == self) ? DYVal(0 ) : DYVal(r1));
}

@end
