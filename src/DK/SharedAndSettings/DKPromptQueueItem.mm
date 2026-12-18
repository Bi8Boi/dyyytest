// ============================================================================
//  DKPromptQueueItem.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptQueueItem : NSObject
//  Layout    : Binary Class @ 0x880598 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 7 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKPromptQueueItem

@implementation DKPromptQueueItem

// [0x031174..0x031178]
- (id)identifier {
    return self->_identifier;
}

// [0x031178..0x03117c]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x03117c..0x031180]
- (NSUInteger)sequence {
    return self->_sequence;
}

// [0x031180..0x031184]
- (void)setSequence:(NSUInteger)sequence {
    self->_sequence = sequence;
    return;
}

// [0x031184..0x031188]
- (double)duration {
    return self->_duration;
}

// [0x031188..0x03118c]
- (void)setDuration:(double)duration {
    self->_duration = duration;
    return;
}

// [0x03118c..0x031190]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
