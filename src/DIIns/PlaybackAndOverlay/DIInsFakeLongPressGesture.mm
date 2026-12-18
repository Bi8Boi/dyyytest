// ============================================================================
//  DIInsFakeLongPressGesture.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsFakeLongPressGesture : UILongPressGestureRecognizer
//  Layout    : Binary Class @ 0x887960 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 6 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsFakeLongPressGesture

@implementation DIInsFakeLongPressGesture

// [0x3cc72c..0x3cc730]
- (NSInteger)state {
    return 1;
}

// [0x3cc730..0x3cc734]
- (id)view {
    return DYMsg(self, @selector(di_hostView));
}

// [0x3cc734..0x3cc7a8]
- (CGPoint)locationInView:(id)locationInView {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0;
    if (!locationInView) goto label_0x3cc758;
    goto label_0x3cc770;

label_0x3cc758: ;
    r1 = DYMsg(locationInView, @selector(di_hostView));
    if (!r1) goto label_0x3cc794;
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetMidX, r2);
    r4 = DYMsg(r1, @selector(bounds));
    r5 = DYCallSDK(CGRectGetMidY, r4);
    return CGPointMake(d0, d1);

label_0x3cc794: ;
    goto label_0x3cc784;

label_0x3cc770: ;
label_0x3cc784: ;
    return (CGPoint)DYVal();
}

// [0x3cc7a8..0x3cc7c4]
- (id)di_hostView {
    return self->_di_hostView;
}

// [0x3cc7c4..0x3cc7d4]
- (void)setDi_hostView:(id)di_hostView {
    self->_di_hostView = di_hostView;
    return;
}


@end
