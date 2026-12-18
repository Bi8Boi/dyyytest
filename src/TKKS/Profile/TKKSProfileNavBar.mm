// ============================================================================
//  TKKSProfileNavBar.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileNavBar : UIView
//  Layout    : Binary Class @ 0x8824d8 | Instance Size: 144 bytes
//  Members   : 19 ivars, 20 properties, 54 methods, 0 helper/hook funcs
//  Class Refs: NSArray, NSLayoutConstraint, NSString, TKKSConfig, TKKSGlassCardView, UIButton, UIColor, UIFont (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSProfileNavBar

@implementation TKKSProfileNavBar

// [0x162678..0x1626c4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x1626b8;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setupUI];

label_0x1626b8: ;
    return r1;
}

// [0x1626c4..0x162760]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    DYVal v3, v30;
    if (self->_passthroughMenuTap != 1) goto label_0x162718;
    r1 = [self->_menuCard isHidden];
    if ((r1 & 1)) goto label_0x162718;
    r2 = [self->_menuCard frame];
    r3 = DY_SDK_CALL(CGRectInset, r2, v30, hitTest, withEvent);
    r4 = DY_SDK_CALL(CGRectContainsPoint, r3, v30, hitTest, withEvent);
    if (!(r4 & 1)) goto label_0x162718;
    goto label_0x162750;

label_0x162718: ;
    r5 = [super hitTest:hitTest withEvent:v3];
    return ((r5 == 0) ? 0 : r5);

label_0x162750: ;
    return (id)DYVal();
}

// [0x162760..0x162770]
- (CGRect)menuButtonFrameInSelf {
    return self->_menuButtonFrameInSelf;
}

// [0x162770..0x162790]
- (void)setPassthroughMenuTap:(BOOL)passthroughMenuTap {
    self->_passthroughMenuTap = passthroughMenuTap;
    [self->_menuCard setUserInteractionEnabled:passthroughMenuTap];
    return;
}

// [0x162790..0x162a04]
- (id)makeGlassCircleWithAction:(SEL)action outButton:(id *)outButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x58;
    DYVal stack_chk_guard;
    r1 = [[TKKSGlassCardView alloc] initWithCornerRadius:action tintAlpha:outButton];
    r2 = [(id)r1 setCapsuleShape:1];
    r3 = [(id)r1 setInteractiveGlass:1];
    r4 = [(id)r1 setPrefersClearGlass:1];
    r5 = [self addSubview:r1];
    r6 = [UIButton buttonWithType:1];
    r7 = [(id)r6 setTranslatesAutoresizingMaskIntoConstraints:0];
    r8 = [UIColor whiteColor];
    r9 = [(id)r6 setTintColor:r8];
    r10 = [(id)r6 imageView];
    r11 = [(id)r10 setContentMode:1];
    r12 = [(id)r6 addTarget:self action:action forControlEvents:64];
    r13 = [(id)r1 contentView];
    r14 = [(id)r13 addSubview:r6];
    r15 = [(id)r6 topAnchor];
    r16 = [(id)r1 contentView];
    r17 = [(id)r16 topAnchor];
    r18 = [(id)r15 constraintEqualToAnchor:r17];
    r19 = [(id)r6 bottomAnchor];
    r20 = [(id)r1 contentView];
    r21 = [(id)r20 bottomAnchor];
    r22 = [(id)r19 constraintEqualToAnchor:r21];
    r23 = [(id)r6 leadingAnchor];
    r24 = [(id)r1 contentView];
    r25 = [(id)r24 leadingAnchor];
    r26 = [(id)r23 constraintEqualToAnchor:r25];
    r27 = [(id)r6 trailingAnchor];
    r28 = [(id)r1 contentView];
    r29 = [(id)r28 trailingAnchor];
    r30 = [(id)r27 constraintEqualToAnchor:r29];
    r31 = [NSArray arrayWithObjects:&local_0x58 count:4];
    r32 = [NSLayoutConstraint activateConstraints:r31];
    if (!outButton) goto label_0x1629e8;
    *outButton = r6;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x162a00;
    return r1;

label_0x162a00: ;

label_0x1629e8: ;
    return (id)DYVal();
}

// [0x162a04..0x163348]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126;
    DYVal local_0x88, local_0x90;
    DYVal stack_chk_guard, v29, v30;
    r1 = [self makeGlassCircleWithAction:@selector(onTapDress) outButton:&local_0x88];
    self->_dressCard = r1;
    self->_dressButton = 0;
    r2 = hook_or_fn_0x13e734(0, v30, @selector(onTapDress), &local_0x88);
    r3 = [self->_dressButton setImage:r2 forState:0];
    r4 = [[TKKSGlassCardView alloc] initWithCornerRadius:r2 tintAlpha:0];
    self->_addFriendCard = r4;
    r5 = [self->_addFriendCard setCapsuleShape:1];
    r6 = [self->_addFriendCard setInteractiveGlass:1];
    r7 = [self->_addFriendCard setPrefersClearGlass:1];
    r8 = [self addSubview:self->_addFriendCard];
    r9 = [UIButton buttonWithType:1];
    self->_addFriendButton = r9;
    r10 = [self->_addFriendButton setTranslatesAutoresizingMaskIntoConstraints:0];
    r11 = [UIColor whiteColor];
    r12 = [self->_addFriendButton setTintColor:r11];
    r13 = [self->_addFriendButton setTitle:@" 添加好友" forState:0];
    r14 = [UIColor whiteColor];
    r15 = [self->_addFriendButton setTitleColor:r14 forState:0];
    r16 = [UIFont systemFontOfSize:r14 weight:0];
    r17 = [self->_addFriendButton titleLabel];
    r18 = [(id)r17 setFont:r16];
    r19 = [self->_addFriendButton titleLabel];
    r20 = [(id)r19 setLineBreakMode:2];
    r21 = [self->_addFriendButton titleLabel];
    r22 = [(id)r21 setAdjustsFontSizeToFitWidth:1];
    r23 = [self->_addFriendButton titleLabel];
    r24 = [(id)r23 setMinimumScaleFactor:1];
    r25 = hook_or_fn_0x13e734(5, v30, 1, 0);
    r26 = [self->_addFriendButton setImage:r25 forState:0];
    r27 = [self->_addFriendButton addTarget:self action:@selector(onTapAddFriend) forControlEvents:64];
    r28 = [self->_addFriendCard contentView];
    r29 = [(id)r28 addSubview:self->_addFriendButton];
    r30 = [self->_addFriendButton topAnchor];
    r31 = [self->_addFriendCard contentView];
    r32 = [(id)r31 topAnchor];
    r33 = [(id)r30 constraintEqualToAnchor:r32];
    r34 = [self->_addFriendButton bottomAnchor];
    r35 = [self->_addFriendCard contentView];
    r36 = [(id)r35 bottomAnchor];
    r37 = [(id)r34 constraintEqualToAnchor:r36];
    r38 = [self->_addFriendButton leadingAnchor];
    r39 = [self->_addFriendCard contentView];
    r40 = [(id)r39 leadingAnchor];
    r41 = [(id)r38 constraintEqualToAnchor:r40 constant:@selector(onTapAddFriend)];
    r42 = [self->_addFriendButton trailingAnchor];
    r43 = [self->_addFriendCard contentView];
    r44 = [(id)r43 trailingAnchor];
    r45 = [(id)r42 constraintEqualToAnchor:r44 constant:@selector(onTapAddFriend)];
    r46 = [NSArray arrayWithObjects:(v29 - 0x90) count:4];
    r47 = [NSLayoutConstraint activateConstraints:r46];
    r48 = [[TKKSGlassCardView alloc] initWithCornerRadius:r46 tintAlpha:4];
    self->_visitorCard = r48;
    r49 = [self->_visitorCard setCapsuleShape:1];
    r50 = [self->_visitorCard setInteractiveGlass:1];
    r51 = [self->_visitorCard setPrefersClearGlass:1];
    r52 = [self addSubview:self->_visitorCard];
    r53 = [UIButton buttonWithType:0];
    self->_visitorButton = r53;
    r54 = [self->_visitorButton setTranslatesAutoresizingMaskIntoConstraints:0];
    r55 = [self->_visitorButton addTarget:self action:@selector(onTapVisitor) forControlEvents:64];
    r56 = [self->_visitorCard contentView];
    r57 = [(id)r56 addSubview:self->_visitorButton];
    r58 = [[UIStackView alloc] init];
    r59 = [(id)r58 setTranslatesAutoresizingMaskIntoConstraints:0];
    r60 = [(id)r58 setAxis:0];
    r61 = [(id)r58 setAlignment:3];
    r62 = [(id)r58 setSpacing:3];
    r63 = [(id)r58 setUserInteractionEnabled:0];
    r64 = [self->_visitorButton addSubview:r58];
    r65 = [[UILabel alloc] init];
    self->_visitorTitleLabel = r65;
    r66 = [self->_visitorTitleLabel setText:@"新访客"];
    r67 = [UIFont systemFontOfSize:@"新访客" weight:@selector(onTapVisitor)];
    r68 = [self->_visitorTitleLabel setFont:r67];
    r69 = [UIColor whiteColor];
    r70 = [self->_visitorTitleLabel setTextColor:r69];
    r71 = [(id)r58 addArrangedSubview:self->_visitorTitleLabel];
    r72 = [[UILabel alloc] init];
    self->_visitorBadgeLabel = r72;
    r73 = [UIFont monospacedDigitSystemFontOfSize:self->_visitorTitleLabel weight:@selector(onTapVisitor)];
    r74 = [self->_visitorBadgeLabel setFont:r73];
    r75 = [UIColor whiteColor];
    r76 = [self->_visitorBadgeLabel setTextColor:r75];
    r77 = [self->_visitorBadgeLabel setTextAlignment:1];
    r78 = [UIColor colorWithWhite:1 alpha:@selector(onTapVisitor)];
    r79 = [self->_visitorBadgeLabel setBackgroundColor:r78];
    r80 = [self->_visitorBadgeLabel layer];
    r81 = [(id)r80 setCornerRadius:8.5];
    r82 = [self->_visitorBadgeLabel setClipsToBounds:1];
    r83 = [self->_visitorBadgeLabel setHidden:1];
    r84 = [self->_visitorBadgeLabel heightAnchor];
    r85 = [(id)r84 constraintEqualToConstant:1];
    r86 = [(id)r85 setActive:1];
    r87 = [self->_visitorBadgeLabel widthAnchor];
    r88 = [(id)r87 constraintGreaterThanOrEqualToConstant:1];
    r89 = [(id)r88 setActive:1];
    r90 = [(id)r58 addArrangedSubview:self->_visitorBadgeLabel];
    r91 = [self->_visitorButton topAnchor];
    r92 = [self->_visitorCard contentView];
    r93 = [(id)r92 topAnchor];
    r94 = [(id)r91 constraintEqualToAnchor:r93];
    r95 = [self->_visitorButton bottomAnchor];
    r96 = [self->_visitorCard contentView];
    r97 = [(id)r96 bottomAnchor];
    r98 = [(id)r95 constraintEqualToAnchor:r97];
    r99 = [self->_visitorButton leadingAnchor];
    r100 = [self->_visitorCard contentView];
    r101 = [(id)r100 leadingAnchor];
    r102 = [(id)r99 constraintEqualToAnchor:r101];
    r103 = [self->_visitorButton trailingAnchor];
    r104 = [self->_visitorCard contentView];
    r105 = [(id)r104 trailingAnchor];
    r106 = [(id)r103 constraintEqualToAnchor:r105];
    r107 = [(id)r58 centerXAnchor];
    r108 = [self->_visitorButton centerXAnchor];
    r109 = [(id)r107 constraintEqualToAnchor:r108];
    r110 = [(id)r58 centerYAnchor];
    r111 = [self->_visitorButton centerYAnchor];
    r112 = [(id)r110 constraintEqualToAnchor:r111];
    r113 = [NSArray arrayWithObjects:&local_0x90 count:6];
    r114 = [NSLayoutConstraint activateConstraints:r113];
    r115 = [self makeGlassCircleWithAction:@selector(onTapStar) outButton:&local_0x88];
    self->_starCard = r115;
    self->_starButton = 0;
    r116 = hook_or_fn_0x190cc4(@"fans.enabled", v30, @selector(onTapStar), &local_0x88);
    r117 = [self->_starCard setHidden:@selector(onTapStar)];
    r118 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:&local_0x88];
    r119 = [UIImage systemImageNamed:@"star.circle" withConfiguration:r118];
    r120 = [self->_starButton setImage:r119 forState:0];
    r121 = [self makeGlassCircleWithAction:@selector(onTapSearch) outButton:&local_0x88];
    self->_searchCard = r121;
    self->_searchButton = 0;
    r122 = [self makeGlassCircleWithAction:@selector(onTapMenu) outButton:&local_0x88];
    self->_menuCard = r122;
    self->_menuButton = 0;
    r123 = hook_or_fn_0x13e734(2, v30, @selector(onTapMenu), &local_0x88);
    r124 = [self->_searchButton setImage:r123 forState:0];
    r125 = hook_or_fn_0x13e734(1, v30, r123, 0);
    r126 = [self->_menuButton setImage:r125 forState:0];
    if ((*stack_chk_guard) != self->_menuCard) goto label_0x163344;
    return;

label_0x163344: ;
    return;
}

// [0x163348..0x163414]
- (void)updateVisitorCount:(NSInteger)updateVisitorCount {
    DYVal r1, r2, r3, r4, r5;
    DYVal v23;
    if (self->_visitorCount != v23) goto label_0x16339c;
    r1 = [self->_visitorBadgeLabel isHidden];
    if (!(0x87e4d0 & 1)) goto label_0x16339c;
    return;

label_0x16339c: ;
    self->_visitorCount = v23;
    if (updateVisitorCount < 1) goto label_0x1633e4;
    r2 = [self->_visitorBadgeLabel setHidden:0];
    if (self->_visitorCount > 0x63) goto label_0x1633ec;
    r3 = [NSString stringWithFormat:@" %ld "];
    goto label_0x1633f4;
    r4 = [(id)r3 setHidden:1];
    goto label_0x163408;

label_0x1633ec: ;

label_0x1633f4: ;
    r5 = [self->_visitorBadgeLabel setText:@" 99+ "];
    if (self->_visitorCount > 0x63) goto label_0x163408;

label_0x163408: ;
    [self setNeedsLayout];
    return;

label_0x1633e4: ;
    return;
}

// [0x163414..0x163660]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48, local_0x78;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9, w2;
    if (self[(*stack_chk_guard)] != 1) goto label_0x163454;
    if (self[0x87e4ec] == lightBackdrop) goto label_0x16364c;

label_0x163454: ;
    self[v8] = 1;
    self[v9] = w2;
    if (!(v2 & 1)) goto label_0x1634f0;
    r1 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r2 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x163520;

label_0x1634f0: ;
    r4 = [(id)v0 whiteColor];
    r5 = [r3[0xbb0] colorWithWhite:v2 alpha:v3];

label_0x163520: ;
    r6 = hook_or_fn_0x13eb58(r4, 2);
    r7 = [self->_dressButton setTintColor:r6];
    r8 = [self->_addFriendButton setTintColor:r6];
    r9 = [self->_addFriendButton setTitleColor:r6 forState:0];
    r10 = [self->_visitorTitleLabel setTextColor:r6];
    r11 = [self->_visitorBadgeLabel setTextColor:r6];
    r12 = [self->_visitorBadgeLabel setBackgroundColor:r5];
    r13 = [self->_starButton setTintColor:r6];
    r14 = [self->_searchButton setTintColor:r6];
    r15 = [self->_menuButton setTintColor:r6];
    r16 = [NSArray arrayWithObjects:&local_0x48 count:6];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (!r17) goto label_0x16363c;

label_0x163600: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x163610;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = [(*v8)[0] setGlassTintColor:0];
    r20 = [(*v8)[0] refreshGlassAppearance];
    if ((0 + 1) < r17) goto label_0x163604;
    r21 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (r21) goto label_0x163600;
    if ((*stack_chk_guard) != (*v8)) goto label_0x16365c;
    return;

label_0x16365c: ;

label_0x163604: ;
label_0x163610: ;
label_0x16363c: ;
label_0x16364c: ;
    return;
}

// [0x163660..0x1637a0]
- (void)applyHiddenElementsFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v2, v22, v23, v24, v30;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 hiddenProfileElements];
    r3 = hook_or_fn_0x190cc4(@"fans.enabled", v30);
    r4 = [self->_addFriendCard isHidden];
    if (r4 != 0x87e000) goto label_0x163720;
    r5 = [self->_visitorCard isHidden];
    if (r5 != (v24 << 1)) goto label_0x163720;
    r6 = [self->_starCard isHidden];
    if (r3 == r6) goto label_0x163720;
    r7 = [self->_searchCard isHidden];
    if (r7 != (v23 << 2)) goto label_0x163720;
    r8 = [self->_menuCard isHidden];
    goto label_0x163724;

label_0x163720: ;

label_0x163724: ;
    r9 = [self->_addFriendCard setHidden:v2];
    r10 = [self->_visitorCard setHidden:(v24 != 0)];
    r11 = [self->_starCard setHidden:(v24 != 0)];
    r12 = [self->_searchCard setHidden:(v23 != 0)];
    r13 = [self->_menuCard setHidden:(v22 != 0)];
    if (!1) goto label_0x163798;
    [self setNeedsLayout];
    return;

label_0x163798: ;
    return;
}

// [0x1637a0..0x1637dc]
- (void)refreshAppearance {
    DYVal r1;
    r1 = [self applyHiddenElementsFromConfig];
    self->_hasAppliedLightBackdrop = 0;
    [self setLightBackdrop:self->_lightBackdrop];
    return;
}

// [0x1637dc..0x163928]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self applyHiddenElementsFromConfig];
    r3 = [self bounds];
    r4 = [self bounds];
    r5 = [self->_dressCard setFrame:CGRectMake(14, 0.0, 36, d3)];
    r6 = [self->_addFriendCard isHidden];
    if ((r6 & 1)) goto label_0x163874;
    r7 = [self->_dressCard frame];
    r8 = DY_SDK_CALL(CGRectGetMaxX, r7, @selector(layoutSubviews));
    r9 = [self->_addFriendCard setFrame:CGRectMake((14 + 8), 8, 106, 36)];

label_0x163874: ;
    r10 = [self->_menuCard isHidden];
    if ((r10 & 1)) goto label_0x16389c;
    r11 = [self->_menuCard setFrame:CGRectMake(((d9 + -14) + -36), d1, 36, d3)];
    r12 = [self->_menuCard frame];
    r13 = DY_SDK_CALL(CGRectGetMinX, r12);

label_0x16389c: ;
    r14 = [self->_searchCard isHidden];
    if ((r14 & 1)) goto label_0x1638bc;
    r15 = [self->_searchCard setFrame:CGRectMake((d9 + -36), d1, 36, d3)];
    r16 = [self->_searchCard frame];
    r17 = DY_SDK_CALL(CGRectGetMinX, r16);

label_0x1638bc: ;
    r18 = [self->_starCard isHidden];
    if ((r18 & 1)) goto label_0x1638dc;
    r19 = [self->_starCard setFrame:CGRectMake((d9 + -36), d1, 36, d3)];
    r20 = [self->_starCard frame];
    r21 = DY_SDK_CALL(CGRectGetMinX, r20);

label_0x1638dc: ;
    r22 = [self->_visitorCard isHidden];
    if ((r22 & 1)) goto label_0x163920;
    r23 = [self->_visitorCard setFrame:CGRectMake((d9 - d2), 84, d2, 36)];

label_0x163920: ;
    return;
}

// [0x163928..0x163954]
- (void)onTapDress {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileNavBarDidTapDress];
    return;
}

// [0x163954..0x163980]
- (void)onTapAddFriend {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileNavBarDidTapAddFriend];
    return;
}

// [0x163980..0x1639ac]
- (void)onTapVisitor {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileNavBarDidTapVisitor];
    return;
}

// [0x1639ac..0x163a10]
- (void)onTapStar {
    DYVal r1, r2, r3, r4;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(profileNavBarDidTapStar));
    if (!(r2 & 1)) goto label_0x163a08;
    r3 = [self delegate];
    r4 = [(id)r3 profileNavBarDidTapStar];
    return;

label_0x163a08: ;
    return;
}

// [0x163a10..0x163a3c]
- (void)onTapSearch {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileNavBarDidTapSearch];
    return;
}

// [0x163a3c..0x163a68]
- (void)onTapMenu {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 profileNavBarDidTapMenu];
    return;
}

// [0x163a68..0x163a84]
- (id)delegate {
    return self->_delegate;
}

// [0x163a84..0x163a94]
- (void)setDelegate:(id)delegate {
    self->_delegate = delegate;
    return;
}

// [0x163a94..0x163aa0]
- (BOOL)passthroughMenuTap {
    return self->_passthroughMenuTap;
}

// [0x163aa0..0x163aac]
- (id)dressCard {
    return self->_dressCard;
}

// [0x163aac..0x163ad8]
- (void)setDressCard:(id)dressCard {
    self->_dressCard = dressCard;
    return;
}

// [0x163ad8..0x163ae4]
- (id)dressButton {
    return self->_dressButton;
}

// [0x163ae4..0x163b10]
- (void)setDressButton:(id)dressButton {
    self->_dressButton = dressButton;
    return;
}

// [0x163b10..0x163b1c]
- (id)addFriendCard {
    return self->_addFriendCard;
}

// [0x163b1c..0x163b48]
- (void)setAddFriendCard:(id)addFriendCard {
    self->_addFriendCard = addFriendCard;
    return;
}

// [0x163b48..0x163b54]
- (id)addFriendButton {
    return self->_addFriendButton;
}

// [0x163b54..0x163b80]
- (void)setAddFriendButton:(id)addFriendButton {
    self->_addFriendButton = addFriendButton;
    return;
}

// [0x163b80..0x163b8c]
- (id)visitorCard {
    return self->_visitorCard;
}

// [0x163b8c..0x163bb8]
- (void)setVisitorCard:(id)visitorCard {
    self->_visitorCard = visitorCard;
    return;
}

// [0x163bb8..0x163bc4]
- (id)visitorButton {
    return self->_visitorButton;
}

// [0x163bc4..0x163bf0]
- (void)setVisitorButton:(id)visitorButton {
    self->_visitorButton = visitorButton;
    return;
}

// [0x163bf0..0x163bfc]
- (id)visitorTitleLabel {
    return self->_visitorTitleLabel;
}

// [0x163bfc..0x163c28]
- (void)setVisitorTitleLabel:(id)visitorTitleLabel {
    self->_visitorTitleLabel = visitorTitleLabel;
    return;
}

// [0x163c28..0x163c34]
- (id)visitorBadgeLabel {
    return self->_visitorBadgeLabel;
}

// [0x163c34..0x163c60]
- (void)setVisitorBadgeLabel:(id)visitorBadgeLabel {
    self->_visitorBadgeLabel = visitorBadgeLabel;
    return;
}

// [0x163c60..0x163c6c]
- (id)searchCard {
    return self->_searchCard;
}

// [0x163c6c..0x163c98]
- (void)setSearchCard:(id)searchCard {
    self->_searchCard = searchCard;
    return;
}

// [0x163c98..0x163ca4]
- (id)searchButton {
    return self->_searchButton;
}

// [0x163ca4..0x163cd0]
- (void)setSearchButton:(id)searchButton {
    self->_searchButton = searchButton;
    return;
}

// [0x163cd0..0x163cdc]
- (id)starCard {
    return self->_starCard;
}

// [0x163cdc..0x163d08]
- (void)setStarCard:(id)starCard {
    self->_starCard = starCard;
    return;
}

// [0x163d08..0x163d14]
- (id)starButton {
    return self->_starButton;
}

// [0x163d14..0x163d40]
- (void)setStarButton:(id)starButton {
    self->_starButton = starButton;
    return;
}

// [0x163d40..0x163d4c]
- (id)menuCard {
    return self->_menuCard;
}

// [0x163d4c..0x163d78]
- (void)setMenuCard:(id)menuCard {
    self->_menuCard = menuCard;
    return;
}

// [0x163d78..0x163d84]
- (id)menuButton {
    return self->_menuButton;
}

// [0x163d84..0x163db0]
- (void)setMenuButton:(id)menuButton {
    self->_menuButton = menuButton;
    return;
}

// [0x163db0..0x163dbc]
- (NSInteger)visitorCount {
    return self->_visitorCount;
}

// [0x163dbc..0x163dc8]
- (void)setVisitorCount:(NSInteger)visitorCount {
    self->_visitorCount = visitorCount;
    return;
}

// [0x163dc8..0x163dd4]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x163dd4..0x163de0]
- (BOOL)hasAppliedLightBackdrop {
    return self->_hasAppliedLightBackdrop;
}

// [0x163de0..0x163dec]
- (void)setHasAppliedLightBackdrop:(BOOL)hasAppliedLightBackdrop {
    self->_hasAppliedLightBackdrop = hasAppliedLightBackdrop;
    return;
}

// [0x163dec..0x163e50]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
