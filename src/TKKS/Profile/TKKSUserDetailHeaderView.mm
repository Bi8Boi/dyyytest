// ============================================================================
//  TKKSUserDetailHeaderView.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailHeaderView : UIView
//  Layout    : Binary Class @ 0x882e60 | Instance Size: 496 bytes
//  Members   : 61 ivars, 61 properties, 147 methods, 2 helper/hook funcs
//  Class Refs: CABasicAnimation, CAGradientLayer, CAShapeLayer, CATransaction, NSArray, NSAttributedString, NSDictionary, NSMutableArray (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x182c20..0x182c90] // Refs: NSProcessInfo
DYVal hook_or_fn_0x182c20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x28) openMention];
    if (!r1) goto label_0x182c78;
    r2 = [NSProcessInfo processInfo];
    r3 = [(id)r2 systemUptime];
    r4 = (r1[0x10])(r1, arg0[0x20], arg2, arg3);

label_0x182c78: ;
    return (r1 != 0);
}

// [0x18a860..0x18a8f0] // Refs: UIColor
DYVal hook_or_fn_0x18a860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x18a89c;
    goto label_0x18a8b8;

label_0x18a89c: ;

label_0x18a8b8: ;
    r1 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r2 = hook_or_fn_0x13eb58(r1, 5);
    return r2;
}

#pragma mark - @implementation TKKSUserDetailHeaderView

@implementation TKKSUserDetailHeaderView

// [0x182c90..0x182d24]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x182d18;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_detailStyle = 1;
    r4 = [[TKKSUserDetailSnapshot alloc] init];
    r1->_snapshot = r4;
    r5 = [NSMutableArray array];
    r1->_tagLabels = r5;
    r6 = [(id)r1 setupSubviews];

label_0x182d18: ;
    return r1;
}

// [0x182d24..0x1838c0]
- (void)setupSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163;
    DYVal local_0x30, local_0x58, local_0x60;
    DYVal stack_chk_guard, v2, v3, v5;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_bentoCard = r1;
    r2 = [self->_bentoCard setHidden:1];
    r3 = [self addSubview:self->_bentoCard];
    r4 = [[UIControl alloc] init];
    self->_avatarControl = r4;
    r5 = [self->_avatarControl addTarget:self action:@selector(tapAvatar) forControlEvents:64];
    r6 = [self addSubview:self->_avatarControl];
    r7 = CAGradientLayer.layer;
    self->_storyRingLayer = r7;
    r8 = [UIColor colorWithRed:self->_avatarControl green:@selector(tapAvatar) blue:64 alpha:v5];
    r9 = [(id)r8 CGColor];
    r10 = [UIColor colorWithRed:self->_avatarControl green:@selector(tapAvatar) blue:64 alpha:v5];
    r11 = [(id)r10 CGColor];
    r12 = [UIColor colorWithRed:self->_avatarControl green:@selector(tapAvatar) blue:64 alpha:v5];
    r13 = [(id)r12 CGColor];
    r14 = [UIColor colorWithRed:self->_avatarControl green:@selector(tapAvatar) blue:64 alpha:v5];
    r15 = [(id)r14 CGColor];
    r16 = [NSArray arrayWithObjects:&local_0x60 count:4];
    r17 = [self->_storyRingLayer setColors:r16];
    r18 = [self->_storyRingLayer setStartPoint:r16];
    r19 = [self->_storyRingLayer setEndPoint:r16];
    r20 = CAShapeLayer.layer;
    self->_storyRingMask = r20;
    r21 = [UIColor clearColor];
    r22 = [(id)r21 CGColor];
    r23 = [self->_storyRingMask setFillColor:r22];
    r24 = [UIColor whiteColor];
    r25 = [(id)r24 CGColor];
    r26 = [self->_storyRingMask setStrokeColor:r25];
    r27 = [self->_storyRingMask setLineWidth:r25];
    r28 = [self->_storyRingLayer setMask:self->_storyRingMask];
    r29 = [self->_avatarControl layer];
    r30 = [(id)r29 addSublayer:self->_storyRingLayer];
    r31 = [[UIImageView alloc] init];
    self->_avatarImageView = r31;
    r32 = [self->_avatarImageView setContentMode:2];
    r33 = [self->_avatarImageView setClipsToBounds:1];
    r34 = [self->_avatarImageView setUserInteractionEnabled:0];
    r35 = [self->_avatarImageView layer];
    r36 = [(id)r35 setBorderWidth:2];
    r37 = [UIColor colorWithWhite:0 alpha:4];
    r38 = [(id)r37 CGColor];
    r39 = [self->_avatarImageView layer];
    r40 = [(id)r39 setBorderColor:r38];
    r41 = [self->_avatarControl addSubview:self->_avatarImageView];
    r42 = [[UILabel alloc] init];
    self->_nicknameLabel = r42;
    r43 = [self->_nicknameLabel setLineBreakMode:4];
    r44 = [self addSubview:self->_nicknameLabel];
    r45 = [UIButton buttonWithType:1];
    self->_douyinIDButton = r45;
    r46 = [UIFont systemFontOfSize:1 weight:4];
    r47 = [self->_douyinIDButton titleLabel];
    r48 = [(id)r47 setFont:r46];
    r49 = [self->_douyinIDButton titleLabel];
    r50 = [(id)r49 setLineBreakMode:4];
    r51 = [self->_douyinIDButton addTarget:self action:@selector(tapDouyinID) forControlEvents:64];
    r52 = [self addSubview:self->_douyinIDButton];
    r53 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_douyinIDButton tintAlpha:@selector(tapDouyinID)];
    self->_inlineUrgeGlass = r53;
    r54 = [self->_inlineUrgeGlass setInteractiveGlass:1];
    r55 = [UIButton buttonWithType:1];
    self->_inlineUrgeButton = r55;
    r56 = [UIFont systemFontOfSize:1 weight:@selector(tapDouyinID)];
    r57 = [self->_inlineUrgeButton titleLabel];
    r58 = [(id)r57 setFont:r56];
    r59 = [UIImageSymbolConfiguration configurationWithPointSize:r56 weight:@selector(tapDouyinID)];
    r60 = [UIImage systemImageNamed:@"sparkles" withConfiguration:r59];
    r61 = [self->_inlineUrgeButton setImage:r60 forState:0];
    r62 = [self->_inlineUrgeButton setTitle:@" 求更新" forState:0];
    r63 = [self->_inlineUrgeButton addTarget:self action:@selector(tapUrge) forControlEvents:64];
    r64 = [self->_inlineUrgeGlass contentView];
    r65 = [(id)r64 addSubview:self->_inlineUrgeButton];
    r66 = [self->_inlineUrgeGlass setHidden:1];
    r67 = [self addSubview:self->_inlineUrgeGlass];
    r68 = [[TKKSUserDetailBioView alloc] initWithFrame:CGRectMake(10.5, 0.85, 0.55, 1)];
    self->_bioView = r68;
    *&local_0x58 = /* weak */ self;
    r69 = [self->_bioView setOpenMention:&local_0x30];
    r70 = [self addSubview:self->_bioView];
    r71 = [[UIView alloc] init];
    self->_tagsContainerView = r71;
    r72 = [UIColor clearColor];
    r73 = [self->_tagsContainerView setBackgroundColor:r72];
    r74 = [self addSubview:self->_tagsContainerView];
    r75 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_tagsContainerView tintAlpha:@selector(tapUrge)];
    self->_statsGlassBar = r75;
    r76 = [self addSubview:self->_statsGlassBar];
    r77 = [[TKKSOrbitalRimGlowView alloc] initWithCornerRadius:self->_statsGlassBar];
    self->_statsOrbitalGlowView = r77;
    r78 = [self->_statsOrbitalGlowView setThemeZone:5];
    r79 = [self addSubview:self->_statsOrbitalGlowView];
    r80 = [[UIView alloc] init];
    self->_statsInnerStrip = r80;
    r81 = [self->_statsInnerStrip layer];
    r82 = [(id)r81 setCornerRadius:15];
    r83 = [self->_statsInnerStrip layer];
    r84 = [(id)r83 setCornerCurve:(*kCACornerCurveContinuous)];
    r85 = [self->_statsInnerStrip layer];
    r86 = [(id)r85 setBorderWidth:0.75];
    r87 = [self->_statsInnerStrip setHidden:1];
    r88 = [self addSubview:self->_statsInnerStrip];
    r89 = [NSMutableArray array];
    r90 = [NSMutableArray array];
    r91 = [NSMutableArray array];
    r92 = [NSMutableArray array];

label_0x1833c4: ;
    if (0 == 3) goto label_0x1834d4;
    r93 = [[UIControl alloc] init];
    r94 = [(id)r93 setTag:0];
    r95 = [(id)r93 addTarget:self action:@selector(tapStat:) forControlEvents:64];
    r96 = [[UILabel alloc] init];
    r97 = [UIFont systemFontOfSize:self weight:@selector(tapStat:)];
    r98 = [(id)r96 setFont:r97];
    r99 = [(id)r96 setTextAlignment:1];
    r100 = [(id)r96 setText:@"0"];
    r101 = [(id)r96 setUserInteractionEnabled:0];
    r102 = [(id)r93 addSubview:r96];
    r103 = [[UILabel alloc] init];
    r104 = [UIFont systemFontOfSize:r96 weight:@selector(tapStat:)];
    r105 = [(id)r103 setFont:r104];
    r106 = [(id)r103 setTextAlignment:1];
    r107 = [@[@"获赞", @"关注", @"粉丝"] objectAtIndexedSubscript:0];
    r108 = [(id)r103 setText:r107];
    r109 = [(id)r103 setUserInteractionEnabled:0];
    r110 = [(id)r93 addSubview:r103];
    r111 = [self addSubview:r93];
    r112 = [(id)r89 addObject:r93];
    r113 = [(id)r90 addObject:r96];
    r114 = [(id)r91 addObject:r103];
    if (0 == 2) goto label_0x1834c0;
    r115 = [[UIView alloc] init];
    r116 = [(id)r115 setUserInteractionEnabled:0];
    r117 = [self addSubview:r115];
    r118 = [(id)r92 addObject:r115];
    goto label_0x1833c4;

label_0x1834d4: ;
    self->_statControls = r89;
    self->_statNumLabels = r90;
    self->_statTitleLabels = r91;
    self->_statDividers = r92;
    r119 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_cinemaActionDock = r119;
    r120 = [self->_cinemaActionDock setHidden:1];
    r121 = [self addSubview:self->_cinemaActionDock];
    r122 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_cinemaActionDock tintAlpha:v3];
    self->_followGlass = r122;
    r123 = [self->_followGlass setInteractiveGlass:1];
    r124 = [UIButton buttonWithType:1];
    self->_followButton = r124;
    r125 = [UIFont systemFontOfSize:1 weight:v3];
    r126 = [self->_followButton titleLabel];
    r127 = [(id)r126 setFont:r125];
    r128 = [self->_followButton addTarget:self action:@selector(tapFollow) forControlEvents:64];
    r129 = [self->_followGlass contentView];
    r130 = [(id)r129 addSubview:self->_followButton];
    r131 = [self addSubview:self->_followGlass];
    r132 = [UIImageSymbolConfiguration configurationWithPointSize:r56 weight:@selector(tapFollow)];
    r133 = [[TKKSGlassCardView alloc] initWithCornerRadius:r56 tintAlpha:@selector(tapFollow)];
    self->_messageGlass = r133;
    r134 = [self->_messageGlass setInteractiveGlass:1];
    r135 = [UIButton buttonWithType:1];
    self->_messageButton = r135;
    r136 = [UIImage systemImageNamed:@"paperplane.fill" withConfiguration:r132];
    r137 = [self->_messageButton setImage:r136 forState:0];
    r138 = [self->_messageButton addTarget:self action:@selector(tapMessage) forControlEvents:64];
    r139 = [self->_messageGlass contentView];
    r140 = [(id)r139 addSubview:self->_messageButton];
    r141 = [self addSubview:self->_messageGlass];
    r142 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_messageGlass tintAlpha:@selector(tapMessage)];
    self->_auxGlass = r142;
    r143 = [self->_auxGlass setInteractiveGlass:1];
    r144 = [UIButton buttonWithType:1];
    self->_auxButton = r144;
    r145 = [UIImage systemImageNamed:@"chevron.down" withConfiguration:r132];
    r146 = [self->_auxButton setImage:r145 forState:0];
    r147 = [self->_auxButton addTarget:self action:@selector(tapAux) forControlEvents:64];
    r148 = [self->_auxGlass contentView];
    r149 = [(id)r148 addSubview:self->_auxButton];
    r150 = [self addSubview:self->_auxGlass];
    r151 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_auxGlass tintAlpha:@selector(tapAux)];
    self->_extensionGlass = r151;
    r152 = [self->_extensionGlass setInteractiveGlass:1];
    r153 = [self->_extensionGlass setClipsToBounds:0];
    r154 = [self->_extensionGlass setHidden:1];
    r155 = [UIButton buttonWithType:1];
    self->_extensionButton = r155;
    r156 = [UIImage systemImageNamed:@"bag" withConfiguration:r132];
    r157 = [self->_extensionButton setImage:r156 forState:0];
    r158 = [self->_extensionButton addTarget:self action:@selector(tapExtension) forControlEvents:64];
    r159 = [self->_extensionGlass contentView];
    r160 = [(id)r159 addSubview:self->_extensionButton];
    r161 = [self addSubview:self->_extensionGlass];
    r162 = [self applyThemeAndTypography];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x18387c;
    return;

label_0x18387c: ;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;
    goto label_0x1838a8;

label_0x1838a8: ;
    goto label_0x1838bc;
    r163 = __Unwind_Resume(&local_0x58);

label_0x1834c0: ;
label_0x1838bc: ;
    return;
}

// [0x1838c0..0x1838f8]
- (void)setDetailStyle:(NSInteger)detailStyle {
    DYVal r1;
    DYVal v0, v2, v8;
    if (self->_detailStyle != detailStyle) goto label_0x1838d8;
    return;

label_0x1838d8: ;
    v0[v8] = v2;
    r1 = [(id)v0 applyThemeAndTypography];
    [(id)v0 setNeedsLayout];
    return;
}

// [0x1838f8..0x183974]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self overrideUserInterfaceStyle];
    if (r1 == ((lightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x183928;
    r2 = [self setOverrideUserInterfaceStyle:((lightBackdrop != 0) ? 1 : (1 + 1))];

label_0x183928: ;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x18395c;
    if (r1 != ((lightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x18395c;
    if (!self->_lastContentSignature) goto label_0x18395c;
    return;

label_0x18395c: ;
    self[v8] = lightBackdrop;
    [self applyThemeAndTypography];
    return;
}

// [0x183974..0x1839d8]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self->_bentoCard refreshGlassAppearance];
    r2 = [self->_statsGlassBar refreshGlassAppearance];
    r3 = [self->_inlineUrgeGlass refreshGlassAppearance];
    r4 = [self->_cinemaActionDock refreshGlassAppearance];
    r5 = [self->_followGlass refreshGlassAppearance];
    r6 = [self->_messageGlass refreshGlassAppearance];
    r7 = [self->_auxGlass refreshGlassAppearance];
    r8 = [self->_extensionGlass refreshGlassAppearance];
    [self applyThemeAndTypography];
    return;
}

// [0x1839d8..0x1842d0]
- (void)applySnapshot:(id)applySnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal local_0x140;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    if (!applySnapshot) goto label_0x1842b4;
    r1 = [self->_snapshot signatureLinks];
    r2 = [applySnapshot signatureLinks];
    r3 = [(id)r1 isEqualToDictionary:r2];
    self->_snapshot = applySnapshot;
    r4 = [NSMutableString string];
    r5 = [applySnapshot extensionItems];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x183b24;

label_0x183ab0: ;

label_0x183ab4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x183ac4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x183ac4: ;
    r8 = [v8[0] title];
    r9 = [v8[0] subtitle];
    r10 = [(id)r4 appendFormat:@"%@:%@;"];
    if ((0 + 1) < r6) goto label_0x183ab4;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (r11) goto label_0x183ab0;
    r12 = [(id)r8 userID];
    r13 = [(id)r8 nickname];
    r14 = [(id)r8 douyinID];
    r15 = [(id)r8 signature];
    r16 = [(id)r8 hasStory];
    r17 = [(id)r8 tags];
    r18 = [(id)r17 componentsJoinedByString:@","];
    r19 = [(id)r8 praiseText];
    r20 = [(id)r8 followingText];
    r21 = [(id)r8 followerText];
    r22 = [(id)r8 followStatus];
    r23 = [(id)r8 followerStatus];
    r24 = [(id)r8 followButtonTitle];
    r25 = [(id)r8 canShowUrgeButton];
    r26 = [(id)r8 canShowMessageButton];
    r27 = [(id)r8 canShowRecommendButton];
    r28 = [NSString stringWithFormat:@"%ld|%@|%@|%@|%@|%d|%@|%@|%@|%@|%ld|%ld|%@|%d|%d|%d|%@"];
    r29 = [(id)r8 userID];
    r30 = [((r29 == 0) ? @"" : r29) length];
    if (!r30) goto label_0x183d54;
    r31 = [self->_appliedUserID length];
    if (!r31) goto label_0x183d60;
    r32 = [self->_appliedUserID isEqualToString:((r29 == 0) ? @"" : r29)];
    goto label_0x183d64;

label_0x183d54: ;
    goto label_0x183d64;

label_0x183d60: ;
    r33 = [((r29 == 0) ? @"" : r29) length];
    if (!r33) goto label_0x183d80;
    r34 = [((r29 == 0) ? @"" : r29) copy];
    self->_appliedUserID = r34;

label_0x183d80: ;
    if (!0) goto label_0x183da8;
    self->_appliedAvatarURL = 0;
    r35 = [self->_avatarImageView setImage:0];

label_0x183da8: ;
    r36 = [(id)r8 avatarURL];
    r37 = [(id)r8 avatarImage];
    if (!r37) goto label_0x183dfc;
    goto label_0x183e1c;

label_0x183dfc: ;
    r38 = [v8[0x80] softAvatarPlaceholderOfSize:v2];
    r39 = [(id)r8 avatarImage];
    if (!r39) goto label_0x183eac;
    r40 = [self->_avatarImageView image];
    if (!((r40 == 0) & 1)) goto label_0x183e74;
    goto label_0x183e8c;

label_0x183e74: ;
    r41 = [self->_appliedAvatarURL length];
    if (r41) goto label_0x183eac;

label_0x183e8c: ;
    r42 = [applySnapshot avatarImage];
    r43 = [self->_avatarImageView setImage:r42];

label_0x183eac: ;
    r44 = [self->_appliedAvatarURL isEqualToString:((r36 == 0) ? @"" : r36)];
    if (!r44) goto label_0x183edc;
    r45 = [self->_avatarImageView image];
    if (r45) goto label_0x183f2c;
    r46 = [((r36 == 0) ? @"" : r36) copy];
    self->_appliedAvatarURL = r46;
    r47 = [v8[0x80] shared];
    r48 = [((r36 == 0) ? @"" : r36) length];
    r49 = [(id)r47 loadURL:((r48 == 0) ? 0 : ((r36 == 0) ? @"" : r36)) placeholder:r38 title:@"" intoImageView:self->_avatarImageView];

label_0x183f2c: ;
    if (!r3) goto label_0x183f50;
    r50 = [self->_lastContentSignature isEqualToString:r28];
    if ((r50 & 1)) goto label_0x1842a0;

label_0x183f50: ;
    self->_lastContentSignature = r28;
    r51 = [applySnapshot nickname];
    r52 = [(id)r51 length];
    if (!r52) goto label_0x183f98;
    r53 = [applySnapshot nickname];
    goto label_0x183fa0;

label_0x183f98: ;

label_0x183fa0: ;
    r54 = [self->_nicknameLabel setText:@"抖音用户"];
    if (!r52) goto label_0x183fb8;
    if (self->_detailStyle != 3) goto label_0x184044;
    r55 = [applySnapshot tags];
    r56 = [(id)r55 firstObject];
    r57 = [applySnapshot douyinID];
    r58 = [(id)r57 length];
    if (!r58) goto label_0x1840b8;
    r59 = [applySnapshot douyinID];
    r60 = [NSString stringWithFormat:@"@%@"];
    goto label_0x1840c0;

label_0x184044: ;
    r61 = [(id)v0 douyinID];
    r62 = [(id)r61 length];
    if (!r62) goto label_0x184100;
    r63 = [applySnapshot douyinID];
    r64 = [NSString stringWithFormat:@"抖音号：%@ ❐"];
    r65 = [self->_douyinIDButton setTitle:r64 forState:0];
    goto label_0x184104;

label_0x1840b8: ;
    r66 = [(id)r63 length];
    if (!r66) goto label_0x18410c;
    r67 = [@"" length];
    if (!r67) goto label_0x184114;
    r68 = [NSString stringWithFormat:@"%@ · %@"];
    goto label_0x184118;

label_0x184104: ;
    r69 = [(id)v0 setHidden:v2];
    goto label_0x184150;

label_0x18410c: ;
    goto label_0x184128;

label_0x184114: ;
    if (!r67) goto label_0x184128;

label_0x184128: ;
    r70 = [self->_douyinIDButton setTitle:r63 forState:0];
    r71 = [(id)r63 length];
    r72 = [self->_douyinIDButton setHidden:(r71 == 0)];

label_0x184150: ;
    r73 = [applySnapshot praiseText];
    r74 = [(id)r73 length];
    if (!r74) goto label_0x184184;
    r75 = [applySnapshot praiseText];
    goto label_0x18418c;

label_0x184184: ;

label_0x18418c: ;
    r76 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r77 = [(id)r76 setText:@"0"];
    if (!r74) goto label_0x1841b8;
    r78 = [applySnapshot followingText];
    r79 = [(id)r78 length];
    if (!r79) goto label_0x1841f0;
    r80 = [applySnapshot followingText];
    goto label_0x1841f8;

label_0x1841f0: ;

label_0x1841f8: ;
    r81 = [self->_statNumLabels objectAtIndexedSubscript:1];
    r82 = [(id)r81 setText:@"0"];
    if (!r79) goto label_0x18421c;
    r83 = [applySnapshot followerText];
    r84 = [(id)r83 length];
    if (!r84) goto label_0x184254;
    r85 = [applySnapshot followerText];
    goto label_0x18425c;

label_0x184254: ;

label_0x18425c: ;
    r86 = [self->_statNumLabels objectAtIndexedSubscript:2];
    r87 = [(id)r86 setText:@"0"];
    if (!r84) goto label_0x184280;
    r88 = [self rebuildTagLabels];
    r89 = [self applyThemeAndTypography];
    r90 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x1842cc;
    return;

label_0x1842cc: ;

label_0x183b24: ;
label_0x183d64: ;
label_0x183e1c: ;
label_0x183edc: ;
label_0x183fb8: ;
label_0x1840c0: ;
label_0x184100: ;
label_0x184118: ;
label_0x1841b8: ;
label_0x18421c: ;
label_0x184280: ;
label_0x1842a0: ;
label_0x1842b4: ;
    return;
}

// [0x1842d0..0x184438]
- (void)rebuildTagLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v3, v8;
    r1 = [self->_tagLabels countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x184334;

label_0x184308: ;
    if ((*v8) == 0) goto label_0x184318;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self->_tagLabels);
    r3 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r1) goto label_0x18430c;
    r4 = [self->_tagLabels countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r4) goto label_0x184308;
    r5 = [self->_tagLabels removeAllObjects];
    r6 = [self->_snapshot tags];
    r7 = [(id)r6 count];

label_0x184384: ;
    if (((r7 < 6) ? r7 : 6) == 0) goto label_0x184424;
    r8 = [self->_snapshot tags];
    r9 = [(id)r8 objectAtIndexedSubscript:0];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x184418;
    r11 = [[UILabel alloc] init];
    r12 = [(id)r11 setText:r9];
    r13 = [UIFont systemFontOfSize:r9 weight:v3];
    r14 = [(id)r11 setFont:r13];
    r15 = [(id)r11 setTextAlignment:1];
    r16 = [(id)r11 setClipsToBounds:1];
    r17 = [(id)r11 layer];
    r18 = [(id)r17 setBorderWidth:10.5];
    r19 = [self->_tagsContainerView addSubview:r11];
    r20 = [self->_tagLabels addObject:r11];
    goto label_0x184384;
    if ((*stack_chk_guard) != 0) goto label_0x184434;
    return;

label_0x184434: ;

label_0x18430c: ;
label_0x184318: ;
label_0x184334: ;
label_0x184418: ;
label_0x184424: ;
    return;
}

// [0x184438..0x184470]
- (void)setSyncedProfileMode:(NSInteger)syncedProfileMode {
    DYVal r1;
    DYVal v0, v2, v8;
    if (self->_syncedProfileMode != syncedProfileMode) goto label_0x184450;
    return;

label_0x184450: ;
    v0[v8] = v2;
    r1 = [(id)v0 applyThemeAndTypography];
    [(id)v0 setNeedsLayout];
    return;
}

// [0x184470..0x18449c]
- (BOOL)usesExtendedSyncedLayout {
    if (!self->_detailStyle) goto label_0x184498;
    return (self->_syncedProfileMode > 1);
    return 0;

label_0x184498: ;
    return (BOOL)DYVal();
}

// [0x18449c..0x1852a0]
- (void)ensureSyncDecorViews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v2, v3, v4, v5;
    double d0 = 0.0, d2 = 0.0;
    if (self->_syncBackDeck2) goto label_0x1844f0;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_syncBackDeck2 = r1;
    r2 = [self->_syncBackDeck2 setUserInteractionEnabled:0];
    r3 = [self->_syncBackDeck2 setHidden:1];
    r4 = [self insertSubview:self->_syncBackDeck2 atIndex:0];

label_0x1844f0: ;
    if (self->_syncBackDeck1) goto label_0x184528;
    r5 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_syncBackDeck1 = r5;
    r6 = [self->_syncBackDeck1 setUserInteractionEnabled:0];
    r7 = [self->_syncBackDeck1 setHidden:1];
    r8 = [self insertSubview:self->_syncBackDeck1 atIndex:1];

label_0x184528: ;
    if (self->_syncSecondTier) goto label_0x18455c;
    r9 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_syncSecondTier = r9;
    r10 = [self->_syncSecondTier setUserInteractionEnabled:0];
    r11 = [self->_syncSecondTier setHidden:1];
    r12 = [self insertSubview:self->_syncSecondTier atIndex:2];

label_0x18455c: ;
    if (self->_syncPolaroidMat) goto label_0x184658;
    r13 = [[UIView alloc] init];
    self->_syncPolaroidMat = r13;
    r14 = [self->_syncPolaroidMat setUserInteractionEnabled:0];
    r15 = [UIColor colorWithWhite:0 alpha:v3];
    r16 = [self->_syncPolaroidMat setBackgroundColor:r15];
    r17 = [self->_syncPolaroidMat layer];
    r18 = [(id)r17 setCornerRadius:10];
    r19 = [UIColor blackColor];
    r20 = [(id)r19 CGColor];
    r21 = [self->_syncPolaroidMat layer];
    r22 = [(id)r21 setShadowColor:r20];
    r23 = [self->_syncPolaroidMat layer];
    r24 = [(id)r23 setShadowOpacity:r20];
    r25 = [self->_syncPolaroidMat layer];
    r26 = [(id)r25 setShadowRadius:r20];
    r27 = [self->_syncPolaroidMat layer];
    r28 = [(id)r27 setShadowOffset:r20];
    r29 = [self->_syncPolaroidMat setHidden:1];
    r30 = [self insertSubview:self->_syncPolaroidMat belowSubview:self->_avatarControl];

label_0x184658: ;
    if (self->_syncVinylDisc) goto label_0x1847c0;
    r31 = [[UIView alloc] init];
    self->_syncVinylDisc = r31;
    r32 = [self->_syncVinylDisc setUserInteractionEnabled:0];
    r33 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r34 = [self->_syncVinylDisc setBackgroundColor:r33];
    r35 = [self->_syncVinylDisc layer];
    r36 = [(id)r35 setBorderWidth:2];
    r37 = [UIColor colorWithWhite:r33 alpha:v3];
    r38 = [(id)r37 CGColor];
    r39 = [self->_syncVinylDisc layer];
    r40 = [(id)r39 setBorderColor:r38];
    r41 = [self->_syncVinylDisc setHidden:1];
    r42 = [[UIView alloc] init];
    self->_syncVinylCenter = r42;
    r43 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r44 = [self->_syncVinylCenter setBackgroundColor:r43];
    r45 = [self->_syncVinylCenter layer];
    r46 = [(id)r45 setBorderWidth:2];
    r47 = [UIColor colorWithWhite:r43 alpha:v3];
    r48 = [(id)r47 CGColor];
    r49 = [self->_syncVinylCenter layer];
    r50 = [(id)r49 setBorderColor:r48];
    r51 = [self->_syncVinylDisc addSubview:self->_syncVinylCenter];
    r52 = [self insertSubview:self->_syncVinylDisc belowSubview:self->_avatarControl];

label_0x1847c0: ;
    if (self->_syncStampLabel) goto label_0x184808;
    r53 = [[UILabel alloc] init];
    self->_syncStampLabel = r53;
    r54 = [UIFont monospacedSystemFontOfSize:v2 weight:v3];
    r55 = [self->_syncStampLabel setFont:r54];
    r56 = [self->_syncStampLabel setHidden:1];
    r57 = [self addSubview:self->_syncStampLabel];

label_0x184808: ;
    if (self->_syncDashLayer) goto label_0x184880;
    r58 = CAShapeLayer.layer;
    self->_syncDashLayer = r58;
    r59 = [UIColor clearColor];
    r60 = [(id)r59 CGColor];
    r61 = [self->_syncDashLayer setFillColor:r60];
    r62 = [self->_syncDashLayer setLineWidth:r60];
    r63 = [self->_syncDashLayer setLineDashPattern:@[0x800f40, 0x800f40]];
    r64 = [self->_syncDashLayer setHidden:1];
    r65 = [self layer];
    r66 = [(id)r65 addSublayer:self->_syncDashLayer];

label_0x184880: ;
    if (self->_syncBarcodeView) goto label_0x184944;
    r67 = [[UIView alloc] init];
    self->_syncBarcodeView = r67;
    r68 = [self->_syncBarcodeView setUserInteractionEnabled:0];
    r69 = [self->_syncBarcodeView setHidden:1];

label_0x1848c8: ;
    if (0 == 28) goto label_0x184934;
    r70 = [[UIView alloc] initWithFrame:CGRectMake(d0, 0.0, d2, 13)];
    r71 = [UIColor colorWithWhite:v2 alpha:v3];
    r72 = [(id)r70 setBackgroundColor:r71];
    r73 = [self->_syncBarcodeView addSubview:r70];
    goto label_0x1848c8;
    r74 = [self addSubview:self->_syncBarcodeView];

label_0x184944: ;
    if (self->_syncSpineLabel) goto label_0x184990;
    r75 = [[UILabel alloc] init];
    self->_syncSpineLabel = r75;
    r76 = [self->_syncSpineLabel setNumberOfLines:0];
    r77 = [self->_syncSpineLabel setTextAlignment:1];
    r78 = [UIFont systemFontOfSize:1 weight:v3];
    r79 = [self->_syncSpineLabel setFont:r78];
    r80 = [self->_syncSpineLabel setHidden:1];
    r81 = [self addSubview:self->_syncSpineLabel];

label_0x184990: ;
    if (self->_syncHairline) goto label_0x1849b4;
    r82 = [[UIView alloc] init];
    self->_syncHairline = r82;
    r83 = [self->_syncHairline setUserInteractionEnabled:0];
    r84 = [self->_syncHairline setHidden:1];
    r85 = [self addSubview:self->_syncHairline];

label_0x1849b4: ;
    if (self->_syncFilmTop) goto label_0x184ab8;
    r86 = [[UIView alloc] init];
    self->_syncFilmTop = r86;
    r87 = [self->_syncFilmTop setUserInteractionEnabled:0];
    r88 = [self->_syncFilmTop setHidden:1];
    r89 = [[UIView alloc] init];
    self->_syncFilmBottom = r89;
    r90 = [self->_syncFilmBottom setUserInteractionEnabled:0];
    r91 = [self->_syncFilmBottom setHidden:1];

label_0x1849fc: ;
    if (0 == 14) goto label_0x184aa8;
    r92 = [[UIView alloc] initWithFrame:CGRectMake(d0, 0.0, 10, 5.5)];
    r93 = [(id)r92 layer];
    r94 = [(id)r93 setCornerRadius:2];
    r95 = [UIColor colorWithWhite:v2 alpha:v3];
    r96 = [(id)r92 setBackgroundColor:r95];
    r97 = [self->_syncFilmTop addSubview:r92];
    r98 = [[UIView alloc] initWithFrame:CGRectMake(1, 0.0, 10, 5.5)];
    r99 = [(id)r98 layer];
    r100 = [(id)r99 setCornerRadius:2];
    r101 = [UIColor colorWithWhite:r92 alpha:v3];
    r102 = [(id)r98 setBackgroundColor:r101];
    r103 = [self->_syncFilmBottom addSubview:r98];
    goto label_0x1849fc;
    r104 = [self addSubview:self->_syncFilmTop];
    r105 = [self addSubview:self->_syncFilmBottom];

label_0x184ab8: ;
    if (self->_syncHudTop) goto label_0x184b08;
    r106 = [[UILabel alloc] init];
    self->_syncHudTop = r106;
    r107 = [UIFont monospacedSystemFontOfSize:v2 weight:v3];
    r108 = [self->_syncHudTop setFont:r107];
    r109 = [self->_syncHudTop setText:@"● REC · AF-C        F/1.4 · 1/250s · ISO 100"];
    r110 = [self->_syncHudTop setHidden:1];
    r111 = [self addSubview:self->_syncHudTop];

label_0x184b08: ;
    if (self->_syncHudRuler) goto label_0x184b5c;
    r112 = [[UILabel alloc] init];
    self->_syncHudRuler = r112;
    r113 = [UIFont monospacedSystemFontOfSize:v2 weight:v3];
    r114 = [self->_syncHudRuler setFont:r113];
    r115 = [self->_syncHudRuler setTextAlignment:1];
    r116 = [self->_syncHudRuler setText:@"-2  ·  ·  -1  ·  ·  0  ·  ·  +1  ·  ·  +2"];
    r117 = [self->_syncHudRuler setHidden:1];
    r118 = [self addSubview:self->_syncHudRuler];

label_0x184b5c: ;
    if (self->_syncLeicaBrackets) goto label_0x184c04;
    r119 = CAShapeLayer.layer;
    self->_syncLeicaBrackets = r119;
    r120 = [UIColor clearColor];
    r121 = [(id)r120 CGColor];
    r122 = [self->_syncLeicaBrackets setFillColor:r121];
    r123 = [UIColor colorWithRed:r121 green:v3 blue:v4 alpha:v5];
    r124 = [(id)r123 CGColor];
    r125 = [self->_syncLeicaBrackets setStrokeColor:r124];
    r126 = [self->_syncLeicaBrackets setLineWidth:r124];
    r127 = [self->_syncLeicaBrackets setHidden:1];
    r128 = [self layer];
    r129 = [(id)r128 addSublayer:self->_syncLeicaBrackets];

label_0x184c04: ;
    if (self->_syncGalleryPillar) goto label_0x184db8;
    r130 = [[UIView alloc] init];
    self->_syncGalleryPillar = r130;
    r131 = [self->_syncGalleryPillar setUserInteractionEnabled:0];
    r132 = [self->_syncGalleryPillar layer];
    r133 = [(id)r132 setCornerRadius:24];
    r134 = [self->_syncGalleryPillar layer];
    r135 = [(id)r134 setCornerCurve:(*kCACornerCurveContinuous)];
    r136 = [self->_syncGalleryPillar setClipsToBounds:1];
    r137 = [self->_syncGalleryPillar setHidden:1];
    r138 = CAGradientLayer.layer;
    self->_syncGalleryGrad = r138;
    r139 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r140 = [(id)r139 CGColor];
    r141 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r142 = [(id)r141 CGColor];
    r143 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r144 = [(id)r143 CGColor];
    r145 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r146 = [self->_syncGalleryGrad setColors:r145];
    r147 = [self->_syncGalleryGrad setStartPoint:r145];
    r148 = [self->_syncGalleryGrad setEndPoint:r145];
    r149 = [self->_syncGalleryPillar layer];
    r150 = [(id)r149 addSublayer:self->_syncGalleryGrad];
    r151 = [self insertSubview:self->_syncGalleryPillar belowSubview:self->_avatarControl];

label_0x184db8: ;
    if (self->_syncSongSeal) goto label_0x184eb0;
    r152 = [[UILabel alloc] init];
    self->_syncSongSeal = r152;
    r153 = [self->_syncSongSeal setText:@"印"];
    r154 = [self->_syncSongSeal setTextAlignment:1];
    r155 = [UIColor whiteColor];
    r156 = [self->_syncSongSeal setTextColor:r155];
    r157 = [UIColor colorWithRed:r155 green:v3 blue:v4 alpha:v5];
    r158 = [self->_syncSongSeal setBackgroundColor:r157];
    r159 = [UIFont fontWithName:@"STSongti-SC-Bold" size:v3];
    if (r159) goto label_0x184e78;
    r160 = [UIFont systemFontOfSize:@"STSongti-SC-Bold" weight:v3];
    r161 = [self->_syncSongSeal setFont:r160];
    if (r159) goto label_0x184e84;
    r162 = [self->_syncSongSeal layer];
    r163 = [(id)r162 setCornerRadius:5];
    r164 = [self->_syncSongSeal setClipsToBounds:1];
    r165 = [self->_syncSongSeal setHidden:1];
    r166 = [self addSubview:self->_syncSongSeal];

label_0x184eb0: ;
    if (self->_syncSongBar) goto label_0x184f28;
    r167 = [[UIView alloc] init];
    self->_syncSongBar = r167;
    r168 = [self->_syncSongBar setUserInteractionEnabled:0];
    r169 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r170 = [self->_syncSongBar setBackgroundColor:r169];
    r171 = [self->_syncSongBar layer];
    r172 = [(id)r171 setCornerRadius:1];
    r173 = [self->_syncSongBar setHidden:1];
    r174 = [self addSubview:self->_syncSongBar];

label_0x184f28: ;
    if (self->_syncDarkIsland) goto label_0x184fe8;
    r175 = [[UIView alloc] init];
    self->_syncDarkIsland = r175;
    r176 = [self->_syncDarkIsland setUserInteractionEnabled:0];
    r177 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r178 = [self->_syncDarkIsland setBackgroundColor:r177];
    r179 = [self->_syncDarkIsland layer];
    r180 = [(id)r179 setBorderWidth:1];
    r181 = [UIColor colorWithWhite:r177 alpha:v3];
    r182 = [(id)r181 CGColor];
    r183 = [self->_syncDarkIsland layer];
    r184 = [(id)r183 setBorderColor:r182];
    r185 = [self->_syncDarkIsland setHidden:1];
    r186 = [self insertSubview:self->_syncDarkIsland belowSubview:self->_avatarControl];

label_0x184fe8: ;
    if (self->_syncPolaroidBack) goto label_0x185050;
    r187 = [[UIView alloc] init];
    self->_syncPolaroidBack = r187;
    r188 = [self->_syncPolaroidBack setUserInteractionEnabled:0];
    r189 = [UIColor colorWithWhite:0 alpha:v3];
    r190 = [self->_syncPolaroidBack setBackgroundColor:r189];
    r191 = [self->_syncPolaroidBack layer];
    r192 = [(id)r191 setCornerRadius:9];
    r193 = [self->_syncPolaroidBack setHidden:1];
    r194 = [self insertSubview:self->_syncPolaroidBack belowSubview:self->_syncPolaroidMat];

label_0x185050: ;
    if (self->_syncBadgePill) goto label_0x185134;
    r195 = [[UILabel alloc] init];
    self->_syncBadgePill = r195;
    r196 = [self->_syncBadgePill setText:@"✿ 拾光手账"];
    r197 = [self->_syncBadgePill setTextAlignment:1];
    r198 = [UIFont systemFontOfSize:1 weight:v3];
    r199 = [self->_syncBadgePill setFont:r198];
    r200 = [UIColor colorWithRed:r198 green:v3 blue:v4 alpha:v5];
    r201 = [self->_syncBadgePill setTextColor:r200];
    r202 = [UIColor colorWithRed:r200 green:v3 blue:v4 alpha:v5];
    r203 = [self->_syncBadgePill setBackgroundColor:r202];
    r204 = [self->_syncBadgePill layer];
    r205 = [(id)r204 setCornerRadius:9.5];
    r206 = [self->_syncBadgePill setClipsToBounds:1];
    r207 = [self->_syncBadgePill setHidden:1];
    r208 = [self addSubview:self->_syncBadgePill];

label_0x185134: ;
    if (self->_syncAuroraHalo) goto label_0x18528c;
    r209 = [[UIView alloc] init];
    self->_syncAuroraHalo = r209;
    r210 = [self->_syncAuroraHalo setUserInteractionEnabled:0];
    r211 = [self->_syncAuroraHalo setClipsToBounds:1];
    r212 = [self->_syncAuroraHalo setHidden:1];
    r213 = CAGradientLayer.layer;
    self->_syncAuroraGrad = r213;
    r214 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r215 = [(id)r214 CGColor];
    r216 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r217 = [(id)r216 CGColor];
    r218 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r219 = [(id)r218 CGColor];
    r220 = [NSArray arrayWithObjects:&local_0x8 count:3];
    r221 = [self->_syncAuroraGrad setColors:r220];
    r222 = [self->_syncAuroraGrad setStartPoint:r220];
    r223 = [self->_syncAuroraGrad setEndPoint:r220];
    r224 = [self->_syncAuroraHalo layer];
    r225 = [(id)r224 addSublayer:self->_syncAuroraGrad];
    r226 = [self insertSubview:self->_syncAuroraHalo belowSubview:self->_avatarControl];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x18529c;
    return;

label_0x18529c: ;

label_0x184934: ;
label_0x184aa8: ;
label_0x184e78: ;
label_0x184e84: ;
label_0x18528c: ;
    return;
}

// [0x1852a0..0x186c34]
- (void)applyThemeAndTypography {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286;
    DYVal local_0x110, local_0x150, local_0x1d0, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v10, v12, v2, v29, v3, v30, v4, v5, v8, v9;
    double d0 = 0.0;
    r1 = hook_or_fn_0x182320(self->_lightBackdrop, v30);
    r2 = hook_or_fn_0x18a860(self->_lightBackdrop, v30);
    r3 = hook_or_fn_0x18a8f0(self->_lightBackdrop, v30);
    r4 = [self usesExtendedSyncedLayout];
    if (!r4) goto label_0x185348;
    r5 = [TKKSProfileLayoutCatalog specForMode:self->_syncedProfileMode];
    r6 = [self ensureSyncDecorViews];
    goto label_0x18534c;

label_0x185348: ;

label_0x18534c: ;
    r7 = [self->_avatarControl setTransform:&local_0x110];
    r8 = [self->_bentoCard setTransform:&local_0x110];
    r9 = [self->_bentoCard layer];
    r10 = [(id)r9 setBorderWidth:0.0];
    if (!r4) goto label_0x1853b4;
    r11 = [0 showBackDeck];
    r12 = [self->_syncBackDeck1 setHidden:&local_0x110];
    r13 = [0 showBackDeck];
    goto label_0x1853bc;

label_0x1853b4: ;
    r14 = [self->_syncBackDeck1 setHidden:1];

label_0x1853bc: ;
    r15 = [self->_syncBackDeck2 setHidden:1];
    if (!r4) goto label_0x1853e0;
    r16 = [0 doubleTier];
    goto label_0x1853e4;

label_0x1853e0: ;

label_0x1853e4: ;
    r17 = [self->_syncSecondTier setHidden:v2];
    if (!r4) goto label_0x185424;
    r18 = [0 showPolaroidMat];
    r19 = [self->_syncPolaroidMat setHidden:v2];
    r20 = [0 showVinylDisc];
    goto label_0x185434;

label_0x185424: ;
    r21 = [self->_syncPolaroidMat setHidden:1];

label_0x185434: ;
    r22 = [self->_syncVinylDisc setHidden:1];
    if (!r4) goto label_0x185464;
    r23 = [0 topStamp];
    r24 = [(id)r23 length];
    goto label_0x185468;

label_0x185464: ;

label_0x185468: ;
    r25 = [self->_syncStampLabel setHidden:v2];
    if (!r4) goto label_0x1854d8;
    r26 = [0 topStamp];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x1854c8;
    r28 = [0 topStamp];
    r29 = [self->_syncStampLabel setText:r28];

label_0x1854c8: ;
    r30 = [0 showBarcode];
    goto label_0x1854dc;

label_0x1854d8: ;

label_0x1854dc: ;
    r31 = [self->_syncDashLayer setHidden:v2];
    if (!r4) goto label_0x185528;
    r32 = [0 showBarcode];
    r33 = [self->_syncBarcodeView setHidden:v2];
    r34 = [0 spineText];
    r35 = [(id)r34 length];
    goto label_0x185538;

label_0x185528: ;
    r36 = [self->_syncBarcodeView setHidden:1];

label_0x185538: ;
    r37 = [self->_syncSpineLabel setHidden:1];
    if (!r4) goto label_0x1855a4;
    r38 = [0 spineText];
    r39 = [(id)r38 length];
    if (!r39) goto label_0x185594;
    r40 = [0 spineText];
    r41 = [self->_syncSpineLabel setText:r40];

label_0x185594: ;
    r42 = [0 showHairline];
    goto label_0x1855a8;

label_0x1855a4: ;

label_0x1855a8: ;
    r43 = [self->_syncHairline setHidden:v2];
    if (!r4) goto label_0x1855e8;
    r44 = [0 showFilmHoles];
    r45 = [self->_syncFilmTop setHidden:v2];
    r46 = [0 showFilmHoles];
    goto label_0x1855f0;

label_0x1855e8: ;
    r47 = [self->_syncFilmTop setHidden:1];

label_0x1855f0: ;
    r48 = [self->_syncFilmBottom setHidden:1];
    if (!r4) goto label_0x185608;
    goto label_0x18560c;

label_0x185608: ;

label_0x18560c: ;
    r49 = [self->_syncHudTop setHidden:v2];
    if (!r4) goto label_0x185630;
    goto label_0x185634;

label_0x185630: ;

label_0x185634: ;
    r50 = [self->_syncHudRuler setHidden:v2];
    if (!r4) goto label_0x185678;
    r51 = [self->_syncLeicaBrackets setHidden:(self->_syncedProfileMode != 9)];
    goto label_0x185684;

label_0x185678: ;
    r52 = [self->_syncLeicaBrackets setHidden:1];

label_0x185684: ;
    r53 = [self->_syncGalleryPillar setHidden:1];
    if (!r4) goto label_0x1856b8;
    r54 = [self->_syncSongSeal setHidden:(self->_syncedProfileMode != 11)];
    goto label_0x1856c4;

label_0x1856b8: ;
    r55 = [self->_syncSongSeal setHidden:1];

label_0x1856c4: ;
    r56 = [self->_syncSongBar setHidden:1];
    if (!r4) goto label_0x1856f8;
    r57 = [self->_syncDarkIsland setHidden:(self->_syncedProfileMode != 12)];
    goto label_0x185704;

label_0x1856f8: ;
    r58 = [self->_syncDarkIsland setHidden:1];

label_0x185704: ;
    r59 = [self->_syncPolaroidBack setHidden:1];
    if (!r4) goto label_0x18573c;
    r60 = [self->_syncBadgePill setHidden:(self->_syncedProfileMode != 15)];
    goto label_0x185748;

label_0x18573c: ;
    r61 = [self->_syncBadgePill setHidden:1];

label_0x185748: ;
    r62 = [self->_syncAuroraHalo setHidden:1];
    r63 = [self->_syncHudTop setTextColor:r3];
    r64 = [self->_syncHudRuler setTextColor:r3];
    r65 = [self->_syncVinylDisc layer];
    r66 = [(id)r65 removeAnimationForKey:@"tkks_ud_vinyl"];
    if (!r4) goto label_0x18584c;
    r67 = [0 showVinylDisc];
    if (!r67) goto label_0x18583c;
    if (!self->_syncVinylDisc) goto label_0x18583c;
    r68 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r69 = [(id)r68 setFromValue:@(9007199261256542)];
    r70 = [(id)r68 setToValue:@(6.283185307179586)];
    r71 = [(id)r68 setDuration:@(6.283185307179586)];
    r72 = [(id)r68 setRepeatCount:@(6.283185307179586)];
    r73 = [(id)r68 setRemovedOnCompletion:0];
    r74 = [self->_syncVinylDisc layer];
    r75 = [(id)r74 addAnimation:r68 forKey:@"tkks_ud_vinyl"];

label_0x18583c: ;
    r76 = [0 frameless];
    goto label_0x185860;

label_0x18584c: ;

label_0x185860: ;
    r77 = [self->_bentoCard setHidden:v2];
    if (!r4) goto label_0x1858b0;
    r78 = [self->_bentoCard isHidden];
    if ((r78 & 1)) goto label_0x1859dc;
    r79 = [0 cardCornerRadius];
    r80 = [self->_bentoCard setCornerRadius:d0];
    if (self[v8] != 1) goto label_0x1858ec;
    r81 = [0 tintLight];
    goto label_0x1858f8;

label_0x1858b0: ;
    if (self->_detailStyle != 2) goto label_0x1858e0;
    r82 = [self->_bentoCard setCornerRadius:26];
    r83 = [self->_bentoCard setGlassTintColor:0];
    r84 = [self->_bentoCard refreshGlassAppearance];

label_0x1858e0: ;
    goto label_0x185ae0;

label_0x1858ec: ;
    r85 = [(id)v0 tintDark];

label_0x1858f8: ;
    r86 = [self->_bentoCard setGlassTintColor:v0];
    r87 = [self->_bentoCard refreshGlassAppearance];
    if (!(self[v8] & 1)) goto label_0x185934;
    r88 = [0 borderLight];
    goto label_0x185944;

label_0x185934: ;
    r89 = [0 borderDark];
    if (!r89) goto label_0x18599c;
    r90 = [0 borderWidth];
    if (d0 <= 0.0) goto label_0x185970;
    r91 = [0 borderWidth];

label_0x185970: ;
    r92 = [self->_bentoCard layer];
    r93 = [(id)r92 setBorderWidth:d0];
    r94 = [(id)r89 CGColor];
    goto label_0x1859b8;

label_0x18599c: ;
    r95 = [self->_bentoCard layer];
    r96 = [(id)r95 setBorderWidth:0.0];

label_0x1859b8: ;
    r97 = [self->_bentoCard layer];
    r98 = [(id)r97 setBorderColor:0];

label_0x1859dc: ;
    r99 = [self->_syncStampLabel setTextColor:r3];
    r100 = [self->_detailStyle setTextColor:r3];
    if (!(self->_syncStampLabel & 1)) goto label_0x185a2c;
    r101 = [UIColor colorWithRed:r3 green:v3 blue:v4 alpha:v5];
    goto label_0x185a44;

label_0x185a2c: ;
    r102 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r103 = [(id)r102 CGColor];
    r104 = [self->_syncDashLayer setStrokeColor:r103];
    r105 = [self->_syncHairline setBackgroundColor:r102];
    if (!self->_syncSecondTier) goto label_0x185acc;
    r106 = [self->_syncSecondTier isHidden];
    if ((r106 & 1)) goto label_0x185acc;
    if (self->_syncHairline != 1) goto label_0x185aa4;
    r107 = [0 tintLight];
    goto label_0x185ab0;

label_0x185aa4: ;
    r108 = [(id)v0 tintDark];

label_0x185ab0: ;
    r109 = [self->_syncSecondTier setGlassTintColor:v0];
    r110 = [self->_syncSecondTier refreshGlassAppearance];
    r111 = [0 archetype];

label_0x185ae0: ;
    r112 = [self->_statsGlassBar setHidden:v2];
    r113 = [TKKSConfig shared];
    if (!r4) goto label_0x185b1c;
    r114 = [0 showOrbitalGlow];
    if ((r114 & 1)) goto label_0x185b2c;

label_0x185b14: ;
    goto label_0x185b38;

label_0x185b1c: ;
    if (0->_detailStyle != 1) goto label_0x185b14;

label_0x185b2c: ;
    r115 = [(id)r113 profileStatsGlowEnabled];

label_0x185b38: ;
    r116 = [(id)r113 profileStatsGlowSpeed];
    r117 = [self->_statsOrbitalGlowView syncWithEnabled:r115 speed:self->_statsOrbitalGlowView lightBackdrop:v4];
    if (!r4) goto label_0x185b6c;
    r118 = [0 archetype];
    goto label_0x185b78;

label_0x185b6c: ;

label_0x185b78: ;
    r119 = [self->_statsInnerStrip setHidden:(self->_detailStyle != 2)];
    if (!(r4 & 1)) goto label_0x185b98;
    goto label_0x185ba8;

label_0x185b98: ;

label_0x185ba8: ;
    r120 = [self->_cinemaActionDock setHidden:v2];
    if ((r4 & 1)) goto label_0x185bec;
    if (self->_detailStyle != 3) goto label_0x185bec;
    r121 = [self->_snapshot canShowUrgeButton];
    goto label_0x185bf0;

label_0x185bec: ;

label_0x185bf0: ;
    r122 = [self->_inlineUrgeGlass setHidden:v2];
    r123 = [self->_snapshot hasStory];
    r124 = [self->_storyRingLayer setHidden:v2];
    r125 = [UIColor colorWithWhite:v2 alpha:v3];
    r126 = [(id)r125 CGColor];
    r127 = [self->_avatarImageView layer];
    r128 = [(id)r127 setBorderColor:r126];
    if (!r4) goto label_0x185ce4;
    if (self->_syncedProfileMode != 8) goto label_0x185d34;
    r129 = [UIFont systemFontOfSize:r126 weight:v3];
    goto label_0x185e34;

label_0x185ce4: ;
    if (0[@selector(smartInsertDeleteType)] == 2) goto label_0x185da0;
    if (0[@selector(smartInsertDeleteType)] != 3) goto label_0x185de0;
    r130 = [v12[0xc20] systemFontOfSize:v2 weight:v3];
    r131 = [self->_nicknameLabel setFont:r130];
    goto label_0x185dd4;

label_0x185d34: ;
    if (v10 != 11) goto label_0x185e14;
    r132 = [v12[0xc20] fontWithName:@"STSongti-SC-Bold" size:v3];
    if (r132) goto label_0x185d80;
    r133 = [v12[0xc20] systemFontOfSize:@"STSongti-SC-Bold" weight:v3];

label_0x185d80: ;
    r134 = [self[self[0x7f8]] setFont:r133];
    if (r132) goto label_0x185d98;

label_0x185d98: ;
    goto label_0x185e3c;

label_0x185da0: ;
    r135 = [(id)v0 systemFontOfSize:v2 weight:v3];
    r136 = [self[self[0x7f8]] setFont:r135];
    r137 = [self[self[0x7f8]] setTextAlignment:0];
    goto label_0x185e5c;

label_0x185de0: ;
    r138 = [(id)v0 systemFontOfSize:v2 weight:v3];
    r139 = [self[self[0x7f8]] setFont:r138];
    r140 = [self[self[0x7f8]] setTextAlignment:1];
    goto label_0x185e5c;

label_0x185e14: ;
    r141 = [v12[0xc20] systemFontOfSize:v2 weight:v3];

label_0x185e34: ;
    r142 = [self[self[0x7f8]] setFont:r141];
    r143 = [0 centeredText];
    r144 = [self[self[0x7f8]] setTextAlignment:r143];
    r145 = [0 centeredText];

label_0x185e5c: ;
    r146 = [self->_douyinIDButton setContentHorizontalAlignment:v2];
    r147 = [self[self[0x7f8]] setTextColor:r1];
    r148 = [self->_douyinIDButton setTitleColor:r3 forState:0];
    if (self->_detailStyle != 3) goto label_0x185f28;
    r149 = [self->_snapshot tags];
    r150 = [(id)r149 firstObject];
    r151 = [self->_snapshot douyinID];
    r152 = [(id)r151 length];
    if (!r152) goto label_0x185fb8;
    r153 = [self->_snapshot douyinID];
    r154 = [NSString stringWithFormat:@"@%@"];
    goto label_0x185fc0;

label_0x185f28: ;
    r155 = [(id)v0 douyinID];
    r156 = [(id)r155 length];
    if (!r156) goto label_0x185fa0;
    r157 = [self->_snapshot douyinID];
    r158 = [NSString stringWithFormat:@"抖音号：%@ ❐"];
    r159 = [self->_douyinIDButton setTitle:r158 forState:0];
    r160 = [self->_douyinIDButton setHidden:0];

label_0x185fa0: ;
    if (!r4) goto label_0x186050;
    r161 = [0 centeredText];
    goto label_0x186060;

label_0x185fb8: ;
    r162 = [(id)r158 length];
    if (!r162) goto label_0x186000;
    r163 = [@"" length];
    if (!r163) goto label_0x18600c;
    r164 = [NSString stringWithFormat:@"%@ · %@"];
    goto label_0x186010;

label_0x186000: ;
    goto label_0x186028;

label_0x18600c: ;
    if (!r163) goto label_0x186020;

label_0x186020: ;

label_0x186028: ;
    r165 = [self->_douyinIDButton setTitle:r158 forState:0];
    r166 = [(id)r158 length];
    r167 = [self->_douyinIDButton setHidden:(r166 == 0)];
    if (r4) goto label_0x185fa4;

label_0x186050: ;

label_0x186060: ;
    r168 = [self->_snapshot signature];
    r169 = [self->_snapshot signatureLinks];
    r170 = [(id)r168 length];
    if (!r170) goto label_0x1861a4;
    r171 = [[NSMutableParagraphStyle alloc] init];
    r172 = [(id)r171 setAlignment:(self->_detailStyle == 1)];
    r173 = [(id)r171 setLineSpacing:(self->_detailStyle == 1)];
    r174 = [(id)r171 setLineBreakMode:0];
    r175 = [UIFont systemFontOfSize:0 weight:v3];
    r176 = hook_or_fn_0x18a860(self[v8], 0);
    r177 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xd0) count:3];
    r178 = [[NSMutableAttributedString alloc] initWithString:r168 attributes:r177];
    if (!(self[v8] & 1)) goto label_0x1861c8;
    goto label_0x1861dc;

label_0x1861a4: ;
    r179 = [[NSAttributedString alloc] initWithString:@""];
    goto label_0x18627c;

label_0x1861c8: ;

label_0x1861dc: ;
    r180 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r181 = [UIFont systemFontOfSize:v2 weight:v3];
    r182 = [(id)r169 enumerateKeysAndObjectsUsingBlock:&local_0x110];
    r183 = [self->_bioView setAttributedText:r179];
    r184 = [self->_snapshot signatureLinks];
    r185 = [(id)r184 count];
    r186 = [self->_bioView setUserInteractionEnabled:(r185 != 0)];
    r187 = [self->_snapshot signature];
    r188 = [(id)r187 length];
    r189 = [self->_bioView setHidden:(r188 == 0)];
    if (!(self[0x87e000] & 1)) goto label_0x186328;
    r190 = [UIColor colorWithRed:(r188 == 0) green:v3 blue:v4 alpha:v5];
    goto label_0x186340;

label_0x186328: ;
    r191 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r192 = [UIColor colorWithWhite:v2 alpha:v3];
    r193 = [self->_tagLabels countByEnumeratingWithState:&local_0xd0 objects:&local_0x1d0 count:16];
    if (!r193) goto label_0x186404;

label_0x1863a4: ;
    if ((*v8) == 0) goto label_0x1863b4;
    r194 = DY_SDK_CALL(objc_enumerationMutation, self->_tagLabels);

label_0x1863b4: ;
    r195 = [v8[0] setBackgroundColor:r191];
    r196 = [v8[0] setTextColor:r191];
    r197 = [(id)r192 CGColor];
    r198 = [v8[0] layer];
    r199 = [(id)r198 setBorderColor:r197];
    if ((0 + 1) < r193) goto label_0x1863a8;
    r200 = [self->_tagLabels countByEnumeratingWithState:&local_0xd0 objects:&local_0x1d0 count:16];
    if (r200) goto label_0x1863a4;
    r201 = [self->_tagLabels count];
    if (!r201) goto label_0x18642c;
    goto label_0x186430;

label_0x18642c: ;

label_0x186430: ;
    r202 = [self->_tagsContainerView setHidden:v2];
    r203 = [self->_statsInnerStrip setBackgroundColor:r191];
    r204 = [(id)r192 CGColor];
    r205 = [self->_statsInnerStrip layer];
    r206 = [(id)r205 setBorderColor:r204];
    if (!(self->_tagsContainerView & 1)) goto label_0x186490;
    goto label_0x1864bc;
    r207 = [UIColor colorWithRed:r204 green:v3 blue:v4 alpha:v5];

label_0x1864bc: ;
    r208 = [self->_statsGlassBar setReadabilityFillColor:r207];
    r209 = [self->_messageGlass setReadabilityFillColor:r207];
    r210 = [self->_auxGlass setReadabilityFillColor:r207];
    r211 = [self->_extensionGlass setReadabilityFillColor:r207];
    if (!(self->_auxGlass & 1)) goto label_0x186508;
    goto label_0x186530;
    r212 = [UIColor colorWithRed:r207 green:v3 blue:v4 alpha:v5];

label_0x186530: ;
    r213 = [self->_cinemaActionDock setReadabilityFillColor:r212];
    if ((self->_auxGlass & 1)) goto label_0x186554;

label_0x186554: ;

label_0x1865ac: ;
    if (0 == 3) goto label_0x1866b0;
    r214 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r215 = [(id)r214 setTextColor:r1];
    r216 = [UIFont systemFontOfSize:r1 weight:v3];
    r217 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r218 = [(id)r217 setFont:r216];
    if ((self[@selector(iconOnlyMode)] & 1)) goto label_0x186634;
    r219 = [UIColor colorWithWhite:r216 alpha:v3];

label_0x186634: ;
    r220 = [self->_statTitleLabels objectAtIndexedSubscript:0];
    r221 = [(id)r220 setTextColor:r219];
    if ((self[@selector(iconOnlyMode)] & 1)) goto label_0x186668;
    r222 = [UIFont systemFontOfSize:r219 weight:v3];
    r223 = [self->_statTitleLabels objectAtIndexedSubscript:0];
    r224 = [(id)r223 setFont:r222];
    goto label_0x1865ac;
    r225 = [self->_statDividers countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (!r225) goto label_0x186780;

label_0x1866f8: ;
    if ((*v8) == (*0)) goto label_0x186708;
    r226 = DY_SDK_CALL(objc_enumerationMutation, self->_statDividers);

label_0x186708: ;
    r227 = [v8[0] setHidden:(self->_detailStyle == 3)];
    if (v8[v9] != 1) goto label_0x18674c;
    r228 = [UIColor colorWithRed:(self->_detailStyle == 3) green:v3 blue:v4 alpha:v5];
    goto label_0x18675c;
    r229 = [(id)r228 colorWithWhite:(self->_detailStyle == 3) alpha:v3];
    r230 = [v8[0] setBackgroundColor:r229];
    if ((0 + 1) < r225) goto label_0x1866fc;
    r231 = [self->_statDividers countByEnumeratingWithState:&local_0x90 objects:&local_0x150 count:16];
    if (r231) goto label_0x1866f8;
    r232 = [self->_snapshot followStatus];
    if (r232 != 1) goto label_0x1867a4;
    goto label_0x1867c8;
    r233 = [self->_snapshot followStatus];
    if (r233 != 2) goto label_0x1867bc;
    goto label_0x1867c8;
    r234 = [self->_snapshot followStatus];

label_0x1867c8: ;
    r235 = [self->_snapshot followButtonTitle];
    r236 = [(id)r235 length];
    if (!r236) goto label_0x186830;
    if (((r234 == 4) & 1)) goto label_0x1868a8;
    r237 = [(id)r235 containsString:@"＋"];
    if ((r237 & 1)) goto label_0x1868a8;
    r238 = [(id)r235 containsString:@"+"];
    if ((r238 & 1)) goto label_0x1868a8;
    r239 = [NSString stringWithFormat:@"＋ %@"];
    goto label_0x1868a8;
    r240 = [self->_snapshot followStatus];
    if (r240 != 2) goto label_0x18684c;
    goto label_0x1868a8;
    r241 = [self->_snapshot followStatus];
    if (r241 != 1) goto label_0x186868;
    goto label_0x1868a8;
    r242 = [self->_snapshot followStatus];
    if (r242 != 4) goto label_0x186884;
    goto label_0x1868a8;

label_0x186884: ;
    r243 = [self->_snapshot followerStatus];

label_0x1868a8: ;
    r244 = [self->_followButton setTitle:((r243 == 1) ? @"＋ 回关" : @"＋ 关注") forState:0];
    if (!(r234 == 4)) goto label_0x186904;
    r245 = [self->_followGlass setReadabilityFillColor:r207];
    r246 = [self->_followGlass setGlassTintColor:0];
    r247 = [self->_followGlass setTintAlpha:0];
    r248 = [self->_followButton setTitleColor:r1 forState:0];
    goto label_0x1869bc;

label_0x186904: ;
    r249 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r250 = [self->_followGlass setReadabilityFillColor:r249];
    r251 = [UIColor colorWithRed:r249 green:v3 blue:v4 alpha:v5];
    r252 = [self->_followGlass setGlassTintColor:r251];
    r253 = [self->_followGlass setTintAlpha:r251];
    r254 = [UIColor whiteColor];
    r255 = [self->_followButton setTitleColor:r254 forState:0];

label_0x1869bc: ;
    r256 = [self->_followGlass refreshGlassAppearance];
    r257 = [self->_snapshot canShowMessageButton];
    r258 = [self[r254] setHidden:v2];
    r259 = [self->_messageButton setTintColor:r1];
    r260 = [UIImageSymbolConfiguration configurationWithPointSize:r1 weight:v3];
    if (self->_detailStyle != 2) goto label_0x186a48;
    r261 = [self->_snapshot canShowUrgeButton];
    if (!r261) goto label_0x186a48;
    r262 = [self[self->_followButton] setHidden:0];
    goto label_0x186a6c;

label_0x186a48: ;
    r263 = [self->_snapshot canShowRecommendButton];
    if (!r263) goto label_0x186a8c;
    r264 = [self[self->_auxButton] setHidden:0];

label_0x186a6c: ;
    r265 = [(id)v0 systemImageNamed:v2 withConfiguration:r260];
    r266 = [self->_auxButton setImage:r265 forState:0];
    goto label_0x186a9c;

label_0x186a8c: ;
    r267 = [(id)v0 setHidden:1];

label_0x186a9c: ;
    r268 = [self->_auxButton setTintColor:r1];
    r269 = [self->_snapshot extensionItems];
    r270 = [(id)r269 count];
    r271 = [self->_extensionGlass setHidden:(r270 == 0)];
    if (!r270) goto label_0x186ba4;
    r272 = [self->_snapshot extensionItems];
    r273 = [(id)r272 firstObject];
    r274 = [(id)r273 iconSymbol];
    r275 = [(id)r274 length];
    if (!r275) goto label_0x186b50;
    r276 = [self->_snapshot extensionItems];
    r277 = [(id)r276 firstObject];
    r278 = [(id)r277 iconSymbol];
    goto label_0x186b58;

label_0x186b50: ;
    r279 = [r265[0xce8] systemImageNamed:@"bag" withConfiguration:r260];
    r280 = [self->_extensionButton setImage:r279 forState:0];
    r281 = [self->_extensionButton setTintColor:r1];

label_0x186ba4: ;
    r282 = [self->_inlineUrgeButton setTintColor:r1];
    r283 = [self->_inlineUrgeButton setTitleColor:r1 forState:0];
    r284 = hook_or_fn_0x13ee10(self, 5, r1, 0);
    if (((r234 == 4) & 1)) goto label_0x186bf4;
    r285 = [UIColor whiteColor];
    r286 = [self->_followButton setTitleColor:r285 forState:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x186c30;
    return;

label_0x186c30: ;

label_0x185944: ;
label_0x185a44: ;
label_0x185acc: ;
label_0x185dd4: ;
label_0x185e3c: ;
label_0x185fa4: ;
label_0x185fc0: ;
label_0x186010: ;
label_0x18627c: ;
label_0x186340: ;
label_0x1863a8: ;
label_0x186404: ;
label_0x186490: ;
label_0x186508: ;
label_0x186668: ;
label_0x1866b0: ;
label_0x1866fc: ;
label_0x18674c: ;
label_0x18675c: ;
label_0x186780: ;
label_0x1867a4: ;
label_0x1867bc: ;
label_0x186830: ;
label_0x18684c: ;
label_0x186868: ;
label_0x186b58: ;
label_0x186bf4: ;
    return;
}

// [0x186c34..0x18704c]
- (double)layoutTagsInWidth:(double)layoutTagsInWidth centered:(BOOL)centered dryRun:(BOOL)dryRun {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self->_tagLabels count];
    if (d8 == 40) goto label_0x187028;
    r2 = [NSMutableArray array];
    r3 = [NSMutableArray array];
    r4 = [NSMutableArray array];
    r5 = [self->_tagLabels count];
    if (0 >= r5) goto label_0x186e24;
    r6 = [self->_tagLabels objectAtIndexedSubscript:0];
    r7 = [(id)r6 text];
    r8 = [(id)r6 font];
    r9 = [NSDictionary dictionaryWithObjects:(v29 - 0xa8) forKeys:(v29 - 0xb0) count:1];
    r10 = [(id)r7 sizeWithAttributes:r9];
    r11 = [(id)r4 count];
    if (!r11) goto label_0x186dd4;
    if (((0.0 + 6) + d10) <= d8) goto label_0x186dd4;
    r12 = [(id)r2 addObject:r4];
    r13 = [NSNumber numberWithDouble:((0.0 + 6) + d10)];
    r14 = [(id)r3 addObject:r13];
    r15 = [(id)r2 count];
    if (r15 hi 1) goto label_0x186e20;
    r16 = [NSMutableArray array];
    r17 = [(id)r16 count];
    r18 = [NSValue valueWithCGRect:r13];
    r19 = [(id)r16 addObject:r18];
    goto label_0x186cd4;
    r20 = [(id)r16 count];
    if (!r20) goto label_0x186e64;
    r21 = [(id)r2 count];
    if (r21 hi 1) goto label_0x186e64;
    r22 = [(id)r2 addObject:r16];
    r23 = [NSNumber numberWithDouble:(0.0 + 6)];
    r24 = [(id)r3 addObject:r23];

label_0x186e64: ;
    r25 = [(id)r2 count];
    if (0 >= r25) goto label_0x186fb8;
    r26 = [(id)r2 objectAtIndexedSubscript:0];
    r27 = [(id)r3 objectAtIndexedSubscript:0];
    r28 = [(id)r27 floatValue];
    r29 = [(id)r26 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r29) goto label_0x186fa0;

label_0x186f08: ;
    if ((*v8) == (*layoutTagsInWidth)) goto label_0x186f18;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x186f18: ;
    r31 = [v8[0] CGRectValue];
    if ((centered & 1)) goto label_0x186f84;
    r32 = [self->_tagLabels count];
    if (0 >= r32) goto label_0x186f84;
    r33 = [self->_tagLabels objectAtIndexedSubscript:0];
    r34 = [(id)r33 setHidden:0];
    r35 = [(id)r33 setFrame:CGRectMake(d0, d1, d2, d3)];
    r36 = [(id)r33 layer];
    r37 = [(id)r36 setCornerRadius:10.5];

label_0x186f84: ;
    if ((0 + 1) < r29) goto label_0x186f0c;
    r38 = [(id)r26 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r38) goto label_0x186f08;
    goto label_0x186e78;

label_0x186fb8: ;
    if (!(centered & 1)) goto label_0x186fe8;
    r39 = [(id)r2 count];
    if (!r39) goto label_0x187018;
    r40 = [(id)r2 count];
    r41 = [(id)r2 count];
    goto label_0x18701c;
    r42 = [self->_tagLabels count];
    if ((0 + 1) >= r42) goto label_0x186fbc;
    r43 = [self->_tagLabels objectAtIndexedSubscript:(0 + 1)];
    r44 = [(id)r43 setHidden:1];
    goto label_0x186fe8;

label_0x187018: ;
    if ((*stack_chk_guard) != v8) goto label_0x187048;
    return d0;

label_0x187048: ;

label_0x186cd4: ;
label_0x186dd4: ;
label_0x186e20: ;
label_0x186e24: ;
label_0x186e78: ;
label_0x186f0c: ;
label_0x186fa0: ;
label_0x186fbc: ;
label_0x186fe8: ;
label_0x18701c: ;
label_0x187028: ;
    return (double)DYVal();
}

// [0x18704c..0x187238]
- (double)preferredHeightForWidth:(double)preferredHeightForWidth safeAreaTop:(double)safeAreaTop {
    DYVal r1, r2, r3, r4, r6, r7, r8, r9, r10;
    double ftmp5 = 0.0;
    DYVal v2, v4;
    double d0 = 0.0, d10 = 0.0;
    r1 = [self usesExtendedSyncedLayout];
    if (!r1) goto label_0x187090;
    r2 = [self layoutSyncedExtendedForWidth:0 navBottom:safeAreaTop applyFrames:v4];
    goto label_0x18722c;
    if (self->_detailStyle == 3) goto label_0x187128;
    if (self->_detailStyle != 2) goto label_0x187184;
    r3 = [self layoutTagsInWidth:0 centered:1 dryRun:v4];
    r4 = [self->_bioView wrappedHeightForWidth:0];
    ftmp5 = (((safeAreaTop + 44) + 24) + ((((((d10 + 0.0) + 12) + 48) + 12) + 38) + 14));
    goto label_0x18717c;
    r6 = [self->_bioView wrappedHeightForWidth:0];

label_0x18717c: ;
    goto label_0x18722c;
    r7 = [self->_snapshot douyinID];
    r8 = [(id)r7 length];
    r9 = [self->_bioView wrappedHeightForWidth:v2];
    r10 = [self layoutTagsInWidth:1 centered:1 dryRun:v4];

label_0x18722c: ;
    return d0;

label_0x187090: ;
label_0x187128: ;
label_0x187184: ;
    return (double)DYVal();
}

// [0x187238..0x187330]
- (void)layoutAvatarInFrame:(CGRect)layoutAvatarInFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self->_avatarControl setFrame:CGRectMake(layoutAvatarInFrame, d1, d2, d3)];
    r2 = [self->_snapshot hasStory];
    r3 = [self->_avatarControl bounds];
    r4 = DY_SDK_CALL(CGRectInset, r3, v30, layoutAvatarInFrame);
    r5 = [self->_avatarImageView setFrame:CGRectMake(0.0, 4, d2, d3)];
    r6 = [self->_avatarImageView bounds];
    r7 = [self->_avatarImageView layer];
    r8 = [(id)r7 setCornerRadius:0.5];
    r9 = [CATransaction begin];
    r10 = [CATransaction setDisableActions:1];
    r11 = [self->_avatarControl bounds];
    r12 = [self->_storyRingLayer setFrame:CGRectMake(0.5, 4, d2, d3)];
    r13 = [self->_avatarControl bounds];
    r14 = [self->_storyRingMask setFrame:CGRectMake(0.5, 4, d2, d3)];
    r15 = [self->_avatarControl bounds];
    r16 = DY_SDK_CALL(CGRectInset, r15, v30, 1);
    r17 = [UIBezierPath bezierPathWithOvalInRect:1];
    r18 = [(id)r17 CGPath];
    r19 = [self->_storyRingMask setPath:r18];
    [CATransaction commit];
    return;
}

// [0x187330..0x187498]
- (void)layoutActionButtonsInRect:(CGRect)layoutActionButtonsInRect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d1 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DY_SDK_CALL(CGRectGetMaxX, self, v30, layoutActionButtonsInRect);
    r2 = [self->_extensionGlass isHidden];
    if ((r2 & 1)) goto label_0x1873a4;
    r3 = [self->_extensionGlass setFrame:CGRectMake((d12 - d8), d1, d2, d3)];
    r4 = [self->_extensionGlass setCornerRadius:(d8 * 0.5)];
    r5 = [self->_extensionButton setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r6 = [self->_extensionGlass frame];
    r7 = DY_SDK_CALL(CGRectGetMinX, r6, v30, layoutActionButtonsInRect);

label_0x1873a4: ;
    r8 = [self->_auxGlass isHidden];
    if ((r8 & 1)) goto label_0x1873f0;
    r9 = [self->_auxGlass setFrame:CGRectMake((d12 - d8), d1, d2, d3)];
    r10 = [self->_auxGlass setCornerRadius:(d8 * 0.5)];
    r11 = [self->_auxButton setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r12 = [self->_auxGlass frame];
    r13 = DY_SDK_CALL(CGRectGetMinX, r12);

label_0x1873f0: ;
    r14 = [self->_messageGlass isHidden];
    if (!r14) goto label_0x18740c;
    goto label_0x18744c;

label_0x18740c: ;
    r15 = [self->_messageGlass setFrame:CGRectMake((d12 - d8), d1, d2, d3)];
    r16 = [self->_messageGlass setCornerRadius:0.5];
    r17 = [self->_messageButton setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r18 = [self->_messageGlass frame];
    r19 = DY_SDK_CALL(CGRectGetMinX, r18);

label_0x18744c: ;
    r20 = [self->_followGlass setFrame:CGRectMake((d12 - d10), 96, d2, d3)];
    r21 = [self->_followGlass setCornerRadius:(d12 - d10)];
    [self->_followButton setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    return;
}

// [0x187498..0x18761c]
- (void)layoutThreeColumnStatsInRect:(CGRect)layoutThreeColumnStatsInRect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;

label_0x187514: ;
    if (0 == 3) goto label_0x187614;
    r1 = [self->_statControls objectAtIndexedSubscript:0];
    r2 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r4 = [(id)r3 setFrame:CGRectMake(2, d1, d2, 20)];
    r5 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r6 = [(id)r5 frame];
    r7 = DY_SDK_CALL(CGRectGetMaxY, r6, 0);
    r8 = [self->_statTitleLabels objectAtIndexedSubscript:0];
    r9 = [(id)r8 setFrame:CGRectMake(2, 1, d2, 14)];
    if (0 != 2) goto label_0x1875d0;
    goto label_0x18760c;

label_0x1875d0: ;
    r10 = [self->_statDividers objectAtIndexedSubscript:3];
    r11 = [(id)r10 setFrame:CGRectMake(d0, d1, 0.75, d3)];
    goto label_0x187514;

label_0x187614: ;
    return;

label_0x18760c: ;
    return;
}

// [0x18761c..0x187d70]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x28, local_0x30, local_0x38, local_0x40;
    double ftmp54 = 0.0;
    DYVal stack_chk_guard, v0, v2, v3, v4;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 > 40) goto label_0x187d5c;
    r3 = [self window];
    if (!r3) goto label_0x18769c;
    r4 = [self window];
    r5 = [(id)r4 safeAreaInsets];
    goto label_0x1876a4;
    r6 = [self safeAreaInsets];
    r7 = [self usesExtendedSyncedLayout];
    if (!r7) goto label_0x1876e4;
    r8 = [self layoutSyncedExtendedForWidth:1 navBottom:v3 applyFrames:v4];
    goto label_0x187d5c;
    if (self->_detailStyle == 3) goto label_0x187780;
    if (self->_detailStyle != 2) goto label_0x187ae8;
    r9 = [self layoutAvatarInFrame:1];
    r10 = [self->_nicknameLabel setFrame:CGRectMake(1, (((d11 + 24) + 14) + 1), 62, 22)];
    r11 = [self->_nicknameLabel frame];
    r12 = DY_SDK_CALL(CGRectGetMaxY, r11, @selector(layoutSubviews), 1);
    r13 = [self->_douyinIDButton isHidden];
    if (!(r13 & 1)) goto label_0x187c58;
    goto label_0x187c78;
    r14 = [self layoutAvatarInFrame:1];
    r15 = [self->_inlineUrgeGlass isHidden];
    r16 = [self->_inlineUrgeGlass isHidden];
    if ((r16 & 1)) goto label_0x1877f8;
    r17 = [self->_inlineUrgeGlass setFrame:CGRectMake(((102 + -16) - (d11 + 24)), ((((((d12 + -28) + -28) + -62) + -12) + 96) + 13), 54, 28)];
    r18 = [self->_inlineUrgeButton setFrame:CGRectMake(0.0, 0.0, 54, 28)];

label_0x1877f8: ;
    r19 = [self->_nicknameLabel setFrame:CGRectMake(((d11 + -81) - (d9 + 8)), (d8 + 2), d2, 31)];
    r20 = [self->_douyinIDButton isHidden];
    if ((r20 & 1)) goto label_0x187868;
    r21 = [self->_nicknameLabel frame];
    r22 = DY_SDK_CALL(CGRectGetMaxY, r21);
    r23 = [self->_douyinIDButton setFrame:CGRectMake(((d11 + -81) - (d9 + 8)), (((d11 + -81) - (d9 + 8)) + 2), d2, 18)];
    r24 = [self->_bioView isHidden];
    if ((r24 & 1)) goto label_0x1878ac;
    r25 = [self->_bioView wrappedHeightForWidth:v2];
    r26 = [self->_bioView setFrame:CGRectMake(16, (((d11 + -81) - (d9 + 8)) + 2), d2, 18)];

label_0x1878ac: ;

label_0x1878dc: ;
    if (0 == 3) goto label_0x187a9c;
    r27 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r28 = [(id)r27 text];
    r29 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r30 = [(id)r29 font];
    r31 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x38 count:1];
    r32 = [(id)r28 sizeWithAttributes:r31];
    r33 = [self->_statTitleLabels objectAtIndexedSubscript:0];
    r34 = [(id)r33 text];
    r35 = [self->_statTitleLabels objectAtIndexedSubscript:0];
    r36 = [(id)r35 font];
    r37 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x28 count:1];
    r38 = [(id)r34 sizeWithAttributes:r37];
    r39 = [self->_statControls objectAtIndexedSubscript:0];
    r40 = [(id)r39 setFrame:CGRectMake(4, d1, d2, 24)];
    r41 = [self->_statNumLabels objectAtIndexedSubscript:0];
    r42 = [(id)r41 setFrame:CGRectMake(0.0, 2, d2, 20)];
    r43 = [self->_statTitleLabels objectAtIndexedSubscript:0];
    r44 = [(id)r43 setFrame:CGRectMake(0.0, 4, d2, 17)];
    goto label_0x1878dc;

label_0x187a9c: ;
    r45 = [self->_cinemaActionDock setFrame:CGRectMake(14, d1, d2, d3)];
    r46 = DY_SDK_CALL(CGRectInset, r45);
    goto label_0x187c50;
    r47 = [self layoutAvatarInFrame:v2];
    r48 = [self->_nicknameLabel setFrame:CGRectMake(18, 0.5, 80, 25)];
    r49 = [self->_douyinIDButton isHidden];
    if ((r49 & 1)) goto label_0x187b6c;
    r50 = [self->_douyinIDButton setFrame:CGRectMake(18, 0.5, 80, 17)];
    r51 = [self->_bioView isHidden];
    if ((r51 & 1)) goto label_0x187ba0;
    r52 = [self->_bioView wrappedHeightForWidth:v2];
    r53 = [self->_bioView setFrame:CGRectMake(18, 0.5, 80, 17)];
    ftmp54 = (((((((d11 + 12) + 90) + 25) + 3) + 17) + 8) + ((((d11 + 12) + 90) + 25) + 3));

label_0x187ba0: ;
    r55 = [self->_tagsContainerView isHidden];
    if ((r55 & 1)) goto label_0x187be4;
    r56 = [self layoutTagsInWidth:1 centered:0 dryRun:v4];
    if (d0 <= 0.0) goto label_0x187be4;
    r57 = [self->_tagsContainerView setFrame:CGRectMake(18, d1, d2, d3)];

label_0x187be4: ;
    r58 = [self->_statsGlassBar setFrame:CGRectMake(14, d1, d2, d3)];
    r59 = [self->_statsOrbitalGlowView setFrame:CGRectMake(14, d1, d2, d3)];
    r60 = [self->_statsOrbitalGlowView setCornerRadius:22];
    r61 = [self layoutThreeColumnStatsInRect:v2];
    r62 = DY_SDK_CALL(CGRectGetMaxY, r61);

label_0x187c50: ;
    r63 = [(id)v0 layoutActionButtonsInRect:v2];
    goto label_0x187d5c;

label_0x187c58: ;
    r64 = [self->_statsOrbitalGlowView setFrame:CGRectMake(d0, d1, d2, 16)];
    r65 = [self->_statsOrbitalGlowView frame];
    r66 = DY_SDK_CALL(CGRectGetMaxY, r65);
    r67 = [self layoutTagsInWidth:0 centered:0 dryRun:v4];
    r68 = [self->_tagsContainerView setFrame:CGRectMake(d0, 5, d2, 16)];
    r69 = [self->_bioView isHidden];
    if ((r69 & 1)) goto label_0x187ce8;
    r70 = [self->_bioView wrappedHeightForWidth:0];
    r71 = [self->_bioView setFrame:CGRectMake(28, ((d0 + 5) + d14), d2, 16)];

label_0x187ce8: ;
    r72 = [self->_statsInnerStrip setFrame:CGRectMake(28, d1, d2, d3)];
    r73 = [self layoutThreeColumnStatsInRect:v2];
    r74 = DY_SDK_CALL(CGRectGetMaxY, r73);
    r75 = [self layoutActionButtonsInRect:v2];
    r76 = [self->_bentoCard setFrame:CGRectMake(14, d1, d2, (((28 + 12) + 52) - d9))];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x187d6c;
    return;

label_0x187d6c: ;

label_0x18769c: ;
label_0x1876a4: ;
label_0x1876e4: ;
label_0x187780: ;
label_0x187868: ;
label_0x187ae8: ;
label_0x187b6c: ;
label_0x187c78: ;
label_0x187d5c: ;
    return;
}

// [0x187d70..0x187efc]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super hitTest:hitTest withEvent:withEvent];
    if (r1 == self) goto label_0x187ee8;
    if (r1 == self->_bentoCard) goto label_0x187ee8;
    r2 = [self->_bentoCard contentView];
    if (r1 == r2) goto label_0x187ee4;
    r3 = [self->_bentoCard blurView];
    if (r1 == r3) goto label_0x187ee0;
    if (r1 == self->_statsGlassBar) goto label_0x187ee0;
    r4 = [self->_statsGlassBar contentView];
    if (r1 == r4) goto label_0x187edc;
    r5 = [self->_statsGlassBar blurView];
    if (r1 == r5) goto label_0x187ed8;
    if (r1 == self->_statsInnerStrip) goto label_0x187ed8;
    if (r1 == self->_cinemaActionDock) goto label_0x187ed8;
    r6 = [self->_cinemaActionDock contentView];
    if (r1 == r6) goto label_0x187ed4;
    r7 = [self->_cinemaActionDock blurView];
    if (r1 == r7) goto label_0x187ed0;
    if (r1 == self->_tagsContainerView) goto label_0x187ed0;
    if (r1 == self->_nicknameLabel) goto label_0x187ee8;
    goto label_0x187eec;

label_0x187ed0: ;

label_0x187ee8: ;
    return 0;

label_0x187ed4: ;
label_0x187ed8: ;
label_0x187edc: ;
label_0x187ee0: ;
label_0x187ee4: ;
label_0x187eec: ;
    return (id)DYVal();
}

// [0x187efc..0x189820]
- (double)layoutSyncedExtendedForWidth:(double)layoutSyncedExtendedForWidth navBottom:(double)navBottom applyFrames:(BOOL)applyFrames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r9, r10, r11, r12, r13, r14, r16, r17, r18;
    DYVal r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34;
    DYVal r35, r36, r37, r38, r39, r40, r41, r43, r44, r45, r46, r47, r48, r49, r50, r51;
    DYVal r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r67, r68;
    DYVal r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83, r84;
    DYVal r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99, r100;
    DYVal r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114, r115, r116;
    DYVal r117, r118, r119, r120, r121, r122, r123, r124, r125, r127, r128, r129, r130, r131, r132, r133;
    DYVal r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145, r146, r147, r148, r149;
    DYVal r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161, r162, r163, r164, r165;
    DYVal r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177, r178, r179, r180, r181;
    DYVal r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193, r194, r195, r196, r197;
    DYVal r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209, r210, r211, r212, r213;
    DYVal r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225, r226, r227, r228, r229;
    DYVal r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240, r241;
    double ftmp8 = 0.0, ftmp15 = 0.0, ftmp42 = 0.0, ftmp66 = 0.0, ftmp126 = 0.0;
    DYVal v0, v12, v2, v29, v3, v30, v4;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d5 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [TKKSProfileLayoutCatalog specForMode:self->_syncedProfileMode];
    r2 = [(id)r1 topStamp];
    r3 = [(id)r2 length];
    r4 = [self->_douyinIDButton isHidden];
    r5 = [self->_bioView isHidden];
    if ((self->_syncedProfileMode - 8) hi 9) goto label_0x1885dc;
    return ((0x187fc0 + (0x5c226e[(self->_syncedProfileMode - 8)] << 2)))(r5, v30, self->_syncedProfileMode, navBottom);
    if ((r5 & 1)) goto label_0x188014;
    r6 = [self->_bioView wrappedHeightForWidth:self->_syncedProfileMode];

label_0x188014: ;
    r7 = [self layoutTagsInWidth:1 centered:r5 dryRun:v4];
    ftmp8 = (((((((19 + ((15 + ((d8 + d9) + 10)) + 26)) + d3) + 8) + 12) + 52) + 10) + 40);
    if ((r5 & 1)) goto label_0x1892e4;
    if (self->_syncedProfileMode != 13) goto label_0x188aa8;
    r9 = [self->_syncVinylDisc setFrame:CGRectMake(((d10 + -114) * 0.5), 0.5, 114, (d12 + 8))];
    r10 = [self->_syncVinylDisc layer];
    r11 = [(id)r10 setCornerRadius:57];
    r12 = [self->_syncVinylCenter setFrame:CGRectMake(57, 0.5, 114, (d12 + 8))];
    goto label_0x188b14;
    if ((r10 & 1)) goto label_0x188134;
    r13 = [self->_bioView wrappedHeightForWidth:1];

label_0x188134: ;
    r14 = [self layoutTagsInWidth:0 centered:r10 dryRun:v4];
    ftmp15 = (((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10) + 40);
    if ((r10 & 1)) goto label_0x1892e4;
    r16 = [self->_bentoCard setFrame:CGRectMake(14, ftmp15, ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), ((((d14 + 10) + 74) + (d13 + 8)) + 14))];
    r17 = [self->_syncAuroraHalo setTransform:(v29 - 0xd0)];
    r18 = [self->_syncAuroraHalo setFrame:CGRectMake(CGAffineTransformIdentity[0x20], -4, ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), ((((d14 + 10) + 74) + (d13 + 8)) + 14))];
    r19 = [self->_syncAuroraHalo layer];
    r20 = [(id)r19 setCornerRadius:22];
    r21 = [self->_syncAuroraHalo bounds];
    r22 = [self->_syncAuroraGrad setFrame:CGRectMake(22, -4, ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), ((((d14 + 10) + 74) + (d13 + 8)) + 14))];
    r23 = DY_SDK_CALL(CGAffineTransformMakeRotation, r22, (v29 - 0xd0), r10);
    r24 = [self->_syncAuroraHalo setTransform:(v29 - 0xd0)];
    r25 = DY_SDK_CALL(CGRectInset, r24, (v29 - 0xd0), r10);
    r26 = [self layoutAvatarInFrame:(v29 - 0xd0)];
    r27 = [self->_avatarImageView layer];
    r28 = [(id)r27 setCornerRadius:18];
    r29 = DY_SDK_CALL(CGAffineTransformMakeRotation, r27, (v29 - 0xd0), r10);
    r30 = [self->_avatarControl setTransform:(v29 - 0xd0)];
    r31 = [self->_syncStampLabel setTextAlignment:0];
    r32 = [self->_syncStampLabel setFrame:CGRectMake(28, (d15 + 14), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 13)];
    r33 = [self->_nicknameLabel setFrame:CGRectMake(28, (d15 + 30), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 25)];
    if ((r4 & 1)) goto label_0x188310;
    r34 = [self->_douyinIDButton setFrame:CGRectMake(28, (d15 + 56), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 16)];
    if (d14 <= 0.0) goto label_0x18833c;
    r35 = [self->_bioView setFrame:CGRectMake(28, ((d15 + 76) + 6), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 16)];

label_0x18833c: ;
    if (d13 <= 0.0) goto label_0x188360;
    r36 = [self->_tagsContainerView setFrame:CGRectMake(28, (d8 + 8), d2, d3)];
    r37 = [self->_statsGlassBar setFrame:CGRectMake(14, (d8 + 8), d2, d3)];
    r38 = [self->_statsOrbitalGlowView setFrame:CGRectMake(14, (d8 + 8), d2, d3)];
    r39 = [self layoutThreeColumnStatsInRect:v2];
    goto label_0x1892d8;
    if ((0 & 1)) goto label_0x1883bc;
    r40 = [self->_bioView wrappedHeightForWidth:v2];

label_0x1883bc: ;
    r41 = [self layoutTagsInWidth:1 centered:0 dryRun:v4];
    ftmp42 = (((d13 + 66) + 12) + (((((((d11 + 10) + 14) + d3) + 52) + 10) + 40) + 14));
    if ((0 & 1)) goto label_0x1892e4;
    r43 = [self->_syncDarkIsland setFrame:CGRectMake(14, ftmp42, 40, 66)];
    r44 = [self->_syncDarkIsland layer];
    r45 = [(id)r44 setCornerRadius:33];
    r46 = [self layoutAvatarInFrame:1];
    r47 = [UIColor whiteColor];
    r48 = hook_or_fn_0x13eb58(r47, 5, 1, 0);
    r49 = [self->_nicknameLabel setTextColor:r48];
    r50 = [self->_nicknameLabel setTextAlignment:0];
    r51 = [self->_nicknameLabel setFrame:CGRectMake(-84, (d9 + 21), 50, 24)];
    if ((0x87e810 & 1)) goto label_0x18852c;
    r52 = [self->_douyinIDButton setContentHorizontalAlignment:1];
    r53 = [self->_douyinIDButton setFrame:CGRectMake(38, (d9 + 38), 50, 15)];

label_0x18852c: ;
    r54 = [self[v12[0x7e4]] setFrame:CGRectMake(14, d1, d2, d3)];
    if (d11 <= 0.0) goto label_0x188568;
    r55 = [self->_bioView setFrame:CGRectMake(28, d1, d2, d3)];

label_0x188568: ;
    if (d8 <= 0.0) goto label_0x188588;
    r56 = [self->_tagsContainerView setFrame:CGRectMake(28, d1, d2, d3)];

label_0x188588: ;
    r57 = [self->_statsGlassBar setFrame:CGRectMake(24, d1, d2, d3)];
    r58 = [self->_statsOrbitalGlowView setFrame:CGRectMake(24, d1, d2, d3)];
    r59 = [self layoutThreeColumnStatsInRect:v2];
    r60 = DY_SDK_CALL(CGRectGetMaxY, r59);
    goto label_0x188c2c;

label_0x1885dc: ;
    r61 = [(id)r1 centeredText];
    if (!r61) goto label_0x188c34;
    r62 = [(id)r1 avatarSize];
    if ((r47 & 1)) goto label_0x18861c;
    r63 = [self->_bioView wrappedHeightForWidth:v2];

label_0x18861c: ;
    r64 = [self layoutTagsInWidth:1 centered:r47 dryRun:v4];
    r65 = [(id)r1 showBackDeck];
    ftmp66 = (((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 12) + ((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 14));
    if ((r47 & 1)) goto label_0x1892e4;
    r67 = [(id)r1 showBackDeck];
    if (!r67) goto label_0x188744;
    r68 = [self->_syncBackDeck2 setFrame:CGRectMake(30, ((((ftmp66 + 10) + 52) + 10) + 40), (d9 + -32), (((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 14) + -8))];
    r69 = [self->_syncBackDeck1 setFrame:CGRectMake(22, ((((ftmp66 + 10) + 52) + 10) + 6), (d9 + -16), (((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 14) + -4))];

label_0x188744: ;
    r70 = [self->_bentoCard setFrame:CGRectMake(14, d1, d2, d3)];
    if (!r48) goto label_0x188794;
    r71 = [self->_syncStampLabel setTextAlignment:1];
    r72 = [self->_syncStampLabel setFrame:CGRectMake(28, d1, d2, 15)];

label_0x188794: ;
    r73 = [self layoutAvatarInFrame:v2];
    r74 = [(id)r1 avatarCornerRatio];
    if (((d10 - d8) * 0.5) <= 0.45) goto label_0x1887ec;
    r75 = [(id)r1 avatarCornerRatio];
    r76 = [self->_avatarImageView layer];
    r77 = [(id)r76 setCornerRadius:((d10 - d8) * 0.5)];
    r78 = [self->_nicknameLabel setFrame:CGRectMake(28, 0.45, d2, 25)];
    if ((0x87e810 & 1)) goto label_0x188834;
    r79 = [self->_douyinIDButton setFrame:CGRectMake(28, ((((d8 + 10) + d9) + 25) + 3), d2, 17)];

label_0x188834: ;
    if (d11 <= 0.0) goto label_0x188854;
    r80 = [self->_bioView setFrame:CGRectMake(28, (d8 + 8), d2, d3)];

label_0x188854: ;
    if (d3 <= 0.0) goto label_0x188870;
    r81 = [self->_tagsContainerView setFrame:CGRectMake(28, (d8 + 8), d2, d3)];

label_0x188870: ;
    r82 = [(id)r1 showHairline];
    if (!r82) goto label_0x1888ac;
    r83 = [self->_syncHairline setFrame:CGRectMake(32, (d14 + -5), (d9 + -36), 0.7)];
    r84 = [self->_statsGlassBar setFrame:CGRectMake(14, (d14 + -5), (d9 + -36), 0.7)];
    r85 = [self->_statsOrbitalGlowView setFrame:CGRectMake(14, (d14 + -5), (d9 + -36), 0.7)];
    r86 = [self layoutThreeColumnStatsInRect:v2];
    goto label_0x1892d8;
    if ((r76 & 1)) goto label_0x18891c;
    r87 = [self->_bioView wrappedHeightForWidth:v2];

label_0x18891c: ;
    r88 = [self layoutTagsInWidth:0 centered:r76 dryRun:v4];
    if ((r76 & 1)) goto label_0x1892e4;
    r89 = [self layoutAvatarInFrame:0];
    r90 = [self->_avatarImageView layer];
    r91 = [(id)r90 setCornerRadius:15];
    r92 = [self->_syncStampLabel setTextAlignment:0];
    r93 = [self->_syncStampLabel setFrame:CGRectMake(16, (((d11 + -58) + -10) + -2), 58, 13)];
    r94 = [self->_nicknameLabel setFrame:CGRectMake(16, (((d11 + -58) + -10) + 13), 58, 28)];
    if ((0x87e810 & 1)) goto label_0x188a2c;
    r95 = [self->_douyinIDButton setFrame:CGRectMake(16, (((d11 + -58) + -10) + 42), 58, 16)];

label_0x188a2c: ;
    r96 = [self[v12[0x7e4]] setFrame:CGRectMake(14, d1, d2, d3)];
    if (d12 <= 0.0) goto label_0x189260;
    r97 = [self->_bioView setFrame:CGRectMake(28, d1, d2, d3)];
    goto label_0x189264;
    if (!0) goto label_0x189000;
    goto label_0x189018;

label_0x188aa8: ;
    r98 = [self->_syncAuroraHalo setTransform:(v29 - 0xd0)];
    r99 = [self->_syncAuroraHalo setFrame:CGRectMake(((d10 + -94) * 0.5), 0.5, 94, d3)];
    r100 = [self->_syncAuroraHalo layer];
    r101 = [(id)r100 setCornerRadius:47];
    r102 = [self->_syncAuroraHalo bounds];
    r103 = [self->_syncAuroraGrad setFrame:CGRectMake(47, 0.5, 94, d3)];

label_0x188b14: ;
    r104 = [self layoutAvatarInFrame:v2];
    if (v12 != 13) goto label_0x188b68;
    r105 = [self->_syncStampLabel setTextAlignment:1];
    r106 = [self->_syncStampLabel setFrame:CGRectMake(14, d1, 0.5, 13)];
    r107 = [self->_nicknameLabel setFrame:CGRectMake(26, d1, 0.5, 26)];
    if ((0x87e810 & 1)) goto label_0x188ba4;
    r108 = [self->_douyinIDButton setFrame:CGRectMake(26, (((d14 + 15) + 26) + 2), 0.5, 17)];

label_0x188ba4: ;
    if (d13 <= 0.0) goto label_0x188bc8;
    r109 = [self->_bioView setFrame:CGRectMake(26, (d8 + 8), d2, d3)];

label_0x188bc8: ;
    if (d12 <= 0.0) goto label_0x188be8;
    r110 = [self->_tagsContainerView setFrame:CGRectMake(26, (d8 + 8), d2, d3)];

label_0x188be8: ;
    r111 = [self->_statsGlassBar setFrame:CGRectMake(14, d1, d2, d3)];
    r112 = [self->_statsOrbitalGlowView setFrame:CGRectMake(14, d1, d2, d3)];
    r113 = [self layoutThreeColumnStatsInRect:v2];
    r114 = DY_SDK_CALL(CGRectGetMaxY, r113);
    goto label_0x1892dc;

label_0x188c34: ;
    r115 = [(id)r1 showFilmHoles];
    r116 = [(id)r1 showFilmHoles];
    r117 = [(id)r1 showBarcode];
    r118 = [(id)r1 avatarSize];
    r119 = [(id)r1 showVinylDisc];
    r120 = [(id)r1 spineText];
    r121 = [(id)r120 length];
    r122 = [self layoutTagsInWidth:0 centered:v3 dryRun:v4];
    r123 = [(id)r1 showPolaroidMat];
    if ((0 & 1)) goto label_0x188d64;
    r124 = [self->_bioView wrappedHeightForWidth:0];
    r125 = [(id)r1 archetype];
    ftmp126 = (24 + (((12 + 22) + (((((19 + -28) + 14) + 24) + (0.0 + 12)) + 64)) + 14));
    if (!0) goto label_0x1892e4;
    r127 = [self->_bentoCard setFrame:CGRectMake(14, (((52 + 10) + (ftmp126 + 10)) + 40), (ftmp126 + 10), (((12 + 22) + (((((19 + -28) + 14) + 24) + (0.0 + 12)) + 64)) + 14))];
    r128 = [(id)r1 cardTiltRad];
    if (14 <= 0.001) goto label_0x188e48;
    r129 = [(id)r1 cardTiltRad];
    r130 = DY_SDK_CALL(CGAffineTransformMakeRotation, r129, 0);
    r131 = [self->_bentoCard setTransform:(v29 - 0xd0)];

label_0x188e48: ;
    r132 = [(id)r1 showFilmHoles];
    if (!r132) goto label_0x188e9c;
    r133 = [self->_syncFilmTop setFrame:CGRectMake(28, (d13 + 6), d2, 6)];
    r134 = [self->_syncFilmBottom setFrame:CGRectMake(28, (d15 + -12), d2, 6)];

label_0x188e9c: ;
    if (!0x87e8c0) goto label_0x188ed4;
    r135 = [self->_syncStampLabel setTextAlignment:0];
    r136 = [self->_syncStampLabel setFrame:CGRectMake(28, d1, d2, 15)];

label_0x188ed4: ;
    if (!r121) goto label_0x188f0c;
    r137 = [self->_syncSpineLabel setFrame:CGRectMake((((d10 + 14) + -14) + -24), (d10 + 14), 24, 96)];
    r138 = [(id)r1 avatarOnRight];
    r139 = [(id)r1 avatarOnRight];
    r140 = [(id)r1 showVinylDisc];
    if (!r140) goto label_0x188fd8;
    r141 = [self[(*v12)] setFrame:CGRectMake((d10 + d14), (d11 + 3), 24, 96)];
    r142 = [self[(*v12)] layer];
    r143 = [(id)r142 setCornerRadius:(d10 + d14)];
    r144 = [self[v12[0x4]] setFrame:CGRectMake((((d10 + -6) + -20) * 0.5), (d11 + 3), 20, 20)];
    r145 = [self[v12[0x4]] layer];
    r146 = [(id)r145 setCornerRadius:10];
    r147 = [(id)r1 showPolaroidMat];
    if (!r147) goto label_0x18930c;
    r148 = [self->_syncPolaroidBack isHidden];
    if (!r148) goto label_0x189368;
    goto label_0x1893a4;

label_0x189000: ;
    r149 = [self->_bioView wrappedHeightForWidth:v2];

label_0x189018: ;
    r150 = [self layoutTagsInWidth:0 centered:0 dryRun:v4];
    if ((0 & 1)) goto label_0x1892e4;
    r151 = [self->_syncGalleryPillar setFrame:CGRectMake(14, 10, ((d14 + d8) + 10), d3)];
    r152 = [self->_syncGalleryPillar bounds];
    r153 = [self->_syncGalleryGrad setFrame:CGRectMake(14, 10, ((d14 + d8) + 10), d3)];
    r154 = [self layoutAvatarInFrame:0];
    r155 = [UIColor whiteColor];
    r156 = hook_or_fn_0x13eb58(r155, 5, 0, 0);
    r157 = [self->_nicknameLabel setTextColor:r156];
    r158 = [self->_nicknameLabel setTextAlignment:1];
    r159 = [self->_nicknameLabel setFrame:CGRectMake(22, (((d14 + 26) + 64) + 10), ((d14 + d8) + 10), 24)];
    if ((0x87e810 & 1)) goto label_0x189198;
    r160 = [self->_douyinIDButton setContentHorizontalAlignment:0];
    r161 = [self->_nicknameLabel frame];
    r162 = DY_SDK_CALL(CGRectGetMaxY, r161, 5, 0, 0);
    r163 = [self->_douyinIDButton setFrame:CGRectMake(22, (22 + 2), ((d14 + d8) + 10), 16)];

label_0x189198: ;
    r164 = [self[r120[0x7e4]] setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((r125 & 1)) goto label_0x1891d8;
    r165 = [self->_bioView setFrame:CGRectMake((d14 + 12), (d9 + 12), d2, d3)];

label_0x1891d8: ;
    if (d15 <= 0.0) goto label_0x189204;
    r166 = [self->_tagsContainerView setFrame:CGRectMake((d14 + 12), (((d9 + 12) + d13) + 6), 6, d3)];

label_0x189204: ;
    r167 = [self->_statsGlassBar setFrame:CGRectMake((d8 - d12), -10, d2, d3)];
    r168 = [self->_statsOrbitalGlowView setFrame:CGRectMake((d8 - d12), -10, d2, d3)];
    r169 = [self layoutThreeColumnStatsInRect:v2];
    goto label_0x1892dc;

label_0x189260: ;

label_0x189264: ;
    if (d8 <= 0.0) goto label_0x189280;
    r170 = [self->_tagsContainerView setFrame:CGRectMake(28, d1, d2, d3)];

label_0x189280: ;
    r171 = [self->_statsGlassBar setFrame:CGRectMake(24, d1, d2, d3)];
    r172 = [self->_statsOrbitalGlowView setFrame:CGRectMake(24, d1, d2, d3)];
    r173 = [self layoutThreeColumnStatsInRect:v2];
    r174 = DY_SDK_CALL(CGRectGetMaxY, r173);

label_0x1892d8: ;

label_0x1892dc: ;
    r175 = [(id)v0 layoutActionButtonsInRect:v2];

label_0x1892e4: ;
    return 12;

label_0x18930c: ;
    r176 = [self layoutAvatarInFrame:v2];
    r177 = [(id)r1 avatarCornerRatio];
    if (d0 <= 0.45) goto label_0x189448;
    r178 = [(id)r1 avatarCornerRatio];
    r179 = [self->_avatarImageView layer];
    r180 = [(id)r179 setCornerRadius:(d10 * d0)];
    goto label_0x189448;

label_0x189368: ;
    r181 = [self[r179] setTransform:(v29 - 0xd0)];
    r182 = [self[r179] setFrame:CGRectMake(22, d1, d2, d3)];
    r183 = DY_SDK_CALL(CGAffineTransformMakeRotation, r182, (v29 - 0xd0));
    r184 = [self[r179] setTransform:(v29 - 0xd0)];

label_0x1893a4: ;
    r185 = [self->_syncPolaroidMat setTransform:(v29 - 0xd0)];
    r186 = [self->_syncPolaroidMat setFrame:CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, d3)];
    r187 = [(id)r1 avatarTiltRad];
    r188 = DY_SDK_CALL(CGAffineTransformMakeRotation, r187, (v29 - 0xd0));
    r189 = [self->_syncPolaroidMat setTransform:(v29 - 0xd0)];
    r190 = [self layoutAvatarInFrame:(v29 - 0xd0)];
    r191 = [(id)r1 avatarCornerRatio];
    r192 = [self->_avatarImageView layer];
    r193 = [(id)r192 setCornerRadius:(d9 * (d14 + 5))];
    r194 = [(id)r1 avatarTiltRad];
    r195 = DY_SDK_CALL(CGAffineTransformMakeRotation, r194, (v29 - 0xd0));
    r196 = [self->_avatarControl setTransform:(v29 - 0xd0)];

label_0x189448: ;
    r197 = [self->_syncHudTop isHidden];
    if ((r197 & 1)) goto label_0x189570;
    r198 = [self->_syncHudTop setFrame:CGRectMake(18, (d10 + -14), (d11 + -8), 12)];
    r199 = [self->_syncHudRuler setFrame:CGRectMake(14, (d15 + 2), (d11 + -8), 12)];
    r200 = [UIBezierPath bezierPath];
    r201 = [(id)r200 moveToPoint:v2];
    r202 = [(id)r200 addLineToPoint:v2];
    r203 = [(id)r200 addLineToPoint:v2];
    r204 = [(id)r200 moveToPoint:v2];
    r205 = [(id)r200 addLineToPoint:v2];
    r206 = [(id)r200 addLineToPoint:v2];
    r207 = [(id)r200 moveToPoint:v2];
    r208 = [(id)r200 addLineToPoint:v2];
    r209 = [(id)r200 addLineToPoint:v2];
    r210 = [(id)r200 moveToPoint:v2];
    r211 = [(id)r200 addLineToPoint:v2];
    r212 = [(id)r200 addLineToPoint:v2];
    r213 = [(id)r200 CGPath];
    r214 = [self->_syncLeicaBrackets setPath:r213];

label_0x189570: ;
    r215 = [self->_syncSongSeal isHidden];
    if ((r215 & 1)) goto label_0x1895a8;
    r216 = [self->_syncSongSeal setFrame:CGRectMake((d1 + -22), (d2 + 72), 20, 20)];

label_0x1895a8: ;
    r217 = [self->_syncBadgePill isHidden];
    if (!r217) goto label_0x1895c8;
    goto label_0x1895e4;

label_0x1895c8: ;
    r218 = [self->_syncBadgePill setFrame:CGRectMake(d0, d1, 72, 18)];
    r219 = [self->_syncBadgePill isHidden];
    r220 = [self->_nicknameLabel setFrame:CGRectMake(22, d1, 72, 24)];
    if ((0x87e810 & 1)) goto label_0x189634;
    r221 = [self->_douyinIDButton setFrame:CGRectMake(22, (((d8 + 22) + 24) + 2), 72, 17)];

label_0x189634: ;
    if (d3 <= 0.0) goto label_0x189658;
    r222 = [self->_tagsContainerView setFrame:CGRectMake(6, (d8 + 6), d2, d3)];

label_0x189658: ;
    r223 = [(id)r1 showHairline];
    if (!r223) goto label_0x189690;
    r224 = [self->_syncHairline setFrame:CGRectMake(28, ((d0 + d1) + 5), d2, 0.7)];

label_0x189690: ;
    if (d14 <= 0.0) goto label_0x1896f4;
    r225 = [self->_syncSongBar isHidden];
    r226 = [self->_syncSongBar isHidden];
    if ((r226 & 1)) goto label_0x1896d4;
    r227 = [self->_syncSongBar setFrame:CGRectMake(30, 0.0, 2.5, d3)];

label_0x1896d4: ;
    r228 = [self->_bioView setFrame:CGRectMake((d11 + 28), d1, (d12 - d11), d3)];

label_0x1896f4: ;
    if (r125 != 5) goto label_0x1897d8;
    r229 = [UIBezierPath bezierPath];
    r230 = [(id)r229 moveToPoint:v2];
    r231 = [(id)r229 addLineToPoint:v2];
    r232 = [(id)r229 CGPath];
    r233 = [self->_syncDashLayer setPath:r232];
    r234 = [self->_statsInnerStrip setFrame:CGRectMake(28, d1, d2, d3)];
    r235 = [self layoutThreeColumnStatsInRect:r232];
    r236 = [(id)r1 showBarcode];
    if (!r236) goto label_0x1897d0;
    r237 = DY_SDK_CALL(CGRectGetMaxY, r236, r232);
    r238 = [self->_syncBarcodeView setFrame:CGRectMake(28, (28 + 8), 148, 13)];
    goto label_0x18980c;
    r239 = [self->_statsGlassBar setFrame:CGRectMake(14, (28 + 8), 148, 13)];
    r240 = [self->_statsOrbitalGlowView setFrame:CGRectMake(14, (28 + 8), 148, 13)];
    r241 = [self layoutThreeColumnStatsInRect:r232];
    goto label_0x1892dc;

label_0x188310: ;
label_0x188360: ;
label_0x1887ec: ;
label_0x1888ac: ;
label_0x188b68: ;
label_0x188c2c: ;
label_0x188d64: ;
label_0x188f0c: ;
label_0x188fd8: ;
label_0x1895e4: ;
label_0x1897d0: ;
label_0x1897d8: ;
label_0x18980c: ;
    return (double)DYVal();
}

// [0x189820..0x18984c]
- (void)tapAvatar {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailHeaderDidTapAvatar];
    return;
}

// [0x18984c..0x1898c4]
- (void)tapDouyinID {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self->_snapshot douyinID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x1898bc;
    r3 = [self delegate];
    r4 = [self->_snapshot douyinID];
    r5 = [(id)r3 userDetailHeaderDidTapCopyDouyinID:r4];
    return;

label_0x1898bc: ;
    return;
}

// [0x1898c4..0x189904]
- (void)tapStat:(id)tapStat {
    DYVal r1, r2, r3;
    r1 = [self delegate];
    r2 = [tapStat tag];
    r3 = [(id)r1 userDetailHeaderDidTapStatAtIndex:r2];
    return;
}

// [0x189904..0x189930]
- (void)tapFollow {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailHeaderDidTapFollow];
    return;
}

// [0x189930..0x18995c]
- (void)tapMessage {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailHeaderDidTapMessage];
    return;
}

// [0x18995c..0x189988]
- (void)tapUrge {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailHeaderDidTapUrge];
    return;
}

// [0x189988..0x189a00]
- (void)tapAux {
    DYVal r1, r2, r3, r4, r5;
    if (self->_detailStyle != 2) goto label_0x1899dc;
    r1 = [self->_snapshot canShowUrgeButton];
    if (!r1) goto label_0x1899dc;
    r2 = [self delegate];
    r3 = [(id)r2 userDetailHeaderDidTapUrge];
    goto label_0x1899f4;

label_0x1899dc: ;
    r4 = [(id)r2 delegate];
    r5 = [(id)r4 userDetailHeaderDidTapRecommend];

label_0x1899f4: ;
    return;
}

// [0x189a00..0x189a78]
- (void)tapExtension {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = [self->_snapshot extensionItems];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x189a70;
    r3 = [self delegate];
    r4 = [self->_extensionGlass frame];
    r5 = [(id)r3 userDetailHeaderDidTapExtensionFromAnchorRect:v2];
    return;

label_0x189a70: ;
    return;
}

// [0x189a78..0x189a94]
- (id)delegate {
    return self->_delegate;
}

// [0x189a94..0x189aa4]
- (void)setDelegate:(id)delegate {
    self->_delegate = delegate;
    return;
}

// [0x189aa4..0x189ab0]
- (NSInteger)detailStyle {
    return self->_detailStyle;
}

// [0x189ab0..0x189abc]
- (NSInteger)syncedProfileMode {
    return self->_syncedProfileMode;
}

// [0x189abc..0x189ac8]
- (id)snapshot {
    return self->_snapshot;
}

// [0x189ac8..0x189af4]
- (void)setSnapshot:(id)snapshot {
    self->_snapshot = snapshot;
    return;
}

// [0x189af4..0x189b00]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x189b00..0x189b0c]
- (id)appliedUserID {
    return self->_appliedUserID;
}

// [0x189b0c..0x189b18]
- (void)setAppliedUserID:(id)appliedUserID {
    self->_appliedUserID = appliedUserID;
    return;
}

// [0x189b18..0x189b24]
- (id)appliedAvatarURL {
    return self->_appliedAvatarURL;
}

// [0x189b24..0x189b30]
- (void)setAppliedAvatarURL:(id)appliedAvatarURL {
    self->_appliedAvatarURL = appliedAvatarURL;
    return;
}

// [0x189b30..0x189b3c]
- (id)lastContentSignature {
    return self->_lastContentSignature;
}

// [0x189b3c..0x189b48]
- (void)setLastContentSignature:(id)lastContentSignature {
    self->_lastContentSignature = lastContentSignature;
    return;
}

// [0x189b48..0x189b54]
- (id)bentoCard {
    return self->_bentoCard;
}

// [0x189b54..0x189b80]
- (void)setBentoCard:(id)bentoCard {
    self->_bentoCard = bentoCard;
    return;
}

// [0x189b80..0x189b8c]
- (id)syncBackDeck1 {
    return self->_syncBackDeck1;
}

// [0x189b8c..0x189bb8]
- (void)setSyncBackDeck1:(id)syncBackDeck1 {
    self->_syncBackDeck1 = syncBackDeck1;
    return;
}

// [0x189bb8..0x189bc4]
- (id)syncBackDeck2 {
    return self->_syncBackDeck2;
}

// [0x189bc4..0x189bf0]
- (void)setSyncBackDeck2:(id)syncBackDeck2 {
    self->_syncBackDeck2 = syncBackDeck2;
    return;
}

// [0x189bf0..0x189bfc]
- (id)syncSecondTier {
    return self->_syncSecondTier;
}

// [0x189bfc..0x189c28]
- (void)setSyncSecondTier:(id)syncSecondTier {
    self->_syncSecondTier = syncSecondTier;
    return;
}

// [0x189c28..0x189c34]
- (id)syncPolaroidMat {
    return self->_syncPolaroidMat;
}

// [0x189c34..0x189c60]
- (void)setSyncPolaroidMat:(id)syncPolaroidMat {
    self->_syncPolaroidMat = syncPolaroidMat;
    return;
}

// [0x189c60..0x189c6c]
- (id)syncVinylDisc {
    return self->_syncVinylDisc;
}

// [0x189c6c..0x189c98]
- (void)setSyncVinylDisc:(id)syncVinylDisc {
    self->_syncVinylDisc = syncVinylDisc;
    return;
}

// [0x189c98..0x189ca4]
- (id)syncVinylCenter {
    return self->_syncVinylCenter;
}

// [0x189ca4..0x189cd0]
- (void)setSyncVinylCenter:(id)syncVinylCenter {
    self->_syncVinylCenter = syncVinylCenter;
    return;
}

// [0x189cd0..0x189cdc]
- (id)syncStampLabel {
    return self->_syncStampLabel;
}

// [0x189cdc..0x189d08]
- (void)setSyncStampLabel:(id)syncStampLabel {
    self->_syncStampLabel = syncStampLabel;
    return;
}

// [0x189d08..0x189d14]
- (id)syncDashLayer {
    return self->_syncDashLayer;
}

// [0x189d14..0x189d40]
- (void)setSyncDashLayer:(id)syncDashLayer {
    self->_syncDashLayer = syncDashLayer;
    return;
}

// [0x189d40..0x189d4c]
- (id)syncBarcodeView {
    return self->_syncBarcodeView;
}

// [0x189d4c..0x189d78]
- (void)setSyncBarcodeView:(id)syncBarcodeView {
    self->_syncBarcodeView = syncBarcodeView;
    return;
}

// [0x189d78..0x189d84]
- (id)syncSpineLabel {
    return self->_syncSpineLabel;
}

// [0x189d84..0x189db0]
- (void)setSyncSpineLabel:(id)syncSpineLabel {
    self->_syncSpineLabel = syncSpineLabel;
    return;
}

// [0x189db0..0x189dbc]
- (id)syncFilmTop {
    return self->_syncFilmTop;
}

// [0x189dbc..0x189de8]
- (void)setSyncFilmTop:(id)syncFilmTop {
    self->_syncFilmTop = syncFilmTop;
    return;
}

// [0x189de8..0x189df4]
- (id)syncFilmBottom {
    return self->_syncFilmBottom;
}

// [0x189df4..0x189e20]
- (void)setSyncFilmBottom:(id)syncFilmBottom {
    self->_syncFilmBottom = syncFilmBottom;
    return;
}

// [0x189e20..0x189e2c]
- (id)syncHairline {
    return self->_syncHairline;
}

// [0x189e2c..0x189e58]
- (void)setSyncHairline:(id)syncHairline {
    self->_syncHairline = syncHairline;
    return;
}

// [0x189e58..0x189e64]
- (id)syncHudTop {
    return self->_syncHudTop;
}

// [0x189e64..0x189e90]
- (void)setSyncHudTop:(id)syncHudTop {
    self->_syncHudTop = syncHudTop;
    return;
}

// [0x189e90..0x189e9c]
- (id)syncHudRuler {
    return self->_syncHudRuler;
}

// [0x189e9c..0x189ec8]
- (void)setSyncHudRuler:(id)syncHudRuler {
    self->_syncHudRuler = syncHudRuler;
    return;
}

// [0x189ec8..0x189ed4]
- (id)syncLeicaBrackets {
    return self->_syncLeicaBrackets;
}

// [0x189ed4..0x189f00]
- (void)setSyncLeicaBrackets:(id)syncLeicaBrackets {
    self->_syncLeicaBrackets = syncLeicaBrackets;
    return;
}

// [0x189f00..0x189f0c]
- (id)syncGalleryPillar {
    return self->_syncGalleryPillar;
}

// [0x189f0c..0x189f38]
- (void)setSyncGalleryPillar:(id)syncGalleryPillar {
    self->_syncGalleryPillar = syncGalleryPillar;
    return;
}

// [0x189f38..0x189f44]
- (id)syncGalleryGrad {
    return self->_syncGalleryGrad;
}

// [0x189f44..0x189f70]
- (void)setSyncGalleryGrad:(id)syncGalleryGrad {
    self->_syncGalleryGrad = syncGalleryGrad;
    return;
}

// [0x189f70..0x189f7c]
- (id)syncSongSeal {
    return self->_syncSongSeal;
}

// [0x189f7c..0x189fa8]
- (void)setSyncSongSeal:(id)syncSongSeal {
    self->_syncSongSeal = syncSongSeal;
    return;
}

// [0x189fa8..0x189fb4]
- (id)syncSongBar {
    return self->_syncSongBar;
}

// [0x189fb4..0x189fe0]
- (void)setSyncSongBar:(id)syncSongBar {
    self->_syncSongBar = syncSongBar;
    return;
}

// [0x189fe0..0x189fec]
- (id)syncDarkIsland {
    return self->_syncDarkIsland;
}

// [0x189fec..0x18a018]
- (void)setSyncDarkIsland:(id)syncDarkIsland {
    self->_syncDarkIsland = syncDarkIsland;
    return;
}

// [0x18a018..0x18a024]
- (id)syncPolaroidBack {
    return self->_syncPolaroidBack;
}

// [0x18a024..0x18a050]
- (void)setSyncPolaroidBack:(id)syncPolaroidBack {
    self->_syncPolaroidBack = syncPolaroidBack;
    return;
}

// [0x18a050..0x18a05c]
- (id)syncBadgePill {
    return self->_syncBadgePill;
}

// [0x18a05c..0x18a088]
- (void)setSyncBadgePill:(id)syncBadgePill {
    self->_syncBadgePill = syncBadgePill;
    return;
}

// [0x18a088..0x18a094]
- (id)syncAuroraHalo {
    return self->_syncAuroraHalo;
}

// [0x18a094..0x18a0c0]
- (void)setSyncAuroraHalo:(id)syncAuroraHalo {
    self->_syncAuroraHalo = syncAuroraHalo;
    return;
}

// [0x18a0c0..0x18a0cc]
- (id)syncAuroraGrad {
    return self->_syncAuroraGrad;
}

// [0x18a0cc..0x18a0f8]
- (void)setSyncAuroraGrad:(id)syncAuroraGrad {
    self->_syncAuroraGrad = syncAuroraGrad;
    return;
}

// [0x18a0f8..0x18a104]
- (id)avatarControl {
    return self->_avatarControl;
}

// [0x18a104..0x18a130]
- (void)setAvatarControl:(id)avatarControl {
    self->_avatarControl = avatarControl;
    return;
}

// [0x18a130..0x18a13c]
- (id)storyRingLayer {
    return self->_storyRingLayer;
}

// [0x18a13c..0x18a168]
- (void)setStoryRingLayer:(id)storyRingLayer {
    self->_storyRingLayer = storyRingLayer;
    return;
}

// [0x18a168..0x18a174]
- (id)storyRingMask {
    return self->_storyRingMask;
}

// [0x18a174..0x18a1a0]
- (void)setStoryRingMask:(id)storyRingMask {
    self->_storyRingMask = storyRingMask;
    return;
}

// [0x18a1a0..0x18a1ac]
- (id)avatarImageView {
    return self->_avatarImageView;
}

// [0x18a1ac..0x18a1d8]
- (void)setAvatarImageView:(id)avatarImageView {
    self->_avatarImageView = avatarImageView;
    return;
}

// [0x18a1d8..0x18a1e4]
- (id)nicknameLabel {
    return self->_nicknameLabel;
}

// [0x18a1e4..0x18a210]
- (void)setNicknameLabel:(id)nicknameLabel {
    self->_nicknameLabel = nicknameLabel;
    return;
}

// [0x18a210..0x18a21c]
- (id)douyinIDButton {
    return self->_douyinIDButton;
}

// [0x18a21c..0x18a248]
- (void)setDouyinIDButton:(id)douyinIDButton {
    self->_douyinIDButton = douyinIDButton;
    return;
}

// [0x18a248..0x18a254]
- (id)bioView {
    return self->_bioView;
}

// [0x18a254..0x18a280]
- (void)setBioView:(id)bioView {
    self->_bioView = bioView;
    return;
}

// [0x18a280..0x18a28c]
- (id)tagsContainerView {
    return self->_tagsContainerView;
}

// [0x18a28c..0x18a2b8]
- (void)setTagsContainerView:(id)tagsContainerView {
    self->_tagsContainerView = tagsContainerView;
    return;
}

// [0x18a2b8..0x18a2c4]
- (id)tagLabels {
    return self->_tagLabels;
}

// [0x18a2c4..0x18a2f0]
- (void)setTagLabels:(id)tagLabels {
    self->_tagLabels = tagLabels;
    return;
}

// [0x18a2f0..0x18a2fc]
- (id)inlineUrgeGlass {
    return self->_inlineUrgeGlass;
}

// [0x18a2fc..0x18a328]
- (void)setInlineUrgeGlass:(id)inlineUrgeGlass {
    self->_inlineUrgeGlass = inlineUrgeGlass;
    return;
}

// [0x18a328..0x18a334]
- (id)inlineUrgeButton {
    return self->_inlineUrgeButton;
}

// [0x18a334..0x18a360]
- (void)setInlineUrgeButton:(id)inlineUrgeButton {
    self->_inlineUrgeButton = inlineUrgeButton;
    return;
}

// [0x18a360..0x18a36c]
- (id)cinemaActionDock {
    return self->_cinemaActionDock;
}

// [0x18a36c..0x18a398]
- (void)setCinemaActionDock:(id)cinemaActionDock {
    self->_cinemaActionDock = cinemaActionDock;
    return;
}

// [0x18a398..0x18a3a4]
- (id)statsGlassBar {
    return self->_statsGlassBar;
}

// [0x18a3a4..0x18a3d0]
- (void)setStatsGlassBar:(id)statsGlassBar {
    self->_statsGlassBar = statsGlassBar;
    return;
}

// [0x18a3d0..0x18a3dc]
- (id)statsOrbitalGlowView {
    return self->_statsOrbitalGlowView;
}

// [0x18a3dc..0x18a408]
- (void)setStatsOrbitalGlowView:(id)statsOrbitalGlowView {
    self->_statsOrbitalGlowView = statsOrbitalGlowView;
    return;
}

// [0x18a408..0x18a414]
- (id)statsInnerStrip {
    return self->_statsInnerStrip;
}

// [0x18a414..0x18a440]
- (void)setStatsInnerStrip:(id)statsInnerStrip {
    self->_statsInnerStrip = statsInnerStrip;
    return;
}

// [0x18a440..0x18a44c]
- (id)statControls {
    return self->_statControls;
}

// [0x18a44c..0x18a478]
- (void)setStatControls:(id)statControls {
    self->_statControls = statControls;
    return;
}

// [0x18a478..0x18a484]
- (id)statNumLabels {
    return self->_statNumLabels;
}

// [0x18a484..0x18a4b0]
- (void)setStatNumLabels:(id)statNumLabels {
    self->_statNumLabels = statNumLabels;
    return;
}

// [0x18a4b0..0x18a4bc]
- (id)statTitleLabels {
    return self->_statTitleLabels;
}

// [0x18a4bc..0x18a4e8]
- (void)setStatTitleLabels:(id)statTitleLabels {
    self->_statTitleLabels = statTitleLabels;
    return;
}

// [0x18a4e8..0x18a4f4]
- (id)statDividers {
    return self->_statDividers;
}

// [0x18a4f4..0x18a520]
- (void)setStatDividers:(id)statDividers {
    self->_statDividers = statDividers;
    return;
}

// [0x18a520..0x18a52c]
- (id)followGlass {
    return self->_followGlass;
}

// [0x18a52c..0x18a558]
- (void)setFollowGlass:(id)followGlass {
    self->_followGlass = followGlass;
    return;
}

// [0x18a558..0x18a564]
- (id)followButton {
    return self->_followButton;
}

// [0x18a564..0x18a590]
- (void)setFollowButton:(id)followButton {
    self->_followButton = followButton;
    return;
}

// [0x18a590..0x18a59c]
- (id)messageGlass {
    return self->_messageGlass;
}

// [0x18a59c..0x18a5c8]
- (void)setMessageGlass:(id)messageGlass {
    self->_messageGlass = messageGlass;
    return;
}

// [0x18a5c8..0x18a5d4]
- (id)messageButton {
    return self->_messageButton;
}

// [0x18a5d4..0x18a600]
- (void)setMessageButton:(id)messageButton {
    self->_messageButton = messageButton;
    return;
}

// [0x18a600..0x18a60c]
- (id)auxGlass {
    return self->_auxGlass;
}

// [0x18a60c..0x18a638]
- (void)setAuxGlass:(id)auxGlass {
    self->_auxGlass = auxGlass;
    return;
}

// [0x18a638..0x18a644]
- (id)auxButton {
    return self->_auxButton;
}

// [0x18a644..0x18a670]
- (void)setAuxButton:(id)auxButton {
    self->_auxButton = auxButton;
    return;
}

// [0x18a670..0x18a67c]
- (id)extensionGlass {
    return self->_extensionGlass;
}

// [0x18a67c..0x18a6a8]
- (void)setExtensionGlass:(id)extensionGlass {
    self->_extensionGlass = extensionGlass;
    return;
}

// [0x18a6a8..0x18a6b4]
- (id)extensionButton {
    return self->_extensionButton;
}

// [0x18a6b4..0x18a6e0]
- (void)setExtensionButton:(id)extensionButton {
    self->_extensionButton = extensionButton;
    return;
}

// [0x18a6e0..0x18a860]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
