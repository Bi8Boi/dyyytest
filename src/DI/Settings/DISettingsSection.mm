// ============================================================================
//  DISettingsSection.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsSection : NSObject
//  Layout    : Binary Class @ 0x889788 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DISettingsSection

@implementation DISettingsSection

// [0x4c5438..0x4c543c]
- (id)header {
    return self->_header;
}

// [0x4c543c..0x4c5440]
- (void)setHeader:(id)header {
    self->_header = header;
    return;
}

// [0x4c5440..0x4c5444]
- (id)footer {
    return self->_footer;
}

// [0x4c5444..0x4c5448]
- (void)setFooter:(id)footer {
    self->_footer = footer;
    return;
}

// [0x4c5448..0x4c544c]
- (id)rows {
    return self->_rows;
}

// [0x4c544c..0x4c5450]
- (void)setRows:(id)rows {
    self->_rows = rows;
    return;
}

// [0x4c5450..0x4c5454]
- (BOOL)collapsible {
    return self->_collapsible;
}

// [0x4c5454..0x4c5458]
- (void)setCollapsible:(BOOL)collapsible {
    self->_collapsible = collapsible;
    return;
}

// [0x4c5458..0x4c5478]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
