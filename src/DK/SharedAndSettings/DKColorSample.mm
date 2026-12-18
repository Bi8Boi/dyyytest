// ============================================================================
//  DKColorSample.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKColorSample : NSObject
//  Layout    : Binary Class @ 0x889378 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 1 helper/hook funcs
//  Class Refs: UIColor
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b0800..0x4b08b4] // Refs: UIColor
DYVal hook_or_fn_0x4b0800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2, v3, v4, v5, v8;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x4b0828;
    goto label_0x4b0830;
    r2 = hook_or_fn_0x457224(0, arg1, arg2, arg3);
    r3 = [(id)arg1 userInterfaceStyle];
    if (r3 != 1) goto label_0x4b0854;
    r4 = hook_or_fn_0x457224(0, arg1, arg2, arg3);
    if ((v8 & 1)) goto label_0x4b0858;

label_0x4b0848: ;
    goto label_0x4b0860;

label_0x4b0854: ;
    if (!r2) goto label_0x4b0848;

label_0x4b0858: ;

label_0x4b0860: ;
    r5 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r5;

label_0x4b0828: ;
label_0x4b0830: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKColorSample

@implementation DKColorSample

// [0x4b08b4..0x4b08b8]
- (id)text {
    return self->_text;
}

// [0x4b08b8..0x4b08bc]
- (void)setText:(id)text {
    self->_text = text;
    return;
}

// [0x4b08bc..0x4b08c0]
- (BOOL)alphaEditable {
    return self->_alphaEditable;
}

// [0x4b08c0..0x4b08c4]
- (void)setAlphaEditable:(BOOL)alphaEditable {
    self->_alphaEditable = alphaEditable;
    return;
}

// [0x4b08c4..0x4b08c8]
- (id /* block */)alpha {
    return self->_alpha;
}

// [0x4b08c8..0x4b08cc]
- (void)setAlpha:(id /* block */)alpha {
    self->_alpha = alpha;
    return;
}

// [0x4b08cc..0x4b08d0]
- (id /* block */)alphaNote {
    return self->_alphaNote;
}

// [0x4b08d0..0x4b08d4]
- (void)setAlphaNote:(id /* block */)alphaNote {
    self->_alphaNote = alphaNote;
    return;
}

// [0x4b08d4..0x4b08f4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
