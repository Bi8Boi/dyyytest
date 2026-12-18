// ============================================================================
//  TKKSAvatarEntry.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSAvatarEntry : NSObject
//  Layout    : Binary Class @ 0x881470 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 1 helper/hook funcs
//  Class Refs: TKKSCardDataBus
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0f693c..0x0f6968] // GlobalBlock struct @ 0x73dbf8 | Refs: TKKSCardDataBus
DYVal __global_block_invoke_0x0f693c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[TKKSCardDataBus alloc] init];
    g_data_0x88d198 = r1;
    return g_data_0x88d198;
}

#pragma mark - @implementation TKKSAvatarEntry

@implementation TKKSAvatarEntry

// [0x0f6968..0x0f696c]
- (id)key {
    return self->_key;
}

// [0x0f696c..0x0f6970]
- (void)setKey:(id)key {
    self->_key = key;
    return;
}

// [0x0f6970..0x0f6974]
- (id)urlString {
    return self->_urlString;
}

// [0x0f6974..0x0f6978]
- (void)setUrlString:(id)urlString {
    self->_urlString = urlString;
    return;
}

// [0x0f6978..0x0f697c]
- (id)fallbackImage {
    return self->_fallbackImage;
}

// [0x0f697c..0x0f6998]
- (void)setFallbackImage:(id)fallbackImage {
    self->_fallbackImage = fallbackImage;
    return;
}

// [0x0f6998..0x0f699c]
- (id)displayName {
    return self->_displayName;
}

// [0x0f699c..0x0f69a0]
- (void)setDisplayName:(id)displayName {
    self->_displayName = displayName;
    return;
}

// [0x0f69a0..0x0f69c4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
