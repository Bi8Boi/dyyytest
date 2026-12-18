// ============================================================================
//  DY778REPanelTouchObserver.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778REPanelTouchObserver : UIGestureRecognizer
//  Layout    : Binary Class @ 0x886880 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 6 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778REPanelTouchObserver

@implementation DY778REPanelTouchObserver

// [0x31ade4..0x31ade8]
- (BOOL)canPreventGestureRecognizer:(id)canPreventGestureRecognizer {
    return 0;
}

// [0x31ade8..0x31adec]
- (BOOL)canBePreventedByGestureRecognizer:(id)canBePreventedByGestureRecognizer {
    return 0;
}

// [0x31adec..0x31ae38]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [self touched];
    if (!r1) goto label_0x31ae28;
    r2 = [self touched];
    (r2[0x10])(r2, _cmd, touchesBegan, withEvent);
    return;
    [self setState:5];
    return;

label_0x31ae28: ;
    return;
}

// [0x31ae38..0x31ae44]
- (id /* block */)touched {
    return self->_touched;
}

// [0x31ae44..0x31ae50]
- (void)setTouched:(id /* block */)touched {
    self->_touched = touched;
    return;
}

// [0x31ae50..0x31ae5c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
