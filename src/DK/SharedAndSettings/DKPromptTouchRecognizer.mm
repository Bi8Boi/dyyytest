// ============================================================================
//  DKPromptTouchRecognizer.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptTouchRecognizer : UIGestureRecognizer
//  Layout    : Binary Class @ 0x880610 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 8 methods, 0 helper/hook funcs
//  Class Refs: NSMutableSet
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKPromptTouchRecognizer

@implementation DKPromptTouchRecognizer

// [0x03180c..0x03189c]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self trackedTouches];
    if (r1) goto label_0x031858;
    r2 = [NSMutableSet set];
    r3 = [self setTrackedTouches:r2];

label_0x031858: ;
    r4 = [self trackedTouches];
    r5 = [(id)r4 unionSet:touchesBegan];
    r6 = [self state];
    [self setState:((r6 == 0) ? 1 : (1 + 1))];
    return;
}

// [0x03189c..0x0318a4]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    [self setState:2];
    return;
}

// [0x0318a4..0x03190c]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self trackedTouches];
    r2 = [(id)r1 minusSet:touchesEnded];
    r3 = [self trackedTouches];
    r4 = [(id)r3 count];
    r5 = [self setState:((r4 != 0) ? 2 : (2 + 1))];
    return;
}

// [0x03190c..0x031940]
- (void)touchesCancelled:(id)touchesCancelled withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [self trackedTouches];
    r2 = [(id)r1 removeAllObjects];
    [self setState:4];
    return;
}

// [0x031940..0x03198c]
- (void)reset {
    DYVal r1, r2, r3;
    r1 = [super reset];
    r2 = [self trackedTouches];
    r3 = [(id)r2 removeAllObjects];
    return;
}

// [0x03198c..0x031998]
- (id)trackedTouches {
    return self->_trackedTouches;
}

// [0x031998..0x0319c4]
- (void)setTrackedTouches:(id)trackedTouches {
    self->_trackedTouches = trackedTouches;
    return;
}

// [0x0319c4..0x0319d0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
