// ============================================================================
//  DY778LAGiftCell.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAGiftCell : UITableViewCell
//  Layout    : Binary Class @ 0x884e40 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 21 methods, 1 helper/hook funcs
//  Class Refs: DAITheme, DY778LAGiftPill, NSArray, NSMutableArray, NSNumber, NSString, UIBackgroundConfiguration, UIColor (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29d86c..0x29d8d8] // Refs: UIStackView
DYVal hook_or_fn_0x29d86c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), arg0);
    r2 = DYMsg(r1, @selector(setAxis:), arg1);
    r3 = DYMsg(r1, @selector(setSpacing:), arg1);
    r4 = DYMsg(r1, @selector(setAlignment:), ((arg1 != 0) ? DYVal(0 ) : DYVal(3)));
    return r1;
}

#pragma mark - @implementation DY778LAGiftCell

@implementation DY778LAGiftCell

// [0x29c724..0x29cc9c]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal local_0x10, local_0x20, local_0x30, local_0x40;
    DYVal stack_chk_guard;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x29cc70;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(objc_getClass("UIBackgroundConfiguration"), @selector(clearConfiguration));
    r8 = DYMsg(r1, @selector(setBackgroundConfiguration:), r7);
    r9 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r10 = DYMsg(objc_getClass("UIView"), @selector(new));
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r12 = DYMsg(r10, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(r10, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 18);
    r15 = DYMsg(r10, @selector(layer));
    r16 = DYMsg(r15, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r17 = DYMsg(r1, @selector(contentView));
    r18 = hook_or_fn_0x29c574(r10, r17, DYVal(kCACornerCurveContinuous), reuseIdentifier);
    r19 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r20 = DYMsg(DYMsg(objc_getClass("DY778LAGiftPill"), @selector(alloc)), @selector(initWithColor:), r19);
    ((DY778LAGiftCell *)(id)DYVal(r1))->_ordinal = r20;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(systemTealColor));
    r22 = DYMsg(DYMsg(objc_getClass("DY778LAGiftPill"), @selector(alloc)), @selector(initWithColor:), r21);
    ((DY778LAGiftCell *)(id)DYVal(r1))->_quantity = r22;
    r23 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage = r23;
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r25 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage, @selector(setTintColor:), r24);
    r26 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage, @selector(setContentMode:), 1);
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r28 = DYMsg(r27, @selector(colorWithAlphaComponent:), 1);
    r29 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage, @selector(setBackgroundColor:), r28);
    r30 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 12);
    r32 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage, @selector(setClipsToBounds:), 1);
    r33 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage, @selector(widthAnchor));
    r34 = DYMsg(r33, @selector(constraintEqualToConstant:), 1);
    r35 = DYMsg(r34, @selector(setActive:), 1);
    r36 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_giftImage, @selector(heightAnchor));
    r37 = DYMsg(r36, @selector(constraintEqualToConstant:), 1);
    r38 = DYMsg(r37, @selector(setActive:), 1);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r40 = hook_or_fn_0x29c4a0(r39, 0, 1, reuseIdentifier);
    ((DY778LAGiftCell *)(id)DYVal(r1))->_nameLabel = r40;
    r41 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_nameLabel, @selector(setLineBreakMode:), 1);
    r42 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_nameLabel, @selector(setContentCompressionResistancePriority:forAxis:), 0, reuseIdentifier);
    r43 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r44 = hook_or_fn_0x29c4a0(r43, 1, 0, reuseIdentifier);
    ((DY778LAGiftCell *)(id)DYVal(r1))->_unitLabel = r44;
    r45 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r46 = hook_or_fn_0x29c4a0(r45, 1, 0, reuseIdentifier);
    ((DY778LAGiftCell *)(id)DYVal(r1))->_totalLabel = r46;
    r47 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_totalLabel, @selector(setLineBreakMode:), 1);
    r48 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 3);
    r49 = hook_or_fn_0x29d86c(r48, 0, &local_0x40, 3);
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 2);
    r51 = hook_or_fn_0x29d86c(r50, 1, &local_0x30, 2);
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 2);
    r53 = hook_or_fn_0x29d86c(r52, 0, &local_0x20, 2);
    ((DY778LAGiftCell *)(id)DYVal(r1))->_values = r53;
    r54 = DYMsg(r51, @selector(setContentHuggingPriority:forAxis:), 0, 2);
    r55 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_quantity, @selector(setContentHuggingPriority:forAxis:), 0, 2);
    r56 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 2);
    r57 = hook_or_fn_0x29d86c(r56, 1, &local_0x10, 2);
    r58 = hook_or_fn_0x29c574(r57, r10, &local_0x10, 2);
    r59 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_ordinal, @selector(widthAnchor));
    r60 = DYMsg(r10, @selector(widthAnchor));
    r61 = DYMsg(r59, @selector(constraintLessThanOrEqualToAnchor:multiplier:), r60, 2);
    r62 = DYMsg(r61, @selector(setActive:), 1);
    r63 = DYMsg(((DY778LAGiftCell *)(id)DYVal(r1))->_quantity, @selector(widthAnchor));
    r64 = DYMsg(r10, @selector(widthAnchor));
    r65 = DYMsg(r63, @selector(constraintLessThanOrEqualToAnchor:multiplier:), r64, 2);
    r66 = DYMsg(r65, @selector(setActive:), 1);
    r67 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);

label_0x29cc70: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x29cc98;
    return r1;

label_0x29cc98: ;
    return (id)DYVal();
}

// [0x29cc9c..0x29cd64]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(preferredContentSizeCategory));
    r3 = DYCallSDK(UIContentSizeCategoryIsAccessibilityCategory, r2);
    if (!(r3 & 1)) goto label_0x29cce0;
    goto label_0x29ccf4;
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self, @selector(values));
    r6 = DYMsg(r5, @selector(setAxis:), (d2 > 300));
    r7 = DYMsg(self, @selector(values));
    r8 = DYMsg(r7, @selector(setAlignment:), (((d2 > 300) == 0) ? 3 : (0 + 1)));
    r9 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftCell")), @selector(layoutSubviews));
    return;

label_0x29cce0: ;
label_0x29ccf4: ;
    return;
}

// [0x29cd64..0x29d5f4]
- (void)bind:(id)bind rank:(NSUInteger)rank {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal v30;
    r1 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"name");
    r2 = hook_or_fn_0x2a18cc(r1, v30, @"name", rank);
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(self, @selector(nameLabel));
    r5 = DYMsg(r4, @selector(setText:), ((r3 == 0) ? DYVal(@"礼物" ) : DYVal(r2)));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), rank);
    r7 = DYMsg(r6, @selector(stringValue));
    r8 = DYMsg(self, @selector(ordinal));
    r9 = DYMsg(r8, @selector(label));
    r10 = DYMsg(r9, @selector(setText:), r7);
    r11 = hook_or_fn_0x29c0fc(@"giftOrdinal", v30, r7, rank);
    r12 = DYMsg(self, @selector(ordinal));
    r13 = DYMsg(r12, @selector(setHidden:), r7);
    r14 = hook_or_fn_0x29c0fc(@"giftImage", v30, r7, rank);
    r15 = DYMsg(self, @selector(giftImage));
    r16 = DYMsg(r15, @selector(setHidden:), r7);
    r17 = hook_or_fn_0x29c0fc(@"giftCount", v30, r7, rank);
    r18 = DYMsg(self, @selector(quantity));
    r19 = DYMsg(r18, @selector(setHidden:), r7);
    r20 = hook_or_fn_0x29c0fc(@"giftUnit", v30, r7, rank);
    r21 = DYMsg(self, @selector(unitLabel));
    r22 = DYMsg(r21, @selector(setHidden:), r7);
    r23 = hook_or_fn_0x29c0fc(@"giftTotal", v30, r7, rank);
    r24 = DYMsg(self, @selector(totalLabel));
    r25 = DYMsg(r24, @selector(setHidden:), r7);
    r26 = DYMsg(self, @selector(quantity));
    r27 = DYMsg(r26, @selector(isHidden));
    if (!r27) goto label_0x29cf44;
    r28 = DYMsg(self, @selector(unitLabel));
    r29 = DYMsg(r28, @selector(isHidden));
    if (!r29) goto label_0x29cf4c;
    r30 = DYMsg(self, @selector(totalLabel));
    r31 = DYMsg(r30, @selector(isHidden));
    goto label_0x29cf50;
    goto label_0x29cf50;

label_0x29cf50: ;
    r32 = DYMsg(self, @selector(values));
    r33 = DYMsg(r32, @selector(setHidden:), 0);
    if (!0) goto label_0x29cf74;

label_0x29cf74: ;
    if (!r27) goto label_0x29cf7c;
    if (rank == 1) goto label_0x29cfc8;
    if (rank == 2) goto label_0x29cfb0;
    if (rank != 3) goto label_0x29cfe0;
    r34 = DYMsg(objc_getClass("UIColor"), @selector(systemPinkColor));
    goto label_0x29cff0;

label_0x29cfb0: ;
    r35 = DYMsg(objc_getClass("UIColor"), @selector(systemIndigoColor));
    goto label_0x29cff0;

label_0x29cfc8: ;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    goto label_0x29cff0;
    r37 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r38 = DYMsg(self, @selector(ordinal));
    r39 = DYMsg(r38, @selector(label));
    r40 = DYMsg(r39, @selector(setTextColor:), r37);
    r41 = DYMsg(r37, @selector(colorWithAlphaComponent:), r37);
    r42 = DYMsg(self, @selector(ordinal));
    r43 = DYMsg(r42, @selector(setBackgroundColor:), r41);
    r44 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"count");
    r45 = hook_or_fn_0x2a19ac(r44, @"count");
    r46 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"unit");
    r47 = hook_or_fn_0x2a19ac(r46, @"unit");
    r48 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"total");
    r49 = hook_or_fn_0x2a19ac(r48, @"total");
    r50 = DYMsg(r45, @selector(length));
    if (!r50) goto label_0x29d120;
    r51 = hook_or_fn_0x2b3818(r45, @"total");
    r52 = DYMsg(@"×", @selector(stringByAppendingString:), r51);
    goto label_0x29d128;

label_0x29d120: ;

label_0x29d128: ;
    r53 = DYMsg(self, @selector(quantity));
    r54 = DYMsg(r53, @selector(label));
    r55 = DYMsg(r54, @selector(setText:), @"数量待确认");
    if (!r50) goto label_0x29d164;

label_0x29d164: ;
    r56 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"unitSource");
    r57 = hook_or_fn_0x2a18cc(r56, @"unitSource");
    r58 = DYMsg(@[@"catalog", @"reference", @"fallback"], @selector(containsObject:), r57);
    r59 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"mixedPrice");
    r60 = DYMsg(r59, @selector(boolValue));
    if (!(r60 & 1)) goto label_0x29d1dc;
    goto label_0x29d244;
    r61 = DYMsg(r47, @selector(length));
    if (!r61) goto label_0x29d238;
    r62 = hook_or_fn_0x2b3818(r47, @"mixedPrice");
    r63 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@ 音浪");
    goto label_0x29d244;

label_0x29d238: ;

label_0x29d244: ;
    r64 = DYMsg(self, @selector(unitLabel));
    r65 = DYMsg(r64, @selector(setText:), @"单价尚未返回");
    if (!0) goto label_0x29d26c;
    r66 = DYMsg(r49, @selector(length));
    if (!r66) goto label_0x29d2b4;
    r67 = hook_or_fn_0x2b3818(r49, @"单价尚未返回");
    r68 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"累计 %@ 音浪");
    goto label_0x29d2bc;

label_0x29d2b4: ;

label_0x29d2bc: ;
    r69 = DYMsg(self, @selector(totalLabel));
    r70 = DYMsg(r69, @selector(setText:), @"累计音浪尚未返回");
    if (!r66) goto label_0x29d2e8;

label_0x29d2e8: ;
    r71 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r72 = hook_or_fn_0x2a1970(r71, @"avatarURLs");
    r73 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"giftID");
    r74 = hook_or_fn_0x2a18cc(r73, @"giftID");
    r75 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    r76 = DYMsg(self, @selector(imageBinding));
    r77 = DYMsg(r76, @selector(isEqual:), r75);
    if ((r77 & 1)) goto label_0x29d420;
    r78 = DYMsg(self, @selector(setImageBinding:), r75);
    r79 = DYMsg(@"gift/", @selector(stringByAppendingString:), r74);
    r80 = DYMsg(self, @selector(giftImage));
    r81 = hook_or_fn_0x214234(r80, NSArray0__struct, r79);
    r82 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"gift.fill");
    r83 = DYMsg(self, @selector(giftImage));
    r84 = DYMsg(r83, @selector(setImage:), r82);
    r85 = DYMsg(r72, @selector(count));
    if (!r85) goto label_0x29d41c;
    r86 = DYMsg(self, @selector(giftImage));
    r87 = hook_or_fn_0x214234(r86, r72, r79);

label_0x29d420: ;
    r88 = DYMsg(self, @selector(nameLabel));
    r89 = DYMsg(r88, @selector(text));
    r90 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r89);
    r91 = DYMsg(self, @selector(ordinal));
    r92 = DYMsg(r91, @selector(isHidden));
    if ((r92 & 1)) goto label_0x29d4ac;
    r93 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"第 %lu");
    r94 = DYMsg(r90, @selector(insertObject:atIndex:), r93, 0);

label_0x29d4ac: ;
    r95 = DYMsg(self, @selector(quantity));
    r96 = DYMsg(r95, @selector(isHidden));
    if ((r96 & 1)) goto label_0x29d50c;
    r97 = DYMsg(self, @selector(quantity));
    r98 = DYMsg(r97, @selector(label));
    r99 = DYMsg(r98, @selector(text));
    r100 = DYMsg(r90, @selector(addObject:), r99);

label_0x29d50c: ;
    r101 = DYMsg(self, @selector(unitLabel));
    r102 = DYMsg(r101, @selector(isHidden));
    if ((r102 & 1)) goto label_0x29d554;
    r103 = DYMsg(self, @selector(unitLabel));
    r104 = DYMsg(r103, @selector(text));
    r105 = DYMsg(r90, @selector(addObject:), r104);

label_0x29d554: ;
    r106 = DYMsg(self, @selector(totalLabel));
    r107 = DYMsg(r106, @selector(isHidden));
    if ((r107 & 1)) goto label_0x29d59c;
    r108 = DYMsg(self, @selector(totalLabel));
    r109 = DYMsg(r108, @selector(text));
    r110 = DYMsg(r90, @selector(addObject:), r109);

label_0x29d59c: ;
    r111 = DYMsg(r90, @selector(componentsJoinedByString:), @"，");
    r112 = DYMsg(self, @selector(setAccessibilityLabel:), r111);
    return;

label_0x29cf44: ;
label_0x29cf4c: ;
label_0x29cf7c: ;
label_0x29cfe0: ;
label_0x29cff0: ;
label_0x29d1dc: ;
label_0x29d26c: ;
label_0x29d41c: ;
    return;
}

// [0x29d5f4..0x29d688]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(setImageBinding:), 0);
    r3 = DYMsg(self, @selector(giftImage));
    r4 = hook_or_fn_0x214234(r3, NSArray0__struct, @"");
    r5 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"gift.fill");
    r6 = DYMsg(self, @selector(giftImage));
    r7 = DYMsg(r6, @selector(setImage:), r5);
    return;
}

// [0x29d688..0x29d694]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x29d694..0x29d6c0]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x29d6c0..0x29d6cc]
- (id)unitLabel {
    return self->_unitLabel;
}

// [0x29d6cc..0x29d6f8]
- (void)setUnitLabel:(id)unitLabel {
    self->_unitLabel = unitLabel;
    return;
}

// [0x29d6f8..0x29d704]
- (id)totalLabel {
    return self->_totalLabel;
}

// [0x29d704..0x29d730]
- (void)setTotalLabel:(id)totalLabel {
    self->_totalLabel = totalLabel;
    return;
}

// [0x29d730..0x29d73c]
- (id)giftImage {
    return self->_giftImage;
}

// [0x29d73c..0x29d768]
- (void)setGiftImage:(id)giftImage {
    self->_giftImage = giftImage;
    return;
}

// [0x29d768..0x29d774]
- (id)ordinal {
    return self->_ordinal;
}

// [0x29d774..0x29d7a0]
- (void)setOrdinal:(id)ordinal {
    self->_ordinal = ordinal;
    return;
}

// [0x29d7a0..0x29d7ac]
- (id)quantity {
    return self->_quantity;
}

// [0x29d7ac..0x29d7d8]
- (void)setQuantity:(id)quantity {
    self->_quantity = quantity;
    return;
}

// [0x29d7d8..0x29d7e4]
- (id)values {
    return self->_values;
}

// [0x29d7e4..0x29d810]
- (void)setValues:(id)values {
    self->_values = values;
    return;
}

// [0x29d810..0x29d81c]
- (id)imageBinding {
    return self->_imageBinding;
}

// [0x29d81c..0x29d828]
- (void)setImageBinding:(id)imageBinding {
    self->_imageBinding = imageBinding;
    return;
}


@end
