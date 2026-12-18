// ============================================================================
//  DAISparkFriendRowCell.mm
//  Subsystem : DAI / AutoSpark
//  Hierarchy : DAISparkFriendRowCell : UITableViewCell
//  Layout    : Binary Class @ 0x883180 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 24 methods, 1 helper/hook funcs
//  Class Refs: DAITheme, NSString, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UIImageView, UILabel (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x19cc5c..0x19ccb4]
DYVal hook_or_fn_0x19cc5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v20;
    r1 = [(id)arg0 cardView];
    r2 = [(id)r1 setBackgroundColor:v20];
    r3 = [arg0[0x20] cardView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

#pragma mark - @implementation DAISparkFriendRowCell

@implementation DAISparkFriendRowCell

// [0x19baf4..0x19bec8]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x19bebc;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [(id)r1 setSelectionStyle:0];
    r8 = [UIView new];
    r1->_cardView = r8;
    r9 = [DAITheme cardBg];
    r10 = [r1->_cardView setBackgroundColor:r9];
    r11 = [r1->_cardView layer];
    r12 = [(id)r11 setCornerCurve:(*kCACornerCurveContinuous)];
    r13 = [(id)r1 contentView];
    r14 = [(id)r13 addSubview:r1->_cardView];
    r15 = [UIImageView new];
    r1->_avatarView = r15;
    r16 = [r1->_avatarView setContentMode:2];
    r17 = [r1->_avatarView setClipsToBounds:1];
    r18 = [r1->_avatarView layer];
    r19 = [(id)r18 setCornerRadius:21];
    r20 = [r1->_avatarView layer];
    r21 = [(id)r20 setBorderWidth:0.6];
    r22 = [DAITheme cardBorder];
    r23 = [(id)r22 CGColor];
    r24 = [r1->_avatarView layer];
    r25 = [(id)r24 setBorderColor:r23];
    r26 = [DAITheme monoSoftBg];
    r27 = [r1->_avatarView setBackgroundColor:r26];
    r28 = [r1->_cardView addSubview:r1->_avatarView];
    r29 = [UILabel new];
    r1->_avatarInitialLabel = r29;
    r30 = [UIFont systemFontOfSize:r1->_avatarView weight:reuseIdentifier];
    r31 = [r1->_avatarInitialLabel setFont:r30];
    r32 = [DAITheme secondaryText];
    r33 = [r1->_avatarInitialLabel setTextColor:r32];
    r34 = [r1->_avatarInitialLabel setTextAlignment:1];
    r35 = [r1->_avatarView addSubview:r1->_avatarInitialLabel];
    r36 = [UILabel new];
    r1->_nameLabel = r36;
    r37 = [UIFont systemFontOfSize:r1->_avatarInitialLabel weight:reuseIdentifier];
    r38 = [r1->_nameLabel setFont:r37];
    r39 = [DAITheme primaryText];
    r40 = [r1->_nameLabel setTextColor:r39];
    r41 = [r1->_nameLabel setLineBreakMode:4];
    r42 = [r1->_cardView addSubview:r1->_nameLabel];
    r43 = [UILabel new];
    r1->_subLabel = r43;
    r44 = [UIFont systemFontOfSize:r1->_nameLabel weight:reuseIdentifier];
    r45 = [r1->_subLabel setFont:r44];
    r46 = [DAITheme secondaryText];
    r47 = [r1->_subLabel setTextColor:r46];
    r48 = [r1->_subLabel setLineBreakMode:4];
    r49 = [r1->_cardView addSubview:r1->_subLabel];
    r50 = [UILabel new];
    r1->_statusBadge = r50;
    r51 = [UIFont systemFontOfSize:r1->_subLabel weight:reuseIdentifier];
    r52 = [r1->_statusBadge setFont:r51];
    r53 = [r1->_statusBadge setTextAlignment:1];
    r54 = [r1->_statusBadge layer];
    r55 = [(id)r54 setCornerRadius:9];
    r56 = [r1->_statusBadge layer];
    r57 = [(id)r56 setCornerCurve:(*kCACornerCurveContinuous)];
    r58 = [r1->_statusBadge setClipsToBounds:1];
    r59 = [r1->_statusBadge setHidden:1];
    r60 = [r1->_cardView addSubview:r1->_statusBadge];
    r61 = [UIView new];
    r1->_checkOuter = r61;
    r62 = [r1->_checkOuter layer];
    r63 = [(id)r62 setCornerRadius:12];
    r64 = [r1->_checkOuter setUserInteractionEnabled:0];
    r65 = [r1->_cardView addSubview:r1->_checkOuter];
    r66 = [UIImageView new];
    r1->_checkMarkIV = r66;
    r67 = [r1->_checkMarkIV setContentMode:1];
    r68 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:reuseIdentifier];
    r69 = [UIImage systemImageNamed:@"checkmark" withConfiguration:r68];
    r70 = [(id)r69 imageWithRenderingMode:2];
    r71 = [r1->_checkMarkIV setImage:r70];
    r72 = [r1->_checkOuter addSubview:r1->_checkMarkIV];
    r73 = [UIView new];
    r1->_sepLine = r73;
    r74 = [DAITheme separatorColor];
    r75 = [r1->_sepLine setBackgroundColor:r74];
    r76 = [r1->_cardView addSubview:r1->_sepLine];

label_0x19bebc: ;
    return r1;
}

// [0x19bec8..0x19bfc0]
- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0, v5, v6, v7;
    r1 = [super setHighlighted:highlighted animated:animated];
    if (!(highlighted & 1)) goto label_0x19bf34;
    r2 = [DAITheme cardHighlightBg];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, @selector(setHighlighted:animated:), highlighted, animated);
    goto label_0x19bf5c;

label_0x19bf34: ;
    r4 = [(id)v0 cardBg];

label_0x19bf5c: ;
    r5 = [UIView animateWithDuration:6 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&hook_or_fn_0x19cc5c];
    return;
}

// [0x19bfc0..0x19c634]
- (void)configureFriend:(id)configureFriend sentTime:(id)sentTime avatar:(id)avatar isSingle:(BOOL)isSingle isFirst:(BOOL)isFirst isLast:(BOOL)isLast {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94;
    DYVal local_0x20;
    DYVal v0, v2, w8;
    r1 = [DAITheme cardBg];
    r2 = [self cardView];
    r3 = [(id)r2 setBackgroundColor:r1];
    r4 = [self cardView];
    r5 = [(id)r4 setTransform:&local_0x20];
    r6 = [DAITheme cardBorder];
    r7 = [(id)r6 CGColor];
    r8 = [self avatarView];
    r9 = [(id)r8 layer];
    r10 = [(id)r9 setBorderColor:r7];
    r11 = [configureFriend displayTitle];
    r12 = [self nameLabel];
    r13 = [(id)r12 setText:((r11 == 0) ? @"好友" : r11)];
    r14 = [DAITheme primaryText];
    r15 = [self nameLabel];
    r16 = [(id)r15 setTextColor:r14];
    r17 = [configureFriend uniqueId];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x19c138;
    r19 = [configureFriend uniqueId];
    goto label_0x19c154;

label_0x19c138: ;
    r20 = [configureFriend uid];

label_0x19c154: ;
    r21 = [NSString stringWithFormat:v2];
    r22 = [self subLabel];
    r23 = [(id)r22 setText:r21];
    r24 = [DAITheme secondaryText];
    r25 = [self subLabel];
    r26 = [(id)r25 setTextColor:r24];
    r27 = sentTime.length;
    r28 = [self statusBadge];
    if (!r27) goto label_0x19c290;
    r29 = [(id)r28 setHidden:0];
    r30 = [NSString stringWithFormat:@"已发 %@"];
    r31 = [self statusBadge];
    r32 = [(id)r31 setText:r30];
    r33 = [DAITheme emeraldAccent];
    r34 = [(id)r33 colorWithAlphaComponent:r30];
    r35 = [self statusBadge];
    r36 = [(id)r35 setBackgroundColor:r34];
    r37 = [DAITheme emeraldAccent];
    r38 = [self statusBadge];
    r39 = [(id)r38 setTextColor:r37];
    goto label_0x19c294;
    r40 = [(id)r38 setHidden:1];
    r41 = [self avatarView];
    if (!avatar) goto label_0x19c2d0;
    r42 = [(id)r41 setImage:avatar];
    r43 = [self avatarInitialLabel];
    r44 = [(id)r43 setHidden:1];
    goto label_0x19c338;
    r45 = [(id)r44 setImage:0];
    r46 = [self avatarInitialLabel];
    r47 = [(id)r46 setHidden:0];
    r48 = [((r11 == 0) ? @"好友" : r11) length];
    if (!r48) goto label_0x19c314;
    r49 = [((r11 == 0) ? @"好友" : r11) substringToIndex:1];
    goto label_0x19c31c;

label_0x19c314: ;

label_0x19c31c: ;
    r50 = [self avatarInitialLabel];
    r51 = [(id)r50 setText:@"友"];
    if (!r48) goto label_0x19c33c;

label_0x19c33c: ;
    r52 = [configureFriend selected];
    if (!r52) goto label_0x19c3ec;
    r53 = [DAITheme monoAccentBg];
    r54 = [self checkOuter];
    r55 = [(id)r54 setBackgroundColor:r53];
    r56 = [self checkOuter];
    r57 = [(id)r56 layer];
    r58 = [(id)r57 setBorderWidth:0.0];
    r59 = [self checkMarkIV];
    r60 = [(id)r59 setHidden:0];
    r61 = [DAITheme monoAccentFg];
    r62 = [self checkMarkIV];
    r63 = [(id)r62 setTintColor:r61];
    goto label_0x19c4f4;

label_0x19c3ec: ;
    r64 = [(id)v0 monoSoftBg];
    r65 = [self checkOuter];
    r66 = [(id)r65 setBackgroundColor:r64];
    r67 = [self checkOuter];
    r68 = [(id)r67 layer];
    r69 = [(id)r68 setBorderWidth:1.4];
    r70 = [DAITheme secondaryText];
    r71 = [(id)r70 colorWithAlphaComponent:r64];
    r72 = [(id)r71 CGColor];
    r73 = [self checkOuter];
    r74 = [(id)r73 layer];
    r75 = [(id)r74 setBorderColor:r72];
    r76 = [self checkMarkIV];
    r77 = [(id)r76 setHidden:1];
    r78 = [self cardView];
    r79 = [(id)r78 layer];
    if (!isSingle) goto label_0x19c564;
    r80 = [(id)r79 setCornerRadius:18];
    r81 = [self cardView];
    r82 = [(id)r81 layer];

label_0x19c558: ;
    r83 = [(id)v0 setMaskedCorners:v2];
    goto label_0x19c5f0;

label_0x19c564: ;
    if (!w8) goto label_0x19c5a4;
    r84 = [(id)r82 setCornerRadius:18];
    r85 = [self cardView];
    r86 = [(id)r85 layer];
    r87 = [(id)r86 setMaskedCorners:3];
    goto label_0x19c5ec;

label_0x19c5a4: ;
    if (!w8) goto label_0x19c5e4;
    r88 = [(id)r86 setCornerRadius:18];
    r89 = [self cardView];
    r90 = [(id)r89 layer];
    goto label_0x19c558;
    r91 = [(id)r90 setCornerRadius:0.0];

label_0x19c5ec: ;
    r92 = [self sepLine];
    r93 = [(id)r92 setHidden:0];
    r94 = [self setNeedsLayout];
    return;

label_0x19c290: ;
label_0x19c294: ;
label_0x19c2d0: ;
label_0x19c338: ;
label_0x19c4f4: ;
label_0x19c5e4: ;
label_0x19c5f0: ;
    return;
}

// [0x19c634..0x19c690]
- (void)setAvatarImageSmooth:(id)avatarImageSmooth {
    DYVal r1, r2, r3, r4;
    r1 = [self avatarView];
    r2 = [(id)r1 setImage:avatarImageSmooth];
    r3 = [self avatarInitialLabel];
    r4 = [(id)r3 setHidden:(avatarImageSmooth != 0)];
    return;
}

// [0x19c690..0x19ca1c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal v0, v2;
    double d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self contentView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = [self contentView];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = [self cardView];
    r9 = [(id)r8 setFrame:CGRectMake(16, 0.0, d2, d3)];
    r10 = [self cardView];
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, @selector(layoutSubviews));
    r13 = [self avatarView];
    r14 = [(id)r13 setFrame:CGRectMake(14, 0.0, 42, d3)];
    r15 = [self avatarView];
    r16 = [(id)r15 bounds];
    r17 = [self avatarInitialLabel];
    r18 = [(id)r17 setFrame:CGRectMake(14, 0.0, 42, d3)];
    r19 = [self checkOuter];
    r20 = [(id)r19 setFrame:CGRectMake((d8 + -24), -24, 24, 24)];
    r21 = [self checkMarkIV];
    r22 = [(id)r21 setFrame:CGRectMake(5, 5, 14, 14)];
    r23 = [self avatarView];
    r24 = [(id)r23 frame];
    r25 = DY_SDK_CALL(CGRectGetMaxX, r24, @selector(layoutSubviews));
    r26 = [self checkOuter];
    r27 = [(id)r26 frame];
    r28 = DY_SDK_CALL(CGRectGetMinX, r27, @selector(layoutSubviews));
    r29 = [self nameLabel];
    r30 = [(id)r29 setFrame:CGRectMake(((5 + -14) - (5 + 12)), 12, 14, 21)];
    r31 = [self statusBadge];
    r32 = [(id)r31 isHidden];
    if (!(r32 & 1)) goto label_0x19c8c4;
    r33 = [self subLabel];
    r34 = [(id)r33 setFrame:CGRectMake(((5 + -14) - (5 + 12)), 36, 14, 18)];
    goto label_0x19c9a4;

label_0x19c8c4: ;
    r35 = [(id)v0 statusBadge];
    r36 = [(id)r35 sizeThatFits:v2];
    r37 = [self subLabel];
    r38 = [(id)r37 sizeThatFits:v2];
    r39 = [self subLabel];
    r40 = [(id)r39 setFrame:CGRectMake(((d12 - 96) + -8), 18, d2, 18)];
    r41 = [self subLabel];
    r42 = [(id)r41 frame];
    r43 = DY_SDK_CALL(CGRectGetMaxX, r42);
    r44 = [self statusBadge];
    r45 = [(id)r44 setFrame:CGRectMake(((d12 - 96) + -8), 6, d2, 18)];
    r46 = [self sepLine];
    r47 = [(id)r46 isHidden];
    if ((r47 & 1)) goto label_0x19ca14;
    r48 = UIScreen.mainScreen;
    r49 = [(id)r48 scale];
    r50 = [self sepLine];
    r51 = [(id)r50 setFrame:CGRectMake((d9 - d10), -16, d2, 18)];

label_0x19ca14: ;
    return;

label_0x19c9a4: ;
    return;
}

// [0x19ca1c..0x19ca28]
- (id)cardView {
    return self->_cardView;
}

// [0x19ca28..0x19ca54]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x19ca54..0x19ca60]
- (id)avatarView {
    return self->_avatarView;
}

// [0x19ca60..0x19ca8c]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x19ca8c..0x19ca98]
- (id)avatarInitialLabel {
    return self->_avatarInitialLabel;
}

// [0x19ca98..0x19cac4]
- (void)setAvatarInitialLabel:(id)avatarInitialLabel {
    self->_avatarInitialLabel = avatarInitialLabel;
    return;
}

// [0x19cac4..0x19cad0]
- (id)nameLabel {
    return self->_nameLabel;
}

// [0x19cad0..0x19cafc]
- (void)setNameLabel:(id)nameLabel {
    self->_nameLabel = nameLabel;
    return;
}

// [0x19cafc..0x19cb08]
- (id)subLabel {
    return self->_subLabel;
}

// [0x19cb08..0x19cb34]
- (void)setSubLabel:(id)subLabel {
    self->_subLabel = subLabel;
    return;
}

// [0x19cb34..0x19cb40]
- (id)statusBadge {
    return self->_statusBadge;
}

// [0x19cb40..0x19cb6c]
- (void)setStatusBadge:(id)statusBadge {
    self->_statusBadge = statusBadge;
    return;
}

// [0x19cb6c..0x19cb78]
- (id)checkOuter {
    return self->_checkOuter;
}

// [0x19cb78..0x19cba4]
- (void)setCheckOuter:(id)checkOuter {
    self->_checkOuter = checkOuter;
    return;
}

// [0x19cba4..0x19cbb0]
- (id)checkMarkIV {
    return self->_checkMarkIV;
}

// [0x19cbb0..0x19cbdc]
- (void)setCheckMarkIV:(id)checkMarkIV {
    self->_checkMarkIV = checkMarkIV;
    return;
}

// [0x19cbdc..0x19cbe8]
- (id)sepLine {
    return self->_sepLine;
}

// [0x19cbe8..0x19cc14]
- (void)setSepLine:(id)sepLine {
    self->_sepLine = sepLine;
    return;
}

// [0x19cc14..0x19cc5c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
