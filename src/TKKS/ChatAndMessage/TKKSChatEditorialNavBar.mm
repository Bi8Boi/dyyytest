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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", arg1, v30, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x128ebc;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x128ebc;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, (arg0 == 3));
    if (!r3) goto label_0x128ebc;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r1, (arg0 == 3), arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, (arg0 == 3), arg3);
    if (!(r5 & 1)) goto label_0x128ee0;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r4, (arg0 == 3), arg3);
    r7 = objc_msgSend(r3, r6, 1);
    goto label_0x128ee0;

label_0x128e78: ;
    r8 = [UIBlurEffect effectWithStyle:((arg1 == 1) ? 13 : ((arg1 == 2) ? 18 : 8))];
    goto label_0x128ee4;

label_0x128ebc: ;
    r9 = [UIBlurEffect effectWithStyle:((arg0 == 3) ? 6 : (6 + 1))];

label_0x128ee0: ;

label_0x128ee4: ;
    r10 = [[UIVisualEffectView alloc] initWithEffect:((0 != 0) ? 0 : r9)];
    if (!0) goto label_0x128f7c;
    if (!r9) goto label_0x128f7c;
    r11 = [[UIViewPropertyAnimator alloc] initWithDuration:3 curve:&local_0x0 animations:v4];
    r12 = [(id)r11 setPausesOnCompletion:1];
    r13 = [(id)r11 setFractionComplete:1];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, r10, "tkks_ch_frost_anim", r11, 1);

label_0x128f7c: ;
    if (arg0 == 1) goto label_0x128f9c;
    if (arg0 != 1) goto label_0x128fa4;
    goto label_0x128fa0;

label_0x128f9c: ;
    r15 = [(id)r10 setOverrideUserInterfaceStyle:1];
    r16 = [(id)r10 setUserInteractionEnabled:0];
    r17 = [(id)r10 setClipsToBounds:1];
    r18 = [(id)r10 layer];
    r19 = [(id)r18 setCornerRadius:d0];
    r20 = [(id)r10 layer];
    r21 = [(id)r20 setCornerCurve:(*kCACornerCurveContinuous)];
    r22 = [(id)r10 layer];
    r23 = [(id)r22 setBorderWidth:0.55];
    r24 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:v3];
    r25 = [(id)r24 CGColor];
    r26 = [(id)r10 layer];
    r27 = [(id)r26 setBorderColor:r25];
    r28 = [(id)r10 setAutoresizingMask:18];
    return r10;

label_0x128fa0: ;
label_0x128fa4: ;
    return (DYVal)DYVal();
}

// [0x129064..0x1290d4] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x129064(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [[UILabel alloc] init];
    r2 = [(id)r1 setText:arg0];
    r3 = [UIFont systemFontOfSize:arg0 weight:arg3];
    r4 = [(id)r1 setFont:r3];
    r5 = [(id)r1 setTextColor:arg1];
    r6 = [(id)r1 setLineBreakMode:4];
    return r1;
}

// [0x1290d4..0x1291b8] // Refs: TKKSImageLoader, UIColor, UIImageView
DYVal hook_or_fn_0x1290d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d2 = 0.0, d3 = 0.0;
    r1 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r2 = [(id)r1 setContentMode:2];
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:0.5];
    r6 = [UIColor colorWithWhite:1 alpha:arg3];
    r7 = [(id)r1 setBackgroundColor:r6];
    r8 = [TKKSImageLoader shared];
    r9 = [(id)arg0 avatarURL];
    r10 = [(id)arg0 placeholderAvatar];
    r11 = [(id)arg0 title];
    r12 = [(id)r8 loadURL:r9 placeholder:r10 title:r11 intoImageView:r1];
    return r1;
}

// [0x1291b8..0x129284] // Refs: NSString, UIColor
DYVal hook_or_fn_0x1291b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (arg0 > 0x63) goto label_0x129200;
    r1 = [NSString stringWithFormat:@"%ld"];
    goto label_0x129208;

label_0x129200: ;
    r2 = [UIColor whiteColor];
    r3 = hook_or_fn_0x129064(@"99+", r2);
    r4 = [(id)r3 setTextAlignment:1];
    r5 = [UIColor systemRedColor];
    r6 = [(id)r3 setBackgroundColor:r5];
    r7 = [(id)r3 setClipsToBounds:1];
    r8 = [(id)r3 layer];
    r9 = [(id)r8 setCornerRadius:8];
    return r3;

label_0x129208: ;
    return (DYVal)DYVal();
}

// [0x129284..0x129288]
DYVal hook_or_fn_0x129284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setEffect:arg2];
}

// [0x129288..0x1292ec] // Refs: UIColor
DYVal hook_or_fn_0x129288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3, v4, v5;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x1292d0;
    goto label_0x1292d4;

label_0x1292d0: ;

label_0x1292d4: ;
    r2 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r2;
}

// [0x1292ec..0x129338] // GlobalBlock struct @ 0x73e190 | Refs: UIColor
DYVal __global_block_invoke_0x1292ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x129314;
    goto label_0x129324;

label_0x129314: ;

label_0x129324: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];
    return r2;
}

// [0x129338..0x129384] // GlobalBlock struct @ 0x73e170 | Refs: UIColor
DYVal __global_block_invoke_0x129338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x129360;
    goto label_0x129370;

label_0x129360: ;

label_0x129370: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];
    return r2;
}

// [0x129384..0x1293d0]
DYVal hook_or_fn_0x129384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x28][0x8][0x18]) goto label_0x1293ac;
    r1 = [arg0[0x20] appendString:@"\n"];
    r2 = [arg0[0x20] appendString:arg1];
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
    r1 = [self avatarImageView];
    r2 = [self avatarImageView];
    r3 = [(id)r2 bounds];
    r4 = [(id)r1 convertRect:avatarFrameInView toView:v3];
    return CGRectMake(avatarFrameInView, d1, d2, d3);
}

// [0x12942c..0x129498]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x12948c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_backdropLuminance = 0x3fe0000000000000;
    r4 = [(id)r1 setupUI];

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
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    self->_backGlass = r1;
    r2 = [self->_backGlass setInteractiveGlass:1];
    r3 = [self->_backGlass setCapsuleShape:1];
    r4 = [self addSubview:self->_backGlass];
    r5 = [[UIImageView alloc] init];
    self->_backChevronView = r5;
    r6 = [self->_backChevronView setContentMode:1];
    r7 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r8 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r7];
    r9 = [(id)r8 imageWithRenderingMode:2];
    r10 = [self->_backChevronView setImage:r9];
    r11 = [self->_backGlass contentView];
    r12 = [(id)r11 addSubview:self->_backChevronView];
    r13 = [[UILabel alloc] init];
    self->_unreadLabel = r13;
    r14 = [UIFont monospacedDigitSystemFontOfSize:self->_backChevronView weight:r7];
    r15 = [self->_unreadLabel setFont:r14];
    r16 = [self->_unreadLabel setTextAlignment:0];
    r17 = [self->_unreadLabel setHidden:1];
    r18 = [self->_backGlass contentView];
    r19 = [(id)r18 addSubview:self->_unreadLabel];
    r20 = [UIButton buttonWithType:0];
    self->_backButton = r20;
    r21 = [UIColor clearColor];
    r22 = [self->_backButton setBackgroundColor:r21];
    r23 = [self->_backButton addTarget:self action:@selector(handleTapBack) forControlEvents:64];
    r24 = [self->_backGlass contentView];
    r25 = [(id)r24 addSubview:self->_backButton];
    r26 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_backButton tintAlpha:@selector(handleTapBack)];
    self->_titleGlass = r26;
    r27 = [self->_titleGlass setInteractiveGlass:1];
    r28 = [self->_titleGlass setCapsuleShape:1];
    r29 = [TKKSConfig shared];
    r30 = [(id)r29 chatNicknameMarqueeEnabled];
    r31 = [self->_titleGlass setOrbitalRimEnabled:r30];
    r32 = [self addSubview:self->_titleGlass];
    r33 = [UIButton buttonWithType:0];
    self->_titleTapButton = r33;
    r34 = [UIColor clearColor];
    r35 = [self->_titleTapButton setBackgroundColor:r34];
    r36 = [self->_titleTapButton addTarget:self action:@selector(handleTapAvatarDetail) forControlEvents:64];
    r37 = [self->_titleGlass contentView];
    r38 = [(id)r37 addSubview:self->_titleTapButton];
    r39 = [[UILabel alloc] init];
    self->_subtitleLabel = r39;
    r40 = [UIFont systemFontOfSize:self->_titleTapButton weight:@selector(handleTapAvatarDetail)];
    r41 = [self->_subtitleLabel setFont:r40];
    r42 = [self->_subtitleLabel setLineBreakMode:4];
    r43 = [self->_subtitleLabel setTextAlignment:1];
    r44 = [self->_subtitleLabel setUserInteractionEnabled:0];
    r45 = [self->_subtitleLabel setHidden:1];
    r46 = [self->_titleTapButton addSubview:self->_subtitleLabel];
    r47 = [[UILabel alloc] init];
    self->_titleLabel = r47;
    r48 = [UIFont systemFontOfSize:self->_subtitleLabel weight:@selector(handleTapAvatarDetail)];
    r49 = [self->_titleLabel setFont:r48];
    r50 = [self->_titleLabel setLineBreakMode:4];
    r51 = [self->_titleLabel setUserInteractionEnabled:0];
    r52 = [self->_titleTapButton addSubview:self->_titleLabel];
    r53 = [[UIView alloc] init];
    self->_streakPill = r53;
    r54 = [self->_streakPill setUserInteractionEnabled:0];
    r55 = [self->_streakPill layer];
    r56 = [(id)r55 setCornerRadius:10];
    r57 = [self->_streakPill layer];
    r58 = [(id)r57 setCornerCurve:(*kCACornerCurveContinuous)];
    r59 = [self->_streakPill layer];
    r60 = [(id)r59 setBorderWidth:0.0];
    r61 = [self->_streakPill setHidden:1];
    r62 = [self->_titleTapButton addSubview:self->_streakPill];
    r63 = [[UIImageView alloc] init];
    self->_streakIconView = r63;
    r64 = [self->_streakIconView setContentMode:1];
    r65 = [self->_streakIconView setUserInteractionEnabled:0];
    r66 = [self->_streakPill addSubview:self->_streakIconView];
    r67 = [[UILabel alloc] init];
    self->_streakCountLabel = r67;
    r68 = [UIFont monospacedDigitSystemFontOfSize:self->_streakIconView weight:@selector(handleTapAvatarDetail)];
    r69 = [self->_streakCountLabel setFont:r68];
    r70 = [self->_streakCountLabel setTextAlignment:0];
    r71 = [self->_streakCountLabel setUserInteractionEnabled:0];
    r72 = [self->_streakPill addSubview:self->_streakCountLabel];
    r73 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_streakCountLabel tintAlpha:@selector(handleTapAvatarDetail)];
    self->_rightCapsule = r73;
    r74 = [self->_rightCapsule setInteractiveGlass:1];
    r75 = [self->_rightCapsule setCapsuleShape:1];
    r76 = [self addSubview:self->_rightCapsule];
    r77 = [UIButton buttonWithType:0];
    self->_callButton = r77;
    r78 = [UIColor clearColor];
    r79 = [self->_callButton setBackgroundColor:r78];
    r80 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:@selector(handleTapAvatarDetail)];
    r81 = [UIImage systemImageNamed:@"phone" withConfiguration:r80];
    r82 = [(id)r81 imageWithRenderingMode:2];
    r83 = [self->_callButton setImage:r82 forState:0];
    r84 = [self->_callButton addTarget:self action:@selector(handleTapCall) forControlEvents:64];
    r85 = [self->_rightCapsule contentView];
    r86 = [(id)r85 addSubview:self->_callButton];
    r87 = [[UIView alloc] init];
    self->_capsuleDivider = r87;
    r88 = [self->_capsuleDivider setUserInteractionEnabled:0];
    r89 = [self->_rightCapsule contentView];
    r90 = [(id)r89 addSubview:self->_capsuleDivider];
    r91 = [UIButton buttonWithType:0];
    self->_avatarButton = r91;
    r92 = [UIColor clearColor];
    r93 = [self->_avatarButton setBackgroundColor:r92];
    r94 = [self->_avatarButton addTarget:self action:@selector(handleTapAvatarDetail) forControlEvents:64];
    r95 = [self->_rightCapsule contentView];
    r96 = [(id)r95 addSubview:self->_avatarButton];
    r97 = [[UIImageView alloc] init];
    self->_avatarImageView = r97;
    r98 = [self->_avatarImageView setContentMode:2];
    r99 = [self->_avatarImageView setClipsToBounds:1];
    r100 = [self->_avatarImageView layer];
    r101 = [(id)r100 setCornerRadius:15];
    r102 = [self->_avatarImageView layer];
    r103 = [(id)r102 setBorderWidth:0.8];
    r104 = [UIColor colorWithWhite:1 alpha:@selector(handleTapAvatarDetail)];
    r105 = [(id)r104 CGColor];
    r106 = [self->_avatarImageView layer];
    r107 = [(id)r106 setBorderColor:r105];
    r108 = [self->_avatarImageView setUserInteractionEnabled:0];
    r109 = [self->_avatarButton addSubview:self->_avatarImageView];
    r110 = [[UIView alloc] init];
    self->_onlineDotView = r110;
    r111 = [UIColor colorWithRed:self->_avatarImageView green:@selector(handleTapAvatarDetail) blue:64 alpha:v5];
    r112 = [self->_onlineDotView setBackgroundColor:r111];
    r113 = [self->_onlineDotView layer];
    r114 = [(id)r113 setCornerRadius:4.5];
    r115 = [self->_onlineDotView layer];
    r116 = [(id)r115 setBorderWidth:1.5];
    r117 = [UIColor whiteColor];
    r118 = [(id)r117 CGColor];
    r119 = [self->_onlineDotView layer];
    r120 = [(id)r119 setBorderColor:r118];
    r121 = [self->_onlineDotView setHidden:1];
    r122 = [self->_onlineDotView setUserInteractionEnabled:0];
    r123 = [self->_avatarButton addSubview:self->_onlineDotView];
    [self applyContrastAppearance];
    return;
}

// [0x129b28..0x129b8c]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = [super hitTest:hitTest withEvent:withEvent];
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
    r1 = [self onTapBack];
    if (!r1) goto label_0x129bd0;
    r2 = [self onTapBack];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x129bd0: ;
    return;
}

// [0x129bd8..0x129c24]
- (void)handleTapCall {
    DYVal r1, r2;
    r1 = [self onTapCall];
    if (!r1) goto label_0x129c1c;
    r2 = [self onTapCall];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x129c1c: ;
    return;
}

// [0x129c24..0x129c70]
- (void)handleTapAvatarDetail {
    DYVal r1, r2;
    r1 = [self onTapAvatarDetail];
    if (!r1) goto label_0x129c68;
    r2 = [self onTapAvatarDetail];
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
    r1 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r1;
}

// [0x129d20..0x12a1dc]
- (void)updateWithTitle:(id)title subtitle:(id)subtitle streakDays:(NSInteger)streakDays streakIcon:(id)streakIcon unreadCount:(NSInteger)unreadCount avatarImage:(id)avatarImage avatarURL:(id)avatarURL isOnline:(BOOL)isOnline showCallButton:(BOOL)showCallButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal v2, v29, v3;
    r1 = title.length;
    r2 = subtitle.length;
    if (self->_showCallButton != v29[0x19]) goto label_0x129e2c;
    if ((unreadCount < 1) == (self->_currentUnreadCount > 0)) goto label_0x129e2c;
    if (self->_currentStreakDays != streakDays) goto label_0x129e2c;
    r3 = [self->_currentTitle isEqualToString:((r1 == 0) ? @"聊天" : title)];
    if (!r3) goto label_0x129e2c;
    r4 = [self->_currentSubtitle length];
    r5 = [((r2 == 0) ? 0 : subtitle) length];
    goto label_0x129e30;

label_0x129e2c: ;

label_0x129e30: ;
    r6 = [((r1 == 0) ? @"聊天" : title) copy];
    self->_currentTitle = r6;
    r7 = [((r2 == 0) ? 0 : subtitle) copy];
    self->_currentSubtitle = r7;
    self->_currentStreakDays = streakDays;
    if (!streakIcon) goto label_0x129e88;
    self->_nativeStreakIcon = streakIcon;

label_0x129e88: ;
    self->_currentUnreadCount = unreadCount;
    self->_showCallButton = v29[0x19];
    self->_isOnline = v29[0x18];
    r8 = [self->_titleLabel setText:((r1 == 0) ? @"聊天" : title)];
    r9 = [((r2 == 0) ? 0 : subtitle) length];
    r10 = [self->_subtitleLabel setText:((r9 == 0) ? 0 : ((r2 == 0) ? 0 : subtitle))];
    r11 = [self->_subtitleLabel setHidden:(r9 == 0)];
    if (streakDays < 1) goto label_0x129f44;
    r12 = [self->_streakPill setHidden:0];
    r13 = [NSString stringWithFormat:@"%ld"];
    r14 = [self->_streakCountLabel setText:r13];
    if (!self->_nativeStreakIcon) goto label_0x129f5c;
    r15 = [self->_streakIconView setImage:self->_nativeStreakIcon];
    goto label_0x129fd4;
    r16 = [(id)r15 setHidden:1];
    r17 = [self->_streakCountLabel setText:0];
    goto label_0x129fd4;

label_0x129f5c: ;
    r18 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:v3];
    r19 = [UIImage systemImageNamed:@"flame.fill" withConfiguration:r18];
    r20 = [(id)r19 imageWithRenderingMode:2];
    r21 = [self->_streakIconView setImage:r20];

label_0x129fd4: ;
    if (unreadCount < 1) goto label_0x12a00c;
    if (unreadCount hi 0x63) goto label_0x12a028;
    r22 = [NSString stringWithFormat:@"%ld"];
    goto label_0x12a030;

label_0x12a00c: ;
    r23 = [self->_unreadLabel setHidden:1];
    r24 = [self->_unreadLabel setText:0];
    goto label_0x12a074;

label_0x12a028: ;

label_0x12a030: ;
    r25 = [self->_unreadLabel text];
    r26 = [(id)r25 isEqualToString:@"99+"];
    if ((r26 & 1)) goto label_0x12a064;
    r27 = [self->_unreadLabel setText:@"99+"];

label_0x12a064: ;
    r28 = [self->_unreadLabel setHidden:0];

label_0x12a074: ;
    r29 = [self->_callButton setHidden:v2];
    r30 = [self->_capsuleDivider setHidden:v2];
    r31 = [self->_onlineDotView setHidden:v2];
    if (!avatarImage) goto label_0x12a114;
    r32 = [self->_avatarImageView setImage:avatarImage];
    r33 = [v29[0x10] copy];
    self->_currentAvatarURL = r33;

label_0x12a0d8: ;
    if (!1) goto label_0x12a0e8;
    r34 = [self setNeedsLayout];

label_0x12a0e8: ;
    r35 = [self applyContrastAppearance];
    return;
    r36 = [v29[0x10] length];
    if (!r36) goto label_0x12a130;
    r37 = [self->_currentAvatarURL isEqualToString:v29[0x10]];
    if (!(r37 & 1)) goto label_0x12a17c;

label_0x12a130: ;
    r38 = [self->_avatarImageView image];
    if (r38) goto label_0x12a0d8;
    r39 = [TKKSImageLoader shared];
    r40 = [(id)r39 loadURL:0 placeholder:0 title:((r1 == 0) ? @"聊天" : title) intoImageView:self->_avatarImageView];
    goto label_0x12a0d4;
    r41 = [v29[0x10] copy];
    self->_avatarImageView = r41;
    r42 = [TKKSImageLoader shared];
    r43 = [self->_avatarImageView image];
    r44 = [(id)r42 loadURL:v29[0x10] placeholder:r43 title:((r1 == 0) ? @"聊天" : title) intoImageView:self->_avatarImageView];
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
    [self applyContrastAppearance];
    return;
}

// [0x12a1f8..0x12a1fc]
- (void)refreshAppearance {
    [self applyContrastAppearance];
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
    r1 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r2 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x12a398;

label_0x12a308: ;
    r5 = [(id)g_data_0x5c0bb0 colorWithWhite:v2 alpha:v3];
    r6 = [(id)g_data_0x5c0bb0 colorWithWhite:v2 alpha:v3];
    r7 = [(id)g_data_0x5c0bb0 colorWithWhite:v2 alpha:v3];

label_0x12a398: ;
    r8 = hook_or_fn_0x13ead4(r5);
    r9 = hook_or_fn_0x13ead4(r6);
    r10 = [self->_backChevronView setTintColor:r8];
    r11 = [self->_unreadLabel setTextColor:r8];
    r12 = [self->_callButton setTintColor:r8];
    r13 = [self->_capsuleDivider setBackgroundColor:r7];
    r14 = [self->_titleLabel setTextColor:r8];
    r15 = [self->_subtitleLabel setTextColor:r9];
    r16 = [self streakAccentColorForDays:self->_currentStreakDays];
    r17 = [self->_streakIconView setTintColor:r16];
    if ((self->_lightBackdrop & 1)) goto label_0x12a478;
    r18 = [(id)g_data_0x5c0bb0 colorWithRed:r16 green:v3 blue:v4 alpha:v5];

label_0x12a478: ;
    r19 = [self->_streakCountLabel setTextColor:r18];
    if (!(self->_lightBackdrop & 1)) goto label_0x12a498;
    goto label_0x12a4a0;

label_0x12a4a0: ;
    r20 = [(id)r16 colorWithAlphaComponent:v2];
    r21 = [self->_streakPill setBackgroundColor:r20];
    if (!(self->_lightBackdrop & 1)) goto label_0x12a500;
    r22 = [self->_streakPill layer];
    r23 = [(id)r22 setBorderWidth:0.0];
    goto label_0x12a528;

label_0x12a500: ;
    r24 = [self->_streakPill layer];
    r25 = [(id)r24 setBorderWidth:0.0];

label_0x12a528: ;
    r26 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r27 = [(id)r26 CGColor];
    r28 = [self->_avatarImageView layer];
    r29 = [(id)r28 setBorderColor:r27];
    if (!(self->_lightBackdrop & 1)) goto label_0x12a58c;
    r30 = [(id)g_data_0x5c0bb0 whiteColor];
    goto label_0x12a5c8;

label_0x12a58c: ;
    r31 = [(id)g_data_0x5c0bb0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r32 = [(id)r31 CGColor];
    r33 = [self->_onlineDotView layer];
    r34 = [(id)r33 setBorderColor:r32];
    r35 = [self->_titleLabel layer];
    r36 = [(id)r35 setShadowOpacity:r32];
    r37 = [self->_titleLabel layer];
    r38 = [(id)r37 setShadowOpacity:r32];
    r39 = [self->_backGlass setOverrideUserInterfaceStyle:2];
    r40 = [self->_titleGlass setOverrideUserInterfaceStyle:2];
    r41 = [self->_rightCapsule setOverrideUserInterfaceStyle:2];
    r42 = [TKKSConfig shared];
    r43 = [(id)r42 chatNicknameMarqueeEnabled];
    r44 = [self->_titleGlass setOrbitalRimEnabled:r43];
    r45 = [NSArray arrayWithObjects:&local_0x68 count:3];
    r46 = [(id)r45 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (!r46) goto label_0x12a72c;

label_0x12a6e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x12a6f8;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r45);
    r48 = [(*v8)[0] setGlassTintColor:0];
    r49 = [(*v8)[0] setTintAlpha:0];
    r50 = [(*v8)[0] refreshGlassAppearance];
    if ((0 + 1) < r46) goto label_0x12a6ec;
    r51 = [(id)r45 countByEnumeratingWithState:&local_0x20 objects:&local_0x80 count:16];
    if (r51) goto label_0x12a6e8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x12a754;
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];
    if (d8 > 80) goto label_0x12acd0;
    r4 = [self->_unreadLabel isHidden];
    if ((r4 & 1)) goto label_0x12a80c;
    r5 = [self->_unreadLabel text];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x12a80c;
    r7 = [self->_unreadLabel sizeThatFits:v2];
    goto label_0x12a814;

label_0x12a80c: ;

label_0x12a814: ;
    r8 = [self->_backGlass setFrame:CGRectMake(14, d1, d2, 38)];
    r9 = [self->_backGlass setCornerRadius:19];
    r10 = [self->_backGlass bounds];
    r11 = [self->_backButton setFrame:CGRectMake(19, d1, d2, 38)];
    r12 = [self->_unreadLabel isHidden];
    if (!r12) goto label_0x12a880;
    goto label_0x12a8b4;

label_0x12a880: ;
    r13 = [self->_backChevronView setFrame:CGRectMake(10, 10, 14, 17)];

label_0x12a8b4: ;
    r14 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r15 = [self->_rightCapsule setFrame:CGRectMake(((d8 + -14) - d9), (d10 + -20), d2, 40)];
    r16 = [self->_rightCapsule setCornerRadius:20];
    if (self->_showCallButton != 1) goto label_0x12a970;
    r17 = [self->_callButton setFrame:CGRectMake(2, 0.0, 36, 40)];
    r18 = [self->_capsuleDivider setFrame:CGRectMake(39, 12, 0.75, 16)];
    goto label_0x12a980;
    r19 = [self->_rightCapsule bounds];

label_0x12a980: ;
    r20 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r21 = [self->_avatarButton bounds];
    r22 = [self->_avatarButton bounds];
    r23 = [self->_avatarImageView setFrame:CGRectMake(((d3 + -30) * 0.5), ((d2 + -30) * 0.5), 30, 30)];
    r24 = [self->_avatarImageView layer];
    r25 = [(id)r24 setCornerRadius:15];
    r26 = [self->_avatarImageView frame];
    r27 = DY_SDK_CALL(CGRectGetMaxX, r26);
    r28 = [self->_avatarImageView frame];
    r29 = DY_SDK_CALL(CGRectGetMaxY, r28);
    r30 = [self->_onlineDotView setFrame:CGRectMake(15, (15 + -8.5), 9, 9)];
    r31 = [self->_backGlass frame];
    r32 = DY_SDK_CALL(CGRectGetMaxX, r31);
    r33 = [self->_rightCapsule frame];
    r34 = DY_SDK_CALL(CGRectGetMinX, r33);
    r35 = [self->_subtitleLabel isHidden];
    if (!(r35 & 1)) goto label_0x12aa60;
    goto label_0x12aa7c;

label_0x12aa60: ;
    r36 = [self->_subtitleLabel text];
    r37 = [(id)r36 length];

label_0x12aa7c: ;
    r38 = [self->_streakPill isHidden];
    if ((r38 & 1)) goto label_0x12aae8;
    r39 = [self->_streakCountLabel text];
    r40 = [(id)r39 length];
    if (!r40) goto label_0x12aae8;
    r41 = [self->_streakCountLabel sizeThatFits:v2];
    goto label_0x12aaf0;

label_0x12aae8: ;

label_0x12aaf0: ;
    r42 = [self->_titleLabel sizeThatFits:v2];
    if (!(r37 != 0)) goto label_0x12ab70;
    r43 = [self->_subtitleLabel sizeThatFits:v2];
    goto label_0x12ab74;

label_0x12ab70: ;

label_0x12ab74: ;
    r44 = [self->_titleGlass setFrame:CGRectMake((((d1 + (d0 + 13)) - d10) * 0.5), (68 - d10), d2, d3)];
    r45 = [self->_titleGlass setCornerRadius:(v8 * 0.5)];
    r46 = [self->_titleGlass bounds];
    r47 = [self->_titleTapButton setFrame:CGRectMake((v8 * 0.5), (68 - d10), d2, d3)];
    r48 = [self->_titleLabel setFrame:CGRectMake(((d10 - d13) * 0.5), ((v8 + -20) * 0.5), 3.5, 20)];
    if (!0) goto label_0x12aca4;
    r49 = [self->_titleLabel frame];
    r50 = DY_SDK_CALL(CGRectGetMaxX, r49);
    r51 = [self->_streakPill setFrame:CGRectMake((((d10 - d13) * 0.5) + 6), (0.5 + 0.0), 3.5, 20)];
    r52 = [self->_streakIconView setFrame:CGRectMake(5.5, 3, 12.5, 12.5)];
    r53 = [self->_streakCountLabel setFrame:CGRectMake(20.5, 0.0, (d9 + -25), 20)];

label_0x12aca4: ;
    if (!(r37 != 0)) goto label_0x12acd0;
    r54 = [self->_subtitleLabel setFrame:CGRectMake(13, 23.5, ((d10 + -13) - d1), 13)];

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

// [0x12b1e8..0x12b270]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
