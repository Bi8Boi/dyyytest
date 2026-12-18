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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIPetdexGridCell")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3c228c;
    r2 = DYMsg(r1, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg = r4;
    r5 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(setAutoresizingMask:), 18);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r7 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 16);
    r10 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r12 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderWidth:), 0.7);
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(layer));
    r17 = DYMsg(r16, @selector(setBorderColor:), r15);
    r18 = DYMsg(r1, @selector(contentView));
    r19 = DYMsg(r18, @selector(addSubview:), ((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg);
    r20 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIPetdexGridCell *)(id)DYVal(r1))->_previewIV = r20;
    r21 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_previewIV, @selector(setContentMode:), 1);
    r22 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_previewIV, @selector(setClipsToBounds:), 0);
    r23 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DIPetdexGridCell *)(id)DYVal(r1))->_previewIV);
    r24 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIPetdexGridCell *)(id)DYVal(r1))->_nameLabel = r24;
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIPetdexGridCell *)(id)DYVal(r1))->_previewIV, v3);
    r26 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_nameLabel, @selector(setFont:), r25);
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r28 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_nameLabel, @selector(setTextColor:), r27);
    r29 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_nameLabel, @selector(setTextAlignment:), 1);
    r30 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_nameLabel, @selector(setLineBreakMode:), 4);
    r31 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DIPetdexGridCell *)(id)DYVal(r1))->_nameLabel);
    r32 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIPetdexGridCell *)(id)DYVal(r1))->_metaLabel = r32;
    r33 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), ((DIPetdexGridCell *)(id)DYVal(r1))->_nameLabel, v3);
    r34 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_metaLabel, @selector(setFont:), r33);
    r35 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r36 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_metaLabel, @selector(setTextColor:), r35);
    r37 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_metaLabel, @selector(setTextAlignment:), 1);
    r38 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DIPetdexGridCell *)(id)DYVal(r1))->_metaLabel);
    r39 = DYMsg(objc_getClass("DAITheme"), @selector(makeCheckBadgeSelected:), 1);
    ((DIPetdexGridCell *)(id)DYVal(r1))->_checkBadge = r39;
    r40 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_checkBadge, @selector(setHidden:), 1);
    r41 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DIPetdexGridCell *)(id)DYVal(r1))->_checkBadge);
    r42 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIPetdexGridCell *)(id)DYVal(r1))->_multiSelectIcon = r42;
    r43 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_multiSelectIcon, @selector(setContentMode:), 1);
    r44 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_multiSelectIcon, @selector(setHidden:), 1);
    r45 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DIPetdexGridCell *)(id)DYVal(r1))->_multiSelectIcon);
    r46 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DIPetdexGridCell *)(id)DYVal(r1))->_spinner = r46;
    r47 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_spinner, @selector(setHidesWhenStopped:), 1);
    r48 = DYMsg(((DIPetdexGridCell *)(id)DYVal(r1))->_cardBg, @selector(addSubview:), ((DIPetdexGridCell *)(id)DYVal(r1))->_spinner);

label_0x3c228c: ;
    return r1;
}

// [0x3c2298..0x3c2460]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIPetdexGridCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(cardBg));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = DYMsg(self, @selector(cardBg));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = DYMsg(self, @selector(previewIV));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake((d8 - d9), 10, d2, d3));
    r10 = DYMsg(self, @selector(previewIV));
    r11 = DYMsg(r10, @selector(frame));
    r12 = DYCallSDK(CGRectGetMaxY, r11, @selector(layoutSubviews));
    r13 = DYMsg(self, @selector(nameLabel));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(6, 4, d2, 16));
    r15 = DYMsg(self, @selector(nameLabel));
    r16 = DYMsg(r15, @selector(frame));
    r17 = DYCallSDK(CGRectGetMaxY, r16, @selector(layoutSubviews));
    r18 = DYMsg(self, @selector(metaLabel));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(6, 1, d2, 13));
    r20 = DYMsg(self, @selector(checkBadge));
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(-26, 6, 20, 20));
    r22 = DYMsg(self, @selector(multiSelectIcon));
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(-28, 6, 22, 22));
    r24 = DYMsg(self, @selector(previewIV));
    r25 = DYMsg(r24, @selector(center));
    r26 = DYMsg(self, @selector(spinner));
    r27 = DYMsg(r26, @selector(setCenter:), v2);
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


@end
