// ============================================================================
//  TKKSExternalCardMeta.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSExternalCardMeta : NSObject
//  Layout    : Binary Class @ 0x8814e8 | Instance Size: 96 bytes
//  Members   : 14 ivars, 14 properties, 29 methods, 1 helper/hook funcs
//  Class Refs: TKKSCardMediaServer
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0f9210..0x0f923c] // GlobalBlock struct @ 0x73dca8 | Refs: TKKSCardMediaServer
DYVal __global_block_invoke_0x0f9210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[TKKSCardMediaServer alloc] init];
    g_data_0x88d1a8 = r1;
    return g_data_0x88d1a8;
}

#pragma mark - @implementation TKKSExternalCardMeta

@implementation TKKSExternalCardMeta

// [0x0f923c..0x0f9240]
- (id)cardId {
    return self->_cardId;
}

// [0x0f9240..0x0f9244]
- (void)setCardId:(id)cardId {
    self->_cardId = cardId;
    return;
}

// [0x0f9244..0x0f9248]
- (id)name {
    return self->_name;
}

// [0x0f9248..0x0f924c]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x0f924c..0x0f9250]
- (id)summary {
    return self->_summary;
}

// [0x0f9250..0x0f9254]
- (void)setSummary:(id)summary {
    self->_summary = summary;
    return;
}

// [0x0f9254..0x0f9258]
- (id)category {
    return self->_category;
}

// [0x0f9258..0x0f925c]
- (void)setCategory:(id)category {
    self->_category = category;
    return;
}

// [0x0f925c..0x0f9260]
- (id)author {
    return self->_author;
}

// [0x0f9260..0x0f9264]
- (void)setAuthor:(id)author {
    self->_author = author;
    return;
}

// [0x0f9264..0x0f9268]
- (id)version {
    return self->_version;
}

// [0x0f9268..0x0f926c]
- (void)setVersion:(id)version {
    self->_version = version;
    return;
}

// [0x0f926c..0x0f9270]
- (id)entryFile {
    return self->_entryFile;
}

// [0x0f9270..0x0f9274]
- (void)setEntryFile:(id)entryFile {
    self->_entryFile = entryFile;
    return;
}

// [0x0f9274..0x0f9278]
- (id)directoryPath {
    return self->_directoryPath;
}

// [0x0f9278..0x0f927c]
- (void)setDirectoryPath:(id)directoryPath {
    self->_directoryPath = directoryPath;
    return;
}

// [0x0f927c..0x0f9284]
- (double)defaultHeight {
    return self->_defaultHeight;
}

// [0x0f9284..0x0f928c]
- (void)setDefaultHeight:(double)defaultHeight {
    self->_defaultHeight = defaultHeight;
    return;
}

// [0x0f928c..0x0f9290]
- (double)cornerRadius {
    return self->_cornerRadius;
}

// [0x0f9290..0x0f9294]
- (void)setCornerRadius:(double)cornerRadius {
    self->_cornerRadius = cornerRadius;
    return;
}

// [0x0f9294..0x0f9298]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x0f9298..0x0f929c]
- (void)setGlassMode:(BOOL)glassMode {
    self->_glassMode = glassMode;
    return;
}

// [0x0f929c..0x0f92a0]
- (BOOL)gyro {
    return self->_gyro;
}

// [0x0f92a0..0x0f92a4]
- (void)setGyro:(BOOL)gyro {
    self->_gyro = gyro;
    return;
}

// [0x0f92a4..0x0f92a8]
- (BOOL)musicReactive {
    return self->_musicReactive;
}

// [0x0f92a8..0x0f92ac]
- (void)setMusicReactive:(BOOL)musicReactive {
    self->_musicReactive = musicReactive;
    return;
}

// [0x0f92ac..0x0f92b0]
- (BOOL)interactiveCanvas {
    return self->_interactiveCanvas;
}

// [0x0f92b0..0x0f92b4]
- (void)setInteractiveCanvas:(BOOL)interactiveCanvas {
    self->_interactiveCanvas = interactiveCanvas;
    return;
}

// [0x0f92b4..0x0f92e8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
