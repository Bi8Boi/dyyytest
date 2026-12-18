// ============================================================================
//  DY778LABand.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LABand : UITableViewHeaderFooterView
//  Layout    : Binary Class @ 0x8854f8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 9 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LABand

@implementation DY778LABand

// [0x2c3654..0x2c36a0]
- (void)togglePressed {
    DYVal r1, r2;
    r1 = [self toggle];
    if (!r1) goto label_0x2c3698;
    r2 = [self toggle];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x2c3698: ;
    return;
}

// [0x2c36a0..0x2c36ec]
- (BOOL)accessibilityActivate {
    DYVal r1, r2;
    r1 = [self toggle];
    if (!r1) goto label_0x2c36dc;
    r2 = [self toggle];
    return (r2[0x10])(r2, _cmd);

label_0x2c36dc: ;
    return (r1 != 0);
}

// [0x2c36ec..0x2c36f8]
- (id)title {
    return self->_title;
}

// [0x2c36f8..0x2c3724]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x2c3724..0x2c3730]
- (id)badge {
    return self->_badge;
}

// [0x2c3730..0x2c375c]
- (void)setBadge:(id)badge {
    self->_badge = badge;
    return;
}

// [0x2c375c..0x2c3768]
- (id /* block */)toggle {
    return self->_toggle;
}

// [0x2c3768..0x2c3774]
- (void)setToggle:(id /* block */)toggle {
    self->_toggle = toggle;
    return;
}

// [0x2c3774..0x2c37a0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
