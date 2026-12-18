// ============================================================================
//  DY778LAIdentity.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAIdentity : UIStackView
//  Layout    : Binary Class @ 0x8855e8 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAIdentity

@implementation DY778LAIdentity

// [0x2c3fcc..0x2c4018]
- (BOOL)accessibilityActivate {
    DYVal r1, r2;
    r1 = [self activate];
    if (!r1) goto label_0x2c4008;
    r2 = [self activate];
    return (r2[0x10])(r2, _cmd);

label_0x2c4008: ;
    return (r1 != 0);
}

// [0x2c4018..0x2c4024]
- (id /* block */)activate {
    return self->_activate;
}

// [0x2c4024..0x2c4030]
- (void)setActivate:(id /* block */)activate {
    self->_activate = activate;
    return;
}

// [0x2c4030..0x2c403c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
