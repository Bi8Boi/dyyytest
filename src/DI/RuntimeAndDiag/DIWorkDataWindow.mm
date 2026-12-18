// ============================================================================
//  DIWorkDataWindow.mm
//  Subsystem : DI / RuntimeAndDiag
//  Hierarchy : DIWorkDataWindow : UIWindow
//  Layout    : Binary Class @ 0x887578 | Instance Size: 9 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 1 helper/hook funcs
//  Pref Keys : DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid, DYInsPromptMaterialMode
//  Class Refs: NSUserDefaults
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3a8c78..0x3a8d34] // Keys: DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid, DYInsPromptMaterialMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x3a8c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsPromptMaterialMode");
    if (!r2) goto label_0x3a8cd8;
    r3 = DYMsg(r1, @selector(integerForKey:), @"DYInsPromptMaterialMode");
    if (r3 == 1) goto label_0x3a8d10;
    goto label_0x3a8d24;

label_0x3a8cd8: ;
    r4 = DYMsg(r1, @selector(boolForKey:), @"DYInsMediaSaveGlass");
    if (!r4) goto label_0x3a8d00;
    r5 = DYMsg(r1, @selector(boolForKey:), @"DYInsMediaSaveGlassClear");
    if ((r5 & 1)) goto label_0x3a8d20;

label_0x3a8cf8: ;
    goto label_0x3a8d24;

label_0x3a8d00: ;
    r6 = DYMsg(r1, @selector(boolForKey:), @"DYInsPromptInsSolid");
    if (!(r6 & 1)) goto label_0x3a8d18;

label_0x3a8d10: ;
    goto label_0x3a8d24;
    r7 = hook_or_fn_0x038560(26, 0, 0);
    if (!r7) goto label_0x3a8cf8;

label_0x3a8d20: ;
    return 4;

label_0x3a8d18: ;
label_0x3a8d24: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIWorkDataWindow

@implementation DIWorkDataWindow

// [0x3a8d34..0x3a8d38]
- (BOOL)canBecomeKeyWindow {
    return DYMsg(self, @selector(allowKeyInput));
}

// [0x3a8d38..0x3a8d44]
- (BOOL)allowKeyInput {
    return self->_allowKeyInput;
}

// [0x3a8d44..0x3a8d50]
- (void)setAllowKeyInput:(BOOL)allowKeyInput {
    self->_allowKeyInput = allowKeyInput;
    return;
}

@end
