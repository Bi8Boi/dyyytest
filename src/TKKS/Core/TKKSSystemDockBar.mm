// ============================================================================
//  TKKSSystemDockBar.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSSystemDockBar : UITabBar
//  Layout    : Binary Class @ 0x881218 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSSystemDockBar

@implementation TKKSSystemDockBar

// [0x0ce650..0x0ce6f8]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self activePlatter];
    if (!r1) goto label_0x0ce6cc;
    r2 = [super pointInside:pointInside withEvent:withEvent];
    if (!r2) goto label_0x0ce6cc;
    r3 = [(id)r1 bounds];
    r4 = [self convertPoint:r1 toView:withEvent];
    r5 = DY_SDK_CALL(CGRectContainsPoint, r4, @selector(pointInside:withEvent:), r1, withEvent);
    goto label_0x0ce6d0;

label_0x0ce6cc: ;
    return 0;

label_0x0ce6d0: ;
    return (BOOL)DYVal();
}

// [0x0ce6f8..0x0ce714]
- (id)activePlatter {
    return self->_activePlatter;
}

// [0x0ce714..0x0ce724]
- (void)setActivePlatter:(id)activePlatter {
    self->_activePlatter = activePlatter;
    return;
}

// [0x0ce724..0x0ce730]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
