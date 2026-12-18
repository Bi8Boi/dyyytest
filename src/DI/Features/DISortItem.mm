// ============================================================================
//  DISortItem.mm
//  Subsystem : DI / Features
//  Hierarchy : DISortItem : NSObject
//  Layout    : Binary Class @ 0x881fb0 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 13 methods, 1 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14c658..0x14c684]
DYVal hook_or_fn_0x14c658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

#pragma mark - @implementation DISortItem

@implementation DISortItem

// [0x14c684..0x14c688]
- (id)payload {
    return self->_payload;
}

// [0x14c688..0x14c6a4]
- (void)setPayload:(id)payload {
    self->_payload = payload;
    return;
}

// [0x14c6a4..0x14c6a8]
- (id)rootComment {
    return self->_rootComment;
}

// [0x14c6a8..0x14c6c4]
- (void)setRootComment:(id)rootComment {
    self->_rootComment = rootComment;
    return;
}

// [0x14c6c4..0x14c6c8]
- (id)key {
    return self->_key;
}

// [0x14c6c8..0x14c6cc]
- (void)setKey:(id)key {
    self->_key = key;
    return;
}

// [0x14c6cc..0x14c6d0]
- (BOOL)movable {
    return self->_movable;
}

// [0x14c6d0..0x14c6d4]
- (void)setMovable:(BOOL)movable {
    self->_movable = movable;
    return;
}

// [0x14c6d4..0x14c6d8]
- (NSUInteger)origOrder {
    return self->_origOrder;
}

// [0x14c6d8..0x14c6dc]
- (void)setOrigOrder:(NSUInteger)origOrder {
    self->_origOrder = origOrder;
    return;
}

// [0x14c6dc..0x14c6e0]
- (NSInteger)metric {
    return self->_metric;
}

// [0x14c6e0..0x14c6e4]
- (void)setMetric:(NSInteger)metric {
    self->_metric = metric;
    return;
}

// [0x14c6e4..0x14c704]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
