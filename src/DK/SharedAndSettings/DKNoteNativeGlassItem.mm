// ============================================================================
//  DKNoteNativeGlassItem.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKNoteNativeGlassItem : NSObject
//  Layout    : Binary Class @ 0x889e90 | Instance Size: 48 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKNoteNativeGlassItem

@implementation DKNoteNativeGlassItem

// [0x4f0300..0x4f0314]
- (id)source {
    return self->_source;
}

// [0x4f0314..0x4f0318]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x4f0318..0x4f031c]
- (CGRect)frame {
    return self->_frame;
}

// [0x4f031c..0x4f0320]
- (void)setFrame:(CGRect)frame {
    self->_frame = frame;
    return;
}

// [0x4f0320..0x4f0324]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
