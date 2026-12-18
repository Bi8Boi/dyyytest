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
    r1 = DYMsg(arg0, @selector(cardView));
    r2 = DYMsg(r1, @selector(setBackgroundColor:), v20);
    r3 = DYMsg(arg0[0x20], @selector(cardView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAISparkFriendRowCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x19bebc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r8 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView = r8;
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r10 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r13 = DYMsg(r1, @selector(contentView));
    r14 = DYMsg(r13, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView);
    r15 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView = r15;
    r16 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r17 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r18 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 21);
    r20 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderWidth:), 0.6);
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderColor:), r23);
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r27 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView);
    r29 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarInitialLabel = r29;
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, reuseIdentifier);
    r31 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarInitialLabel, @selector(setFont:), r30);
    r32 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r33 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarInitialLabel, @selector(setTextColor:), r32);
    r34 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarInitialLabel, @selector(setTextAlignment:), 1);
    r35 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarView, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarInitialLabel);
    r36 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_nameLabel = r36;
    r37 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_avatarInitialLabel, reuseIdentifier);
    r38 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_nameLabel, @selector(setFont:), r37);
    r39 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r40 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_nameLabel, @selector(setTextColor:), r39);
    r41 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_nameLabel, @selector(setLineBreakMode:), 4);
    r42 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_nameLabel);
    r43 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_subLabel = r43;
    r44 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_nameLabel, reuseIdentifier);
    r45 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_subLabel, @selector(setFont:), r44);
    r46 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r47 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_subLabel, @selector(setTextColor:), r46);
    r48 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_subLabel, @selector(setLineBreakMode:), 4);
    r49 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_subLabel);
    r50 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge = r50;
    r51 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_subLabel, reuseIdentifier);
    r52 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge, @selector(setFont:), r51);
    r53 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge, @selector(setTextAlignment:), 1);
    r54 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge, @selector(layer));
    r55 = DYMsg(r54, @selector(setCornerRadius:), 9);
    r56 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge, @selector(layer));
    r57 = DYMsg(r56, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r58 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge, @selector(setClipsToBounds:), 1);
    r59 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge, @selector(setHidden:), 1);
    r60 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_statusBadge);
    r61 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkOuter = r61;
    r62 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkOuter, @selector(layer));
    r63 = DYMsg(r62, @selector(setCornerRadius:), 12);
    r64 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkOuter, @selector(setUserInteractionEnabled:), 0);
    r65 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkOuter);
    r66 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkMarkIV = r66;
    r67 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkMarkIV, @selector(setContentMode:), 1);
    r68 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, reuseIdentifier);
    r69 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"checkmark", r68);
    r70 = DYMsg(r69, @selector(imageWithRenderingMode:), 2);
    r71 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkMarkIV, @selector(setImage:), r70);
    r72 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkOuter, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_checkMarkIV);
    r73 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DAISparkFriendRowCell *)(id)DYVal(r1))->_sepLine = r73;
    r74 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r75 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_sepLine, @selector(setBackgroundColor:), r74);
    r76 = DYMsg(((DAISparkFriendRowCell *)(id)DYVal(r1))->_cardView, @selector(addSubview:), ((DAISparkFriendRowCell *)(id)DYVal(r1))->_sepLine);

label_0x19bebc: ;
    return r1;
}

// [0x19bec8..0x19bfc0]
- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0, v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAISparkFriendRowCell")), @selector(setHighlighted:animated:), highlighted, animated);
    if (!(highlighted & 1)) goto label_0x19bf34;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(cardHighlightBg));
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, @selector(setHighlighted:animated:), highlighted, animated);
    goto label_0x19bf5c;

label_0x19bf34: ;
    r4 = DYMsg(v0, @selector(cardBg));

label_0x19bf5c: ;
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x0, 0, v5, v6, v7, &hook_or_fn_0x19cc5c);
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
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r2 = DYMsg(self, @selector(cardView));
    r3 = DYMsg(r2, @selector(setBackgroundColor:), r1);
    r4 = DYMsg(self, @selector(cardView));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x20);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(self, @selector(avatarView));
    r9 = DYMsg(r8, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderColor:), r7);
    r11 = DYMsg(configureFriend, @selector(displayTitle));
    r12 = DYMsg(self, @selector(nameLabel));
    r13 = DYMsg(r12, @selector(setText:), ((r11 == 0) ? DYVal(@"好友" ) : DYVal(r11)));
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r15 = DYMsg(self, @selector(nameLabel));
    r16 = DYMsg(r15, @selector(setTextColor:), r14);
    r17 = DYMsg(configureFriend, @selector(uniqueId));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x19c138;
    r19 = DYMsg(configureFriend, @selector(uniqueId));
    goto label_0x19c154;

label_0x19c138: ;
    r20 = DYMsg(configureFriend, @selector(uid));

label_0x19c154: ;
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), v2);
    r22 = DYMsg(self, @selector(subLabel));
    r23 = DYMsg(r22, @selector(setText:), r21);
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r25 = DYMsg(self, @selector(subLabel));
    r26 = DYMsg(r25, @selector(setTextColor:), r24);
    r27 = DYMsg(sentTime, @selector(length));
    r28 = DYMsg(self, @selector(statusBadge));
    if (!r27) goto label_0x19c290;
    r29 = DYMsg(r28, @selector(setHidden:), 0);
    r30 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已发 %@");
    r31 = DYMsg(self, @selector(statusBadge));
    r32 = DYMsg(r31, @selector(setText:), r30);
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(emeraldAccent));
    r34 = DYMsg(r33, @selector(colorWithAlphaComponent:), r30);
    r35 = DYMsg(self, @selector(statusBadge));
    r36 = DYMsg(r35, @selector(setBackgroundColor:), r34);
    r37 = DYMsg(objc_getClass("DAITheme"), @selector(emeraldAccent));
    r38 = DYMsg(self, @selector(statusBadge));
    r39 = DYMsg(r38, @selector(setTextColor:), r37);
    goto label_0x19c294;
    r40 = DYMsg(r38, @selector(setHidden:), 1);
    r41 = DYMsg(self, @selector(avatarView));
    if (!avatar) goto label_0x19c2d0;
    r42 = DYMsg(r41, @selector(setImage:), avatar);
    r43 = DYMsg(self, @selector(avatarInitialLabel));
    r44 = DYMsg(r43, @selector(setHidden:), 1);
    goto label_0x19c338;
    r45 = DYMsg(r44, @selector(setImage:), 0);
    r46 = DYMsg(self, @selector(avatarInitialLabel));
    r47 = DYMsg(r46, @selector(setHidden:), 0);
    r48 = DYMsg(((r11 == 0) ? DYVal(@"好友" ) : DYVal(r11)), @selector(length));
    if (!r48) goto label_0x19c314;
    r49 = DYMsg(((r11 == 0) ? DYVal(@"好友" ) : DYVal(r11)), @selector(substringToIndex:), 1);
    goto label_0x19c31c;

label_0x19c314: ;

label_0x19c31c: ;
    r50 = DYMsg(self, @selector(avatarInitialLabel));
    r51 = DYMsg(r50, @selector(setText:), @"友");
    if (!r48) goto label_0x19c33c;

label_0x19c33c: ;
    r52 = DYMsg(configureFriend, @selector(selected));
    if (!r52) goto label_0x19c3ec;
    r53 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r54 = DYMsg(self, @selector(checkOuter));
    r55 = DYMsg(r54, @selector(setBackgroundColor:), r53);
    r56 = DYMsg(self, @selector(checkOuter));
    r57 = DYMsg(r56, @selector(layer));
    r58 = DYMsg(r57, @selector(setBorderWidth:), 0.0);
    r59 = DYMsg(self, @selector(checkMarkIV));
    r60 = DYMsg(r59, @selector(setHidden:), 0);
    r61 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r62 = DYMsg(self, @selector(checkMarkIV));
    r63 = DYMsg(r62, @selector(setTintColor:), r61);
    goto label_0x19c4f4;

label_0x19c3ec: ;
    r64 = DYMsg(v0, @selector(monoSoftBg));
    r65 = DYMsg(self, @selector(checkOuter));
    r66 = DYMsg(r65, @selector(setBackgroundColor:), r64);
    r67 = DYMsg(self, @selector(checkOuter));
    r68 = DYMsg(r67, @selector(layer));
    r69 = DYMsg(r68, @selector(setBorderWidth:), 1.4);
    r70 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r71 = DYMsg(r70, @selector(colorWithAlphaComponent:), r64);
    r72 = DYMsg(r71, @selector(CGColor));
    r73 = DYMsg(self, @selector(checkOuter));
    r74 = DYMsg(r73, @selector(layer));
    r75 = DYMsg(r74, @selector(setBorderColor:), r72);
    r76 = DYMsg(self, @selector(checkMarkIV));
    r77 = DYMsg(r76, @selector(setHidden:), 1);
    r78 = DYMsg(self, @selector(cardView));
    r79 = DYMsg(r78, @selector(layer));
    if (!isSingle) goto label_0x19c564;
    r80 = DYMsg(r79, @selector(setCornerRadius:), 18);
    r81 = DYMsg(self, @selector(cardView));
    r82 = DYMsg(r81, @selector(layer));

label_0x19c558: ;
    r83 = DYMsg(v0, @selector(setMaskedCorners:), v2);
    goto label_0x19c5f0;

label_0x19c564: ;
    if (!w8) goto label_0x19c5a4;
    r84 = DYMsg(r82, @selector(setCornerRadius:), 18);
    r85 = DYMsg(self, @selector(cardView));
    r86 = DYMsg(r85, @selector(layer));
    r87 = DYMsg(r86, @selector(setMaskedCorners:), 3);
    goto label_0x19c5ec;

label_0x19c5a4: ;
    if (!w8) goto label_0x19c5e4;
    r88 = DYMsg(r86, @selector(setCornerRadius:), 18);
    r89 = DYMsg(self, @selector(cardView));
    r90 = DYMsg(r89, @selector(layer));
    goto label_0x19c558;
    r91 = DYMsg(r90, @selector(setCornerRadius:), 0.0);

label_0x19c5ec: ;
    r92 = DYMsg(self, @selector(sepLine));
    r93 = DYMsg(r92, @selector(setHidden:), 0);
    r94 = DYMsg(self, @selector(setNeedsLayout));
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
    r1 = DYMsg(self, @selector(avatarView));
    r2 = DYMsg(r1, @selector(setImage:), avatarImageSmooth);
    r3 = DYMsg(self, @selector(avatarInitialLabel));
    r4 = DYMsg(r3, @selector(setHidden:), (avatarImageSmooth != 0));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAISparkFriendRowCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(layoutSubviews));
    r5 = DYMsg(self, @selector(contentView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(layoutSubviews));
    r8 = DYMsg(self, @selector(cardView));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(16, 0.0, d2, d3));
    r10 = DYMsg(self, @selector(cardView));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, @selector(layoutSubviews));
    r13 = DYMsg(self, @selector(avatarView));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(14, 0.0, 42, d3));
    r15 = DYMsg(self, @selector(avatarView));
    r16 = DYMsg(r15, @selector(bounds));
    r17 = DYMsg(self, @selector(avatarInitialLabel));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(14, 0.0, 42, d3));
    r19 = DYMsg(self, @selector(checkOuter));
    r20 = DYMsg(r19, @selector(setFrame:), CGRectMake((d8 + -24), -24, 24, 24));
    r21 = DYMsg(self, @selector(checkMarkIV));
    r22 = DYMsg(r21, @selector(setFrame:), CGRectMake(5, 5, 14, 14));
    r23 = DYMsg(self, @selector(avatarView));
    r24 = DYMsg(r23, @selector(frame));
    r25 = DYCallSDK(CGRectGetMaxX, r24, @selector(layoutSubviews));
    r26 = DYMsg(self, @selector(checkOuter));
    r27 = DYMsg(r26, @selector(frame));
    r28 = DYCallSDK(CGRectGetMinX, r27, @selector(layoutSubviews));
    r29 = DYMsg(self, @selector(nameLabel));
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake(((5 + -14) - (5 + 12)), 12, 14, 21));
    r31 = DYMsg(self, @selector(statusBadge));
    r32 = DYMsg(r31, @selector(isHidden));
    if (!(r32 & 1)) goto label_0x19c8c4;
    r33 = DYMsg(self, @selector(subLabel));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(((5 + -14) - (5 + 12)), 36, 14, 18));
    goto label_0x19c9a4;

label_0x19c8c4: ;
    r35 = DYMsg(v0, @selector(statusBadge));
    r36 = DYMsg(r35, @selector(sizeThatFits:), v2);
    r37 = DYMsg(self, @selector(subLabel));
    r38 = DYMsg(r37, @selector(sizeThatFits:), v2);
    r39 = DYMsg(self, @selector(subLabel));
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake(((d12 - 96) + -8), 18, d2, 18));
    r41 = DYMsg(self, @selector(subLabel));
    r42 = DYMsg(r41, @selector(frame));
    r43 = DYCallSDK(CGRectGetMaxX, r42);
    r44 = DYMsg(self, @selector(statusBadge));
    r45 = DYMsg(r44, @selector(setFrame:), CGRectMake(((d12 - 96) + -8), 6, d2, 18));
    r46 = DYMsg(self, @selector(sepLine));
    r47 = DYMsg(r46, @selector(isHidden));
    if ((r47 & 1)) goto label_0x19ca14;
    r48 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r49 = DYMsg(r48, @selector(scale));
    r50 = DYMsg(self, @selector(sepLine));
    r51 = DYMsg(r50, @selector(setFrame:), CGRectMake((d9 - d10), -16, d2, 18));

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


@end
