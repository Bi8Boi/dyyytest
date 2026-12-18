// ============================================================================
//  TKKSChatEditorialNavBar.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatEditorialNavBar : UIView
//  Layout    : Binary Class @ 0x881a10 | Instance Size: 232 bytes
//  Members   : 30 ivars, 30 properties, 74 methods, 9 helper/hook funcs
//  Class Refs: NSArray, NSString, TKKSConfig, TKKSGlassCardView, TKKSImageLoader, UIBlurEffect, UIButton, UIColor (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x128de4..0x129064] // Refs: UIBlurEffect, UIColor, UIGlassEffect, UIViewPropertyAnimator
DYVal hook_or_fn_0x128de4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0;
    DYVal v3, v30, v4, v8;
    double d0 = 0.0;
    if (v8 != 2) goto label_0x128e78;
    r1 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", arg1, v30, arg3);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x128ebc;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x128ebc;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r1, (arg0 == 3));
    if (!r3) goto label_0x128ebc;
    r4 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r1, (arg0 == 3), arg3);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, (arg0 == 3), arg3);
    if (!(r5 & 1)) goto label_0x128ee0;
    r6 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r4, (arg0 == 3), arg3);
    r7 = DYMsg(r3, r6, 1);
    goto label_0x128ee0;

label_0x128e78: ;
    r8 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg1 == 1) ? 13 : ((arg1 == 2) ? DYVal(18 ) : DYVal(8))));
    goto label_0x128ee4;

label_0x128ebc: ;
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg0 == 3) ? 6 : (6 + 1)));

label_0x128ee0: ;

label_0x128ee4: ;
    r10 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), ((0 != 0) ? DYVal(0 ) : DYVal(r9)));
    if (!0) goto label_0x128f7c;
    if (!r9) goto label_0x128f7c;
    r11 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:curve:animations:), 3, &local_0x0, v4);
    r12 = DYMsg(r11, @selector(setPausesOnCompletion:), 1);
    r13 = DYMsg(r11, @selector(setFractionComplete:), 1);
    r14 = DYCallSDK(objc_setAssociatedObject, r10, "tkks_ch_frost_anim", r11, 1);

label_0x128f7c: ;
    if (arg0 == 1) goto label_0x128f9c;
    if (arg0 != 1) goto label_0x128fa4;
    goto label_0x128fa0;

label_0x128f9c: ;
    r15 = DYMsg(r10, @selector(setOverrideUserInterfaceStyle:), 1);
    r16 = DYMsg(r10, @selector(setUserInteractionEnabled:), 0);
    r17 = DYMsg(r10, @selector(setClipsToBounds:), 1);
    r18 = DYMsg(r10, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), d0);
    r20 = DYMsg(r10, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r22 = DYMsg(r10, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderWidth:), 0.55);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), v3);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(r10, @selector(layer));
    r27 = DYMsg(r26, @selector(setBorderColor:), r25);
    r28 = DYMsg(r10, @selector(setAutoresizingMask:), 18);
    return r10;

label_0x128fa0: ;
label_0x128fa4: ;
    return (DYVal)DYVal();
}

// [0x129064..0x1290d4] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x129064(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setText:), arg0);
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg0, arg3);
    r4 = DYMsg(r1, @selector(setFont:), r3);
    r5 = DYMsg(r1, @selector(setTextColor:), arg1);
    r6 = DYMsg(r1, @selector(setLineBreakMode:), 4);
    return r1;
}

// [0x1290d4..0x1291b8] // Refs: TKKSImageLoader, UIColor, UIImageView
DYVal hook_or_fn_0x1290d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r2 = DYMsg(r1, @selector(setContentMode:), 2);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), 0.5);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r7 = DYMsg(r1, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r9 = DYMsg(arg0, @selector(avatarURL));
    r10 = DYMsg(arg0, @selector(placeholderAvatar));
    r11 = DYMsg(arg0, @selector(title));
    r12 = DYMsg(r8, @selector(loadURL:placeholder:title:intoImageView:), r9, r10, r11, r1);
    return r1;
}

// [0x1291b8..0x129284] // Refs: NSString, UIColor
DYVal hook_or_fn_0x1291b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (arg0 > 0x63) goto label_0x129200;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x129208;

label_0x129200: ;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r3 = hook_or_fn_0x129064(@"99+", r2);
    r4 = DYMsg(r3, @selector(setTextAlignment:), 1);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r6 = DYMsg(r3, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(r3, @selector(setClipsToBounds:), 1);
    r8 = DYMsg(r3, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 8);
    return r3;

label_0x129208: ;
    return (DYVal)DYVal();
}

// [0x129284..0x129288]
DYVal hook_or_fn_0x129284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setEffect:), arg2);
}

// [0x129288..0x1292ec] // Refs: UIColor
DYVal hook_or_fn_0x129288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x1292d0;
    goto label_0x1292d4;

label_0x1292d0: ;

label_0x1292d4: ;
    r2 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    return r2;
}

// [0x1292ec..0x129338] // GlobalBlock struct @ 0x73e190 | Refs: UIColor
DYVal __global_block_invoke_0x1292ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x129314;
    goto label_0x129324;

label_0x129314: ;

label_0x129324: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    return r2;
}

// [0x129338..0x129384] // GlobalBlock struct @ 0x73e170 | Refs: UIColor
DYVal __global_block_invoke_0x129338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x129360;
    goto label_0x129370;

label_0x129360: ;

label_0x129370: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    return r2;
}

// [0x129384..0x1293d0]
DYVal hook_or_fn_0x129384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x28][0x8][0x18]) goto label_0x1293ac;
    r1 = DYMsg(arg0[0x20], @selector(appendString:), @"\n");
    r2 = DYMsg(arg0[0x20], @selector(appendString:), arg1);
    *(arg0[0x28][0x8] + 0x18) = (arg0[0x28][0x8][0x18] + 1);
    return arg1;

label_0x1293ac: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSChatEditorialNavBar

@implementation TKKSChatEditorialNavBar

// [0x1293d0..0x12942c]
- (CGRect)avatarFrameInView:(id)avatarFrameInView {
    DYVal r1, r2, r3, r4;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(avatarImageView));
    r2 = DYMsg(self, @selector(avatarImageView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(r1, @selector(convertRect:toView:), avatarFrameInView, v3);
    return CGRectMake(avatarFrameInView, d1, d2, d3);
}

// [0x12942c..0x129498]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatEditorialNavBar")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x12948c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSChatEditorialNavBar *)(id)DYVal(r1))->_backdropLuminance = 0x3fe0000000000000;
    r4 = DYMsg(r1, @selector(setupUI));

label_0x12948c: ;
    return r1;
}

// [0x129498..0x129b28]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123;
    DYVal v2, v3, v5;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    self->_backGlass = r1;
    r2 = DYMsg(self->_backGlass, @selector(setInteractiveGlass:), 1);
    r3 = DYMsg(self->_backGlass, @selector(setCapsuleShape:), 1);
    r4 = DYMsg(self, @selector(addSubview:), self->_backGlass);
    r5 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_backChevronView = r5;
    r6 = DYMsg(self->_backChevronView, @selector(setContentMode:), 1);
    r7 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r8 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r7);
    r9 = DYMsg(r8, @selector(imageWithRenderingMode:), 2);
    r10 = DYMsg(self->_backChevronView, @selector(setImage:), r9);
    r11 = DYMsg(self->_backGlass, @selector(contentView));
    r12 = DYMsg(r11, @selector(addSubview:), self->_backChevronView);
    r13 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_unreadLabel = r13;
    r14 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_backChevronView, r7);
    r15 = DYMsg(self->_unreadLabel, @selector(setFont:), r14);
    r16 = DYMsg(self->_unreadLabel, @selector(setTextAlignment:), 0);
    r17 = DYMsg(self->_unreadLabel, @selector(setHidden:), 1);
    r18 = DYMsg(self->_backGlass, @selector(contentView));
    r19 = DYMsg(r18, @selector(addSubview:), self->_unreadLabel);
    r20 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_backButton = r20;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r22 = DYMsg(self->_backButton, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(self->_backButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleTapBack), 64);
    r24 = DYMsg(self->_backGlass, @selector(contentView));
    r25 = DYMsg(r24, @selector(addSubview:), self->_backButton);
    r26 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_backButton, @selector(handleTapBack));
    self->_titleGlass = r26;
    r27 = DYMsg(self->_titleGlass, @selector(setInteractiveGlass:), 1);
    r28 = DYMsg(self->_titleGlass, @selector(setCapsuleShape:), 1);
    r29 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r30 = DYMsg(r29, @selector(chatNicknameMarqueeEnabled));
    r31 = DYMsg(self->_titleGlass, @selector(setOrbitalRimEnabled:), r30);
    r32 = DYMsg(self, @selector(addSubview:), self->_titleGlass);
    r33 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_titleTapButton = r33;
    r34 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r35 = DYMsg(self->_titleTapButton, @selector(setBackgroundColor:), r34);
    r36 = DYMsg(self->_titleTapButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleTapAvatarDetail), 64);
    r37 = DYMsg(self->_titleGlass, @selector(contentView));
    r38 = DYMsg(r37, @selector(addSubview:), self->_titleTapButton);
    r39 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_subtitleLabel = r39;
    r40 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_titleTapButton, @selector(handleTapAvatarDetail));
    r41 = DYMsg(self->_subtitleLabel, @selector(setFont:), r40);
    r42 = DYMsg(self->_subtitleLabel, @selector(setLineBreakMode:), 4);
    r43 = DYMsg(self->_subtitleLabel, @selector(setTextAlignment:), 1);
    r44 = DYMsg(self->_subtitleLabel, @selector(setUserInteractionEnabled:), 0);
    r45 = DYMsg(self->_subtitleLabel, @selector(setHidden:), 1);
    r46 = DYMsg(self->_titleTapButton, @selector(addSubview:), self->_subtitleLabel);
    r47 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_titleLabel = r47;
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_subtitleLabel, @selector(handleTapAvatarDetail));
    r49 = DYMsg(self->_titleLabel, @selector(setFont:), r48);
    r50 = DYMsg(self->_titleLabel, @selector(setLineBreakMode:), 4);
    r51 = DYMsg(self->_titleLabel, @selector(setUserInteractionEnabled:), 0);
    r52 = DYMsg(self->_titleTapButton, @selector(addSubview:), self->_titleLabel);
    r53 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_streakPill = r53;
    r54 = DYMsg(self->_streakPill, @selector(setUserInteractionEnabled:), 0);
    r55 = DYMsg(self->_streakPill, @selector(layer));
    r56 = DYMsg(r55, @selector(setCornerRadius:), 10);
    r57 = DYMsg(self->_streakPill, @selector(layer));
    r58 = DYMsg(r57, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r59 = DYMsg(self->_streakPill, @selector(layer));
    r60 = DYMsg(r59, @selector(setBorderWidth:), 0.0);
    r61 = DYMsg(self->_streakPill, @selector(setHidden:), 1);
    r62 = DYMsg(self->_titleTapButton, @selector(addSubview:), self->_streakPill);
    r63 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_streakIconView = r63;
    r64 = DYMsg(self->_streakIconView, @selector(setContentMode:), 1);
    r65 = DYMsg(self->_streakIconView, @selector(setUserInteractionEnabled:), 0);
    r66 = DYMsg(self->_streakPill, @selector(addSubview:), self->_streakIconView);
    r67 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_streakCountLabel = r67;
    r68 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_streakIconView, @selector(handleTapAvatarDetail));
    r69 = DYMsg(self->_streakCountLabel, @selector(setFont:), r68);
    r70 = DYMsg(self->_streakCountLabel, @selector(setTextAlignment:), 0);
    r71 = DYMsg(self->_streakCountLabel, @selector(setUserInteractionEnabled:), 0);
    r72 = DYMsg(self->_streakPill, @selector(addSubview:), self->_streakCountLabel);
    r73 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_streakCountLabel, @selector(handleTapAvatarDetail));
    self->_rightCapsule = r73;
    r74 = DYMsg(self->_rightCapsule, @selector(setInteractiveGlass:), 1);
    r75 = DYMsg(self->_rightCapsule, @selector(setCapsuleShape:), 1);
    r76 = DYMsg(self, @selector(addSubview:), self->_rightCapsule);
    r77 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_callButton = r77;
    r78 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r79 = DYMsg(self->_callButton, @selector(setBackgroundColor:), r78);
    r80 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, @selector(handleTapAvatarDetail));
    r81 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"phone", r80);
    r82 = DYMsg(r81, @selector(imageWithRenderingMode:), 2);
    r83 = DYMsg(self->_callButton, @selector(setImage:forState:), r82, 0);
    r84 = DYMsg(self->_callButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleTapCall), 64);
    r85 = DYMsg(self->_rightCapsule, @selector(contentView));
    r86 = DYMsg(r85, @selector(addSubview:), self->_callButton);
    r87 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_capsuleDivider = r87;
    r88 = DYMsg(self->_capsuleDivider, @selector(setUserInteractionEnabled:), 0);
    r89 = DYMsg(self->_rightCapsule, @selector(contentView));
    r90 = DYMsg(r89, @selector(addSubview:), self->_capsuleDivider);
    r91 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_avatarButton = r91;
    r92 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r93 = DYMsg(self->_avatarButton, @selector(setBackgroundColor:), r92);
    r94 = DYMsg(self->_avatarButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleTapAvatarDetail), 64);
    r95 = DYMsg(self->_rightCapsule, @selector(contentView));
    r96 = DYMsg(r95, @selector(addSubview:), self->_avatarButton);
    r97 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    self->_avatarImageView = r97;
    r98 = DYMsg(self->_avatarImageView, @selector(setContentMode:), 2);
    r99 = DYMsg(self->_avatarImageView, @selector(setClipsToBounds:), 1);
    r100 = DYMsg(self->_avatarImageView, @selector(layer));
    r101 = DYMsg(r100, @selector(setCornerRadius:), 15);
    r102 = DYMsg(self->_avatarImageView, @selector(layer));
    r103 = DYMsg(r102, @selector(setBorderWidth:), 0.8);
    r104 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleTapAvatarDetail));
    r105 = DYMsg(r104, @selector(CGColor));
    r106 = DYMsg(self->_avatarImageView, @selector(layer));
    r107 = DYMsg(r106, @selector(setBorderColor:), r105);
    r108 = DYMsg(self->_avatarImageView, @selector(setUserInteractionEnabled:), 0);
    r109 = DYMsg(self->_avatarButton, @selector(addSubview:), self->_avatarImageView);
    r110 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_onlineDotView = r110;
    r111 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_avatarImageView, @selector(handleTapAvatarDetail), 64, v5);
    r112 = DYMsg(self->_onlineDotView, @selector(setBackgroundColor:), r111);
    r113 = DYMsg(self->_onlineDotView, @selector(layer));
    r114 = DYMsg(r113, @selector(setCornerRadius:), 4.5);
    r115 = DYMsg(self->_onlineDotView, @selector(layer));
    r116 = DYMsg(r115, @selector(setBorderWidth:), 1.5);
    r117 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r118 = DYMsg(r117, @selector(CGColor));
    r119 = DYMsg(self->_onlineDotView, @selector(layer));
    r120 = DYMsg(r119, @selector(setBorderColor:), r118);
    r121 = DYMsg(self->_onlineDotView, @selector(setHidden:), 1);
    r122 = DYMsg(self->_onlineDotView, @selector(setUserInteractionEnabled:), 0);
    r123 = DYMsg(self->_avatarButton, @selector(addSubview:), self->_onlineDotView);
    DYMsg(self, @selector(applyContrastAppearance));
    return;
}

// [0x129b28..0x129b8c]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatEditorialNavBar")), @selector(hitTest:withEvent:), hitTest, withEvent);
    if (r1 == self) goto label_0x129b78;
    goto label_0x129b7c;

label_0x129b78: ;
    return 0;

label_0x129b7c: ;
    return (id)DYVal();
}

// [0x129b8c..0x129bd8]
- (void)handleTapBack {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapBack));
    if (!r1) goto label_0x129bd0;
    r2 = DYMsg(self, @selector(onTapBack));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x129bd0: ;
    return;
}

// [0x129bd8..0x129c24]
- (void)handleTapCall {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapCall));
    if (!r1) goto label_0x129c1c;
    r2 = DYMsg(self, @selector(onTapCall));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x129c1c: ;
    return;
}

// [0x129c24..0x129c70]
- (void)handleTapAvatarDetail {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapAvatarDetail));
    if (!r1) goto label_0x129c68;
    r2 = DYMsg(self, @selector(onTapAvatarDetail));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x129c68: ;
    return;
}

// [0x129c70..0x129d20]
- (id)streakAccentColorForDays:(NSInteger)streakAccentColorForDays {
    DYVal r1;
    DYVal v0, v2, v3, v4, v5;
    if (streakAccentColorForDays < 0x12c) goto label_0x129ca4;
    goto label_0x129d08;

label_0x129ca4: ;
    if (v2 < 0x64) goto label_0x129ccc;
    goto label_0x129d08;

label_0x129ccc: ;
    if (v2 < 30) goto label_0x129cf4;
    goto label_0x129d08;

label_0x129cf4: ;

label_0x129d08: ;
    r1 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    return r1;
}

// [0x129d20..0x12a1dc]
- (void)updateWithTitle:(id)title subtitle:(id)subtitle streakDays:(NSInteger)streakDays streakIcon:(id)streakIcon unreadCount:(NSInteger)unreadCount avatarImage:(id)avatarImage avatarURL:(id)avatarURL isOnline:(BOOL)isOnline showCallButton:(BOOL)showCallButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal v2, v29, v3;
    r1 = DYMsg(title, @selector(length));
    r2 = DYMsg(subtitle, @selector(length));
    if (self->_showCallButton != v29[0x19]) goto label_0x129e2c;
    if ((unreadCount < 1) == (self->_currentUnreadCount > 0)) goto label_0x129e2c;
    if (self->_currentStreakDays != streakDays) goto label_0x129e2c;
    r3 = DYMsg(self->_currentTitle, @selector(isEqualToString:), ((r1 == 0) ? DYVal(@"聊天" ) : DYVal(title)));
    if (!r3) goto label_0x129e2c;
    r4 = DYMsg(self->_currentSubtitle, @selector(length));
    r5 = DYMsg(((r2 == 0) ? DYVal(0 ) : DYVal(subtitle)), @selector(length));
    goto label_0x129e30;

label_0x129e2c: ;

label_0x129e30: ;
    r6 = DYMsg(((r1 == 0) ? DYVal(@"聊天" ) : DYVal(title)), @selector(copy));
    self->_currentTitle = r6;
    r7 = DYMsg(((r2 == 0) ? DYVal(0 ) : DYVal(subtitle)), @selector(copy));
    self->_currentSubtitle = r7;
    self->_currentStreakDays = streakDays;
    if (!streakIcon) goto label_0x129e88;
    self->_nativeStreakIcon = streakIcon;

label_0x129e88: ;
    self->_currentUnreadCount = unreadCount;
    self->_showCallButton = v29[0x19];
    self->_isOnline = v29[0x18];
    r8 = DYMsg(self->_titleLabel, @selector(setText:), ((r1 == 0) ? DYVal(@"聊天" ) : DYVal(title)));
    r9 = DYMsg(((r2 == 0) ? DYVal(0 ) : DYVal(subtitle)), @selector(length));
    r10 = DYMsg(self->_subtitleLabel, @selector(setText:), ((r9 == 0) ? 0 : ((r2 == 0) ? DYVal(0 ) : DYVal(subtitle))));
    r11 = DYMsg(self->_subtitleLabel, @selector(setHidden:), (r9 == 0));
    if (streakDays < 1) goto label_0x129f44;
    r12 = DYMsg(self->_streakPill, @selector(setHidden:), 0);
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r14 = DYMsg(self->_streakCountLabel, @selector(setText:), r13);
    if (!self->_nativeStreakIcon) goto label_0x129f5c;
    r15 = DYMsg(self->_streakIconView, @selector(setImage:), self->_nativeStreakIcon);
    goto label_0x129fd4;
    r16 = DYMsg(r15, @selector(setHidden:), 1);
    r17 = DYMsg(self->_streakCountLabel, @selector(setText:), 0);
    goto label_0x129fd4;

label_0x129f5c: ;
    r18 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, v3);
    r19 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"flame.fill", r18);
    r20 = DYMsg(r19, @selector(imageWithRenderingMode:), 2);
    r21 = DYMsg(self->_streakIconView, @selector(setImage:), r20);

label_0x129fd4: ;
    if (unreadCount < 1) goto label_0x12a00c;
    if (unreadCount > 0x63) goto label_0x12a028;
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x12a030;

label_0x12a00c: ;
    r23 = DYMsg(self->_unreadLabel, @selector(setHidden:), 1);
    r24 = DYMsg(self->_unreadLabel, @selector(setText:), 0);
    goto label_0x12a074;

label_0x12a028: ;

label_0x12a030: ;
    r25 = DYMsg(self->_unreadLabel, @selector(text));
    r26 = DYMsg(r25, @selector(isEqualToString:), @"99+");
    if ((r26 & 1)) goto label_0x12a064;
    r27 = DYMsg(self->_unreadLabel, @selector(setText:), @"99+");

label_0x12a064: ;
    r28 = DYMsg(self->_unreadLabel, @selector(setHidden:), 0);

label_0x12a074: ;
    r29 = DYMsg(self->_callButton, @selector(setHidden:), v2);
    r30 = DYMsg(self->_capsuleDivider, @selector(setHidden:), v2);
    r31 = DYMsg(self->_onlineDotView, @selector(setHidden:), v2);
    if (!avatarImage) goto label_0x12a114;
    r32 = DYMsg(self->_avatarImageView, @selector(setImage:), avatarImage);
    r33 = DYMsg(v29[0x10], @selector(copy));
    self->_currentAvatarURL = r33;

label_0x12a0d8: ;
    if (!1) goto label_0x12a0e8;
    r34 = DYMsg(self, @selector(setNeedsLayout));

label_0x12a0e8: ;
    r35 = DYMsg(self, @selector(applyContrastAppearance));
    return;
    r36 = DYMsg(v29[0x10], @selector(length));
    if (!r36) goto label_0x12a130;
    r37 = DYMsg(self->_currentAvatarURL, @selector(isEqualToString:), v29[0x10]);
    if (!(r37 & 1)) goto label_0x12a17c;

label_0x12a130: ;
    r38 = DYMsg(self->_avatarImageView, @selector(image));
    if (r38) goto label_0x12a0d8;
    r39 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r40 = DYMsg(r39, @selector(loadURL:placeholder:title:intoImageView:), 0, 0, ((r1 == 0) ? DYVal(@"聊天" ) : DYVal(title)), self->_avatarImageView);
    goto label_0x12a0d4;
    r41 = DYMsg(v29[0x10], @selector(copy));
    self->_avatarImageView = r41;
    r42 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r43 = DYMsg(self->_avatarImageView, @selector(image));
    r44 = DYMsg(r42, @selector(loadURL:placeholder:title:intoImageView:), v29[0x10], r43, ((r1 == 0) ? DYVal(@"聊天" ) : DYVal(title)), self->_avatarImageView);
    goto label_0x12a0d4;

label_0x129f44: ;
label_0x12a0d4: ;
label_0x12a114: ;
label_0x12a17c: ;
    return;
}

// [0x12a1dc..0x12a1f8]
- (void)setLightBackdrop:(BOOL)lightBackdrop backdropLuminance:(double)backdropLuminance {
    self->_lightBackdrop = lightBackdrop;
    self->_backdropLuminance = lightBackdrop;
    DYMsg(self, @selector(applyContrastAppearance));
    return;
}

// [0x12a1f8..0x12a1fc]
- (void)refreshAppearance {
    DYMsg(self, @selector(applyContrastAppearance));
    return;
}

// [0x12a1fc..0x12a758]
- (void)applyContrastAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x20, local_0x68, local_0x80;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    if (!(self->_lightBackdrop & 1)) goto label_0x12a308;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x12a398;

label_0x12a308: ;
    r5 = DYMsg(g_data_0x5c0bb0, @selector(colorWithWhite:alpha:), v2, v3);
    r6 = DYMsg(g_data_0x5c0bb0, @selector(colorWithWhite:alpha:), v2, v3);
    r7 = DYMsg(g_data_0x5c0bb0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x12a398: ;
    r8 = hook_or_fn_0x13ead4(r5);
    r9 = hook_or_fn_0x13ead4(r6);
    r10 = DYMsg(self->_backChevronView, @selector(setTintColor:), r8);
    r11 = DYMsg(self->_unreadLabel, @selector(setTextColor:), r8);
    r12 = DYMsg(self->_callButton, @selector(setTintColor:), r8);
    r13 = DYMsg(self->_capsuleDivider, @selector(setBackgroundColor:), r7);
    r14 = DYMsg(self->_titleLabel, @selector(setTextColor:), r8);
    r15 = DYMsg(self->_subtitleLabel, @selector(setTextColor:), r9);
    r16 = DYMsg(self, @selector(streakAccentColorForDays:), self->_currentStreakDays);
    r17 = DYMsg(self->_streakIconView, @selector(setTintColor:), r16);
    if ((self->_lightBackdrop & 1)) goto label_0x12a478;
    r18 = DYMsg(g_data_0x5c0bb0, @selector(colorWithRed:green:blue:alpha:), r16, v3, v4, v5);

label_0x12a478: ;
    r19 = DYMsg(self->_streakCountLabel, @selector(setTextColor:), r18);
    if (!(self->_lightBackdrop & 1)) goto label_0x12a498;
    goto label_0x12a4a0;

label_0x12a4a0: ;
    r20 = DYMsg(r16, @selector(colorWithAlphaComponent:), v2);
    r21 = DYMsg(self->_streakPill, @selector(setBackgroundColor:), r20);
    if (!(self->_lightBackdrop & 1)) goto label_0x12a500;
    r22 = DYMsg(self->_streakPill, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderWidth:), 0.0);
    goto label_0x12a528;

label_0x12a500: ;
    r24 = DYMsg(self->_streakPill, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderWidth:), 0.0);

label_0x12a528: ;
    r26 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(self->_avatarImageView, @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderColor:), r27);
    if (!(self->_lightBackdrop & 1)) goto label_0x12a58c;
    r30 = DYMsg(g_data_0x5c0bb0, @selector(whiteColor));
    goto label_0x12a5c8;

label_0x12a58c: ;
    r31 = DYMsg(g_data_0x5c0bb0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r32 = DYMsg(r31, @selector(CGColor));
    r33 = DYMsg(self->_onlineDotView, @selector(layer));
    r34 = DYMsg(r33, @selector(setBorderColor:), r32);
    r35 = DYMsg(self->_titleLabel, @selector(layer));
    r36 = DYMsg(r35, @selector(setShadowOpacity:), r32);
    r37 = DYMsg(self->_titleLabel, @selector(layer));
    r38 = DYMsg(r37, @selector(setShadowOpacity:), r32);
    r39 = DYMsg(self->_backGlass, @selector(setOverrideUserInterfaceStyle:), 2);
    r40 = DYMsg(self->_titleGlass, @selector(setOverrideUserInterfaceStyle:), 2);
    r41 = DYMsg(self->_rightCapsule, @selector(setOverrideUserInterfaceStyle:), 2);
    r42 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r43 = DYMsg(r42, @selector(chatNicknameMarqueeEnabled));
    r44 = DYMsg(self->_titleGlass, @selector(setOrbitalRimEnabled:), r43);
    r45 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x68, 3);
    r46 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (!r46) goto label_0x12a72c;

label_0x12a6e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x12a6f8;
    r47 = DYCallSDK(objc_enumerationMutation, r45);
    r48 = DYMsg((*DYVal(v8))[0], @selector(setGlassTintColor:), 0);
    r49 = DYMsg((*DYVal(v8))[0], @selector(setTintAlpha:), 0);
    r50 = DYMsg((*DYVal(v8))[0], @selector(refreshGlassAppearance));
    if ((0 + 1) < r46) goto label_0x12a6ec;
    r51 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (r51) goto label_0x12a6e8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x12a754;
    return;

label_0x12a754: ;

label_0x12a498: ;
label_0x12a5c8: ;
label_0x12a6ec: ;
label_0x12a6f8: ;
label_0x12a72c: ;
    return;
}

// [0x12a758..0x12acd8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal v0, v2, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSChatEditorialNavBar")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    if (d8 > 80) goto label_0x12acd0;
    r4 = DYMsg(self->_unreadLabel, @selector(isHidden));
    if ((r4 & 1)) goto label_0x12a80c;
    r5 = DYMsg(self->_unreadLabel, @selector(text));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x12a80c;
    r7 = DYMsg(self->_unreadLabel, @selector(sizeThatFits:), v2);
    goto label_0x12a814;

label_0x12a80c: ;

label_0x12a814: ;
    r8 = DYMsg(self->_backGlass, @selector(setFrame:), CGRectMake(14, d1, d2, 38));
    r9 = DYMsg(self->_backGlass, @selector(setCornerRadius:), 19);
    r10 = DYMsg(self->_backGlass, @selector(bounds));
    r11 = DYMsg(self->_backButton, @selector(setFrame:), CGRectMake(19, d1, d2, 38));
    r12 = DYMsg(self->_unreadLabel, @selector(isHidden));
    if (!r12) goto label_0x12a880;
    goto label_0x12a8b4;

label_0x12a880: ;
    r13 = DYMsg(self->_backChevronView, @selector(setFrame:), CGRectMake(10, 10, 14, 17));

label_0x12a8b4: ;
    r14 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r15 = DYMsg(self->_rightCapsule, @selector(setFrame:), CGRectMake(((d8 + -14) - d9), (d10 + -20), d2, 40));
    r16 = DYMsg(self->_rightCapsule, @selector(setCornerRadius:), 20);
    if (self->_showCallButton != 1) goto label_0x12a970;
    r17 = DYMsg(self->_callButton, @selector(setFrame:), CGRectMake(2, 0.0, 36, 40));
    r18 = DYMsg(self->_capsuleDivider, @selector(setFrame:), CGRectMake(39, 12, 0.75, 16));
    goto label_0x12a980;
    r19 = DYMsg(self->_rightCapsule, @selector(bounds));

label_0x12a980: ;
    r20 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r21 = DYMsg(self->_avatarButton, @selector(bounds));
    r22 = DYMsg(self->_avatarButton, @selector(bounds));
    r23 = DYMsg(self->_avatarImageView, @selector(setFrame:), CGRectMake(((d3 + -30) * 0.5), ((d2 + -30) * 0.5), 30, 30));
    r24 = DYMsg(self->_avatarImageView, @selector(layer));
    r25 = DYMsg(r24, @selector(setCornerRadius:), 15);
    r26 = DYMsg(self->_avatarImageView, @selector(frame));
    r27 = DYCallSDK(CGRectGetMaxX, r26);
    r28 = DYMsg(self->_avatarImageView, @selector(frame));
    r29 = DYCallSDK(CGRectGetMaxY, r28);
    r30 = DYMsg(self->_onlineDotView, @selector(setFrame:), CGRectMake(15, (15 + -8.5), 9, 9));
    r31 = DYMsg(self->_backGlass, @selector(frame));
    r32 = DYCallSDK(CGRectGetMaxX, r31);
    r33 = DYMsg(self->_rightCapsule, @selector(frame));
    r34 = DYCallSDK(CGRectGetMinX, r33);
    r35 = DYMsg(self->_subtitleLabel, @selector(isHidden));
    if (!(r35 & 1)) goto label_0x12aa60;
    goto label_0x12aa7c;

label_0x12aa60: ;
    r36 = DYMsg(self->_subtitleLabel, @selector(text));
    r37 = DYMsg(r36, @selector(length));

label_0x12aa7c: ;
    r38 = DYMsg(self->_streakPill, @selector(isHidden));
    if ((r38 & 1)) goto label_0x12aae8;
    r39 = DYMsg(self->_streakCountLabel, @selector(text));
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x12aae8;
    r41 = DYMsg(self->_streakCountLabel, @selector(sizeThatFits:), v2);
    goto label_0x12aaf0;

label_0x12aae8: ;

label_0x12aaf0: ;
    r42 = DYMsg(self->_titleLabel, @selector(sizeThatFits:), v2);
    if (!(r37 != 0)) goto label_0x12ab70;
    r43 = DYMsg(self->_subtitleLabel, @selector(sizeThatFits:), v2);
    goto label_0x12ab74;

label_0x12ab70: ;

label_0x12ab74: ;
    r44 = DYMsg(self->_titleGlass, @selector(setFrame:), CGRectMake((((d1 + (d0 + 13)) - d10) * 0.5), (68 - d10), d2, d3));
    r45 = DYMsg(self->_titleGlass, @selector(setCornerRadius:), (v8 * 0.5));
    r46 = DYMsg(self->_titleGlass, @selector(bounds));
    r47 = DYMsg(self->_titleTapButton, @selector(setFrame:), CGRectMake((v8 * 0.5), (68 - d10), d2, d3));
    r48 = DYMsg(self->_titleLabel, @selector(setFrame:), CGRectMake(((d10 - d13) * 0.5), ((v8 + -20) * 0.5), 3.5, 20));
    if (!0) goto label_0x12aca4;
    r49 = DYMsg(self->_titleLabel, @selector(frame));
    r50 = DYCallSDK(CGRectGetMaxX, r49);
    r51 = DYMsg(self->_streakPill, @selector(setFrame:), CGRectMake((((d10 - d13) * 0.5) + 6), (0.5 + 0.0), 3.5, 20));
    r52 = DYMsg(self->_streakIconView, @selector(setFrame:), CGRectMake(5.5, 3, 12.5, 12.5));
    r53 = DYMsg(self->_streakCountLabel, @selector(setFrame:), CGRectMake(20.5, 0.0, (d9 + -25), 20));

label_0x12aca4: ;
    if (!(r37 != 0)) goto label_0x12acd0;
    r54 = DYMsg(self->_subtitleLabel, @selector(setFrame:), CGRectMake(13, 23.5, ((d10 + -13) - d1), 13));

label_0x12acd0: ;
    return;

label_0x12a970: ;
    return;
}

// [0x12acd8..0x12ace4]
- (id /* block */)onTapBack {
    return self->_onTapBack;
}

// [0x12ace4..0x12acf0]
- (void)setOnTapBack:(id /* block */)onTapBack {
    self->_onTapBack = onTapBack;
    return;
}

// [0x12acf0..0x12acfc]
- (id /* block */)onTapCall {
    return self->_onTapCall;
}

// [0x12acfc..0x12ad08]
- (void)setOnTapCall:(id /* block */)onTapCall {
    self->_onTapCall = onTapCall;
    return;
}

// [0x12ad08..0x12ad14]
- (id /* block */)onTapAvatarDetail {
    return self->_onTapAvatarDetail;
}

// [0x12ad14..0x12ad20]
- (void)setOnTapAvatarDetail:(id /* block */)onTapAvatarDetail {
    self->_onTapAvatarDetail = onTapAvatarDetail;
    return;
}

// [0x12ad20..0x12ad2c]
- (id)backGlass {
    return self->_backGlass;
}

// [0x12ad2c..0x12ad58]
- (void)setBackGlass:(id)backGlass {
    self->_backGlass = backGlass;
    return;
}

// [0x12ad58..0x12ad64]
- (id)backButton {
    return self->_backButton;
}

// [0x12ad64..0x12ad90]
- (void)setBackButton:(id)backButton {
    self->_backButton = backButton;
    return;
}

// [0x12ad90..0x12ad9c]
- (id)backChevronView {
    return self->_backChevronView;
}

// [0x12ad9c..0x12adc8]
- (void)setBackChevronView:(id)backChevronView {
    self->_backChevronView = backChevronView;
    return;
}

// [0x12adc8..0x12add4]
- (id)unreadLabel {
    return self->_unreadLabel;
}

// [0x12add4..0x12ae00]
- (void)setUnreadLabel:(id)unreadLabel {
    self->_unreadLabel = unreadLabel;
    return;
}

// [0x12ae00..0x12ae0c]
- (id)titleGlass {
    return self->_titleGlass;
}

// [0x12ae0c..0x12ae38]
- (void)setTitleGlass:(id)titleGlass {
    self->_titleGlass = titleGlass;
    return;
}

// [0x12ae38..0x12ae44]
- (id)titleTapButton {
    return self->_titleTapButton;
}

// [0x12ae44..0x12ae70]
- (void)setTitleTapButton:(id)titleTapButton {
    self->_titleTapButton = titleTapButton;
    return;
}

// [0x12ae70..0x12ae7c]
- (id)subtitleLabel {
    return self->_subtitleLabel;
}

// [0x12ae7c..0x12aea8]
- (void)setSubtitleLabel:(id)subtitleLabel {
    self->_subtitleLabel = subtitleLabel;
    return;
}

// [0x12aea8..0x12aeb4]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x12aeb4..0x12aee0]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x12aee0..0x12aeec]
- (id)streakPill {
    return self->_streakPill;
}

// [0x12aeec..0x12af18]
- (void)setStreakPill:(id)streakPill {
    self->_streakPill = streakPill;
    return;
}

// [0x12af18..0x12af24]
- (id)streakIconView {
    return self->_streakIconView;
}

// [0x12af24..0x12af50]
- (void)setStreakIconView:(id)streakIconView {
    self->_streakIconView = streakIconView;
    return;
}

// [0x12af50..0x12af5c]
- (id)streakCountLabel {
    return self->_streakCountLabel;
}

// [0x12af5c..0x12af88]
- (void)setStreakCountLabel:(id)streakCountLabel {
    self->_streakCountLabel = streakCountLabel;
    return;
}

// [0x12af88..0x12af94]
- (id)rightCapsule {
    return self->_rightCapsule;
}

// [0x12af94..0x12afc0]
- (void)setRightCapsule:(id)rightCapsule {
    self->_rightCapsule = rightCapsule;
    return;
}

// [0x12afc0..0x12afcc]
- (id)callButton {
    return self->_callButton;
}

// [0x12afcc..0x12aff8]
- (void)setCallButton:(id)callButton {
    self->_callButton = callButton;
    return;
}

// [0x12aff8..0x12b004]
- (id)capsuleDivider {
    return self->_capsuleDivider;
}

// [0x12b004..0x12b030]
- (void)setCapsuleDivider:(id)capsuleDivider {
    self->_capsuleDivider = capsuleDivider;
    return;
}

// [0x12b030..0x12b03c]
- (id)avatarButton {
    return self->_avatarButton;
}

// [0x12b03c..0x12b068]
- (void)setAvatarButton:(id)avatarButton {
    self->_avatarButton = avatarButton;
    return;
}

// [0x12b068..0x12b074]
- (id)avatarImageView {
    return self->_avatarImageView;
}

// [0x12b074..0x12b0a0]
- (void)setAvatarImageView:(id)avatarImageView {
    self->_avatarImageView = avatarImageView;
    return;
}

// [0x12b0a0..0x12b0ac]
- (id)onlineDotView {
    return self->_onlineDotView;
}

// [0x12b0ac..0x12b0d8]
- (void)setOnlineDotView:(id)onlineDotView {
    self->_onlineDotView = onlineDotView;
    return;
}

// [0x12b0d8..0x12b0e4]
- (id)currentTitle {
    return self->_currentTitle;
}

// [0x12b0e4..0x12b0f0]
- (void)setCurrentTitle:(id)currentTitle {
    self->_currentTitle = currentTitle;
    return;
}

// [0x12b0f0..0x12b0fc]
- (id)currentSubtitle {
    return self->_currentSubtitle;
}

// [0x12b0fc..0x12b108]
- (void)setCurrentSubtitle:(id)currentSubtitle {
    self->_currentSubtitle = currentSubtitle;
    return;
}

// [0x12b108..0x12b114]
- (NSInteger)currentStreakDays {
    return self->_currentStreakDays;
}

// [0x12b114..0x12b120]
- (void)setCurrentStreakDays:(NSInteger)currentStreakDays {
    self->_currentStreakDays = currentStreakDays;
    return;
}

// [0x12b120..0x12b12c]
- (id)nativeStreakIcon {
    return self->_nativeStreakIcon;
}

// [0x12b12c..0x12b158]
- (void)setNativeStreakIcon:(id)nativeStreakIcon {
    self->_nativeStreakIcon = nativeStreakIcon;
    return;
}

// [0x12b158..0x12b164]
- (id)currentAvatarURL {
    return self->_currentAvatarURL;
}

// [0x12b164..0x12b170]
- (void)setCurrentAvatarURL:(id)currentAvatarURL {
    self->_currentAvatarURL = currentAvatarURL;
    return;
}

// [0x12b170..0x12b17c]
- (NSInteger)currentUnreadCount {
    return self->_currentUnreadCount;
}

// [0x12b17c..0x12b188]
- (void)setCurrentUnreadCount:(NSInteger)currentUnreadCount {
    self->_currentUnreadCount = currentUnreadCount;
    return;
}

// [0x12b188..0x12b194]
- (BOOL)showCallButton {
    return self->_showCallButton;
}

// [0x12b194..0x12b1a0]
- (void)setShowCallButton:(BOOL)showCallButton {
    self->_showCallButton = showCallButton;
    return;
}

// [0x12b1a0..0x12b1ac]
- (BOOL)isOnline {
    return self->_isOnline;
}

// [0x12b1ac..0x12b1b8]
- (void)setIsOnline:(BOOL)isOnline {
    self->_isOnline = isOnline;
    return;
}

// [0x12b1b8..0x12b1c4]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x12b1c4..0x12b1d0]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    self->_lightBackdrop = lightBackdrop;
    return;
}

// [0x12b1d0..0x12b1dc]
- (double)backdropLuminance {
    return self->_backdropLuminance;
}

// [0x12b1dc..0x12b1e8]
- (void)setBackdropLuminance:(double)backdropLuminance {
    self->_backdropLuminance = backdropLuminance;
    return;
}


@end
