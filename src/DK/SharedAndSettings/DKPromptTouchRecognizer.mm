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
    r1 = DYMsg(self, @selector(trackedTouches));
    if (r1) goto label_0x031858;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(self, @selector(setTrackedTouches:), r2);

label_0x031858: ;
    r4 = DYMsg(self, @selector(trackedTouches));
    r5 = DYMsg(r4, @selector(unionSet:), touchesBegan);
    r6 = DYMsg(self, @selector(state));
    DYMsg(self, @selector(setState:), ((r6 == 0) ? 1 : (1 + 1)));
    return;
}

// [0x03189c..0x0318a4]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    DYMsg(self, @selector(setState:), 2);
    return;
}

// [0x0318a4..0x03190c]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(trackedTouches));
    r2 = DYMsg(r1, @selector(minusSet:), touchesEnded);
    r3 = DYMsg(self, @selector(trackedTouches));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(self, @selector(setState:), ((r4 != 0) ? 2 : (2 + 1)));
    return;
}

// [0x03190c..0x031940]
- (void)touchesCancelled:(id)touchesCancelled withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(trackedTouches));
    r2 = DYMsg(r1, @selector(removeAllObjects));
    DYMsg(self, @selector(setState:), 4);
    return;
}

// [0x031940..0x03198c]
- (void)reset {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptTouchRecognizer")), @selector(reset));
    r2 = DYMsg(self, @selector(trackedTouches));
    r3 = DYMsg(r2, @selector(removeAllObjects));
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


@end
