// ============================================================================
//  TKKSProfileLayoutSpec.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileLayoutSpec : NSObject
//  Layout    : Binary Class @ 0x882640 | Instance Size: 176 bytes
//  Members   : 30 ivars, 30 properties, 61 methods, 1 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x170960..0x17097c]
DYVal hook_or_fn_0x170960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

#pragma mark - @implementation TKKSProfileLayoutSpec

@implementation TKKSProfileLayoutSpec

// [0x17097c..0x170980]
- (NSInteger)mode {
    return self->_mode;
}

// [0x170980..0x170984]
- (void)setMode:(NSInteger)mode {
    self->_mode = mode;
    return;
}

// [0x170984..0x170988]
- (id)code {
    return self->_code;
}

// [0x170988..0x17098c]
- (void)setCode:(id)code {
    self->_code = code;
    return;
}

// [0x17098c..0x170990]
- (id)title {
    return self->_title;
}

// [0x170990..0x170994]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x170994..0x170998]
- (id)subtitle {
    return self->_subtitle;
}

// [0x170998..0x17099c]
- (void)setSubtitle:(id)subtitle {
    self->_subtitle = subtitle;
    return;
}

// [0x17099c..0x1709a0]
- (id)symbolName {
    return self->_symbolName;
}

// [0x1709a0..0x1709a4]
- (void)setSymbolName:(id)symbolName {
    self->_symbolName = symbolName;
    return;
}

// [0x1709a4..0x1709a8]
- (NSInteger)archetype {
    return self->_archetype;
}

// [0x1709a8..0x1709ac]
- (void)setArchetype:(NSInteger)archetype {
    self->_archetype = archetype;
    return;
}

// [0x1709ac..0x1709b0]
- (double)cardCornerRadius {
    return self->_cardCornerRadius;
}

// [0x1709b0..0x1709b4]
- (void)setCardCornerRadius:(double)cardCornerRadius {
    self->_cardCornerRadius = cardCornerRadius;
    return;
}

// [0x1709b4..0x1709bc]
- (double)avatarSize {
    return self->_avatarSize;
}

// [0x1709bc..0x1709c4]
- (void)setAvatarSize:(double)avatarSize {
    self->_avatarSize = avatarSize;
    return;
}

// [0x1709c4..0x1709c8]
- (double)avatarCornerRatio {
    return self->_avatarCornerRatio;
}

// [0x1709c8..0x1709cc]
- (void)setAvatarCornerRatio:(double)avatarCornerRatio {
    self->_avatarCornerRatio = avatarCornerRatio;
    return;
}

// [0x1709cc..0x1709d0]
- (double)avatarTiltRad {
    return self->_avatarTiltRad;
}

// [0x1709d0..0x1709d4]
- (void)setAvatarTiltRad:(double)avatarTiltRad {
    self->_avatarTiltRad = avatarTiltRad;
    return;
}

// [0x1709d4..0x1709d8]
- (double)cardTiltRad {
    return self->_cardTiltRad;
}

// [0x1709d8..0x1709dc]
- (void)setCardTiltRad:(double)cardTiltRad {
    self->_cardTiltRad = cardTiltRad;
    return;
}

// [0x1709dc..0x1709e0]
- (BOOL)avatarOnRight {
    return self->_avatarOnRight;
}

// [0x1709e0..0x1709e4]
- (void)setAvatarOnRight:(BOOL)avatarOnRight {
    self->_avatarOnRight = avatarOnRight;
    return;
}

// [0x1709e4..0x1709e8]
- (BOOL)frameless {
    return self->_frameless;
}

// [0x1709e8..0x1709ec]
- (void)setFrameless:(BOOL)frameless {
    self->_frameless = frameless;
    return;
}

// [0x1709ec..0x1709f0]
- (BOOL)doubleTier {
    return self->_doubleTier;
}

// [0x1709f0..0x1709f4]
- (void)setDoubleTier:(BOOL)doubleTier {
    self->_doubleTier = doubleTier;
    return;
}

// [0x1709f4..0x1709f8]
- (BOOL)centeredText {
    return self->_centeredText;
}

// [0x1709f8..0x1709fc]
- (void)setCenteredText:(BOOL)centeredText {
    self->_centeredText = centeredText;
    return;
}

// [0x1709fc..0x170a00]
- (BOOL)showPolaroidMat {
    return self->_showPolaroidMat;
}

// [0x170a00..0x170a04]
- (void)setShowPolaroidMat:(BOOL)showPolaroidMat {
    self->_showPolaroidMat = showPolaroidMat;
    return;
}

// [0x170a04..0x170a08]
- (BOOL)showVinylDisc {
    return self->_showVinylDisc;
}

// [0x170a08..0x170a0c]
- (void)setShowVinylDisc:(BOOL)showVinylDisc {
    self->_showVinylDisc = showVinylDisc;
    return;
}

// [0x170a0c..0x170a10]
- (BOOL)showBarcode {
    return self->_showBarcode;
}

// [0x170a10..0x170a14]
- (void)setShowBarcode:(BOOL)showBarcode {
    self->_showBarcode = showBarcode;
    return;
}

// [0x170a14..0x170a18]
- (BOOL)showFilmHoles {
    return self->_showFilmHoles;
}

// [0x170a18..0x170a1c]
- (void)setShowFilmHoles:(BOOL)showFilmHoles {
    self->_showFilmHoles = showFilmHoles;
    return;
}

// [0x170a1c..0x170a20]
- (BOOL)showBackDeck {
    return self->_showBackDeck;
}

// [0x170a20..0x170a24]
- (void)setShowBackDeck:(BOOL)showBackDeck {
    self->_showBackDeck = showBackDeck;
    return;
}

// [0x170a24..0x170a28]
- (BOOL)showOrbitalGlow {
    return self->_showOrbitalGlow;
}

// [0x170a28..0x170a2c]
- (void)setShowOrbitalGlow:(BOOL)showOrbitalGlow {
    self->_showOrbitalGlow = showOrbitalGlow;
    return;
}

// [0x170a2c..0x170a30]
- (BOOL)showHairline {
    return self->_showHairline;
}

// [0x170a30..0x170a34]
- (void)setShowHairline:(BOOL)showHairline {
    self->_showHairline = showHairline;
    return;
}

// [0x170a34..0x170a38]
- (double)borderWidth {
    return self->_borderWidth;
}

// [0x170a38..0x170a3c]
- (void)setBorderWidth:(double)borderWidth {
    self->_borderWidth = borderWidth;
    return;
}

// [0x170a3c..0x170a40]
- (id)topStamp {
    return self->_topStamp;
}

// [0x170a40..0x170a44]
- (void)setTopStamp:(id)topStamp {
    self->_topStamp = topStamp;
    return;
}

// [0x170a44..0x170a48]
- (id)spineText {
    return self->_spineText;
}

// [0x170a48..0x170a4c]
- (void)setSpineText:(id)spineText {
    self->_spineText = spineText;
    return;
}

// [0x170a4c..0x170a50]
- (id)accentColor {
    return self->_accentColor;
}

// [0x170a50..0x170a6c]
- (void)setAccentColor:(id)accentColor {
    self->_accentColor = accentColor;
    return;
}

// [0x170a6c..0x170a70]
- (id)tintLight {
    return self->_tintLight;
}

// [0x170a70..0x170a8c]
- (void)setTintLight:(id)tintLight {
    self->_tintLight = tintLight;
    return;
}

// [0x170a8c..0x170a90]
- (id)tintDark {
    return self->_tintDark;
}

// [0x170a90..0x170aac]
- (void)setTintDark:(id)tintDark {
    self->_tintDark = tintDark;
    return;
}

// [0x170aac..0x170ab0]
- (id)borderLight {
    return self->_borderLight;
}

// [0x170ab0..0x170acc]
- (void)setBorderLight:(id)borderLight {
    self->_borderLight = borderLight;
    return;
}

// [0x170acc..0x170ad0]
- (id)borderDark {
    return self->_borderDark;
}

// [0x170ad0..0x170aec]
- (void)setBorderDark:(id)borderDark {
    self->_borderDark = borderDark;
    return;
}

// [0x170aec..0x170b34]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
