// ============================================================================
//  TKKSProfileShortcutPill.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileShortcutPill : TKKSGlassCardView
//  Layout    : Binary Class @ 0x882730 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSProfileShortcutPill

@implementation TKKSProfileShortcutPill

// [0x172078..0x172084]
- (id)button {
    return self->_button;
}

// [0x172084..0x1720b0]
- (void)setButton:(id)button {
    self->_button = button;
    return;
}

// [0x1720b0..0x1720bc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
