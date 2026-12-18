// ============================================================================
//  TKKSRailGroup.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSRailGroup : NSObject
//  Layout    : Binary Class @ 0x8827d0 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSRailGroup

@implementation TKKSRailGroup

// [0x1738b0..0x1738b4]
- (id)groupId {
    return self->_groupId;
}

// [0x1738b4..0x1738b8]
- (void)setGroupId:(id)groupId {
    self->_groupId = groupId;
    return;
}

// [0x1738b8..0x1738bc]
- (id)name {
    return self->_name;
}

// [0x1738bc..0x1738c0]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x1738c0..0x1738c4]
- (id)items {
    return self->_items;
}

// [0x1738c4..0x1738e0]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x1738e0..0x1738e4]
- (NSInteger)unread {
    return self->_unread;
}

// [0x1738e4..0x1738e8]
- (void)setUnread:(NSInteger)unread {
    self->_unread = unread;
    return;
}

// [0x1738e8..0x173908]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
