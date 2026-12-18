// ============================================================================
//  DIInsParsedResult.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsParsedResult : NSObject
//  Layout    : Binary Class @ 0x8874d8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 13 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsParsedResult

@implementation DIInsParsedResult

// [0x3a6c54..0x3a6c58]
- (id)author {
    return self->_author;
}

// [0x3a6c58..0x3a6c5c]
- (void)setAuthor:(id)author {
    self->_author = author;
    return;
}

// [0x3a6c5c..0x3a6c60]
- (id)title {
    return self->_title;
}

// [0x3a6c60..0x3a6c64]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x3a6c64..0x3a6c68]
- (id)createTime {
    return self->_createTime;
}

// [0x3a6c68..0x3a6c6c]
- (void)setCreateTime:(id)createTime {
    self->_createTime = createTime;
    return;
}

// [0x3a6c6c..0x3a6c70]
- (id)workType {
    return self->_workType;
}

// [0x3a6c70..0x3a6c74]
- (void)setWorkType:(id)workType {
    self->_workType = workType;
    return;
}

// [0x3a6c74..0x3a6c78]
- (id)stats {
    return self->_stats;
}

// [0x3a6c78..0x3a6c7c]
- (void)setStats:(id)stats {
    self->_stats = stats;
    return;
}

// [0x3a6c7c..0x3a6c80]
- (id)streams {
    return self->_streams;
}

// [0x3a6c80..0x3a6c84]
- (void)setStreams:(id)streams {
    self->_streams = streams;
    return;
}

// [0x3a6c84..0x3a6cb0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
