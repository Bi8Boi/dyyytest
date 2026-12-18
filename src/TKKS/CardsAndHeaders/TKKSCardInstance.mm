// ============================================================================
//  TKKSCardInstance.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardInstance : NSObject
//  Layout    : Binary Class @ 0x882be0 | Instance Size: 56 bytes
//  Members   : 7 ivars, 7 properties, 15 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSCardInstance

@implementation TKKSCardInstance

// [0x17dc90..0x17dc94]
- (id)instanceId {
    return self->_instanceId;
}

// [0x17dc94..0x17dc98]
- (void)setInstanceId:(id)instanceId {
    self->_instanceId = instanceId;
    return;
}

// [0x17dc98..0x17dc9c]
- (id)cardId {
    return self->_cardId;
}

// [0x17dc9c..0x17dca0]
- (void)setCardId:(id)cardId {
    self->_cardId = cardId;
    return;
}

// [0x17dca0..0x17dca4]
- (BOOL)usesLegacyConfig {
    return self->_usesLegacyConfig;
}

// [0x17dca4..0x17dca8]
- (void)setUsesLegacyConfig:(BOOL)usesLegacyConfig {
    self->_usesLegacyConfig = usesLegacyConfig;
    return;
}

// [0x17dca8..0x17dcac]
- (double)customHeight {
    return self->_customHeight;
}

// [0x17dcac..0x17dcb0]
- (void)setCustomHeight:(double)customHeight {
    self->_customHeight = customHeight;
    return;
}

// [0x17dcb0..0x17dcb4]
- (double)widthPercent {
    return self->_widthPercent;
}

// [0x17dcb4..0x17dcb8]
- (void)setWidthPercent:(double)widthPercent {
    self->_widthPercent = widthPercent;
    return;
}

// [0x17dcb8..0x17dcbc]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x17dcbc..0x17dcc0]
- (void)setGlassMode:(BOOL)glassMode {
    self->_glassMode = glassMode;
    return;
}

// [0x17dcc0..0x17dcc4]
- (id)nativeConfig {
    return self->_nativeConfig;
}

// [0x17dcc4..0x17dcc8]
- (void)setNativeConfig:(id)nativeConfig {
    self->_nativeConfig = nativeConfig;
    return;
}

// [0x17dcc8..0x17dce8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
