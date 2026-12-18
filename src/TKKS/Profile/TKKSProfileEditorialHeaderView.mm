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
    r1 = DYMsg(*(arg0 + 0x28), @selector(openMention));
    if (!r1) goto label_0x164834;
    r2 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r3 = DYMsg(r2, @selector(systemUptime));
    r4 = (r1[0x10])(r1, arg0[0x20], arg2, arg3);

label_0x164834: ;
    return (r1 != 0);
}

// [0x16f074..0x16f160] // Refs: UIColor
DYVal hook_or_fn_0x16f074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r2 = DYMsg(r1, @selector(CGColor));
    r3 = DYMsg(arg0, @selector(layer));
    r4 = DYMsg(r3, @selector(setShadowColor:), r2);
    r5 = DYMsg(arg0, @selector(layer));
    r6 = DYMsg(r5, @selector(setShadowOpacity:), r2);
    r7 = DYMsg(arg0, @selector(layer));
    r8 = DYMsg(r7, @selector(setShadowRadius:), r2);
    r9 = DYMsg(arg0, @selector(layer));
    r10 = DYMsg(r9, @selector(setShadowOffset:), r2);
    r11 = DYMsg(arg0, @selector(layer));
    r12 = DYMsg(r11, @selector(setMasksToBounds:), 0);
    return r11;
}

#pragma mark - @implementation TKKSProfileEditorialHeaderView

@implementation TKKSProfileEditorialHeaderView

// [0x16484c..0x164898]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileEditorialHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x16488c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setupUI));

label_0x16488c: ;
    return r1;
}

// [0x164898..0x164940]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileEditorialHeaderView")), @selector(hitTest:withEvent:), hitTest, withEvent);

label_0x1648e4: ;
    if (!r1) goto label_0x164928;
    if (r1 == self) goto label_0x164928;
    r2 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x164920;
    r4 = DYMsg(r1, @selector(superview));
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
    r1 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    self->_avatarControl = r1;
    r2 = DYMsg(self->_avatarControl, @selector(setIsAccessibilityElement:), 1);
    r3 = DYMsg(self->_avatarControl, @selector(setAccessibilityLabel:), @"头像，编辑资料");
    r4 = DYMsg(self->_avatarControl, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitButton));
    r5 = DYMsg(self->_avatarControl, @selector(addTarget:action:forControlEvents:), self, @selector(onTapAvatar), 64);
    r6 = DYMsg(self, @selector(addSubview:), self->_avatarControl);
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_avatarRingView = r7;
    r8 = DYMsg(self->_avatarRingView, @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(self->_avatarRingView, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowColor:), r10);
    r13 = DYMsg(self->_avatarRingView, @selector(layer));
    r14 = DYMsg(r13, @selector(setShadowOpacity:), r10);
    r15 = DYMsg(self->_avatarRingView, @selector(layer));
    r16 = DYMsg(r15, @selector(setShadowRadius:), r10);
    r17 = DYMsg(self->_avatarRingView, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowOffset:), r10);
    r19 = DYMsg(self->_avatarControl, @selector(addSubview:), self->_avatarRingView);
    r20 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_avatarRingGradient = r20;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_avatarRingView, @selector(onTapAvatar));
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_avatarRingView, @selector(onTapAvatar));
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 2);
    r26 = DYMsg(self->_avatarRingGradient, @selector(setColors:), r25);
    r27 = DYMsg(self->_avatarRingGradient, @selector(setStartPoint:), r25);
    r28 = DYMsg(self->_avatarRingGradient, @selector(setEndPoint:), r25);
    r29 = DYMsg(self->_avatarRingView, @selector(layer));
    r30 = DYMsg(r29, @selector(addSublayer:), self->_avatarRingGradient);
    r31 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_avatarImageView = r31;
    r32 = DYMsg(self->_avatarImageView, @selector(setContentMode:), 2);
    r33 = DYMsg(self->_avatarImageView, @selector(setClipsToBounds:), 1);
    r34 = DYMsg(self->_avatarImageView, @selector(setUserInteractionEnabled:), 0);
    r35 = DYMsg(self->_avatarRingView, @selector(addSubview:), self->_avatarImageView);
    r36 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_avatarImageView, 2);
    self->_avatarPlusBadge = r36;
    r37 = DYMsg(self->_avatarPlusBadge, @selector(setInteractiveGlass:), 1);
    r38 = DYMsg(self->_avatarPlusBadge, @selector(setUserInteractionEnabled:), 1);
    r39 = DYMsg(self, @selector(addSubview:), self->_avatarPlusBadge);
    r40 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_avatarPlusButton = r40;
    r41 = DYMsg(self->_avatarPlusButton, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r42 = DYMsg(self->_avatarPlusButton, @selector(setAccessibilityLabel:), @"发日常");
    r43 = DYMsg(self->_avatarPlusButton, @selector(addTarget:action:forControlEvents:), self, @selector(onTapAvatarPlus), 64);
    r44 = DYMsg(self->_avatarPlusBadge, @selector(contentView));
    r45 = DYMsg(r44, @selector(addSubview:), self->_avatarPlusButton);
    r46 = DYMsg(self->_avatarPlusButton, @selector(topAnchor));
    r47 = DYMsg(self->_avatarPlusBadge, @selector(contentView));
    r48 = DYMsg(r47, @selector(topAnchor));
    r49 = DYMsg(r48, @selector(constraintEqualToAnchor:), self->_avatarPlusButton);
    r50 = DYMsg(self->_avatarPlusButton, @selector(bottomAnchor));
    r51 = DYMsg(self->_avatarPlusBadge, @selector(contentView));
    r52 = DYMsg(r51, @selector(bottomAnchor));
    r53 = DYMsg(r52, @selector(constraintEqualToAnchor:), self->_avatarPlusButton);
    r54 = DYMsg(self->_avatarPlusButton, @selector(leadingAnchor));
    r55 = DYMsg(self->_avatarPlusBadge, @selector(contentView));
    r56 = DYMsg(r55, @selector(leadingAnchor));
    r57 = DYMsg(r54, @selector(constraintEqualToAnchor:), r56);
    r58 = DYMsg(self->_avatarPlusButton, @selector(trailingAnchor));
    r59 = DYMsg(self->_avatarPlusBadge, @selector(contentView));
    r60 = DYMsg(r59, @selector(trailingAnchor));
    r61 = DYMsg(r58, @selector(constraintEqualToAnchor:), r60);
    r62 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 4);
    r63 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r62);
    r64 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_avatarPlusLabel = r64;
    r65 = DYMsg(self->_avatarPlusLabel, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r66 = DYMsg(self->_avatarPlusLabel, @selector(setUserInteractionEnabled:), 0);
    r67 = DYMsg(self->_avatarPlusLabel, @selector(setText:), @"+");
    r68 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"+", 4);
    r69 = DYMsg(self->_avatarPlusLabel, @selector(setFont:), r68);
    r70 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r71 = DYMsg(self->_avatarPlusLabel, @selector(setTextColor:), r70);
    r72 = DYMsg(self->_avatarPlusLabel, @selector(setTextAlignment:), 1);
    r73 = DYMsg(self->_avatarPlusButton, @selector(addSubview:), self->_avatarPlusLabel);
    r74 = DYMsg(self->_avatarPlusLabel, @selector(centerXAnchor));
    r75 = DYMsg(self->_avatarPlusButton, @selector(centerXAnchor));
    r76 = DYMsg(r74, @selector(constraintEqualToAnchor:), r75);
    r77 = DYMsg(self->_avatarPlusLabel, @selector(centerYAnchor));
    r78 = DYMsg(self->_avatarPlusButton, @selector(centerYAnchor));
    r79 = DYMsg(r77, @selector(constraintEqualToAnchor:constant:), r78, 4);
    r80 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 2);
    r81 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r80);
    r82 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_nicknameLabel = r82;
    r83 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r80, 2);
    r84 = DYMsg(self->_nicknameLabel, @selector(setFont:), r83);
    r85 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r86 = DYMsg(self->_nicknameLabel, @selector(setTextColor:), r85);
    r87 = DYMsg(self->_nicknameLabel, @selector(setTextAlignment:), 1);
    r88 = DYMsg(self->_nicknameLabel, @selector(setLineBreakMode:), 4);
    r89 = hook_or_fn_0x16f074(self->_nicknameLabel, v30, 4, 2);
    r90 = DYMsg(self, @selector(addSubview:), self->_nicknameLabel);
    r91 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_nicknameLabel, 2);
    self->_editPillCard = r91;
    r92 = DYMsg(self->_editPillCard, @selector(setInteractiveGlass:), 1);
    r93 = DYMsg(self, @selector(addSubview:), self->_editPillCard);
    r94 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_editPillButton = r94;
    r95 = DYMsg(self->_editPillButton, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r96 = DYMsg(self->_editPillButton, @selector(setTitle:forState:), @"编辑", 0);
    r97 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"编辑", 0);
    r98 = DYMsg(self->_editPillButton, @selector(setTitleColor:forState:), r97, 0);
    r99 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r97, 0);
    r100 = DYMsg(self->_editPillButton, @selector(titleLabel));
    r101 = DYMsg(r100, @selector(setFont:), r99);
    r102 = DYMsg(self->_editPillButton, @selector(addTarget:action:forControlEvents:), self, @selector(onTapEditProfile), 64);
    r103 = DYMsg(self->_editPillCard, @selector(contentView));
    r104 = DYMsg(r103, @selector(addSubview:), self->_editPillButton);
    r105 = DYMsg(self->_editPillButton, @selector(topAnchor));
    r106 = DYMsg(self->_editPillCard, @selector(contentView));
    r107 = DYMsg(r106, @selector(topAnchor));
    r108 = DYMsg(r107, @selector(constraintEqualToAnchor:), self->_editPillButton);
    r109 = DYMsg(self->_editPillButton, @selector(bottomAnchor));
    r110 = DYMsg(self->_editPillCard, @selector(contentView));
    r111 = DYMsg(r110, @selector(bottomAnchor));
    r112 = DYMsg(r111, @selector(constraintEqualToAnchor:), self->_editPillButton);
    r113 = DYMsg(self->_editPillButton, @selector(leadingAnchor));
    r114 = DYMsg(self->_editPillCard, @selector(contentView));
    r115 = DYMsg(r114, @selector(leadingAnchor));
    r116 = DYMsg(r113, @selector(constraintEqualToAnchor:), r115);
    r117 = DYMsg(self->_editPillButton, @selector(trailingAnchor));
    r118 = DYMsg(self->_editPillCard, @selector(contentView));
    r119 = DYMsg(r118, @selector(trailingAnchor));
    r120 = DYMsg(r117, @selector(constraintEqualToAnchor:), r119);
    r121 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd0, 4);
    r122 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r121);
    r123 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r121, 4);
    self->_accountSwitchCard = r123;
    r124 = DYMsg(self->_accountSwitchCard, @selector(setInteractiveGlass:), 1);
    r125 = DYMsg(self, @selector(addSubview:), self->_accountSwitchCard);
    r126 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_accountSwitchButton = r126;
    r127 = DYMsg(self->_accountSwitchButton, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r128 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r129 = DYMsg(self->_accountSwitchButton, @selector(setTintColor:), r128);
    r130 = DYMsg(self->_accountSwitchButton, @selector(setAccessibilityLabel:), @"切换账号");
    r131 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, 4);
    r132 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.down", r131);
    r133 = DYMsg(self->_accountSwitchButton, @selector(setImage:forState:), r132, 0);
    r134 = DYMsg(self->_accountSwitchButton, @selector(addTarget:action:forControlEvents:), self, @selector(onTapAccountSwitch), 64);
    r135 = DYMsg(self->_accountSwitchCard, @selector(contentView));
    r136 = DYMsg(r135, @selector(addSubview:), self->_accountSwitchButton);
    r137 = DYMsg(self->_accountSwitchButton, @selector(topAnchor));
    r138 = DYMsg(self->_accountSwitchCard, @selector(contentView));
    r139 = DYMsg(r138, @selector(topAnchor));
    r140 = DYMsg(r139, @selector(constraintEqualToAnchor:), self->_accountSwitchButton);
    r141 = DYMsg(self->_accountSwitchButton, @selector(bottomAnchor));
    r142 = DYMsg(self->_accountSwitchCard, @selector(contentView));
    r143 = DYMsg(r142, @selector(bottomAnchor));
    r144 = DYMsg(r143, @selector(constraintEqualToAnchor:), self->_accountSwitchButton);
    r145 = DYMsg(self->_accountSwitchButton, @selector(leadingAnchor));
    r146 = DYMsg(self->_accountSwitchCard, @selector(contentView));
    r147 = DYMsg(r146, @selector(leadingAnchor));
    r148 = DYMsg(r145, @selector(constraintEqualToAnchor:), r147);
    r149 = DYMsg(self->_accountSwitchButton, @selector(trailingAnchor));
    r150 = DYMsg(self->_accountSwitchCard, @selector(contentView));
    r151 = DYMsg(r150, @selector(trailingAnchor));
    r152 = DYMsg(r149, @selector(constraintEqualToAnchor:), r151);
    r153 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb0, 4);
    r154 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r153);
    r155 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_douyinIDLabel = r155;
    r156 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r153, 4);
    r157 = DYMsg(self->_douyinIDLabel, @selector(setFont:), r156);
    r158 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r156, 4);
    r159 = DYMsg(self->_douyinIDLabel, @selector(setTextColor:), r158);
    r160 = DYMsg(self->_douyinIDLabel, @selector(setTextAlignment:), 1);
    r161 = hook_or_fn_0x16f074(self->_douyinIDLabel, v30, 1, 4);
    r162 = DYMsg(self, @selector(addSubview:), self->_douyinIDLabel);
    r163 = DYMsg(DYMsg(objc_getClass("TKKSProfileBioView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 3, d2, d3));
    self->_bioView = r163;
    *&local_0x88 = /* weak */ self;
    r164 = DYMsg(self->_bioView, @selector(setOpenMention:), &local_0x60);
    r165 = DYMsg(self->_bioView, @selector(applyLegibleShadowOpacity:radius:), &local_0x60, 4);
    r166 = DYMsg(self, @selector(addSubview:), self->_bioView);
    r167 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_bioView, 4);
    self->_locationCard = r167;
    r168 = DYMsg(self, @selector(addSubview:), self->_locationCard);
    r169 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_locationLabel = r169;
    r170 = DYMsg(self->_locationLabel, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r171 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, 4);
    r172 = DYMsg(self->_locationLabel, @selector(setFont:), r171);
    r173 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r171, 4);
    r174 = DYMsg(self->_locationLabel, @selector(setTextColor:), r173);
    r175 = DYMsg(self->_locationLabel, @selector(setTextAlignment:), 1);
    r176 = DYMsg(self->_locationCard, @selector(contentView));
    r177 = DYMsg(r176, @selector(addSubview:), self->_locationLabel);
    r178 = DYMsg(self->_locationLabel, @selector(centerXAnchor));
    r179 = DYMsg(self->_locationCard, @selector(contentView));
    r180 = DYMsg(r179, @selector(centerXAnchor));
    r181 = DYMsg(r180, @selector(constraintEqualToAnchor:), self->_locationLabel);
    r182 = DYMsg(self->_locationLabel, @selector(centerYAnchor));
    r183 = DYMsg(self->_locationCard, @selector(contentView));
    r184 = DYMsg(r183, @selector(centerYAnchor));
    r185 = DYMsg(r184, @selector(constraintEqualToAnchor:), self->_locationLabel);
    r186 = DYMsg(self->_locationLabel, @selector(leadingAnchor));
    r187 = DYMsg(self->_locationCard, @selector(contentView));
    r188 = DYMsg(r187, @selector(leadingAnchor));
    r189 = DYMsg(r186, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r188, 4);
    r190 = DYMsg(self->_locationLabel, @selector(trailingAnchor));
    r191 = DYMsg(self->_locationCard, @selector(contentView));
    r192 = DYMsg(r191, @selector(trailingAnchor));
    r193 = DYMsg(r190, @selector(constraintLessThanOrEqualToAnchor:constant:), r192, 4);
    r194 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 4);
    r195 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r194);
    r196 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r194, 4);
    self->_statsCard = r196;
    r197 = DYMsg(self->_statsCard, @selector(setInteractiveGlass:), 1);
    r198 = DYMsg(self, @selector(addSubview:), self->_statsCard);
    r199 = DYMsg(DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), @selector(initWithCornerRadius:), self->_statsCard);
    self->_statsOrbitalGlowView = r199;
    r200 = DYMsg(self->_statsOrbitalGlowView, @selector(setThemeZone:), 3);
    r201 = DYMsg(self, @selector(addSubview:), self->_statsOrbitalGlowView);
    r202 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r203 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r204 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r205 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x165964: ;
    if (0 == 4) goto label_0x165b58;
    r206 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    r207 = DYMsg(r206, @selector(setTag:), 0);
    r208 = DYMsg(r206, @selector(setIsAccessibilityElement:), 1);
    r209 = DYMsg(@[@"获赞", @"互关", @"关注", @"粉丝"], @selector(objectAtIndexedSubscript:), 0);
    r210 = DYMsg(r206, @selector(setAccessibilityLabel:), r209);
    r211 = DYMsg(r206, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitButton));
    r212 = DYMsg(r206, @selector(addTarget:action:forControlEvents:), self, @selector(onTapStatColumn:), 64);
    r213 = DYMsg(self->_statsCard, @selector(contentView));
    r214 = DYMsg(r213, @selector(addSubview:), r206);
    r215 = DYMsg(r202, @selector(addObject:), r206);
    r216 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r217 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r206, @selector(onTapStatColumn:));
    r218 = DYMsg(r216, @selector(setFont:), r217);
    r219 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r220 = DYMsg(r216, @selector(setTextColor:), r219);
    r221 = DYMsg(r216, @selector(setTextAlignment:), 1);
    r222 = DYMsg(r216, @selector(setText:), @"0");
    r223 = DYMsg(r216, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r224 = DYMsg(r216, @selector(setMinimumScaleFactor:), 1);
    r225 = DYMsg(r216, @selector(setUserInteractionEnabled:), 0);
    r226 = hook_or_fn_0x16f074(r216, 0, @selector(onTapStatColumn:));
    r227 = DYMsg(r206, @selector(addSubview:), r216);
    r228 = DYMsg(r203, @selector(addObject:), r216);
    r229 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r230 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r216, @selector(onTapStatColumn:));
    r231 = DYMsg(r229, @selector(setFont:), r230);
    r232 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r230, @selector(onTapStatColumn:));
    r233 = DYMsg(r229, @selector(setTextColor:), r232);
    r234 = DYMsg(r229, @selector(setTextAlignment:), 1);
    r235 = DYMsg(@[@"获赞", @"互关", @"关注", @"粉丝"], @selector(objectAtIndexedSubscript:), 0);
    r236 = DYMsg(r229, @selector(setText:), r235);
    r237 = DYMsg(r229, @selector(setUserInteractionEnabled:), 0);
    r238 = DYMsg(r206, @selector(addSubview:), r229);
    r239 = DYMsg(r204, @selector(addObject:), r229);
    if (!0) goto label_0x165b44;
    r240 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r241 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r229, @selector(onTapStatColumn:));
    r242 = DYMsg(r240, @selector(setBackgroundColor:), r241);
    r243 = DYMsg(r240, @selector(setUserInteractionEnabled:), 0);
    r244 = DYMsg(self->_statsCard, @selector(contentView));
    r245 = DYMsg(r244, @selector(addSubview:), r240);
    r246 = DYMsg(r205, @selector(addObject:), r240);
    goto label_0x165964;

label_0x165b58: ;
    r247 = DYMsg(r202, @selector(copy));
    self->_statControls = r247;
    r248 = DYMsg(r203, @selector(copy));
    self->_statValueLabels = r248;
    r249 = DYMsg(r204, @selector(copy));
    self->_statTitleLabels = r249;
    r250 = DYMsg(r205, @selector(copy));
    self->_statDividers = r250;
    r251 = DYMsg(self, @selector(setVisibleComponents:), 127);
    if (stack_chk_guard != &local_0x60) goto label_0x165be8;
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
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_bentoIdentityCard = r1;
    r2 = DYMsg(self->_bentoIdentityCard, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(self, @selector(insertSubview:atIndex:), self->_bentoIdentityCard, 0);

label_0x165c7c: ;
    if (self->_decorBackCard2) goto label_0x165cb0;
    r4 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_decorBackCard2 = r4;
    r5 = DYMsg(self->_decorBackCard2, @selector(setUserInteractionEnabled:), 0);
    r6 = DYMsg(self->_decorBackCard2, @selector(setHidden:), 1);
    r7 = DYMsg(self, @selector(insertSubview:atIndex:), self->_decorBackCard2, 0);

label_0x165cb0: ;
    if (self->_decorBackCard1) goto label_0x165ce8;
    r8 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_decorBackCard1 = r8;
    r9 = DYMsg(self->_decorBackCard1, @selector(setUserInteractionEnabled:), 0);
    r10 = DYMsg(self->_decorBackCard1, @selector(setHidden:), 1);
    r11 = DYMsg(self, @selector(insertSubview:atIndex:), self->_decorBackCard1, 1);

label_0x165ce8: ;
    if (self->_polaroidMatView) goto label_0x165dec;
    r12 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_polaroidMatView = r12;
    r13 = DYMsg(self->_polaroidMatView, @selector(setUserInteractionEnabled:), 0);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r15 = DYMsg(self->_polaroidMatView, @selector(setBackgroundColor:), r14);
    r16 = DYMsg(self->_polaroidMatView, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerRadius:), 10);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(self->_polaroidMatView, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowColor:), r19);
    r22 = DYMsg(self->_polaroidMatView, @selector(layer));
    r23 = DYMsg(r22, @selector(setShadowOpacity:), r19);
    r24 = DYMsg(self->_polaroidMatView, @selector(layer));
    r25 = DYMsg(r24, @selector(setShadowRadius:), r19);
    r26 = DYMsg(self->_polaroidMatView, @selector(layer));
    r27 = DYMsg(r26, @selector(setShadowOffset:), r19);
    r28 = DYMsg(self->_polaroidMatView, @selector(setHidden:), 1);
    r29 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_polaroidMatView, self->_avatarControl);

label_0x165dec: ;
    if (self->_vinylDiscView) goto label_0x165f50;
    r30 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_vinylDiscView = r30;
    r31 = DYMsg(self->_vinylDiscView, @selector(setUserInteractionEnabled:), 0);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r33 = DYMsg(self->_vinylDiscView, @selector(setBackgroundColor:), r32);
    r34 = DYMsg(self->_vinylDiscView, @selector(layer));
    r35 = DYMsg(r34, @selector(setBorderWidth:), 2);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r32, v3);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(self->_vinylDiscView, @selector(layer));
    r39 = DYMsg(r38, @selector(setBorderColor:), r37);
    r40 = DYMsg(self->_vinylDiscView, @selector(setHidden:), 1);
    r41 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_vinylCenterDot = r41;
    r42 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r43 = DYMsg(self->_vinylCenterDot, @selector(setBackgroundColor:), r42);
    r44 = DYMsg(self->_vinylCenterDot, @selector(layer));
    r45 = DYMsg(r44, @selector(setBorderWidth:), 2);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r42, v3);
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(self->_vinylCenterDot, @selector(layer));
    r49 = DYMsg(r48, @selector(setBorderColor:), r47);
    r50 = DYMsg(self->_vinylDiscView, @selector(addSubview:), self->_vinylCenterDot);
    r51 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_vinylDiscView, self->_avatarControl);

label_0x165f50: ;
    if (self->_ticketTopStampLabel) goto label_0x165fac;
    r52 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_ticketTopStampLabel = r52;
    r53 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), v2, v3);
    r54 = DYMsg(self->_ticketTopStampLabel, @selector(setFont:), r53);
    r55 = DYMsg(self->_ticketTopStampLabel, @selector(setText:), @"TK-2026  ·  BOARDING PASS  ·  VIP GATE A1");
    r56 = DYMsg(self->_ticketTopStampLabel, @selector(setHidden:), 1);
    r57 = DYMsg(self, @selector(addSubview:), self->_ticketTopStampLabel);

label_0x165fac: ;
    if (self->_ticketDashLayer) goto label_0x166024;
    r58 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_ticketDashLayer = r58;
    r59 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r60 = DYMsg(r59, @selector(CGColor));
    r61 = DYMsg(self->_ticketDashLayer, @selector(setFillColor:), r60);
    r62 = DYMsg(self->_ticketDashLayer, @selector(setLineWidth:), r60);
    r63 = DYMsg(self->_ticketDashLayer, @selector(setLineDashPattern:), @[@(0x800f10), @(0x800f10)]);
    r64 = DYMsg(self->_ticketDashLayer, @selector(setHidden:), 1);
    r65 = DYMsg(self, @selector(layer));
    r66 = DYMsg(r65, @selector(addSublayer:), self->_ticketDashLayer);

label_0x166024: ;
    if (self->_ticketBarcodeView) goto label_0x1660ec;
    r67 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_ticketBarcodeView = r67;
    r68 = DYMsg(self->_ticketBarcodeView, @selector(setUserInteractionEnabled:), 0);
    r69 = DYMsg(self->_ticketBarcodeView, @selector(setHidden:), 1);

label_0x16606c: ;
    if (0 == 28) goto label_0x1660e0;
    r70 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 0.0, d2, 14));
    r71 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r72 = DYMsg(r70, @selector(setBackgroundColor:), r71);
    r73 = DYMsg(r70, @selector(setTag:), 0x2329);
    r74 = DYMsg(self->_ticketBarcodeView, @selector(addSubview:), r70);
    goto label_0x16606c;
    r75 = DYMsg(self, @selector(addSubview:), self->_ticketBarcodeView);

label_0x1660ec: ;
    if (self->_verticalSpineLabel) goto label_0x16614c;
    r76 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_verticalSpineLabel = r76;
    r77 = DYMsg(self->_verticalSpineLabel, @selector(setNumberOfLines:), 0);
    r78 = DYMsg(self->_verticalSpineLabel, @selector(setTextAlignment:), 1);
    r79 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r80 = DYMsg(self->_verticalSpineLabel, @selector(setFont:), r79);
    r81 = DYMsg(self->_verticalSpineLabel, @selector(setText:), @"个\n人\n档\n案\n·\n志");
    r82 = DYMsg(self->_verticalSpineLabel, @selector(setHidden:), 1);
    r83 = DYMsg(self, @selector(addSubview:), self->_verticalSpineLabel);

label_0x16614c: ;
    if (self->_hairlineDivider) goto label_0x166170;
    r84 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_hairlineDivider = r84;
    r85 = DYMsg(self->_hairlineDivider, @selector(setUserInteractionEnabled:), 0);
    r86 = DYMsg(self->_hairlineDivider, @selector(setHidden:), 1);
    r87 = DYMsg(self, @selector(addSubview:), self->_hairlineDivider);

label_0x166170: ;
    if (self->_secondTierCard) goto label_0x1661a4;
    r88 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_secondTierCard = r88;
    r89 = DYMsg(self->_secondTierCard, @selector(setUserInteractionEnabled:), 0);
    r90 = DYMsg(self->_secondTierCard, @selector(setHidden:), 1);
    r91 = DYMsg(self, @selector(insertSubview:atIndex:), self->_secondTierCard, 0);

label_0x1661a4: ;
    if (self->_filmTopStrip) goto label_0x166230;
    r92 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_filmTopStrip = r92;
    r93 = DYMsg(self->_filmTopStrip, @selector(setUserInteractionEnabled:), 0);
    r94 = DYMsg(self->_filmTopStrip, @selector(setHidden:), 1);

label_0x1661d4: ;
    if (0 == 14) goto label_0x16622c;
    r95 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d0 * d9), 0.0, 10, 6));
    r96 = DYMsg(r95, @selector(layer));
    r97 = DYMsg(r96, @selector(setCornerRadius:), 2);
    r98 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r99 = DYMsg(r95, @selector(setBackgroundColor:), r98);
    r100 = DYMsg(self->_filmTopStrip, @selector(addSubview:), r95);
    goto label_0x1661d4;
    r101 = DYMsg(self, @selector(addSubview:), self->_filmTopStrip);

label_0x166230: ;
    if (self->_filmBottomStrip) goto label_0x1662b8;
    r102 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_filmBottomStrip = r102;
    r103 = DYMsg(self->_filmBottomStrip, @selector(setUserInteractionEnabled:), 0);
    r104 = DYMsg(self->_filmBottomStrip, @selector(setHidden:), 1);

label_0x16625c: ;
    if (0 == 14) goto label_0x1662b4;
    r105 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d0 * d9), 0.0, 10, 6));
    r106 = DYMsg(r105, @selector(layer));
    r107 = DYMsg(r106, @selector(setCornerRadius:), 2);
    r108 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r109 = DYMsg(r105, @selector(setBackgroundColor:), r108);
    r110 = DYMsg(self->_filmBottomStrip, @selector(addSubview:), r105);
    goto label_0x16625c;
    r111 = DYMsg(self, @selector(addSubview:), self->_filmBottomStrip);

label_0x1662b8: ;
    if (self->_nCoverBannerView) goto label_0x166518;
    r112 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_nCoverBannerView = r112;
    r113 = DYMsg(self->_nCoverBannerView, @selector(setUserInteractionEnabled:), 0);
    r114 = DYMsg(self->_nCoverBannerView, @selector(setClipsToBounds:), 1);
    r115 = DYMsg(self->_nCoverBannerView, @selector(setHidden:), 1);
    r116 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_nCoverFallbackGrad = r116;
    r117 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r118 = DYMsg(r117, @selector(CGColor));
    r119 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r120 = DYMsg(r119, @selector(CGColor));
    r121 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r122 = DYMsg(r121, @selector(CGColor));
    r123 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 3);
    r124 = DYMsg(self->_nCoverFallbackGrad, @selector(setColors:), r123);
    r125 = DYMsg(self->_nCoverFallbackGrad, @selector(setStartPoint:), r123);
    r126 = DYMsg(self->_nCoverFallbackGrad, @selector(setEndPoint:), r123);
    r127 = DYMsg(self->_nCoverBannerView, @selector(layer));
    r128 = DYMsg(r127, @selector(addSublayer:), self->_nCoverFallbackGrad);
    r129 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_nCoverImageView = r129;
    r130 = DYMsg(self->_nCoverImageView, @selector(setContentMode:), 2);
    r131 = DYMsg(self->_nCoverImageView, @selector(setClipsToBounds:), 1);
    r132 = DYMsg(self->_nCoverBannerView, @selector(addSubview:), self->_nCoverImageView);
    r133 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_nCoverFadeMask = r133;
    r134 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r135 = DYMsg(r134, @selector(CGColor));
    r136 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r137 = DYMsg(r136, @selector(CGColor));
    r138 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_nCoverImageView, 3);
    r139 = DYMsg(r138, @selector(CGColor));
    r140 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 3);
    r141 = DYMsg(self->_nCoverFadeMask, @selector(setColors:), r140);
    r142 = DYMsg(self->_nCoverFadeMask, @selector(setLocations:), @[@(0.0), @(0.62), @(1.0)]);
    r143 = DYMsg(self->_nCoverBannerView, @selector(layer));
    r144 = DYMsg(r143, @selector(setMask:), self->_nCoverFadeMask);
    r145 = DYMsg(self, @selector(insertSubview:atIndex:), self->_nCoverBannerView, 0);

label_0x166518: ;
    if (self->_nHudTopLabel) goto label_0x16656c;
    r146 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_nHudTopLabel = r146;
    r147 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), v2, v3);
    r148 = DYMsg(self->_nHudTopLabel, @selector(setFont:), r147);
    r149 = DYMsg(self->_nHudTopLabel, @selector(setText:), @"● REC · AF-C        F/1.4 · 1/250s · ISO 100");
    r150 = DYMsg(self->_nHudTopLabel, @selector(setHidden:), 1);
    r151 = DYMsg(self, @selector(addSubview:), self->_nHudTopLabel);

label_0x16656c: ;
    if (self->_nHudBottomRulerLabel) goto label_0x1665c0;
    r152 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_nHudBottomRulerLabel = r152;
    r153 = DYMsg(objc_getClass("UIFont"), @selector(monospacedSystemFontOfSize:weight:), v2, v3);
    r154 = DYMsg(self->_nHudBottomRulerLabel, @selector(setFont:), r153);
    r155 = DYMsg(self->_nHudBottomRulerLabel, @selector(setTextAlignment:), 1);
    r156 = DYMsg(self->_nHudBottomRulerLabel, @selector(setText:), @"-2  ·  ·  -1  ·  ·  0  ·  ·  +1  ·  ·  +2");
    r157 = DYMsg(self->_nHudBottomRulerLabel, @selector(setHidden:), 1);
    r158 = DYMsg(self, @selector(addSubview:), self->_nHudBottomRulerLabel);

label_0x1665c0: ;
    if (self->_nLeicaBracketsLayer) goto label_0x16666c;
    r159 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_nLeicaBracketsLayer = r159;
    r160 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r161 = DYMsg(r160, @selector(CGColor));
    r162 = DYMsg(self->_nLeicaBracketsLayer, @selector(setFillColor:), r161);
    r163 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r161, v3, v4, v5);
    r164 = DYMsg(r163, @selector(CGColor));
    r165 = DYMsg(self->_nLeicaBracketsLayer, @selector(setStrokeColor:), r164);
    r166 = DYMsg(self->_nLeicaBracketsLayer, @selector(setLineWidth:), r164);
    r167 = DYMsg(self->_nLeicaBracketsLayer, @selector(setHidden:), 1);
    r168 = DYMsg(self, @selector(layer));
    r169 = DYMsg(r168, @selector(addSublayer:), self->_nLeicaBracketsLayer);

label_0x16666c: ;
    if (self->_nGalleryPillarView) goto label_0x166910;
    r170 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_nGalleryPillarView = r170;
    r171 = DYMsg(self->_nGalleryPillarView, @selector(setUserInteractionEnabled:), 0);
    r172 = DYMsg(self->_nGalleryPillarView, @selector(layer));
    r173 = DYMsg(r172, @selector(setCornerRadius:), 24);
    r174 = DYMsg(self->_nGalleryPillarView, @selector(layer));
    r175 = DYMsg(r174, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r176 = DYMsg(self->_nGalleryPillarView, @selector(setClipsToBounds:), 1);
    r177 = DYMsg(self->_nGalleryPillarView, @selector(layer));
    r178 = DYMsg(r177, @selector(setBorderWidth:), 1);
    r179 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r180 = DYMsg(r179, @selector(CGColor));
    r181 = DYMsg(self->_nGalleryPillarView, @selector(layer));
    r182 = DYMsg(r181, @selector(setBorderColor:), r180);
    r183 = DYMsg(self->_nGalleryPillarView, @selector(setHidden:), 1);
    r184 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_nGalleryPillarGrad = r184;
    r185 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r186 = DYMsg(r185, @selector(CGColor));
    r187 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r188 = DYMsg(r187, @selector(CGColor));
    r189 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r190 = DYMsg(r189, @selector(CGColor));
    r191 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 3);
    r192 = DYMsg(self->_nGalleryPillarGrad, @selector(setColors:), r191);
    r193 = DYMsg(self->_nGalleryPillarGrad, @selector(setStartPoint:), r191);
    r194 = DYMsg(self->_nGalleryPillarGrad, @selector(setEndPoint:), r191);
    r195 = DYMsg(self->_nGalleryPillarView, @selector(layer));
    r196 = DYMsg(r195, @selector(addSublayer:), self->_nGalleryPillarGrad);
    r197 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_nOnlinePillLabel = r197;
    r198 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_nGalleryPillarGrad, 3);
    r199 = DYMsg(self->_nOnlinePillLabel, @selector(setFont:), r198);
    r200 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r201 = DYMsg(self->_nOnlinePillLabel, @selector(setTextColor:), r200);
    r202 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r200, 3);
    r203 = DYMsg(self->_nOnlinePillLabel, @selector(setBackgroundColor:), r202);
    r204 = DYMsg(self->_nOnlinePillLabel, @selector(setTextAlignment:), 1);
    r205 = DYMsg(self->_nOnlinePillLabel, @selector(setText:), @"● 在线");
    r206 = DYMsg(self->_nOnlinePillLabel, @selector(layer));
    r207 = DYMsg(r206, @selector(setCornerRadius:), 9);
    r208 = DYMsg(self->_nOnlinePillLabel, @selector(setClipsToBounds:), 1);
    r209 = DYMsg(self->_nGalleryPillarView, @selector(addSubview:), self->_nOnlinePillLabel);
    r210 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_nGalleryPillarView, self->_avatarControl);

label_0x166910: ;
    if (self->_nSongSealLabel) goto label_0x166a00;
    r211 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_nSongSealLabel = r211;
    r212 = DYMsg(self->_nSongSealLabel, @selector(setText:), @"印");
    r213 = DYMsg(self->_nSongSealLabel, @selector(setTextAlignment:), 1);
    r214 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r215 = DYMsg(self->_nSongSealLabel, @selector(setTextColor:), r214);
    r216 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r214, v3, v4, v5);
    r217 = DYMsg(self->_nSongSealLabel, @selector(setBackgroundColor:), r216);
    r218 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), @"STSongti-SC-Bold", v3);
    if (r218) goto label_0x1669c8;
    r219 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"STSongti-SC-Bold", v3);
    r220 = DYMsg(self->_nSongSealLabel, @selector(setFont:), r219);
    if (r218) goto label_0x1669d4;
    r221 = DYMsg(self->_nSongSealLabel, @selector(layer));
    r222 = DYMsg(r221, @selector(setCornerRadius:), 5);
    r223 = DYMsg(self->_nSongSealLabel, @selector(setClipsToBounds:), 1);
    r224 = DYMsg(self->_nSongSealLabel, @selector(setHidden:), 1);
    r225 = DYMsg(self, @selector(addSubview:), self->_nSongSealLabel);

label_0x166a00: ;
    if (self->_nSongBioAccentBar) goto label_0x166a74;
    r226 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_nSongBioAccentBar = r226;
    r227 = DYMsg(self->_nSongBioAccentBar, @selector(setUserInteractionEnabled:), 0);
    r228 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r229 = DYMsg(self->_nSongBioAccentBar, @selector(setBackgroundColor:), r228);
    r230 = DYMsg(self->_nSongBioAccentBar, @selector(layer));
    r231 = DYMsg(r230, @selector(setCornerRadius:), 1);
    r232 = DYMsg(self->_nSongBioAccentBar, @selector(setHidden:), 1);
    r233 = DYMsg(self, @selector(addSubview:), self->_nSongBioAccentBar);

label_0x166a74: ;
    if (self->_nDarkIslandPill) goto label_0x166bc0;
    r234 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_nDarkIslandPill = r234;
    r235 = DYMsg(self->_nDarkIslandPill, @selector(setUserInteractionEnabled:), 0);
    r236 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r237 = DYMsg(self->_nDarkIslandPill, @selector(setBackgroundColor:), r236);
    r238 = DYMsg(self->_nDarkIslandPill, @selector(layer));
    r239 = DYMsg(r238, @selector(setBorderWidth:), 1);
    r240 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r236, v3);
    r241 = DYMsg(r240, @selector(CGColor));
    r242 = DYMsg(self->_nDarkIslandPill, @selector(layer));
    r243 = DYMsg(r242, @selector(setBorderColor:), r241);
    r244 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r245 = DYMsg(r244, @selector(CGColor));
    r246 = DYMsg(self->_nDarkIslandPill, @selector(layer));
    r247 = DYMsg(r246, @selector(setShadowColor:), r245);
    r248 = DYMsg(self->_nDarkIslandPill, @selector(layer));
    r249 = DYMsg(r248, @selector(setShadowOpacity:), r245);
    r250 = DYMsg(self->_nDarkIslandPill, @selector(layer));
    r251 = DYMsg(r250, @selector(setShadowRadius:), r245);
    r252 = DYMsg(self->_nDarkIslandPill, @selector(layer));
    r253 = DYMsg(r252, @selector(setShadowOffset:), r245);
    r254 = DYMsg(self->_nDarkIslandPill, @selector(setHidden:), 1);
    r255 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_nDarkIslandPill, self->_avatarControl);

label_0x166bc0: ;
    if (self->_nPolaroidBackMat) goto label_0x166cb4;
    r256 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_nPolaroidBackMat = r256;
    r257 = DYMsg(self->_nPolaroidBackMat, @selector(setUserInteractionEnabled:), 0);
    r258 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r259 = DYMsg(self->_nPolaroidBackMat, @selector(setBackgroundColor:), r258);
    r260 = DYMsg(self->_nPolaroidBackMat, @selector(layer));
    r261 = DYMsg(r260, @selector(setCornerRadius:), 9);
    r262 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r263 = DYMsg(r262, @selector(CGColor));
    r264 = DYMsg(self->_nPolaroidBackMat, @selector(layer));
    r265 = DYMsg(r264, @selector(setShadowColor:), r263);
    r266 = DYMsg(self->_nPolaroidBackMat, @selector(layer));
    r267 = DYMsg(r266, @selector(setShadowOpacity:), r263);
    r268 = DYMsg(self->_nPolaroidBackMat, @selector(layer));
    r269 = DYMsg(r268, @selector(setShadowRadius:), r263);
    r270 = DYMsg(self->_nPolaroidBackMat, @selector(layer));
    r271 = DYMsg(r270, @selector(setShadowOffset:), r263);
    r272 = DYMsg(self->_nPolaroidBackMat, @selector(setHidden:), 1);
    r273 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_nPolaroidBackMat, self->_polaroidMatView);

label_0x166cb4: ;
    if (self->_nBadgePillLabel) goto label_0x166d98;
    r274 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_nBadgePillLabel = r274;
    r275 = DYMsg(self->_nBadgePillLabel, @selector(setText:), @"✿ 拾光手账");
    r276 = DYMsg(self->_nBadgePillLabel, @selector(setTextAlignment:), 1);
    r277 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r278 = DYMsg(self->_nBadgePillLabel, @selector(setFont:), r277);
    r279 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r277, v3, v4, v5);
    r280 = DYMsg(self->_nBadgePillLabel, @selector(setTextColor:), r279);
    r281 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r279, v3, v4, v5);
    r282 = DYMsg(self->_nBadgePillLabel, @selector(setBackgroundColor:), r281);
    r283 = DYMsg(self->_nBadgePillLabel, @selector(layer));
    r284 = DYMsg(r283, @selector(setCornerRadius:), 9.5);
    r285 = DYMsg(self->_nBadgePillLabel, @selector(setClipsToBounds:), 1);
    r286 = DYMsg(self->_nBadgePillLabel, @selector(setHidden:), 1);
    r287 = DYMsg(self, @selector(addSubview:), self->_nBadgePillLabel);

label_0x166d98: ;
    if (self->_nAuroraOuterHalo) goto label_0x166eec;
    r288 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_nAuroraOuterHalo = r288;
    r289 = DYMsg(self->_nAuroraOuterHalo, @selector(setUserInteractionEnabled:), 0);
    r290 = DYMsg(self->_nAuroraOuterHalo, @selector(setClipsToBounds:), 1);
    r291 = DYMsg(self->_nAuroraOuterHalo, @selector(setHidden:), 1);
    r292 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_nAuroraOuterGrad = r292;
    r293 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r294 = DYMsg(r293, @selector(CGColor));
    r295 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r296 = DYMsg(r295, @selector(CGColor));
    r297 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r298 = DYMsg(r297, @selector(CGColor));
    r299 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 3);
    r300 = DYMsg(self->_nAuroraOuterGrad, @selector(setColors:), r299);
    r301 = DYMsg(self->_nAuroraOuterGrad, @selector(setStartPoint:), r299);
    r302 = DYMsg(self->_nAuroraOuterGrad, @selector(setEndPoint:), r299);
    r303 = DYMsg(self->_nAuroraOuterHalo, @selector(layer));
    r304 = DYMsg(r303, @selector(addSublayer:), self->_nAuroraOuterGrad);
    r305 = DYMsg(self, @selector(insertSubview:belowSubview:), self->_nAuroraOuterHalo, self->_avatarControl);

label_0x166eec: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x166f00;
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
    r1 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), profileMode);
    if (!profileMode) goto label_0x166f54;
    r2 = DYMsg(self, @selector(ensureExtendedModeDecorViews));

label_0x166f54: ;
    r3 = DYMsg(r1, @selector(frameless));
    r4 = DYMsg(self->_bentoIdentityCard, @selector(setHidden:), r3);
    r5 = DYMsg(self->_bentoIdentityCard, @selector(setTransform:), &local_0x0);
    r6 = DYMsg(self->_bentoIdentityCard, @selector(layer));
    r7 = DYMsg(r6, @selector(setBorderWidth:), 0.0);
    r8 = DYMsg(r1, @selector(doubleTier));
    r9 = DYMsg(self->_secondTierCard, @selector(setHidden:), &local_0x0);
    r10 = DYMsg(r1, @selector(showBackDeck));
    r11 = DYMsg(self->_decorBackCard1, @selector(setHidden:), &local_0x0);
    r12 = DYMsg(r1, @selector(showBackDeck));
    r13 = DYMsg(self->_decorBackCard2, @selector(setHidden:), &local_0x0);
    r14 = DYMsg(r1, @selector(showPolaroidMat));
    r15 = DYMsg(self->_polaroidMatView, @selector(setHidden:), &local_0x0);
    r16 = DYMsg(r1, @selector(showVinylDisc));
    r17 = DYMsg(self->_vinylDiscView, @selector(setHidden:), &local_0x0);
    r18 = DYMsg(r1, @selector(topStamp));
    r19 = DYMsg(r18, @selector(length));
    r20 = DYMsg(self->_ticketTopStampLabel, @selector(setHidden:), (r19 == 0));
    r21 = DYMsg(r1, @selector(topStamp));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x167054;
    r23 = DYMsg(r1, @selector(topStamp));
    r24 = DYMsg(self->_ticketTopStampLabel, @selector(setText:), r23);

label_0x167054: ;
    r25 = DYMsg(r1, @selector(showBarcode));
    r26 = DYMsg(self->_ticketDashLayer, @selector(setHidden:), v2);
    r27 = DYMsg(r1, @selector(showBarcode));
    r28 = DYMsg(self->_ticketBarcodeView, @selector(setHidden:), v2);
    r29 = DYMsg(r1, @selector(spineText));
    r30 = DYMsg(r29, @selector(length));
    r31 = DYMsg(self->_verticalSpineLabel, @selector(setHidden:), (r30 == 0));
    r32 = DYMsg(r1, @selector(spineText));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x1670d8;
    r34 = DYMsg(r1, @selector(spineText));
    r35 = DYMsg(self->_verticalSpineLabel, @selector(setText:), r34);

label_0x1670d8: ;
    r36 = DYMsg(r1, @selector(showHairline));
    r37 = DYMsg(self->_hairlineDivider, @selector(setHidden:), v2);
    r38 = DYMsg(r1, @selector(showFilmHoles));
    r39 = DYMsg(self->_filmTopStrip, @selector(setHidden:), v2);
    r40 = DYMsg(r1, @selector(showFilmHoles));
    r41 = DYMsg(self->_filmBottomStrip, @selector(setHidden:), v2);
    r42 = DYMsg(self->_nCoverBannerView, @selector(setHidden:), (profileMode != 8));
    r43 = DYMsg(self->_nHudTopLabel, @selector(setHidden:), (profileMode != 9));
    r44 = DYMsg(self->_nHudBottomRulerLabel, @selector(setHidden:), (profileMode != 9));
    r45 = DYMsg(self->_nLeicaBracketsLayer, @selector(setHidden:), (profileMode != 9));
    r46 = DYMsg(self->_nGalleryPillarView, @selector(setHidden:), (profileMode != 10));
    r47 = DYMsg(self->_nSongSealLabel, @selector(setHidden:), (profileMode != 11));
    r48 = DYMsg(self->_nSongBioAccentBar, @selector(setHidden:), (profileMode != 11));
    r49 = DYMsg(self->_nDarkIslandPill, @selector(setHidden:), (profileMode != 12));
    r50 = DYMsg(self->_nPolaroidBackMat, @selector(setHidden:), (profileMode != 15));
    r51 = DYMsg(self->_nBadgePillLabel, @selector(setHidden:), (profileMode != 15));
    r52 = DYMsg(self->_nAuroraOuterHalo, @selector(setHidden:), ((profileMode - 0x12) < -2));
    if (profileMode != 8) goto label_0x167228;
    r53 = DYMsg(self->_snapshot, @selector(coverURL));
    r54 = DYMsg(r53, @selector(length));
    if (!r54) goto label_0x167224;
    if (!self->_nCoverImageView) goto label_0x167228;
    r55 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r56 = DYMsg(self->_snapshot, @selector(coverURL));
    r57 = DYMsg(r55, @selector(loadURL:placeholder:title:intoImageView:), r56, 0, @"", self->_nCoverImageView);

label_0x167228: ;
    r58 = DYMsg(self->_avatarControl, @selector(setTransform:), &local_0x0);
    r59 = DYMsg(self->_polaroidMatView, @selector(setTransform:), &local_0x0);
    r60 = DYMsg(self->_vinylDiscView, @selector(layer));
    r61 = DYMsg(r60, @selector(removeAnimationForKey:), @"tkks_vinyl_spin");
    r62 = DYMsg(r1, @selector(showVinylDisc));
    if (!r62) goto label_0x167304;
    if (!self->_vinylDiscView) goto label_0x167304;
    r63 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r64 = DYMsg(r63, @selector(setFromValue:), @(9007199261256542));
    r65 = DYMsg(r63, @selector(setToValue:), @(6.283185307179586));
    r66 = DYMsg(r63, @selector(setDuration:), @(6.283185307179586));
    r67 = DYMsg(r63, @selector(setRepeatCount:), @(6.283185307179586));
    r68 = DYMsg(r63, @selector(setRemovedOnCompletion:), 0);
    r69 = DYMsg(self->_vinylDiscView, @selector(layer));
    r70 = DYMsg(r69, @selector(addAnimation:forKey:), r63, @"tkks_vinyl_spin");
    r71 = DYMsg(r1, @selector(archetype));
    if (r71 == 1) goto label_0x16733c;
    r72 = DYMsg(r1, @selector(archetype));
    if (r72 == 3) goto label_0x16733c;
    r73 = DYMsg(r1, @selector(archetype));
    r74 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r75 = DYMsg(r74, @selector(hiddenProfileElements));
    r76 = DYMsg(r1, @selector(centeredText));
    if (r71 == 1) goto label_0x167374;
    if (!r76) goto label_0x167374;

label_0x167374: ;
    r77 = DYMsg(self->_avatarPlusBadge, @selector(setHidden:), v2);
    r78 = DYMsg(self->_editPillCard, @selector(setHidden:), v2);
    r79 = DYMsg(self->_accountSwitchCard, @selector(setHidden:), v2);
    if (profileMode != 8) goto label_0x1673bc;
    goto label_0x16742c;

label_0x1673bc: ;
    if (profileMode != 11) goto label_0x167420;
    r80 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), @"STSongti-SC-Bold", v3);
    if (r80) goto label_0x167404;
    r81 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"STSongti-SC-Bold", v3);

label_0x167404: ;
    r82 = DYMsg(self->_nicknameLabel, @selector(setFont:), r81);
    if (r80) goto label_0x16744c;
    goto label_0x16744c;

label_0x167420: ;

label_0x16742c: ;
    r83 = DYMsg(v0, @selector(systemFontOfSize:weight:), v2, v3);
    r84 = DYMsg(self->_nicknameLabel, @selector(setFont:), r83);
    r85 = DYMsg(self->_editPillCard, @selector(setCornerRadius:), 16);
    r86 = DYMsg(self->_editPillButton, @selector(setTitle:forState:), ((r71 != 1) ? DYVal(@"编辑" ) : DYVal(@"编辑资料")), 0);
    r87 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r71 != 1) ? DYVal(@"编辑" ) : DYVal(@"编辑资料")), 0);
    r88 = DYMsg(self->_editPillButton, @selector(titleLabel));
    r89 = DYMsg(r88, @selector(setFont:), r87);
    r90 = DYMsg(self, @selector(refreshAppearance));
    r91 = DYMsg(self, @selector(setNeedsLayout));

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
    DYMsg(v0, @selector(updateComponentVisibility));
    return;
}

// [0x167524..0x167778]
- (void)updateComponentVisibility {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2;
    r1 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_profileMode);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(hiddenProfileElements));
    r4 = DYMsg(r1, @selector(centeredText));
    if (!r4) goto label_0x16759c;
    r5 = DYMsg(r1, @selector(archetype));
    goto label_0x1675a0;

label_0x16759c: ;

label_0x1675a0: ;
    r6 = DYMsg(self->_avatarPlusBadge, @selector(setHidden:), v2);
    r7 = DYMsg(self->_editPillCard, @selector(setHidden:), v2);
    r8 = DYMsg(self->_accountSwitchCard, @selector(setHidden:), v2);
    if ((self->_visibleComponents & 1)) goto label_0x1675e0;
    goto label_0x167600;

label_0x1675e0: ;
    r9 = DYMsg(self->_snapshot, @selector(douyinID));
    r10 = DYMsg(r9, @selector(length));

label_0x167600: ;
    r11 = DYMsg(self->_douyinIDLabel, @selector(setHidden:), v2);
    if (!(self->_visibleComponents & 1)) goto label_0x167614;

label_0x167614: ;
    if (((self->_visibleComponents >> 1) & 1)) goto label_0x167624;
    goto label_0x167644;

label_0x167624: ;
    r12 = DYMsg(self->_snapshot, @selector(signature));
    r13 = DYMsg(r12, @selector(length));

label_0x167644: ;
    r14 = DYMsg(self->_bioView, @selector(setHidden:), v2);
    if (!((self->_visibleComponents >> 1) & 1)) goto label_0x167658;

label_0x167658: ;
    if (((self->_visibleComponents >> 2) & 1)) goto label_0x167668;
    goto label_0x167688;

label_0x167668: ;
    r15 = DYMsg(self->_snapshot, @selector(locationText));
    r16 = DYMsg(r15, @selector(length));

label_0x167688: ;
    r17 = DYMsg(self->_locationCard, @selector(setHidden:), v2);
    if (!((self->_visibleComponents >> 2) & 1)) goto label_0x16769c;

label_0x16769c: ;

label_0x1676b4: ;
    r18 = DYMsg(self->_statControls, @selector(count));
    if (0 >= r18) goto label_0x167700;
    r19 = DYMsg(self->_statControls, @selector(objectAtIndexedSubscript:), 0);
    r20 = DYMsg(r19, @selector(setHidden:), (0 == r18));
    goto label_0x1676b4;

label_0x167700: ;
    self->_visibleStatCount = ((0 == r18) ? 0 : (0 + 1));
    r21 = DYMsg(self->_statsCard, @selector(setHidden:), (((0 == r18) ? 0 : (0 + 1)) == 0));
    r22 = DYMsg(self->_statDividers, @selector(count));
    if (0 >= r22) goto label_0x167768;
    r23 = DYMsg(self->_statDividers, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(r23, @selector(setHidden:), ((0 + 1) >= ((0 == r18) ? 0 : (0 + 1))));
    goto label_0x167728;
    r25 = DYMsg(self, @selector(setNeedsLayout));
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
    r1 = DYMsg(self->_snapshot, @selector(signature));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x167804;
    if (!(self->_lightBackdrop & 1)) goto label_0x167828;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x167874;
    r4 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:), @"");
    r5 = DYMsg(self->_bioView, @selector(setAttributedText:), r4);
    goto label_0x167a90;

label_0x167828: ;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x167874: ;
    r7 = hook_or_fn_0x13eb58(2);
    r8 = hook_or_fn_0x13ebe0(2, 2);
    r9 = hook_or_fn_0x13ebe0(2, 2);
    if (!(self->_lightBackdrop & 1)) goto label_0x167904;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x167928;

label_0x167904: ;
    r11 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r12 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_profileMode);
    r13 = DYMsg(r12, @selector(centeredText));
    r14 = DYMsg(self->_douyinIDLabel, @selector(setTextAlignment:), r13);
    r15 = DYMsg(DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(alloc)), @selector(init));
    r16 = DYMsg(r15, @selector(setAlignment:), r13);
    r17 = DYMsg(r15, @selector(setLineSpacing:), r13);
    r18 = DYMsg(r15, @selector(setLineBreakMode:), 0);
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x50, 3);
    r20 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r1, r19);
    r21 = DYMsg(self->_snapshot, @selector(signatureLinks));
    r22 = DYMsg(r21, @selector(enumerateKeysAndObjectsUsingBlock:), &local_0x18);
    r23 = DYMsg(self->_bioView, @selector(setAttributedText:), r20);
    r24 = DYMsg(self->_bioView, @selector(applyLegibleShadowOpacity:radius:), r20, r19);

label_0x167a90: ;
    if (stack_chk_guard != v8) goto label_0x167aa8;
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
    r1 = DYMsg(applySnapshot, @selector(nickname));
    r2 = DYMsg(applySnapshot, @selector(douyinID));
    r3 = DYMsg(applySnapshot, @selector(signature));
    r4 = DYMsg(applySnapshot, @selector(locationText));
    r5 = DYMsg(applySnapshot, @selector(avatarURL));
    r6 = DYMsg(applySnapshot, @selector(praiseText));
    r7 = DYMsg(applySnapshot, @selector(mutualText));
    r8 = DYMsg(applySnapshot, @selector(followingText));
    r9 = DYMsg(applySnapshot, @selector(followerText));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@|%@|%@|%@|%@|%@|%@|%@");
    r11 = DYMsg(self->_snapshot, @selector(signatureLinks));
    r12 = DYMsg(applySnapshot, @selector(signatureLinks));
    r13 = DYMsg(((r11 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r11)), @selector(isEqualToDictionary:), ((r12 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r12)));
    if (!r13) goto label_0x167ccc;
    if (!self->_appliedSnapshotSignature) goto label_0x167ccc;
    r14 = DYMsg(self->_appliedSnapshotSignature, @selector(isEqualToString:), r10);
    if (!r14) goto label_0x167ccc;
    r15 = DYMsg(self->_avatarImageView, @selector(image));
    if (!r15) goto label_0x167ccc;
    self->_snapshot = applySnapshot;
    goto label_0x168154;
    self->_appliedSnapshotSignature = r10;
    self->_snapshot = applySnapshot;
    r16 = DYMsg(applySnapshot, @selector(nickname));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x167d14;
    r18 = DYMsg(applySnapshot, @selector(nickname));
    goto label_0x167d1c;

label_0x167d14: ;
    r19 = DYMsg(self->_nicknameLabel, @selector(setText:), @"抖音用户");
    r20 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r21 = DYMsg(r20, @selector(namedImageForKey:), @"profile_self_avatar");
    if (!r21) goto label_0x167d74;
    goto label_0x167d9c;

label_0x167d74: ;
    r22 = DYMsg(applySnapshot, @selector(avatarURL));
    r23 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(cachedDouyinImageForURLString:), r22);
    if (!r23) goto label_0x167db4;
    goto label_0x167dd4;

label_0x167db4: ;
    r24 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(softAvatarPlaceholderOfSize:), v2);

label_0x167dd4: ;
    r25 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r26 = DYMsg(applySnapshot, @selector(avatarURL));
    r27 = DYMsg(r25, @selector(loadURL:placeholder:title:intoImageView:), r26, r24, @"", self->_avatarImageView);
    r28 = DYMsg(applySnapshot, @selector(avatarURL));
    r29 = DYMsg(r28, @selector(length));
    if (r23) goto label_0x167e98;
    if (!r29) goto label_0x167e98;
    *(v29 - 0x88) = /* weak */ self;
    r30 = DYCallSDK(dispatch_time, 0, 0x47868c00, r26, r24);
    r31 = DYCallSDK(dispatch_after, r30, dispatch_main_q, &local_0xa8, r24);

label_0x167e98: ;
    r32 = DYMsg(applySnapshot, @selector(douyinID));
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x167ef4;
    r34 = DYMsg(applySnapshot, @selector(douyinID));
    r35 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号 %@");
    goto label_0x167ef8;

label_0x167ef4: ;

label_0x167ef8: ;
    r36 = DYMsg(self->_douyinIDLabel, @selector(setText:), 0);
    if (!r33) goto label_0x167f10;
    r37 = DYMsg(applySnapshot, @selector(locationText));
    r38 = DYMsg(self->_locationLabel, @selector(setText:), r37);
    r39 = DYMsg(self, @selector(updateProfileBio));
    r40 = DYMsg(applySnapshot, @selector(praiseText));
    r41 = DYMsg(r40, @selector(length));
    if (!r41) goto label_0x167f78;
    r42 = DYMsg(applySnapshot, @selector(praiseText));
    goto label_0x167f80;

label_0x167f78: ;

label_0x167f80: ;
    r43 = DYMsg(applySnapshot, @selector(mutualText));
    r44 = DYMsg(r43, @selector(length));
    if (!r44) goto label_0x167fb8;
    r45 = DYMsg(applySnapshot, @selector(mutualText));
    goto label_0x167fc0;

label_0x167fb8: ;

label_0x167fc0: ;
    r46 = DYMsg(applySnapshot, @selector(followingText));
    r47 = DYMsg(r46, @selector(length));
    if (!r47) goto label_0x167ffc;
    r48 = DYMsg(applySnapshot, @selector(followingText));
    goto label_0x168004;

label_0x167ffc: ;

label_0x168004: ;
    r49 = DYMsg(applySnapshot, @selector(followerText));
    r50 = DYMsg(r49, @selector(length));
    if (!r50) goto label_0x168040;
    r51 = DYMsg(applySnapshot, @selector(followerText));
    goto label_0x168048;

label_0x168040: ;

label_0x168048: ;
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    if (!r50) goto label_0x16806c;
    if (!r47) goto label_0x168078;
    if (!r44) goto label_0x168084;
    if (!r41) goto label_0x168094;
    r53 = DYMsg(r52, @selector(count));
    r54 = DYMsg(self->_statValueLabels, @selector(count));
    if (0 >= ((r53 < r54) ? DYVal(r53 ) : DYVal(r54))) goto label_0x168138;
    r55 = DYMsg(r52, @selector(objectAtIndexedSubscript:), 0);
    r56 = DYMsg(self->_statValueLabels, @selector(objectAtIndexedSubscript:), 0);
    r57 = DYMsg(r56, @selector(setText:), r55);
    r58 = DYMsg(r52, @selector(objectAtIndexedSubscript:), 0);
    r59 = DYMsg(self->_statControls, @selector(objectAtIndexedSubscript:), 0);
    r60 = DYMsg(r59, @selector(setAccessibilityValue:), r58);
    goto label_0x1680a4;

label_0x168138: ;
    r61 = DYMsg(self, @selector(updateComponentVisibility));
    if (stack_chk_guard != v8) goto label_0x16816c;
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
    DYMsg(v0, @selector(setLightBackdrop:), 0);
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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), lightBackdrop, v3, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), lightBackdrop, v3, v4, v5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), lightBackdrop, v3, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), lightBackdrop, v3, v4, v5);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), lightBackdrop, v3, v4, v5);
    goto label_0x1683d4;

label_0x168308: ;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x1683d4: ;
    r10 = DYMsg(self->_nicknameLabel, @selector(setTextColor:), r6);
    r11 = DYMsg(self->_nicknameLabel, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowOpacity:), r6);
    r13 = DYMsg(self->_editPillButton, @selector(setTitleColor:forState:), r8, 0);
    r14 = hook_or_fn_0x13eb58(r8, 2, r8, 0);
    r15 = DYMsg(self->_accountSwitchButton, @selector(setTintColor:), r14);
    r16 = DYMsg(self->_accountSwitchButton, @selector(setTitleColor:forState:), r8, 0);
    r17 = DYMsg(self->_avatarPlusLabel, @selector(setTextColor:), r8);
    r18 = DYMsg(self->_douyinIDLabel, @selector(setTextColor:), r7);
    r19 = DYMsg(self->_douyinIDLabel, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowOpacity:), r7);
    r21 = DYMsg(self, @selector(updateProfileBio));
    r22 = DYMsg(self->_locationLabel, @selector(setTextColor:), r8);
    r23 = DYMsg(self->_statValueLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x540, 16);
    if (!r23) goto label_0x1685a0;

label_0x168530: ;

label_0x168534: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x168544;
    r24 = DYCallSDK(objc_enumerationMutation, self->_statValueLabels);

label_0x168544: ;
    r25 = DYMsg(v8[0], @selector(setTextColor:), r6);
    if (!lightBackdrop) goto label_0x168578;
    r26 = DYMsg(v8[0], @selector(layer));
    r27 = DYMsg(r26, @selector(setShadowOpacity:), r6);
    goto label_0x168580;
    r28 = hook_or_fn_0x16f074(r26, r6);
    if ((0 + 1) < r23) goto label_0x168534;
    r29 = DYMsg(self->_statValueLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x540, 16);
    if (r29) goto label_0x168530;
    r30 = DYMsg(self->_statTitleLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x4c0, 16);
    if (!r30) goto label_0x168668;

label_0x1685f8: ;

label_0x168600: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x168610;
    r31 = DYCallSDK(objc_enumerationMutation, self->_statTitleLabels);

label_0x168610: ;
    r32 = DYMsg(v8[0], @selector(setTextColor:), r7);
    if (!lightBackdrop) goto label_0x168644;
    r33 = DYMsg(v8[0], @selector(layer));
    r34 = DYMsg(r33, @selector(setShadowOpacity:), r7);
    goto label_0x16864c;
    r35 = hook_or_fn_0x16f074(r33, r7);
    if ((0 + 1) < r30) goto label_0x168600;
    r36 = DYMsg(self->_statTitleLabels, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x4c0, 16);
    if (r36) goto label_0x1685f8;
    r37 = DYMsg(self->_statDividers, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x440, 16);
    if (!r37) goto label_0x1686d8;

label_0x16869c: ;

label_0x1686a0: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x1686b0;
    r38 = DYCallSDK(objc_enumerationMutation, self->_statDividers);

label_0x1686b0: ;
    r39 = DYMsg(v8[0], @selector(setBackgroundColor:), r9);
    if ((0 + 1) < r37) goto label_0x1686a0;
    r40 = DYMsg(self->_statDividers, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x440, 16);
    if (r40) goto label_0x16869c;
    r41 = DYMsg(self->_statsCard, @selector(setReadabilityFillColor:), 0);
    r42 = DYMsg(self->_statsCard, @selector(setReadabilityBorderColor:), 0);
    r43 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x398, 5);
    r44 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x3c0, 16);
    if (!r44) goto label_0x1687b8;

label_0x168774: ;

label_0x168778: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x168788;
    r45 = DYCallSDK(objc_enumerationMutation, r43);

label_0x168788: ;
    r46 = DYMsg(v8[0], @selector(setGlassTintColor:), 0);
    r47 = DYMsg(v8[0], @selector(refreshGlassAppearance));
    if ((0 + 1) < r44) goto label_0x168778;
    r48 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x3c0, 16);
    if (r48) goto label_0x168774;
    r49 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r50 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_profileMode);
    r51 = DYMsg(r50, @selector(showOrbitalGlow));
    if (!r51) goto label_0x16881c;
    r52 = DYMsg(self->_statsCard, @selector(isHidden));
    if (!(r52 & 1)) goto label_0x168828;
    goto label_0x168834;

label_0x16881c: ;
    goto label_0x168834;

label_0x168828: ;
    r53 = DYMsg(r49, @selector(profileStatsGlowEnabled));

label_0x168834: ;
    r54 = DYMsg(r49, @selector(profileStatsGlowSpeed));
    r55 = DYMsg(self->_statsOrbitalGlowView, @selector(syncWithEnabled:speed:lightBackdrop:), r53, lightBackdrop, v4);
    if (!self->_bentoIdentityCard) goto label_0x168980;
    r56 = DYMsg(self->_bentoIdentityCard, @selector(isHidden));
    if ((r56 & 1)) goto label_0x168980;
    if (!lightBackdrop) goto label_0x168888;
    r57 = DYMsg(r50, @selector(tintLight));
    goto label_0x168898;

label_0x168888: ;
    r58 = DYMsg(r50, @selector(tintDark));

label_0x168898: ;
    r59 = DYMsg(self->_bentoIdentityCard, @selector(setGlassTintColor:), v0);
    if (!(lightBackdrop & 1)) goto label_0x1688cc;
    r60 = DYMsg(self->_bentoIdentityCard, @selector(refreshGlassAppearance));
    r61 = DYMsg(r50, @selector(borderLight));
    goto label_0x1688e4;

label_0x1688cc: ;
    r62 = DYMsg(self->_bentoIdentityCard, @selector(refreshGlassAppearance));
    r63 = DYMsg(r50, @selector(borderDark));
    if (!r63) goto label_0x16893c;
    r64 = DYMsg(r50, @selector(borderWidth));
    if (d0 <= 0.0) goto label_0x168910;
    r65 = DYMsg(r50, @selector(borderWidth));

label_0x168910: ;
    r66 = DYMsg(self->_bentoIdentityCard, @selector(layer));
    r67 = DYMsg(r66, @selector(setBorderWidth:), d0);
    r68 = DYMsg(r63, @selector(CGColor));
    goto label_0x16895c;

label_0x16893c: ;
    r69 = DYMsg(self->_bentoIdentityCard, @selector(layer));
    r70 = DYMsg(r69, @selector(setBorderWidth:), 0.0);

label_0x16895c: ;
    r71 = DYMsg(self->_bentoIdentityCard, @selector(layer));
    r72 = DYMsg(r71, @selector(setBorderColor:), 0);

label_0x168980: ;
    if (!self->_secondTierCard) goto label_0x1689e4;
    r73 = DYMsg(self->_secondTierCard, @selector(isHidden));
    if ((r73 & 1)) goto label_0x1689e4;
    if (!lightBackdrop) goto label_0x1689b8;
    r74 = DYMsg(r50, @selector(tintLight));
    goto label_0x1689c8;

label_0x1689b8: ;
    r75 = DYMsg(r50, @selector(tintDark));

label_0x1689c8: ;
    r76 = DYMsg(self->_secondTierCard, @selector(setGlassTintColor:), v0);
    r77 = DYMsg(self->_secondTierCard, @selector(refreshGlassAppearance));

label_0x1689e4: ;
    if (!self->_decorBackCard1) goto label_0x168a68;
    r78 = DYMsg(self->_decorBackCard1, @selector(isHidden));
    if ((r78 & 1)) goto label_0x168a68;
    if (!lightBackdrop) goto label_0x168a28;
    goto label_0x168a40;

label_0x168a28: ;

label_0x168a40: ;
    r79 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r80 = DYMsg(self->_decorBackCard1, @selector(setGlassTintColor:), r79);
    r81 = DYMsg(self->_decorBackCard1, @selector(refreshGlassAppearance));

label_0x168a68: ;
    if (!self->_decorBackCard2) goto label_0x168af0;
    r82 = DYMsg(self->_decorBackCard2, @selector(isHidden));
    if ((r82 & 1)) goto label_0x168af0;
    if (!lightBackdrop) goto label_0x168aa8;
    goto label_0x168ac8;

label_0x168aa8: ;

label_0x168ac8: ;
    r83 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r84 = DYMsg(self->_decorBackCard2, @selector(setGlassTintColor:), r83);
    r85 = DYMsg(self->_decorBackCard2, @selector(refreshGlassAppearance));

label_0x168af0: ;
    if (self->_profileMode != 9) goto label_0x168b2c;
    r86 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x168ba8;

label_0x168b2c: ;
    if (self->_profileMode == 8) goto label_0x168b70;
    if (self->_profileMode != 16) goto label_0x168b9c;
    r87 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x168ba8;

label_0x168b70: ;
    r88 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x168ba8;

label_0x168b9c: ;

label_0x168ba8: ;
    r89 = DYMsg(self->_ticketTopStampLabel, @selector(setTextColor:), r7);
    if (!0) goto label_0x168bc4;

label_0x168bc4: ;
    if (!0) goto label_0x168bcc;

label_0x168bcc: ;
    if (self->_profileMode != 9) goto label_0x168bdc;

label_0x168bdc: ;
    if (self->_profileMode > 12) goto label_0x168c50;
    if (self->_profileMode == 12) goto label_0x168c50;
    r90 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r91 = DYMsg(self->_nicknameLabel, @selector(setTextColor:), r90);
    r92 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r90, v3);
    r93 = DYMsg(self->_douyinIDLabel, @selector(setTextColor:), r92);

label_0x168c50: ;
    r94 = DYMsg(self->_nHudTopLabel, @selector(setTextColor:), r7);
    r95 = DYMsg(self->_nHudBottomRulerLabel, @selector(setTextColor:), r7);
    r96 = DYMsg(self->_verticalSpineLabel, @selector(setTextColor:), r7);
    r97 = DYMsg(r9, @selector(CGColor));
    r98 = DYMsg(self->_ticketDashLayer, @selector(setStrokeColor:), r97);
    r99 = DYMsg(self->_hairlineDivider, @selector(setBackgroundColor:), r9);
    if (!(lightBackdrop & 1)) goto label_0x168cdc;
    r100 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r9, v3, v4, v5);
    goto label_0x168cfc;

label_0x168cdc: ;
    r101 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r102 = DYMsg(self->_filmTopStrip, @selector(subviews));
    r103 = DYMsg(r102, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x318, 16);
    if (!r103) goto label_0x168d74;

label_0x168d3c: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x168d4c;
    r104 = DYCallSDK(objc_enumerationMutation, r102);

label_0x168d4c: ;
    r105 = DYMsg(v8[0], @selector(setBackgroundColor:), r101);
    if ((0 + 1) < r103) goto label_0x168d40;
    r106 = DYMsg(r102, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x318, 16);
    if (r106) goto label_0x168d3c;
    r107 = DYMsg(self->_filmBottomStrip, @selector(subviews));
    r108 = DYMsg(r107, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x298, 16);
    if (!r108) goto label_0x168de8;

label_0x168db0: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x168dc0;
    r109 = DYCallSDK(objc_enumerationMutation, r107);

label_0x168dc0: ;
    r110 = DYMsg(v8[0], @selector(setBackgroundColor:), r101);
    if ((0 + 1) < r108) goto label_0x168db4;
    r111 = DYMsg(r107, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x298, 16);
    if (r111) goto label_0x168db0;
    r112 = DYMsg(self->_ticketBarcodeView, @selector(subviews));
    r113 = DYMsg(r112, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x218, 16);
    if (!r113) goto label_0x168eb4;

label_0x168e48: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x168e58;
    r114 = DYCallSDK(objc_enumerationMutation, r112);

label_0x168e58: ;
    if (!lightBackdrop) goto label_0x168e7c;
    r115 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x168e8c;
    r116 = DYMsg(r115, @selector(colorWithWhite:alpha:), v2, v3);
    r117 = DYMsg(v8[0], @selector(setBackgroundColor:), r116);
    if ((0 + 1) < r113) goto label_0x168e4c;
    r118 = DYMsg(r112, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x218, 16);
    if (r118) goto label_0x168e48;
    r119 = hook_or_fn_0x13ee10(self, 2, &local_0x50, &local_0x218);
    r120 = hook_or_fn_0x13ee10(self->_statsCard, 3, &local_0x50, &local_0x218);
    if (stack_chk_guard != 0) goto label_0x168f04;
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
    r1 = DYMsg(self, @selector(updateComponentVisibility));
    DYMsg(self, @selector(setLightBackdrop:), self->_lightBackdrop);
    return;
}

// [0x168f38..0x1690ec]
- (double)preferredHeightForWidth:(double)preferredHeightForWidth safeAreaTop:(double)safeAreaTop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v4, v5;
    double d0 = 0.0, d8 = 0.0;
    if (d8 > 100) goto label_0x168f78;
    r1 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r2 = DYMsg(r1, @selector(bounds));
    if ((self->_profileMode - 8) > 9) goto label_0x168fac;
    r3 = DYMsg(self, @selector(layoutBespokeNMode:width:topInset:applyFrames:), self->_profileMode, 0, v4, v5);
    goto label_0x1690e4;
    r4 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_profileMode);
    r5 = DYMsg(r4, @selector(archetype));
    if (r5 != 1) goto label_0x168fdc;
    r6 = DYMsg(self, @selector(layoutBentoForWidth:topInset:applyFrames:), 0, 0, v4);
    goto label_0x1690d8;

label_0x168fdc: ;
    if (!self->_profileMode) goto label_0x168ff4;
    r7 = DYMsg(self, @selector(layoutExtendedMode:width:topInset:applyFrames:), self->_profileMode, 0, v4, v5);
    goto label_0x1690d8;

label_0x168ff4: ;
    r8 = DYMsg(self->_douyinIDLabel, @selector(isHidden));
    if ((r8 & 1)) goto label_0x169034;
    r9 = DYMsg(self->_douyinIDLabel, @selector(text));
    r10 = DYMsg(r9, @selector(length));
    r11 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r11 & 1)) goto label_0x169078;
    r12 = DYMsg(self->_bioView, @selector(attributedText));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x169078;
    r14 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x169078: ;
    r15 = DYMsg(self->_locationCard, @selector(isHidden));
    if ((r15 & 1)) goto label_0x1690b4;
    r16 = DYMsg(self->_locationLabel, @selector(text));
    r17 = DYMsg(r16, @selector(length));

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileEditorialHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 > 10) goto label_0x169700;
    r3 = DYMsg(self, @selector(window));
    if (!r3) goto label_0x169190;
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(r4, @selector(safeAreaInsets));
    if (d9 <= 20) goto label_0x169190;
    r6 = DYMsg(self, @selector(window));
    r7 = DYMsg(r6, @selector(safeAreaInsets));
    goto label_0x1691ac;

label_0x169190: ;
    if (!self) goto label_0x1691b8;
    r8 = DYMsg(self, @selector(safeAreaInsets));
    if (d0 <= 20) goto label_0x1691b8;
    r9 = DYMsg(self, @selector(safeAreaInsets));

label_0x1691ac: ;
    if (d9 > 20) goto label_0x169338;

label_0x1691b8: ;
    r10 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r11 = DYMsg(r10, @selector(connectedScenes));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (!r12) goto label_0x169330;

label_0x169204: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x169214;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r14);
    if (!(r15 & 1)) goto label_0x169318;
    r16 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r17) goto label_0x16929c;

label_0x169250: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x169260;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x169260: ;
    r19 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r19) goto label_0x16927c;
    r20 = DYMsg(v8[0], @selector(safeAreaInsets));
    if (d0 > d11) goto label_0x169294;
    if ((0 + 1) < r17) goto label_0x169254;
    r21 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r21) goto label_0x169250;
    goto label_0x16929c;
    r22 = DYMsg(v8[0], @selector(safeAreaInsets));
    if (d9 > d11) goto label_0x16930c;
    r23 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r24 = DYMsg(r23, @selector(firstObject));
    r25 = DYMsg(r24, @selector(safeAreaInsets));
    if (d10 <= d11) goto label_0x16930c;
    r26 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r27 = DYMsg(r26, @selector(firstObject));
    r28 = DYMsg(r27, @selector(safeAreaInsets));
    if (d9 > d11) goto label_0x169330;
    if ((0 + 1) < r12) goto label_0x169208;
    r29 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (r29) goto label_0x169204;

label_0x169338: ;
    if (d9 <= 20) goto label_0x169350;
    g_data_0x88b9e8 = d9;
    goto label_0x169364;

label_0x169350: ;
    if ((self->_profileMode - 8) > 9) goto label_0x169398;
    r30 = DYMsg(self, @selector(layoutBespokeNMode:width:topInset:applyFrames:), self->_profileMode, 1, v4, v5);
    goto label_0x169700;
    r31 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_profileMode);
    r32 = DYMsg(r31, @selector(archetype));
    if (r32 != 1) goto label_0x169440;
    r33 = DYMsg(self, @selector(layoutBentoForWidth:topInset:applyFrames:), 1, 1, v4);
    r34 = DYMsg(r31, @selector(cardCornerRadius));
    r35 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 60);
    r36 = DYMsg(r31, @selector(avatarCornerRatio));
    if (60 <= 0.45) goto label_0x1696fc;
    r37 = DYMsg(self->_avatarControl, @selector(bounds));
    r38 = DYMsg(r31, @selector(avatarCornerRatio));
    r39 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), ((60 * d8) + 2));
    r40 = DYMsg(self->_avatarImageView, @selector(layer));
    r41 = DYMsg(r40, @selector(setCornerRadius:), ((60 * d8) + 2));
    goto label_0x1696fc;

label_0x169440: ;
    if (!self[r40]) goto label_0x169458;
    r42 = DYMsg(self, @selector(layoutExtendedMode:width:topInset:applyFrames:), self[r40], 1, v4, v5);
    goto label_0x1696fc;

label_0x169458: ;
    r43 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r44 = DYMsg(self->_avatarControl, @selector(frame));
    r45 = DYCallSDK(CGRectGetMaxY, r44);
    r46 = DYMsg((*&(self->_accountSwitchCard)), @selector(isHidden));
    r47 = DYMsg((*&(self->_editPillCard)), @selector(isHidden));
    if (!r47) goto label_0x16952c;
    r48 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r49 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d8 - (d10 + (d13 + 92))) * 0.5), 28, 92, 26));
    if (d10 <= 0.0) goto label_0x1695cc;
    r50 = DYMsg(self->_nicknameLabel, @selector(frame));
    r51 = DYCallSDK(CGRectGetMaxX, r50);
    goto label_0x1695c4;

label_0x16952c: ;
    r52 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r53 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d8 - (((d10 + (d13 + d2)) + 8) + 46)) * d12), 46, d2, 26));
    r54 = DYMsg(self->_nicknameLabel, @selector(frame));
    r55 = DYCallSDK(CGRectGetMaxX, r54);
    if (d10 <= 0.0) goto label_0x1695b0;
    r56 = DYMsg((*&(self->_accountSwitchCard)), @selector(setFrame:), CGRectMake((((d8 - (((d10 + (d13 + d2)) + 8) + 46)) * d12) + 4), (26 - d10), 0.5, 26));
    r57 = DYMsg((*&(self->_accountSwitchCard)), @selector(frame));
    r58 = DYCallSDK(CGRectGetMaxX, r57);

label_0x1695b0: ;

label_0x1695c4: ;
    r59 = DYMsg((*&(self->_editPillCard)), @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r60 = DYMsg(self->_nicknameLabel, @selector(frame));
    r61 = DYCallSDK(CGRectGetMaxY, r60);
    r62 = DYMsg(self->_douyinIDLabel, @selector(isHidden));
    if ((r62 & 1)) goto label_0x169610;
    r63 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(24, (d9 + 4), (d8 + -48), 16));
    r64 = DYMsg(self->_douyinIDLabel, @selector(frame));
    r65 = DYCallSDK(CGRectGetMaxY, r64);

label_0x169610: ;
    r66 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r66 & 1)) goto label_0x169670;
    r67 = DYMsg(self->_bioView, @selector(attributedText));
    r68 = DYMsg(r67, @selector(length));
    if (!r68) goto label_0x169670;
    r69 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);
    r70 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, d1, d2, d3));
    r71 = DYMsg(self->_bioView, @selector(frame));
    r72 = DYCallSDK(CGRectGetMaxY, r71);

label_0x169670: ;
    r73 = DYMsg(self->_locationCard, @selector(isHidden));
    if ((r73 & 1)) goto label_0x1696d0;
    r74 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r75 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(((d8 - d2) * 0.5), 0.5, d2, 24));
    r76 = DYMsg(self->_locationCard, @selector(frame));
    r77 = DYCallSDK(CGRectGetMaxY, r76);

label_0x1696d0: ;
    if (!self->_visibleStatCount) goto label_0x1696fc;
    r78 = DYMsg(self, @selector(layoutProfileStats:vertically:), 0, v3);
    if (stack_chk_guard != 0x404e000000000000) goto label_0x169714;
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
    r1 = DYCallSDK(CGRectGetWidth, self, v30, layoutProfileAvatar);
    r2 = DYMsg(self->_avatarControl, @selector(setFrame:), CGRectMake(layoutProfileAvatar, d1, d2, d3));
    r3 = DYMsg(self->_avatarControl, @selector(bounds));
    r4 = DYMsg(self->_avatarRingView, @selector(setFrame:), CGRectMake(layoutProfileAvatar, d1, d2, d3));
    r5 = DYMsg(self->_avatarRingView, @selector(bounds));
    r6 = DYMsg(self->_avatarRingGradient, @selector(setFrame:), CGRectMake(layoutProfileAvatar, d1, d2, d3));
    r7 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), (d12 * 0.5));
    r8 = DYMsg(self->_avatarRingView, @selector(bounds));
    r9 = DYCallSDK(CGRectInset, r8, v30, layoutProfileAvatar);
    r10 = DYMsg(self->_avatarImageView, @selector(setFrame:), CGRectMake((d12 * 0.5), d1, d2, d3));
    r11 = DYMsg(self->_avatarImageView, @selector(bounds));
    r12 = DYMsg(self->_avatarImageView, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerRadius:), (d12 * 0.5));
    r14 = DYCallSDK(CGRectGetMaxX, r12, v30, layoutProfileAvatar);
    r15 = DYCallSDK(CGRectGetMaxY, r14, v30, layoutProfileAvatar);
    DYMsg(self->_avatarPlusBadge, @selector(setFrame:), CGRectMake((d12 * 0.5), ((d12 * 0.5) + -24), 24, 24));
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
    r1 = DYCallSDK(CGRectGetHeight, self, v30, layoutProfileStats, vertically);

label_0x169844: ;
    r2 = DYMsg(self->_statsCard, @selector(cornerRadius));
    if (d0 <= 0.2) goto label_0x169870;
    r3 = DYMsg(self->_statsCard, @selector(setCornerRadius:), d0);

label_0x169870: ;
    r4 = DYMsg(self->_statsCard, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(self->_statsOrbitalGlowView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYMsg(self->_statsCard, @selector(cornerRadius));
    r7 = DYMsg(self->_statsOrbitalGlowView, @selector(setCornerRadius:), d0);
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), self->_profileMode);
    if ((layoutProfileStats & 1)) goto label_0x1698e8;
    r10 = DYMsg(r9, @selector(showOrbitalGlow));
    if (!r10) goto label_0x1698e8;
    r11 = DYMsg(self->_statsCard, @selector(isHidden));
    if (!(r11 & 1)) goto label_0x169b78;

label_0x1698e8: ;

label_0x1698ec: ;
    r12 = DYMsg(r8, @selector(profileStatsGlowSpeed));
    r13 = DYMsg(self->_statsOrbitalGlowView, @selector(syncWithEnabled:speed:lightBackdrop:), 0, self->_lightBackdrop, v4);
    r14 = DYCallSDK(CGRectGetWidth, r13, 0, self->_lightBackdrop);
    r15 = DYCallSDK(CGRectGetHeight, r14, 0, self->_lightBackdrop);
    r16 = DYMsg(self->_statControls, @selector(count));
    if (0 >= r16) goto label_0x169b18;
    r17 = DYMsg(self->_statControls, @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg(r17, @selector(isHidden));
    if ((r18 & 1)) goto label_0x169b0c;
    r19 = DYMsg(self->_statTitleLabels, @selector(objectAtIndexedSubscript:), 0);
    r20 = DYMsg(self->_statValueLabels, @selector(objectAtIndexedSubscript:), 0);
    if (!layoutProfileStats) goto label_0x169a50;
    goto label_0x169a94;

label_0x169a50: ;

label_0x169a94: ;
    r21 = DYMsg(r17, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r22 = DYMsg(r19, @selector(setTextAlignment:), 1);
    r23 = DYMsg(r19, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r24 = DYMsg(r20, @selector(setTextAlignment:), 1);
    r25 = DYMsg(r20, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (!0) goto label_0x169afc;
    r26 = DYMsg(self->_statDividers, @selector(objectAtIndexedSubscript:), (0 - 1));
    r27 = DYMsg(r26, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x169afc: ;
    goto label_0x1699a0;
    return;

label_0x169b44: ;
    DYMsg(self->_statsOrbitalGlowView, @selector(setHidden:), 1);
    return;

label_0x169b78: ;
    r28 = DYMsg(r8, @selector(profileStatsGlowEnabled));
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
    r1 = DYMsg(self->_douyinIDLabel, @selector(isHidden));
    r2 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r2 & 1)) goto label_0x169c68;
    r3 = DYMsg(self->_bioView, @selector(attributedText));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x169c64;
    r5 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), layoutBentoForWidth);
    r6 = DYMsg(self->_locationCard, @selector(isHidden));
    r7 = DYMsg(self->_editPillCard, @selector(isHidden));
    if (!self->_visibleStatCount) goto label_0x169d08;

label_0x169d08: ;
    if (!layoutBentoForWidth) goto label_0x169f98;
    r8 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    if (!self->_visibleStatCount) goto label_0x169e08;
    r9 = DYMsg(self, @selector(layoutProfileStats:vertically:), 1, v3);
    if ((r7 & 1)) goto label_0x169dc8;
    r10 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d13 + (self->_visibleStatCount * 44)), ((d13 + (self->_visibleStatCount * 44)) + 8), 8, 44));

label_0x169dc8: ;
    r11 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    goto label_0x169e58;

label_0x169e08: ;
    r12 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    if ((r7 & 1)) goto label_0x169e4c;
    r13 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake(28, (((d13 + ((d15 - d9) * d0)) + 60) + 8), 84, 44));

label_0x169e4c: ;
    r14 = DYMsg(self->_accountSwitchCard, @selector(isHidden));
    r15 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r16 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((d11 - (d13 + (d9 + d2))), 28, d2, 28));
    if (d13 <= 0.0) goto label_0x169ef8;
    r17 = DYMsg(self->_nicknameLabel, @selector(frame));
    r18 = DYCallSDK(CGRectGetMaxX, r17);
    r19 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((d11 - (d13 + (d9 + d2))) + 4), (28 - d13), d2, 28));

label_0x169ef8: ;
    r20 = DYMsg(self->_douyinIDLabel, @selector(isHidden));
    if ((r20 & 1)) goto label_0x169f24;
    r21 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(3, ((d12 + d8) + 3), d2, 16));

label_0x169f24: ;
    r22 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r22 & 1)) goto label_0x169f54;
    if (d9 <= 0.0) goto label_0x169f54;
    r23 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(6, (d8 + 6), d2, d3));
    r24 = DYMsg(self->_locationCard, @selector(isHidden));
    if ((r24 & 1)) goto label_0x169f98;
    r25 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r26 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake((22 + (d2 * -0.5)), ((6 + d8) + 6), d2, 24));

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
    r1 = DYMsg(objc_getClass("TKKSProfileLayoutCatalog"), @selector(specForMode:), layoutExtendedMode);
    r2 = DYMsg(self->_douyinIDLabel, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x16a020;
    goto label_0x16a03c;

label_0x16a020: ;
    r3 = DYMsg(self->_douyinIDLabel, @selector(text));
    r4 = DYMsg(r3, @selector(length));

label_0x16a03c: ;
    r5 = DYMsg(self->_locationCard, @selector(isHidden));
    if (!(r5 & 1)) goto label_0x16a068;
    goto label_0x16a08c;

label_0x16a068: ;
    r6 = DYMsg(self[v8[0x54c]], @selector(text));
    r7 = DYMsg(r6, @selector(length));

label_0x16a08c: ;
    r8 = DYMsg(self->_editPillCard, @selector(isHidden));
    r9 = DYMsg(self->_accountSwitchCard, @selector(isHidden));
    r10 = DYMsg(r1, @selector(topStamp));
    r11 = DYMsg(r10, @selector(length));
    r12 = DYMsg(r1, @selector(archetype));
    if (r12) goto label_0x16a284;
    r13 = DYMsg(r1, @selector(frameless));
    if (!r13) goto label_0x16a284;
    r14 = DYMsg(r1, @selector(avatarSize));
    r15 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r15 & 1)) goto label_0x16a154;
    r16 = DYMsg(self->_bioView, @selector(attributedText));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x16a150;
    r18 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16a154: ;
    if (!width) goto label_0x16bdcc;
    r19 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r20 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r21 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5), 0.5, 0.0, 26));
    if (d11 <= 0.0) goto label_0x16b58c;
    r22 = DYMsg(self->_nicknameLabel, @selector(frame));
    r23 = DYCallSDK(CGRectGetMaxX, r22);
    r24 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5) + 4), 1, 0.0, 26));
    if ((r8 & 1)) goto label_0x16b5b0;
    r25 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r26 = DYCallSDK(CGRectGetMaxX, r25);
    goto label_0x16b5a4;
    r27 = DYMsg(r1, @selector(archetype));
    if (r27 != 2) goto label_0x16a2ec;
    r28 = DYMsg(r1, @selector(showFilmHoles));
    r29 = DYMsg(r1, @selector(showFilmHoles));
    r30 = DYMsg(r1, @selector(showFilmHoles));
    r31 = DYMsg(r1, @selector(showPolaroidMat));
    if (!(r31 & 1)) goto label_0x16a5e8;
    goto label_0x16a5f0;
    r32 = DYMsg(r1, @selector(archetype));
    if (r32 != 3) goto label_0x16a604;
    r33 = DYMsg(r1, @selector(avatarSize));
    r34 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r34 & 1)) goto label_0x16a340;
    r35 = DYMsg(self->_bioView, @selector(attributedText));
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x16a33c;
    r37 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16a340: ;
    if (!0) goto label_0x16b978;
    r38 = DYMsg(r1, @selector(cardCornerRadius));
    r39 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), (((d15 + 16) + -15) - ((d13 + 31) + d8)));
    r40 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, 100, -15, d3));
    if (!r8) goto label_0x16a438;
    r41 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(31, 100, (d15 + -30), 15));

label_0x16a438: ;
    r42 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r43 = DYMsg(r1, @selector(avatarCornerRatio));
    r44 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), (d13 * 31));
    r45 = DYMsg(r1, @selector(avatarCornerRatio));
    r46 = DYMsg(self->_avatarImageView, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerRadius:), (d13 * 31));
    r48 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r49 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((((d9 - d8) - -2) - 58), 28, 0.0, 28));
    if (d8 <= 0.0) goto label_0x16a4fc;
    r50 = DYMsg(self->_nicknameLabel, @selector(frame));
    r51 = DYCallSDK(CGRectGetMaxX, r50);
    r52 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((((d9 - d8) - -2) - 58) + 4), ((d10 + 2) + 2), 0.0, 28));

label_0x16a4fc: ;
    if ((r8 & 1)) goto label_0x16a520;
    r53 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d1 + -52), (d12 + 2), 52, 24));

label_0x16a520: ;
    if (!(r4 != 0)) goto label_0x16a548;
    r54 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(4, ((d12 + 28) + 4), d2, 16));

label_0x16a548: ;
    if (!(r7 != 0)) goto label_0x16a574;
    r55 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r56 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(6, (d12 + 6), d2, 24));

label_0x16a574: ;
    r57 = DYMsg(self->_hairlineDivider, @selector(setFrame:), CGRectMake(31, 6, d2, 0.8));
    if (d11 <= 0.0) goto label_0x16a5bc;
    r58 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(31, (((d0 + d10) + 6) + 8), d2, 0.8));

label_0x16a5bc: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    r59 = DYMsg(self->_bentoIdentityCard, @selector(frame));
    r60 = DYCallSDK(CGRectGetMaxY, r59);
    goto label_0x16b694;
    r61 = DYMsg(r1, @selector(avatarSize));
    r62 = DYMsg(r1, @selector(showPolaroidMat));
    if (!(r62 & 1)) goto label_0x16a830;
    goto label_0x16a838;
    r63 = DYMsg(r1, @selector(archetype));
    if (r63 != 4) goto label_0x16ab18;
    r64 = DYMsg(r1, @selector(centeredText));
    r65 = DYMsg(r1, @selector(avatarSize));
    if (!r64) goto label_0x16b008;
    r66 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r66 & 1)) goto label_0x16a674;
    r67 = DYMsg(self->_bioView, @selector(attributedText));
    r68 = DYMsg(r67, @selector(length));
    if (!r68) goto label_0x16a670;
    r69 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16a674: ;
    if (!0) goto label_0x16b69c;
    r70 = DYMsg(r1, @selector(cardCornerRadius));
    r71 = DYMsg((*&(self->_bentoIdentityCard)), @selector(setCornerRadius:), (68 + (d14 + ((30 + ((20 + ((((d8 + 14) + d9) + 12) + 26)) + 8)) + 14))));
    r72 = DYMsg((*&(self->_bentoIdentityCard)), @selector(setFrame:), CGRectMake(16, 68, (d13 + 8), d3));
    if (!0x87e518) goto label_0x16a74c;
    r73 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 1);
    r74 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(30, 68, (d15 + -28), 15));

label_0x16a74c: ;
    r75 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r76 = DYMsg(r1, @selector(avatarCornerRatio));
    r77 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), (d9 * ((d12 - d9) * 0.5)));
    r78 = DYMsg(r1, @selector(avatarCornerRatio));
    r79 = DYMsg(self->_avatarImageView, @selector(layer));
    r80 = DYMsg(r79, @selector(setCornerRadius:), (d9 * ((d12 - d9) * 0.5)));
    r81 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r82 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5), 0.5, 0.0, 26));
    if (d11 <= 0.0) goto label_0x16b980;
    r83 = DYMsg(self->_nicknameLabel, @selector(frame));
    r84 = DYCallSDK(CGRectGetMaxX, r83);
    r85 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((((d12 - (d15 + (d11 + (d14 + 0.0)))) * 0.5) + 4), 1, 0.0, 26));
    if ((r8 & 1)) goto label_0x16b9a0;
    r86 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r87 = DYCallSDK(CGRectGetMaxX, r86);
    goto label_0x16b994;
    r88 = DYMsg(r1, @selector(avatarSize));

label_0x16a838: ;
    r89 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r89 & 1)) goto label_0x16a8a8;
    r90 = DYMsg(self->_bioView, @selector(attributedText));
    r91 = DYMsg(r90, @selector(length));
    if (!r91) goto label_0x16a8a4;
    r92 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16a8a8: ;
    if (!0) goto label_0x16c040;
    r93 = DYMsg(r1, @selector(cardCornerRadius));
    r94 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), (68 + (d12 + (d10 + (d12 + (30 + (46 + 6)))))));
    r95 = DYMsg(self->_bentoIdentityCard, @selector(setTransform:), (v29 - 0xd0));
    r96 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, 10, (d14 + 6), d3));
    r97 = DYMsg(r1, @selector(cardTiltRad));
    if (16 <= 0.001) goto label_0x16a984;
    r98 = DYMsg(r1, @selector(cardTiltRad));
    r99 = DYCallSDK(CGAffineTransformMakeRotation, r98, (v29 - 0xd0));
    r100 = DYMsg(self->_bentoIdentityCard, @selector(setTransform:), (v29 - 0xd0));

label_0x16a984: ;
    r101 = DYMsg(r1, @selector(showFilmHoles));
    if (!r101) goto label_0x16a9ec;
    r102 = DYMsg(self->_filmTopStrip, @selector(setFrame:), CGRectMake(30, (d12 + 7), d2, 6));
    r103 = DYMsg(self->_filmBottomStrip, @selector(setFrame:), CGRectMake(30, ((d12 + 7) + -13), d2, 6));

label_0x16a9ec: ;
    if (!0x87e518) goto label_0x16aa1c;
    r104 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(-2, d1, d2, 15));
    r105 = DYMsg(r1, @selector(showPolaroidMat));
    if (!r105) goto label_0x16ae78;
    r106 = DYMsg(self->_polaroidMatView, @selector(setTransform:), (v29 - 0xd0));
    r107 = DYMsg(self->_polaroidMatView, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], d1, d2, 15));
    r108 = DYMsg(r1, @selector(avatarTiltRad));
    r109 = DYCallSDK(CGAffineTransformMakeRotation, r108, (v29 - 0xd0));
    r110 = DYMsg(self->_polaroidMatView, @selector(setTransform:), (v29 - 0xd0));
    r111 = DYCallSDK(CGRectGetMinX, r110, (v29 - 0xd0));
    r112 = DYCallSDK(CGRectGetMinY, r111, (v29 - 0xd0));
    r113 = DYMsg(self, @selector(layoutProfileAvatar:), (v29 - 0xd0));
    r114 = DYMsg(r1, @selector(avatarCornerRatio));
    r115 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), ((d15 + -12) * -12));
    r116 = DYMsg(r1, @selector(avatarCornerRatio));
    r117 = DYMsg(self->_avatarImageView, @selector(layer));
    r118 = DYMsg(r117, @selector(setCornerRadius:), ((d15 + -12) * -12));
    r119 = DYMsg(r1, @selector(avatarTiltRad));
    r120 = DYCallSDK(CGAffineTransformMakeRotation, r119, (v29 - 0xd0));
    r121 = DYMsg(self->_avatarControl, @selector(setTransform:), (v29 - 0xd0));
    goto label_0x16aed0;
    r122 = DYMsg(r1, @selector(archetype));
    if (r122 != 5) goto label_0x16b350;
    r123 = DYMsg(r1, @selector(avatarSize));
    r124 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r124 & 1)) goto label_0x16ab6c;
    r125 = DYMsg(self->_bioView, @selector(attributedText));
    r126 = DYMsg(r125, @selector(length));
    if (!r126) goto label_0x16ab68;
    r127 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), (v29 - 0xd0));

label_0x16ab6c: ;
    ftmp128 = (d8 + (((68 + (((((46 + d2) + 28) + (d13 + 8)) + 14) + d10)) + 20) + 14));
    if (!r117) goto label_0x16b978;
    r129 = DYMsg(r1, @selector(cardCornerRadius));
    r130 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), (((d15 + d10) + -14) - ((d11 + 30) + 12)));
    r131 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, 100, -14, (d15 + d10)));
    r132 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 0);
    r133 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(30, 100, (d15 + -28), 16));
    r134 = DYMsg(self, @selector(layoutProfileAvatar:), 0);
    r135 = DYMsg(r1, @selector(avatarCornerRatio));
    r136 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), (d11 * 30));
    r137 = DYMsg(r1, @selector(avatarCornerRatio));
    r138 = DYMsg(self->_avatarImageView, @selector(layer));
    r139 = DYMsg(r138, @selector(setCornerRadius:), (d11 * 30));
    r140 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), 0);
    r141 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((((d14 - ((d8 + 14) + 26)) - 6) - 52), 26, 0.0, 26));
    if (14 <= 0.0) goto label_0x16ad44;
    r142 = DYMsg(self->_nicknameLabel, @selector(frame));
    r143 = DYCallSDK(CGRectGetMaxX, r142, 0);
    r144 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((((d14 - ((d8 + 14) + 26)) - 6) - 52) + 4), ((((d8 + 14) + 26) + 2) + 1), 0.0, 26));

label_0x16ad44: ;
    if ((r8 & 1)) goto label_0x16ad64;
    r145 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d1 + -46), (d15 + 1), 46, 24));

label_0x16ad64: ;
    if (!(r4 != 0)) goto label_0x16ad8c;
    r146 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(3, ((d15 + 26) + 3), d2, 16));

label_0x16ad8c: ;
    if (!(r7 != 0)) goto label_0x16adbc;
    r147 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r148 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(4, (d12 + 4), d2, 24));

label_0x16adbc: ;
    if (d13 <= 0.0) goto label_0x16ade8;
    r149 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(30, ((d1 + 72) + 8), d2, d3));

label_0x16ade8: ;
    r150 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r151 = DYMsg(r150, @selector(moveToPoint:), v2);
    r152 = DYMsg(r150, @selector(addLineToPoint:), v2);
    r153 = DYMsg(r150, @selector(CGPath));
    r154 = DYMsg(self->_ticketDashLayer, @selector(setPath:), r153);
    if (!self->_visibleStatCount) goto label_0x16bdd4;
    r155 = DYMsg(self, @selector(layoutProfileStats:vertically:), 0, v3);
    goto label_0x16bdd8;

label_0x16ae78: ;
    r156 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r157 = DYMsg(r1, @selector(avatarCornerRatio));
    r158 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), (d15 * d0));
    r159 = DYMsg(r1, @selector(avatarCornerRatio));
    r160 = DYMsg(self->_avatarImageView, @selector(layer));
    r161 = DYMsg(r160, @selector(setCornerRadius:), (d15 * d0));

label_0x16aed0: ;
    r162 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r163 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((((d13 - d10) - d1) - 52), 26, 0.0, 26));
    if (d10 <= 0.0) goto label_0x16af58;
    r164 = DYMsg(self->_nicknameLabel, @selector(frame));
    r165 = DYCallSDK(CGRectGetMaxX, r164);
    r166 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((((d13 - d10) - d1) - 52) + 4), ((d10 + 2) + 1), 0.0, 26));

label_0x16af58: ;
    if ((r8 & 1)) goto label_0x16af74;
    r167 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d1 + -46), (d8 + 1), 46, 24));

label_0x16af74: ;
    if (!(r4 != 0)) goto label_0x16af9c;
    r168 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(3, ((d8 + 26) + 3), d2, 16));

label_0x16af9c: ;
    if (d14 <= 0.0) goto label_0x16afbc;
    r169 = DYMsg(self[r150], @selector(setFrame:), CGRectMake(6, (d8 + 6), d2, d3));

label_0x16afbc: ;
    if (!(r7 != 0)) goto label_0x16aff0;
    r170 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r171 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(6, (d8 + 6), d2, 24));

label_0x16aff0: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    goto label_0x16b684;

label_0x16b008: ;
    r172 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r172 & 1)) goto label_0x16b040;
    r173 = DYMsg(self->_bioView, @selector(attributedText));
    r174 = DYMsg(r173, @selector(length));
    if (!r174) goto label_0x16b03c;
    r175 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16b040: ;
    if (!0) goto label_0x16ba6c;
    ftmp176 = ((((0.0 + (d11 + ((((d8 + 14) + d2) + (d13 + 10)) + 14))) + 16) + -14) - (((d9 + 30) + 34) + 12));
    r177 = DYMsg(r1, @selector(cardCornerRadius));
    r178 = DYMsg((*&(self->_bentoIdentityCard)), @selector(setCornerRadius:), ftmp176);
    r179 = DYMsg((*&(self->_bentoIdentityCard)), @selector(setFrame:), CGRectMake(16, 90, 12, -14));
    if (!r8) goto label_0x16b154;
    r180 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 0);
    r181 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(30, 90, ((0.0 + (d11 + ((((d8 + 14) + d2) + (d13 + 10)) + 14))) + -28), 15));

label_0x16b154: ;
    r182 = DYMsg(self->_vinylDiscView, @selector(setFrame:), CGRectMake(-0.52, (d12 + 3), d2, d3));
    r183 = DYMsg(self->_vinylDiscView, @selector(layer));
    r184 = DYMsg(r183, @selector(setCornerRadius:), -0.52);
    r185 = DYMsg(self->_vinylCenterDot, @selector(setFrame:), CGRectMake((((d9 + -6) + -22) * 0.5), (d12 + 3), 22, 22));
    r186 = DYMsg(self->_vinylCenterDot, @selector(layer));
    r187 = DYMsg(r186, @selector(setCornerRadius:), 11);
    r188 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r189 = DYMsg(r1, @selector(avatarCornerRatio));
    r190 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), (d9 * 30));
    r191 = DYMsg(r1, @selector(avatarCornerRatio));
    r192 = DYMsg(self->_avatarImageView, @selector(layer));
    r193 = DYMsg(r192, @selector(setCornerRadius:), (d9 * 30));
    r194 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r195 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((((d15 - 0.5) - 6) - 48), 26, 0.0, 26));
    if (0.5 <= 0.0) goto label_0x16b2a0;
    r196 = DYMsg(self->_nicknameLabel, @selector(frame));
    r197 = DYCallSDK(CGRectGetMaxX, r196);
    r198 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((((d15 - 0.5) - 6) - 48) + 4), ((d12 + 4) + 1), 0.0, 26));

label_0x16b2a0: ;
    if ((r8 & 1)) goto label_0x16b2c0;
    r199 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d1 + -44), (d9 + 1), 44, 24));

label_0x16b2c0: ;
    if (!(r4 != 0)) goto label_0x16b2f0;
    r200 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(3, ((d9 + 26) + 3), d2, 16));

label_0x16b2f0: ;
    if (!(r7 != 0)) goto label_0x16b324;
    r201 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r202 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(6, (d9 + 6), d2, 24));

label_0x16b324: ;
    if (d13 <= 0.0) goto label_0x16ba44;
    goto label_0x16ba40;
    r203 = DYMsg(r1, @selector(archetype));
    if (r203 != 6) goto label_0x16b6a4;
    r204 = DYMsg(r1, @selector(avatarOnRight));
    if (!r204) goto label_0x16ba78;
    r205 = DYMsg(r1, @selector(avatarSize));
    r206 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r206 & 1)) goto label_0x16b3ac;
    r207 = DYMsg(self->_bioView, @selector(attributedText));
    r208 = DYMsg(r207, @selector(length));
    if (!r208) goto label_0x16b3a8;
    r209 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16b3ac: ;
    if (!0) goto label_0x16b978;
    r210 = DYMsg(r1, @selector(cardCornerRadius));
    r211 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), ((d8 - d10) + -14));
    r212 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, 100, d2, d3));
    if (!0x87e518) goto label_0x16b498;
    r213 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 0);
    r214 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(31, 100, d2, 15));

label_0x16b498: ;
    r215 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r216 = DYMsg(r1, @selector(avatarCornerRatio));
    r217 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), (d10 * (((d0 + d15) + -15) - d10)));
    r218 = DYMsg(r1, @selector(avatarCornerRatio));
    r219 = DYMsg(self->_avatarImageView, @selector(layer));
    r220 = DYMsg(r219, @selector(setCornerRadius:), (d10 * (((d0 + d15) + -15) - d10)));
    r221 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r222 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(31, 28, 0.0, 28));
    if (d11 <= 0.0) goto label_0x16be18;
    r223 = DYMsg(self->_nicknameLabel, @selector(frame));
    r224 = DYCallSDK(CGRectGetMaxX, r223);
    r225 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((31 + 4), 4, 0.0, 28));
    if ((r8 & 1)) goto label_0x16be38;
    r226 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r227 = DYCallSDK(CGRectGetMaxX, r226);
    goto label_0x16be2c;

label_0x16b58c: ;
    if ((0x87e518 & 1)) goto label_0x16b5b0;
    r228 = DYMsg(self->_nicknameLabel, @selector(frame));
    r229 = DYCallSDK(CGRectGetMaxX, r228);
    r230 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 8), 8, 46, 24));

label_0x16b5b0: ;
    if (!(r4 != 0)) goto label_0x16b5d8;
    r231 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(24, (d13 + 4), (d10 + -48), 16));

label_0x16b5d8: ;
    if (d8 <= 0.0) goto label_0x16b604;
    r232 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, (d13 + 8), (d10 + -56), d3));

label_0x16b604: ;
    if (!(r7 != 0)) goto label_0x16b650;
    r233 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r234 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(((d10 - d2) * 0.5), (d13 + 8), d2, 24));

label_0x16b650: ;
    r235 = DYMsg(self->_hairlineDivider, @selector(setFrame:), CGRectMake(34, (d13 + 5), (d9 + -36), 0.7));
    if (!self->_visibleStatCount) goto label_0x16c040;

label_0x16b684: ;
    r236 = DYMsg(self, @selector(layoutProfileStats:vertically:), 0, v3);
    goto label_0x16c040;

label_0x16b69c: ;
    goto label_0x16ba6c;

label_0x16b6a4: ;
    r237 = DYMsg(r1, @selector(doubleTier));
    if (!r237) goto label_0x16bc2c;
    r238 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r238 & 1)) goto label_0x16b6f0;
    r239 = DYMsg(self->_bioView, @selector(attributedText));
    r240 = DYMsg(r239, @selector(length));
    if (!r240) goto label_0x16b6ec;
    r241 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16b6f0: ;
    if (!0) goto label_0x16b978;
    r242 = DYMsg(r1, @selector(cardCornerRadius));
    r243 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), ((68 + ((d15 + 92) + (((32 + (d9 + 14)) + 32) + 10))) + 10));
    r244 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, (68 + ((d15 + 92) + (((32 + (d9 + 14)) + 32) + 10))), 68, 92));
    r245 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r246 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r247 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(108, 22, 0.0, 26));
    if (d11 <= 0.0) goto label_0x16b860;
    r248 = DYMsg(self->_nicknameLabel, @selector(frame));
    r249 = DYCallSDK(CGRectGetMaxX, r248);
    r250 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((108 + 4), ((d15 + 33) + 1), 0.0, 26));

label_0x16b860: ;
    if ((r8 & 1)) goto label_0x16b88c;
    r251 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((((d14 + 16) + -16) + -46), (d12 + 1), 46, 24));

label_0x16b88c: ;
    if (!(r4 != 0)) goto label_0x16b8bc;
    r252 = DYMsg(self->_douyinIDLabel, @selector(setTextAlignment:), 0);
    r253 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(108, (d12 + 30), d2, 16));

label_0x16b8bc: ;
    if (d8 <= 0.0) goto label_0x16bf14;
    r254 = DYMsg(self->_secondTierCard, @selector(setHidden:), 0);
    r255 = DYMsg(self->_secondTierCard, @selector(setCornerRadius:), 22);
    r256 = DYMsg(self->_secondTierCard, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    if (d9 <= 0.0) goto label_0x16b928;
    r257 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(32, d1, d2, d3));

label_0x16b928: ;
    if (!(r7 != 0)) goto label_0x16b96c;
    r258 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r259 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(((d10 - d2) * 0.5), (d13 + 2), d2, 24));

label_0x16b96c: ;
    goto label_0x16bf28;

label_0x16b978: ;
    goto label_0x16c040;

label_0x16b980: ;
    if ((r8 & 1)) goto label_0x16b9a0;
    r260 = DYMsg(self->_secondTierCard, @selector(frame));
    r261 = DYCallSDK(CGRectGetMaxX, r260);
    r262 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 8), 8, 46, 24));

label_0x16b9a0: ;
    if (!(r4 != 0)) goto label_0x16b9c8;
    r263 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(32, ((d9 + 26) + 4), d2, 16));

label_0x16b9c8: ;
    if (d13 <= 0.0) goto label_0x16b9fc;
    r264 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(34, (d9 + 8), (d2 + -36), d3));

label_0x16b9fc: ;
    if (!(r7 != 0)) goto label_0x16ba44;
    r265 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);

label_0x16ba40: ;
    r266 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x16ba44: ;
    if (!self->_visibleStatCount) goto label_0x16ba6c;
    r267 = DYMsg((*(d15 + 92)), @selector(frame));
    r268 = DYCallSDK(CGRectGetMaxY, r267);
    r269 = DYMsg(self, @selector(layoutProfileStats:vertically:), 0, v3);

label_0x16ba6c: ;
    goto label_0x16c040;

label_0x16ba78: ;
    r270 = DYMsg(r1, @selector(avatarSize));
    r271 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r271 & 1)) goto label_0x16bae0;
    r272 = DYMsg(self->_bioView, @selector(attributedText));
    r273 = DYMsg(r272, @selector(length));
    if (!r273) goto label_0x16badc;
    r274 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16bae0: ;
    if (!0) goto label_0x16c03c;
    r275 = DYMsg(self->_verticalSpineLabel, @selector(setFrame:), CGRectMake(((d3 + -16) + -24), (d4 + 6), 24, 108));
    r276 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r277 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r278 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(22, 28, 0.0, 28));
    if (d14 <= 0.0) goto label_0x16bf4c;
    r279 = DYMsg(self->_nicknameLabel, @selector(frame));
    r280 = DYCallSDK(CGRectGetMaxX, r279);
    r281 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((22 + 4), 2, 0.0, 28));
    if ((r8 & 1)) goto label_0x16bf74;
    r282 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r283 = DYCallSDK(CGRectGetMaxX, r282);
    goto label_0x16bf64;

label_0x16bc2c: ;
    r284 = DYMsg(r1, @selector(avatarSize));
    r285 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r285 & 1)) goto label_0x16bc74;
    r286 = DYMsg(self->_bioView, @selector(attributedText));
    r287 = DYMsg(r286, @selector(length));
    if (!r287) goto label_0x16bc70;
    r288 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16bc74: ;
    r289 = DYMsg(r1, @selector(showBackDeck));
    ftmp290 = (72 + (d10 + ((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16)));
    if (!0) goto label_0x16bdcc;
    r291 = DYMsg(r1, @selector(showBackDeck));
    if (!r291) goto label_0x16bd74;
    r292 = DYMsg(self->_decorBackCard2, @selector(setFrame:), CGRectMake(34, 72, (10 + -36), (((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16) + -8)));
    r293 = DYMsg(self->_decorBackCard1, @selector(setFrame:), CGRectMake(25, (d14 + 7), (10 + -18), (((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16) + -4)));
    r294 = DYMsg(r1, @selector(cardCornerRadius));
    r295 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 25);
    r296 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, (d14 + 7), (10 + -18), (((32 + ((20 + (((36 + d8) + 10) + 26)) + (d13 + 8))) + 16) + -4)));
    if (!r8) goto label_0x16c06c;
    r297 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 1);
    r298 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(32, (d14 + 7), (10 + -18), 15));
    goto label_0x16c074;

label_0x16bdcc: ;
    goto label_0x16c040;

label_0x16bdd4: ;

label_0x16bdd8: ;
    r299 = DYMsg(self->_ticketBarcodeView, @selector(setFrame:), CGRectMake((d9 + -148), (d8 + 2), 148, 14));
    goto label_0x16c040;

label_0x16be18: ;
    if ((r286 & 1)) goto label_0x16be38;
    r300 = DYMsg(self->_bentoIdentityCard, @selector(frame));
    r301 = DYCallSDK(CGRectGetMaxX, r300);
    r302 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 6), 6, 46, 24));

label_0x16be38: ;
    if (!(r4 != 0)) goto label_0x16be5c;
    r303 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(31, ((d10 + 28) + 4), d2, 16));

label_0x16be5c: ;
    if (!(r7 != 0)) goto label_0x16be94;
    r304 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r305 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(31, (d10 + 6), d2, 24));

label_0x16be94: ;
    r306 = DYMsg(self->_hairlineDivider, @selector(setFrame:), CGRectMake(31, 5, d2, 0.7));
    if (d13 <= 0.0) goto label_0x16bee0;
    r307 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(31, (((d0 + d9) + 5) + 7), d2, 0.7));

label_0x16bee0: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    r308 = DYMsg(self[(d14 + -32)], @selector(frame));
    r309 = DYCallSDK(CGRectGetMaxY, r308);
    goto label_0x16b694;

label_0x16bf14: ;
    r310 = DYMsg(self->_secondTierCard, @selector(setHidden:), 1);

label_0x16bf28: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    goto label_0x16b694;

label_0x16bf4c: ;
    if ((0 & 1)) goto label_0x16bf74;
    r311 = DYMsg(self->_bentoIdentityCard, @selector(frame));
    r312 = DYCallSDK(CGRectGetMaxX, r311);
    r313 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 8), 8, 48, 24));

label_0x16bf74: ;
    if (!(r4 != 0)) goto label_0x16bf98;
    r314 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(22, (d13 + 4), d2, 16));

label_0x16bf98: ;
    if (d9 <= 0.0) goto label_0x16bfc0;
    r315 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(22, (d13 + 10), d2, d3));

label_0x16bfc0: ;
    if (!(r7 != 0)) goto label_0x16bffc;
    r316 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r317 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(22, (d13 + 6), d2, 24));
    r318 = DYMsg(self->_hairlineDivider, @selector(setFrame:), CGRectMake(22, ((d13 + 30) + 6), d2, 0.7));
    if (!self->_visibleStatCount) goto label_0x16c03c;
    r319 = DYMsg(self, @selector(layoutProfileStats:vertically:), 0, v3);

label_0x16c03c: ;
    return d0;

label_0x16c074: ;
    r320 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r321 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r322 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d14 - (d15 + (d11 + (d9 + 0.0)))) * 0.5), 26, 0.0, 26));
    if (d11 <= 0.0) goto label_0x16c134;
    r323 = DYMsg(self->_nicknameLabel, @selector(frame));
    r324 = DYCallSDK(CGRectGetMaxX, r323);
    r325 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((((d14 - (d15 + (d11 + (d9 + 0.0)))) * 0.5) + 4), 1, 0.0, 26));
    if ((r8 & 1)) goto label_0x16c160;
    r326 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r327 = DYCallSDK(CGRectGetMaxX, r326);
    goto label_0x16c154;

label_0x16c134: ;
    if ((r8 & 1)) goto label_0x16c160;
    r328 = DYMsg(self->_nicknameLabel, @selector(frame));
    r329 = DYCallSDK(CGRectGetMaxX, r328);
    r330 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 8), 8, 46, 24));

label_0x16c160: ;
    if (!(r4 != 0)) goto label_0x16c188;
    r331 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(32, ((d8 + 26) + 4), d2, 16));

label_0x16c188: ;
    if (d13 <= 0.0) goto label_0x16c1b8;
    r332 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(34, (d10 + 8), (d2 + -36), d3));

label_0x16c1b8: ;
    if (!(r7 != 0)) goto label_0x16c200;
    r333 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r334 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake((((-40 + 22) - d2) * 0.5), (d10 + 8), d2, 24));

label_0x16c200: ;
    if (!self->_visibleStatCount) goto label_0x16c040;
    r335 = DYMsg(self->_bentoIdentityCard, @selector(frame));
    r336 = DYCallSDK(CGRectGetMaxY, r335);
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
    r1 = DYMsg(self->_douyinIDLabel, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x16c25c;
    goto label_0x16c278;

label_0x16c25c: ;
    r2 = DYMsg(self->_douyinIDLabel, @selector(text));
    r3 = DYMsg(r2, @selector(length));

label_0x16c278: ;
    r4 = DYMsg(self->_locationCard, @selector(isHidden));
    if (!(r4 & 1)) goto label_0x16c29c;
    goto label_0x16c2c0;

label_0x16c29c: ;
    r5 = DYMsg(self[v8[0x54c]], @selector(text));
    r6 = DYMsg(r5, @selector(length));

label_0x16c2c0: ;
    r7 = DYMsg(self->_editPillCard, @selector(isHidden));
    r8 = DYMsg(self->_accountSwitchCard, @selector(isHidden));
    if ((layoutBespokeNMode - 8) > 8) goto label_0x16d770;
    return ((0x16c32c + (DYVal(0x5c2256)[(layoutBespokeNMode - 8)] << 2)))(r8);
    r9 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r9 & 1)) goto label_0x16c380;
    r10 = DYMsg(self->_bioView, @selector(attributedText));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x16c37c;
    r12 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16c380: ;
    if (!width) goto label_0x16df64;
    r13 = DYMsg(self->_nCoverBannerView, @selector(setFrame:), CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12)));
    r14 = DYMsg(self->_nCoverBannerView, @selector(bounds));
    r15 = DYMsg(self->_nCoverFallbackGrad, @selector(setFrame:), CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12)));
    r16 = DYMsg(self->_nCoverBannerView, @selector(bounds));
    r17 = DYMsg(self->_nCoverImageView, @selector(setFrame:), CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12)));
    r18 = DYMsg(self->_nCoverBannerView, @selector(bounds));
    r19 = DYMsg(self->_nCoverFadeMask, @selector(setFrame:), CGRectMake(0.0, 0.0, (d13 + ((56 + (28 + 14)) + 12)), (d13 + 12)));
    r20 = DYMsg(self->_snapshot, @selector(coverURL));
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x16c49c;
    r22 = DYMsg(self->_nCoverImageView, @selector(image));
    if (r22) goto label_0x16c4a0;
    r23 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r24 = DYMsg(self->_snapshot, @selector(coverURL));
    r25 = DYMsg(r23, @selector(loadURL:placeholder:title:intoImageView:), r24, 0, @"", self->_nCoverImageView);

label_0x16c4a0: ;
    r26 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r27 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), 18);
    r28 = DYMsg(self->_avatarImageView, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerRadius:), 15);
    r30 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 0);
    r31 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(18, (((d13 + -60) + -10) + -2), d2, 13));
    r32 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), 0);
    r33 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(18, (((d13 + -60) + -10) + 13), 0.0, 28));
    if (d10 <= 0.0) goto label_0x16dae4;
    r34 = DYMsg(self->_nicknameLabel, @selector(frame));
    r35 = DYCallSDK(CGRectGetMaxX, r34, 0);
    r36 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((18 + 4), 15, 0.0, 28));
    if ((r7 & 1)) goto label_0x16db04;
    r37 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r38 = DYCallSDK(CGRectGetMaxX, r37, 0);
    goto label_0x16dafc;
    r39 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r39 & 1)) goto label_0x16c5f4;
    r40 = DYMsg(self->_bioView, @selector(attributedText));
    r41 = DYMsg(r40, @selector(length));
    if (!r41) goto label_0x16c5f0;
    r42 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);

label_0x16c5f4: ;
    if (!0) goto label_0x16df64;
    r43 = DYMsg(self->_nDarkIslandPill, @selector(setFrame:), CGRectMake(16, (((d11 + 66) + 12) + ((58 + (28 + 14)) + 12)), ((58 + (28 + 14)) + 12), 66));
    r44 = DYMsg(self->_nDarkIslandPill, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerRadius:), 33);
    r46 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r47 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r48 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(21, (d11 + 21), 0.0, 24));
    if (d14 > 0.0) goto label_0x16d934;
    if ((r3 != 0)) goto label_0x16d960;

label_0x16c728: ;
    if ((r7 & 1)) goto label_0x16c754;

label_0x16c72c: ;
    r49 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((((d1 + 16) + -12) + -46), (d11 + 20), 46, 26));

label_0x16c754: ;
    r50 = DYMsg(self->_bentoIdentityCard, @selector(setHidden:), 0);
    r51 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 26);
    r52 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    if (d13 <= 0.0) goto label_0x16c7ac;
    r53 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(32, d1, (d8 + -32), d3));

label_0x16c7ac: ;
    if (!(r6 != 0)) goto label_0x16c7ec;
    r54 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r55 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(((d12 - d2) * 0.5), 0.5, d2, 24));

label_0x16c7ec: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16df58;
    r56 = DYMsg(self->_bioView, @selector(isHidden));
    if (!(r56 & 1)) goto label_0x16d904;
    goto label_0x16df88;
    r57 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r57 & 1)) goto label_0x16c898;
    r58 = DYMsg(self->_bioView, @selector(attributedText));
    r59 = DYMsg(r58, @selector(length));
    if (!r59) goto label_0x16c894;
    r60 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16c898: ;
    if (!0) goto label_0x16df64;
    r61 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 24);
    r62 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, 10, (d12 + 12), d3));
    r63 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r64 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), v2);
    r65 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((((16 - d14) - d13) - 52), ((d11 + 16) + 4), 0.0, 26));
    if (d14 <= 0.0) goto label_0x16d990;
    r66 = DYMsg(self->_nicknameLabel, @selector(frame));
    r67 = DYCallSDK(CGRectGetMaxX, r66);
    r68 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((((16 - d14) - d13) - 52) + 4), 5, 0.0, 26));
    if ((0 & 1)) goto label_0x16d9b4;
    r69 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r70 = DYCallSDK(CGRectGetMaxX, r69);
    goto label_0x16d9a4;
    r71 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r71 & 1)) goto label_0x16ca48;
    r72 = DYMsg(self->_bioView, @selector(attributedText));
    r73 = DYMsg(r72, @selector(length));
    if (!r73) goto label_0x16ca44;
    r74 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16ca48: ;
    if (!0) goto label_0x16df64;
    r75 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 26);
    r76 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, 10, d2, d3));
    r77 = DYMsg(self->_nPolaroidBackMat, @selector(setTransform:), (v29 - 0xd0));
    r78 = DYMsg(self->_nPolaroidBackMat, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], 10, d2, d3));
    r79 = DYCallSDK(CGAffineTransformMakeRotation, r78, (v29 - 0xd0));
    r80 = DYMsg(self->_nPolaroidBackMat, @selector(setTransform:), (v29 - 0xd0));
    r81 = DYMsg(self->_polaroidMatView, @selector(setTransform:), (v29 - 0xd0));
    r82 = DYMsg(self->_polaroidMatView, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], 10, d2, d3));
    r83 = DYCallSDK(CGAffineTransformMakeRotation, r82, (v29 - 0xd0));
    r84 = DYMsg(self->_polaroidMatView, @selector(setTransform:), (v29 - 0xd0));
    r85 = DYCallSDK(CGRectGetMinX, r84, (v29 - 0xd0));
    r86 = DYCallSDK(CGRectGetMinY, r85, (v29 - 0xd0));
    r87 = DYMsg(self, @selector(layoutProfileAvatar:), (v29 - 0xd0));
    r88 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), 6);
    r89 = DYMsg(self->_avatarImageView, @selector(layer));
    r90 = DYMsg(r89, @selector(setCornerRadius:), 5);
    r91 = DYCallSDK(CGAffineTransformMakeRotation, r89, (v29 - 0xd0));
    r92 = DYMsg(self->_avatarControl, @selector(setTransform:), (v29 - 0xd0));
    r93 = DYMsg(self->_nBadgePillLabel, @selector(setFrame:), CGRectMake(5, (CGAffineTransformIdentity[0x20] + 6), 72, 19));
    r94 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), (v29 - 0xd0));
    r95 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((((-0.085 - (d11 + 14)) - (CGAffineTransformIdentity[0x20] + 6)) - 52), 25, 0.0, 25));
    if ((d11 + 14) <= 0.0) goto label_0x16ccd0;
    r96 = DYMsg(self->_nicknameLabel, @selector(frame));
    r97 = DYCallSDK(CGRectGetMaxX, r96, (v29 - 0xd0));
    ftmp98 = ((((-0.085 - (d11 + 14)) - (CGAffineTransformIdentity[0x20] + 6)) - 52) + 4);
    r99 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(ftmp98, (((d11 + 14) + 23) + 1), 0.0, 25));

label_0x16ccd0: ;
    if ((0 & 1)) goto label_0x16ccf0;
    r100 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d1 + -46), (d14 + 1), 46, 22));

label_0x16ccf0: ;
    if (!(r3 != 0)) goto label_0x16cd20;
    r101 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(2, ((d14 + 25) + 2), d2, 15));

label_0x16cd20: ;
    if (d13 <= 0.0) goto label_0x16cd44;
    r102 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(d0, (d8 + 5), d2, d3));

label_0x16cd44: ;
    if (!(r6 != 0)) goto label_0x16cd7c;
    r103 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r104 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(5, (d8 + 5), d2, 22));

label_0x16cd7c: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16de74;
    r105 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r105 & 1)) goto label_0x16ce08;
    r106 = DYMsg(self->_bioView, @selector(attributedText));
    r107 = DYMsg(r106, @selector(length));
    if (!r107) goto label_0x16ce04;
    r108 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);

label_0x16ce08: ;
    if (!0) goto label_0x16df64;
    r109 = DYMsg(self->_nHudTopLabel, @selector(setFrame:), CGRectMake(20, 10, (d15 + -8), 14));
    r110 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 18);
    r111 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, 10, (d15 + -8), 14));
    r112 = DYCallSDK(CGRectGetMinX, r111);
    r113 = DYCallSDK(CGRectGetMaxX, r112);
    r114 = DYCallSDK(CGRectGetMinY, r113);
    r115 = DYCallSDK(CGRectGetMaxY, r114);
    r116 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r117 = DYMsg(r116, @selector(moveToPoint:), v2);
    r118 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r119 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r120 = DYMsg(r116, @selector(moveToPoint:), v2);
    r121 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r122 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r123 = DYMsg(r116, @selector(moveToPoint:), v2);
    r124 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r125 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r126 = DYMsg(r116, @selector(moveToPoint:), v2);
    r127 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r128 = DYMsg(r116, @selector(addLineToPoint:), v2);
    r129 = DYMsg(r116, @selector(CGPath));
    r130 = DYMsg(self->_nLeicaBracketsLayer, @selector(setPath:), r129);
    r131 = DYCallSDK(CGRectGetMinY, r130, r129);
    r132 = DYMsg(self, @selector(layoutProfileAvatar:), r129);
    r133 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), 14);
    r134 = DYMsg(self->_avatarImageView, @selector(layer));
    r135 = DYMsg(r134, @selector(setCornerRadius:), 12);
    r136 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 0);
    r137 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(12, ((16 + 16) + 2), (d15 + -8), 13));
    r138 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), 0);
    r139 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake((((((16 + -8) + -12) - (16 + 8)) - ((16 + 16) + 2)) - 52), 25, 0.0, 25));
    if ((16 + 8) <= 0.0) goto label_0x16d0e4;
    r140 = DYMsg(self->_nicknameLabel, @selector(frame));
    r141 = DYCallSDK(CGRectGetMaxX, r140, 0);
    r142 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((((((16 + -8) + -12) - (16 + 8)) - ((16 + 16) + 2)) - 52) + 4), (((16 + 16) + 15) + 1), 0.0, 25));

label_0x16d0e4: ;
    if ((0 & 1)) goto label_0x16d100;
    r143 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d1 + -46), (d9 + 1), 46, 22));

label_0x16d100: ;
    if (!(r3 != 0)) goto label_0x16d130;
    r144 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(120, ((d9 + 25) + 2), d2, 15));

label_0x16d130: ;
    if (d14 <= 0.0) goto label_0x16d158;
    r145 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(120, (d8 + 5), d2, d3));

label_0x16d158: ;
    if (!(r6 != 0)) goto label_0x16d190;
    r146 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r147 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(120, (d8 + 5), d2, 22));

label_0x16d190: ;
    if (!self->_visibleStatCount) goto label_0x16d1bc;
    r148 = DYMsg(self, @selector(layoutProfileStats:vertically:), 0, v3);
    r149 = DYCallSDK(CGRectGetMaxY, r148, 0);
    r150 = DYMsg(self->_nHudBottomRulerLabel, @selector(setFrame:), CGRectMake(16, (16 + 7), (d15 + -20), 14));
    goto label_0x16df60;
    r151 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r151 & 1)) goto label_0x16d230;
    r152 = DYMsg(self->_bioView, @selector(attributedText));
    r153 = DYMsg(r152, @selector(length));
    if (!r153) goto label_0x16d22c;
    r154 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);

label_0x16d230: ;
    if (!r116) goto label_0x16df64;
    r155 = DYMsg(self->_vinylDiscView, @selector(setFrame:), CGRectMake(((d12 + -116) * 0.5), 0.5, 116, (d13 + 8)));
    r156 = DYMsg(self->_vinylDiscView, @selector(layer));
    r157 = DYMsg(r156, @selector(setCornerRadius:), 58);
    r158 = DYMsg(self->_vinylCenterDot, @selector(setFrame:), CGRectMake(58, 0.5, 116, (d13 + 8)));
    r159 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r160 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 1);
    r161 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(16, (d11 + 27), 62, 13));
    r162 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), 1);
    r163 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d12 - (d11 + (d14 + (d10 + 0.0)))) * 0.5), 0.5, 0.0, 26));
    if (d14 <= 0.0) goto label_0x16dbe0;
    r164 = DYMsg(self->_nicknameLabel, @selector(frame));
    r165 = DYCallSDK(CGRectGetMaxX, r164, 1);
    r166 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((((d12 - (d11 + (d14 + (d10 + 0.0)))) * 0.5) + 4), 1, 0.0, 26));
    if ((0 & 1)) goto label_0x16dbfc;
    r167 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r168 = DYCallSDK(CGRectGetMaxX, r167, 1);
    goto label_0x16dbf4;
    r169 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r169 & 1)) goto label_0x16d3d0;
    r170 = DYMsg(self->_bioView, @selector(attributedText));
    r171 = DYMsg(r170, @selector(length));
    if (!r171) goto label_0x16d3cc;
    r172 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 1);
    if (!0) goto label_0x16df64;
    r173 = DYMsg(self, @selector(layoutProfileAvatar:), 1);
    r174 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 0);
    r175 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(16, (d11 + 4), 58, 13));
    r176 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), 0);
    r177 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(16, (d11 + 20), 0.0, 30));
    if (d14 <= 0.0) goto label_0x16dcac;
    r178 = DYMsg(self->_nicknameLabel, @selector(frame));
    r179 = DYCallSDK(CGRectGetMaxX, r178, 0);
    r180 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((16 + 4), 23, 0.0, 30));
    if ((0 & 1)) goto label_0x16dcc8;
    r181 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r182 = DYCallSDK(CGRectGetMaxX, r181, 0);
    goto label_0x16dcc0;
    r183 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r183 & 1)) goto label_0x16d538;
    r184 = DYMsg(self->_bioView, @selector(attributedText));
    r185 = DYMsg(r184, @selector(length));
    if (!r185) goto label_0x16d534;
    r186 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);

label_0x16d538: ;
    if (!0) goto label_0x16df64;
    r187 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 26);
    r188 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, (d13 + ((68 + (28 + ((d12 + 10) + 78))) + 16)), 68, d3));
    r189 = DYMsg(self->_nAuroraOuterHalo, @selector(setTransform:), (v29 - 0xd0));
    r190 = DYMsg(self->_nAuroraOuterHalo, @selector(setFrame:), CGRectMake(CGAffineTransformIdentity[0x20], -4, 68, d3));
    r191 = DYMsg(self->_nAuroraOuterHalo, @selector(layer));
    r192 = DYMsg(r191, @selector(setCornerRadius:), 23);
    r193 = DYMsg(self->_nAuroraOuterHalo, @selector(bounds));
    r194 = DYMsg(self->_nAuroraOuterGrad, @selector(setFrame:), CGRectMake(23, -4, 68, d3));
    r195 = DYCallSDK(CGAffineTransformMakeRotation, r194, (v29 - 0xd0));
    r196 = DYMsg(self->_nAuroraOuterHalo, @selector(setTransform:), (v29 - 0xd0));
    r197 = DYCallSDK(CGRectInset, r196, (v29 - 0xd0));
    r198 = DYMsg(self, @selector(layoutProfileAvatar:), (v29 - 0xd0));
    r199 = DYMsg(self->_avatarRingGradient, @selector(setCornerRadius:), 20);
    r200 = DYMsg(self->_avatarImageView, @selector(layer));
    r201 = DYMsg(r200, @selector(setCornerRadius:), 18);
    r202 = DYCallSDK(CGAffineTransformMakeRotation, r200, (v29 - 0xd0));
    r203 = DYMsg(self->_avatarControl, @selector(setTransform:), (v29 - 0xd0));
    r204 = DYMsg(self->_ticketTopStampLabel, @selector(setTextAlignment:), 0);
    r205 = DYMsg(self->_ticketTopStampLabel, @selector(setFrame:), CGRectMake(((d15 + -32) + -32), -16, 68, 13));
    r206 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), 0);
    r207 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((((((d15 + -32) + -32) + -16) - d10) - -16) - 52), ((d13 + 16) + 16), 0.0, 26));
    if (84 <= 0.0) goto label_0x16ddb4;
    r208 = DYMsg(self->_nicknameLabel, @selector(frame));
    r209 = DYCallSDK(CGRectGetMaxX, r208, 0);
    r210 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((((((((d15 + -32) + -32) + -16) - d10) - -16) - 52) + 4), 17, 0.0, 26));
    if ((0 & 1)) goto label_0x16dddc;
    r211 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r212 = DYCallSDK(CGRectGetMaxX, r211, 0);
    goto label_0x16ddcc;
    r213 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r213 & 1)) goto label_0x16d7a8;
    r214 = DYMsg(self->_bioView, @selector(attributedText));
    r215 = DYMsg(r214, @selector(length));
    if (!r215) goto label_0x16d7a4;
    r216 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), 0);

label_0x16d7a8: ;
    if (!0) goto label_0x16df64;
    r217 = DYMsg(self->_nAuroraOuterHalo, @selector(setTransform:), (v29 - 0xd0));
    r218 = DYMsg(self->_nAuroraOuterHalo, @selector(setFrame:), CGRectMake(((d12 + -96) * 0.5), 0.5, 96, (d13 + 8)));
    r219 = DYMsg(self->_nAuroraOuterHalo, @selector(layer));
    r220 = DYMsg(r219, @selector(setCornerRadius:), 48);
    r221 = DYMsg(self->_nAuroraOuterHalo, @selector(bounds));
    r222 = DYMsg(self->_nAuroraOuterGrad, @selector(setFrame:), CGRectMake(48, 0.5, 96, (d13 + 8)));
    r223 = DYMsg(self, @selector(layoutProfileAvatar:), (v29 - 0xd0));
    r224 = DYMsg(self->_nicknameLabel, @selector(sizeThatFits:), (v29 - 0xd0));
    r225 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(((d12 - (d11 + (d14 + (d15 + 82)))) * 0.5), 0.5, 82, 26));
    if (d14 <= 0.0) goto label_0x16de88;
    r226 = DYMsg(self->_nicknameLabel, @selector(frame));
    r227 = DYCallSDK(CGRectGetMaxX, r226, (v29 - 0xd0));
    r228 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((((d12 - (d11 + (d14 + (d15 + 82)))) * 0.5) + 4), 1, 82, 26));
    if ((0 & 1)) goto label_0x16dea8;
    r229 = DYMsg(self->_accountSwitchCard, @selector(frame));
    r230 = DYCallSDK(CGRectGetMaxX, r229, (v29 - 0xd0));
    goto label_0x16dea0;

label_0x16d904: ;
    r231 = DYMsg(self->_bioView, @selector(attributedText));
    r232 = DYMsg(r231, @selector(length));
    if (!r232) goto label_0x16df7c;
    r233 = DYMsg(self->_bioView, @selector(wrappedHeightForWidth:), v2);
    goto label_0x16df84;
    r234 = DYMsg(self->_nicknameLabel, @selector(frame));
    r235 = DYCallSDK(CGRectGetMaxX, r234);
    r236 = DYMsg(self->_nicknameLabel, @selector(frame));
    r237 = DYCallSDK(CGRectGetMinY, r236);
    r238 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake((d8 + -24), 4, d2, d3));
    if (!(r3 != 0)) goto label_0x16c728;

label_0x16d960: ;
    r239 = DYMsg(self->_douyinIDLabel, @selector(setTextAlignment:), 0);
    r240 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(80, (d11 + 38), d2, 15));
    if (!(0 & 1)) goto label_0x16c72c;
    goto label_0x16c754;

label_0x16d990: ;
    if ((0 & 1)) goto label_0x16d9b4;
    r241 = DYMsg(self->_nicknameLabel, @selector(frame));
    r242 = DYCallSDK(CGRectGetMaxX, r241);

label_0x16d9a4: ;
    r243 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 6), 6, 46, 22));

label_0x16d9b4: ;
    if (!(r3 != 0)) goto label_0x16d9d0;
    r244 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(32, (d11 + 32), d2, 16));

label_0x16d9d0: ;
    if (!(r6 != 0)) goto label_0x16da08;
    r245 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r246 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(50, (d11 + 50), d2, 22));

label_0x16da08: ;
    r247 = DYMsg(self->_verticalSpineLabel, @selector(setFrame:), CGRectMake(((d10 + 16) + -16), -28, 28, 68));
    r248 = DYMsg(self->_nSongSealLabel, @selector(setFrame:), CGRectMake(((((d10 + 16) + -16) + -28) + 4), (d11 + 72), 20, 20));
    if (d12 <= 0.0) goto label_0x16dab4;
    r249 = DYMsg(self->_nSongBioAccentBar, @selector(setFrame:), CGRectMake(34, (d11 + 72), 2.5, 20));
    r250 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(44, (d11 + 72), ((d11 + 72) + -14), 20));
    goto label_0x16dac4;
    r251 = DYMsg(self->_nSongBioAccentBar, @selector(setFrame:), CGRectMake(44, (d11 + 72), ((d11 + 72) + -14), 20));

label_0x16dac4: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16de78;

label_0x16dae4: ;
    if ((0x87e58c & 1)) goto label_0x16db04;
    r252 = DYMsg(self->_nicknameLabel, @selector(frame));
    r253 = DYCallSDK(CGRectGetMaxX, r252);

label_0x16dafc: ;
    r254 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 6), 6, 46, 24));

label_0x16db04: ;
    if (!(r3 != 0)) goto label_0x16db24;
    r255 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(18, (d11 + 43), d2, 16));

label_0x16db24: ;
    r256 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 24);
    r257 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    if (d14 <= 0.0) goto label_0x16db7c;
    r258 = DYMsg(self[((d15 + 16) + -16)], @selector(setFrame:), CGRectMake(30, d1, d2, d3));
    goto label_0x16db84;

label_0x16db7c: ;

label_0x16db84: ;
    if (!(r6 != 0)) goto label_0x16dbc0;
    r259 = DYMsg(self[v8[0x54c]], @selector(sizeThatFits:), v2);
    r260 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(30, 64, d2, 24));

label_0x16dbc0: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16df58;

label_0x16dbe0: ;
    if ((0 & 1)) goto label_0x16dbfc;
    r261 = DYMsg(self->_nicknameLabel, @selector(frame));
    r262 = DYCallSDK(CGRectGetMaxX, r261);

label_0x16dbf4: ;
    r263 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 8), 8, 46, 24));

label_0x16dbfc: ;
    if (!(r3 != 0)) goto label_0x16dc2c;
    r264 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(24, ((d9 + 26) + 2), (d12 + -48), 16));

label_0x16dc2c: ;
    if (d13 <= 0.0) goto label_0x16dc54;
    r265 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, (d9 + 8), (d12 + -56), d3));

label_0x16dc54: ;
    if (!(r6 != 0)) goto label_0x16dc94;
    r266 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r267 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(((d12 - d2) * 0.5), (d9 + 4), d2, 24));

label_0x16dc94: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16dda4;

label_0x16dcac: ;
    if ((0 & 1)) goto label_0x16dcc8;
    r268 = DYMsg(self->_nicknameLabel, @selector(frame));
    r269 = DYCallSDK(CGRectGetMaxX, r268);

label_0x16dcc0: ;
    r270 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 6), 6, 46, 24));

label_0x16dcc8: ;
    r271 = DYMsg(self->_hairlineDivider, @selector(setFrame:), CGRectMake(16, d1, d2, 0.8));
    if (!(r3 != 0)) goto label_0x16dd10;
    r272 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(16, d1, (d15 * 0.6), 16));

label_0x16dd10: ;
    if (!(r6 != 0)) goto label_0x16dd58;
    r273 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r274 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(((0.4 + 16) - d2), (d8 + -3), d2, 22));

label_0x16dd58: ;
    if (d13 <= 0.0) goto label_0x16dd90;
    r275 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(16, (d8 + 6), d2, d3));

label_0x16dd90: ;
    if (!self->_visibleStatCount) goto label_0x16df60;
    goto label_0x16df58;

label_0x16ddb4: ;
    if ((0 & 1)) goto label_0x16dddc;
    r276 = DYMsg(self->_nicknameLabel, @selector(frame));
    r277 = DYCallSDK(CGRectGetMaxX, r276);

label_0x16ddcc: ;
    r278 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 6), 6, 46, 22));

label_0x16dddc: ;
    if (!(r3 != 0)) goto label_0x16ddf8;
    r279 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(32, (d13 + 44), d2, 16));
    if (d12 <= 0.0) goto label_0x16de24;
    r280 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(32, ((d13 + 64) + 8), d2, 16));

label_0x16de24: ;
    if (!(r6 != 0)) goto label_0x16de5c;
    r281 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r282 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(32, (d8 + 6), d2, 22));

label_0x16de5c: ;
    if (!self->_visibleStatCount) goto label_0x16df60;

label_0x16de74: ;

label_0x16de78: ;
    goto label_0x16df58;

label_0x16de88: ;
    if ((0 & 1)) goto label_0x16dea8;
    r283 = DYMsg(self->_nicknameLabel, @selector(frame));
    r284 = DYCallSDK(CGRectGetMaxX, r283);

label_0x16dea0: ;
    r285 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d0 + 8), 8, 46, 24));

label_0x16dea8: ;
    if (!(r3 != 0)) goto label_0x16decc;
    r286 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(24, (d10 + 4), (d12 + -48), 16));

label_0x16decc: ;
    if (!(r6 != 0)) goto label_0x16df0c;
    r287 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r288 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake(((d12 - d2) * 0.5), (d10 + 4), d2, 24));

label_0x16df0c: ;
    if (d13 <= 0.0) goto label_0x16df38;
    r289 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake(28, (d10 + 8), (d12 + -56), d3));

label_0x16df38: ;
    if (!self->_visibleStatCount) goto label_0x16df60;

label_0x16df58: ;

label_0x16df5c: ;
    r290 = DYMsg(v0, @selector(layoutProfileStats:vertically:), v2, v3);

label_0x16df60: ;

label_0x16df64: ;
    return d0;

label_0x16df7c: ;

label_0x16df88: ;
    if (!self->_visibleStatCount) goto label_0x16dfcc;

label_0x16dfcc: ;
    if (!0) goto label_0x16df64;
    r291 = DYMsg(self->_nGalleryPillarView, @selector(setFrame:), CGRectMake(16, 198, d2, d3));
    r292 = DYMsg(self->_nGalleryPillarView, @selector(bounds));
    r293 = DYMsg(self->_nGalleryPillarGrad, @selector(setFrame:), CGRectMake(16, 198, d2, d3));
    r294 = DYMsg(self->_nOnlinePillLabel, @selector(setFrame:), CGRectMake(10, 10, 52, 18));
    r295 = DYMsg(self, @selector(layoutProfileAvatar:), v2);
    r296 = DYMsg(self->_nicknameLabel, @selector(setTextAlignment:), 1);
    r297 = DYMsg(self->_nicknameLabel, @selector(setFrame:), CGRectMake(24, 38, 52, 24));
    if (!(r3 != 0)) goto label_0x16e0ac;
    r298 = DYMsg(self->_douyinIDLabel, @selector(setTextAlignment:), 1);
    r299 = DYMsg(self->_douyinIDLabel, @selector(setFrame:), CGRectMake(24, ((((d11 + 38) + 66) + 12) + 26), 52, 15));

label_0x16e0ac: ;
    if (!(r6 != 0)) goto label_0x16e0fc;
    r300 = DYMsg(self->_locationLabel, @selector(sizeThatFits:), v2);
    r301 = DYMsg(self->_locationCard, @selector(setFrame:), CGRectMake((d15 - 58), (d10 + -32), 58, 22));

label_0x16e0fc: ;
    if (d2 <= 0.0) goto label_0x16e124;
    r302 = DYMsg(self->_accountSwitchCard, @selector(setFrame:), CGRectMake(((d8 - d2) + -8), (d11 + 8), d2, d3));

label_0x16e124: ;
    r303 = DYMsg(self->_bentoIdentityCard, @selector(setCornerRadius:), 20);
    r304 = DYMsg(self->_bentoIdentityCard, @selector(setFrame:), CGRectMake(20, d1, d2, d3));
    r305 = DYMsg(self->_bioView, @selector(isHidden));
    if ((r305 & 1)) goto label_0x16e170;
    r306 = DYMsg(self->_bioView, @selector(setFrame:), CGRectMake((d9 + 12), (d11 + 12), (d8 + -24), d3));

label_0x16e170: ;
    if ((0 & 1)) goto label_0x16e194;
    r307 = DYMsg(self->_editPillCard, @selector(setFrame:), CGRectMake((d9 + 12), ((d11 + d12) + -30), (d8 + -24), 24));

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
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileHeaderDidTapAvatar));
    return;
}

// [0x16e1ec..0x16e218]
- (void)onTapAvatarPlus {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileHeaderDidTapAvatarPlus));
    return;
}

// [0x16e218..0x16e244]
- (void)onTapEditProfile {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileHeaderDidTapEditProfile));
    return;
}

// [0x16e244..0x16e270]
- (void)onTapAccountSwitch {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileHeaderDidTapAccountSwitch));
    return;
}

// [0x16e270..0x16e2b0]
- (void)onTapStatColumn:(id)onTapStatColumn {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(onTapStatColumn, @selector(tag));
    r3 = DYMsg(r1, @selector(profileHeaderDidTapStatAtIndex:), r2);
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


@end
