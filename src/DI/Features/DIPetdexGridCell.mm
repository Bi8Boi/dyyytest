// ============================================================================
//  DIPetdexGridCell.mm
//  Subsystem : DI / Features
//  Hierarchy : DIPetdexGridCell : UICollectionViewCell
//  Layout    : Binary Class @ 0x8877a8 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 19 methods, 0 helper/hook funcs
//  Class Refs: DAITheme, UIActivityIndicatorView, UIFont, UIImageView, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIPetdexGridCell

@implementation DIPetdexGridCell

// [0x3c2024..0x3c2298]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3c228c;
    r2 = [(id)r1 contentView];
    r3 = [(id)r2 bounds];
    r4 = [[UIView alloc] initWithFrame:CGRectMake(frame, d1, d2, d3)];
    r1->_cardBg = r4;
    r5 = [r1->_cardBg setAutoresizingMask:18];
    r6 = [DAITheme cardBg];
    r7 = [r1->_cardBg setBackgroundColor:r6];
    r8 = [r1->_cardBg layer];
    r9 = [(id)r8 setCornerRadius:16];
    r10 = [r1->_cardBg layer];
    r11 = [(id)r10 setCornerCurve:(*kCACornerCurveContinuous)];
    r12 = [r1->_cardBg layer];
    r13 = [(id)r12 setBorderWidth:0.7];
    r14 = [DAITheme cardBorder];
    r15 = [(id)r14 CGColor];
    r16 = [r1->_cardBg layer];
    r17 = [(id)r16 setBorderColor:r15];
    r18 = [(id)r1 contentView];
    r19 = [(id)r18 addSubview:r1->_cardBg];
    r20 = [UIImageView new];
    r1->_previewIV = r20;
    r21 = [r1->_previewIV setContentMode:1];
    r22 = [r1->_previewIV setClipsToBounds:0];
    r23 = [r1->_cardBg addSubview:r1->_previewIV];
    r24 = [UILabel new];
    r1->_nameLabel = r24;
    r25 = [UIFont systemFontOfSize:r1->_previewIV weight:v3];
    r26 = [r1->_nameLabel setFont:r25];
    r27 = [DAITheme primaryText];
    r28 = [r1->_nameLabel setTextColor:r27];
    r29 = [r1->_nameLabel setTextAlignment:1];
    r30 = [r1->_nameLabel setLineBreakMode:4];
    r31 = [r1->_cardBg addSubview:r1->_nameLabel];
    r32 = [UILabel new];
    r1->_metaLabel = r32;
    r33 = [UIFont monospacedDigitSystemFontOfSize:r1->_nameLabel weight:v3];
    r34 = [r1->_metaLabel setFont:r33];
    r35 = [DAITheme secondaryText];
    r36 = [r1->_metaLabel setTextColor:r35];
    r37 = [r1->_metaLabel setTextAlignment:1];
    r38 = [r1->_cardBg addSubview:r1->_metaLabel];
    r39 = [DAITheme makeCheckBadgeSelected:1];
    r1->_checkBadge = r39;
    r40 = [r1->_checkBadge setHidden:1];
    r41 = [r1->_cardBg addSubview:r1->_checkBadge];
    r42 = [UIImageView new];
    r1->_multiSelectIcon = r42;
    r43 = [r1->_multiSelectIcon setContentMode:1];
    r44 = [r1->_multiSelectIcon setHidden:1];
    r45 = [r1->_cardBg addSubview:r1->_multiSelectIcon];
    r46 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r1->_spinner = r46;
    r47 = [r1->_spinner setHidesWhenStopped:1];
    r48 = [r1->_cardBg addSubview:r1->_spinner];

label_0x3c228c: ;
    return r1;
}

// [0x3c2298..0x3c2460]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self cardBg];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = [self cardBg];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = [self previewIV];
    r9 = [(id)r8 setFrame:CGRectMake((d8 - d9), 10, d2, d3)];
    r10 = [self previewIV];
    r11 = [(id)r10 frame];
    r12 = DY_SDK_CALL(CGRectGetMaxY, r11, @selector(layoutSubviews));
    r13 = [self nameLabel];
    r14 = [(id)r13 setFrame:CGRectMake(6, 4, d2, 16)];
    r15 = [self nameLabel];
    r16 = [(id)r15 frame];
    r17 = DY_SDK_CALL(CGRectGetMaxY, r16, @selector(layoutSubviews));
    r18 = [self metaLabel];
    r19 = [(id)r18 setFrame:CGRectMake(6, 1, d2, 13)];
    r20 = [self checkBadge];
    r21 = [(id)r20 setFrame:CGRectMake(-26, 6, 20, 20)];
    r22 = [self multiSelectIcon];
    r23 = [(id)r22 setFrame:CGRectMake(-28, 6, 22, 22)];
    r24 = [self previewIV];
    r25 = [(id)r24 center];
    r26 = [self spinner];
    r27 = [(id)r26 setCenter:v2];
    return;
}

// [0x3c2460..0x3c246c]
- (id)cardBg {
    return self->_cardBg;
}

// [0x3c246c..0x3c2498]
- (void)setCardBg:(id)cardBg {
    self->_cardBg = cardBg;
    return;
}

// [0x3c2498..0x3c24a4]
- (id)previewIV {
    return self->_previewIV;
}

// [0x3c24a4..0x3c24d0]
- (void)setPreviewIV:(id)previewIV {
    self->_previewIV = previewIV;
    return;
}

// [0x3c24d0..0x3c24dc]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x3c24dc..0x3c2508]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x3c2508..0x3c2514]
- (id)metaLabel {
    return self->_metaLabel;
}

// [0x3c2514..0x3c2540]
- (void)setMetaLabel:(id)metaLabel {
    self->_metaLabel = metaLabel;
    return;
}

// [0x3c2540..0x3c254c]
- (id)checkBadge {
    return self->_checkBadge;
}

// [0x3c254c..0x3c2578]
- (void)setCheckBadge:(id)checkBadge {
    self->_checkBadge = checkBadge;
    return;
}

// [0x3c2578..0x3c2584]
- (id)multiSelectIcon {
    return self->_multiSelectIcon;
}

// [0x3c2584..0x3c25b0]
- (void)setMultiSelectIcon:(id)multiSelectIcon {
    self->_multiSelectIcon = multiSelectIcon;
    return;
}

// [0x3c25b0..0x3c25bc]
- (id)spinner {
    return self->_spinner;
}

// [0x3c25bc..0x3c25e8]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x3c25e8..0x3c25f4]
- (id)boundSlug {
    return self->_boundSlug;
}

// [0x3c25f4..0x3c2600]
- (void)setBoundSlug:(id)boundSlug {
    self->_boundSlug = boundSlug;
    return;
}

// [0x3c2600..0x3c2644]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
