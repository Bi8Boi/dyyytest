// ============================================================================
//  DY778LAAudienceCell.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAudienceCell : DY778LAContributorCell
//  Layout    : Binary Class @ 0x884b48 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 1 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x27d294..0x27d2c0]
DYVal hook_or_fn_0x27d294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = [(id)arg0 label];
    r2 = [(id)r1 setText:v19];
    return r1;
}

#pragma mark - @implementation DY778LAAudienceCell

@implementation DY778LAAudienceCell

// [0x27d2c0..0x27d2fc]
- (void)prepareForReuse {
    DYVal r1, r2;
    r1 = [super prepareForReuse];
    r2 = [self setAudienceRow:0];
    return;
}

// [0x27d2fc..0x27d308]
- (id)audienceRow {
    return self->_audienceRow;
}

// [0x27d308..0x27d314]
- (void)setAudienceRow:(id)audienceRow {
    self->_audienceRow = audienceRow;
    return;
}

// [0x27d314..0x27d320]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
