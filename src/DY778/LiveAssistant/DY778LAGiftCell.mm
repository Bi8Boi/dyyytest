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
    r1 = [[UIStackView alloc] initWithArrangedSubviews:arg0];
    r2 = [(id)r1 setAxis:arg1];
    r3 = [(id)r1 setSpacing:arg1];
    r4 = [(id)r1 setAlignment:((arg1 != 0) ? 0 : 3)];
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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x29cc70;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [UIBackgroundConfiguration clearConfiguration];
    r8 = [(id)r1 setBackgroundConfiguration:r7];
    r9 = [(id)r1 setSelectionStyle:0];
    r10 = [UIView new];
    r11 = [DAITheme cardBg];
    r12 = [(id)r10 setBackgroundColor:r11];
    r13 = [(id)r10 layer];
    r14 = [(id)r13 setCornerRadius:18];
    r15 = [(id)r10 layer];
    r16 = [(id)r15 setCornerCurve:(*kCACornerCurveContinuous)];
    r17 = [(id)r1 contentView];
    r18 = hook_or_fn_0x29c574(r10, r17, (*kCACornerCurveContinuous), reuseIdentifier);
    r19 = [DAITheme monoAccentBg];
    r20 = [[DY778LAGiftPill alloc] initWithColor:r19];
    r1->_ordinal = r20;
    r21 = [UIColor systemTealColor];
    r22 = [[DY778LAGiftPill alloc] initWithColor:r21];
    r1->_quantity = r22;
    r23 = [UIImageView new];
    r1->_giftImage = r23;
    r24 = [DAITheme monoAccentBg];
    r25 = [r1->_giftImage setTintColor:r24];
    r26 = [r1->_giftImage setContentMode:1];
    r27 = [DAITheme monoAccentBg];
    r28 = [(id)r27 colorWithAlphaComponent:1];
    r29 = [r1->_giftImage setBackgroundColor:r28];
    r30 = [r1->_giftImage layer];
    r31 = [(id)r30 setCornerRadius:12];
    r32 = [r1->_giftImage setClipsToBounds:1];
    r33 = [r1->_giftImage widthAnchor];
    r34 = [(id)r33 constraintEqualToConstant:1];
    r35 = [(id)r34 setActive:1];
    r36 = [r1->_giftImage heightAnchor];
    r37 = [(id)r36 constraintEqualToConstant:1];
    r38 = [(id)r37 setActive:1];
    r39 = [UIColor labelColor];
    r40 = hook_or_fn_0x29c4a0(r39, 0, 1, reuseIdentifier);
    r1->_nameLabel = r40;
    r41 = [r1->_nameLabel setLineBreakMode:1];
    r42 = [r1->_nameLabel setContentCompressionResistancePriority:0 forAxis:reuseIdentifier];
    r43 = [UIColor secondaryLabelColor];
    r44 = hook_or_fn_0x29c4a0(r43, 1, 0, reuseIdentifier);
    r1->_unitLabel = r44;
    r45 = [UIColor labelColor];
    r46 = hook_or_fn_0x29c4a0(r45, 1, 0, reuseIdentifier);
    r1->_totalLabel = r46;
    r47 = [r1->_totalLabel setLineBreakMode:1];
    r48 = [NSArray arrayWithObjects:&local_0x40 count:3];
    r49 = hook_or_fn_0x29d86c(r48, 0, &local_0x40, 3);
    r50 = [NSArray arrayWithObjects:&local_0x30 count:2];
    r51 = hook_or_fn_0x29d86c(r50, 1, &local_0x30, 2);
    r52 = [NSArray arrayWithObjects:&local_0x20 count:2];
    r53 = hook_or_fn_0x29d86c(r52, 0, &local_0x20, 2);
    r1->_values = r53;
    r54 = [(id)r51 setContentHuggingPriority:0 forAxis:2];
    r55 = [r1->_quantity setContentHuggingPriority:0 forAxis:2];
    r56 = [NSArray arrayWithObjects:&local_0x10 count:2];
    r57 = hook_or_fn_0x29d86c(r56, 1, &local_0x10, 2);
    r58 = hook_or_fn_0x29c574(r57, r10, &local_0x10, 2);
    r59 = [r1->_ordinal widthAnchor];
    r60 = [(id)r10 widthAnchor];
    r61 = [(id)r59 constraintLessThanOrEqualToAnchor:r60 multiplier:2];
    r62 = [(id)r61 setActive:1];
    r63 = [r1->_quantity widthAnchor];
    r64 = [(id)r10 widthAnchor];
    r65 = [(id)r63 constraintLessThanOrEqualToAnchor:r64 multiplier:2];
    r66 = [(id)r65 setActive:1];
    r67 = [(id)r1 setIsAccessibilityElement:1];

label_0x29cc70: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x29cc98;
    return r1;

label_0x29cc98: ;
    return (id)DYVal();
}

// [0x29cc9c..0x29cd64]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d2 = 0.0;
    r1 = [self traitCollection];
    r2 = [(id)r1 preferredContentSizeCategory];
    r3 = DY_SDK_CALL(UIContentSizeCategoryIsAccessibilityCategory, r2);
    if (!(r3 & 1)) goto label_0x29cce0;
    goto label_0x29ccf4;
    r4 = [self bounds];
    r5 = [self values];
    r6 = [(id)r5 setAxis:(d2 > 300)];
    r7 = [self values];
    r8 = [(id)r7 setAlignment:(((d2 > 300) == 0) ? 3 : (0 + 1))];
    r9 = [super layoutSubviews];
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
    r1 = [bind objectForKeyedSubscript:@"name"];
    r2 = hook_or_fn_0x2a18cc(r1, v30, @"name", rank);
    r3 = [(id)r2 length];
    r4 = [self nameLabel];
    r5 = [(id)r4 setText:((r3 == 0) ? @"礼物" : r2)];
    r6 = [NSNumber numberWithUnsignedInteger:rank];
    r7 = [(id)r6 stringValue];
    r8 = [self ordinal];
    r9 = [(id)r8 label];
    r10 = [(id)r9 setText:r7];
    r11 = hook_or_fn_0x29c0fc(@"giftOrdinal", v30, r7, rank);
    r12 = [self ordinal];
    r13 = [(id)r12 setHidden:r7];
    r14 = hook_or_fn_0x29c0fc(@"giftImage", v30, r7, rank);
    r15 = [self giftImage];
    r16 = [(id)r15 setHidden:r7];
    r17 = hook_or_fn_0x29c0fc(@"giftCount", v30, r7, rank);
    r18 = [self quantity];
    r19 = [(id)r18 setHidden:r7];
    r20 = hook_or_fn_0x29c0fc(@"giftUnit", v30, r7, rank);
    r21 = [self unitLabel];
    r22 = [(id)r21 setHidden:r7];
    r23 = hook_or_fn_0x29c0fc(@"giftTotal", v30, r7, rank);
    r24 = [self totalLabel];
    r25 = [(id)r24 setHidden:r7];
    r26 = [self quantity];
    r27 = [(id)r26 isHidden];
    if (!r27) goto label_0x29cf44;
    r28 = [self unitLabel];
    r29 = [(id)r28 isHidden];
    if (!r29) goto label_0x29cf4c;
    r30 = [self totalLabel];
    r31 = [(id)r30 isHidden];
    goto label_0x29cf50;
    goto label_0x29cf50;

label_0x29cf50: ;
    r32 = [self values];
    r33 = [(id)r32 setHidden:0];
    if (!0) goto label_0x29cf74;

label_0x29cf74: ;
    if (!r27) goto label_0x29cf7c;
    if (rank == 1) goto label_0x29cfc8;
    if (rank == 2) goto label_0x29cfb0;
    if (rank != 3) goto label_0x29cfe0;
    r34 = [UIColor systemPinkColor];
    goto label_0x29cff0;

label_0x29cfb0: ;
    r35 = [UIColor systemIndigoColor];
    goto label_0x29cff0;

label_0x29cfc8: ;
    r36 = [UIColor systemOrangeColor];
    goto label_0x29cff0;
    r37 = [DAITheme monoAccentBg];
    r38 = [self ordinal];
    r39 = [(id)r38 label];
    r40 = [(id)r39 setTextColor:r37];
    r41 = [(id)r37 colorWithAlphaComponent:r37];
    r42 = [self ordinal];
    r43 = [(id)r42 setBackgroundColor:r41];
    r44 = [bind objectForKeyedSubscript:@"count"];
    r45 = hook_or_fn_0x2a19ac(r44, @"count");
    r46 = [bind objectForKeyedSubscript:@"unit"];
    r47 = hook_or_fn_0x2a19ac(r46, @"unit");
    r48 = [bind objectForKeyedSubscript:@"total"];
    r49 = hook_or_fn_0x2a19ac(r48, @"total");
    r50 = [(id)r45 length];
    if (!r50) goto label_0x29d120;
    r51 = hook_or_fn_0x2b3818(r45, @"total");
    r52 = [@"×" stringByAppendingString:r51];
    goto label_0x29d128;

label_0x29d120: ;

label_0x29d128: ;
    r53 = [self quantity];
    r54 = [(id)r53 label];
    r55 = [(id)r54 setText:@"数量待确认"];
    if (!r50) goto label_0x29d164;

label_0x29d164: ;
    r56 = [bind objectForKeyedSubscript:@"unitSource"];
    r57 = hook_or_fn_0x2a18cc(r56, @"unitSource");
    r58 = [@[@"catalog", @"reference", @"fallback"] containsObject:r57];
    r59 = [bind objectForKeyedSubscript:@"mixedPrice"];
    r60 = [(id)r59 boolValue];
    if (!(r60 & 1)) goto label_0x29d1dc;
    goto label_0x29d244;
    r61 = [(id)r47 length];
    if (!r61) goto label_0x29d238;
    r62 = hook_or_fn_0x2b3818(r47, @"mixedPrice");
    r63 = [NSString stringWithFormat:@"%@ %@ 音浪"];
    goto label_0x29d244;

label_0x29d238: ;

label_0x29d244: ;
    r64 = [self unitLabel];
    r65 = [(id)r64 setText:@"单价尚未返回"];
    if (!0) goto label_0x29d26c;
    r66 = [(id)r49 length];
    if (!r66) goto label_0x29d2b4;
    r67 = hook_or_fn_0x2b3818(r49, @"单价尚未返回");
    r68 = [NSString stringWithFormat:@"累计 %@ 音浪"];
    goto label_0x29d2bc;

label_0x29d2b4: ;

label_0x29d2bc: ;
    r69 = [self totalLabel];
    r70 = [(id)r69 setText:@"累计音浪尚未返回"];
    if (!r66) goto label_0x29d2e8;

label_0x29d2e8: ;
    r71 = [bind objectForKeyedSubscript:@"avatarURLs"];
    r72 = hook_or_fn_0x2a1970(r71, @"avatarURLs");
    r73 = [bind objectForKeyedSubscript:@"giftID"];
    r74 = hook_or_fn_0x2a18cc(r73, @"giftID");
    r75 = [NSString stringWithFormat:@"%@|%@"];
    r76 = [self imageBinding];
    r77 = [(id)r76 isEqual:r75];
    if ((r77 & 1)) goto label_0x29d420;
    r78 = [self setImageBinding:r75];
    r79 = [@"gift/" stringByAppendingString:r74];
    r80 = [self giftImage];
    r81 = hook_or_fn_0x214234(r80, NSArray0__struct, r79);
    r82 = [UIImage systemImageNamed:@"gift.fill"];
    r83 = [self giftImage];
    r84 = [(id)r83 setImage:r82];
    r85 = [(id)r72 count];
    if (!r85) goto label_0x29d41c;
    r86 = [self giftImage];
    r87 = hook_or_fn_0x214234(r86, r72, r79);

label_0x29d420: ;
    r88 = [self nameLabel];
    r89 = [(id)r88 text];
    r90 = [NSMutableArray arrayWithObject:r89];
    r91 = [self ordinal];
    r92 = [(id)r91 isHidden];
    if ((r92 & 1)) goto label_0x29d4ac;
    r93 = [NSString stringWithFormat:@"第 %lu"];
    r94 = [(id)r90 insertObject:r93 atIndex:0];

label_0x29d4ac: ;
    r95 = [self quantity];
    r96 = [(id)r95 isHidden];
    if ((r96 & 1)) goto label_0x29d50c;
    r97 = [self quantity];
    r98 = [(id)r97 label];
    r99 = [(id)r98 text];
    r100 = [(id)r90 addObject:r99];

label_0x29d50c: ;
    r101 = [self unitLabel];
    r102 = [(id)r101 isHidden];
    if ((r102 & 1)) goto label_0x29d554;
    r103 = [self unitLabel];
    r104 = [(id)r103 text];
    r105 = [(id)r90 addObject:r104];

label_0x29d554: ;
    r106 = [self totalLabel];
    r107 = [(id)r106 isHidden];
    if ((r107 & 1)) goto label_0x29d59c;
    r108 = [self totalLabel];
    r109 = [(id)r108 text];
    r110 = [(id)r90 addObject:r109];

label_0x29d59c: ;
    r111 = [(id)r90 componentsJoinedByString:@"，"];
    r112 = [self setAccessibilityLabel:r111];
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
    r1 = [super prepareForReuse];
    r2 = [self setImageBinding:0];
    r3 = [self giftImage];
    r4 = hook_or_fn_0x214234(r3, NSArray0__struct, @"");
    r5 = [UIImage systemImageNamed:@"gift.fill"];
    r6 = [self giftImage];
    r7 = [(id)r6 setImage:r5];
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

// [0x29d828..0x29d86c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
