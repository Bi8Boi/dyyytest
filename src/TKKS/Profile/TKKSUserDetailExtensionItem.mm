// ============================================================================
//  TKKSUserDetailExtensionItem.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailExtensionItem : NSObject
//  Layout    : Binary Class @ 0x882cd0 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 1 helper/hook funcs
//  Class Refs: TKKSUnifiedCardStore
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x17ff64..0x17ff90] // GlobalBlock struct @ 0x73f1c0 | Refs: TKKSUnifiedCardStore
DYVal __global_block_invoke_0x17ff64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[TKKSUnifiedCardStore alloc] init];
    g_data_0x88d358 = r1;
    return g_data_0x88d358;
}

#pragma mark - @implementation TKKSUserDetailExtensionItem

@implementation TKKSUserDetailExtensionItem

// [0x17ff90..0x17ff94]
- (id)title {
    return self->_title;
}

// [0x17ff94..0x17ff98]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x17ff98..0x17ff9c]
- (id)subtitle {
    return self->_subtitle;
}

// [0x17ff9c..0x17ffa0]
- (void)setSubtitle:(id)subtitle {
    self->_subtitle = subtitle;
    return;
}

// [0x17ffa0..0x17ffa4]
- (id)iconSymbol {
    return self->_iconSymbol;
}

// [0x17ffa4..0x17ffa8]
- (void)setIconSymbol:(id)iconSymbol {
    self->_iconSymbol = iconSymbol;
    return;
}

// [0x17ffa8..0x17ffac]
- (id)iconURL {
    return self->_iconURL;
}

// [0x17ffac..0x17ffb0]
- (void)setIconURL:(id)iconURL {
    self->_iconURL = iconURL;
    return;
}

// [0x17ffb0..0x17ffb4]
- (NSInteger)cardType {
    return self->_cardType;
}

// [0x17ffb4..0x17ffb8]
- (void)setCardType:(NSInteger)cardType {
    self->_cardType = cardType;
    return;
}

// [0x17ffb8..0x17ffdc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
