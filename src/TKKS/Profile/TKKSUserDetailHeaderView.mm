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
    r1 = DYMsg(*(arg0 + 0x28), @selector(openMention));
    if (!r1) goto label_0x182c78;
    r2 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r3 = DYMsg(r2, @selector(systemUptime));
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
    r1 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r2 = hook_or_fn_0x13eb58(r1, 5);
    return r2;
}

#pragma mark - @implementation TKKSUserDetailHeaderView

@implementation TKKSUserDetailHeaderView

// [0x182c90..0x182d24]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x182d18;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSUserDetailHeaderView *)(id)DYVal(r1))->_detailStyle = 1;
    r4 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailSnapshot"), @selector(alloc)), @selector(init));
    ((TKKSUserDetailHeaderView *)(id)DYVal(r1))->_snapshot = r4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSUserDetailHeaderView *)(id)DYVal(r1))->_tagLabels = r5;
    r6 = DYMsg(r1, @selector(setupSubviews));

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
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_bentoCard = r1;
    r2 = DYMsg(self->_bentoCard, @selector(setHidden:), 1);
    r3 = DYMsg(self, @selector(addSubview:), self->_bentoCard);
    r4 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    self->_avatarControl = r4;
    r5 = DYMsg(self->_avatarControl, @selector(addTarget:action:forControlEvents:), self, @selector(tapAvatar), 64);
    r6 = DYMsg(self, @selector(addSubview:), self->_avatarControl);
    r7 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_storyRingLayer = r7;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_avatarControl, @selector(tapAvatar), 64, v5);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_avatarControl, @selector(tapAvatar), 64, v5);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_avatarControl, @selector(tapAvatar), 64, v5);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_avatarControl, @selector(tapAvatar), 64, v5);
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 4);
    r17 = DYMsg(self->_storyRingLayer, @selector(setColors:), r16);
    r18 = DYMsg(self->_storyRingLayer, @selector(setStartPoint:), r16);
    r19 = DYMsg(self->_storyRingLayer, @selector(setEndPoint:), r16);
    r20 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_storyRingMask = r20;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(self->_storyRingMask, @selector(setFillColor:), r22);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(self->_storyRingMask, @selector(setStrokeColor:), r25);
    r27 = DYMsg(self->_storyRingMask, @selector(setLineWidth:), r25);
    r28 = DYMsg(self->_storyRingLayer, @selector(setMask:), self->_storyRingMask);
    r29 = DYMsg(self->_avatarControl, @selector(layer));
    r30 = DYMsg(r29, @selector(addSublayer:), self->_storyRingLayer);
    r31 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_avatarImageView = r31;
    r32 = DYMsg(self->_avatarImageView, @selector(setContentMode:), 2);
    r33 = DYMsg(self->_avatarImageView, @selector(setClipsToBounds:), 1);
    r34 = DYMsg(self->_avatarImageView, @selector(setUserInteractionEnabled:), 0);
    r35 = DYMsg(self->_avatarImageView, @selector(layer));
    r36 = DYMsg(r35, @selector(setBorderWidth:), 2);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 4);
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(self->_avatarImageView, @selector(layer));
    r40 = DYMsg(r39, @selector(setBorderColor:), r38);
    r41 = DYMsg(self->_avatarControl, @selector(addSubview:), self->_avatarImageView);
    r42 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_nicknameLabel = r42;
    r43 = DYMsg(self->_nicknameLabel, @selector(setLineBreakMode:), 4);
    r44 = DYMsg(self, @selector(addSubview:), self->_nicknameLabel);
    r45 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_douyinIDButton = r45;
    r46 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, 4);
    r47 = DYMsg(self->_douyinIDButton, @selector(titleLabel));
    r48 = DYMsg(r47, @selector(setFont:), r46);
    r49 = DYMsg(self->_douyinIDButton, @selector(titleLabel));
    r50 = DYMsg(r49, @selector(setLineBreakMode:), 4);
    r51 = DYMsg(self->_douyinIDButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapDouyinID), 64);
    r52 = DYMsg(self, @selector(addSubview:), self->_douyinIDButton);
    r53 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_douyinIDButton, @selector(tapDouyinID));
    self->_inlineUrgeGlass = r53;
    r54 = DYMsg(self->_inlineUrgeGlass, @selector(setInteractiveGlass:), 1);
    r55 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_inlineUrgeButton = r55;
    r56 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(tapDouyinID));
    r57 = DYMsg(self->_inlineUrgeButton, @selector(titleLabel));
    r58 = DYMsg(r57, @selector(setFont:), r56);
    r59 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), r56, @selector(tapDouyinID));
    r60 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"sparkles", r59);
    r61 = DYMsg(self->_inlineUrgeButton, @selector(setImage:forState:), r60, 0);
    r62 = DYMsg(self->_inlineUrgeButton, @selector(setTitle:forState:), @" 求更新", 0);
    r63 = DYMsg(self->_inlineUrgeButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapUrge), 64);
    r64 = DYMsg(self->_inlineUrgeGlass, @selector(contentView));
    r65 = DYMsg(r64, @selector(addSubview:), self->_inlineUrgeButton);
    r66 = DYMsg(self->_inlineUrgeGlass, @selector(setHidden:), 1);
    r67 = DYMsg(self, @selector(addSubview:), self->_inlineUrgeGlass);
    r68 = DYMsg(DYMsg(objc_getClass("TKKSUserDetailBioView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(10.5, 0.85, 0.55, 1));
    self->_bioView = r68;
    *&local_0x58 = /* weak */ self;
    r69 = DYMsg(self->_bioView, @selector(setOpenMention:), &local_0x30);
    r70 = DYMsg(self, @selector(addSubview:), self->_bioView);
    r71 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_tagsContainerView = r71;
    r72 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r73 = DYMsg(self->_tagsContainerView, @selector(setBackgroundColor:), r72);
    r74 = DYMsg(self, @selector(addSubview:), self->_tagsContainerView);
    r75 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_tagsContainerView, @selector(tapUrge));
    self->_statsGlassBar = r75;
    r76 = DYMsg(self, @selector(addSubview:), self->_statsGlassBar);
    r77 = DYMsg(DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), @selector(initWithCornerRadius:), self->_statsGlassBar);
    self->_statsOrbitalGlowView = r77;
    r78 = DYMsg(self->_statsOrbitalGlowView, @selector(setThemeZone:), 5);
    r79 = DYMsg(self, @selector(addSubview:), self->_statsOrbitalGlowView);
    r80 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_statsInnerStrip = r80;
    r81 = DYMsg(self->_statsInnerStrip, @selector(layer));
    r82 = DYMsg(r81, @selector(setCornerRadius:), 15);
    r83 = DYMsg(self->_statsInnerStrip, @selector(layer));
    r84 = DYMsg(r83, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r85 = DYMsg(self->_statsInnerStrip, @selector(layer));
    r86 = DYMsg(r85, @selector(setBorderWidth:), 0.75);
    r87 = DYMsg(self->_statsInnerStrip, @selector(setHidden:), 1);
    r88 = DYMsg(self, @selector(addSubview:), self->_statsInnerStrip);
    r89 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r90 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r91 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r92 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x1833c4: ;
    if (0 == 3) goto label_0x1834d4;
    r93 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    r94 = DYMsg(r93, @selector(setTag:), 0);
    r95 = DYMsg(r93, @selector(addTarget:action:forControlEvents:), self, @selector(tapStat:), 64);
    r96 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r97 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self, @selector(tapStat:));
    r98 = DYMsg(r96, @selector(setFont:), r97);
    r99 = DYMsg(r96, @selector(setTextAlignment:), 1);
    r100 = DYMsg(r96, @selector(setText:), @"0");
    r101 = DYMsg(r96, @selector(setUserInteractionEnabled:), 0);
    r102 = DYMsg(r93, @selector(addSubview:), r96);
    r103 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r104 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r96, @selector(tapStat:));
    r105 = DYMsg(r103, @selector(setFont:), r104);
    r106 = DYMsg(r103, @selector(setTextAlignment:), 1);
    r107 = DYMsg(@[@"获赞", @"关注", @"粉丝"], @selector(objectAtIndexedSubscript:), 0);
    r108 = DYMsg(r103, @selector(setText:), r107);
    r109 = DYMsg(r103, @selector(setUserInteractionEnabled:), 0);
    r110 = DYMsg(r93, @selector(addSubview:), r103);
    r111 = DYMsg(self, @selector(addSubview:), r93);
    r112 = DYMsg(r89, @selector(addObject:), r93);
    r113 = DYMsg(r90, @selector(addObject:), r96);
    r114 = DYMsg(r91, @selector(addObject:), r103);
    if (0 == 2) goto label_0x1834c0;
    r115 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r116 = DYMsg(r115, @selector(setUserInteractionEnabled:), 0);
    r117 = DYMsg(self, @selector(addSubview:), r115);
    r118 = DYMsg(r92, @selector(addObject:), r115);
    goto label_0x1833c4;

label_0x1834d4: ;
    self->_statControls = r89;
    self->_statNumLabels = r90;
    self->_statTitleLabels = r91;
    self->_statDividers = r92;
    r119 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_cinemaActionDock = r119;
    r120 = DYMsg(self->_cinemaActionDock, @selector(setHidden:), 1);
    r121 = DYMsg(self, @selector(addSubview:), self->_cinemaActionDock);
    r122 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_cinemaActionDock, v3);
    self->_followGlass = r122;
    r123 = DYMsg(self->_followGlass, @selector(setInteractiveGlass:), 1);
    r124 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_followButton = r124;
    r125 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r126 = DYMsg(self->_followButton, @selector(titleLabel));
    r127 = DYMsg(r126, @selector(setFont:), r125);
    r128 = DYMsg(self->_followButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapFollow), 64);
    r129 = DYMsg(self->_followGlass, @selector(contentView));
    r130 = DYMsg(r129, @selector(addSubview:), self->_followButton);
    r131 = DYMsg(self, @selector(addSubview:), self->_followGlass);
    r132 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), r56, @selector(tapFollow));
    r133 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r56, @selector(tapFollow));
    self->_messageGlass = r133;
    r134 = DYMsg(self->_messageGlass, @selector(setInteractiveGlass:), 1);
    r135 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_messageButton = r135;
    r136 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"paperplane.fill", r132);
    r137 = DYMsg(self->_messageButton, @selector(setImage:forState:), r136, 0);
    r138 = DYMsg(self->_messageButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapMessage), 64);
    r139 = DYMsg(self->_messageGlass, @selector(contentView));
    r140 = DYMsg(r139, @selector(addSubview:), self->_messageButton);
    r141 = DYMsg(self, @selector(addSubview:), self->_messageGlass);
    r142 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_messageGlass, @selector(tapMessage));
    self->_auxGlass = r142;
    r143 = DYMsg(self->_auxGlass, @selector(setInteractiveGlass:), 1);
    r144 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_auxButton = r144;
    r145 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.down", r132);
    r146 = DYMsg(self->_auxButton, @selector(setImage:forState:), r145, 0);
    r147 = DYMsg(self->_auxButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapAux), 64);
    r148 = DYMsg(self->_auxGlass, @selector(contentView));
    r149 = DYMsg(r148, @selector(addSubview:), self->_auxButton);
    r150 = DYMsg(self, @selector(addSubview:), self->_auxGlass);
    r151 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_auxGlass, @selector(tapAux));
    self->_extensionGlass = r151;
    r152 = DYMsg(self->_extensionGlass, @selector(setInteractiveGlass:), 1);
    r153 = DYMsg(self->_extensionGlass, @selector(setClipsToBounds:), 0);
    r154 = DYMsg(self->_extensionGlass, @selector(setHidden:), 1);
    r155 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_extensionButton = r155;
    r156 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"bag", r132);
    r157 = DYMsg(self->_extensionButton, @selector(setImage:forState:), r156, 0);
    r158 = DYMsg(self->_extensionButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapExtension), 64);
    r159 = DYMsg(self->_extensionGlass, @selector(contentView));
    r160 = DYMsg(r159, @selector(addSubview:), self->_extensionButton);
    r161 = DYMsg(self, @selector(addSubview:), self->_extensionGlass);
    r162 = DYMsg(self, @selector(applyThemeAndTypography));
    if (stack_chk_guard != stack_chk_guard) goto label_0x18387c;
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
    r1 = DYMsg(v0, @selector(applyThemeAndTypography));
    DYMsg(v0, @selector(setNeedsLayout));
    return;
}

// [0x1838f8..0x183974]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(self, @selector(overrideUserInterfaceStyle));
    if (r1 == ((lightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x183928;
    r2 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), ((lightBackdrop != 0) ? 1 : (1 + 1)));

label_0x183928: ;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x18395c;
    if (r1 != ((lightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x18395c;
    if (!self->_lastContentSignature) goto label_0x18395c;
    return;

label_0x18395c: ;
    self[v8] = lightBackdrop;
    DYMsg(self, @selector(applyThemeAndTypography));
    return;
}

// [0x183974..0x1839d8]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self->_bentoCard, @selector(refreshGlassAppearance));
    r2 = DYMsg(self->_statsGlassBar, @selector(refreshGlassAppearance));
    r3 = DYMsg(self->_inlineUrgeGlass, @selector(refreshGlassAppearance));
    r4 = DYMsg(self->_cinemaActionDock, @selector(refreshGlassAppearance));
    r5 = DYMsg(self->_followGlass, @selector(refreshGlassAppearance));
    r6 = DYMsg(self->_messageGlass, @selector(refreshGlassAppearance));
    r7 = DYMsg(self->_auxGlass, @selector(refreshGlassAppearance));
    r8 = DYMsg(self->_extensionGlass, @selector(refreshGlassAppearance));
    DYMsg(self, @selector(applyThemeAndTypography));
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
    r1 = DYMsg(self->_snapshot, @selector(signatureLinks));
    r2 = DYMsg(applySnapshot, @selector(signatureLinks));
    r3 = DYMsg(r1, @selector(isEqualToDictionary:), r2);
    self->_snapshot = applySnapshot;
    r4 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r5 = DYMsg(applySnapshot, @selector(extensionItems));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (!r6) goto label_0x183b24;

label_0x183ab0: ;

label_0x183ab4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x183ac4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x183ac4: ;
    r8 = DYMsg(v8[0], @selector(title));
    r9 = DYMsg(v8[0], @selector(subtitle));
    r10 = DYMsg(r4, @selector(appendFormat:), @"%@:%@;");
    if ((0 + 1) < r6) goto label_0x183ab4;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (r11) goto label_0x183ab0;
    r12 = DYMsg(r8, @selector(userID));
    r13 = DYMsg(r8, @selector(nickname));
    r14 = DYMsg(r8, @selector(douyinID));
    r15 = DYMsg(r8, @selector(signature));
    r16 = DYMsg(r8, @selector(hasStory));
    r17 = DYMsg(r8, @selector(tags));
    r18 = DYMsg(r17, @selector(componentsJoinedByString:), @",");
    r19 = DYMsg(r8, @selector(praiseText));
    r20 = DYMsg(r8, @selector(followingText));
    r21 = DYMsg(r8, @selector(followerText));
    r22 = DYMsg(r8, @selector(followStatus));
    r23 = DYMsg(r8, @selector(followerStatus));
    r24 = DYMsg(r8, @selector(followButtonTitle));
    r25 = DYMsg(r8, @selector(canShowUrgeButton));
    r26 = DYMsg(r8, @selector(canShowMessageButton));
    r27 = DYMsg(r8, @selector(canShowRecommendButton));
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld|%@|%@|%@|%@|%d|%@|%@|%@|%@|%ld|%ld|%@|%d|%d|%d|%@");
    r29 = DYMsg(r8, @selector(userID));
    r30 = DYMsg(((r29 == 0) ? DYVal(@"" ) : DYVal(r29)), @selector(length));
    if (!r30) goto label_0x183d54;
    r31 = DYMsg(self->_appliedUserID, @selector(length));
    if (!r31) goto label_0x183d60;
    r32 = DYMsg(self->_appliedUserID, @selector(isEqualToString:), ((r29 == 0) ? DYVal(@"" ) : DYVal(r29)));
    goto label_0x183d64;

label_0x183d54: ;
    goto label_0x183d64;

label_0x183d60: ;
    r33 = DYMsg(((r29 == 0) ? DYVal(@"" ) : DYVal(r29)), @selector(length));
    if (!r33) goto label_0x183d80;
    r34 = DYMsg(((r29 == 0) ? DYVal(@"" ) : DYVal(r29)), @selector(copy));
    self->_appliedUserID = r34;

label_0x183d80: ;
    if (!0) goto label_0x183da8;
    self->_appliedAvatarURL = 0;
    r35 = DYMsg(self->_avatarImageView, @selector(setImage:), 0);

label_0x183da8: ;
    r36 = DYMsg(r8, @selector(avatarURL));
    r37 = DYMsg(r8, @selector(avatarImage));
    if (!r37) goto label_0x183dfc;
    goto label_0x183e1c;

label_0x183dfc: ;
    r38 = DYMsg(v8[0x80], @selector(softAvatarPlaceholderOfSize:), v2);
    r39 = DYMsg(r8, @selector(avatarImage));
    if (!r39) goto label_0x183eac;
    r40 = DYMsg(self->_avatarImageView, @selector(image));
    if (!((r40 == 0) & 1)) goto label_0x183e74;
    goto label_0x183e8c;

label_0x183e74: ;
    r41 = DYMsg(self->_appliedAvatarURL, @selector(length));
    if (r41) goto label_0x183eac;

label_0x183e8c: ;
    r42 = DYMsg(applySnapshot, @selector(avatarImage));
    r43 = DYMsg(self->_avatarImageView, @selector(setImage:), r42);

label_0x183eac: ;
    r44 = DYMsg(self->_appliedAvatarURL, @selector(isEqualToString:), ((r36 == 0) ? DYVal(@"" ) : DYVal(r36)));
    if (!r44) goto label_0x183edc;
    r45 = DYMsg(self->_avatarImageView, @selector(image));
    if (r45) goto label_0x183f2c;
    r46 = DYMsg(((r36 == 0) ? DYVal(@"" ) : DYVal(r36)), @selector(copy));
    self->_appliedAvatarURL = r46;
    r47 = DYMsg(v8[0x80], @selector(shared));
    r48 = DYMsg(((r36 == 0) ? DYVal(@"" ) : DYVal(r36)), @selector(length));
    r49 = DYMsg(r47, @selector(loadURL:placeholder:title:intoImageView:), ((r48 == 0) ? 0 : ((r36 == 0) ? DYVal(@"" ) : DYVal(r36))), r38, @"", self->_avatarImageView);

label_0x183f2c: ;
    if (!r3) goto label_0x183f50;
    r50 = DYMsg(self->_lastContentSignature, @selector(isEqualToString:), r28);
    if ((r50 & 1)) goto label_0x1842a0;

label_0x183f50: ;
    self->_lastContentSignature = r28;
    r51 = DYMsg(applySnapshot, @selector(nickname));
    r52 = DYMsg(r51, @selector(length));
    if (!r52) goto label_0x183f98;
    r53 = DYMsg(applySnapshot, @selector(nickname));
    goto label_0x183fa0;

label_0x183f98: ;

label_0x183fa0: ;
    r54 = DYMsg(self->_nicknameLabel, @selector(setText:), @"抖音用户");
    if (!r52) goto label_0x183fb8;
    if (self->_detailStyle != 3) goto label_0x184044;
    r55 = DYMsg(applySnapshot, @selector(tags));
    r56 = DYMsg(r55, @selector(firstObject));
    r57 = DYMsg(applySnapshot, @selector(douyinID));
    r58 = DYMsg(r57, @selector(length));
    if (!r58) goto label_0x1840b8;
    r59 = DYMsg(applySnapshot, @selector(douyinID));
    r60 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"@%@");
    goto label_0x1840c0;

label_0x184044: ;
    r61 = DYMsg(v0, @selector(douyinID));
    r62 = DYMsg(r61, @selector(length));
    if (!r62) goto label_0x184100;
    r63 = DYMsg(applySnapshot, @selector(douyinID));
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号：%@ ❐");
    r65 = DYMsg(self->_douyinIDButton, @selector(setTitle:forState:), r64, 0);
    goto label_0x184104;

label_0x1840b8: ;
    r66 = DYMsg(r63, @selector(length));
    if (!r66) goto label_0x18410c;
    r67 = DYMsg(@"", @selector(length));
    if (!r67) goto label_0x184114;
    r68 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x184118;

label_0x184104: ;
    r69 = DYMsg(v0, @selector(setHidden:), v2);
    goto label_0x184150;

label_0x18410c: ;
    goto label_0x184128;

label_0x184114: ;
    if (!r67) goto label_0x184128;

label_0x184128: ;
    r70 = DYMsg(self->_douyinIDButton, @selector(setTitle:forState:), r63, 0);
    r71 = DYMsg(r63, @selector(length));
    r72 = DYMsg(self->_douyinIDButton, @selector(setHidden:), (r71 == 0));

label_0x184150: ;
    r73 = DYMsg(applySnapshot, @selector(praiseText));
    r74 = DYMsg(r73, @selector(length));
    if (!r74) goto label_0x184184;
    r75 = DYMsg(applySnapshot, @selector(praiseText));
    goto label_0x18418c;

label_0x184184: ;

label_0x18418c: ;
    r76 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r77 = DYMsg(r76, @selector(setText:), @"0");
    if (!r74) goto label_0x1841b8;
    r78 = DYMsg(applySnapshot, @selector(followingText));
    r79 = DYMsg(r78, @selector(length));
    if (!r79) goto label_0x1841f0;
    r80 = DYMsg(applySnapshot, @selector(followingText));
    goto label_0x1841f8;

label_0x1841f0: ;

label_0x1841f8: ;
    r81 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 1);
    r82 = DYMsg(r81, @selector(setText:), @"0");
    if (!r79) goto label_0x18421c;
    r83 = DYMsg(applySnapshot, @selector(followerText));
    r84 = DYMsg(r83, @selector(length));
    if (!r84) goto label_0x184254;
    r85 = DYMsg(applySnapshot, @selector(followerText));
    goto label_0x18425c;

label_0x184254: ;

label_0x18425c: ;
    r86 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 2);
    r87 = DYMsg(r86, @selector(setText:), @"0");
    if (!r84) goto label_0x184280;
    r88 = DYMsg(self, @selector(rebuildTagLabels));
    r89 = DYMsg(self, @selector(applyThemeAndTypography));
    r90 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x1842cc;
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
    r1 = DYMsg(self->_tagLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x184334;

label_0x184308: ;
    if ((*DYVal(v8)) == 0) goto label_0x184318;
    r2 = DYCallSDK(objc_enumerationMutation, self->_tagLabels);
    r3 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r1) goto label_0x18430c;
    r4 = DYMsg(self->_tagLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r4) goto label_0x184308;
    r5 = DYMsg(self->_tagLabels, @selector(removeAllObjects));
    r6 = DYMsg(self->_snapshot, @selector(tags));
    r7 = DYMsg(r6, @selector(count));

label_0x184384: ;
    if (((r7 < 6) ? DYVal(r7 ) : DYVal(6)) == 0) goto label_0x184424;
    r8 = DYMsg(self->_snapshot, @selector(tags));
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x184418;
    r11 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r12 = DYMsg(r11, @selector(setText:), r9);
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r9, v3);
    r14 = DYMsg(r11, @selector(setFont:), r13);
    r15 = DYMsg(r11, @selector(setTextAlignment:), 1);
    r16 = DYMsg(r11, @selector(setClipsToBounds:), 1);
    r17 = DYMsg(r11, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderWidth:), 10.5);
    r19 = DYMsg(self->_tagsContainerView, @selector(addSubview:), r11);
    r20 = DYMsg(self->_tagLabels, @selector(addObject:), r11);
    goto label_0x184384;
    if (stack_chk_guard != 0) goto label_0x184434;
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
    r1 = DYMsg(v0, @selector(applyThemeAndTypography));
    DYMsg(v0, @selector(setNeedsLayout));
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
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_syncBackDeck2 = r1;
    r2 = DYMsg(self->_syncBackDeck2, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(self->_syncBackDeck2, @selector(setHidden:), 1);
    r4 = DYMsg(self, @selector(insertSubview:atIndex:), self->_syncBackDeck2, 0);

label_0x1844f0: ;
    if (self->_syncBackDeck1) goto label_0x184528;
    r5 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_syncBackDeck1 = r5;
    r6 = DYMsg(self->_syncBackDeck1, @selector(setUserInteractionEnabled:), 0);
    r7 = DYMsg(self->_syncBackDeck1, @selector(setHidden:), 1);
    r8 = DYMsg(self, @selector(insertSubview:atIndex:), self->_syncBackDeck1, 1);

label_0x184528: ;
    if (self->_syncSecondTier) goto label_0x18455c;
    r9 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_syncSecondTier = r9;
    r10 = DYMsg(self->_syncSecondTier, @selector(setUserInteractionEnabled:), 0);
    r11 = DYMsg(self->_syncSecondTier, @selector(setHidden:), 1);
    r12 = DYMsg(self, @selector(insertSubview:atIndex:), self->_syncSecondTier, 2);

label_0x18455c: ;
    if (self->_syncPolaroidMat) goto label_0x184658;
    r13 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncPolaroidMat = r13;
    r14 = DYMsg(self->_syncPolaroidMat, @selector(setUserInteractionEnabled:), 0);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r16 = DYMsg(self->_syncPolaroidMat, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(self->_syncPolaroidMat, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerRadius:), 10);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(self->_syncPolaroidMat, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowColor:), r20);
    r23 = DYMsg(self->_syncPolaroidMat, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowOpacity:), r20);
    r25 = DYMsg(self->_syncPolaroidMat, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowRadius:), r20);
    r27 = DYMsg(self->_syncPolaroidMat, @selector(layer));
    r28 = DYMsg(r27, @selector(setShadowOffset:), r20);
    r29 = DYMsg(self->_syncPolaroidMat, @selector(setHidden:), 1);
    r30 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_syncPolaroidMat, self->_avatarControl);

label_0x184658: ;
    if (self->_syncVinylDisc) goto label_0x1847c0;
    r31 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncVinylDisc = r31;
    r32 = DYMsg(self->_syncVinylDisc, @selector(setUserInteractionEnabled:), 0);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r34 = DYMsg(self->_syncVinylDisc, @selector(setBackgroundColor:), r33);
    r35 = DYMsg(self->_syncVinylDisc, @selector(layer));
    r36 = DYMsg(r35, @selector(setBorderWidth:), 2);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r33, v3);
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(self->_syncVinylDisc, @selector(layer));
    r40 = DYMsg(r39, @selector(setBorderColor:), r38);
    r41 = DYMsg(self->_syncVinylDisc, @selector(setHidden:), 1);
    r42 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncVinylCenter = r42;
    r43 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r44 = DYMsg(self->_syncVinylCenter, @selector(setBackgroundColor:), r43);
    r45 = DYMsg(self->_syncVinylCenter, @selector(layer));
    r46 = DYMsg(r45, @selector(setBorderWidth:), 2);
    r47 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r43, v3);
    r48 = DYMsg(r47, @selector(CGColor));
    r49 = DYMsg(self->_syncVinylCenter, @selector(layer));
    r50 = DYMsg(r49, @selector(setBorderColor:), r48);
    r51 = DYMsg(self->_syncVinylDisc, @selector(addSubview:), self->_syncVinylCenter);
    r52 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_syncVinylDisc, self->_avatarControl);

label_0x1847c0: ;
    if (self->_syncStampLabel) goto label_0x184808;
    r53 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_syncStampLabel = r53;
    r54 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), v2, v3);
    r55 = DYMsg(self->_syncStampLabel, @selector(setFont:), r54);
    r56 = DYMsg(self->_syncStampLabel, @selector(setHidden:), 1);
    r57 = DYMsg(self, @selector(addSubview:), self->_syncStampLabel);

label_0x184808: ;
    if (self->_syncDashLayer) goto label_0x184880;
    r58 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_syncDashLayer = r58;
    r59 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r60 = DYMsg(r59, @selector(CGColor));
    r61 = DYMsg(self->_syncDashLayer, @selector(setFillColor:), r60);
    r62 = DYMsg(self->_syncDashLayer, @selector(setLineWidth:), r60);
    r63 = DYMsg(self->_syncDashLayer, @selector(setLineDashPattern:), @[@(0x800f40), @(0x800f40)]);
    r64 = DYMsg(self->_syncDashLayer, @selector(setHidden:), 1);
    r65 = DYMsg(self, @selector(layer));
    r66 = DYMsg(r65, @selector(addSublayer:), self->_syncDashLayer);

label_0x184880: ;
    if (self->_syncBarcodeView) goto label_0x184944;
    r67 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncBarcodeView = r67;
    r68 = DYMsg(self->_syncBarcodeView, @selector(setUserInteractionEnabled:), 0);
    r69 = DYMsg(self->_syncBarcodeView, @selector(setHidden:), 1);

label_0x1848c8: ;
    if (0 == 28) goto label_0x184934;
    r70 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 0.0, d2, 13));
    r71 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r72 = DYMsg(r70, @selector(setBackgroundColor:), r71);
    r73 = DYMsg(self->_syncBarcodeView, @selector(addSubview:), r70);
    goto label_0x1848c8;
    r74 = DYMsg(self, @selector(addSubview:), self->_syncBarcodeView);

label_0x184944: ;
    if (self->_syncSpineLabel) goto label_0x184990;
    r75 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_syncSpineLabel = r75;
    r76 = DYMsg(self->_syncSpineLabel, @selector(setNumberOfLines:), 0);
    r77 = DYMsg(self->_syncSpineLabel, @selector(setTextAlignment:), 1);
    r78 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r79 = DYMsg(self->_syncSpineLabel, @selector(setFont:), r78);
    r80 = DYMsg(self->_syncSpineLabel, @selector(setHidden:), 1);
    r81 = DYMsg(self, @selector(addSubview:), self->_syncSpineLabel);

label_0x184990: ;
    if (self->_syncHairline) goto label_0x1849b4;
    r82 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncHairline = r82;
    r83 = DYMsg(self->_syncHairline, @selector(setUserInteractionEnabled:), 0);
    r84 = DYMsg(self->_syncHairline, @selector(setHidden:), 1);
    r85 = DYMsg(self, @selector(addSubview:), self->_syncHairline);

label_0x1849b4: ;
    if (self->_syncFilmTop) goto label_0x184ab8;
    r86 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncFilmTop = r86;
    r87 = DYMsg(self->_syncFilmTop, @selector(setUserInteractionEnabled:), 0);
    r88 = DYMsg(self->_syncFilmTop, @selector(setHidden:), 1);
    r89 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncFilmBottom = r89;
    r90 = DYMsg(self->_syncFilmBottom, @selector(setUserInteractionEnabled:), 0);
    r91 = DYMsg(self->_syncFilmBottom, @selector(setHidden:), 1);

label_0x1849fc: ;
    if (0 == 14) goto label_0x184aa8;
    r92 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 0.0, 10, 5.5));
    r93 = DYMsg(r92, @selector(layer));
    r94 = DYMsg(r93, @selector(setCornerRadius:), 2);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r96 = DYMsg(r92, @selector(setBackgroundColor:), r95);
    r97 = DYMsg(self->_syncFilmTop, @selector(addSubview:), r92);
    r98 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.0, 10, 5.5));
    r99 = DYMsg(r98, @selector(layer));
    r100 = DYMsg(r99, @selector(setCornerRadius:), 2);
    r101 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r92, v3);
    r102 = DYMsg(r98, @selector(setBackgroundColor:), r101);
    r103 = DYMsg(self->_syncFilmBottom, @selector(addSubview:), r98);
    goto label_0x1849fc;
    r104 = DYMsg(self, @selector(addSubview:), self->_syncFilmTop);
    r105 = DYMsg(self, @selector(addSubview:), self->_syncFilmBottom);

label_0x184ab8: ;
    if (self->_syncHudTop) goto label_0x184b08;
    r106 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_syncHudTop = r106;
    r107 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), v2, v3);
    r108 = DYMsg(self->_syncHudTop, @selector(setFont:), r107);
    r109 = DYMsg(self->_syncHudTop, @selector(setText:), @"● REC · AF-C        F/1.4 · 1/250s · ISO 100");
    r110 = DYMsg(self->_syncHudTop, @selector(setHidden:), 1);
    r111 = DYMsg(self, @selector(addSubview:), self->_syncHudTop);

label_0x184b08: ;
    if (self->_syncHudRuler) goto label_0x184b5c;
    r112 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_syncHudRuler = r112;
    r113 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), v2, v3);
    r114 = DYMsg(self->_syncHudRuler, @selector(setFont:), r113);
    r115 = DYMsg(self->_syncHudRuler, @selector(setTextAlignment:), 1);
    r116 = DYMsg(self->_syncHudRuler, @selector(setText:), @"-2  ·  ·  -1  ·  ·  0  ·  ·  +1  ·  ·  +2");
    r117 = DYMsg(self->_syncHudRuler, @selector(setHidden:), 1);
    r118 = DYMsg(self, @selector(addSubview:), self->_syncHudRuler);

label_0x184b5c: ;
    if (self->_syncLeicaBrackets) goto label_0x184c04;
    r119 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_syncLeicaBrackets = r119;
    r120 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r121 = DYMsg(r120, @selector(CGColor));
    r122 = DYMsg(self->_syncLeicaBrackets, @selector(setFillColor:), r121);
    r123 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r121, v3, v4, v5);
    r124 = DYMsg(r123, @selector(CGColor));
    r125 = DYMsg(self->_syncLeicaBrackets, @selector(setStrokeColor:), r124);
    r126 = DYMsg(self->_syncLeicaBrackets, @selector(setLineWidth:), r124);
    r127 = DYMsg(self->_syncLeicaBrackets, @selector(setHidden:), 1);
    r128 = DYMsg(self, @selector(layer));
    r129 = DYMsg(r128, @selector(addSublayer:), self->_syncLeicaBrackets);

label_0x184c04: ;
    if (self->_syncGalleryPillar) goto label_0x184db8;
    r130 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncGalleryPillar = r130;
    r131 = DYMsg(self->_syncGalleryPillar, @selector(setUserInteractionEnabled:), 0);
    r132 = DYMsg(self->_syncGalleryPillar, @selector(layer));
    r133 = DYMsg(r132, @selector(setCornerRadius:), 24);
    r134 = DYMsg(self->_syncGalleryPillar, @selector(layer));
    r135 = DYMsg(r134, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r136 = DYMsg(self->_syncGalleryPillar, @selector(setClipsToBounds:), 1);
    r137 = DYMsg(self->_syncGalleryPillar, @selector(setHidden:), 1);
    r138 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_syncGalleryGrad = r138;
    r139 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r140 = DYMsg(r139, @selector(CGColor));
    r141 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r142 = DYMsg(r141, @selector(CGColor));
    r143 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r144 = DYMsg(r143, @selector(CGColor));
    r145 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 3);
    r146 = DYMsg(self->_syncGalleryGrad, @selector(setColors:), r145);
    r147 = DYMsg(self->_syncGalleryGrad, @selector(setStartPoint:), r145);
    r148 = DYMsg(self->_syncGalleryGrad, @selector(setEndPoint:), r145);
    r149 = DYMsg(self->_syncGalleryPillar, @selector(layer));
    r150 = DYMsg(r149, @selector(addSublayer:), self->_syncGalleryGrad);
    r151 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_syncGalleryPillar, self->_avatarControl);

label_0x184db8: ;
    if (self->_syncSongSeal) goto label_0x184eb0;
    r152 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_syncSongSeal = r152;
    r153 = DYMsg(self->_syncSongSeal, @selector(setText:), @"印");
    r154 = DYMsg(self->_syncSongSeal, @selector(setTextAlignment:), 1);
    r155 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r156 = DYMsg(self->_syncSongSeal, @selector(setTextColor:), r155);
    r157 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r155, v3, v4, v5);
    r158 = DYMsg(self->_syncSongSeal, @selector(setBackgroundColor:), r157);
    r159 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), @"STSongti-SC-Bold", v3);
    if (r159) goto label_0x184e78;
    r160 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"STSongti-SC-Bold", v3);
    r161 = DYMsg(self->_syncSongSeal, @selector(setFont:), r160);
    if (r159) goto label_0x184e84;
    r162 = DYMsg(self->_syncSongSeal, @selector(layer));
    r163 = DYMsg(r162, @selector(setCornerRadius:), 5);
    r164 = DYMsg(self->_syncSongSeal, @selector(setClipsToBounds:), 1);
    r165 = DYMsg(self->_syncSongSeal, @selector(setHidden:), 1);
    r166 = DYMsg(self, @selector(addSubview:), self->_syncSongSeal);

label_0x184eb0: ;
    if (self->_syncSongBar) goto label_0x184f28;
    r167 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncSongBar = r167;
    r168 = DYMsg(self->_syncSongBar, @selector(setUserInteractionEnabled:), 0);
    r169 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r170 = DYMsg(self->_syncSongBar, @selector(setBackgroundColor:), r169);
    r171 = DYMsg(self->_syncSongBar, @selector(layer));
    r172 = DYMsg(r171, @selector(setCornerRadius:), 1);
    r173 = DYMsg(self->_syncSongBar, @selector(setHidden:), 1);
    r174 = DYMsg(self, @selector(addSubview:), self->_syncSongBar);

label_0x184f28: ;
    if (self->_syncDarkIsland) goto label_0x184fe8;
    r175 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncDarkIsland = r175;
    r176 = DYMsg(self->_syncDarkIsland, @selector(setUserInteractionEnabled:), 0);
    r177 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r178 = DYMsg(self->_syncDarkIsland, @selector(setBackgroundColor:), r177);
    r179 = DYMsg(self->_syncDarkIsland, @selector(layer));
    r180 = DYMsg(r179, @selector(setBorderWidth:), 1);
    r181 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r177, v3);
    r182 = DYMsg(r181, @selector(CGColor));
    r183 = DYMsg(self->_syncDarkIsland, @selector(layer));
    r184 = DYMsg(r183, @selector(setBorderColor:), r182);
    r185 = DYMsg(self->_syncDarkIsland, @selector(setHidden:), 1);
    r186 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_syncDarkIsland, self->_avatarControl);

label_0x184fe8: ;
    if (self->_syncPolaroidBack) goto label_0x185050;
    r187 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncPolaroidBack = r187;
    r188 = DYMsg(self->_syncPolaroidBack, @selector(setUserInteractionEnabled:), 0);
    r189 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r190 = DYMsg(self->_syncPolaroidBack, @selector(setBackgroundColor:), r189);
    r191 = DYMsg(self->_syncPolaroidBack, @selector(layer));
    r192 = DYMsg(r191, @selector(setCornerRadius:), 9);
    r193 = DYMsg(self->_syncPolaroidBack, @selector(setHidden:), 1);
    r194 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_syncPolaroidBack, self->_syncPolaroidMat);

label_0x185050: ;
    if (self->_syncBadgePill) goto label_0x185134;
    r195 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_syncBadgePill = r195;
    r196 = DYMsg(self->_syncBadgePill, @selector(setText:), @"✿ 拾光手账");
    r197 = DYMsg(self->_syncBadgePill, @selector(setTextAlignment:), 1);
    r198 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r199 = DYMsg(self->_syncBadgePill, @selector(setFont:), r198);
    r200 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r198, v3, v4, v5);
    r201 = DYMsg(self->_syncBadgePill, @selector(setTextColor:), r200);
    r202 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r200, v3, v4, v5);
    r203 = DYMsg(self->_syncBadgePill, @selector(setBackgroundColor:), r202);
    r204 = DYMsg(self->_syncBadgePill, @selector(layer));
    r205 = DYMsg(r204, @selector(setCornerRadius:), 9.5);
    r206 = DYMsg(self->_syncBadgePill, @selector(setClipsToBounds:), 1);
    r207 = DYMsg(self->_syncBadgePill, @selector(setHidden:), 1);
    r208 = DYMsg(self, @selector(addSubview:), self->_syncBadgePill);

label_0x185134: ;
    if (self->_syncAuroraHalo) goto label_0x18528c;
    r209 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_syncAuroraHalo = r209;
    r210 = DYMsg(self->_syncAuroraHalo, @selector(setUserInteractionEnabled:), 0);
    r211 = DYMsg(self->_syncAuroraHalo, @selector(setClipsToBounds:), 1);
    r212 = DYMsg(self->_syncAuroraHalo, @selector(setHidden:), 1);
    r213 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_syncAuroraGrad = r213;
    r214 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r215 = DYMsg(r214, @selector(CGColor));
    r216 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r217 = DYMsg(r216, @selector(CGColor));
    r218 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r219 = DYMsg(r218, @selector(CGColor));
    r220 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 3);
    r221 = DYMsg(self->_syncAuroraGrad, @selector(setColors:), r220);
    r222 = DYMsg(self->_syncAuroraGrad, @selector(setStartPoint:), r220);
    r223 = DYMsg(self->_syncAuroraGrad, @selector(setEndPoint:), r220);
    r224 = DYMsg(self->_syncAuroraHalo, @selector(layer));
    r225 = DYMsg(r224, @selector(addSublayer:), self->_syncAuroraGrad);
    r226 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_syncAuroraHalo, self->_avatarControl);
    if (stack_chk_guard != stack_chk_guard) goto label_0x18529c;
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
    r4 = DYMsg(self, @selector(usesExtendedSyncedLayout));
    if (!r4) goto label_0x185348;
    r5 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_syncedProfileMode);
    r6 = DYMsg(self, @selector(ensureSyncDecorViews));
    goto label_0x18534c;

label_0x185348: ;

label_0x18534c: ;
    r7 = DYMsg(self->_avatarControl, @selector(setTransform:), &local_0x110);
    r8 = DYMsg(self->_bentoCard, @selector(setTransform:), &local_0x110);
    r9 = DYMsg(self->_bentoCard, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), 0.0);
    if (!r4) goto label_0x1853b4;
    r11 = DYMsg(0, @selector(showBackDeck));
    r12 = DYMsg(self->_syncBackDeck1, @selector(setHidden:), &local_0x110);
    r13 = DYMsg(0, @selector(showBackDeck));
    goto label_0x1853bc;

label_0x1853b4: ;
    r14 = DYMsg(self->_syncBackDeck1, @selector(setHidden:), 1);

label_0x1853bc: ;
    r15 = DYMsg(self->_syncBackDeck2, @selector(setHidden:), 1);
    if (!r4) goto label_0x1853e0;
    r16 = DYMsg(0, @selector(doubleTier));
    goto label_0x1853e4;

label_0x1853e0: ;

label_0x1853e4: ;
    r17 = DYMsg(self->_syncSecondTier, @selector(setHidden:), v2);
    if (!r4) goto label_0x185424;
    r18 = DYMsg(0, @selector(showPolaroidMat));
    r19 = DYMsg(self->_syncPolaroidMat, @selector(setHidden:), v2);
    r20 = DYMsg(0, @selector(showVinylDisc));
    goto label_0x185434;

label_0x185424: ;
    r21 = DYMsg(self->_syncPolaroidMat, @selector(setHidden:), 1);

label_0x185434: ;
    r22 = DYMsg(self->_syncVinylDisc, @selector(setHidden:), 1);
    if (!r4) goto label_0x185464;
    r23 = DYMsg(0, @selector(topStamp));
    r24 = DYMsg(r23, @selector(length));
    goto label_0x185468;

label_0x185464: ;

label_0x185468: ;
    r25 = DYMsg(self->_syncStampLabel, @selector(setHidden:), v2);
    if (!r4) goto label_0x1854d8;
    r26 = DYMsg(0, @selector(topStamp));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x1854c8;
    r28 = DYMsg(0, @selector(topStamp));
    r29 = DYMsg(self->_syncStampLabel, @selector(setText:), r28);

label_0x1854c8: ;
    r30 = DYMsg(0, @selector(showBarcode));
    goto label_0x1854dc;

label_0x1854d8: ;

label_0x1854dc: ;
    r31 = DYMsg(self->_syncDashLayer, @selector(setHidden:), v2);
    if (!r4) goto label_0x185528;
    r32 = DYMsg(0, @selector(showBarcode));
    r33 = DYMsg(self->_syncBarcodeView, @selector(setHidden:), v2);
    r34 = DYMsg(0, @selector(spineText));
    r35 = DYMsg(r34, @selector(length));
    goto label_0x185538;

label_0x185528: ;
    r36 = DYMsg(self->_syncBarcodeView, @selector(setHidden:), 1);

label_0x185538: ;
    r37 = DYMsg(self->_syncSpineLabel, @selector(setHidden:), 1);
    if (!r4) goto label_0x1855a4;
    r38 = DYMsg(0, @selector(spineText));
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x185594;
    r40 = DYMsg(0, @selector(spineText));
    r41 = DYMsg(self->_syncSpineLabel, @selector(setText:), r40);

label_0x185594: ;
    r42 = DYMsg(0, @selector(showHairline));
    goto label_0x1855a8;

label_0x1855a4: ;

label_0x1855a8: ;
    r43 = DYMsg(self->_syncHairline, @selector(setHidden:), v2);
    if (!r4) goto label_0x1855e8;
    r44 = DYMsg(0, @selector(showFilmHoles));
    r45 = DYMsg(self->_syncFilmTop, @selector(setHidden:), v2);
    r46 = DYMsg(0, @selector(showFilmHoles));
    goto label_0x1855f0;

label_0x1855e8: ;
    r47 = DYMsg(self->_syncFilmTop, @selector(setHidden:), 1);

label_0x1855f0: ;
    r48 = DYMsg(self->_syncFilmBottom, @selector(setHidden:), 1);
    if (!r4) goto label_0x185608;
    goto label_0x18560c;

label_0x185608: ;

label_0x18560c: ;
    r49 = DYMsg(self->_syncHudTop, @selector(setHidden:), v2);
    if (!r4) goto label_0x185630;
    goto label_0x185634;

label_0x185630: ;

label_0x185634: ;
    r50 = DYMsg(self->_syncHudRuler, @selector(setHidden:), v2);
    if (!r4) goto label_0x185678;
    r51 = DYMsg(self->_syncLeicaBrackets, @selector(setHidden:), (self->_syncedProfileMode != 9));
    goto label_0x185684;

label_0x185678: ;
    r52 = DYMsg(self->_syncLeicaBrackets, @selector(setHidden:), 1);

label_0x185684: ;
    r53 = DYMsg(self->_syncGalleryPillar, @selector(setHidden:), 1);
    if (!r4) goto label_0x1856b8;
    r54 = DYMsg(self->_syncSongSeal, @selector(setHidden:), (self->_syncedProfileMode != 11));
    goto label_0x1856c4;

label_0x1856b8: ;
    r55 = DYMsg(self->_syncSongSeal, @selector(setHidden:), 1);

label_0x1856c4: ;
    r56 = DYMsg(self->_syncSongBar, @selector(setHidden:), 1);
    if (!r4) goto label_0x1856f8;
    r57 = DYMsg(self->_syncDarkIsland, @selector(setHidden:), (self->_syncedProfileMode != 12));
    goto label_0x185704;

label_0x1856f8: ;
    r58 = DYMsg(self->_syncDarkIsland, @selector(setHidden:), 1);

label_0x185704: ;
    r59 = DYMsg(self->_syncPolaroidBack, @selector(setHidden:), 1);
    if (!r4) goto label_0x18573c;
    r60 = DYMsg(self->_syncBadgePill, @selector(setHidden:), (self->_syncedProfileMode != 15));
    goto label_0x185748;

label_0x18573c: ;
    r61 = DYMsg(self->_syncBadgePill, @selector(setHidden:), 1);

label_0x185748: ;
    r62 = DYMsg(self->_syncAuroraHalo, @selector(setHidden:), 1);
    r63 = DYMsg(self->_syncHudTop, @selector(setTextColor:), r3);
    r64 = DYMsg(self->_syncHudRuler, @selector(setTextColor:), r3);
    r65 = DYMsg(self->_syncVinylDisc, @selector(layer));
    r66 = DYMsg(r65, @selector(removeAnimationForKey:), @"tkks_ud_vinyl");
    if (!r4) goto label_0x18584c;
    r67 = DYMsg(0, @selector(showVinylDisc));
    if (!r67) goto label_0x18583c;
    if (!self->_syncVinylDisc) goto label_0x18583c;
    r68 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r69 = DYMsg(r68, @selector(setFromValue:), @(9007199261256542));
    r70 = DYMsg(r68, @selector(setToValue:), @(6.283185307179586));
    r71 = DYMsg(r68, @selector(setDuration:), @(6.283185307179586));
    r72 = DYMsg(r68, @selector(setRepeatCount:), @(6.283185307179586));
    r73 = DYMsg(r68, @selector(setRemovedOnCompletion:), 0);
    r74 = DYMsg(self->_syncVinylDisc, @selector(layer));
    r75 = DYMsg(r74, @selector(addAnimation:forKey:), r68, @"tkks_ud_vinyl");

label_0x18583c: ;
    r76 = DYMsg(0, @selector(frameless));
    goto label_0x185860;

label_0x18584c: ;

label_0x185860: ;
    r77 = DYMsg(self->_bentoCard, @selector(setHidden:), v2);
    if (!r4) goto label_0x1858b0;
    r78 = DYMsg(self->_bentoCard, @selector(isHidden));
    if ((r78 & 1)) goto label_0x1859dc;
    r79 = DYMsg(0, @selector(cardCornerRadius));
    r80 = DYMsg(self->_bentoCard, @selector(setCornerRadius:), d0);
    if (self[v8] != 1) goto label_0x1858ec;
    r81 = DYMsg(0, @selector(tintLight));
    goto label_0x1858f8;

label_0x1858b0: ;
    if (self->_detailStyle != 2) goto label_0x1858e0;
    r82 = DYMsg(self->_bentoCard, @selector(setCornerRadius:), 26);
    r83 = DYMsg(self->_bentoCard, @selector(setGlassTintColor:), 0);
    r84 = DYMsg(self->_bentoCard, @selector(refreshGlassAppearance));

label_0x1858e0: ;
    goto label_0x185ae0;

label_0x1858ec: ;
    r85 = DYMsg(v0, @selector(tintDark));

label_0x1858f8: ;
    r86 = DYMsg(self->_bentoCard, @selector(setGlassTintColor:), v0);
    r87 = DYMsg(self->_bentoCard, @selector(refreshGlassAppearance));
    if (!(self[v8] & 1)) goto label_0x185934;
    r88 = DYMsg(0, @selector(borderLight));
    goto label_0x185944;

label_0x185934: ;
    r89 = DYMsg(0, @selector(borderDark));
    if (!r89) goto label_0x18599c;
    r90 = DYMsg(0, @selector(borderWidth));
    if (d0 <= 0.0) goto label_0x185970;
    r91 = DYMsg(0, @selector(borderWidth));

label_0x185970: ;
    r92 = DYMsg(self->_bentoCard, @selector(layer));
    r93 = DYMsg(r92, @selector(setBorderWidth:), d0);
    r94 = DYMsg(r89, @selector(CGColor));
    goto label_0x1859b8;

label_0x18599c: ;
    r95 = DYMsg(self->_bentoCard, @selector(layer));
    r96 = DYMsg(r95, @selector(setBorderWidth:), 0.0);

label_0x1859b8: ;
    r97 = DYMsg(self->_bentoCard, @selector(layer));
    r98 = DYMsg(r97, @selector(setBorderColor:), 0);

label_0x1859dc: ;
    r99 = DYMsg(self->_syncStampLabel, @selector(setTextColor:), r3);
    r100 = DYMsg(self->_detailStyle, @selector(setTextColor:), r3);
    if (!(self->_syncStampLabel & 1)) goto label_0x185a2c;
    r101 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r3, v3, v4, v5);
    goto label_0x185a44;

label_0x185a2c: ;
    r102 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r103 = DYMsg(r102, @selector(CGColor));
    r104 = DYMsg(self->_syncDashLayer, @selector(setStrokeColor:), r103);
    r105 = DYMsg(self->_syncHairline, @selector(setBackgroundColor:), r102);
    if (!self->_syncSecondTier) goto label_0x185acc;
    r106 = DYMsg(self->_syncSecondTier, @selector(isHidden));
    if ((r106 & 1)) goto label_0x185acc;
    if (self->_syncHairline != 1) goto label_0x185aa4;
    r107 = DYMsg(0, @selector(tintLight));
    goto label_0x185ab0;

label_0x185aa4: ;
    r108 = DYMsg(v0, @selector(tintDark));

label_0x185ab0: ;
    r109 = DYMsg(self->_syncSecondTier, @selector(setGlassTintColor:), v0);
    r110 = DYMsg(self->_syncSecondTier, @selector(refreshGlassAppearance));
    r111 = DYMsg(0, @selector(archetype));

label_0x185ae0: ;
    r112 = DYMsg(self->_statsGlassBar, @selector(setHidden:), v2);
    r113 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (!r4) goto label_0x185b1c;
    r114 = DYMsg(0, @selector(showOrbitalGlow));
    if ((r114 & 1)) goto label_0x185b2c;

label_0x185b14: ;
    goto label_0x185b38;

label_0x185b1c: ;
    if (0->_detailStyle != 1) goto label_0x185b14;

label_0x185b2c: ;
    r115 = DYMsg(r113, @selector(profileStatsGlowEnabled));

label_0x185b38: ;
    r116 = DYMsg(r113, @selector(profileStatsGlowSpeed));
    r117 = DYMsg(self->_statsOrbitalGlowView, @selector(syncWithEnabled:speed:lightBackdrop:), r115, self->_statsOrbitalGlowView, v4);
    if (!r4) goto label_0x185b6c;
    r118 = DYMsg(0, @selector(archetype));
    goto label_0x185b78;

label_0x185b6c: ;

label_0x185b78: ;
    r119 = DYMsg(self->_statsInnerStrip, @selector(setHidden:), (self->_detailStyle != 2));
    if (!(r4 & 1)) goto label_0x185b98;
    goto label_0x185ba8;

label_0x185b98: ;

label_0x185ba8: ;
    r120 = DYMsg(self->_cinemaActionDock, @selector(setHidden:), v2);
    if ((r4 & 1)) goto label_0x185bec;
    if (self->_detailStyle != 3) goto label_0x185bec;
    r121 = DYMsg(self->_snapshot, @selector(canShowUrgeButton));
    goto label_0x185bf0;

label_0x185bec: ;

label_0x185bf0: ;
    r122 = DYMsg(self->_inlineUrgeGlass, @selector(setHidden:), v2);
    r123 = DYMsg(self->_snapshot, @selector(hasStory));
    r124 = DYMsg(self->_storyRingLayer, @selector(setHidden:), v2);
    r125 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r126 = DYMsg(r125, @selector(CGColor));
    r127 = DYMsg(self->_avatarImageView, @selector(layer));
    r128 = DYMsg(r127, @selector(setBorderColor:), r126);
    if (!r4) goto label_0x185ce4;
    if (self->_syncedProfileMode != 8) goto label_0x185d34;
    r129 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r126, v3);
    goto label_0x185e34;

label_0x185ce4: ;
    if (DYVal(0)[@selector(smartInsertDeleteType)] == 2) goto label_0x185da0;
    if (DYVal(0)[@selector(smartInsertDeleteType)] != 3) goto label_0x185de0;
    r130 = DYMsg(v12[0xc20], @selector(systemFontOfSize:weight:), v2, v3);
    r131 = DYMsg(self->_nicknameLabel, @selector(setFont:), r130);
    goto label_0x185dd4;

label_0x185d34: ;
    if (v10 != 11) goto label_0x185e14;
    r132 = DYMsg(v12[0xc20], @selector(fontWithName:size:), @"STSongti-SC-Bold", v3);
    if (r132) goto label_0x185d80;
    r133 = DYMsg(v12[0xc20], @selector(systemFontOfSize:weight:), @"STSongti-SC-Bold", v3);

label_0x185d80: ;
    r134 = DYMsg(self[self[0x7f8]], @selector(setFont:), r133);
    if (r132) goto label_0x185d98;

label_0x185d98: ;
    goto label_0x185e3c;

label_0x185da0: ;
    r135 = DYMsg(v0, @selector(systemFontOfSize:weight:), v2, v3);
    r136 = DYMsg(self[self[0x7f8]], @selector(setFont:), r135);
    r137 = DYMsg(self[self[0x7f8]], @selector(setTextAlignment:), 0);
    goto label_0x185e5c;

label_0x185de0: ;
    r138 = DYMsg(v0, @selector(systemFontOfSize:weight:), v2, v3);
    r139 = DYMsg(self[self[0x7f8]], @selector(setFont:), r138);
    r140 = DYMsg(self[self[0x7f8]], @selector(setTextAlignment:), 1);
    goto label_0x185e5c;

label_0x185e14: ;
    r141 = DYMsg(v12[0xc20], @selector(systemFontOfSize:weight:), v2, v3);

label_0x185e34: ;
    r142 = DYMsg(self[self[0x7f8]], @selector(setFont:), r141);
    r143 = DYMsg(0, @selector(centeredText));
    r144 = DYMsg(self[self[0x7f8]], @selector(setTextAlignment:), r143);
    r145 = DYMsg(0, @selector(centeredText));

label_0x185e5c: ;
    r146 = DYMsg(self->_douyinIDButton, @selector(setContentHorizontalAlignment:), v2);
    r147 = DYMsg(self[self[0x7f8]], @selector(setTextColor:), r1);
    r148 = DYMsg(self->_douyinIDButton, @selector(setTitleColor:forState:), r3, 0);
    if (self->_detailStyle != 3) goto label_0x185f28;
    r149 = DYMsg(self->_snapshot, @selector(tags));
    r150 = DYMsg(r149, @selector(firstObject));
    r151 = DYMsg(self->_snapshot, @selector(douyinID));
    r152 = DYMsg(r151, @selector(length));
    if (!r152) goto label_0x185fb8;
    r153 = DYMsg(self->_snapshot, @selector(douyinID));
    r154 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"@%@");
    goto label_0x185fc0;

label_0x185f28: ;
    r155 = DYMsg(v0, @selector(douyinID));
    r156 = DYMsg(r155, @selector(length));
    if (!r156) goto label_0x185fa0;
    r157 = DYMsg(self->_snapshot, @selector(douyinID));
    r158 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号：%@ ❐");
    r159 = DYMsg(self->_douyinIDButton, @selector(setTitle:forState:), r158, 0);
    r160 = DYMsg(self->_douyinIDButton, @selector(setHidden:), 0);

label_0x185fa0: ;
    if (!r4) goto label_0x186050;
    r161 = DYMsg(0, @selector(centeredText));
    goto label_0x186060;

label_0x185fb8: ;
    r162 = DYMsg(r158, @selector(length));
    if (!r162) goto label_0x186000;
    r163 = DYMsg(@"", @selector(length));
    if (!r163) goto label_0x18600c;
    r164 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x186010;

label_0x186000: ;
    goto label_0x186028;

label_0x18600c: ;
    if (!r163) goto label_0x186020;

label_0x186020: ;

label_0x186028: ;
    r165 = DYMsg(self->_douyinIDButton, @selector(setTitle:forState:), r158, 0);
    r166 = DYMsg(r158, @selector(length));
    r167 = DYMsg(self->_douyinIDButton, @selector(setHidden:), (r166 == 0));
    if (r4) goto label_0x185fa4;

label_0x186050: ;

label_0x186060: ;
    r168 = DYMsg(self->_snapshot, @selector(signature));
    r169 = DYMsg(self->_snapshot, @selector(signatureLinks));
    r170 = DYMsg(r168, @selector(length));
    if (!r170) goto label_0x1861a4;
    r171 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r172 = DYMsg(r171, @selector(setAlignment:), (self->_detailStyle == 1));
    r173 = DYMsg(r171, @selector(setLineSpacing:), (self->_detailStyle == 1));
    r174 = DYMsg(r171, @selector(setLineBreakMode:), 0);
    r175 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, v3);
    r176 = hook_or_fn_0x18a860(self[v8], 0);
    r177 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xd0), 3);
    r178 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r168, r177);
    if (!(self[v8] & 1)) goto label_0x1861c8;
    goto label_0x1861dc;

label_0x1861a4: ;
    r179 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:), @"");
    goto label_0x18627c;

label_0x1861c8: ;

label_0x1861dc: ;
    r180 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r181 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r182 = DYMsg(r169, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0x110);
    r183 = DYMsg(self->_bioView, @selector(setAttributedText:), r179);
    r184 = DYMsg(self->_snapshot, @selector(signatureLinks));
    r185 = DYMsg(r184, @selector(count));
    r186 = DYMsg(self->_bioView, @selector(setUserInteractionEnabled:), (r185 != 0));
    r187 = DYMsg(self->_snapshot, @selector(signature));
    r188 = DYMsg(r187, @selector(length));
    r189 = DYMsg(self->_bioView, @selector(setHidden:), (r188 == 0));
    if (!(self[0x87e000] & 1)) goto label_0x186328;
    r190 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (r188 == 0), v3, v4, v5);
    goto label_0x186340;

label_0x186328: ;
    r191 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r192 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r193 = DYMsg(self->_tagLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1d0, 16);
    if (!r193) goto label_0x186404;

label_0x1863a4: ;
    if ((*DYVal(v8)) == 0) goto label_0x1863b4;
    r194 = DYCallSDK(objc_enumerationMutation, self->_tagLabels);

label_0x1863b4: ;
    r195 = DYMsg(v8[0], @selector(setBackgroundColor:), r191);
    r196 = DYMsg(v8[0], @selector(setTextColor:), r191);
    r197 = DYMsg(r192, @selector(CGColor));
    r198 = DYMsg(v8[0], @selector(layer));
    r199 = DYMsg(r198, @selector(setBorderColor:), r197);
    if ((0 + 1) < r193) goto label_0x1863a8;
    r200 = DYMsg(self->_tagLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x1d0, 16);
    if (r200) goto label_0x1863a4;
    r201 = DYMsg(self->_tagLabels, @selector(count));
    if (!r201) goto label_0x18642c;
    goto label_0x186430;

label_0x18642c: ;

label_0x186430: ;
    r202 = DYMsg(self->_tagsContainerView, @selector(setHidden:), v2);
    r203 = DYMsg(self->_statsInnerStrip, @selector(setBackgroundColor:), r191);
    r204 = DYMsg(r192, @selector(CGColor));
    r205 = DYMsg(self->_statsInnerStrip, @selector(layer));
    r206 = DYMsg(r205, @selector(setBorderColor:), r204);
    if (!(self->_tagsContainerView & 1)) goto label_0x186490;
    goto label_0x1864bc;
    r207 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r204, v3, v4, v5);

label_0x1864bc: ;
    r208 = DYMsg(self->_statsGlassBar, @selector(setReadabilityFillColor:), r207);
    r209 = DYMsg(self->_messageGlass, @selector(setReadabilityFillColor:), r207);
    r210 = DYMsg(self->_auxGlass, @selector(setReadabilityFillColor:), r207);
    r211 = DYMsg(self->_extensionGlass, @selector(setReadabilityFillColor:), r207);
    if (!(self->_auxGlass & 1)) goto label_0x186508;
    goto label_0x186530;
    r212 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r207, v3, v4, v5);

label_0x186530: ;
    r213 = DYMsg(self->_cinemaActionDock, @selector(setReadabilityFillColor:), r212);
    if ((self->_auxGlass & 1)) goto label_0x186554;

label_0x186554: ;

label_0x1865ac: ;
    if (0 == 3) goto label_0x1866b0;
    r214 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r215 = DYMsg(r214, @selector(setTextColor:), r1);
    r216 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r1, v3);
    r217 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r218 = DYMsg(r217, @selector(setFont:), r216);
    if ((self[@selector(iconOnlyMode)] & 1)) goto label_0x186634;
    r219 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r216, v3);

label_0x186634: ;
    r220 = DYMsg(self->_statTitleLabels, @selector(objectAtIndexedSubscript:), 0);
    r221 = DYMsg(r220, @selector(setTextColor:), r219);
    if ((self[@selector(iconOnlyMode)] & 1)) goto label_0x186668;
    r222 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r219, v3);
    r223 = DYMsg(self->_statTitleLabels, @selector(objectAtIndexedSubscript:), 0);
    r224 = DYMsg(r223, @selector(setFont:), r222);
    goto label_0x1865ac;
    r225 = DYMsg(self->_statDividers, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (!r225) goto label_0x186780;

label_0x1866f8: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x186708;
    r226 = DYCallSDK(objc_enumerationMutation, self->_statDividers);

label_0x186708: ;
    r227 = DYMsg(v8[0], @selector(setHidden:), (self->_detailStyle == 3));
    if (v8[v9] != 1) goto label_0x18674c;
    r228 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), (self->_detailStyle == 3), v3, v4, v5);
    goto label_0x18675c;
    r229 = DYMsg(r228, @selector(colorWithWhite:alpha:), (self->_detailStyle == 3), v3);
    r230 = DYMsg(v8[0], @selector(setBackgroundColor:), r229);
    if ((0 + 1) < r225) goto label_0x1866fc;
    r231 = DYMsg(self->_statDividers, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x150, 16);
    if (r231) goto label_0x1866f8;
    r232 = DYMsg(self->_snapshot, @selector(followStatus));
    if (r232 != 1) goto label_0x1867a4;
    goto label_0x1867c8;
    r233 = DYMsg(self->_snapshot, @selector(followStatus));
    if (r233 != 2) goto label_0x1867bc;
    goto label_0x1867c8;
    r234 = DYMsg(self->_snapshot, @selector(followStatus));

label_0x1867c8: ;
    r235 = DYMsg(self->_snapshot, @selector(followButtonTitle));
    r236 = DYMsg(r235, @selector(length));
    if (!r236) goto label_0x186830;
    if (((r234 == 4) & 1)) goto label_0x1868a8;
    r237 = DYMsg(r235, @selector(containsString:), @"＋");
    if ((r237 & 1)) goto label_0x1868a8;
    r238 = DYMsg(r235, @selector(containsString:), @"+");
    if ((r238 & 1)) goto label_0x1868a8;
    r239 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"＋ %@");
    goto label_0x1868a8;
    r240 = DYMsg(self->_snapshot, @selector(followStatus));
    if (r240 != 2) goto label_0x18684c;
    goto label_0x1868a8;
    r241 = DYMsg(self->_snapshot, @selector(followStatus));
    if (r241 != 1) goto label_0x186868;
    goto label_0x1868a8;
    r242 = DYMsg(self->_snapshot, @selector(followStatus));
    if (r242 != 4) goto label_0x186884;
    goto label_0x1868a8;

label_0x186884: ;
    r243 = DYMsg(self->_snapshot, @selector(followerStatus));

label_0x1868a8: ;
    r244 = DYMsg(self->_followButton, @selector(setTitle:forState:), ((r243 == 1) ? DYVal(@"＋ 回关" ) : DYVal(@"＋ 关注")), 0);
    if (!(r234 == 4)) goto label_0x186904;
    r245 = DYMsg(self->_followGlass, @selector(setReadabilityFillColor:), r207);
    r246 = DYMsg(self->_followGlass, @selector(setGlassTintColor:), 0);
    r247 = DYMsg(self->_followGlass, @selector(setTintAlpha:), 0);
    r248 = DYMsg(self->_followButton, @selector(setTitleColor:forState:), r1, 0);
    goto label_0x1869bc;

label_0x186904: ;
    r249 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r250 = DYMsg(self->_followGlass, @selector(setReadabilityFillColor:), r249);
    r251 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r249, v3, v4, v5);
    r252 = DYMsg(self->_followGlass, @selector(setGlassTintColor:), r251);
    r253 = DYMsg(self->_followGlass, @selector(setTintAlpha:), r251);
    r254 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r255 = DYMsg(self->_followButton, @selector(setTitleColor:forState:), r254, 0);

label_0x1869bc: ;
    r256 = DYMsg(self->_followGlass, @selector(refreshGlassAppearance));
    r257 = DYMsg(self->_snapshot, @selector(canShowMessageButton));
    r258 = DYMsg(self[r254], @selector(setHidden:), v2);
    r259 = DYMsg(self->_messageButton, @selector(setTintColor:), r1);
    r260 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), r1, v3);
    if (self->_detailStyle != 2) goto label_0x186a48;
    r261 = DYMsg(self->_snapshot, @selector(canShowUrgeButton));
    if (!r261) goto label_0x186a48;
    r262 = DYMsg(self[self->_followButton], @selector(setHidden:), 0);
    goto label_0x186a6c;

label_0x186a48: ;
    r263 = DYMsg(self->_snapshot, @selector(canShowRecommendButton));
    if (!r263) goto label_0x186a8c;
    r264 = DYMsg(self[self->_auxButton], @selector(setHidden:), 0);

label_0x186a6c: ;
    r265 = DYMsg(v0, @selector(systemImageNamed:withConfiguration:), v2, r260);
    r266 = DYMsg(self->_auxButton, @selector(setImage:forState:), r265, 0);
    goto label_0x186a9c;

label_0x186a8c: ;
    r267 = DYMsg(v0, @selector(setHidden:), 1);

label_0x186a9c: ;
    r268 = DYMsg(self->_auxButton, @selector(setTintColor:), r1);
    r269 = DYMsg(self->_snapshot, @selector(extensionItems));
    r270 = DYMsg(r269, @selector(count));
    r271 = DYMsg(self->_extensionGlass, @selector(setHidden:), (r270 == 0));
    if (!r270) goto label_0x186ba4;
    r272 = DYMsg(self->_snapshot, @selector(extensionItems));
    r273 = DYMsg(r272, @selector(firstObject));
    r274 = DYMsg(r273, @selector(iconSymbol));
    r275 = DYMsg(r274, @selector(length));
    if (!r275) goto label_0x186b50;
    r276 = DYMsg(self->_snapshot, @selector(extensionItems));
    r277 = DYMsg(r276, @selector(firstObject));
    r278 = DYMsg(r277, @selector(iconSymbol));
    goto label_0x186b58;

label_0x186b50: ;
    r279 = DYMsg(r265[0xce8], @selector(systemImageNamed:withConfiguration:), @"bag", r260);
    r280 = DYMsg(self->_extensionButton, @selector(setImage:forState:), r279, 0);
    r281 = DYMsg(self->_extensionButton, @selector(setTintColor:), r1);

label_0x186ba4: ;
    r282 = DYMsg(self->_inlineUrgeButton, @selector(setTintColor:), r1);
    r283 = DYMsg(self->_inlineUrgeButton, @selector(setTitleColor:forState:), r1, 0);
    r284 = hook_or_fn_0x13ee10(self, 5, r1, 0);
    if (((r234 == 4) & 1)) goto label_0x186bf4;
    r285 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r286 = DYMsg(self->_followButton, @selector(setTitleColor:forState:), r285, 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x186c30;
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
    r1 = DYMsg(self->_tagLabels, @selector(count));
    if (d8 == 40) goto label_0x187028;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(self->_tagLabels, @selector(count));
    if (0 >= r5) goto label_0x186e24;
    r6 = DYMsg(self->_tagLabels, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(r6, @selector(text));
    r8 = DYMsg(r6, @selector(font));
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa8), (v29 - 0xb0), 1);
    r10 = DYMsg(r7, @selector(sizeWithAttributes:), r9);
    r11 = DYMsg(r4, @selector(count));
    if (!r11) goto label_0x186dd4;
    if (((0.0 + 6) + d10) <= d8) goto label_0x186dd4;
    r12 = DYMsg(r2, @selector(addObject:), r4);
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), ((0.0 + 6) + d10));
    r14 = DYMsg(r3, @selector(addObject:), r13);
    r15 = DYMsg(r2, @selector(count));
    if (r15 > 1) goto label_0x186e20;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYMsg(r16, @selector(count));
    r18 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), r13);
    r19 = DYMsg(r16, @selector(addObject:), r18);
    goto label_0x186cd4;
    r20 = DYMsg(r16, @selector(count));
    if (!r20) goto label_0x186e64;
    r21 = DYMsg(r2, @selector(count));
    if (r21 > 1) goto label_0x186e64;
    r22 = DYMsg(r2, @selector(addObject:), r16);
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (0.0 + 6));
    r24 = DYMsg(r3, @selector(addObject:), r23);

label_0x186e64: ;
    r25 = DYMsg(r2, @selector(count));
    if (0 >= r25) goto label_0x186fb8;
    r26 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r27 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r28 = DYMsg(r27, @selector(floatValue));
    r29 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r29) goto label_0x186fa0;

label_0x186f08: ;
    if ((*DYVal(v8)) == DYVal(layoutTagsInWidth)) goto label_0x186f18;
    r30 = DYCallSDK(objc_enumerationMutation, r26);

label_0x186f18: ;
    r31 = DYMsg(v8[0], @selector(CGRectValue));
    if ((centered & 1)) goto label_0x186f84;
    r32 = DYMsg(self->_tagLabels, @selector(count));
    if (0 >= r32) goto label_0x186f84;
    r33 = DYMsg(self->_tagLabels, @selector(objectAtIndexedSubscript:), 0);
    r34 = DYMsg(r33, @selector(setHidden:), 0);
    r35 = DYMsg(r33, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r36 = DYMsg(r33, @selector(layer));
    r37 = DYMsg(r36, @selector(setCornerRadius:), 10.5);

label_0x186f84: ;
    if ((0 + 1) < r29) goto label_0x186f0c;
    r38 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r38) goto label_0x186f08;
    goto label_0x186e78;

label_0x186fb8: ;
    if (!(centered & 1)) goto label_0x186fe8;
    r39 = DYMsg(r2, @selector(count));
    if (!r39) goto label_0x187018;
    r40 = DYMsg(r2, @selector(count));
    r41 = DYMsg(r2, @selector(count));
    goto label_0x18701c;
    r42 = DYMsg(self->_tagLabels, @selector(count));
    if ((0 + 1) >= r42) goto label_0x186fbc;
    r43 = DYMsg(self->_tagLabels, @selector(objectAtIndexedSubscript:), (0 + 1));
    r44 = DYMsg(r43, @selector(setHidden:), 1);
    goto label_0x186fe8;

label_0x187018: ;
    if (stack_chk_guard != v8) goto label_0x187048;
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
    r1 = DYMsg(self, @selector(usesExtendedSyncedLayout));
    if (!r1) goto label_0x187090;
    r2 = DYMsg(self, @selector(layoutSyncedExtendedForWidth:navBottom:applyFrames:), 0, safeAreaTop, v4);
    goto label_0x18722c;
    if (self->_detailStyle == 3) goto label_0x187128;
    if (self->_detailStyle != 2) goto label_0x187184;
    r3 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 0, 1, v4);
    r4 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);
    ftmp5 = (((safeAreaTop + 44) + 24) + ((((((d10 + 0.0) + 12) + 48) + 12) + 38) + 14));
    goto label_0x18717c;
    r6 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);

label_0x18717c: ;
    goto label_0x18722c;
    r7 = DYMsg(self->_snapshot, @selector(douyinID));
    r8 = DYMsg(r7, @selector(length));
    r9 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);
    r10 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 1, 1, v4);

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
    r1 = DYMsg(self->_avatarControl, @selector(setFrame:), CGRectMake(layoutAvatarInFrame, d1, d2, d3));
    r2 = DYMsg(self->_snapshot, @selector(hasStory));
    r3 = DYMsg(self->_avatarControl, @selector(bounds));
    r4 = DYCallSDK(CGRectInset, r3, v30, layoutAvatarInFrame);
    r5 = DYMsg(self->_avatarImageView, @selector(setFrame:), CGRectMake(0.0, 4, d2, d3));
    r6 = DYMsg(self->_avatarImageView, @selector(bounds));
    r7 = DYMsg(self->_avatarImageView, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), 0.5);
    r9 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r10 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r11 = DYMsg(self->_avatarControl, @selector(bounds));
    r12 = DYMsg(self->_storyRingLayer, @selector(setFrame:), CGRectMake(0.5, 4, d2, d3));
    r13 = DYMsg(self->_avatarControl, @selector(bounds));
    r14 = DYMsg(self->_storyRingMask, @selector(setFrame:), CGRectMake(0.5, 4, d2, d3));
    r15 = DYMsg(self->_avatarControl, @selector(bounds));
    r16 = DYCallSDK(CGRectInset, r15, v30, 1);
    r17 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r18 = DYMsg(r17, @selector(CGPath));
    r19 = DYMsg(self->_storyRingMask, @selector(setPath:), r18);
    DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;
}

// [0x187330..0x187498]
- (void)layoutActionButtonsInRect:(CGRect)layoutActionButtonsInRect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d1 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYCallSDK(CGRectGetMaxX, self, v30, layoutActionButtonsInRect);
    r2 = DYMsg(self->_extensionGlass, @selector(isHidden));
    if ((r2 & 1)) goto label_0x1873a4;
    r3 = DYMsg(self->_extensionGlass, @selector(setFrame:), CGRectMake((d12 - d8), d1, d2, d3));
    r4 = DYMsg(self->_extensionGlass, @selector(setCornerRadius:), (d8 * 0.5));
    r5 = DYMsg(self->_extensionButton, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r6 = DYMsg(self->_extensionGlass, @selector(frame));
    r7 = DYCallSDK(CGRectGetMinX, r6, v30, layoutActionButtonsInRect);

label_0x1873a4: ;
    r8 = DYMsg(self->_auxGlass, @selector(isHidden));
    if ((r8 & 1)) goto label_0x1873f0;
    r9 = DYMsg(self->_auxGlass, @selector(setFrame:), CGRectMake((d12 - d8), d1, d2, d3));
    r10 = DYMsg(self->_auxGlass, @selector(setCornerRadius:), (d8 * 0.5));
    r11 = DYMsg(self->_auxButton, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r12 = DYMsg(self->_auxGlass, @selector(frame));
    r13 = DYCallSDK(CGRectGetMinX, r12);

label_0x1873f0: ;
    r14 = DYMsg(self->_messageGlass, @selector(isHidden));
    if (!r14) goto label_0x18740c;
    goto label_0x18744c;

label_0x18740c: ;
    r15 = DYMsg(self->_messageGlass, @selector(setFrame:), CGRectMake((d12 - d8), d1, d2, d3));
    r16 = DYMsg(self->_messageGlass, @selector(setCornerRadius:), 0.5);
    r17 = DYMsg(self->_messageButton, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r18 = DYMsg(self->_messageGlass, @selector(frame));
    r19 = DYCallSDK(CGRectGetMinX, r18);

label_0x18744c: ;
    r20 = DYMsg(self->_followGlass, @selector(setFrame:), CGRectMake((d12 - d10), 96, d2, d3));
    r21 = DYMsg(self->_followGlass, @selector(setCornerRadius:), (d12 - d10));
    DYMsg(self->_followButton, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    return;
}

// [0x187498..0x18761c]
- (void)layoutThreeColumnStatsInRect:(CGRect)layoutThreeColumnStatsInRect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;

label_0x187514: ;
    if (0 == 3) goto label_0x187614;
    r1 = DYMsg(self->_statControls, @selector(objectAtIndexedSubscript:), 0);
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(r3, @selector(setFrame:), CGRectMake(2, d1, d2, 20));
    r5 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(frame));
    r7 = DYCallSDK(CGRectGetMaxY, r6, 0);
    r8 = DYMsg(self->_statTitleLabels, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(2, 1, d2, 14));
    if (0 != 2) goto label_0x1875d0;
    goto label_0x18760c;

label_0x1875d0: ;
    r10 = DYMsg(self->_statDividers, @selector(objectAtIndexedSubscript:), 3);
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(d0, d1, 0.75, d3));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 > 40) goto label_0x187d5c;
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x18769c;
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(r4, @selector(safeAreaInsets));
    goto label_0x1876a4;
    r6 = DYMsg(self, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(usesExtendedSyncedLayout));
    if (!r7) goto label_0x1876e4;
    r8 = DYMsg(self, @selector(layoutSyncedExtendedForWidth:navBottom:applyFrames:), 1, v3, v4);
    goto label_0x187d5c;
    if (self->_detailStyle == 3) goto label_0x187780;
    if (self->_detailStyle != 2) goto label_0x187ae8;
    r9 = DYMsg(self, @selector(layoutAvatarInFrame:), 1);
    r10 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(1, (((d11 + 24) + 14) + 1), 62, 22));
    r11 = DYMsg(self->_nicknameLabel, @selector(frame));
    r12 = DYCallSDK(CGRectGetMaxY, r11, @selector(layoutSubviews), 1);
    r13 = DYMsg(self->_douyinIDButton, @selector(isHidden));
    if (!(r13 & 1)) goto label_0x187c58;
    goto label_0x187c78;
    r14 = DYMsg(self, @selector(layoutAvatarInFrame:), 1);
    r15 = DYMsg(self->_inlineUrgeGlass, @selector(isHidden));
    r16 = DYMsg(self->_inlineUrgeGlass, @selector(isHidden));
    if ((r16 & 1)) goto label_0x1877f8;
    r17 = DYMsg(self->_inlineUrgeGlass, @selector(setFrame:), CGRectMake(((102 + -16) - (d11 + 24)), ((((((d12 + -28) + -28) + -62) + -12) + 96) + 13), 54, 28));
    r18 = DYMsg(self->_inlineUrgeButton, @selector(setFrame:), CGRectMake(0.0, 0.0, 54, 28));

label_0x1877f8: ;
    r19 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d11 + -81) - (d9 + 8)), (d8 + 2), d2, 31));
    r20 = DYMsg(self->_douyinIDButton, @selector(isHidden));
    if ((r20 & 1)) goto label_0x187868;
    r21 = DYMsg(self->_nicknameLabel, @selector(frame));
    r22 = DYCallSDK(CGRectGetMaxY, r21);
    r23 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(((d11 + -81) - (d9 + 8)), (((d11 + -81) - (d9 + 8)) + 2), d2, 18));
    r24 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r24 & 1)) goto label_0x1878ac;
    r25 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);
    r26 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(16, (((d11 + -81) - (d9 + 8)) + 2), d2, 18));

label_0x1878ac: ;

label_0x1878dc: ;
    if (0 == 3) goto label_0x187a9c;
    r27 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r28 = DYMsg(r27, @selector(text));
    r29 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r30 = DYMsg(r29, @selector(font));
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x38, 1);
    r32 = DYMsg(r28, @selector(sizeWithAttributes:), r31);
    r33 = DYMsg(self->_statTitleLabels, @selector(objectAtIndexedSubscript:), 0);
    r34 = DYMsg(r33, @selector(text));
    r35 = DYMsg(self->_statTitleLabels, @selector(objectAtIndexedSubscript:), 0);
    r36 = DYMsg(r35, @selector(font));
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x28, 1);
    r38 = DYMsg(r34, @selector(sizeWithAttributes:), r37);
    r39 = DYMsg(self->_statControls, @selector(objectAtIndexedSubscript:), 0);
    r40 = DYMsg(r39, @selector(setFrame:), CGRectMake(4, d1, d2, 24));
    r41 = DYMsg(self->_statNumLabels, @selector(objectAtIndexedSubscript:), 0);
    r42 = DYMsg(r41, @selector(setFrame:), CGRectMake(0.0, 2, d2, 20));
    r43 = DYMsg(self->_statTitleLabels, @selector(objectAtIndexedSubscript:), 0);
    r44 = DYMsg(r43, @selector(setFrame:), CGRectMake(0.0, 4, d2, 17));
    goto label_0x1878dc;

label_0x187a9c: ;
    r45 = DYMsg(self->_cinemaActionDock, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r46 = DYCallSDK(CGRectInset, r45);
    goto label_0x187c50;
    r47 = DYMsg(self, @selector(layoutAvatarInFrame:), v2);
    r48 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(18, 0.5, 80, 25));
    r49 = DYMsg(self->_douyinIDButton, @selector(isHidden));
    if ((r49 & 1)) goto label_0x187b6c;
    r50 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(18, 0.5, 80, 17));
    r51 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r51 & 1)) goto label_0x187ba0;
    r52 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);
    r53 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(18, 0.5, 80, 17));
    ftmp54 = (((((((d11 + 12) + 90) + 25) + 3) + 17) + 8) + ((((d11 + 12) + 90) + 25) + 3));

label_0x187ba0: ;
    r55 = DYMsg(self->_tagsContainerView, @selector(isHidden));
    if ((r55 & 1)) goto label_0x187be4;
    r56 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 1, 0, v4);
    if (d0 <= 0.0) goto label_0x187be4;
    r57 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(18, d1, d2, d3));

label_0x187be4: ;
    r58 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r59 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r60 = DYMsg(self->_statsOrbitalGlowView, @selector(setCornerRadius:), 22);
    r61 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    r62 = DYCallSDK(CGRectGetMaxY, r61);

label_0x187c50: ;
    r63 = DYMsg(v0, @selector(layoutActionButtonsInRect:), v2);
    goto label_0x187d5c;

label_0x187c58: ;
    r64 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(d0, d1, d2, 16));
    r65 = DYMsg(self->_statsOrbitalGlowView, @selector(frame));
    r66 = DYCallSDK(CGRectGetMaxY, r65);
    r67 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 0, 0, v4);
    r68 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(d0, 5, d2, 16));
    r69 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r69 & 1)) goto label_0x187ce8;
    r70 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);
    r71 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, ((d0 + 5) + d14), d2, 16));

label_0x187ce8: ;
    r72 = DYMsg(self->_statsInnerStrip, @selector(setFrame:), CGRectMake(28, d1, d2, d3));
    r73 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    r74 = DYCallSDK(CGRectGetMaxY, r73);
    r75 = DYMsg(self, @selector(layoutActionButtonsInRect:), v2);
    r76 = DYMsg(self->_bentoCard, @selector(setFrame:), CGRectMake(14, d1, d2, (((28 + 12) + 52) - d9)));
    if (stack_chk_guard != stack_chk_guard) goto label_0x187d6c;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailHeaderView")), @selector(hitTest:withEvent:), hitTest, withEvent);
    if (r1 == self) goto label_0x187ee8;
    if (r1 == self->_bentoCard) goto label_0x187ee8;
    r2 = DYMsg(self->_bentoCard, @selector(contentView));
    if (r1 == r2) goto label_0x187ee4;
    r3 = DYMsg(self->_bentoCard, @selector(blurView));
    if (r1 == r3) goto label_0x187ee0;
    if (r1 == self->_statsGlassBar) goto label_0x187ee0;
    r4 = DYMsg(self->_statsGlassBar, @selector(contentView));
    if (r1 == r4) goto label_0x187edc;
    r5 = DYMsg(self->_statsGlassBar, @selector(blurView));
    if (r1 == r5) goto label_0x187ed8;
    if (r1 == self->_statsInnerStrip) goto label_0x187ed8;
    if (r1 == self->_cinemaActionDock) goto label_0x187ed8;
    r6 = DYMsg(self->_cinemaActionDock, @selector(contentView));
    if (r1 == r6) goto label_0x187ed4;
    r7 = DYMsg(self->_cinemaActionDock, @selector(blurView));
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
    r1 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_syncedProfileMode);
    r2 = DYMsg(r1, @selector(topStamp));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(self->_douyinIDButton, @selector(isHidden));
    r5 = DYMsg(self->_bioView, @selector(isHidden));
    if ((self->_syncedProfileMode - 8) > 9) goto label_0x1885dc;
    return ((0x187fc0 + (DYVal(0x5c226e)[(self->_syncedProfileMode - 8)] << 2)))(r5, v30, self->_syncedProfileMode, navBottom);
    if ((r5 & 1)) goto label_0x188014;
    r6 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), self->_syncedProfileMode);

label_0x188014: ;
    r7 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 1, r5, v4);
    ftmp8 = (((((((19 + ((15 + ((d8 + d9) + 10)) + 26)) + d3) + 8) + 12) + 52) + 10) + 40);
    if ((r5 & 1)) goto label_0x1892e4;
    if (self->_syncedProfileMode != 13) goto label_0x188aa8;
    r9 = DYMsg(self->_syncVinylDisc, @selector(setFrame:), CGRectMake(((d10 + -114) * 0.5), 0.5, 114, (d12 + 8)));
    r10 = DYMsg(self->_syncVinylDisc, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerRadius:), 57);
    r12 = DYMsg(self->_syncVinylCenter, @selector(setFrame:), CGRectMake(57, 0.5, 114, (d12 + 8)));
    goto label_0x188b14;
    if ((r10 & 1)) goto label_0x188134;
    r13 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 1);

label_0x188134: ;
    r14 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 0, r10, v4);
    ftmp15 = (((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10) + 40);
    if ((r10 & 1)) goto label_0x1892e4;
    r16 = DYMsg(self->_bentoCard, @selector(setFrame:), CGRectMake(14, ftmp15, ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), ((((d14 + 10) + 74) + (d13 + 8)) + 14)));
    r17 = DYMsg(self->_syncAuroraHalo, @selector(setTransform:), (v29 - 0xd0));
    r18 = DYMsg(self->_syncAuroraHalo, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], -4, ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), ((((d14 + 10) + 74) + (d13 + 8)) + 14)));
    r19 = DYMsg(self->_syncAuroraHalo, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerRadius:), 22);
    r21 = DYMsg(self->_syncAuroraHalo, @selector(bounds));
    r22 = DYMsg(self->_syncAuroraGrad, @selector(setFrame:), CGRectMake(22, -4, ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), ((((d14 + 10) + 74) + (d13 + 8)) + 14)));
    r23 = DYCallSDK(CGAffineTransformMakeRotation, r22, (v29 - 0xd0), r10);
    r24 = DYMsg(self->_syncAuroraHalo, @selector(setTransform:), (v29 - 0xd0));
    r25 = DYCallSDK(CGRectInset, r24, (v29 - 0xd0), r10);
    r26 = DYMsg(self, @selector(layoutAvatarInFrame:), (v29 - 0xd0));
    r27 = DYMsg(self->_avatarImageView, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerRadius:), 18);
    r29 = DYCallSDK(CGAffineTransformMakeRotation, r27, (v29 - 0xd0), r10);
    r30 = DYMsg(self->_avatarControl, @selector(setTransform:), (v29 - 0xd0));
    r31 = DYMsg(self->_syncStampLabel, @selector(setTextAlignment:), 0);
    r32 = DYMsg(self->_syncStampLabel, @selector(setFrame:), CGRectMake(28, (d15 + 14), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 13));
    r33 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(28, (d15 + 30), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 25));
    if ((r4 & 1)) goto label_0x188310;
    r34 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(28, (d15 + 56), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 16));
    if (d14 <= 0.0) goto label_0x18833c;
    r35 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, ((d15 + 76) + 6), ((((d15 + ((((d14 + 10) + 74) + (d13 + 8)) + 14)) + 10) + 52) + 10), 16));

label_0x18833c: ;
    if (d13 <= 0.0) goto label_0x188360;
    r36 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(28, (d8 + 8), d2, d3));
    r37 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake(14, (d8 + 8), d2, d3));
    r38 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(14, (d8 + 8), d2, d3));
    r39 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    goto label_0x1892d8;
    if ((0 & 1)) goto label_0x1883bc;
    r40 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x1883bc: ;
    r41 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 1, 0, v4);
    ftmp42 = (((d13 + 66) + 12) + (((((((d11 + 10) + 14) + d3) + 52) + 10) + 40) + 14));
    if ((0 & 1)) goto label_0x1892e4;
    r43 = DYMsg(self->_syncDarkIsland, @selector(setFrame:), CGRectMake(14, ftmp42, 40, 66));
    r44 = DYMsg(self->_syncDarkIsland, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerRadius:), 33);
    r46 = DYMsg(self, @selector(layoutAvatarInFrame:), 1);
    r47 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r48 = hook_or_fn_0x13eb58(r47, 5, 1, 0);
    r49 = DYMsg(self->_nicknameLabel, @selector(setTextColor:), r48);
    r50 = DYMsg(self->_nicknameLabel, @selector(setTextAlignment:), 0);
    r51 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(-84, (d9 + 21), 50, 24));
    if ((0x87e810 & 1)) goto label_0x18852c;
    r52 = DYMsg(self->_douyinIDButton, @selector(setContentHorizontalAlignment:), 1);
    r53 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(38, (d9 + 38), 50, 15));

label_0x18852c: ;
    r54 = DYMsg(self[v12[0x7e4]], @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    if (d11 <= 0.0) goto label_0x188568;
    r55 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, d1, d2, d3));

label_0x188568: ;
    if (d8 <= 0.0) goto label_0x188588;
    r56 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(28, d1, d2, d3));

label_0x188588: ;
    r57 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake(24, d1, d2, d3));
    r58 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(24, d1, d2, d3));
    r59 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    r60 = DYCallSDK(CGRectGetMaxY, r59);
    goto label_0x188c2c;

label_0x1885dc: ;
    r61 = DYMsg(r1, @selector(centeredText));
    if (!r61) goto label_0x188c34;
    r62 = DYMsg(r1, @selector(avatarSize));
    if ((r47 & 1)) goto label_0x18861c;
    r63 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x18861c: ;
    r64 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 1, r47, v4);
    r65 = DYMsg(r1, @selector(showBackDeck));
    ftmp66 = (((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 12) + ((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 14));
    if ((r47 & 1)) goto label_0x1892e4;
    r67 = DYMsg(r1, @selector(showBackDeck));
    if (!r67) goto label_0x188744;
    r68 = DYMsg(self->_syncBackDeck2, @selector(setFrame:), CGRectMake(30, ((((ftmp66 + 10) + 52) + 10) + 40), (d9 + -32), (((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 14) + -8)));
    r69 = DYMsg(self->_syncBackDeck1, @selector(setFrame:), CGRectMake(22, ((((ftmp66 + 10) + 52) + 10) + 6), (d9 + -16), (((((20 + (((32 + d8) + 10) + 25)) + d5) + (d11 + 8)) + 14) + -4)));

label_0x188744: ;
    r70 = DYMsg(self->_bentoCard, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    if (!r48) goto label_0x188794;
    r71 = DYMsg(self->_syncStampLabel, @selector(setTextAlignment:), 1);
    r72 = DYMsg(self->_syncStampLabel, @selector(setFrame:), CGRectMake(28, d1, d2, 15));

label_0x188794: ;
    r73 = DYMsg(self, @selector(layoutAvatarInFrame:), v2);
    r74 = DYMsg(r1, @selector(avatarCornerRatio));
    if (((d10 - d8) * 0.5) <= 0.45) goto label_0x1887ec;
    r75 = DYMsg(r1, @selector(avatarCornerRatio));
    r76 = DYMsg(self->_avatarImageView, @selector(layer));
    r77 = DYMsg(r76, @selector(setCornerRadius:), ((d10 - d8) * 0.5));
    r78 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(28, 0.45, d2, 25));
    if ((0x87e810 & 1)) goto label_0x188834;
    r79 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(28, ((((d8 + 10) + d9) + 25) + 3), d2, 17));

label_0x188834: ;
    if (d11 <= 0.0) goto label_0x188854;
    r80 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, (d8 + 8), d2, d3));

label_0x188854: ;
    if (d3 <= 0.0) goto label_0x188870;
    r81 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(28, (d8 + 8), d2, d3));

label_0x188870: ;
    r82 = DYMsg(r1, @selector(showHairline));
    if (!r82) goto label_0x1888ac;
    r83 = DYMsg(self->_syncHairline, @selector(setFrame:), CGRectMake(32, (d14 + -5), (d9 + -36), 0.7));
    r84 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake(14, (d14 + -5), (d9 + -36), 0.7));
    r85 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(14, (d14 + -5), (d9 + -36), 0.7));
    r86 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    goto label_0x1892d8;
    if ((r76 & 1)) goto label_0x18891c;
    r87 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x18891c: ;
    r88 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 0, r76, v4);
    if ((r76 & 1)) goto label_0x1892e4;
    r89 = DYMsg(self, @selector(layoutAvatarInFrame:), 0);
    r90 = DYMsg(self->_avatarImageView, @selector(layer));
    r91 = DYMsg(r90, @selector(setCornerRadius:), 15);
    r92 = DYMsg(self->_syncStampLabel, @selector(setTextAlignment:), 0);
    r93 = DYMsg(self->_syncStampLabel, @selector(setFrame:), CGRectMake(16, (((d11 + -58) + -10) + -2), 58, 13));
    r94 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(16, (((d11 + -58) + -10) + 13), 58, 28));
    if ((0x87e810 & 1)) goto label_0x188a2c;
    r95 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(16, (((d11 + -58) + -10) + 42), 58, 16));

label_0x188a2c: ;
    r96 = DYMsg(self[v12[0x7e4]], @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    if (d12 <= 0.0) goto label_0x189260;
    r97 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, d1, d2, d3));
    goto label_0x189264;
    if (!0) goto label_0x189000;
    goto label_0x189018;

label_0x188aa8: ;
    r98 = DYMsg(self->_syncAuroraHalo, @selector(setTransform:), (v29 - 0xd0));
    r99 = DYMsg(self->_syncAuroraHalo, @selector(setFrame:), CGRectMake(((d10 + -94) * 0.5), 0.5, 94, d3));
    r100 = DYMsg(self->_syncAuroraHalo, @selector(layer));
    r101 = DYMsg(r100, @selector(setCornerRadius:), 47);
    r102 = DYMsg(self->_syncAuroraHalo, @selector(bounds));
    r103 = DYMsg(self->_syncAuroraGrad, @selector(setFrame:), CGRectMake(47, 0.5, 94, d3));

label_0x188b14: ;
    r104 = DYMsg(self, @selector(layoutAvatarInFrame:), v2);
    if (v12 != 13) goto label_0x188b68;
    r105 = DYMsg(self->_syncStampLabel, @selector(setTextAlignment:), 1);
    r106 = DYMsg(self->_syncStampLabel, @selector(setFrame:), CGRectMake(14, d1, 0.5, 13));
    r107 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(26, d1, 0.5, 26));
    if ((0x87e810 & 1)) goto label_0x188ba4;
    r108 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(26, (((d14 + 15) + 26) + 2), 0.5, 17));

label_0x188ba4: ;
    if (d13 <= 0.0) goto label_0x188bc8;
    r109 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(26, (d8 + 8), d2, d3));

label_0x188bc8: ;
    if (d12 <= 0.0) goto label_0x188be8;
    r110 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(26, (d8 + 8), d2, d3));

label_0x188be8: ;
    r111 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r112 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r113 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    r114 = DYCallSDK(CGRectGetMaxY, r113);
    goto label_0x1892dc;

label_0x188c34: ;
    r115 = DYMsg(r1, @selector(showFilmHoles));
    r116 = DYMsg(r1, @selector(showFilmHoles));
    r117 = DYMsg(r1, @selector(showBarcode));
    r118 = DYMsg(r1, @selector(avatarSize));
    r119 = DYMsg(r1, @selector(showVinylDisc));
    r120 = DYMsg(r1, @selector(spineText));
    r121 = DYMsg(r120, @selector(length));
    r122 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 0, v3, v4);
    r123 = DYMsg(r1, @selector(showPolaroidMat));
    if ((0 & 1)) goto label_0x188d64;
    r124 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);
    r125 = DYMsg(r1, @selector(archetype));
    ftmp126 = (24 + (((12 + 22) + (((((19 + -28) + 14) + 24) + (0.0 + 12)) + 64)) + 14));
    if (!0) goto label_0x1892e4;
    r127 = DYMsg(self->_bentoCard, @selector(setFrame:), CGRectMake(14, (((52 + 10) + (ftmp126 + 10)) + 40), (ftmp126 + 10), (((12 + 22) + (((((19 + -28) + 14) + 24) + (0.0 + 12)) + 64)) + 14)));
    r128 = DYMsg(r1, @selector(cardTiltRad));
    if (14 <= 0.001) goto label_0x188e48;
    r129 = DYMsg(r1, @selector(cardTiltRad));
    r130 = DYCallSDK(CGAffineTransformMakeRotation, r129, 0);
    r131 = DYMsg(self->_bentoCard, @selector(setTransform:), (v29 - 0xd0));

label_0x188e48: ;
    r132 = DYMsg(r1, @selector(showFilmHoles));
    if (!r132) goto label_0x188e9c;
    r133 = DYMsg(self->_syncFilmTop, @selector(setFrame:), CGRectMake(28, (d13 + 6), d2, 6));
    r134 = DYMsg(self->_syncFilmBottom, @selector(setFrame:), CGRectMake(28, (d15 + -12), d2, 6));

label_0x188e9c: ;
    if (!0x87e8c0) goto label_0x188ed4;
    r135 = DYMsg(self->_syncStampLabel, @selector(setTextAlignment:), 0);
    r136 = DYMsg(self->_syncStampLabel, @selector(setFrame:), CGRectMake(28, d1, d2, 15));

label_0x188ed4: ;
    if (!r121) goto label_0x188f0c;
    r137 = DYMsg(self->_syncSpineLabel, @selector(setFrame:), CGRectMake((((d10 + 14) + -14) + -24), (d10 + 14), 24, 96));
    r138 = DYMsg(r1, @selector(avatarOnRight));
    r139 = DYMsg(r1, @selector(avatarOnRight));
    r140 = DYMsg(r1, @selector(showVinylDisc));
    if (!r140) goto label_0x188fd8;
    r141 = DYMsg(self[(*DYVal(v12))], @selector(setFrame:), CGRectMake((d10 + d14), (d11 + 3), 24, 96));
    r142 = DYMsg(self[(*DYVal(v12))], @selector(layer));
    r143 = DYMsg(r142, @selector(setCornerRadius:), (d10 + d14));
    r144 = DYMsg(self[v12[0x4]], @selector(setFrame:), CGRectMake((((d10 + -6) + -20) * 0.5), (d11 + 3), 20, 20));
    r145 = DYMsg(self[v12[0x4]], @selector(layer));
    r146 = DYMsg(r145, @selector(setCornerRadius:), 10);
    r147 = DYMsg(r1, @selector(showPolaroidMat));
    if (!r147) goto label_0x18930c;
    r148 = DYMsg(self->_syncPolaroidBack, @selector(isHidden));
    if (!r148) goto label_0x189368;
    goto label_0x1893a4;

label_0x189000: ;
    r149 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x189018: ;
    r150 = DYMsg(self, @selector(layoutTagsInWidth:centered:dryRun:), 0, 0, v4);
    if ((0 & 1)) goto label_0x1892e4;
    r151 = DYMsg(self->_syncGalleryPillar, @selector(setFrame:), CGRectMake(14, 10, ((d14 + d8) + 10), d3));
    r152 = DYMsg(self->_syncGalleryPillar, @selector(bounds));
    r153 = DYMsg(self->_syncGalleryGrad, @selector(setFrame:), CGRectMake(14, 10, ((d14 + d8) + 10), d3));
    r154 = DYMsg(self, @selector(layoutAvatarInFrame:), 0);
    r155 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r156 = hook_or_fn_0x13eb58(r155, 5, 0, 0);
    r157 = DYMsg(self->_nicknameLabel, @selector(setTextColor:), r156);
    r158 = DYMsg(self->_nicknameLabel, @selector(setTextAlignment:), 1);
    r159 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(22, (((d14 + 26) + 64) + 10), ((d14 + d8) + 10), 24));
    if ((0x87e810 & 1)) goto label_0x189198;
    r160 = DYMsg(self->_douyinIDButton, @selector(setContentHorizontalAlignment:), 0);
    r161 = DYMsg(self->_nicknameLabel, @selector(frame));
    r162 = DYCallSDK(CGRectGetMaxY, r161, 5, 0, 0);
    r163 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(22, (22 + 2), ((d14 + d8) + 10), 16));

label_0x189198: ;
    r164 = DYMsg(self[r120[0x7e4]], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((r125 & 1)) goto label_0x1891d8;
    r165 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake((d14 + 12), (d9 + 12), d2, d3));

label_0x1891d8: ;
    if (d15 <= 0.0) goto label_0x189204;
    r166 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake((d14 + 12), (((d9 + 12) + d13) + 6), 6, d3));

label_0x189204: ;
    r167 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake((d8 - d12), -10, d2, d3));
    r168 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake((d8 - d12), -10, d2, d3));
    r169 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    goto label_0x1892dc;

label_0x189260: ;

label_0x189264: ;
    if (d8 <= 0.0) goto label_0x189280;
    r170 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(28, d1, d2, d3));

label_0x189280: ;
    r171 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake(24, d1, d2, d3));
    r172 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(24, d1, d2, d3));
    r173 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), v2);
    r174 = DYCallSDK(CGRectGetMaxY, r173);

label_0x1892d8: ;

label_0x1892dc: ;
    r175 = DYMsg(v0, @selector(layoutActionButtonsInRect:), v2);

label_0x1892e4: ;
    return 12;

label_0x18930c: ;
    r176 = DYMsg(self, @selector(layoutAvatarInFrame:), v2);
    r177 = DYMsg(r1, @selector(avatarCornerRatio));
    if (d0 <= 0.45) goto label_0x189448;
    r178 = DYMsg(r1, @selector(avatarCornerRatio));
    r179 = DYMsg(self->_avatarImageView, @selector(layer));
    r180 = DYMsg(r179, @selector(setCornerRadius:), (d10 * d0));
    goto label_0x189448;

label_0x189368: ;
    r181 = DYMsg(self[r179], @selector(setTransform:), (v29 - 0xd0));
    r182 = DYMsg(self[r179], @selector(setFrame:), CGRectMake(22, d1, d2, d3));
    r183 = DYCallSDK(CGAffineTransformMakeRotation, r182, (v29 - 0xd0));
    r184 = DYMsg(self[r179], @selector(setTransform:), (v29 - 0xd0));

label_0x1893a4: ;
    r185 = DYMsg(self->_syncPolaroidMat, @selector(setTransform:), (v29 - 0xd0));
    r186 = DYMsg(self->_syncPolaroidMat, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, d3));
    r187 = DYMsg(r1, @selector(avatarTiltRad));
    r188 = DYCallSDK(CGAffineTransformMakeRotation, r187, (v29 - 0xd0));
    r189 = DYMsg(self->_syncPolaroidMat, @selector(setTransform:), (v29 - 0xd0));
    r190 = DYMsg(self, @selector(layoutAvatarInFrame:), (v29 - 0xd0));
    r191 = DYMsg(r1, @selector(avatarCornerRatio));
    r192 = DYMsg(self->_avatarImageView, @selector(layer));
    r193 = DYMsg(r192, @selector(setCornerRadius:), (d9 * (d14 + 5)));
    r194 = DYMsg(r1, @selector(avatarTiltRad));
    r195 = DYCallSDK(CGAffineTransformMakeRotation, r194, (v29 - 0xd0));
    r196 = DYMsg(self->_avatarControl, @selector(setTransform:), (v29 - 0xd0));

label_0x189448: ;
    r197 = DYMsg(self->_syncHudTop, @selector(isHidden));
    if ((r197 & 1)) goto label_0x189570;
    r198 = DYMsg(self->_syncHudTop, @selector(setFrame:), CGRectMake(18, (d10 + -14), (d11 + -8), 12));
    r199 = DYMsg(self->_syncHudRuler, @selector(setFrame:), CGRectMake(14, (d15 + 2), (d11 + -8), 12));
    r200 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r201 = DYMsg(r200, @selector(moveToPoint:), v2);
    r202 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r203 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r204 = DYMsg(r200, @selector(moveToPoint:), v2);
    r205 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r206 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r207 = DYMsg(r200, @selector(moveToPoint:), v2);
    r208 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r209 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r210 = DYMsg(r200, @selector(moveToPoint:), v2);
    r211 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r212 = DYMsg(r200, @selector(addLineToPoint:), v2);
    r213 = DYMsg(r200, @selector(CGPath));
    r214 = DYMsg(self->_syncLeicaBrackets, @selector(setPath:), r213);

label_0x189570: ;
    r215 = DYMsg(self->_syncSongSeal, @selector(isHidden));
    if ((r215 & 1)) goto label_0x1895a8;
    r216 = DYMsg(self->_syncSongSeal, @selector(setFrame:), CGRectMake((d1 + -22), (d2 + 72), 20, 20));

label_0x1895a8: ;
    r217 = DYMsg(self->_syncBadgePill, @selector(isHidden));
    if (!r217) goto label_0x1895c8;
    goto label_0x1895e4;

label_0x1895c8: ;
    r218 = DYMsg(self->_syncBadgePill, @selector(setFrame:), CGRectMake(d0, d1, 72, 18));
    r219 = DYMsg(self->_syncBadgePill, @selector(isHidden));
    r220 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(22, d1, 72, 24));
    if ((0x87e810 & 1)) goto label_0x189634;
    r221 = DYMsg(self->_douyinIDButton, @selector(setFrame:), CGRectMake(22, (((d8 + 22) + 24) + 2), 72, 17));

label_0x189634: ;
    if (d3 <= 0.0) goto label_0x189658;
    r222 = DYMsg(self->_tagsContainerView, @selector(setFrame:), CGRectMake(6, (d8 + 6), d2, d3));

label_0x189658: ;
    r223 = DYMsg(r1, @selector(showHairline));
    if (!r223) goto label_0x189690;
    r224 = DYMsg(self->_syncHairline, @selector(setFrame:), CGRectMake(28, ((d0 + d1) + 5), d2, 0.7));

label_0x189690: ;
    if (d14 <= 0.0) goto label_0x1896f4;
    r225 = DYMsg(self->_syncSongBar, @selector(isHidden));
    r226 = DYMsg(self->_syncSongBar, @selector(isHidden));
    if ((r226 & 1)) goto label_0x1896d4;
    r227 = DYMsg(self->_syncSongBar, @selector(setFrame:), CGRectMake(30, 0.0, 2.5, d3));

label_0x1896d4: ;
    r228 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake((d11 + 28), d1, (d12 - d11), d3));

label_0x1896f4: ;
    if (r125 != 5) goto label_0x1897d8;
    r229 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r230 = DYMsg(r229, @selector(moveToPoint:), v2);
    r231 = DYMsg(r229, @selector(addLineToPoint:), v2);
    r232 = DYMsg(r229, @selector(CGPath));
    r233 = DYMsg(self->_syncDashLayer, @selector(setPath:), r232);
    r234 = DYMsg(self->_statsInnerStrip, @selector(setFrame:), CGRectMake(28, d1, d2, d3));
    r235 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), r232);
    r236 = DYMsg(r1, @selector(showBarcode));
    if (!r236) goto label_0x1897d0;
    r237 = DYCallSDK(CGRectGetMaxY, r236, r232);
    r238 = DYMsg(self->_syncBarcodeView, @selector(setFrame:), CGRectMake(28, (28 + 8), 148, 13));
    goto label_0x18980c;
    r239 = DYMsg(self->_statsGlassBar, @selector(setFrame:), CGRectMake(14, (28 + 8), 148, 13));
    r240 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(14, (28 + 8), 148, 13));
    r241 = DYMsg(self, @selector(layoutThreeColumnStatsInRect:), r232);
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
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailHeaderDidTapAvatar));
    return;
}

// [0x18984c..0x1898c4]
- (void)tapDouyinID {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self->_snapshot, @selector(douyinID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1898bc;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(self->_snapshot, @selector(douyinID));
    r5 = DYMsg(r3, @selector(userDetailHeaderDidTapCopyDouyinID:), r4);
    return;

label_0x1898bc: ;
    return;
}

// [0x1898c4..0x189904]
- (void)tapStat:(id)tapStat {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(tapStat, @selector(tag));
    r3 = DYMsg(r1, @selector(userDetailHeaderDidTapStatAtIndex:), r2);
    return;
}

// [0x189904..0x189930]
- (void)tapFollow {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailHeaderDidTapFollow));
    return;
}

// [0x189930..0x18995c]
- (void)tapMessage {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailHeaderDidTapMessage));
    return;
}

// [0x18995c..0x189988]
- (void)tapUrge {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailHeaderDidTapUrge));
    return;
}

// [0x189988..0x189a00]
- (void)tapAux {
    DYVal r1, r2, r3, r4, r5;
    if (self->_detailStyle != 2) goto label_0x1899dc;
    r1 = DYMsg(self->_snapshot, @selector(canShowUrgeButton));
    if (!r1) goto label_0x1899dc;
    r2 = DYMsg(self, @selector(delegate));
    r3 = DYMsg(r2, @selector(userDetailHeaderDidTapUrge));
    goto label_0x1899f4;

label_0x1899dc: ;
    r4 = DYMsg(r2, @selector(delegate));
    r5 = DYMsg(r4, @selector(userDetailHeaderDidTapRecommend));

label_0x1899f4: ;
    return;
}

// [0x189a00..0x189a78]
- (void)tapExtension {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = DYMsg(self->_snapshot, @selector(extensionItems));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x189a70;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(self->_extensionGlass, @selector(frame));
    r5 = DYMsg(r3, @selector(userDetailHeaderDidTapExtensionFromAnchorRect:), v2);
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


@end
