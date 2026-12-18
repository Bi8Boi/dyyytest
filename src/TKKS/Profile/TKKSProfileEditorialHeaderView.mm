// ============================================================================
//  TKKSProfileEditorialHeaderView.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileEditorialHeaderView : UIView
//  Layout    : Binary Class @ 0x882578 | Instance Size: 496 bytes
//  Members   : 61 ivars, 61 properties, 143 methods, 2 helper/hook funcs
//  Class Refs: CABasicAnimation, CAGradientLayer, CAShapeLayer, NSArray, NSAttributedString, NSDictionary, NSLayoutConstraint, NSMutableArray (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1647dc..0x16484c] // Refs: NSProcessInfo
DYVal hook_or_fn_0x1647dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x28) openMention];
    if (!r1) goto label_0x164834;
    r2 = [NSProcessInfo processInfo];
    r3 = [(id)r2 systemUptime];
    r4 = (r1[0x10])(r1, arg0[0x20], arg2, arg3);

label_0x164834: ;
    return (r1 != 0);
}

// [0x16f074..0x16f160] // Refs: UIColor
DYVal hook_or_fn_0x16f074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4, v5;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r2 = [(id)r1 CGColor];
    r3 = [(id)arg0 layer];
    r4 = [(id)r3 setShadowColor:r2];
    r5 = [(id)arg0 layer];
    r6 = [(id)r5 setShadowOpacity:r2];
    r7 = [(id)arg0 layer];
    r8 = [(id)r7 setShadowRadius:r2];
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 setShadowOffset:r2];
    r11 = [(id)arg0 layer];
    r12 = [(id)r11 setMasksToBounds:0];
    return r11;
}

#pragma mark - @implementation TKKSProfileEditorialHeaderView

@implementation TKKSProfileEditorialHeaderView

// [0x16484c..0x164898]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x16488c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setupUI];

label_0x16488c: ;
    return r1;
}

// [0x164898..0x164940]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    r1 = [super hitTest:hitTest withEvent:withEvent];

label_0x1648e4: ;
    if (!r1) goto label_0x164928;
    if (r1 == self) goto label_0x164928;
    r2 = [UIControl class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x164920;
    r4 = [(id)r1 superview];
    goto label_0x1648e4;
    return r1;

label_0x164920: ;
label_0x164928: ;
    return (id)DYVal();
}

// [0x164940..0x165c28]
- (void)setupUI {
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
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252;
    DYVal local_0x60, local_0x88, local_0x90, local_0xb0, local_0xd0;
    DYVal stack_chk_guard, v29, v30;
    double d2 = 0.0, d3 = 0.0;
    r1 = [[UIControl alloc] init];
    self->_avatarControl = r1;
    r2 = [self->_avatarControl setIsAccessibilityElement:1];
    r3 = [self->_avatarControl setAccessibilityLabel:@"头像，编辑资料"];
    r4 = [self->_avatarControl setAccessibilityTraits:(*UIAccessibilityTraitButton)];
    r5 = [self->_avatarControl addTarget:self action:@selector(onTapAvatar) forControlEvents:64];
    r6 = [self addSubview:self->_avatarControl];
    r7 = [[UIView alloc] init];
    self->_avatarRingView = r7;
    r8 = [self->_avatarRingView setUserInteractionEnabled:0];
    r9 = [UIColor blackColor];
    r10 = [(id)r9 CGColor];
    r11 = [self->_avatarRingView layer];
    r12 = [(id)r11 setShadowColor:r10];
    r13 = [self->_avatarRingView layer];
    r14 = [(id)r13 setShadowOpacity:r10];
    r15 = [self->_avatarRingView layer];
    r16 = [(id)r15 setShadowRadius:r10];
    r17 = [self->_avatarRingView layer];
    r18 = [(id)r17 setShadowOffset:r10];
    r19 = [self->_avatarControl addSubview:self->_avatarRingView];
    r20 = CAGradientLayer.layer;
    self->_avatarRingGradient = r20;
    r21 = [UIColor colorWithWhite:self->_avatarRingView alpha:@selector(onTapAvatar)];
    r22 = [(id)r21 CGColor];
    r23 = [UIColor colorWithWhite:self->_avatarRingView alpha:@selector(onTapAvatar)];
    r24 = [(id)r23 CGColor];
    r25 = [NSArray arrayWithObjects:(v29 - 0xa0) count:2];
    r26 = [self->_avatarRingGradient setColors:r25];
    r27 = [self->_avatarRingGradient setStartPoint:r25];
    r28 = [self->_avatarRingGradient setEndPoint:r25];
    r29 = [self->_avatarRingView layer];
    r30 = [(id)r29 addSublayer:self->_avatarRingGradient];
    r31 = [[UIImageView alloc] init];
    self->_avatarImageView = r31;
    r32 = [self->_avatarImageView setContentMode:2];
    r33 = [self->_avatarImageView setClipsToBounds:1];
    r34 = [self->_avatarImageView setUserInteractionEnabled:0];
    r35 = [self->_avatarRingView addSubview:self->_avatarImageView];
    r36 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_avatarImageView tintAlpha:2];
    self->_avatarPlusBadge = r36;
    r37 = [self->_avatarPlusBadge setInteractiveGlass:1];
    r38 = [self->_avatarPlusBadge setUserInteractionEnabled:1];
    r39 = [self addSubview:self->_avatarPlusBadge];
    r40 = [UIButton buttonWithType:0];
    self->_avatarPlusButton = r40;
    r41 = [self->_avatarPlusButton setTranslatesAutoresizingMaskIntoConstraints:0];
    r42 = [self->_avatarPlusButton setAccessibilityLabel:@"发日常"];
    r43 = [self->_avatarPlusButton addTarget:self action:@selector(onTapAvatarPlus) forControlEvents:64];
    r44 = [self->_avatarPlusBadge contentView];
    r45 = [(id)r44 addSubview:self->_avatarPlusButton];
    r46 = [self->_avatarPlusButton topAnchor];
    r47 = [self->_avatarPlusBadge contentView];
    r48 = [(id)r47 topAnchor];
    r49 = [(id)r48 constraintEqualToAnchor:self->_avatarPlusButton];
    r50 = [self->_avatarPlusButton bottomAnchor];
    r51 = [self->_avatarPlusBadge contentView];
    r52 = [(id)r51 bottomAnchor];
    r53 = [(id)r52 constraintEqualToAnchor:self->_avatarPlusButton];
    r54 = [self->_avatarPlusButton leadingAnchor];
    r55 = [self->_avatarPlusBadge contentView];
    r56 = [(id)r55 leadingAnchor];
    r57 = [(id)r54 constraintEqualToAnchor:r56];
    r58 = [self->_avatarPlusButton trailingAnchor];
    r59 = [self->_avatarPlusBadge contentView];
    r60 = [(id)r59 trailingAnchor];
    r61 = [(id)r58 constraintEqualToAnchor:r60];
    r62 = [NSArray arrayWithObjects:(v29 - 0xc0) count:4];
    r63 = [NSLayoutConstraint activateConstraints:r62];
    r64 = [[UILabel alloc] init];
    self->_avatarPlusLabel = r64;
    r65 = [self->_avatarPlusLabel setTranslatesAutoresizingMaskIntoConstraints:0];
    r66 = [self->_avatarPlusLabel setUserInteractionEnabled:0];
    r67 = [self->_avatarPlusLabel setText:@"+"];
    r68 = [UIFont systemFontOfSize:@"+" weight:4];
    r69 = [self->_avatarPlusLabel setFont:r68];
    r70 = [UIColor whiteColor];
    r71 = [self->_avatarPlusLabel setTextColor:r70];
    r72 = [self->_avatarPlusLabel setTextAlignment:1];
    r73 = [self->_avatarPlusButton addSubview:self->_avatarPlusLabel];
    r74 = [self->_avatarPlusLabel centerXAnchor];
    r75 = [self->_avatarPlusButton centerXAnchor];
    r76 = [(id)r74 constraintEqualToAnchor:r75];
    r77 = [self->_avatarPlusLabel centerYAnchor];
    r78 = [self->_avatarPlusButton centerYAnchor];
    r79 = [(id)r77 constraintEqualToAnchor:r78 constant:4];
    r80 = [NSArray arrayWithObjects:(v29 - 0xd0) count:2];
    r81 = [NSLayoutConstraint activateConstraints:r80];
    r82 = [[UILabel alloc] init];
    self->_nicknameLabel = r82;
    r83 = [UIFont systemFontOfSize:r80 weight:2];
    r84 = [self->_nicknameLabel setFont:r83];
    r85 = [UIColor whiteColor];
    r86 = [self->_nicknameLabel setTextColor:r85];
    r87 = [self->_nicknameLabel setTextAlignment:1];
    r88 = [self->_nicknameLabel setLineBreakMode:4];
    r89 = hook_or_fn_0x16f074(self->_nicknameLabel, v30, 4, 2);
    r90 = [self addSubview:self->_nicknameLabel];
    r91 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_nicknameLabel tintAlpha:2];
    self->_editPillCard = r91;
    r92 = [self->_editPillCard setInteractiveGlass:1];
    r93 = [self addSubview:self->_editPillCard];
    r94 = [UIButton buttonWithType:1];
    self->_editPillButton = r94;
    r95 = [self->_editPillButton setTranslatesAutoresizingMaskIntoConstraints:0];
    r96 = [self->_editPillButton setTitle:@"编辑" forState:0];
    r97 = [UIColor colorWithWhite:@"编辑" alpha:0];
    r98 = [self->_editPillButton setTitleColor:r97 forState:0];
    r99 = [UIFont systemFontOfSize:r97 weight:0];
    r100 = [self->_editPillButton titleLabel];
    r101 = [(id)r100 setFont:r99];
    r102 = [self->_editPillButton addTarget:self action:@selector(onTapEditProfile) forControlEvents:64];
    r103 = [self->_editPillCard contentView];
    r104 = [(id)r103 addSubview:self->_editPillButton];
    r105 = [self->_editPillButton topAnchor];
    r106 = [self->_editPillCard contentView];
    r107 = [(id)r106 topAnchor];
    r108 = [(id)r107 constraintEqualToAnchor:self->_editPillButton];
    r109 = [self->_editPillButton bottomAnchor];
    r110 = [self->_editPillCard contentView];
    r111 = [(id)r110 bottomAnchor];
    r112 = [(id)r111 constraintEqualToAnchor:self->_editPillButton];
    r113 = [self->_editPillButton leadingAnchor];
    r114 = [self->_editPillCard contentView];
    r115 = [(id)r114 leadingAnchor];
    r116 = [(id)r113 constraintEqualToAnchor:r115];
    r117 = [self->_editPillButton trailingAnchor];
    r118 = [self->_editPillCard contentView];
    r119 = [(id)r118 trailingAnchor];
    r120 = [(id)r117 constraintEqualToAnchor:r119];
    r121 = [NSArray arrayWithObjects:&local_0xd0 count:4];
    r122 = [NSLayoutConstraint activateConstraints:r121];
    r123 = [[TKKSGlassCardView alloc] initWithCornerRadius:r121 tintAlpha:4];
    self->_accountSwitchCard = r123;
    r124 = [self->_accountSwitchCard setInteractiveGlass:1];
    r125 = [self addSubview:self->_accountSwitchCard];
    r126 = [UIButton buttonWithType:1];
    self->_accountSwitchButton = r126;
    r127 = [self->_accountSwitchButton setTranslatesAutoresizingMaskIntoConstraints:0];
    r128 = [UIColor whiteColor];
    r129 = [self->_accountSwitchButton setTintColor:r128];
    r130 = [self->_accountSwitchButton setAccessibilityLabel:@"切换账号"];
    r131 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:4];
    r132 = [UIImage systemImageNamed:@"chevron.down" withConfiguration:r131];
    r133 = [self->_accountSwitchButton setImage:r132 forState:0];
    r134 = [self->_accountSwitchButton addTarget:self action:@selector(onTapAccountSwitch) forControlEvents:64];
    r135 = [self->_accountSwitchCard contentView];
    r136 = [(id)r135 addSubview:self->_accountSwitchButton];
    r137 = [self->_accountSwitchButton topAnchor];
    r138 = [self->_accountSwitchCard contentView];
    r139 = [(id)r138 topAnchor];
    r140 = [(id)r139 constraintEqualToAnchor:self->_accountSwitchButton];
    r141 = [self->_accountSwitchButton bottomAnchor];
    r142 = [self->_accountSwitchCard contentView];
    r143 = [(id)r142 bottomAnchor];
    r144 = [(id)r143 constraintEqualToAnchor:self->_accountSwitchButton];
    r145 = [self->_accountSwitchButton leadingAnchor];
    r146 = [self->_accountSwitchCard contentView];
    r147 = [(id)r146 leadingAnchor];
    r148 = [(id)r145 constraintEqualToAnchor:r147];
    r149 = [self->_accountSwitchButton trailingAnchor];
    r150 = [self->_accountSwitchCard contentView];
    r151 = [(id)r150 trailingAnchor];
    r152 = [(id)r149 constraintEqualToAnchor:r151];
    r153 = [NSArray arrayWithObjects:&local_0xb0 count:4];
    r154 = [NSLayoutConstraint activateConstraints:r153];
    r155 = [[UILabel alloc] init];
    self->_douyinIDLabel = r155;
    r156 = [UIFont monospacedDigitSystemFontOfSize:r153 weight:4];
    r157 = [self->_douyinIDLabel setFont:r156];
    r158 = [UIColor colorWithWhite:r156 alpha:4];
    r159 = [self->_douyinIDLabel setTextColor:r158];
    r160 = [self->_douyinIDLabel setTextAlignment:1];
    r161 = hook_or_fn_0x16f074(self->_douyinIDLabel, v30, 1, 4);
    r162 = [self addSubview:self->_douyinIDLabel];
    r163 = [[TKKSProfileBioView alloc] initWithFrame:CGRectMake(1, 3, d2, d3)];
    self->_bioView = r163;
    *&local_0x88 = /* weak */ self;
    r164 = [self->_bioView setOpenMention:&local_0x60];
    r165 = [self->_bioView applyLegibleShadowOpacity:&local_0x60 radius:4];
    r166 = [self addSubview:self->_bioView];
    r167 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_bioView tintAlpha:4];
    self->_locationCard = r167;
    r168 = [self addSubview:self->_locationCard];
    r169 = [[UILabel alloc] init];
    self->_locationLabel = r169;
    r170 = [self->_locationLabel setTranslatesAutoresizingMaskIntoConstraints:0];
    r171 = [UIFont systemFontOfSize:0 weight:4];
    r172 = [self->_locationLabel setFont:r171];
    r173 = [UIColor colorWithWhite:r171 alpha:4];
    r174 = [self->_locationLabel setTextColor:r173];
    r175 = [self->_locationLabel setTextAlignment:1];
    r176 = [self->_locationCard contentView];
    r177 = [(id)r176 addSubview:self->_locationLabel];
    r178 = [self->_locationLabel centerXAnchor];
    r179 = [self->_locationCard contentView];
    r180 = [(id)r179 centerXAnchor];
    r181 = [(id)r180 constraintEqualToAnchor:self->_locationLabel];
    r182 = [self->_locationLabel centerYAnchor];
    r183 = [self->_locationCard contentView];
    r184 = [(id)r183 centerYAnchor];
    r185 = [(id)r184 constraintEqualToAnchor:self->_locationLabel];
    r186 = [self->_locationLabel leadingAnchor];
    r187 = [self->_locationCard contentView];
    r188 = [(id)r187 leadingAnchor];
    r189 = [(id)r186 constraintGreaterThanOrEqualToAnchor:r188 constant:4];
    r190 = [self->_locationLabel trailingAnchor];
    r191 = [self->_locationCard contentView];
    r192 = [(id)r191 trailingAnchor];
    r193 = [(id)r190 constraintLessThanOrEqualToAnchor:r192 constant:4];
    r194 = [NSArray arrayWithObjects:&local_0x90 count:4];
    r195 = [NSLayoutConstraint activateConstraints:r194];
    r196 = [[TKKSGlassCardView alloc] initWithCornerRadius:r194 tintAlpha:4];
    self->_statsCard = r196;
    r197 = [self->_statsCard setInteractiveGlass:1];
    r198 = [self addSubview:self->_statsCard];
    r199 = [[TKKSOrbitalRimGlowView alloc] initWithCornerRadius:self->_statsCard];
    self->_statsOrbitalGlowView = r199;
    r200 = [self->_statsOrbitalGlowView setThemeZone:3];
    r201 = [self addSubview:self->_statsOrbitalGlowView];
    r202 = [NSMutableArray array];
    r203 = [NSMutableArray array];
    r204 = [NSMutableArray array];
    r205 = [NSMutableArray array];

label_0x165964: ;
    if (0 == 4) goto label_0x165b58;
    r206 = [[UIControl alloc] init];
    r207 = [(id)r206 setTag:0];
    r208 = [(id)r206 setIsAccessibilityElement:1];
    r209 = [@[@"获赞", @"互关", @"关注", @"粉丝"] objectAtIndexedSubscript:0];
    r210 = [(id)r206 setAccessibilityLabel:r209];
    r211 = [(id)r206 setAccessibilityTraits:(*UIAccessibilityTraitButton)];
    r212 = [(id)r206 addTarget:self action:@selector(onTapStatColumn:) forControlEvents:64];
    r213 = [self->_statsCard contentView];
    r214 = [(id)r213 addSubview:r206];
    r215 = [(id)r202 addObject:r206];
    r216 = [[UILabel alloc] init];
    r217 = [UIFont monospacedDigitSystemFontOfSize:r206 weight:@selector(onTapStatColumn:)];
    r218 = [(id)r216 setFont:r217];
    r219 = [UIColor whiteColor];
    r220 = [(id)r216 setTextColor:r219];
    r221 = [(id)r216 setTextAlignment:1];
    r222 = [(id)r216 setText:@"0"];
    r223 = [(id)r216 setAdjustsFontSizeToFitWidth:1];
    r224 = [(id)r216 setMinimumScaleFactor:1];
    r225 = [(id)r216 setUserInteractionEnabled:0];
    r226 = hook_or_fn_0x16f074(r216, 0, @selector(onTapStatColumn:));
    r227 = [(id)r206 addSubview:r216];
    r228 = [(id)r203 addObject:r216];
    r229 = [[UILabel alloc] init];
    r230 = [UIFont systemFontOfSize:r216 weight:@selector(onTapStatColumn:)];
    r231 = [(id)r229 setFont:r230];
    r232 = [UIColor colorWithWhite:r230 alpha:@selector(onTapStatColumn:)];
    r233 = [(id)r229 setTextColor:r232];
    r234 = [(id)r229 setTextAlignment:1];
    r235 = [@[@"获赞", @"互关", @"关注", @"粉丝"] objectAtIndexedSubscript:0];
    r236 = [(id)r229 setText:r235];
    r237 = [(id)r229 setUserInteractionEnabled:0];
    r238 = [(id)r206 addSubview:r229];
    r239 = [(id)r204 addObject:r229];
    if (!0) goto label_0x165b44;
    r240 = [[UIView alloc] init];
    r241 = [UIColor colorWithWhite:r229 alpha:@selector(onTapStatColumn:)];
    r242 = [(id)r240 setBackgroundColor:r241];
    r243 = [(id)r240 setUserInteractionEnabled:0];
    r244 = [self->_statsCard contentView];
    r245 = [(id)r244 addSubview:r240];
    r246 = [(id)r205 addObject:r240];
    goto label_0x165964;

label_0x165b58: ;
    r247 = [(id)r202 copy];
    self->_statControls = r247;
    r248 = [(id)r203 copy];
    self->_statValueLabels = r248;
    r249 = [(id)r204 copy];
    self->_statTitleLabels = r249;
    r250 = [(id)r205 copy];
    self->_statDividers = r250;
    r251 = [self setVisibleComponents:127];
    if ((*stack_chk_guard) != &local_0x60) goto label_0x165be8;
    return;

label_0x165be8: ;
    goto label_0x165c10;
    goto label_0x165c10;
    goto label_0x165c10;
    goto label_0x165c10;
    goto label_0x165c10;
    goto label_0x165c10;
    goto label_0x165c10;
    goto label_0x165c10;
    goto label_0x165c10;

label_0x165c10: ;
    goto label_0x165c24;
    r252 = __Unwind_Resume(&local_0x88);

label_0x165b44: ;
label_0x165c24: ;
    return;
}

// [0x165c28..0x166f04]
- (void)ensureExtendedModeDecorViews {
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
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305;
    DYVal local_0x10, local_0x28, local_0x40, local_0x58;
    DYVal stack_chk_guard, v2, v3, v4, v5;
    double d0 = 0.0, d2 = 0.0, d9 = 0.0;
    if (self->_bentoIdentityCard) goto label_0x165c7c;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_bentoIdentityCard = r1;
    r2 = [self->_bentoIdentityCard setUserInteractionEnabled:0];
    r3 = [self insertSubview:self->_bentoIdentityCard atIndex:0];

label_0x165c7c: ;
    if (self->_decorBackCard2) goto label_0x165cb0;
    r4 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_decorBackCard2 = r4;
    r5 = [self->_decorBackCard2 setUserInteractionEnabled:0];
    r6 = [self->_decorBackCard2 setHidden:1];
    r7 = [self insertSubview:self->_decorBackCard2 atIndex:0];

label_0x165cb0: ;
    if (self->_decorBackCard1) goto label_0x165ce8;
    r8 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_decorBackCard1 = r8;
    r9 = [self->_decorBackCard1 setUserInteractionEnabled:0];
    r10 = [self->_decorBackCard1 setHidden:1];
    r11 = [self insertSubview:self->_decorBackCard1 atIndex:1];

label_0x165ce8: ;
    if (self->_polaroidMatView) goto label_0x165dec;
    r12 = [[UIView alloc] init];
    self->_polaroidMatView = r12;
    r13 = [self->_polaroidMatView setUserInteractionEnabled:0];
    r14 = [UIColor colorWithWhite:0 alpha:v3];
    r15 = [self->_polaroidMatView setBackgroundColor:r14];
    r16 = [self->_polaroidMatView layer];
    r17 = [(id)r16 setCornerRadius:10];
    r18 = [UIColor blackColor];
    r19 = [(id)r18 CGColor];
    r20 = [self->_polaroidMatView layer];
    r21 = [(id)r20 setShadowColor:r19];
    r22 = [self->_polaroidMatView layer];
    r23 = [(id)r22 setShadowOpacity:r19];
    r24 = [self->_polaroidMatView layer];
    r25 = [(id)r24 setShadowRadius:r19];
    r26 = [self->_polaroidMatView layer];
    r27 = [(id)r26 setShadowOffset:r19];
    r28 = [self->_polaroidMatView setHidden:1];
    r29 = [self insertSubview:self->_polaroidMatView belowSubview:self->_avatarControl];

label_0x165dec: ;
    if (self->_vinylDiscView) goto label_0x165f50;
    r30 = [[UIView alloc] init];
    self->_vinylDiscView = r30;
    r31 = [self->_vinylDiscView setUserInteractionEnabled:0];
    r32 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r33 = [self->_vinylDiscView setBackgroundColor:r32];
    r34 = [self->_vinylDiscView layer];
    r35 = [(id)r34 setBorderWidth:2];
    r36 = [UIColor colorWithWhite:r32 alpha:v3];
    r37 = [(id)r36 CGColor];
    r38 = [self->_vinylDiscView layer];
    r39 = [(id)r38 setBorderColor:r37];
    r40 = [self->_vinylDiscView setHidden:1];
    r41 = [[UIView alloc] init];
    self->_vinylCenterDot = r41;
    r42 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r43 = [self->_vinylCenterDot setBackgroundColor:r42];
    r44 = [self->_vinylCenterDot layer];
    r45 = [(id)r44 setBorderWidth:2];
    r46 = [UIColor colorWithWhite:r42 alpha:v3];
    r47 = [(id)r46 CGColor];
    r48 = [self->_vinylCenterDot layer];
    r49 = [(id)r48 setBorderColor:r47];
    r50 = [self->_vinylDiscView addSubview:self->_vinylCenterDot];
    r51 = [self insertSubview:self->_vinylDiscView belowSubview:self->_avatarControl];

label_0x165f50: ;
    if (self->_ticketTopStampLabel) goto label_0x165fac;
    r52 = [[UILabel alloc] init];
    self->_ticketTopStampLabel = r52;
    r53 = [UIFont monospacedSystemFontOfSize:v2 weight:v3];
    r54 = [self->_ticketTopStampLabel setFont:r53];
    r55 = [self->_ticketTopStampLabel setText:@"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1"];
    r56 = [self->_ticketTopStampLabel setHidden:1];
    r57 = [self addSubview:self->_ticketTopStampLabel];

label_0x165fac: ;
    if (self->_ticketDashLayer) goto label_0x166024;
    r58 = CAShapeLayer.layer;
    self->_ticketDashLayer = r58;
    r59 = [UIColor clearColor];
    r60 = [(id)r59 CGColor];
    r61 = [self->_ticketDashLayer setFillColor:r60];
    r62 = [self->_ticketDashLayer setLineWidth:r60];
    r63 = [self->_ticketDashLayer setLineDashPattern:@[0x800f10, 0x800f10]];
    r64 = [self->_ticketDashLayer setHidden:1];
    r65 = [self layer];
    r66 = [(id)r65 addSublayer:self->_ticketDashLayer];

label_0x166024: ;
    if (self->_ticketBarcodeView) goto label_0x1660ec;
    r67 = [[UIView alloc] init];
    self->_ticketBarcodeView = r67;
    r68 = [self->_ticketBarcodeView setUserInteractionEnabled:0];
    r69 = [self->_ticketBarcodeView setHidden:1];

label_0x16606c: ;
    if (0 == 28) goto label_0x1660e0;
    r70 = [[UIView alloc] initWithFrame:CGRectMake(d0, 0.0, d2, 14)];
    r71 = [UIColor colorWithWhite:v2 alpha:v3];
    r72 = [(id)r70 setBackgroundColor:r71];
    r73 = [(id)r70 setTag:0x2329];
    r74 = [self->_ticketBarcodeView addSubview:r70];
    goto label_0x16606c;
    r75 = [self addSubview:self->_ticketBarcodeView];

label_0x1660ec: ;
    if (self->_verticalSpineLabel) goto label_0x16614c;
    r76 = [[UILabel alloc] init];
    self->_verticalSpineLabel = r76;
    r77 = [self->_verticalSpineLabel setNumberOfLines:0];
    r78 = [self->_verticalSpineLabel setTextAlignment:1];
    r79 = [UIFont systemFontOfSize:1 weight:v3];
    r80 = [self->_verticalSpineLabel setFont:r79];
    r81 = [self->_verticalSpineLabel setText:@"个\n人\n档\n案\n·\n志"];
    r82 = [self->_verticalSpineLabel setHidden:1];
    r83 = [self addSubview:self->_verticalSpineLabel];

label_0x16614c: ;
    if (self->_hairlineDivider) goto label_0x166170;
    r84 = [[UIView alloc] init];
    self->_hairlineDivider = r84;
    r85 = [self->_hairlineDivider setUserInteractionEnabled:0];
    r86 = [self->_hairlineDivider setHidden:1];
    r87 = [self addSubview:self->_hairlineDivider];

label_0x166170: ;
    if (self->_secondTierCard) goto label_0x1661a4;
    r88 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_secondTierCard = r88;
    r89 = [self->_secondTierCard setUserInteractionEnabled:0];
    r90 = [self->_secondTierCard setHidden:1];
    r91 = [self insertSubview:self->_secondTierCard atIndex:0];

label_0x1661a4: ;
    if (self->_filmTopStrip) goto label_0x166230;
    r92 = [[UIView alloc] init];
    self->_filmTopStrip = r92;
    r93 = [self->_filmTopStrip setUserInteractionEnabled:0];
    r94 = [self->_filmTopStrip setHidden:1];

label_0x1661d4: ;
    if (0 == 14) goto label_0x16622c;
    r95 = [[UIView alloc] initWithFrame:CGRectMake((d0 * d9), 0.0, 10, 6)];
    r96 = [(id)r95 layer];
    r97 = [(id)r96 setCornerRadius:2];
    r98 = [UIColor colorWithWhite:v2 alpha:v3];
    r99 = [(id)r95 setBackgroundColor:r98];
    r100 = [self->_filmTopStrip addSubview:r95];
    goto label_0x1661d4;
    r101 = [self addSubview:self->_filmTopStrip];

label_0x166230: ;
    if (self->_filmBottomStrip) goto label_0x1662b8;
    r102 = [[UIView alloc] init];
    self->_filmBottomStrip = r102;
    r103 = [self->_filmBottomStrip setUserInteractionEnabled:0];
    r104 = [self->_filmBottomStrip setHidden:1];

label_0x16625c: ;
    if (0 == 14) goto label_0x1662b4;
    r105 = [[UIView alloc] initWithFrame:CGRectMake((d0 * d9), 0.0, 10, 6)];
    r106 = [(id)r105 layer];
    r107 = [(id)r106 setCornerRadius:2];
    r108 = [UIColor colorWithWhite:v2 alpha:v3];
    r109 = [(id)r105 setBackgroundColor:r108];
    r110 = [self->_filmBottomStrip addSubview:r105];
    goto label_0x16625c;
    r111 = [self addSubview:self->_filmBottomStrip];

label_0x1662b8: ;
    if (self->_nCoverBannerView) goto label_0x166518;
    r112 = [[UIView alloc] init];
    self->_nCoverBannerView = r112;
    r113 = [self->_nCoverBannerView setUserInteractionEnabled:0];
    r114 = [self->_nCoverBannerView setClipsToBounds:1];
    r115 = [self->_nCoverBannerView setHidden:1];
    r116 = CAGradientLayer.layer;
    self->_nCoverFallbackGrad = r116;
    r117 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r118 = [(id)r117 CGColor];
    r119 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r120 = [(id)r119 CGColor];
    r121 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r122 = [(id)r121 CGColor];
    r123 = [NSArray arrayWithObjects:&local_0x58 count:3];
    r124 = [self->_nCoverFallbackGrad setColors:r123];
    r125 = [self->_nCoverFallbackGrad setStartPoint:r123];
    r126 = [self->_nCoverFallbackGrad setEndPoint:r123];
    r127 = [self->_nCoverBannerView layer];
    r128 = [(id)r127 addSublayer:self->_nCoverFallbackGrad];
    r129 = [[UIImageView alloc] init];
    self->_nCoverImageView = r129;
    r130 = [self->_nCoverImageView setContentMode:2];
    r131 = [self->_nCoverImageView setClipsToBounds:1];
    r132 = [self->_nCoverBannerView addSubview:self->_nCoverImageView];
    r133 = CAGradientLayer.layer;
    self->_nCoverFadeMask = r133;
    r134 = [UIColor whiteColor];
    r135 = [(id)r134 CGColor];
    r136 = [UIColor whiteColor];
    r137 = [(id)r136 CGColor];
    r138 = [UIColor colorWithWhite:self->_nCoverImageView alpha:3];
    r139 = [(id)r138 CGColor];
    r140 = [NSArray arrayWithObjects:&local_0x40 count:3];
    r141 = [self->_nCoverFadeMask setColors:r140];
    r142 = [self->_nCoverFadeMask setLocations:@[@(0.0), @(0.62), @(1.0)]];
    r143 = [self->_nCoverBannerView layer];
    r144 = [(id)r143 setMask:self->_nCoverFadeMask];
    r145 = [self insertSubview:self->_nCoverBannerView atIndex:0];

label_0x166518: ;
    if (self->_nHudTopLabel) goto label_0x16656c;
    r146 = [[UILabel alloc] init];
    self->_nHudTopLabel = r146;
    r147 = [UIFont monospacedSystemFontOfSize:v2 weight:v3];
    r148 = [self->_nHudTopLabel setFont:r147];
    r149 = [self->_nHudTopLabel setText:@"● REC · AF-C        F/1.4 · 1/250s · ISO 100"];
    r150 = [self->_nHudTopLabel setHidden:1];
    r151 = [self addSubview:self->_nHudTopLabel];

label_0x16656c: ;
    if (self->_nHudBottomRulerLabel) goto label_0x1665c0;
    r152 = [[UILabel alloc] init];
    self->_nHudBottomRulerLabel = r152;
    r153 = [UIFont monospacedSystemFontOfSize:v2 weight:v3];
    r154 = [self->_nHudBottomRulerLabel setFont:r153];
    r155 = [self->_nHudBottomRulerLabel setTextAlignment:1];
    r156 = [self->_nHudBottomRulerLabel setText:@"-2  ·  ·  -1  ·  ·  0  ·  ·  +1  ·  ·  +2"];
    r157 = [self->_nHudBottomRulerLabel setHidden:1];
    r158 = [self addSubview:self->_nHudBottomRulerLabel];

label_0x1665c0: ;
    if (self->_nLeicaBracketsLayer) goto label_0x16666c;
    r159 = CAShapeLayer.layer;
    self->_nLeicaBracketsLayer = r159;
    r160 = [UIColor clearColor];
    r161 = [(id)r160 CGColor];
    r162 = [self->_nLeicaBracketsLayer setFillColor:r161];
    r163 = [UIColor colorWithRed:r161 green:v3 blue:v4 alpha:v5];
    r164 = [(id)r163 CGColor];
    r165 = [self->_nLeicaBracketsLayer setStrokeColor:r164];
    r166 = [self->_nLeicaBracketsLayer setLineWidth:r164];
    r167 = [self->_nLeicaBracketsLayer setHidden:1];
    r168 = [self layer];
    r169 = [(id)r168 addSublayer:self->_nLeicaBracketsLayer];

label_0x16666c: ;
    if (self->_nGalleryPillarView) goto label_0x166910;
    r170 = [[UIView alloc] init];
    self->_nGalleryPillarView = r170;
    r171 = [self->_nGalleryPillarView setUserInteractionEnabled:0];
    r172 = [self->_nGalleryPillarView layer];
    r173 = [(id)r172 setCornerRadius:24];
    r174 = [self->_nGalleryPillarView layer];
    r175 = [(id)r174 setCornerCurve:(*kCACornerCurveContinuous)];
    r176 = [self->_nGalleryPillarView setClipsToBounds:1];
    r177 = [self->_nGalleryPillarView layer];
    r178 = [(id)r177 setBorderWidth:1];
    r179 = [UIColor colorWithWhite:1 alpha:v3];
    r180 = [(id)r179 CGColor];
    r181 = [self->_nGalleryPillarView layer];
    r182 = [(id)r181 setBorderColor:r180];
    r183 = [self->_nGalleryPillarView setHidden:1];
    r184 = CAGradientLayer.layer;
    self->_nGalleryPillarGrad = r184;
    r185 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r186 = [(id)r185 CGColor];
    r187 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r188 = [(id)r187 CGColor];
    r189 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r190 = [(id)r189 CGColor];
    r191 = [NSArray arrayWithObjects:&local_0x28 count:3];
    r192 = [self->_nGalleryPillarGrad setColors:r191];
    r193 = [self->_nGalleryPillarGrad setStartPoint:r191];
    r194 = [self->_nGalleryPillarGrad setEndPoint:r191];
    r195 = [self->_nGalleryPillarView layer];
    r196 = [(id)r195 addSublayer:self->_nGalleryPillarGrad];
    r197 = [[UILabel alloc] init];
    self->_nOnlinePillLabel = r197;
    r198 = [UIFont systemFontOfSize:self->_nGalleryPillarGrad weight:3];
    r199 = [self->_nOnlinePillLabel setFont:r198];
    r200 = [UIColor whiteColor];
    r201 = [self->_nOnlinePillLabel setTextColor:r200];
    r202 = [UIColor colorWithWhite:r200 alpha:3];
    r203 = [self->_nOnlinePillLabel setBackgroundColor:r202];
    r204 = [self->_nOnlinePillLabel setTextAlignment:1];
    r205 = [self->_nOnlinePillLabel setText:@"● 在线"];
    r206 = [self->_nOnlinePillLabel layer];
    r207 = [(id)r206 setCornerRadius:9];
    r208 = [self->_nOnlinePillLabel setClipsToBounds:1];
    r209 = [self->_nGalleryPillarView addSubview:self->_nOnlinePillLabel];
    r210 = [self insertSubview:self->_nGalleryPillarView belowSubview:self->_avatarControl];

label_0x166910: ;
    if (self->_nSongSealLabel) goto label_0x166a00;
    r211 = [[UILabel alloc] init];
    self->_nSongSealLabel = r211;
    r212 = [self->_nSongSealLabel setText:@"印"];
    r213 = [self->_nSongSealLabel setTextAlignment:1];
    r214 = [UIColor whiteColor];
    r215 = [self->_nSongSealLabel setTextColor:r214];
    r216 = [UIColor colorWithRed:r214 green:v3 blue:v4 alpha:v5];
    r217 = [self->_nSongSealLabel setBackgroundColor:r216];
    r218 = [UIFont fontWithName:@"STSongti-SC-Bold" size:v3];
    if (r218) goto label_0x1669c8;
    r219 = [UIFont systemFontOfSize:@"STSongti-SC-Bold" weight:v3];
    r220 = [self->_nSongSealLabel setFont:r219];
    if (r218) goto label_0x1669d4;
    r221 = [self->_nSongSealLabel layer];
    r222 = [(id)r221 setCornerRadius:5];
    r223 = [self->_nSongSealLabel setClipsToBounds:1];
    r224 = [self->_nSongSealLabel setHidden:1];
    r225 = [self addSubview:self->_nSongSealLabel];

label_0x166a00: ;
    if (self->_nSongBioAccentBar) goto label_0x166a74;
    r226 = [[UIView alloc] init];
    self->_nSongBioAccentBar = r226;
    r227 = [self->_nSongBioAccentBar setUserInteractionEnabled:0];
    r228 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r229 = [self->_nSongBioAccentBar setBackgroundColor:r228];
    r230 = [self->_nSongBioAccentBar layer];
    r231 = [(id)r230 setCornerRadius:1];
    r232 = [self->_nSongBioAccentBar setHidden:1];
    r233 = [self addSubview:self->_nSongBioAccentBar];

label_0x166a74: ;
    if (self->_nDarkIslandPill) goto label_0x166bc0;
    r234 = [[UIView alloc] init];
    self->_nDarkIslandPill = r234;
    r235 = [self->_nDarkIslandPill setUserInteractionEnabled:0];
    r236 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r237 = [self->_nDarkIslandPill setBackgroundColor:r236];
    r238 = [self->_nDarkIslandPill layer];
    r239 = [(id)r238 setBorderWidth:1];
    r240 = [UIColor colorWithWhite:r236 alpha:v3];
    r241 = [(id)r240 CGColor];
    r242 = [self->_nDarkIslandPill layer];
    r243 = [(id)r242 setBorderColor:r241];
    r244 = [UIColor blackColor];
    r245 = [(id)r244 CGColor];
    r246 = [self->_nDarkIslandPill layer];
    r247 = [(id)r246 setShadowColor:r245];
    r248 = [self->_nDarkIslandPill layer];
    r249 = [(id)r248 setShadowOpacity:r245];
    r250 = [self->_nDarkIslandPill layer];
    r251 = [(id)r250 setShadowRadius:r245];
    r252 = [self->_nDarkIslandPill layer];
    r253 = [(id)r252 setShadowOffset:r245];
    r254 = [self->_nDarkIslandPill setHidden:1];
    r255 = [self insertSubview:self->_nDarkIslandPill belowSubview:self->_avatarControl];

label_0x166bc0: ;
    if (self->_nPolaroidBackMat) goto label_0x166cb4;
    r256 = [[UIView alloc] init];
    self->_nPolaroidBackMat = r256;
    r257 = [self->_nPolaroidBackMat setUserInteractionEnabled:0];
    r258 = [UIColor colorWithWhite:0 alpha:v3];
    r259 = [self->_nPolaroidBackMat setBackgroundColor:r258];
    r260 = [self->_nPolaroidBackMat layer];
    r261 = [(id)r260 setCornerRadius:9];
    r262 = [UIColor blackColor];
    r263 = [(id)r262 CGColor];
    r264 = [self->_nPolaroidBackMat layer];
    r265 = [(id)r264 setShadowColor:r263];
    r266 = [self->_nPolaroidBackMat layer];
    r267 = [(id)r266 setShadowOpacity:r263];
    r268 = [self->_nPolaroidBackMat layer];
    r269 = [(id)r268 setShadowRadius:r263];
    r270 = [self->_nPolaroidBackMat layer];
    r271 = [(id)r270 setShadowOffset:r263];
    r272 = [self->_nPolaroidBackMat setHidden:1];
    r273 = [self insertSubview:self->_nPolaroidBackMat belowSubview:self->_polaroidMatView];

label_0x166cb4: ;
    if (self->_nBadgePillLabel) goto label_0x166d98;
    r274 = [[UILabel alloc] init];
    self->_nBadgePillLabel = r274;
    r275 = [self->_nBadgePillLabel setText:@"✿ 拾光手账"];
    r276 = [self->_nBadgePillLabel setTextAlignment:1];
    r277 = [UIFont systemFontOfSize:1 weight:v3];
    r278 = [self->_nBadgePillLabel setFont:r277];
    r279 = [UIColor colorWithRed:r277 green:v3 blue:v4 alpha:v5];
    r280 = [self->_nBadgePillLabel setTextColor:r279];
    r281 = [UIColor colorWithRed:r279 green:v3 blue:v4 alpha:v5];
    r282 = [self->_nBadgePillLabel setBackgroundColor:r281];
    r283 = [self->_nBadgePillLabel layer];
    r284 = [(id)r283 setCornerRadius:9.5];
    r285 = [self->_nBadgePillLabel setClipsToBounds:1];
    r286 = [self->_nBadgePillLabel setHidden:1];
    r287 = [self addSubview:self->_nBadgePillLabel];

label_0x166d98: ;
    if (self->_nAuroraOuterHalo) goto label_0x166eec;
    r288 = [[UIView alloc] init];
    self->_nAuroraOuterHalo = r288;
    r289 = [self->_nAuroraOuterHalo setUserInteractionEnabled:0];
    r290 = [self->_nAuroraOuterHalo setClipsToBounds:1];
    r291 = [self->_nAuroraOuterHalo setHidden:1];
    r292 = CAGradientLayer.layer;
    self->_nAuroraOuterGrad = r292;
    r293 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r294 = [(id)r293 CGColor];
    r295 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r296 = [(id)r295 CGColor];
    r297 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r298 = [(id)r297 CGColor];
    r299 = [NSArray arrayWithObjects:&local_0x10 count:3];
    r300 = [self->_nAuroraOuterGrad setColors:r299];
    r301 = [self->_nAuroraOuterGrad setStartPoint:r299];
    r302 = [self->_nAuroraOuterGrad setEndPoint:r299];
    r303 = [self->_nAuroraOuterHalo layer];
    r304 = [(id)r303 addSublayer:self->_nAuroraOuterGrad];
    r305 = [self insertSubview:self->_nAuroraOuterHalo belowSubview:self->_avatarControl];

label_0x166eec: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x166f00;
    return;

label_0x166f00: ;

label_0x1660e0: ;
label_0x16622c: ;
label_0x1662b4: ;
label_0x1669c8: ;
label_0x1669d4: ;
    return;
}

// [0x166f04..0x167504]
- (void)setProfileMode:(NSInteger)profileMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91;
    DYVal local_0x0;
    DYVal v0, v2, v3;
    if (self->_profileMode == profileMode) goto label_0x167500;
    self->_profileMode = profileMode;
    r1 = [TKKSProfileLayoutCatalog specForMode:profileMode];
    if (!profileMode) goto label_0x166f54;
    r2 = [self ensureExtendedModeDecorViews];

label_0x166f54: ;
    r3 = [(id)r1 frameless];
    r4 = [self->_bentoIdentityCard setHidden:r3];
    r5 = [self->_bentoIdentityCard setTransform:&local_0x0];
    r6 = [self->_bentoIdentityCard layer];
    r7 = [(id)r6 setBorderWidth:0.0];
    r8 = [(id)r1 doubleTier];
    r9 = [self->_secondTierCard setHidden:&local_0x0];
    r10 = [(id)r1 showBackDeck];
    r11 = [self->_decorBackCard1 setHidden:&local_0x0];
    r12 = [(id)r1 showBackDeck];
    r13 = [self->_decorBackCard2 setHidden:&local_0x0];
    r14 = [(id)r1 showPolaroidMat];
    r15 = [self->_polaroidMatView setHidden:&local_0x0];
    r16 = [(id)r1 showVinylDisc];
    r17 = [self->_vinylDiscView setHidden:&local_0x0];
    r18 = [(id)r1 topStamp];
    r19 = [(id)r18 length];
    r20 = [self->_ticketTopStampLabel setHidden:(r19 == 0)];
    r21 = [(id)r1 topStamp];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x167054;
    r23 = [(id)r1 topStamp];
    r24 = [self->_ticketTopStampLabel setText:r23];

label_0x167054: ;
    r25 = [(id)r1 showBarcode];
    r26 = [self->_ticketDashLayer setHidden:v2];
    r27 = [(id)r1 showBarcode];
    r28 = [self->_ticketBarcodeView setHidden:v2];
    r29 = [(id)r1 spineText];
    r30 = [(id)r29 length];
    r31 = [self->_verticalSpineLabel setHidden:(r30 == 0)];
    r32 = [(id)r1 spineText];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x1670d8;
    r34 = [(id)r1 spineText];
    r35 = [self->_verticalSpineLabel setText:r34];

label_0x1670d8: ;
    r36 = [(id)r1 showHairline];
    r37 = [self->_hairlineDivider setHidden:v2];
    r38 = [(id)r1 showFilmHoles];
    r39 = [self->_filmTopStrip setHidden:v2];
    r40 = [(id)r1 showFilmHoles];
    r41 = [self->_filmBottomStrip setHidden:v2];
    r42 = [self->_nCoverBannerView setHidden:(profileMode != 8)];
    r43 = [self->_nHudTopLabel setHidden:(profileMode != 9)];
    r44 = [self->_nHudBottomRulerLabel setHidden:(profileMode != 9)];
    r45 = [self->_nLeicaBracketsLayer setHidden:(profileMode != 9)];
    r46 = [self->_nGalleryPillarView setHidden:(profileMode != 10)];
    r47 = [self->_nSongSealLabel setHidden:(profileMode != 11)];
    r48 = [self->_nSongBioAccentBar setHidden:(profileMode != 11)];
    r49 = [self->_nDarkIslandPill setHidden:(profileMode != 12)];
    r50 = [self->_nPolaroidBackMat setHidden:(profileMode != 15)];
    r51 = [self->_nBadgePillLabel setHidden:(profileMode != 15)];
    r52 = [self->_nAuroraOuterHalo setHidden:((profileMode - 0x12) < -2)];
    if (profileMode != 8) goto label_0x167228;
    r53 = [self->_snapshot coverURL];
    r54 = [(id)r53 length];
    if (!r54) goto label_0x167224;
    if (!self->_nCoverImageView) goto label_0x167228;
    r55 = [TKKSImageLoader shared];
    r56 = [self->_snapshot coverURL];
    r57 = [(id)r55 loadURL:r56 placeholder:0 title:@"" intoImageView:self->_nCoverImageView];

label_0x167228: ;
    r58 = [self->_avatarControl setTransform:&local_0x0];
    r59 = [self->_polaroidMatView setTransform:&local_0x0];
    r60 = [self->_vinylDiscView layer];
    r61 = [(id)r60 removeAnimationForKey:@"tkks_vinyl_spin"];
    r62 = [(id)r1 showVinylDisc];
    if (!r62) goto label_0x167304;
    if (!self->_vinylDiscView) goto label_0x167304;
    r63 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r64 = [(id)r63 setFromValue:@(9007199261256542)];
    r65 = [(id)r63 setToValue:@(6.283185307179586)];
    r66 = [(id)r63 setDuration:@(6.283185307179586)];
    r67 = [(id)r63 setRepeatCount:@(6.283185307179586)];
    r68 = [(id)r63 setRemovedOnCompletion:0];
    r69 = [self->_vinylDiscView layer];
    r70 = [(id)r69 addAnimation:r63 forKey:@"tkks_vinyl_spin"];
    r71 = [(id)r1 archetype];
    if (r71 == 1) goto label_0x16733c;
    r72 = [(id)r1 archetype];
    if (r72 == 3) goto label_0x16733c;
    r73 = [(id)r1 archetype];
    r74 = [TKKSConfig shared];
    r75 = [(id)r74 hiddenProfileElements];
    r76 = [(id)r1 centeredText];
    if (r71 == 1) goto label_0x167374;
    if (!r76) goto label_0x167374;

label_0x167374: ;
    r77 = [self->_avatarPlusBadge setHidden:v2];
    r78 = [self->_editPillCard setHidden:v2];
    r79 = [self->_accountSwitchCard setHidden:v2];
    if (profileMode != 8) goto label_0x1673bc;
    goto label_0x16742c;

label_0x1673bc: ;
    if (profileMode != 11) goto label_0x167420;
    r80 = [UIFont fontWithName:@"STSongti-SC-Bold" size:v3];
    if (r80) goto label_0x167404;
    r81 = [UIFont systemFontOfSize:@"STSongti-SC-Bold" weight:v3];

label_0x167404: ;
    r82 = [self->_nicknameLabel setFont:r81];
    if (r80) goto label_0x16744c;
    goto label_0x16744c;

label_0x167420: ;

label_0x16742c: ;
    r83 = [(id)v0 systemFontOfSize:v2 weight:v3];
    r84 = [self->_nicknameLabel setFont:r83];
    r85 = [self->_editPillCard setCornerRadius:16];
    r86 = [self->_editPillButton setTitle:((r71 != 1) ? @"编辑" : @"编辑资料") forState:0];
    r87 = [UIFont systemFontOfSize:((r71 != 1) ? @"编辑" : @"编辑资料") weight:0];
    r88 = [self->_editPillButton titleLabel];
    r89 = [(id)r88 setFont:r87];
    r90 = [self refreshAppearance];
    r91 = [self setNeedsLayout];

label_0x167500: ;
    return;

label_0x167224: ;
label_0x167304: ;
label_0x16733c: ;
label_0x16744c: ;
    return;
}

// [0x167504..0x167524]
- (void)setVisibleComponents:(NSUInteger)visibleComponents {
    DYVal v0, v2, v8;
    if (self->_visibleComponents != visibleComponents) goto label_0x16751c;
    return;

label_0x16751c: ;
    v0[v8] = v2;
    [(id)v0 updateComponentVisibility];
    return;
}

// [0x167524..0x167778]
- (void)updateComponentVisibility {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2;
    r1 = [TKKSProfileLayoutCatalog specForMode:self->_profileMode];
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 hiddenProfileElements];
    r4 = [(id)r1 centeredText];
    if (!r4) goto label_0x16759c;
    r5 = [(id)r1 archetype];
    goto label_0x1675a0;

label_0x16759c: ;

label_0x1675a0: ;
    r6 = [self->_avatarPlusBadge setHidden:v2];
    r7 = [self->_editPillCard setHidden:v2];
    r8 = [self->_accountSwitchCard setHidden:v2];
    if ((self->_visibleComponents & 1)) goto label_0x1675e0;
    goto label_0x167600;

label_0x1675e0: ;
    r9 = [self->_snapshot douyinID];
    r10 = [(id)r9 length];

label_0x167600: ;
    r11 = [self->_douyinIDLabel setHidden:v2];
    if (!(self->_visibleComponents & 1)) goto label_0x167614;

label_0x167614: ;
    if (((self->_visibleComponents >> 1) & 1)) goto label_0x167624;
    goto label_0x167644;

label_0x167624: ;
    r12 = [self->_snapshot signature];
    r13 = [(id)r12 length];

label_0x167644: ;
    r14 = [self->_bioView setHidden:v2];
    if (!((self->_visibleComponents >> 1) & 1)) goto label_0x167658;

label_0x167658: ;
    if (((self->_visibleComponents >> 2) & 1)) goto label_0x167668;
    goto label_0x167688;

label_0x167668: ;
    r15 = [self->_snapshot locationText];
    r16 = [(id)r15 length];

label_0x167688: ;
    r17 = [self->_locationCard setHidden:v2];
    if (!((self->_visibleComponents >> 2) & 1)) goto label_0x16769c;

label_0x16769c: ;

label_0x1676b4: ;
    r18 = [self->_statControls count];
    if (0 >= r18) goto label_0x167700;
    r19 = [self->_statControls objectAtIndexedSubscript:0];
    r20 = [(id)r19 setHidden:(0 == r18)];
    goto label_0x1676b4;

label_0x167700: ;
    self->_visibleStatCount = ((0 == r18) ? 0 : (0 + 1));
    r21 = [self->_statsCard setHidden:(((0 == r18) ? 0 : (0 + 1)) == 0)];
    r22 = [self->_statDividers count];
    if (0 >= r22) goto label_0x167768;
    r23 = [self->_statDividers objectAtIndexedSubscript:0];
    r24 = [(id)r23 setHidden:((0 + 1) >= ((0 == r18) ? 0 : (0 + 1)))];
    goto label_0x167728;
    r25 = [self setNeedsLayout];
    return;

label_0x167728: ;
label_0x167768: ;
    return;
}

// [0x167778..0x167aac]
- (void)updateProfileBio {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x18, local_0x50, local_0x68;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    r1 = [self->_snapshot signature];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x167804;
    if (!(self->_lightBackdrop & 1)) goto label_0x167828;
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x167874;
    r4 = [[NSAttributedString alloc] initWithString:@""];
    r5 = [self->_bioView setAttributedText:r4];
    goto label_0x167a90;

label_0x167828: ;
    r6 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x167874: ;
    r7 = hook_or_fn_0x13eb58(2);
    r8 = hook_or_fn_0x13ebe0(2, 2);
    r9 = hook_or_fn_0x13ebe0(2, 2);
    if (!(self->_lightBackdrop & 1)) goto label_0x167904;
    r10 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x167928;

label_0x167904: ;
    r11 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r12 = [TKKSProfileLayoutCatalog specForMode:self->_profileMode];
    r13 = [(id)r12 centeredText];
    r14 = [self->_douyinIDLabel setTextAlignment:r13];
    r15 = [[NSMutableParagraphStyle alloc] init];
    r16 = [(id)r15 setAlignment:r13];
    r17 = [(id)r15 setLineSpacing:r13];
    r18 = [(id)r15 setLineBreakMode:0];
    r19 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x50 count:3];
    r20 = [[NSMutableAttributedString alloc] initWithString:r1 attributes:r19];
    r21 = [self->_snapshot signatureLinks];
    r22 = [(id)r21 enumerateKeysAndObjectsUsingBlock:&local_0x18];
    r23 = [self->_bioView setAttributedText:r20];
    r24 = [self->_bioView applyLegibleShadowOpacity:r20 radius:r19];

label_0x167a90: ;
    if ((*stack_chk_guard) != v8) goto label_0x167aa8;
    return;

label_0x167aa8: ;

label_0x167804: ;
label_0x167928: ;
    return;
}

// [0x167aac..0x168170]
- (void)applySnapshot:(id)applySnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0xa8;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = [applySnapshot nickname];
    r2 = [applySnapshot douyinID];
    r3 = [applySnapshot signature];
    r4 = [applySnapshot locationText];
    r5 = [applySnapshot avatarURL];
    r6 = [applySnapshot praiseText];
    r7 = [applySnapshot mutualText];
    r8 = [applySnapshot followingText];
    r9 = [applySnapshot followerText];
    r10 = [NSString stringWithFormat:@"%@|%@|%@|%@|%@|%@|%@|%@|%@"];
    r11 = [self->_snapshot signatureLinks];
    r12 = [applySnapshot signatureLinks];
    r13 = [((r11 == 0) ? NSDictionary0__struct : r11) isEqualToDictionary:((r12 == 0) ? NSDictionary0__struct : r12)];
    if (!r13) goto label_0x167ccc;
    if (!self->_appliedSnapshotSignature) goto label_0x167ccc;
    r14 = [self->_appliedSnapshotSignature isEqualToString:r10];
    if (!r14) goto label_0x167ccc;
    r15 = [self->_avatarImageView image];
    if (!r15) goto label_0x167ccc;
    self->_snapshot = applySnapshot;
    goto label_0x168154;
    self->_appliedSnapshotSignature = r10;
    self->_snapshot = applySnapshot;
    r16 = [applySnapshot nickname];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x167d14;
    r18 = [applySnapshot nickname];
    goto label_0x167d1c;

label_0x167d14: ;
    r19 = [self->_nicknameLabel setText:@"抖音用户"];
    r20 = [TKKSConfig shared];
    r21 = [(id)r20 namedImageForKey:@"profile_self_avatar"];
    if (!r21) goto label_0x167d74;
    goto label_0x167d9c;

label_0x167d74: ;
    r22 = [applySnapshot avatarURL];
    r23 = [TKKSImageLoader cachedDouyinImageForURLString:r22];
    if (!r23) goto label_0x167db4;
    goto label_0x167dd4;

label_0x167db4: ;
    r24 = [TKKSImageLoader softAvatarPlaceholderOfSize:v2];

label_0x167dd4: ;
    r25 = [TKKSImageLoader shared];
    r26 = [applySnapshot avatarURL];
    r27 = [(id)r25 loadURL:r26 placeholder:r24 title:@"" intoImageView:self->_avatarImageView];
    r28 = [applySnapshot avatarURL];
    r29 = [(id)r28 length];
    if (r23) goto label_0x167e98;
    if (!r29) goto label_0x167e98;
    *(v29 - 0x88) = /* weak */ self;
    r30 = DY_SDK_CALL(dispatch_time, 0, 0x47868c00, r26, r24);
    r31 = DY_SDK_CALL(dispatch_after, r30, dispatch_main_q, &local_0xa8, r24);

label_0x167e98: ;
    r32 = [applySnapshot douyinID];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x167ef4;
    r34 = [applySnapshot douyinID];
    r35 = [NSString stringWithFormat:@"抖音号 %@"];
    goto label_0x167ef8;

label_0x167ef4: ;

label_0x167ef8: ;
    r36 = [self->_douyinIDLabel setText:0];
    if (!r33) goto label_0x167f10;
    r37 = [applySnapshot locationText];
    r38 = [self->_locationLabel setText:r37];
    r39 = [self updateProfileBio];
    r40 = [applySnapshot praiseText];
    r41 = [(id)r40 length];
    if (!r41) goto label_0x167f78;
    r42 = [applySnapshot praiseText];
    goto label_0x167f80;

label_0x167f78: ;

label_0x167f80: ;
    r43 = [applySnapshot mutualText];
    r44 = [(id)r43 length];
    if (!r44) goto label_0x167fb8;
    r45 = [applySnapshot mutualText];
    goto label_0x167fc0;

label_0x167fb8: ;

label_0x167fc0: ;
    r46 = [applySnapshot followingText];
    r47 = [(id)r46 length];
    if (!r47) goto label_0x167ffc;
    r48 = [applySnapshot followingText];
    goto label_0x168004;

label_0x167ffc: ;

label_0x168004: ;
    r49 = [applySnapshot followerText];
    r50 = [(id)r49 length];
    if (!r50) goto label_0x168040;
    r51 = [applySnapshot followerText];
    goto label_0x168048;

label_0x168040: ;

label_0x168048: ;
    r52 = [NSArray arrayWithObjects:(v29 - 0x80) count:4];
    if (!r50) goto label_0x16806c;
    if (!r47) goto label_0x168078;
    if (!r44) goto label_0x168084;
    if (!r41) goto label_0x168094;
    r53 = [(id)r52 count];
    r54 = [self->_statValueLabels count];
    if (0 >= ((r53 < r54) ? r53 : r54)) goto label_0x168138;
    r55 = [(id)r52 objectAtIndexedSubscript:0];
    r56 = [self->_statValueLabels objectAtIndexedSubscript:0];
    r57 = [(id)r56 setText:r55];
    r58 = [(id)r52 objectAtIndexedSubscript:0];
    r59 = [self->_statControls objectAtIndexedSubscript:0];
    r60 = [(id)r59 setAccessibilityValue:r58];
    goto label_0x1680a4;

label_0x168138: ;
    r61 = [self updateComponentVisibility];
    if ((*stack_chk_guard) != v8) goto label_0x16816c;
    return;

label_0x16816c: ;

label_0x167ccc: ;
label_0x167d1c: ;
label_0x167d9c: ;
label_0x167f10: ;
label_0x16806c: ;
label_0x168078: ;
label_0x168084: ;
label_0x168094: ;
label_0x1680a4: ;
label_0x168154: ;
    return;
}

// [0x168170..0x1681bc]
- (void)setBackdropLuminance:(double)backdropLuminance {
    DYVal v0;
    self->_backdropLuminance = backdropLuminance;
    if (((backdropLuminance < 0.35) & 1)) goto label_0x1681b0;
    if (!(self->_lightBackdrop & 1)) goto label_0x1681b4;

label_0x1681b0: ;
    return;

label_0x1681b4: ;
    [(id)v0 setLightBackdrop:0];
    return;
}

// [0x1681bc..0x168f08]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x218, local_0x298, local_0x318, local_0x398, local_0x3c0, local_0x440, local_0x4c0, local_0x50;
    DYVal local_0x540, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    double d0 = 0.0;
    self->_lightBackdrop = lightBackdrop;
    if (!lightBackdrop) goto label_0x168308;
    r1 = [UIColor colorWithRed:lightBackdrop green:v3 blue:v4 alpha:v5];
    r2 = [UIColor colorWithRed:lightBackdrop green:v3 blue:v4 alpha:v5];
    r3 = [UIColor colorWithRed:lightBackdrop green:v3 blue:v4 alpha:v5];
    r4 = [UIColor colorWithRed:lightBackdrop green:v3 blue:v4 alpha:v5];
    r5 = [UIColor colorWithRed:lightBackdrop green:v3 blue:v4 alpha:v5];
    goto label_0x1683d4;

label_0x168308: ;
    r6 = [UIColor whiteColor];
    r7 = [UIColor colorWithWhite:v2 alpha:v3];
    r8 = [UIColor colorWithWhite:v2 alpha:v3];
    r9 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x1683d4: ;
    r10 = [self->_nicknameLabel setTextColor:r6];
    r11 = [self->_nicknameLabel layer];
    r12 = [(id)r11 setShadowOpacity:r6];
    r13 = [self->_editPillButton setTitleColor:r8 forState:0];
    r14 = hook_or_fn_0x13eb58(r8, 2, r8, 0);
    r15 = [self->_accountSwitchButton setTintColor:r14];
    r16 = [self->_accountSwitchButton setTitleColor:r8 forState:0];
    r17 = [self->_avatarPlusLabel setTextColor:r8];
    r18 = [self->_douyinIDLabel setTextColor:r7];
    r19 = [self->_douyinIDLabel layer];
    r20 = [(id)r19 setShadowOpacity:r7];
    r21 = [self updateProfileBio];
    r22 = [self->_locationLabel setTextColor:r8];
    r23 = [self->_statValueLabels countByEnumeratingWithState:&local_0x1d0 objects:&local_0x540 count:16];
    if (!r23) goto label_0x1685a0;

label_0x168530: ;

label_0x168534: ;
    if ((*v8) == (*0)) goto label_0x168544;
    r24 = DY_SDK_CALL(objc_enumerationMutation, self->_statValueLabels);

label_0x168544: ;
    r25 = [v8[0] setTextColor:r6];
    if (!lightBackdrop) goto label_0x168578;
    r26 = [v8[0] layer];
    r27 = [(id)r26 setShadowOpacity:r6];
    goto label_0x168580;
    r28 = hook_or_fn_0x16f074(r26, r6);
    if ((0 + 1) < r23) goto label_0x168534;
    r29 = [self->_statValueLabels countByEnumeratingWithState:&local_0x1d0 objects:&local_0x540 count:16];
    if (r29) goto label_0x168530;
    r30 = [self->_statTitleLabels countByEnumeratingWithState:&local_0x190 objects:&local_0x4c0 count:16];
    if (!r30) goto label_0x168668;

label_0x1685f8: ;

label_0x168600: ;
    if ((*v8) == (*0)) goto label_0x168610;
    r31 = DY_SDK_CALL(objc_enumerationMutation, self->_statTitleLabels);

label_0x168610: ;
    r32 = [v8[0] setTextColor:r7];
    if (!lightBackdrop) goto label_0x168644;
    r33 = [v8[0] layer];
    r34 = [(id)r33 setShadowOpacity:r7];
    goto label_0x16864c;
    r35 = hook_or_fn_0x16f074(r33, r7);
    if ((0 + 1) < r30) goto label_0x168600;
    r36 = [self->_statTitleLabels countByEnumeratingWithState:&local_0x190 objects:&local_0x4c0 count:16];
    if (r36) goto label_0x1685f8;
    r37 = [self->_statDividers countByEnumeratingWithState:&local_0x150 objects:&local_0x440 count:16];
    if (!r37) goto label_0x1686d8;

label_0x16869c: ;

label_0x1686a0: ;
    if ((*v8) == (*0)) goto label_0x1686b0;
    r38 = DY_SDK_CALL(objc_enumerationMutation, self->_statDividers);

label_0x1686b0: ;
    r39 = [v8[0] setBackgroundColor:r9];
    if ((0 + 1) < r37) goto label_0x1686a0;
    r40 = [self->_statDividers countByEnumeratingWithState:&local_0x150 objects:&local_0x440 count:16];
    if (r40) goto label_0x16869c;
    r41 = [self->_statsCard setReadabilityFillColor:0];
    r42 = [self->_statsCard setReadabilityBorderColor:0];
    r43 = [NSArray arrayWithObjects:&local_0x398 count:5];
    r44 = [(id)r43 countByEnumeratingWithState:&local_0x110 objects:&local_0x3c0 count:16];
    if (!r44) goto label_0x1687b8;

label_0x168774: ;

label_0x168778: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x168788;
    r45 = DY_SDK_CALL(objc_enumerationMutation, r43);

label_0x168788: ;
    r46 = [v8[0] setGlassTintColor:0];
    r47 = [v8[0] refreshGlassAppearance];
    if ((0 + 1) < r44) goto label_0x168778;
    r48 = [(id)r43 countByEnumeratingWithState:&local_0x110 objects:&local_0x3c0 count:16];
    if (r48) goto label_0x168774;
    r49 = [TKKSConfig shared];
    r50 = [TKKSProfileLayoutCatalog specForMode:self->_profileMode];
    r51 = [(id)r50 showOrbitalGlow];
    if (!r51) goto label_0x16881c;
    r52 = [self->_statsCard isHidden];
    if (!(r52 & 1)) goto label_0x168828;
    goto label_0x168834;

label_0x16881c: ;
    goto label_0x168834;

label_0x168828: ;
    r53 = [(id)r49 profileStatsGlowEnabled];

label_0x168834: ;
    r54 = [(id)r49 profileStatsGlowSpeed];
    r55 = [self->_statsOrbitalGlowView syncWithEnabled:r53 speed:lightBackdrop lightBackdrop:v4];
    if (!self->_bentoIdentityCard) goto label_0x168980;
    r56 = [self->_bentoIdentityCard isHidden];
    if ((r56 & 1)) goto label_0x168980;
    if (!lightBackdrop) goto label_0x168888;
    r57 = [(id)r50 tintLight];
    goto label_0x168898;

label_0x168888: ;
    r58 = [(id)r50 tintDark];

label_0x168898: ;
    r59 = [self->_bentoIdentityCard setGlassTintColor:v0];
    if (!(lightBackdrop & 1)) goto label_0x1688cc;
    r60 = [self->_bentoIdentityCard refreshGlassAppearance];
    r61 = [(id)r50 borderLight];
    goto label_0x1688e4;

label_0x1688cc: ;
    r62 = [self->_bentoIdentityCard refreshGlassAppearance];
    r63 = [(id)r50 borderDark];
    if (!r63) goto label_0x16893c;
    r64 = [(id)r50 borderWidth];
    if (d0 <= 0.0) goto label_0x168910;
    r65 = [(id)r50 borderWidth];

label_0x168910: ;
    r66 = [self->_bentoIdentityCard layer];
    r67 = [(id)r66 setBorderWidth:d0];
    r68 = [(id)r63 CGColor];
    goto label_0x16895c;

label_0x16893c: ;
    r69 = [self->_bentoIdentityCard layer];
    r70 = [(id)r69 setBorderWidth:0.0];

label_0x16895c: ;
    r71 = [self->_bentoIdentityCard layer];
    r72 = [(id)r71 setBorderColor:0];

label_0x168980: ;
    if (!self->_secondTierCard) goto label_0x1689e4;
    r73 = [self->_secondTierCard isHidden];
    if ((r73 & 1)) goto label_0x1689e4;
    if (!lightBackdrop) goto label_0x1689b8;
    r74 = [(id)r50 tintLight];
    goto label_0x1689c8;

label_0x1689b8: ;
    r75 = [(id)r50 tintDark];

label_0x1689c8: ;
    r76 = [self->_secondTierCard setGlassTintColor:v0];
    r77 = [self->_secondTierCard refreshGlassAppearance];

label_0x1689e4: ;
    if (!self->_decorBackCard1) goto label_0x168a68;
    r78 = [self->_decorBackCard1 isHidden];
    if ((r78 & 1)) goto label_0x168a68;
    if (!lightBackdrop) goto label_0x168a28;
    goto label_0x168a40;

label_0x168a28: ;

label_0x168a40: ;
    r79 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r80 = [self->_decorBackCard1 setGlassTintColor:r79];
    r81 = [self->_decorBackCard1 refreshGlassAppearance];

label_0x168a68: ;
    if (!self->_decorBackCard2) goto label_0x168af0;
    r82 = [self->_decorBackCard2 isHidden];
    if ((r82 & 1)) goto label_0x168af0;
    if (!lightBackdrop) goto label_0x168aa8;
    goto label_0x168ac8;

label_0x168aa8: ;

label_0x168ac8: ;
    r83 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r84 = [self->_decorBackCard2 setGlassTintColor:r83];
    r85 = [self->_decorBackCard2 refreshGlassAppearance];

label_0x168af0: ;
    if (self->_profileMode != 9) goto label_0x168b2c;
    r86 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x168ba8;

label_0x168b2c: ;
    if (self->_profileMode == 8) goto label_0x168b70;
    if (self->_profileMode != 16) goto label_0x168b9c;
    r87 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x168ba8;

label_0x168b70: ;
    r88 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x168ba8;

label_0x168b9c: ;

label_0x168ba8: ;
    r89 = [self->_ticketTopStampLabel setTextColor:r7];
    if (!0) goto label_0x168bc4;

label_0x168bc4: ;
    if (!0) goto label_0x168bcc;

label_0x168bcc: ;
    if (self->_profileMode != 9) goto label_0x168bdc;

label_0x168bdc: ;
    if (self->_profileMode hi 12) goto label_0x168c50;
    if (self->_profileMode == 12) goto label_0x168c50;
    r90 = [UIColor whiteColor];
    r91 = [self->_nicknameLabel setTextColor:r90];
    r92 = [UIColor colorWithWhite:r90 alpha:v3];
    r93 = [self->_douyinIDLabel setTextColor:r92];

label_0x168c50: ;
    r94 = [self->_nHudTopLabel setTextColor:r7];
    r95 = [self->_nHudBottomRulerLabel setTextColor:r7];
    r96 = [self->_verticalSpineLabel setTextColor:r7];
    r97 = [(id)r9 CGColor];
    r98 = [self->_ticketDashLayer setStrokeColor:r97];
    r99 = [self->_hairlineDivider setBackgroundColor:r9];
    if (!(lightBackdrop & 1)) goto label_0x168cdc;
    r100 = [UIColor colorWithRed:r9 green:v3 blue:v4 alpha:v5];
    goto label_0x168cfc;

label_0x168cdc: ;
    r101 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r102 = [self->_filmTopStrip subviews];
    r103 = [(id)r102 countByEnumeratingWithState:&local_0xd0 objects:&local_0x318 count:16];
    if (!r103) goto label_0x168d74;

label_0x168d3c: ;
    if ((*v8) == (*0)) goto label_0x168d4c;
    r104 = DY_SDK_CALL(objc_enumerationMutation, r102);

label_0x168d4c: ;
    r105 = [v8[0] setBackgroundColor:r101];
    if ((0 + 1) < r103) goto label_0x168d40;
    r106 = [(id)r102 countByEnumeratingWithState:&local_0xd0 objects:&local_0x318 count:16];
    if (r106) goto label_0x168d3c;
    r107 = [self->_filmBottomStrip subviews];
    r108 = [(id)r107 countByEnumeratingWithState:&local_0x90 objects:&local_0x298 count:16];
    if (!r108) goto label_0x168de8;

label_0x168db0: ;
    if ((*v8) == (*0)) goto label_0x168dc0;
    r109 = DY_SDK_CALL(objc_enumerationMutation, r107);

label_0x168dc0: ;
    r110 = [v8[0] setBackgroundColor:r101];
    if ((0 + 1) < r108) goto label_0x168db4;
    r111 = [(id)r107 countByEnumeratingWithState:&local_0x90 objects:&local_0x298 count:16];
    if (r111) goto label_0x168db0;
    r112 = [self->_ticketBarcodeView subviews];
    r113 = [(id)r112 countByEnumeratingWithState:&local_0x50 objects:&local_0x218 count:16];
    if (!r113) goto label_0x168eb4;

label_0x168e48: ;
    if ((*v8) == (*0)) goto label_0x168e58;
    r114 = DY_SDK_CALL(objc_enumerationMutation, r112);

label_0x168e58: ;
    if (!lightBackdrop) goto label_0x168e7c;
    r115 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x168e8c;
    r116 = [(id)r115 colorWithWhite:v2 alpha:v3];
    r117 = [v8[0] setBackgroundColor:r116];
    if ((0 + 1) < r113) goto label_0x168e4c;
    r118 = [(id)r112 countByEnumeratingWithState:&local_0x50 objects:&local_0x218 count:16];
    if (r118) goto label_0x168e48;
    r119 = hook_or_fn_0x13ee10(self, 2, &local_0x50, &local_0x218);
    r120 = hook_or_fn_0x13ee10(self->_statsCard, 3, &local_0x50, &local_0x218);
    if ((*stack_chk_guard) != 0) goto label_0x168f04;
    return;

label_0x168f04: ;

label_0x168578: ;
label_0x168580: ;
label_0x1685a0: ;
label_0x168644: ;
label_0x16864c: ;
label_0x168668: ;
label_0x1686d8: ;
label_0x1687b8: ;
label_0x1688e4: ;
label_0x168cfc: ;
label_0x168d40: ;
label_0x168d74: ;
label_0x168db4: ;
label_0x168de8: ;
label_0x168e4c: ;
label_0x168e7c: ;
label_0x168e8c: ;
label_0x168eb4: ;
    return;
}

// [0x168f08..0x168f38]
- (void)refreshAppearance {
    DYVal r1;
    r1 = [self updateComponentVisibility];
    [self setLightBackdrop:self->_lightBackdrop];
    return;
}

// [0x168f38..0x1690ec]
- (double)preferredHeightForWidth:(double)preferredHeightForWidth safeAreaTop:(double)safeAreaTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v4, v5;
    double d0 = 0.0, d8 = 0.0;
    if (d8 > 100) goto label_0x168f78;
    r1 = UIScreen.mainScreen;
    r2 = [(id)r1 bounds];
    if ((self->_profileMode - 8) hi 9) goto label_0x168fac;
    r3 = [self layoutBespokeNMode:self->_profileMode width:0 topInset:v4 applyFrames:v5];
    goto label_0x1690e4;
    r4 = [TKKSProfileLayoutCatalog specForMode:self->_profileMode];
    r5 = [(id)r4 archetype];
    if (r5 != 1) goto label_0x168fdc;
    r6 = [self layoutBentoForWidth:0 topInset:0 applyFrames:v4];
    goto label_0x1690d8;

label_0x168fdc: ;
    if (!self->_profileMode) goto label_0x168ff4;
    r7 = [self layoutExtendedMode:self->_profileMode width:0 topInset:v4 applyFrames:v5];
    goto label_0x1690d8;

label_0x168ff4: ;
    r8 = [self->_douyinIDLabel isHidden];
    if ((r8 & 1)) goto label_0x169034;
    r9 = [self->_douyinIDLabel text];
    r10 = [(id)r9 length];
    r11 = [self->_bioView isHidden];
    if ((r11 & 1)) goto label_0x169078;
    r12 = [self->_bioView attributedText];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x169078;
    r14 = [self->_bioView wrappedHeightForWidth:v2];

label_0x169078: ;
    r15 = [self->_locationCard isHidden];
    if ((r15 & 1)) goto label_0x1690b4;
    r16 = [self->_locationLabel text];
    r17 = [(id)r16 length];

label_0x1690b4: ;

label_0x1690d8: ;

label_0x1690e4: ;
    return d0;

label_0x168f78: ;
label_0x168fac: ;
label_0x169034: ;
    return (double)DYVal();
}

// [0x1690ec..0x169718]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78;
    DYVal local_0x120, local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v2, v3, v4, v5, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 > 10) goto label_0x169700;
    r3 = [self window];
    if (!r3) goto label_0x169190;
    r4 = [self window];
    r5 = [(id)r4 safeAreaInsets];
    if (d9 <= 20) goto label_0x169190;
    r6 = [self window];
    r7 = [(id)r6 safeAreaInsets];
    goto label_0x1691ac;

label_0x169190: ;
    if (!self) goto label_0x1691b8;
    r8 = [self safeAreaInsets];
    if (d0 <= 20) goto label_0x1691b8;
    r9 = [self safeAreaInsets];

label_0x1691ac: ;
    if (d9 hi 20) goto label_0x169338;

label_0x1691b8: ;
    r10 = UIApplication.sharedApplication;
    r11 = [(id)r10 connectedScenes];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x60 objects:&local_0x120 count:16];
    if (!r12) goto label_0x169330;

label_0x169204: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x169214;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [UIWindowScene class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r14);
    if (!(r15 & 1)) goto label_0x169318;
    r16 = [(*v8)[0] windows];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r17) goto label_0x16929c;

label_0x169250: ;
    if ((*v8) == (*(*v8))) goto label_0x169260;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x169260: ;
    r19 = [v8[0] isKeyWindow];
    if (!r19) goto label_0x16927c;
    r20 = [v8[0] safeAreaInsets];
    if (d0 > d11) goto label_0x169294;
    if ((0 + 1) < r17) goto label_0x169254;
    r21 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r21) goto label_0x169250;
    goto label_0x16929c;
    r22 = [v8[0] safeAreaInsets];
    if (d9 hi d11) goto label_0x16930c;
    r23 = [(*v8)[0] windows];
    r24 = [(id)r23 firstObject];
    r25 = [(id)r24 safeAreaInsets];
    if (d10 <= d11) goto label_0x16930c;
    r26 = [(*v8)[0] windows];
    r27 = [(id)r26 firstObject];
    r28 = [(id)r27 safeAreaInsets];
    if (d9 > d11) goto label_0x169330;
    if ((0 + 1) < r12) goto label_0x169208;
    r29 = [(id)r11 countByEnumeratingWithState:&local_0x60 objects:&local_0x120 count:16];
    if (r29) goto label_0x169204;

label_0x169338: ;
    if (d9 <= 20) goto label_0x169350;
    g_data_0x88b9e8 = d9;
    goto label_0x169364;

label_0x169350: ;
    if ((self->_profileMode - 8) hi 9) goto label_0x169398;
    r30 = [self layoutBespokeNMode:self->_profileMode width:1 topInset:v4 applyFrames:v5];
    goto label_0x169700;
    r31 = [TKKSProfileLayoutCatalog specForMode:self->_profileMode];
    r32 = [(id)r31 archetype];
    if (r32 != 1) goto label_0x169440;
    r33 = [self layoutBentoForWidth:1 topInset:1 applyFrames:v4];
    r34 = [(id)r31 cardCornerRadius];
    r35 = [self->_bentoIdentityCard setCornerRadius:60];
    r36 = [(id)r31 avatarCornerRatio];
    if (60 <= 0.45) goto label_0x1696fc;
    r37 = [self->_avatarControl bounds];
    r38 = [(id)r31 avatarCornerRatio];
    r39 = [self->_avatarRingGradient setCornerRadius:((60 * d8) + 2)];
    r40 = [self->_avatarImageView layer];
    r41 = [(id)r40 setCornerRadius:((60 * d8) + 2)];
    goto label_0x1696fc;

label_0x169440: ;
    if (!self[r40]) goto label_0x169458;
    r42 = [self layoutExtendedMode:self[r40] width:1 topInset:v4 applyFrames:v5];
    goto label_0x1696fc;

label_0x169458: ;
    r43 = [self layoutProfileAvatar:v2];
    r44 = [self->_avatarControl frame];
    r45 = DY_SDK_CALL(CGRectGetMaxY, r44);
    r46 = [(*&(self->_accountSwitchCard)) isHidden];
    r47 = [(*&(self->_editPillCard)) isHidden];
    if (!r47) goto label_0x16952c;
    r48 = [self->_nicknameLabel sizeThatFits:v2];
    r49 = [self->_nicknameLabel setFrame:CGRectMake(((d8 - (d10 + (d13 + 92))) * 0.5), 28, 92, 26)];
    if (d10 <= 0.0) goto label_0x1695cc;
    r50 = [self->_nicknameLabel frame];
    r51 = DY_SDK_CALL(CGRectGetMaxX, r50);
    goto label_0x1695c4;

label_0x16952c: ;
    r52 = [self->_nicknameLabel sizeThatFits:v2];
    r53 = [self->_nicknameLabel setFrame:CGRectMake(((d8 - (((d10 + (d13 + d2)) + 8) + 46)) * d12), 46, d2, 26)];
    r54 = [self->_nicknameLabel frame];
    r55 = DY_SDK_CALL(CGRectGetMaxX, r54);
    if (d10 <= 0.0) goto label_0x1695b0;
    r56 = [(*&(self->_accountSwitchCard)) setFrame:CGRectMake((((d8 - (((d10 + (d13 + d2)) + 8) + 46)) * d12) + 4), (26 - d10), 0.5, 26)];
    r57 = [(*&(self->_accountSwitchCard)) frame];
    r58 = DY_SDK_CALL(CGRectGetMaxX, r57);

label_0x1695b0: ;

label_0x1695c4: ;
    r59 = [(*&(self->_editPillCard)) setFrame:CGRectMake(d0, d1, d2, d3)];
    r60 = [self->_nicknameLabel frame];
    r61 = DY_SDK_CALL(CGRectGetMaxY, r60);
    r62 = [self->_douyinIDLabel isHidden];
    if ((r62 & 1)) goto label_0x169610;
    r63 = [self->_douyinIDLabel setFrame:CGRectMake(24, (d9 + 4), (d8 + -48), 16)];
    r64 = [self->_douyinIDLabel frame];
    r65 = DY_SDK_CALL(CGRectGetMaxY, r64);

label_0x169610: ;
    r66 = [self->_bioView isHidden];
    if ((r66 & 1)) goto label_0x169670;
    r67 = [self->_bioView attributedText];
    r68 = [(id)r67 length];
    if (!r68) goto label_0x169670;
    r69 = [self->_bioView wrappedHeightForWidth:v2];
    r70 = [self->_bioView setFrame:CGRectMake(28, d1, d2, d3)];
    r71 = [self->_bioView frame];
    r72 = DY_SDK_CALL(CGRectGetMaxY, r71);

label_0x169670: ;
    r73 = [self->_locationCard isHidden];
    if ((r73 & 1)) goto label_0x1696d0;
    r74 = [self->_locationLabel sizeThatFits:v2];
    r75 = [self->_locationCard setFrame:CGRectMake(((d8 - d2) * 0.5), 0.5, d2, 24)];
    r76 = [self->_locationCard frame];
    r77 = DY_SDK_CALL(CGRectGetMaxY, r76);

label_0x1696d0: ;
    if (!self->_visibleStatCount) goto label_0x1696fc;
    r78 = [self layoutProfileStats:0 vertically:v3];
    if ((*stack_chk_guard) != 0x404e000000000000) goto label_0x169714;
    return;

label_0x169714: ;

label_0x169208: ;
label_0x169214: ;
label_0x169254: ;
label_0x16927c: ;
label_0x169294: ;
label_0x16929c: ;
label_0x16930c: ;
label_0x169318: ;
label_0x169330: ;
label_0x169364: ;
label_0x169398: ;
label_0x1695cc: ;
label_0x1696fc: ;
label_0x169700: ;
    return;
}

// [0x169718..0x1697ec]
- (void)layoutProfileAvatar:(CGRect)layoutProfileAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    double d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DY_SDK_CALL(CGRectGetWidth, self, v30, layoutProfileAvatar);
    r2 = [self->_avatarControl setFrame:CGRectMake(layoutProfileAvatar, d1, d2, d3)];
    r3 = [self->_avatarControl bounds];
    r4 = [self->_avatarRingView setFrame:CGRectMake(layoutProfileAvatar, d1, d2, d3)];
    r5 = [self->_avatarRingView bounds];
    r6 = [self->_avatarRingGradient setFrame:CGRectMake(layoutProfileAvatar, d1, d2, d3)];
    r7 = [self->_avatarRingGradient setCornerRadius:(d12 * 0.5)];
    r8 = [self->_avatarRingView bounds];
    r9 = DY_SDK_CALL(CGRectInset, r8, v30, layoutProfileAvatar);
    r10 = [self->_avatarImageView setFrame:CGRectMake((d12 * 0.5), d1, d2, d3)];
    r11 = [self->_avatarImageView bounds];
    r12 = [self->_avatarImageView layer];
    r13 = [(id)r12 setCornerRadius:(d12 * 0.5)];
    r14 = DY_SDK_CALL(CGRectGetMaxX, r12, v30, layoutProfileAvatar);
    r15 = DY_SDK_CALL(CGRectGetMaxY, r14, v30, layoutProfileAvatar);
    [self->_avatarPlusBadge setFrame:CGRectMake((d12 * 0.5), ((d12 * 0.5) + -24), 24, 24)];
    return;
}

// [0x1697ec..0x169b88]
- (void)layoutProfileStats:(CGRect)layoutProfileStats vertically:(BOOL)vertically {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v30, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!self->_visibleStatCount) goto label_0x169b44;
    if ((layoutProfileStats & 1)) goto label_0x169844;
    r1 = DY_SDK_CALL(CGRectGetHeight, self, v30, layoutProfileStats, vertically);

label_0x169844: ;
    r2 = [self->_statsCard cornerRadius];
    if (d0 <= 0.2) goto label_0x169870;
    r3 = [self->_statsCard setCornerRadius:d0];

label_0x169870: ;
    r4 = [self->_statsCard setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [self->_statsOrbitalGlowView setFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [self->_statsCard cornerRadius];
    r7 = [self->_statsOrbitalGlowView setCornerRadius:d0];
    r8 = [TKKSConfig shared];
    r9 = [TKKSProfileLayoutCatalog specForMode:self->_profileMode];
    if ((layoutProfileStats & 1)) goto label_0x1698e8;
    r10 = [(id)r9 showOrbitalGlow];
    if (!r10) goto label_0x1698e8;
    r11 = [self->_statsCard isHidden];
    if (!(r11 & 1)) goto label_0x169b78;

label_0x1698e8: ;

label_0x1698ec: ;
    r12 = [(id)r8 profileStatsGlowSpeed];
    r13 = [self->_statsOrbitalGlowView syncWithEnabled:0 speed:self->_lightBackdrop lightBackdrop:v4];
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, 0, self->_lightBackdrop);
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, 0, self->_lightBackdrop);
    r16 = [self->_statControls count];
    if (0 >= r16) goto label_0x169b18;
    r17 = [self->_statControls objectAtIndexedSubscript:0];
    r18 = [(id)r17 isHidden];
    if ((r18 & 1)) goto label_0x169b0c;
    r19 = [self->_statTitleLabels objectAtIndexedSubscript:0];
    r20 = [self->_statValueLabels objectAtIndexedSubscript:0];
    if (!layoutProfileStats) goto label_0x169a50;
    goto label_0x169a94;

label_0x169a50: ;

label_0x169a94: ;
    r21 = [(id)r17 setFrame:CGRectMake(d0, d1, d2, d3)];
    r22 = [(id)r19 setTextAlignment:1];
    r23 = [(id)r19 setFrame:CGRectMake(d0, d1, d2, d3)];
    r24 = [(id)r20 setTextAlignment:1];
    r25 = [(id)r20 setFrame:CGRectMake(d0, d1, d2, d3)];
    if (!0) goto label_0x169afc;
    r26 = [self->_statDividers objectAtIndexedSubscript:(0 - 1)];
    r27 = [(id)r26 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x169afc: ;
    goto label_0x1699a0;
    return;

label_0x169b44: ;
    [self->_statsOrbitalGlowView setHidden:1];
    return;

label_0x169b78: ;
    r28 = [(id)r8 profileStatsGlowEnabled];
    goto label_0x1698ec;

label_0x1699a0: ;
label_0x169b0c: ;
label_0x169b18: ;
    return;
}

// [0x169b88..0x169fc4]
- (double)layoutBentoForWidth:(double)layoutBentoForWidth topInset:(double)topInset applyFrames:(BOOL)applyFrames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v2, v3;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self->_douyinIDLabel isHidden];
    r2 = [self->_bioView isHidden];
    if ((r2 & 1)) goto label_0x169c68;
    r3 = [self->_bioView attributedText];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x169c64;
    r5 = [self->_bioView wrappedHeightForWidth:layoutBentoForWidth];
    r6 = [self->_locationCard isHidden];
    r7 = [self->_editPillCard isHidden];
    if (!self->_visibleStatCount) goto label_0x169d08;

label_0x169d08: ;
    if (!layoutBentoForWidth) goto label_0x169f98;
    r8 = [self->_bentoIdentityCard setFrame:CGRectMake(16, d1, d2, d3)];
    if (!self->_visibleStatCount) goto label_0x169e08;
    r9 = [self layoutProfileStats:1 vertically:v3];
    if ((r7 & 1)) goto label_0x169dc8;
    r10 = [self->_editPillCard setFrame:CGRectMake((d13 + (self->_visibleStatCount * 44)), ((d13 + (self->_visibleStatCount * 44)) + 8), 8, 44)];

label_0x169dc8: ;
    r11 = [self layoutProfileAvatar:v2];
    goto label_0x169e58;

label_0x169e08: ;
    r12 = [self layoutProfileAvatar:v2];
    if ((r7 & 1)) goto label_0x169e4c;
    r13 = [self->_editPillCard setFrame:CGRectMake(28, (((d13 + ((d15 - d9) * d0)) + 60) + 8), 84, 44)];

label_0x169e4c: ;
    r14 = [self->_accountSwitchCard isHidden];
    r15 = [self->_nicknameLabel sizeThatFits:v2];
    r16 = [self->_nicknameLabel setFrame:CGRectMake((d11 - (d13 + (d9 + d2))), 28, d2, 28)];
    if (d13 <= 0.0) goto label_0x169ef8;
    r17 = [self->_nicknameLabel frame];
    r18 = DY_SDK_CALL(CGRectGetMaxX, r17);
    r19 = [self->_accountSwitchCard setFrame:CGRectMake(((d11 - (d13 + (d9 + d2))) + 4), (28 - d13), d2, 28)];

label_0x169ef8: ;
    r20 = [self->_douyinIDLabel isHidden];
    if ((r20 & 1)) goto label_0x169f24;
    r21 = [self->_douyinIDLabel setFrame:CGRectMake(3, ((d12 + d8) + 3), d2, 16)];

label_0x169f24: ;
    r22 = [self->_bioView isHidden];
    if ((r22 & 1)) goto label_0x169f54;
    if (d9 <= 0.0) goto label_0x169f54;
    r23 = [self->_bioView setFrame:CGRectMake(6, (d8 + 6), d2, d3)];
    r24 = [self->_locationCard isHidden];
    if ((r24 & 1)) goto label_0x169f98;
    r25 = [self->_locationLabel sizeThatFits:v2];
    r26 = [self->_locationCard setFrame:CGRectMake((22 + (d2 * -0.5)), ((6 + d8) + 6), d2, 24)];

label_0x169f98: ;
    return ((d0 + d13) + 10);

label_0x169c64: ;
label_0x169c68: ;
label_0x169e58: ;
label_0x169f54: ;
    return (double)DYVal();
}

// [0x169fc4..0x16c220]
- (double)layoutExtendedMode:(NSInteger)layoutExtendedMode width:(double)width topInset:(double)topInset applyFrames:(BOOL)applyFrames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r177, r178;
    DYVal r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193, r194;
    DYVal r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209, r210;
    DYVal r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225, r226;
    DYVal r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240, r241, r242;
    DYVal r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256, r257, r258;
    DYVal r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272, r273, r274;
    DYVal r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288, r289, r291;
    DYVal r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304, r305, r306, r307;
    DYVal r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320, r321, r322, r323;
    DYVal r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    double ftmp128 = 0.0, ftmp176 = 0.0, ftmp290 = 0.0;
    DYVal v0, v2, v29, v3, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [TKKSProfileLayoutCatalog specForMode:layoutExtendedMode];
    r2 = [self->_douyinIDLabel isHidden];
    if (!(r2 & 1)) goto label_0x16a020;
    goto label_0x16a03c;

label_0x16a020: ;
    r3 = [self->_douyinIDLabel text];
    r4 = [(id)r3 length];

label_0x16a03c: ;
    r5 = [self->_locationCard isHidden];
    if (!(r5 & 1)) goto label_0x16a068;
    goto label_0x16a08c;

label_0x16a068: ;
    r6 = [self[v8[0x54c]] text];
    r7 = [(id)r6 length];

label_0x16a08c: ;
    r8 = [self->_editPillCard isHidden];
    r9 = [self->_accountSwitchCard isHidden];
    r10 = [(id)r1 topStamp];
    r11 = [(id)r10 length];
    r12 = [(id)r1 archetype];
    if (r12) goto label_0x16a284;
    r13 = [(id)r1 frameless];
    if (!r13) goto label_0x16a284;
    r14 = [(id)r1 avatarSize];
    r15 = [self->_bioView isHidden];
    if ((r15 & 1)) goto label_0x16a154;
    r16 = [self->_bioView attributedText];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x16a150;
    r18 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16a154: ;
    if (!width) goto label_0x16bdcc;
    r19 = [self layoutProfileAvatar:v2];
    r20 = [self->_nicknameLabel sizeThatFits:v2];
    r21 = [self->_nicknameLabel setFrame:CGRectMake(((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5), 0.5, 0.0, 26)];
    if (d11 <= 0.0) goto label_0x16b58c;
    r22 = [self->_nicknameLabel frame];
    r23 = DY_SDK_CALL(CGRectGetMaxX, r22);
    r24 = [self->_accountSwitchCard setFrame:CGRectMake((((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5) + 4), 1, 0.0, 26)];
    if ((r8 & 1)) goto label_0x16b5b0;
    r25 = [self->_accountSwitchCard frame];
    r26 = DY_SDK_CALL(CGRectGetMaxX, r25);
    goto label_0x16b5a4;
    r27 = [(id)r1 archetype];
    if (r27 != 2) goto label_0x16a2ec;
    r28 = [(id)r1 showFilmHoles];
    r29 = [(id)r1 showFilmHoles];
    r30 = [(id)r1 showFilmHoles];
    r31 = [(id)r1 showPolaroidMat];
    if (!(r31 & 1)) goto label_0x16a5e8;
    goto label_0x16a5f0;
    r32 = [(id)r1 archetype];
    if (r32 != 3) goto label_0x16a604;
    r33 = [(id)r1 avatarSize];
    r34 = [self->_bioView isHidden];
    if ((r34 & 1)) goto label_0x16a340;
    r35 = [self->_bioView attributedText];
    r36 = [(id)r35 length];
    if (!r36) goto label_0x16a33c;
    r37 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16a340: ;
    if (!0) goto label_0x16b978;
    r38 = [(id)r1 cardCornerRadius];
    r39 = [self->_bentoIdentityCard setCornerRadius:(((d15 + 16) + -15) - ((d13 + 31) + d8))];
    r40 = [self->_bentoIdentityCard setFrame:CGRectMake(16, 100, -15, d3)];
    if (!r8) goto label_0x16a438;
    r41 = [self->_ticketTopStampLabel setFrame:CGRectMake(31, 100, (d15 + -30), 15)];

label_0x16a438: ;
    r42 = [self layoutProfileAvatar:v2];
    r43 = [(id)r1 avatarCornerRatio];
    r44 = [self->_avatarRingGradient setCornerRadius:(d13 * 31)];
    r45 = [(id)r1 avatarCornerRatio];
    r46 = [self->_avatarImageView layer];
    r47 = [(id)r46 setCornerRadius:(d13 * 31)];
    r48 = [self->_nicknameLabel sizeThatFits:v2];
    r49 = [self->_nicknameLabel setFrame:CGRectMake((((d9 - d8) - -2) - 58), 28, 0.0, 28)];
    if (d8 <= 0.0) goto label_0x16a4fc;
    r50 = [self->_nicknameLabel frame];
    r51 = DY_SDK_CALL(CGRectGetMaxX, r50);
    r52 = [self->_accountSwitchCard setFrame:CGRectMake(((((d9 - d8) - -2) - 58) + 4), ((d10 + 2) + 2), 0.0, 28)];

label_0x16a4fc: ;
    if ((r8 & 1)) goto label_0x16a520;
    r53 = [self->_editPillCard setFrame:CGRectMake((d1 + -52), (d12 + 2), 52, 24)];

label_0x16a520: ;
    if (!(r4 != 0)) goto label_0x16a548;
    r54 = [self->_douyinIDLabel setFrame:CGRectMake(4, ((d12 + 28) + 4), d2, 16)];

label_0x16a548: ;
    if (!(r7 != 0)) goto label_0x16a574;
    r55 = [self->_locationLabel sizeThatFits:v2];
    r56 = [self->_locationCard setFrame:CGRectMake(6, (d12 + 6), d2, 24)];

label_0x16a574: ;
    r57 = [self->_hairlineDivider setFrame:CGRectMake(31, 6, d2, 0.8)];
    if (d11 <= 0.0) goto label_0x16a5bc;
    r58 = [self->_bioView setFrame:CGRectMake(31, (((d0 + d10) + 6) + 8), d2, 0.8)];

label_0x16a5bc: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    r59 = [self->_bentoIdentityCard frame];
    r60 = DY_SDK_CALL(CGRectGetMaxY, r59);
    goto label_0x16b694;
    r61 = [(id)r1 avatarSize];
    r62 = [(id)r1 showPolaroidMat];
    if (!(r62 & 1)) goto label_0x16a830;
    goto label_0x16a838;
    r63 = [(id)r1 archetype];
    if (r63 != 4) goto label_0x16ab18;
    r64 = [(id)r1 centeredText];
    r65 = [(id)r1 avatarSize];
    if (!r64) goto label_0x16b008;
    r66 = [self->_bioView isHidden];
    if ((r66 & 1)) goto label_0x16a674;
    r67 = [self->_bioView attributedText];
    r68 = [(id)r67 length];
    if (!r68) goto label_0x16a670;
    r69 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16a674: ;
    if (!0) goto label_0x16b69c;
    r70 = [(id)r1 cardCornerRadius];
    r71 = [(*&(self->_bentoIdentityCard)) setCornerRadius:(68 + (d14 + ((30 + ((20 + ((((d8 + 14) + d9) + 12) + 26)) + 8)) + 14)))];
    r72 = [(*&(self->_bentoIdentityCard)) setFrame:CGRectMake(16, 68, (d13 + 8), d3)];
    if (!0x87e518) goto label_0x16a74c;
    r73 = [self->_ticketTopStampLabel setTextAlignment:1];
    r74 = [self->_ticketTopStampLabel setFrame:CGRectMake(30, 68, (d15 + -28), 15)];

label_0x16a74c: ;
    r75 = [self layoutProfileAvatar:v2];
    r76 = [(id)r1 avatarCornerRatio];
    r77 = [self->_avatarRingGradient setCornerRadius:(d9 * ((d12 - d9) * 0.5))];
    r78 = [(id)r1 avatarCornerRatio];
    r79 = [self->_avatarImageView layer];
    r80 = [(id)r79 setCornerRadius:(d9 * ((d12 - d9) * 0.5))];
    r81 = [self->_nicknameLabel sizeThatFits:v2];
    r82 = [self->_nicknameLabel setFrame:CGRectMake(((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5), 0.5, 0.0, 26)];
    if (d11 <= 0.0) goto label_0x16b980;
    r83 = [self->_nicknameLabel frame];
    r84 = DY_SDK_CALL(CGRectGetMaxX, r83);
    r85 = [self->_accountSwitchCard setFrame:CGRectMake((((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5) + 4), 1, 0.0, 26)];
    if ((r8 & 1)) goto label_0x16b9a0;
    r86 = [self->_accountSwitchCard frame];
    r87 = DY_SDK_CALL(CGRectGetMaxX, r86);
    goto label_0x16b994;
    r88 = [(id)r1 avatarSize];

label_0x16a838: ;
    r89 = [self->_bioView isHidden];
    if ((r89 & 1)) goto label_0x16a8a8;
    r90 = [self->_bioView attributedText];
    r91 = [(id)r90 length];
    if (!r91) goto label_0x16a8a4;
    r92 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16a8a8: ;
    if (!0) goto label_0x16c040;
    r93 = [(id)r1 cardCornerRadius];
    r94 = [self->_bentoIdentityCard setCornerRadius:(68 + (d12 + (d10 + (d12 + (30 + (46 + 6))))))];
    r95 = [self->_bentoIdentityCard setTransform:(v29 - 0xd0)];
    r96 = [self->_bentoIdentityCard setFrame:CGRectMake(16, 10, (d14 + 6), d3)];
    r97 = [(id)r1 cardTiltRad];
    if (16 <= 0.001) goto label_0x16a984;
    r98 = [(id)r1 cardTiltRad];
    r99 = DY_SDK_CALL(CGAffineTransformMakeRotation, r98, (v29 - 0xd0));
    r100 = [self->_bentoIdentityCard setTransform:(v29 - 0xd0)];

label_0x16a984: ;
    r101 = [(id)r1 showFilmHoles];
    if (!r101) goto label_0x16a9ec;
    r102 = [self->_filmTopStrip setFrame:CGRectMake(30, (d12 + 7), d2, 6)];
    r103 = [self->_filmBottomStrip setFrame:CGRectMake(30, ((d12 + 7) + -13), d2, 6)];

label_0x16a9ec: ;
    if (!0x87e518) goto label_0x16aa1c;
    r104 = [self->_ticketTopStampLabel setFrame:CGRectMake(-2, d1, d2, 15)];
    r105 = [(id)r1 showPolaroidMat];
    if (!r105) goto label_0x16ae78;
    r106 = [self->_polaroidMatView setTransform:(v29 - 0xd0)];
    r107 = [self->_polaroidMatView setFrame:CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, 15)];
    r108 = [(id)r1 avatarTiltRad];
    r109 = DY_SDK_CALL(CGAffineTransformMakeRotation, r108, (v29 - 0xd0));
    r110 = [self->_polaroidMatView setTransform:(v29 - 0xd0)];
    r111 = DY_SDK_CALL(CGRectGetMinX, r110, (v29 - 0xd0));
    r112 = DY_SDK_CALL(CGRectGetMinY, r111, (v29 - 0xd0));
    r113 = [self layoutProfileAvatar:(v29 - 0xd0)];
    r114 = [(id)r1 avatarCornerRatio];
    r115 = [self->_avatarRingGradient setCornerRadius:((d15 + -12) * -12)];
    r116 = [(id)r1 avatarCornerRatio];
    r117 = [self->_avatarImageView layer];
    r118 = [(id)r117 setCornerRadius:((d15 + -12) * -12)];
    r119 = [(id)r1 avatarTiltRad];
    r120 = DY_SDK_CALL(CGAffineTransformMakeRotation, r119, (v29 - 0xd0));
    r121 = [self->_avatarControl setTransform:(v29 - 0xd0)];
    goto label_0x16aed0;
    r122 = [(id)r1 archetype];
    if (r122 != 5) goto label_0x16b350;
    r123 = [(id)r1 avatarSize];
    r124 = [self->_bioView isHidden];
    if ((r124 & 1)) goto label_0x16ab6c;
    r125 = [self->_bioView attributedText];
    r126 = [(id)r125 length];
    if (!r126) goto label_0x16ab68;
    r127 = [self->_bioView wrappedHeightForWidth:(v29 - 0xd0)];

label_0x16ab6c: ;
    ftmp128 = (d8 + (((68 + (((((46 + d2) + 28) + (d13 + 8)) + 14) + d10)) + 20) + 14));
    if (!r117) goto label_0x16b978;
    r129 = [(id)r1 cardCornerRadius];
    r130 = [self->_bentoIdentityCard setCornerRadius:(((d15 + d10) + -14) - ((d11 + 30) + 12))];
    r131 = [self->_bentoIdentityCard setFrame:CGRectMake(16, 100, -14, (d15 + d10))];
    r132 = [self->_ticketTopStampLabel setTextAlignment:0];
    r133 = [self->_ticketTopStampLabel setFrame:CGRectMake(30, 100, (d15 + -28), 16)];
    r134 = [self layoutProfileAvatar:0];
    r135 = [(id)r1 avatarCornerRatio];
    r136 = [self->_avatarRingGradient setCornerRadius:(d11 * 30)];
    r137 = [(id)r1 avatarCornerRatio];
    r138 = [self->_avatarImageView layer];
    r139 = [(id)r138 setCornerRadius:(d11 * 30)];
    r140 = [self->_nicknameLabel sizeThatFits:0];
    r141 = [self->_nicknameLabel setFrame:CGRectMake((((d14 - ((d8 + 14) + 26)) - 6) - 52), 26, 0.0, 26)];
    if (14 <= 0.0) goto label_0x16ad44;
    r142 = [self->_nicknameLabel frame];
    r143 = DY_SDK_CALL(CGRectGetMaxX, r142, 0);
    r144 = [self->_accountSwitchCard setFrame:CGRectMake(((((d14 - ((d8 + 14) + 26)) - 6) - 52) + 4), ((((d8 + 14) + 26) + 2) + 1), 0.0, 26)];

label_0x16ad44: ;
    if ((r8 & 1)) goto label_0x16ad64;
    r145 = [self->_editPillCard setFrame:CGRectMake((d1 + -46), (d15 + 1), 46, 24)];

label_0x16ad64: ;
    if (!(r4 != 0)) goto label_0x16ad8c;
    r146 = [self->_douyinIDLabel setFrame:CGRectMake(3, ((d15 + 26) + 3), d2, 16)];

label_0x16ad8c: ;
    if (!(r7 != 0)) goto label_0x16adbc;
    r147 = [self->_locationLabel sizeThatFits:v2];
    r148 = [self->_locationCard setFrame:CGRectMake(4, (d12 + 4), d2, 24)];

label_0x16adbc: ;
    if (d13 <= 0.0) goto label_0x16ade8;
    r149 = [self->_bioView setFrame:CGRectMake(30, ((d1 + 72) + 8), d2, d3)];

label_0x16ade8: ;
    r150 = [UIBezierPath bezierPath];
    r151 = [(id)r150 moveToPoint:v2];
    r152 = [(id)r150 addLineToPoint:v2];
    r153 = [(id)r150 CGPath];
    r154 = [self->_ticketDashLayer setPath:r153];
    if (!self->_visibleStatCount) goto label_0x16bdd4;
    r155 = [self layoutProfileStats:0 vertically:v3];
    goto label_0x16bdd8;

label_0x16ae78: ;
    r156 = [self layoutProfileAvatar:v2];
    r157 = [(id)r1 avatarCornerRatio];
    r158 = [self->_avatarRingGradient setCornerRadius:(d15 * d0)];
    r159 = [(id)r1 avatarCornerRatio];
    r160 = [self->_avatarImageView layer];
    r161 = [(id)r160 setCornerRadius:(d15 * d0)];

label_0x16aed0: ;
    r162 = [self->_nicknameLabel sizeThatFits:v2];
    r163 = [self->_nicknameLabel setFrame:CGRectMake((((d13 - d10) - d1) - 52), 26, 0.0, 26)];
    if (d10 <= 0.0) goto label_0x16af58;
    r164 = [self->_nicknameLabel frame];
    r165 = DY_SDK_CALL(CGRectGetMaxX, r164);
    r166 = [self->_accountSwitchCard setFrame:CGRectMake(((((d13 - d10) - d1) - 52) + 4), ((d10 + 2) + 1), 0.0, 26)];

label_0x16af58: ;
    if ((r8 & 1)) goto label_0x16af74;
    r167 = [self->_editPillCard setFrame:CGRectMake((d1 + -46), (d8 + 1), 46, 24)];

label_0x16af74: ;
    if (!(r4 != 0)) goto label_0x16af9c;
    r168 = [self->_douyinIDLabel setFrame:CGRectMake(3, ((d8 + 26) + 3), d2, 16)];

label_0x16af9c: ;
    if (d14 <= 0.0) goto label_0x16afbc;
    r169 = [self[r150] setFrame:CGRectMake(6, (d8 + 6), d2, d3)];

label_0x16afbc: ;
    if (!(r7 != 0)) goto label_0x16aff0;
    r170 = [self->_locationLabel sizeThatFits:v2];
    r171 = [self->_locationCard setFrame:CGRectMake(6, (d8 + 6), d2, 24)];

label_0x16aff0: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    goto label_0x16b684;

label_0x16b008: ;
    r172 = [self->_bioView isHidden];
    if ((r172 & 1)) goto label_0x16b040;
    r173 = [self->_bioView attributedText];
    r174 = [(id)r173 length];
    if (!r174) goto label_0x16b03c;
    r175 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16b040: ;
    if (!0) goto label_0x16ba6c;
    ftmp176 = ((((0.0 + (d11 + ((((d8 + 14) + d2) + (d13 + 10)) + 14))) + 16) + -14) - (((d9 + 30) + 34) + 12));
    r177 = [(id)r1 cardCornerRadius];
    r178 = [(*&(self->_bentoIdentityCard)) setCornerRadius:ftmp176];
    r179 = [(*&(self->_bentoIdentityCard)) setFrame:CGRectMake(16, 90, 12, -14)];
    if (!r8) goto label_0x16b154;
    r180 = [self->_ticketTopStampLabel setTextAlignment:0];
    r181 = [self->_ticketTopStampLabel setFrame:CGRectMake(30, 90, ((0.0 + (d11 + ((((d8 + 14) + d2) + (d13 + 10)) + 14))) + -28), 15)];

label_0x16b154: ;
    r182 = [self->_vinylDiscView setFrame:CGRectMake(-0.52, (d12 + 3), d2, d3)];
    r183 = [self->_vinylDiscView layer];
    r184 = [(id)r183 setCornerRadius:-0.52];
    r185 = [self->_vinylCenterDot setFrame:CGRectMake((((d9 + -6) + -22) * 0.5), (d12 + 3), 22, 22)];
    r186 = [self->_vinylCenterDot layer];
    r187 = [(id)r186 setCornerRadius:11];
    r188 = [self layoutProfileAvatar:v2];
    r189 = [(id)r1 avatarCornerRatio];
    r190 = [self->_avatarRingGradient setCornerRadius:(d9 * 30)];
    r191 = [(id)r1 avatarCornerRatio];
    r192 = [self->_avatarImageView layer];
    r193 = [(id)r192 setCornerRadius:(d9 * 30)];
    r194 = [self->_nicknameLabel sizeThatFits:v2];
    r195 = [self->_nicknameLabel setFrame:CGRectMake((((d15 - 0.5) - 6) - 48), 26, 0.0, 26)];
    if (0.5 <= 0.0) goto label_0x16b2a0;
    r196 = [self->_nicknameLabel frame];
    r197 = DY_SDK_CALL(CGRectGetMaxX, r196);
    r198 = [self->_accountSwitchCard setFrame:CGRectMake(((((d15 - 0.5) - 6) - 48) + 4), ((d12 + 4) + 1), 0.0, 26)];

label_0x16b2a0: ;
    if ((r8 & 1)) goto label_0x16b2c0;
    r199 = [self->_editPillCard setFrame:CGRectMake((d1 + -44), (d9 + 1), 44, 24)];

label_0x16b2c0: ;
    if (!(r4 != 0)) goto label_0x16b2f0;
    r200 = [self->_douyinIDLabel setFrame:CGRectMake(3, ((d9 + 26) + 3), d2, 16)];

label_0x16b2f0: ;
    if (!(r7 != 0)) goto label_0x16b324;
    r201 = [self->_locationLabel sizeThatFits:v2];
    r202 = [self->_locationCard setFrame:CGRectMake(6, (d9 + 6), d2, 24)];

label_0x16b324: ;
    if (d13 <= 0.0) goto label_0x16ba44;
    goto label_0x16ba40;
    r203 = [(id)r1 archetype];
    if (r203 != 6) goto label_0x16b6a4;
    r204 = [(id)r1 avatarOnRight];
    if (!r204) goto label_0x16ba78;
    r205 = [(id)r1 avatarSize];
    r206 = [self->_bioView isHidden];
    if ((r206 & 1)) goto label_0x16b3ac;
    r207 = [self->_bioView attributedText];
    r208 = [(id)r207 length];
    if (!r208) goto label_0x16b3a8;
    r209 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16b3ac: ;
    if (!0) goto label_0x16b978;
    r210 = [(id)r1 cardCornerRadius];
    r211 = [self->_bentoIdentityCard setCornerRadius:((d8 - d10) + -14)];
    r212 = [self->_bentoIdentityCard setFrame:CGRectMake(16, 100, d2, d3)];
    if (!0x87e518) goto label_0x16b498;
    r213 = [self->_ticketTopStampLabel setTextAlignment:0];
    r214 = [self->_ticketTopStampLabel setFrame:CGRectMake(31, 100, d2, 15)];

label_0x16b498: ;
    r215 = [self layoutProfileAvatar:v2];
    r216 = [(id)r1 avatarCornerRatio];
    r217 = [self->_avatarRingGradient setCornerRadius:(d10 * (((d0 + d15) + -15) - d10))];
    r218 = [(id)r1 avatarCornerRatio];
    r219 = [self->_avatarImageView layer];
    r220 = [(id)r219 setCornerRadius:(d10 * (((d0 + d15) + -15) - d10))];
    r221 = [self->_nicknameLabel sizeThatFits:v2];
    r222 = [self->_nicknameLabel setFrame:CGRectMake(31, 28, 0.0, 28)];
    if (d11 <= 0.0) goto label_0x16be18;
    r223 = [self->_nicknameLabel frame];
    r224 = DY_SDK_CALL(CGRectGetMaxX, r223);
    r225 = [self->_accountSwitchCard setFrame:CGRectMake((31 + 4), 4, 0.0, 28)];
    if ((r8 & 1)) goto label_0x16be38;
    r226 = [self->_accountSwitchCard frame];
    r227 = DY_SDK_CALL(CGRectGetMaxX, r226);
    goto label_0x16be2c;

label_0x16b58c: ;
    if ((0x87e518 & 1)) goto label_0x16b5b0;
    r228 = [self->_nicknameLabel frame];
    r229 = DY_SDK_CALL(CGRectGetMaxX, r228);
    r230 = [self->_editPillCard setFrame:CGRectMake((d0 + 8), 8, 46, 24)];

label_0x16b5b0: ;
    if (!(r4 != 0)) goto label_0x16b5d8;
    r231 = [self->_douyinIDLabel setFrame:CGRectMake(24, (d13 + 4), (d10 + -48), 16)];

label_0x16b5d8: ;
    if (d8 <= 0.0) goto label_0x16b604;
    r232 = [self->_bioView setFrame:CGRectMake(28, (d13 + 8), (d10 + -56), d3)];

label_0x16b604: ;
    if (!(r7 != 0)) goto label_0x16b650;
    r233 = [self->_locationLabel sizeThatFits:v2];
    r234 = [self->_locationCard setFrame:CGRectMake(((d10 - d2) * 0.5), (d13 + 8), d2, 24)];

label_0x16b650: ;
    r235 = [self->_hairlineDivider setFrame:CGRectMake(34, (d13 + 5), (d9 + -36), 0.7)];
    if (!self->_visibleStatCount) goto label_0x16c040;

label_0x16b684: ;
    r236 = [self layoutProfileStats:0 vertically:v3];
    goto label_0x16c040;

label_0x16b69c: ;
    goto label_0x16ba6c;

label_0x16b6a4: ;
    r237 = [(id)r1 doubleTier];
    if (!r237) goto label_0x16bc2c;
    r238 = [self->_bioView isHidden];
    if ((r238 & 1)) goto label_0x16b6f0;
    r239 = [self->_bioView attributedText];
    r240 = [(id)r239 length];
    if (!r240) goto label_0x16b6ec;
    r241 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16b6f0: ;
    if (!0) goto label_0x16b978;
    r242 = [(id)r1 cardCornerRadius];
    r243 = [self->_bentoIdentityCard setCornerRadius:((68 + ((d15 + 92) + (((32 + (d9 + 14)) + 32) + 10))) + 10)];
    r244 = [self->_bentoIdentityCard setFrame:CGRectMake(16, (68 + ((d15 + 92) + (((32 + (d9 + 14)) + 32) + 10))), 68, 92)];
    r245 = [self layoutProfileAvatar:v2];
    r246 = [self->_nicknameLabel sizeThatFits:v2];
    r247 = [self->_nicknameLabel setFrame:CGRectMake(108, 22, 0.0, 26)];
    if (d11 <= 0.0) goto label_0x16b860;
    r248 = [self->_nicknameLabel frame];
    r249 = DY_SDK_CALL(CGRectGetMaxX, r248);
    r250 = [self->_accountSwitchCard setFrame:CGRectMake((108 + 4), ((d15 + 33) + 1), 0.0, 26)];

label_0x16b860: ;
    if ((r8 & 1)) goto label_0x16b88c;
    r251 = [self->_editPillCard setFrame:CGRectMake((((d14 + 16) + -16) + -46), (d12 + 1), 46, 24)];

label_0x16b88c: ;
    if (!(r4 != 0)) goto label_0x16b8bc;
    r252 = [self->_douyinIDLabel setTextAlignment:0];
    r253 = [self->_douyinIDLabel setFrame:CGRectMake(108, (d12 + 30), d2, 16)];

label_0x16b8bc: ;
    if (d8 <= 0.0) goto label_0x16bf14;
    r254 = [self->_secondTierCard setHidden:0];
    r255 = [self->_secondTierCard setCornerRadius:22];
    r256 = [self->_secondTierCard setFrame:CGRectMake(16, d1, d2, d3)];
    if (d9 <= 0.0) goto label_0x16b928;
    r257 = [self->_bioView setFrame:CGRectMake(32, d1, d2, d3)];

label_0x16b928: ;
    if (!(r7 != 0)) goto label_0x16b96c;
    r258 = [self->_locationLabel sizeThatFits:v2];
    r259 = [self->_locationCard setFrame:CGRectMake(((d10 - d2) * 0.5), (d13 + 2), d2, 24)];

label_0x16b96c: ;
    goto label_0x16bf28;

label_0x16b978: ;
    goto label_0x16c040;

label_0x16b980: ;
    if ((r8 & 1)) goto label_0x16b9a0;
    r260 = [self->_secondTierCard frame];
    r261 = DY_SDK_CALL(CGRectGetMaxX, r260);
    r262 = [self->_editPillCard setFrame:CGRectMake((d0 + 8), 8, 46, 24)];

label_0x16b9a0: ;
    if (!(r4 != 0)) goto label_0x16b9c8;
    r263 = [self->_douyinIDLabel setFrame:CGRectMake(32, ((d9 + 26) + 4), d2, 16)];

label_0x16b9c8: ;
    if (d13 <= 0.0) goto label_0x16b9fc;
    r264 = [self->_bioView setFrame:CGRectMake(34, (d9 + 8), (d2 + -36), d3)];

label_0x16b9fc: ;
    if (!(r7 != 0)) goto label_0x16ba44;
    r265 = [self->_locationLabel sizeThatFits:v2];

label_0x16ba40: ;
    r266 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x16ba44: ;
    if (!self->_visibleStatCount) goto label_0x16ba6c;
    r267 = [(*(d15 + 92)) frame];
    r268 = DY_SDK_CALL(CGRectGetMaxY, r267);
    r269 = [self layoutProfileStats:0 vertically:v3];

label_0x16ba6c: ;
    goto label_0x16c040;

label_0x16ba78: ;
    r270 = [(id)r1 avatarSize];
    r271 = [self->_bioView isHidden];
    if ((r271 & 1)) goto label_0x16bae0;
    r272 = [self->_bioView attributedText];
    r273 = [(id)r272 length];
    if (!r273) goto label_0x16badc;
    r274 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16bae0: ;
    if (!0) goto label_0x16c03c;
    r275 = [self->_verticalSpineLabel setFrame:CGRectMake(((d3 + -16) + -24), (d4 + 6), 24, 108)];
    r276 = [self layoutProfileAvatar:v2];
    r277 = [self->_nicknameLabel sizeThatFits:v2];
    r278 = [self->_nicknameLabel setFrame:CGRectMake(22, 28, 0.0, 28)];
    if (d14 <= 0.0) goto label_0x16bf4c;
    r279 = [self->_nicknameLabel frame];
    r280 = DY_SDK_CALL(CGRectGetMaxX, r279);
    r281 = [self->_accountSwitchCard setFrame:CGRectMake((22 + 4), 2, 0.0, 28)];
    if ((r8 & 1)) goto label_0x16bf74;
    r282 = [self->_accountSwitchCard frame];
    r283 = DY_SDK_CALL(CGRectGetMaxX, r282);
    goto label_0x16bf64;

label_0x16bc2c: ;
    r284 = [(id)r1 avatarSize];
    r285 = [self->_bioView isHidden];
    if ((r285 & 1)) goto label_0x16bc74;
    r286 = [self->_bioView attributedText];
    r287 = [(id)r286 length];
    if (!r287) goto label_0x16bc70;
    r288 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16bc74: ;
    r289 = [(id)r1 showBackDeck];
    ftmp290 = (72 + (d10 + ((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16)));
    if (!0) goto label_0x16bdcc;
    r291 = [(id)r1 showBackDeck];
    if (!r291) goto label_0x16bd74;
    r292 = [self->_decorBackCard2 setFrame:CGRectMake(34, 72, (10 + -36), (((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16) + -8))];
    r293 = [self->_decorBackCard1 setFrame:CGRectMake(25, (d14 + 7), (10 + -18), (((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16) + -4))];
    r294 = [(id)r1 cardCornerRadius];
    r295 = [self->_bentoIdentityCard setCornerRadius:25];
    r296 = [self->_bentoIdentityCard setFrame:CGRectMake(16, (d14 + 7), (10 + -18), (((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16) + -4))];
    if (!r8) goto label_0x16c06c;
    r297 = [self->_ticketTopStampLabel setTextAlignment:1];
    r298 = [self->_ticketTopStampLabel setFrame:CGRectMake(32, (d14 + 7), (10 + -18), 15)];
    goto label_0x16c074;

label_0x16bdcc: ;
    goto label_0x16c040;

label_0x16bdd4: ;

label_0x16bdd8: ;
    r299 = [self->_ticketBarcodeView setFrame:CGRectMake((d9 + -148), (d8 + 2), 148, 14)];
    goto label_0x16c040;

label_0x16be18: ;
    if ((r286 & 1)) goto label_0x16be38;
    r300 = [self->_bentoIdentityCard frame];
    r301 = DY_SDK_CALL(CGRectGetMaxX, r300);
    r302 = [self->_editPillCard setFrame:CGRectMake((d0 + 6), 6, 46, 24)];

label_0x16be38: ;
    if (!(r4 != 0)) goto label_0x16be5c;
    r303 = [self->_douyinIDLabel setFrame:CGRectMake(31, ((d10 + 28) + 4), d2, 16)];

label_0x16be5c: ;
    if (!(r7 != 0)) goto label_0x16be94;
    r304 = [self->_locationLabel sizeThatFits:v2];
    r305 = [self->_locationCard setFrame:CGRectMake(31, (d10 + 6), d2, 24)];

label_0x16be94: ;
    r306 = [self->_hairlineDivider setFrame:CGRectMake(31, 5, d2, 0.7)];
    if (d13 <= 0.0) goto label_0x16bee0;
    r307 = [self->_bioView setFrame:CGRectMake(31, (((d0 + d9) + 5) + 7), d2, 0.7)];

label_0x16bee0: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    r308 = [self[(d14 + -32)] frame];
    r309 = DY_SDK_CALL(CGRectGetMaxY, r308);
    goto label_0x16b694;

label_0x16bf14: ;
    r310 = [self->_secondTierCard setHidden:1];

label_0x16bf28: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    goto label_0x16b694;

label_0x16bf4c: ;
    if ((0 & 1)) goto label_0x16bf74;
    r311 = [self->_bentoIdentityCard frame];
    r312 = DY_SDK_CALL(CGRectGetMaxX, r311);
    r313 = [self->_editPillCard setFrame:CGRectMake((d0 + 8), 8, 48, 24)];

label_0x16bf74: ;
    if (!(r4 != 0)) goto label_0x16bf98;
    r314 = [self->_douyinIDLabel setFrame:CGRectMake(22, (d13 + 4), d2, 16)];

label_0x16bf98: ;
    if (d9 <= 0.0) goto label_0x16bfc0;
    r315 = [self->_bioView setFrame:CGRectMake(22, (d13 + 10), d2, d3)];

label_0x16bfc0: ;
    if (!(r7 != 0)) goto label_0x16bffc;
    r316 = [self->_locationLabel sizeThatFits:v2];
    r317 = [self->_locationCard setFrame:CGRectMake(22, (d13 + 6), d2, 24)];
    r318 = [self->_hairlineDivider setFrame:CGRectMake(22, ((d13 + 30) + 6), d2, 0.7)];
    if (!self->_visibleStatCount) goto label_0x16c03c;
    r319 = [self layoutProfileStats:0 vertically:v3];

label_0x16c03c: ;
    return d0;

label_0x16c074: ;
    r320 = [self layoutProfileAvatar:v2];
    r321 = [self->_nicknameLabel sizeThatFits:v2];
    r322 = [self->_nicknameLabel setFrame:CGRectMake(((d14 - (d15 + (d11 + (d9 + 0.0)))) * 0.5), 26, 0.0, 26)];
    if (d11 <= 0.0) goto label_0x16c134;
    r323 = [self->_nicknameLabel frame];
    r324 = DY_SDK_CALL(CGRectGetMaxX, r323);
    r325 = [self->_accountSwitchCard setFrame:CGRectMake((((d14 - (d15 + (d11 + (d9 + 0.0)))) * 0.5) + 4), 1, 0.0, 26)];
    if ((r8 & 1)) goto label_0x16c160;
    r326 = [self->_accountSwitchCard frame];
    r327 = DY_SDK_CALL(CGRectGetMaxX, r326);
    goto label_0x16c154;

label_0x16c134: ;
    if ((r8 & 1)) goto label_0x16c160;
    r328 = [self->_nicknameLabel frame];
    r329 = DY_SDK_CALL(CGRectGetMaxX, r328);
    r330 = [self->_editPillCard setFrame:CGRectMake((d0 + 8), 8, 46, 24)];

label_0x16c160: ;
    if (!(r4 != 0)) goto label_0x16c188;
    r331 = [self->_douyinIDLabel setFrame:CGRectMake(32, ((d8 + 26) + 4), d2, 16)];

label_0x16c188: ;
    if (d13 <= 0.0) goto label_0x16c1b8;
    r332 = [self->_bioView setFrame:CGRectMake(34, (d10 + 8), (d2 + -36), d3)];

label_0x16c1b8: ;
    if (!(r7 != 0)) goto label_0x16c200;
    r333 = [self->_locationLabel sizeThatFits:v2];
    r334 = [self->_locationCard setFrame:CGRectMake((((-40 + 22) - d2) * 0.5), (d10 + 8), d2, 24)];

label_0x16c200: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    r335 = [self->_bentoIdentityCard frame];
    r336 = DY_SDK_CALL(CGRectGetMaxY, r335);
    goto label_0x16b688;

label_0x16a150: ;
label_0x16a284: ;
label_0x16a2ec: ;
label_0x16a33c: ;
label_0x16a5e8: ;
label_0x16a5f0: ;
label_0x16a604: ;
label_0x16a670: ;
label_0x16a830: ;
label_0x16a8a4: ;
label_0x16aa1c: ;
label_0x16ab18: ;
label_0x16ab68: ;
label_0x16b03c: ;
label_0x16b350: ;
label_0x16b3a8: ;
label_0x16b5a4: ;
label_0x16b688: ;
label_0x16b694: ;
label_0x16b6ec: ;
label_0x16b994: ;
label_0x16badc: ;
label_0x16bc70: ;
label_0x16bd74: ;
label_0x16be2c: ;
label_0x16bf64: ;
label_0x16bffc: ;
label_0x16c040: ;
label_0x16c06c: ;
label_0x16c154: ;
    return (double)DYVal();
}

// [0x16c220..0x16e1c0]
- (double)layoutBespokeNMode:(NSInteger)layoutBespokeNMode width:(double)width topInset:(double)topInset applyFrames:(BOOL)applyFrames {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176, r177;
    DYVal r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192, r193;
    DYVal r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208, r209;
    DYVal r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224, r225;
    DYVal r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240, r241;
    DYVal r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256, r257;
    DYVal r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272, r273;
    DYVal r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288, r289;
    DYVal r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304, r305;
    DYVal r306, r307;
    double ftmp98 = 0.0;
    DYVal v0, v2, v29, v3, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self->_douyinIDLabel isHidden];
    if (!(r1 & 1)) goto label_0x16c25c;
    goto label_0x16c278;

label_0x16c25c: ;
    r2 = [self->_douyinIDLabel text];
    r3 = [(id)r2 length];

label_0x16c278: ;
    r4 = [self->_locationCard isHidden];
    if (!(r4 & 1)) goto label_0x16c29c;
    goto label_0x16c2c0;

label_0x16c29c: ;
    r5 = [self[v8[0x54c]] text];
    r6 = [(id)r5 length];

label_0x16c2c0: ;
    r7 = [self->_editPillCard isHidden];
    r8 = [self->_accountSwitchCard isHidden];
    if ((layoutBespokeNMode - 8) hi 8) goto label_0x16d770;
    return ((0x16c32c + (0x5c2256[(layoutBespokeNMode - 8)] << 2)))(r8);
    r9 = [self->_bioView isHidden];
    if ((r9 & 1)) goto label_0x16c380;
    r10 = [self->_bioView attributedText];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x16c37c;
    r12 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16c380: ;
    if (!width) goto label_0x16df64;
    r13 = [self->_nCoverBannerView setFrame:CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12))];
    r14 = [self->_nCoverBannerView bounds];
    r15 = [self->_nCoverFallbackGrad setFrame:CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12))];
    r16 = [self->_nCoverBannerView bounds];
    r17 = [self->_nCoverImageView setFrame:CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12))];
    r18 = [self->_nCoverBannerView bounds];
    r19 = [self->_nCoverFadeMask setFrame:CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12))];
    r20 = [self->_snapshot coverURL];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x16c49c;
    r22 = [self->_nCoverImageView image];
    if (r22) goto label_0x16c4a0;
    r23 = [TKKSImageLoader shared];
    r24 = [self->_snapshot coverURL];
    r25 = [(id)r23 loadURL:r24 placeholder:0 title:@"" intoImageView:self->_nCoverImageView];

label_0x16c4a0: ;
    r26 = [self layoutProfileAvatar:v2];
    r27 = [self->_avatarRingGradient setCornerRadius:18];
    r28 = [self->_avatarImageView layer];
    r29 = [(id)r28 setCornerRadius:15];
    r30 = [self->_ticketTopStampLabel setTextAlignment:0];
    r31 = [self->_ticketTopStampLabel setFrame:CGRectMake(18, (((d13 + -60) + -10) + -2), d2, 13)];
    r32 = [self->_nicknameLabel sizeThatFits:0];
    r33 = [self->_nicknameLabel setFrame:CGRectMake(18, (((d13 + -60) + -10) + 13), 0.0, 28)];
    if (d10 <= 0.0) goto label_0x16dae4;
    r34 = [self->_nicknameLabel frame];
    r35 = DY_SDK_CALL(CGRectGetMaxX, r34, 0);
    r36 = [self->_accountSwitchCard setFrame:CGRectMake((18 + 4), 15, 0.0, 28)];
    if ((r7 & 1)) goto label_0x16db04;
    r37 = [self->_accountSwitchCard frame];
    r38 = DY_SDK_CALL(CGRectGetMaxX, r37, 0);
    goto label_0x16dafc;
    r39 = [self->_bioView isHidden];
    if ((r39 & 1)) goto label_0x16c5f4;
    r40 = [self->_bioView attributedText];
    r41 = [(id)r40 length];
    if (!r41) goto label_0x16c5f0;
    r42 = [self->_bioView wrappedHeightForWidth:0];

label_0x16c5f4: ;
    if (!0) goto label_0x16df64;
    r43 = [self->_nDarkIslandPill setFrame:CGRectMake(16, (((d11 + 66) + 12) + ((58 + (28 + 14)) + 12)), ((58 + (28 + 14)) + 12), 66)];
    r44 = [self->_nDarkIslandPill layer];
    r45 = [(id)r44 setCornerRadius:33];
    r46 = [self layoutProfileAvatar:v2];
    r47 = [self->_nicknameLabel sizeThatFits:v2];
    r48 = [self->_nicknameLabel setFrame:CGRectMake(21, (d11 + 21), 0.0, 24)];
    if (d14 > 0.0) goto label_0x16d934;
    if ((r3 != 0)) goto label_0x16d960;

label_0x16c728: ;
    if ((r7 & 1)) goto label_0x16c754;

label_0x16c72c: ;
    r49 = [self->_editPillCard setFrame:CGRectMake((((d1 + 16) + -12) + -46), (d11 + 20), 46, 26)];

label_0x16c754: ;
    r50 = [self->_bentoIdentityCard setHidden:0];
    r51 = [self->_bentoIdentityCard setCornerRadius:26];
    r52 = [self->_bentoIdentityCard setFrame:CGRectMake(16, d1, d2, d3)];
    if (d13 <= 0.0) goto label_0x16c7ac;
    r53 = [self->_bioView setFrame:CGRectMake(32, d1, (d8 + -32), d3)];

label_0x16c7ac: ;
    if (!(r6 != 0)) goto label_0x16c7ec;
    r54 = [self->_locationLabel sizeThatFits:v2];
    r55 = [self->_locationCard setFrame:CGRectMake(((d12 - d2) * 0.5), 0.5, d2, 24)];

label_0x16c7ec: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16df58;
    r56 = [self->_bioView isHidden];
    if (!(r56 & 1)) goto label_0x16d904;
    goto label_0x16df88;
    r57 = [self->_bioView isHidden];
    if ((r57 & 1)) goto label_0x16c898;
    r58 = [self->_bioView attributedText];
    r59 = [(id)r58 length];
    if (!r59) goto label_0x16c894;
    r60 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16c898: ;
    if (!0) goto label_0x16df64;
    r61 = [self->_bentoIdentityCard setCornerRadius:24];
    r62 = [self->_bentoIdentityCard setFrame:CGRectMake(16, 10, (d12 + 12), d3)];
    r63 = [self layoutProfileAvatar:v2];
    r64 = [self->_nicknameLabel sizeThatFits:v2];
    r65 = [self->_nicknameLabel setFrame:CGRectMake((((16 - d14) - d13) - 52), ((d11 + 16) + 4), 0.0, 26)];
    if (d14 <= 0.0) goto label_0x16d990;
    r66 = [self->_nicknameLabel frame];
    r67 = DY_SDK_CALL(CGRectGetMaxX, r66);
    r68 = [self->_accountSwitchCard setFrame:CGRectMake(((((16 - d14) - d13) - 52) + 4), 5, 0.0, 26)];
    if ((0 & 1)) goto label_0x16d9b4;
    r69 = [self->_accountSwitchCard frame];
    r70 = DY_SDK_CALL(CGRectGetMaxX, r69);
    goto label_0x16d9a4;
    r71 = [self->_bioView isHidden];
    if ((r71 & 1)) goto label_0x16ca48;
    r72 = [self->_bioView attributedText];
    r73 = [(id)r72 length];
    if (!r73) goto label_0x16ca44;
    r74 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16ca48: ;
    if (!0) goto label_0x16df64;
    r75 = [self->_bentoIdentityCard setCornerRadius:26];
    r76 = [self->_bentoIdentityCard setFrame:CGRectMake(16, 10, d2, d3)];
    r77 = [self->_nPolaroidBackMat setTransform:(v29 - 0xd0)];
    r78 = [self->_nPolaroidBackMat setFrame:CGRectMake(CGAffineTransformIdentity[0x20], 10, d2, d3)];
    r79 = DY_SDK_CALL(CGAffineTransformMakeRotation, r78, (v29 - 0xd0));
    r80 = [self->_nPolaroidBackMat setTransform:(v29 - 0xd0)];
    r81 = [self->_polaroidMatView setTransform:(v29 - 0xd0)];
    r82 = [self->_polaroidMatView setFrame:CGRectMake(CGAffineTransformIdentity[0x20], 10, d2, d3)];
    r83 = DY_SDK_CALL(CGAffineTransformMakeRotation, r82, (v29 - 0xd0));
    r84 = [self->_polaroidMatView setTransform:(v29 - 0xd0)];
    r85 = DY_SDK_CALL(CGRectGetMinX, r84, (v29 - 0xd0));
    r86 = DY_SDK_CALL(CGRectGetMinY, r85, (v29 - 0xd0));
    r87 = [self layoutProfileAvatar:(v29 - 0xd0)];
    r88 = [self->_avatarRingGradient setCornerRadius:6];
    r89 = [self->_avatarImageView layer];
    r90 = [(id)r89 setCornerRadius:5];
    r91 = DY_SDK_CALL(CGAffineTransformMakeRotation, r89, (v29 - 0xd0));
    r92 = [self->_avatarControl setTransform:(v29 - 0xd0)];
    r93 = [self->_nBadgePillLabel setFrame:CGRectMake(5, (CGAffineTransformIdentity[0x20] + 6), 72, 19)];
    r94 = [self->_nicknameLabel sizeThatFits:(v29 - 0xd0)];
    r95 = [self->_nicknameLabel setFrame:CGRectMake((((-0.085 - (d11 + 14)) - (CGAffineTransformIdentity[0x20] + 6)) - 52), 25, 0.0, 25)];
    if ((d11 + 14) <= 0.0) goto label_0x16ccd0;
    r96 = [self->_nicknameLabel frame];
    r97 = DY_SDK_CALL(CGRectGetMaxX, r96, (v29 - 0xd0));
    ftmp98 = ((((-0.085 - (d11 + 14)) - (CGAffineTransformIdentity[0x20] + 6)) - 52) + 4);
    r99 = [self->_accountSwitchCard setFrame:CGRectMake(ftmp98, (((d11 + 14) + 23) + 1), 0.0, 25)];

label_0x16ccd0: ;
    if ((0 & 1)) goto label_0x16ccf0;
    r100 = [self->_editPillCard setFrame:CGRectMake((d1 + -46), (d14 + 1), 46, 22)];

label_0x16ccf0: ;
    if (!(r3 != 0)) goto label_0x16cd20;
    r101 = [self->_douyinIDLabel setFrame:CGRectMake(2, ((d14 + 25) + 2), d2, 15)];

label_0x16cd20: ;
    if (d13 <= 0.0) goto label_0x16cd44;
    r102 = [self->_bioView setFrame:CGRectMake(d0, (d8 + 5), d2, d3)];

label_0x16cd44: ;
    if (!(r6 != 0)) goto label_0x16cd7c;
    r103 = [self->_locationLabel sizeThatFits:v2];
    r104 = [self->_locationCard setFrame:CGRectMake(5, (d8 + 5), d2, 22)];

label_0x16cd7c: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16de74;
    r105 = [self->_bioView isHidden];
    if ((r105 & 1)) goto label_0x16ce08;
    r106 = [self->_bioView attributedText];
    r107 = [(id)r106 length];
    if (!r107) goto label_0x16ce04;
    r108 = [self->_bioView wrappedHeightForWidth:v2];

label_0x16ce08: ;
    if (!0) goto label_0x16df64;
    r109 = [self->_nHudTopLabel setFrame:CGRectMake(20, 10, (d15 + -8), 14)];
    r110 = [self->_bentoIdentityCard setCornerRadius:18];
    r111 = [self->_bentoIdentityCard setFrame:CGRectMake(16, 10, (d15 + -8), 14)];
    r112 = DY_SDK_CALL(CGRectGetMinX, r111);
    r113 = DY_SDK_CALL(CGRectGetMaxX, r112);
    r114 = DY_SDK_CALL(CGRectGetMinY, r113);
    r115 = DY_SDK_CALL(CGRectGetMaxY, r114);
    r116 = [UIBezierPath bezierPath];
    r117 = [(id)r116 moveToPoint:v2];
    r118 = [(id)r116 addLineToPoint:v2];
    r119 = [(id)r116 addLineToPoint:v2];
    r120 = [(id)r116 moveToPoint:v2];
    r121 = [(id)r116 addLineToPoint:v2];
    r122 = [(id)r116 addLineToPoint:v2];
    r123 = [(id)r116 moveToPoint:v2];
    r124 = [(id)r116 addLineToPoint:v2];
    r125 = [(id)r116 addLineToPoint:v2];
    r126 = [(id)r116 moveToPoint:v2];
    r127 = [(id)r116 addLineToPoint:v2];
    r128 = [(id)r116 addLineToPoint:v2];
    r129 = [(id)r116 CGPath];
    r130 = [self->_nLeicaBracketsLayer setPath:r129];
    r131 = DY_SDK_CALL(CGRectGetMinY, r130, r129);
    r132 = [self layoutProfileAvatar:r129];
    r133 = [self->_avatarRingGradient setCornerRadius:14];
    r134 = [self->_avatarImageView layer];
    r135 = [(id)r134 setCornerRadius:12];
    r136 = [self->_ticketTopStampLabel setTextAlignment:0];
    r137 = [self->_ticketTopStampLabel setFrame:CGRectMake(12, ((16 + 16) + 2), (d15 + -8), 13)];
    r138 = [self->_nicknameLabel sizeThatFits:0];
    r139 = [self->_nicknameLabel setFrame:CGRectMake((((((16 + -8) + -12) - (16 + 8)) - ((16 + 16) + 2)) - 52), 25, 0.0, 25)];
    if ((16 + 8) <= 0.0) goto label_0x16d0e4;
    r140 = [self->_nicknameLabel frame];
    r141 = DY_SDK_CALL(CGRectGetMaxX, r140, 0);
    r142 = [self->_accountSwitchCard setFrame:CGRectMake(((((((16 + -8) + -12) - (16 + 8)) - ((16 + 16) + 2)) - 52) + 4), (((16 + 16) + 15) + 1), 0.0, 25)];

label_0x16d0e4: ;
    if ((0 & 1)) goto label_0x16d100;
    r143 = [self->_editPillCard setFrame:CGRectMake((d1 + -46), (d9 + 1), 46, 22)];

label_0x16d100: ;
    if (!(r3 != 0)) goto label_0x16d130;
    r144 = [self->_douyinIDLabel setFrame:CGRectMake(120, ((d9 + 25) + 2), d2, 15)];

label_0x16d130: ;
    if (d14 <= 0.0) goto label_0x16d158;
    r145 = [self->_bioView setFrame:CGRectMake(120, (d8 + 5), d2, d3)];

label_0x16d158: ;
    if (!(r6 != 0)) goto label_0x16d190;
    r146 = [self->_locationLabel sizeThatFits:v2];
    r147 = [self->_locationCard setFrame:CGRectMake(120, (d8 + 5), d2, 22)];

label_0x16d190: ;
    if (!self->_visibleStatCount) goto label_0x16d1bc;
    r148 = [self layoutProfileStats:0 vertically:v3];
    r149 = DY_SDK_CALL(CGRectGetMaxY, r148, 0);
    r150 = [self->_nHudBottomRulerLabel setFrame:CGRectMake(16, (16 + 7), (d15 + -20), 14)];
    goto label_0x16df60;
    r151 = [self->_bioView isHidden];
    if ((r151 & 1)) goto label_0x16d230;
    r152 = [self->_bioView attributedText];
    r153 = [(id)r152 length];
    if (!r153) goto label_0x16d22c;
    r154 = [self->_bioView wrappedHeightForWidth:0];

label_0x16d230: ;
    if (!r116) goto label_0x16df64;
    r155 = [self->_vinylDiscView setFrame:CGRectMake(((d12 + -116) * 0.5), 0.5, 116, (d13 + 8))];
    r156 = [self->_vinylDiscView layer];
    r157 = [(id)r156 setCornerRadius:58];
    r158 = [self->_vinylCenterDot setFrame:CGRectMake(58, 0.5, 116, (d13 + 8))];
    r159 = [self layoutProfileAvatar:v2];
    r160 = [self->_ticketTopStampLabel setTextAlignment:1];
    r161 = [self->_ticketTopStampLabel setFrame:CGRectMake(16, (d11 + 27), 62, 13)];
    r162 = [self->_nicknameLabel sizeThatFits:1];
    r163 = [self->_nicknameLabel setFrame:CGRectMake(((d12 - (d11 + (d14 + (d10 + 0.0)))) * 0.5), 0.5, 0.0, 26)];
    if (d14 <= 0.0) goto label_0x16dbe0;
    r164 = [self->_nicknameLabel frame];
    r165 = DY_SDK_CALL(CGRectGetMaxX, r164, 1);
    r166 = [self->_accountSwitchCard setFrame:CGRectMake((((d12 - (d11 + (d14 + (d10 + 0.0)))) * 0.5) + 4), 1, 0.0, 26)];
    if ((0 & 1)) goto label_0x16dbfc;
    r167 = [self->_accountSwitchCard frame];
    r168 = DY_SDK_CALL(CGRectGetMaxX, r167, 1);
    goto label_0x16dbf4;
    r169 = [self->_bioView isHidden];
    if ((r169 & 1)) goto label_0x16d3d0;
    r170 = [self->_bioView attributedText];
    r171 = [(id)r170 length];
    if (!r171) goto label_0x16d3cc;
    r172 = [self->_bioView wrappedHeightForWidth:1];
    if (!0) goto label_0x16df64;
    r173 = [self layoutProfileAvatar:1];
    r174 = [self->_ticketTopStampLabel setTextAlignment:0];
    r175 = [self->_ticketTopStampLabel setFrame:CGRectMake(16, (d11 + 4), 58, 13)];
    r176 = [self->_nicknameLabel sizeThatFits:0];
    r177 = [self->_nicknameLabel setFrame:CGRectMake(16, (d11 + 20), 0.0, 30)];
    if (d14 <= 0.0) goto label_0x16dcac;
    r178 = [self->_nicknameLabel frame];
    r179 = DY_SDK_CALL(CGRectGetMaxX, r178, 0);
    r180 = [self->_accountSwitchCard setFrame:CGRectMake((16 + 4), 23, 0.0, 30)];
    if ((0 & 1)) goto label_0x16dcc8;
    r181 = [self->_accountSwitchCard frame];
    r182 = DY_SDK_CALL(CGRectGetMaxX, r181, 0);
    goto label_0x16dcc0;
    r183 = [self->_bioView isHidden];
    if ((r183 & 1)) goto label_0x16d538;
    r184 = [self->_bioView attributedText];
    r185 = [(id)r184 length];
    if (!r185) goto label_0x16d534;
    r186 = [self->_bioView wrappedHeightForWidth:0];

label_0x16d538: ;
    if (!0) goto label_0x16df64;
    r187 = [self->_bentoIdentityCard setCornerRadius:26];
    r188 = [self->_bentoIdentityCard setFrame:CGRectMake(16, (d13 + ((68 + (28 + ((d12 + 10) + 78))) + 16)), 68, d3)];
    r189 = [self->_nAuroraOuterHalo setTransform:(v29 - 0xd0)];
    r190 = [self->_nAuroraOuterHalo setFrame:CGRectMake(CGAffineTransformIdentity[0x20], -4, 68, d3)];
    r191 = [self->_nAuroraOuterHalo layer];
    r192 = [(id)r191 setCornerRadius:23];
    r193 = [self->_nAuroraOuterHalo bounds];
    r194 = [self->_nAuroraOuterGrad setFrame:CGRectMake(23, -4, 68, d3)];
    r195 = DY_SDK_CALL(CGAffineTransformMakeRotation, r194, (v29 - 0xd0));
    r196 = [self->_nAuroraOuterHalo setTransform:(v29 - 0xd0)];
    r197 = DY_SDK_CALL(CGRectInset, r196, (v29 - 0xd0));
    r198 = [self layoutProfileAvatar:(v29 - 0xd0)];
    r199 = [self->_avatarRingGradient setCornerRadius:20];
    r200 = [self->_avatarImageView layer];
    r201 = [(id)r200 setCornerRadius:18];
    r202 = DY_SDK_CALL(CGAffineTransformMakeRotation, r200, (v29 - 0xd0));
    r203 = [self->_avatarControl setTransform:(v29 - 0xd0)];
    r204 = [self->_ticketTopStampLabel setTextAlignment:0];
    r205 = [self->_ticketTopStampLabel setFrame:CGRectMake(((d15 + -32) + -32), -16, 68, 13)];
    r206 = [self->_nicknameLabel sizeThatFits:0];
    r207 = [self->_nicknameLabel setFrame:CGRectMake(((((((d15 + -32) + -32) + -16) - d10) - -16) - 52), ((d13 + 16) + 16), 0.0, 26)];
    if (84 <= 0.0) goto label_0x16ddb4;
    r208 = [self->_nicknameLabel frame];
    r209 = DY_SDK_CALL(CGRectGetMaxX, r208, 0);
    r210 = [self->_accountSwitchCard setFrame:CGRectMake((((((((d15 + -32) + -32) + -16) - d10) - -16) - 52) + 4), 17, 0.0, 26)];
    if ((0 & 1)) goto label_0x16dddc;
    r211 = [self->_accountSwitchCard frame];
    r212 = DY_SDK_CALL(CGRectGetMaxX, r211, 0);
    goto label_0x16ddcc;
    r213 = [self->_bioView isHidden];
    if ((r213 & 1)) goto label_0x16d7a8;
    r214 = [self->_bioView attributedText];
    r215 = [(id)r214 length];
    if (!r215) goto label_0x16d7a4;
    r216 = [self->_bioView wrappedHeightForWidth:0];

label_0x16d7a8: ;
    if (!0) goto label_0x16df64;
    r217 = [self->_nAuroraOuterHalo setTransform:(v29 - 0xd0)];
    r218 = [self->_nAuroraOuterHalo setFrame:CGRectMake(((d12 + -96) * 0.5), 0.5, 96, (d13 + 8))];
    r219 = [self->_nAuroraOuterHalo layer];
    r220 = [(id)r219 setCornerRadius:48];
    r221 = [self->_nAuroraOuterHalo bounds];
    r222 = [self->_nAuroraOuterGrad setFrame:CGRectMake(48, 0.5, 96, (d13 + 8))];
    r223 = [self layoutProfileAvatar:(v29 - 0xd0)];
    r224 = [self->_nicknameLabel sizeThatFits:(v29 - 0xd0)];
    r225 = [self->_nicknameLabel setFrame:CGRectMake(((d12 - (d11 + (d14 + (d15 + 82)))) * 0.5), 0.5, 82, 26)];
    if (d14 <= 0.0) goto label_0x16de88;
    r226 = [self->_nicknameLabel frame];
    r227 = DY_SDK_CALL(CGRectGetMaxX, r226, (v29 - 0xd0));
    r228 = [self->_accountSwitchCard setFrame:CGRectMake((((d12 - (d11 + (d14 + (d15 + 82)))) * 0.5) + 4), 1, 82, 26)];
    if ((0 & 1)) goto label_0x16dea8;
    r229 = [self->_accountSwitchCard frame];
    r230 = DY_SDK_CALL(CGRectGetMaxX, r229, (v29 - 0xd0));
    goto label_0x16dea0;

label_0x16d904: ;
    r231 = [self->_bioView attributedText];
    r232 = [(id)r231 length];
    if (!r232) goto label_0x16df7c;
    r233 = [self->_bioView wrappedHeightForWidth:v2];
    goto label_0x16df84;
    r234 = [self->_nicknameLabel frame];
    r235 = DY_SDK_CALL(CGRectGetMaxX, r234);
    r236 = [self->_nicknameLabel frame];
    r237 = DY_SDK_CALL(CGRectGetMinY, r236);
    r238 = [self->_accountSwitchCard setFrame:CGRectMake((d8 + -24), 4, d2, d3)];
    if (!(r3 != 0)) goto label_0x16c728;

label_0x16d960: ;
    r239 = [self->_douyinIDLabel setTextAlignment:0];
    r240 = [self->_douyinIDLabel setFrame:CGRectMake(80, (d11 + 38), d2, 15)];
    if (!(0 & 1)) goto label_0x16c72c;
    goto label_0x16c754;

label_0x16d990: ;
    if ((0 & 1)) goto label_0x16d9b4;
    r241 = [self->_nicknameLabel frame];
    r242 = DY_SDK_CALL(CGRectGetMaxX, r241);

label_0x16d9a4: ;
    r243 = [self->_editPillCard setFrame:CGRectMake((d0 + 6), 6, 46, 22)];

label_0x16d9b4: ;
    if (!(r3 != 0)) goto label_0x16d9d0;
    r244 = [self->_douyinIDLabel setFrame:CGRectMake(32, (d11 + 32), d2, 16)];

label_0x16d9d0: ;
    if (!(r6 != 0)) goto label_0x16da08;
    r245 = [self->_locationLabel sizeThatFits:v2];
    r246 = [self->_locationCard setFrame:CGRectMake(50, (d11 + 50), d2, 22)];

label_0x16da08: ;
    r247 = [self->_verticalSpineLabel setFrame:CGRectMake(((d10 + 16) + -16), -28, 28, 68)];
    r248 = [self->_nSongSealLabel setFrame:CGRectMake(((((d10 + 16) + -16) + -28) + 4), (d11 + 72), 20, 20)];
    if (d12 <= 0.0) goto label_0x16dab4;
    r249 = [self->_nSongBioAccentBar setFrame:CGRectMake(34, (d11 + 72), 2.5, 20)];
    r250 = [self->_bioView setFrame:CGRectMake(44, (d11 + 72), ((d11 + 72) + -14), 20)];
    goto label_0x16dac4;
    r251 = [self->_nSongBioAccentBar setFrame:CGRectMake(44, (d11 + 72), ((d11 + 72) + -14), 20)];

label_0x16dac4: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16de78;

label_0x16dae4: ;
    if ((0x87e58c & 1)) goto label_0x16db04;
    r252 = [self->_nicknameLabel frame];
    r253 = DY_SDK_CALL(CGRectGetMaxX, r252);

label_0x16dafc: ;
    r254 = [self->_editPillCard setFrame:CGRectMake((d0 + 6), 6, 46, 24)];

label_0x16db04: ;
    if (!(r3 != 0)) goto label_0x16db24;
    r255 = [self->_douyinIDLabel setFrame:CGRectMake(18, (d11 + 43), d2, 16)];

label_0x16db24: ;
    r256 = [self->_bentoIdentityCard setCornerRadius:24];
    r257 = [self->_bentoIdentityCard setFrame:CGRectMake(16, d1, d2, d3)];
    if (d14 <= 0.0) goto label_0x16db7c;
    r258 = [self[((d15 + 16) + -16)] setFrame:CGRectMake(30, d1, d2, d3)];
    goto label_0x16db84;

label_0x16db7c: ;

label_0x16db84: ;
    if (!(r6 != 0)) goto label_0x16dbc0;
    r259 = [self[v8[0x54c]] sizeThatFits:v2];
    r260 = [self->_locationCard setFrame:CGRectMake(30, 64, d2, 24)];

label_0x16dbc0: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16df58;

label_0x16dbe0: ;
    if ((0 & 1)) goto label_0x16dbfc;
    r261 = [self->_nicknameLabel frame];
    r262 = DY_SDK_CALL(CGRectGetMaxX, r261);

label_0x16dbf4: ;
    r263 = [self->_editPillCard setFrame:CGRectMake((d0 + 8), 8, 46, 24)];

label_0x16dbfc: ;
    if (!(r3 != 0)) goto label_0x16dc2c;
    r264 = [self->_douyinIDLabel setFrame:CGRectMake(24, ((d9 + 26) + 2), (d12 + -48), 16)];

label_0x16dc2c: ;
    if (d13 <= 0.0) goto label_0x16dc54;
    r265 = [self->_bioView setFrame:CGRectMake(28, (d9 + 8), (d12 + -56), d3)];

label_0x16dc54: ;
    if (!(r6 != 0)) goto label_0x16dc94;
    r266 = [self->_locationLabel sizeThatFits:v2];
    r267 = [self->_locationCard setFrame:CGRectMake(((d12 - d2) * 0.5), (d9 + 4), d2, 24)];

label_0x16dc94: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16dda4;

label_0x16dcac: ;
    if ((0 & 1)) goto label_0x16dcc8;
    r268 = [self->_nicknameLabel frame];
    r269 = DY_SDK_CALL(CGRectGetMaxX, r268);

label_0x16dcc0: ;
    r270 = [self->_editPillCard setFrame:CGRectMake((d0 + 6), 6, 46, 24)];

label_0x16dcc8: ;
    r271 = [self->_hairlineDivider setFrame:CGRectMake(16, d1, d2, 0.8)];
    if (!(r3 != 0)) goto label_0x16dd10;
    r272 = [self->_douyinIDLabel setFrame:CGRectMake(16, d1, (d15 * 0.6), 16)];

label_0x16dd10: ;
    if (!(r6 != 0)) goto label_0x16dd58;
    r273 = [self->_locationLabel sizeThatFits:v2];
    r274 = [self->_locationCard setFrame:CGRectMake(((0.4 + 16) - d2), (d8 + -3), d2, 22)];

label_0x16dd58: ;
    if (d13 <= 0.0) goto label_0x16dd90;
    r275 = [self->_bioView setFrame:CGRectMake(16, (d8 + 6), d2, d3)];

label_0x16dd90: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16df58;

label_0x16ddb4: ;
    if ((0 & 1)) goto label_0x16dddc;
    r276 = [self->_nicknameLabel frame];
    r277 = DY_SDK_CALL(CGRectGetMaxX, r276);

label_0x16ddcc: ;
    r278 = [self->_editPillCard setFrame:CGRectMake((d0 + 6), 6, 46, 22)];

label_0x16dddc: ;
    if (!(r3 != 0)) goto label_0x16ddf8;
    r279 = [self->_douyinIDLabel setFrame:CGRectMake(32, (d13 + 44), d2, 16)];
    if (d12 <= 0.0) goto label_0x16de24;
    r280 = [self->_bioView setFrame:CGRectMake(32, ((d13 + 64) + 8), d2, 16)];

label_0x16de24: ;
    if (!(r6 != 0)) goto label_0x16de5c;
    r281 = [self->_locationLabel sizeThatFits:v2];
    r282 = [self->_locationCard setFrame:CGRectMake(32, (d8 + 6), d2, 22)];

label_0x16de5c: ;
    if (!self->_visibleStatCount) goto label_0x16df60;

label_0x16de74: ;

label_0x16de78: ;
    goto label_0x16df58;

label_0x16de88: ;
    if ((0 & 1)) goto label_0x16dea8;
    r283 = [self->_nicknameLabel frame];
    r284 = DY_SDK_CALL(CGRectGetMaxX, r283);

label_0x16dea0: ;
    r285 = [self->_editPillCard setFrame:CGRectMake((d0 + 8), 8, 46, 24)];

label_0x16dea8: ;
    if (!(r3 != 0)) goto label_0x16decc;
    r286 = [self->_douyinIDLabel setFrame:CGRectMake(24, (d10 + 4), (d12 + -48), 16)];

label_0x16decc: ;
    if (!(r6 != 0)) goto label_0x16df0c;
    r287 = [self->_locationLabel sizeThatFits:v2];
    r288 = [self->_locationCard setFrame:CGRectMake(((d12 - d2) * 0.5), (d10 + 4), d2, 24)];

label_0x16df0c: ;
    if (d13 <= 0.0) goto label_0x16df38;
    r289 = [self->_bioView setFrame:CGRectMake(28, (d10 + 8), (d12 + -56), d3)];

label_0x16df38: ;
    if (!self->_visibleStatCount) goto label_0x16df60;

label_0x16df58: ;

label_0x16df5c: ;
    r290 = [(id)v0 layoutProfileStats:v2 vertically:v3];

label_0x16df60: ;

label_0x16df64: ;
    return d0;

label_0x16df7c: ;

label_0x16df88: ;
    if (!self->_visibleStatCount) goto label_0x16dfcc;

label_0x16dfcc: ;
    if (!0) goto label_0x16df64;
    r291 = [self->_nGalleryPillarView setFrame:CGRectMake(16, 198, d2, d3)];
    r292 = [self->_nGalleryPillarView bounds];
    r293 = [self->_nGalleryPillarGrad setFrame:CGRectMake(16, 198, d2, d3)];
    r294 = [self->_nOnlinePillLabel setFrame:CGRectMake(10, 10, 52, 18)];
    r295 = [self layoutProfileAvatar:v2];
    r296 = [self->_nicknameLabel setTextAlignment:1];
    r297 = [self->_nicknameLabel setFrame:CGRectMake(24, 38, 52, 24)];
    if (!(r3 != 0)) goto label_0x16e0ac;
    r298 = [self->_douyinIDLabel setTextAlignment:1];
    r299 = [self->_douyinIDLabel setFrame:CGRectMake(24, ((((d11 + 38) + 66) + 12) + 26), 52, 15)];

label_0x16e0ac: ;
    if (!(r6 != 0)) goto label_0x16e0fc;
    r300 = [self->_locationLabel sizeThatFits:v2];
    r301 = [self->_locationCard setFrame:CGRectMake((d15 - 58), (d10 + -32), 58, 22)];

label_0x16e0fc: ;
    if (d2 <= 0.0) goto label_0x16e124;
    r302 = [self->_accountSwitchCard setFrame:CGRectMake(((d8 - d2) + -8), (d11 + 8), d2, d3)];

label_0x16e124: ;
    r303 = [self->_bentoIdentityCard setCornerRadius:20];
    r304 = [self->_bentoIdentityCard setFrame:CGRectMake(20, d1, d2, d3)];
    r305 = [self->_bioView isHidden];
    if ((r305 & 1)) goto label_0x16e170;
    r306 = [self->_bioView setFrame:CGRectMake((d9 + 12), (d11 + 12), (d8 + -24), d3)];

label_0x16e170: ;
    if ((0 & 1)) goto label_0x16e194;
    r307 = [self->_editPillCard setFrame:CGRectMake((d9 + 12), ((d11 + d12) + -30), (d8 + -24), 24)];

label_0x16e194: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16df5c;

label_0x16c37c: ;
label_0x16c49c: ;
label_0x16c5f0: ;
label_0x16c894: ;
label_0x16ca44: ;
label_0x16ce04: ;
label_0x16d1bc: ;
label_0x16d22c: ;
label_0x16d3cc: ;
label_0x16d3d0: ;
label_0x16d534: ;
label_0x16d770: ;
label_0x16d7a4: ;
label_0x16d934: ;
label_0x16dab4: ;
label_0x16dda4: ;
label_0x16ddf8: ;
label_0x16df84: ;
    return (double)DYVal();
}

// [0x16e1c0..0x16e1ec]
- (void)onTapAvatar {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileHeaderDidTapAvatar];
    return;
}

// [0x16e1ec..0x16e218]
- (void)onTapAvatarPlus {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileHeaderDidTapAvatarPlus];
    return;
}

// [0x16e218..0x16e244]
- (void)onTapEditProfile {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileHeaderDidTapEditProfile];
    return;
}

// [0x16e244..0x16e270]
- (void)onTapAccountSwitch {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileHeaderDidTapAccountSwitch];
    return;
}

// [0x16e270..0x16e2b0]
- (void)onTapStatColumn:(id)onTapStatColumn {
    DYVal r1, r2, r3;
    r1 = [self delegate];
    r2 = [onTapStatColumn tag];
    r3 = [(id)r1 profileHeaderDidTapStatAtIndex:r2];
    return;
}

// [0x16e2b0..0x16e2cc]
- (id)delegate {
    return self->_delegate;
}

// [0x16e2cc..0x16e2dc]
- (void)setDelegate:(id)delegate {
    self->_delegate = delegate;
    return;
}

// [0x16e2dc..0x16e2e8]
- (NSInteger)profileMode {
    return self->_profileMode;
}

// [0x16e2e8..0x16e2f4]
- (NSUInteger)visibleComponents {
    return self->_visibleComponents;
}

// [0x16e2f4..0x16e300]
- (double)backdropLuminance {
    return self->_backdropLuminance;
}

// [0x16e300..0x16e30c]
- (id)bentoIdentityCard {
    return self->_bentoIdentityCard;
}

// [0x16e30c..0x16e338]
- (void)setBentoIdentityCard:(id)bentoIdentityCard {
    self->_bentoIdentityCard = bentoIdentityCard;
    return;
}

// [0x16e338..0x16e344]
- (id)decorBackCard1 {
    return self->_decorBackCard1;
}

// [0x16e344..0x16e370]
- (void)setDecorBackCard1:(id)decorBackCard1 {
    self->_decorBackCard1 = decorBackCard1;
    return;
}

// [0x16e370..0x16e37c]
- (id)decorBackCard2 {
    return self->_decorBackCard2;
}

// [0x16e37c..0x16e3a8]
- (void)setDecorBackCard2:(id)decorBackCard2 {
    self->_decorBackCard2 = decorBackCard2;
    return;
}

// [0x16e3a8..0x16e3b4]
- (id)polaroidMatView {
    return self->_polaroidMatView;
}

// [0x16e3b4..0x16e3e0]
- (void)setPolaroidMatView:(id)polaroidMatView {
    self->_polaroidMatView = polaroidMatView;
    return;
}

// [0x16e3e0..0x16e3ec]
- (id)vinylDiscView {
    return self->_vinylDiscView;
}

// [0x16e3ec..0x16e418]
- (void)setVinylDiscView:(id)vinylDiscView {
    self->_vinylDiscView = vinylDiscView;
    return;
}

// [0x16e418..0x16e424]
- (id)vinylCenterDot {
    return self->_vinylCenterDot;
}

// [0x16e424..0x16e450]
- (void)setVinylCenterDot:(id)vinylCenterDot {
    self->_vinylCenterDot = vinylCenterDot;
    return;
}

// [0x16e450..0x16e45c]
- (id)ticketTopStampLabel {
    return self->_ticketTopStampLabel;
}

// [0x16e45c..0x16e488]
- (void)setTicketTopStampLabel:(id)ticketTopStampLabel {
    self->_ticketTopStampLabel = ticketTopStampLabel;
    return;
}

// [0x16e488..0x16e494]
- (id)ticketDashLayer {
    return self->_ticketDashLayer;
}

// [0x16e494..0x16e4c0]
- (void)setTicketDashLayer:(id)ticketDashLayer {
    self->_ticketDashLayer = ticketDashLayer;
    return;
}

// [0x16e4c0..0x16e4cc]
- (id)ticketBarcodeView {
    return self->_ticketBarcodeView;
}

// [0x16e4cc..0x16e4f8]
- (void)setTicketBarcodeView:(id)ticketBarcodeView {
    self->_ticketBarcodeView = ticketBarcodeView;
    return;
}

// [0x16e4f8..0x16e504]
- (id)verticalSpineLabel {
    return self->_verticalSpineLabel;
}

// [0x16e504..0x16e530]
- (void)setVerticalSpineLabel:(id)verticalSpineLabel {
    self->_verticalSpineLabel = verticalSpineLabel;
    return;
}

// [0x16e530..0x16e53c]
- (id)hairlineDivider {
    return self->_hairlineDivider;
}

// [0x16e53c..0x16e568]
- (void)setHairlineDivider:(id)hairlineDivider {
    self->_hairlineDivider = hairlineDivider;
    return;
}

// [0x16e568..0x16e574]
- (id)filmTopStrip {
    return self->_filmTopStrip;
}

// [0x16e574..0x16e5a0]
- (void)setFilmTopStrip:(id)filmTopStrip {
    self->_filmTopStrip = filmTopStrip;
    return;
}

// [0x16e5a0..0x16e5ac]
- (id)filmBottomStrip {
    return self->_filmBottomStrip;
}

// [0x16e5ac..0x16e5d8]
- (void)setFilmBottomStrip:(id)filmBottomStrip {
    self->_filmBottomStrip = filmBottomStrip;
    return;
}

// [0x16e5d8..0x16e5e4]
- (id)secondTierCard {
    return self->_secondTierCard;
}

// [0x16e5e4..0x16e610]
- (void)setSecondTierCard:(id)secondTierCard {
    self->_secondTierCard = secondTierCard;
    return;
}

// [0x16e610..0x16e61c]
- (id)nCoverBannerView {
    return self->_nCoverBannerView;
}

// [0x16e61c..0x16e648]
- (void)setNCoverBannerView:(id)nCoverBannerView {
    self->_nCoverBannerView = nCoverBannerView;
    return;
}

// [0x16e648..0x16e654]
- (id)nCoverImageView {
    return self->_nCoverImageView;
}

// [0x16e654..0x16e680]
- (void)setNCoverImageView:(id)nCoverImageView {
    self->_nCoverImageView = nCoverImageView;
    return;
}

// [0x16e680..0x16e68c]
- (id)nCoverFallbackGrad {
    return self->_nCoverFallbackGrad;
}

// [0x16e68c..0x16e6b8]
- (void)setNCoverFallbackGrad:(id)nCoverFallbackGrad {
    self->_nCoverFallbackGrad = nCoverFallbackGrad;
    return;
}

// [0x16e6b8..0x16e6c4]
- (id)nCoverFadeMask {
    return self->_nCoverFadeMask;
}

// [0x16e6c4..0x16e6f0]
- (void)setNCoverFadeMask:(id)nCoverFadeMask {
    self->_nCoverFadeMask = nCoverFadeMask;
    return;
}

// [0x16e6f0..0x16e6fc]
- (id)nHudTopLabel {
    return self->_nHudTopLabel;
}

// [0x16e6fc..0x16e728]
- (void)setNHudTopLabel:(id)nHudTopLabel {
    self->_nHudTopLabel = nHudTopLabel;
    return;
}

// [0x16e728..0x16e734]
- (id)nHudBottomRulerLabel {
    return self->_nHudBottomRulerLabel;
}

// [0x16e734..0x16e760]
- (void)setNHudBottomRulerLabel:(id)nHudBottomRulerLabel {
    self->_nHudBottomRulerLabel = nHudBottomRulerLabel;
    return;
}

// [0x16e760..0x16e76c]
- (id)nLeicaBracketsLayer {
    return self->_nLeicaBracketsLayer;
}

// [0x16e76c..0x16e798]
- (void)setNLeicaBracketsLayer:(id)nLeicaBracketsLayer {
    self->_nLeicaBracketsLayer = nLeicaBracketsLayer;
    return;
}

// [0x16e798..0x16e7a4]
- (id)nGalleryPillarView {
    return self->_nGalleryPillarView;
}

// [0x16e7a4..0x16e7d0]
- (void)setNGalleryPillarView:(id)nGalleryPillarView {
    self->_nGalleryPillarView = nGalleryPillarView;
    return;
}

// [0x16e7d0..0x16e7dc]
- (id)nGalleryPillarGrad {
    return self->_nGalleryPillarGrad;
}

// [0x16e7dc..0x16e808]
- (void)setNGalleryPillarGrad:(id)nGalleryPillarGrad {
    self->_nGalleryPillarGrad = nGalleryPillarGrad;
    return;
}

// [0x16e808..0x16e814]
- (id)nOnlinePillLabel {
    return self->_nOnlinePillLabel;
}

// [0x16e814..0x16e840]
- (void)setNOnlinePillLabel:(id)nOnlinePillLabel {
    self->_nOnlinePillLabel = nOnlinePillLabel;
    return;
}

// [0x16e840..0x16e84c]
- (id)nSongSealLabel {
    return self->_nSongSealLabel;
}

// [0x16e84c..0x16e878]
- (void)setNSongSealLabel:(id)nSongSealLabel {
    self->_nSongSealLabel = nSongSealLabel;
    return;
}

// [0x16e878..0x16e884]
- (id)nSongBioAccentBar {
    return self->_nSongBioAccentBar;
}

// [0x16e884..0x16e8b0]
- (void)setNSongBioAccentBar:(id)nSongBioAccentBar {
    self->_nSongBioAccentBar = nSongBioAccentBar;
    return;
}

// [0x16e8b0..0x16e8bc]
- (id)nDarkIslandPill {
    return self->_nDarkIslandPill;
}

// [0x16e8bc..0x16e8e8]
- (void)setNDarkIslandPill:(id)nDarkIslandPill {
    self->_nDarkIslandPill = nDarkIslandPill;
    return;
}

// [0x16e8e8..0x16e8f4]
- (id)nPolaroidBackMat {
    return self->_nPolaroidBackMat;
}

// [0x16e8f4..0x16e920]
- (void)setNPolaroidBackMat:(id)nPolaroidBackMat {
    self->_nPolaroidBackMat = nPolaroidBackMat;
    return;
}

// [0x16e920..0x16e92c]
- (id)nBadgePillLabel {
    return self->_nBadgePillLabel;
}

// [0x16e92c..0x16e958]
- (void)setNBadgePillLabel:(id)nBadgePillLabel {
    self->_nBadgePillLabel = nBadgePillLabel;
    return;
}

// [0x16e958..0x16e964]
- (id)nAuroraOuterHalo {
    return self->_nAuroraOuterHalo;
}

// [0x16e964..0x16e990]
- (void)setNAuroraOuterHalo:(id)nAuroraOuterHalo {
    self->_nAuroraOuterHalo = nAuroraOuterHalo;
    return;
}

// [0x16e990..0x16e99c]
- (id)nAuroraOuterGrad {
    return self->_nAuroraOuterGrad;
}

// [0x16e99c..0x16e9c8]
- (void)setNAuroraOuterGrad:(id)nAuroraOuterGrad {
    self->_nAuroraOuterGrad = nAuroraOuterGrad;
    return;
}

// [0x16e9c8..0x16e9d4]
- (id)avatarControl {
    return self->_avatarControl;
}

// [0x16e9d4..0x16ea00]
- (void)setAvatarControl:(id)avatarControl {
    self->_avatarControl = avatarControl;
    return;
}

// [0x16ea00..0x16ea0c]
- (id)avatarRingView {
    return self->_avatarRingView;
}

// [0x16ea0c..0x16ea38]
- (void)setAvatarRingView:(id)avatarRingView {
    self->_avatarRingView = avatarRingView;
    return;
}

// [0x16ea38..0x16ea44]
- (id)avatarRingGradient {
    return self->_avatarRingGradient;
}

// [0x16ea44..0x16ea70]
- (void)setAvatarRingGradient:(id)avatarRingGradient {
    self->_avatarRingGradient = avatarRingGradient;
    return;
}

// [0x16ea70..0x16ea7c]
- (id)avatarImageView {
    return self->_avatarImageView;
}

// [0x16ea7c..0x16eaa8]
- (void)setAvatarImageView:(id)avatarImageView {
    self->_avatarImageView = avatarImageView;
    return;
}

// [0x16eaa8..0x16eab4]
- (id)avatarPlusBadge {
    return self->_avatarPlusBadge;
}

// [0x16eab4..0x16eae0]
- (void)setAvatarPlusBadge:(id)avatarPlusBadge {
    self->_avatarPlusBadge = avatarPlusBadge;
    return;
}

// [0x16eae0..0x16eaec]
- (id)avatarPlusButton {
    return self->_avatarPlusButton;
}

// [0x16eaec..0x16eb18]
- (void)setAvatarPlusButton:(id)avatarPlusButton {
    self->_avatarPlusButton = avatarPlusButton;
    return;
}

// [0x16eb18..0x16eb24]
- (id)avatarPlusLabel {
    return self->_avatarPlusLabel;
}

// [0x16eb24..0x16eb50]
- (void)setAvatarPlusLabel:(id)avatarPlusLabel {
    self->_avatarPlusLabel = avatarPlusLabel;
    return;
}

// [0x16eb50..0x16eb5c]
- (id)nicknameLabel {
    return self->_nicknameLabel;
}

// [0x16eb5c..0x16eb84]
- (void)setNicknameLabel:(id)nicknameLabel {
    self->_nicknameLabel = nicknameLabel;
    return;
}

// [0x16eb84..0x16eb90]
- (id)editPillCard {
    return self->_editPillCard;
}

// [0x16eb90..0x16ebbc]
- (void)setEditPillCard:(id)editPillCard {
    self->_editPillCard = editPillCard;
    return;
}

// [0x16ebbc..0x16ebc8]
- (id)editPillButton {
    return self->_editPillButton;
}

// [0x16ebc8..0x16ebf4]
- (void)setEditPillButton:(id)editPillButton {
    self->_editPillButton = editPillButton;
    return;
}

// [0x16ebf4..0x16ec00]
- (id)accountSwitchCard {
    return self->_accountSwitchCard;
}

// [0x16ec00..0x16ec2c]
- (void)setAccountSwitchCard:(id)accountSwitchCard {
    self->_accountSwitchCard = accountSwitchCard;
    return;
}

// [0x16ec2c..0x16ec38]
- (id)accountSwitchButton {
    return self->_accountSwitchButton;
}

// [0x16ec38..0x16ec64]
- (void)setAccountSwitchButton:(id)accountSwitchButton {
    self->_accountSwitchButton = accountSwitchButton;
    return;
}

// [0x16ec64..0x16ec70]
- (id)douyinIDLabel {
    return self->_douyinIDLabel;
}

// [0x16ec70..0x16ec9c]
- (void)setDouyinIDLabel:(id)douyinIDLabel {
    self->_douyinIDLabel = douyinIDLabel;
    return;
}

// [0x16ec9c..0x16eca8]
- (id)bioView {
    return self->_bioView;
}

// [0x16eca8..0x16ecd4]
- (void)setBioView:(id)bioView {
    self->_bioView = bioView;
    return;
}

// [0x16ecd4..0x16ece0]
- (id)locationCard {
    return self->_locationCard;
}

// [0x16ece0..0x16ed0c]
- (void)setLocationCard:(id)locationCard {
    self->_locationCard = locationCard;
    return;
}

// [0x16ed0c..0x16ed18]
- (id)locationLabel {
    return self->_locationLabel;
}

// [0x16ed18..0x16ed44]
- (void)setLocationLabel:(id)locationLabel {
    self->_locationLabel = locationLabel;
    return;
}

// [0x16ed44..0x16ed50]
- (id)statsCard {
    return self->_statsCard;
}

// [0x16ed50..0x16ed7c]
- (void)setStatsCard:(id)statsCard {
    self->_statsCard = statsCard;
    return;
}

// [0x16ed7c..0x16ed88]
- (id)statsOrbitalGlowView {
    return self->_statsOrbitalGlowView;
}

// [0x16ed88..0x16edb4]
- (void)setStatsOrbitalGlowView:(id)statsOrbitalGlowView {
    self->_statsOrbitalGlowView = statsOrbitalGlowView;
    return;
}

// [0x16edb4..0x16edc0]
- (id)statControls {
    return self->_statControls;
}

// [0x16edc0..0x16edec]
- (void)setStatControls:(id)statControls {
    self->_statControls = statControls;
    return;
}

// [0x16edec..0x16edf8]
- (id)statValueLabels {
    return self->_statValueLabels;
}

// [0x16edf8..0x16ee24]
- (void)setStatValueLabels:(id)statValueLabels {
    self->_statValueLabels = statValueLabels;
    return;
}

// [0x16ee24..0x16ee30]
- (id)statTitleLabels {
    return self->_statTitleLabels;
}

// [0x16ee30..0x16ee5c]
- (void)setStatTitleLabels:(id)statTitleLabels {
    self->_statTitleLabels = statTitleLabels;
    return;
}

// [0x16ee5c..0x16ee68]
- (id)statDividers {
    return self->_statDividers;
}

// [0x16ee68..0x16ee94]
- (void)setStatDividers:(id)statDividers {
    self->_statDividers = statDividers;
    return;
}

// [0x16ee94..0x16eea0]
- (NSUInteger)visibleStatCount {
    return self->_visibleStatCount;
}

// [0x16eea0..0x16eeac]
- (void)setVisibleStatCount:(NSUInteger)visibleStatCount {
    self->_visibleStatCount = visibleStatCount;
    return;
}

// [0x16eeac..0x16eeb8]
- (id)snapshot {
    return self->_snapshot;
}

// [0x16eeb8..0x16eee4]
- (void)setSnapshot:(id)snapshot {
    self->_snapshot = snapshot;
    return;
}

// [0x16eee4..0x16eef0]
- (id)appliedSnapshotSignature {
    return self->_appliedSnapshotSignature;
}

// [0x16eef0..0x16eefc]
- (void)setAppliedSnapshotSignature:(id)appliedSnapshotSignature {
    self->_appliedSnapshotSignature = appliedSnapshotSignature;
    return;
}

// [0x16eefc..0x16ef08]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x16ef08..0x16f074]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
