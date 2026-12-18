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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileNavBar")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x1626b8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setupUI));

label_0x1626b8: ;
    return r1;
}

// [0x1626c4..0x162760]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    DYVal v3, v30;
    if (self->_passthroughMenuTap != 1) goto label_0x162718;
    r1 = DYMsg(self->_menuCard, @selector(isHidden));
    if ((r1 & 1)) goto label_0x162718;
    r2 = DYMsg(self->_menuCard, @selector(frame));
    r3 = DYCallSDK(CGRectInset, r2, v30, hitTest, withEvent);
    r4 = DYCallSDK(CGRectContainsPoint, r3, v30, hitTest, withEvent);
    if (!(r4 & 1)) goto label_0x162718;
    goto label_0x162750;

label_0x162718: ;
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileNavBar")), @selector(hitTest:withEvent:), hitTest, v3);
    return ((r5 == 0) ? DYVal(0 ) : DYVal(r5));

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
    DYMsg(self->_menuCard, @selector(setUserInteractionEnabled:), passthroughMenuTap);
    return;
}

// [0x162790..0x162a04]
- (id)makeGlassCircleWithAction:(SEL)action outButton:(id *)outButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x58;
    DYVal stack_chk_guard;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), action, outButton);
    r2 = DYMsg(r1, @selector(setCapsuleShape:), 1);
    r3 = DYMsg(r1, @selector(setInteractiveGlass:), 1);
    r4 = DYMsg(r1, @selector(setPrefersClearGlass:), 1);
    r5 = DYMsg(self, @selector(addSubview:), r1);
    r6 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r7 = DYMsg(r6, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r9 = DYMsg(r6, @selector(setTintColor:), r8);
    r10 = DYMsg(r6, @selector(imageView));
    r11 = DYMsg(r10, @selector(setContentMode:), 1);
    r12 = DYMsg(r6, @selector(addTarget:action:forControlEvents:), self, action, 64);
    r13 = DYMsg(r1, @selector(contentView));
    r14 = DYMsg(r13, @selector(addSubview:), r6);
    r15 = DYMsg(r6, @selector(topAnchor));
    r16 = DYMsg(r1, @selector(contentView));
    r17 = DYMsg(r16, @selector(topAnchor));
    r18 = DYMsg(r15, @selector(constraintEqualToAnchor:), r17);
    r19 = DYMsg(r6, @selector(bottomAnchor));
    r20 = DYMsg(r1, @selector(contentView));
    r21 = DYMsg(r20, @selector(bottomAnchor));
    r22 = DYMsg(r19, @selector(constraintEqualToAnchor:), r21);
    r23 = DYMsg(r6, @selector(leadingAnchor));
    r24 = DYMsg(r1, @selector(contentView));
    r25 = DYMsg(r24, @selector(leadingAnchor));
    r26 = DYMsg(r23, @selector(constraintEqualToAnchor:), r25);
    r27 = DYMsg(r6, @selector(trailingAnchor));
    r28 = DYMsg(r1, @selector(contentView));
    r29 = DYMsg(r28, @selector(trailingAnchor));
    r30 = DYMsg(r27, @selector(constraintEqualToAnchor:), r29);
    r31 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 4);
    r32 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r31);
    if (!outButton) goto label_0x1629e8;
    *outButton = r6;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x162a00;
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
    r1 = DYMsg(self, @selector(makeGlassCircleWithAction:outButton:), @selector(onTapDress), &local_0x88);
    self->_dressCard = r1;
    self->_dressButton = 0;
    r2 = hook_or_fn_0x13e734(0, v30, @selector(onTapDress), &local_0x88);
    r3 = DYMsg(self->_dressButton, @selector(setImage:forState:), r2, 0);
    r4 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r2, 0);
    self->_addFriendCard = r4;
    r5 = DYMsg(self->_addFriendCard, @selector(setCapsuleShape:), 1);
    r6 = DYMsg(self->_addFriendCard, @selector(setInteractiveGlass:), 1);
    r7 = DYMsg(self->_addFriendCard, @selector(setPrefersClearGlass:), 1);
    r8 = DYMsg(self, @selector(addSubview:), self->_addFriendCard);
    r9 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_addFriendButton = r9;
    r10 = DYMsg(self->_addFriendButton, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r12 = DYMsg(self->_addFriendButton, @selector(setTintColor:), r11);
    r13 = DYMsg(self->_addFriendButton, @selector(setTitle:forState:), @" 添加好友", 0);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r15 = DYMsg(self->_addFriendButton, @selector(setTitleColor:forState:), r14, 0);
    r16 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r14, 0);
    r17 = DYMsg(self->_addFriendButton, @selector(titleLabel));
    r18 = DYMsg(r17, @selector(setFont:), r16);
    r19 = DYMsg(self->_addFriendButton, @selector(titleLabel));
    r20 = DYMsg(r19, @selector(setLineBreakMode:), 2);
    r21 = DYMsg(self->_addFriendButton, @selector(titleLabel));
    r22 = DYMsg(r21, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r23 = DYMsg(self->_addFriendButton, @selector(titleLabel));
    r24 = DYMsg(r23, @selector(setMinimumScaleFactor:), 1);
    r25 = hook_or_fn_0x13e734(5, v30, 1, 0);
    r26 = DYMsg(self->_addFriendButton, @selector(setImage:forState:), r25, 0);
    r27 = DYMsg(self->_addFriendButton, @selector(addTarget:action:forControlEvents:), self, @selector(onTapAddFriend), 64);
    r28 = DYMsg(self->_addFriendCard, @selector(contentView));
    r29 = DYMsg(r28, @selector(addSubview:), self->_addFriendButton);
    r30 = DYMsg(self->_addFriendButton, @selector(topAnchor));
    r31 = DYMsg(self->_addFriendCard, @selector(contentView));
    r32 = DYMsg(r31, @selector(topAnchor));
    r33 = DYMsg(r30, @selector(constraintEqualToAnchor:), r32);
    r34 = DYMsg(self->_addFriendButton, @selector(bottomAnchor));
    r35 = DYMsg(self->_addFriendCard, @selector(contentView));
    r36 = DYMsg(r35, @selector(bottomAnchor));
    r37 = DYMsg(r34, @selector(constraintEqualToAnchor:), r36);
    r38 = DYMsg(self->_addFriendButton, @selector(leadingAnchor));
    r39 = DYMsg(self->_addFriendCard, @selector(contentView));
    r40 = DYMsg(r39, @selector(leadingAnchor));
    r41 = DYMsg(r38, @selector(constraintEqualToAnchor:constant:), r40, @selector(onTapAddFriend));
    r42 = DYMsg(self->_addFriendButton, @selector(trailingAnchor));
    r43 = DYMsg(self->_addFriendCard, @selector(contentView));
    r44 = DYMsg(r43, @selector(trailingAnchor));
    r45 = DYMsg(r42, @selector(constraintEqualToAnchor:constant:), r44, @selector(onTapAddFriend));
    r46 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 4);
    r47 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r46);
    r48 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r46, 4);
    self->_visitorCard = r48;
    r49 = DYMsg(self->_visitorCard, @selector(setCapsuleShape:), 1);
    r50 = DYMsg(self->_visitorCard, @selector(setInteractiveGlass:), 1);
    r51 = DYMsg(self->_visitorCard, @selector(setPrefersClearGlass:), 1);
    r52 = DYMsg(self, @selector(addSubview:), self->_visitorCard);
    r53 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_visitorButton = r53;
    r54 = DYMsg(self->_visitorButton, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r55 = DYMsg(self->_visitorButton, @selector(addTarget:action:forControlEvents:), self, @selector(onTapVisitor), 64);
    r56 = DYMsg(self->_visitorCard, @selector(contentView));
    r57 = DYMsg(r56, @selector(addSubview:), self->_visitorButton);
    r58 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(init));
    r59 = DYMsg(r58, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r60 = DYMsg(r58, @selector(setAxis:), 0);
    r61 = DYMsg(r58, @selector(setAlignment:), 3);
    r62 = DYMsg(r58, @selector(setSpacing:), 3);
    r63 = DYMsg(r58, @selector(setUserInteractionEnabled:), 0);
    r64 = DYMsg(self->_visitorButton, @selector(addSubview:), r58);
    r65 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_visitorTitleLabel = r65;
    r66 = DYMsg(self->_visitorTitleLabel, @selector(setText:), @"新访客");
    r67 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"新访客", @selector(onTapVisitor));
    r68 = DYMsg(self->_visitorTitleLabel, @selector(setFont:), r67);
    r69 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r70 = DYMsg(self->_visitorTitleLabel, @selector(setTextColor:), r69);
    r71 = DYMsg(r58, @selector(addArrangedSubview:), self->_visitorTitleLabel);
    r72 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_visitorBadgeLabel = r72;
    r73 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), self->_visitorTitleLabel, @selector(onTapVisitor));
    r74 = DYMsg(self->_visitorBadgeLabel, @selector(setFont:), r73);
    r75 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r76 = DYMsg(self->_visitorBadgeLabel, @selector(setTextColor:), r75);
    r77 = DYMsg(self->_visitorBadgeLabel, @selector(setTextAlignment:), 1);
    r78 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(onTapVisitor));
    r79 = DYMsg(self->_visitorBadgeLabel, @selector(setBackgroundColor:), r78);
    r80 = DYMsg(self->_visitorBadgeLabel, @selector(layer));
    r81 = DYMsg(r80, @selector(setCornerRadius:), 8.5);
    r82 = DYMsg(self->_visitorBadgeLabel, @selector(setClipsToBounds:), 1);
    r83 = DYMsg(self->_visitorBadgeLabel, @selector(setHidden:), 1);
    r84 = DYMsg(self->_visitorBadgeLabel, @selector(heightAnchor));
    r85 = DYMsg(r84, @selector(constraintEqualToConstant:), 1);
    r86 = DYMsg(r85, @selector(setActive:), 1);
    r87 = DYMsg(self->_visitorBadgeLabel, @selector(widthAnchor));
    r88 = DYMsg(r87, @selector(constraintGreaterThanOrEqualToConstant:), 1);
    r89 = DYMsg(r88, @selector(setActive:), 1);
    r90 = DYMsg(r58, @selector(addArrangedSubview:), self->_visitorBadgeLabel);
    r91 = DYMsg(self->_visitorButton, @selector(topAnchor));
    r92 = DYMsg(self->_visitorCard, @selector(contentView));
    r93 = DYMsg(r92, @selector(topAnchor));
    r94 = DYMsg(r91, @selector(constraintEqualToAnchor:), r93);
    r95 = DYMsg(self->_visitorButton, @selector(bottomAnchor));
    r96 = DYMsg(self->_visitorCard, @selector(contentView));
    r97 = DYMsg(r96, @selector(bottomAnchor));
    r98 = DYMsg(r95, @selector(constraintEqualToAnchor:), r97);
    r99 = DYMsg(self->_visitorButton, @selector(leadingAnchor));
    r100 = DYMsg(self->_visitorCard, @selector(contentView));
    r101 = DYMsg(r100, @selector(leadingAnchor));
    r102 = DYMsg(r99, @selector(constraintEqualToAnchor:), r101);
    r103 = DYMsg(self->_visitorButton, @selector(trailingAnchor));
    r104 = DYMsg(self->_visitorCard, @selector(contentView));
    r105 = DYMsg(r104, @selector(trailingAnchor));
    r106 = DYMsg(r103, @selector(constraintEqualToAnchor:), r105);
    r107 = DYMsg(r58, @selector(centerXAnchor));
    r108 = DYMsg(self->_visitorButton, @selector(centerXAnchor));
    r109 = DYMsg(r107, @selector(constraintEqualToAnchor:), r108);
    r110 = DYMsg(r58, @selector(centerYAnchor));
    r111 = DYMsg(self->_visitorButton, @selector(centerYAnchor));
    r112 = DYMsg(r110, @selector(constraintEqualToAnchor:), r111);
    r113 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 6);
    r114 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r113);
    r115 = DYMsg(self, @selector(makeGlassCircleWithAction:outButton:), @selector(onTapStar), &local_0x88);
    self->_starCard = r115;
    self->_starButton = 0;
    r116 = hook_or_fn_0x190cc4(@"fans.enabled", v30, @selector(onTapStar), &local_0x88);
    r117 = DYMsg(self->_starCard, @selector(setHidden:), @selector(onTapStar));
    r118 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, &local_0x88);
    r119 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"star.circle", r118);
    r120 = DYMsg(self->_starButton, @selector(setImage:forState:), r119, 0);
    r121 = DYMsg(self, @selector(makeGlassCircleWithAction:outButton:), @selector(onTapSearch), &local_0x88);
    self->_searchCard = r121;
    self->_searchButton = 0;
    r122 = DYMsg(self, @selector(makeGlassCircleWithAction:outButton:), @selector(onTapMenu), &local_0x88);
    self->_menuCard = r122;
    self->_menuButton = 0;
    r123 = hook_or_fn_0x13e734(2, v30, @selector(onTapMenu), &local_0x88);
    r124 = DYMsg(self->_searchButton, @selector(setImage:forState:), r123, 0);
    r125 = hook_or_fn_0x13e734(1, v30, r123, 0);
    r126 = DYMsg(self->_menuButton, @selector(setImage:forState:), r125, 0);
    if (stack_chk_guard != self->_menuCard) goto label_0x163344;
    return;

label_0x163344: ;
    return;
}

// [0x163348..0x163414]
- (void)updateVisitorCount:(NSInteger)updateVisitorCount {
    DYVal r1, r2, r3, r4, r5;
    DYVal v23;
    if (self->_visitorCount != v23) goto label_0x16339c;
    r1 = DYMsg(self->_visitorBadgeLabel, @selector(isHidden));
    if (!(0x87e4d0 & 1)) goto label_0x16339c;
    return;

label_0x16339c: ;
    self->_visitorCount = v23;
    if (updateVisitorCount < 1) goto label_0x1633e4;
    r2 = DYMsg(self->_visitorBadgeLabel, @selector(setHidden:), 0);
    if (self->_visitorCount > 0x63) goto label_0x1633ec;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @" %ld ");
    goto label_0x1633f4;
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    goto label_0x163408;

label_0x1633ec: ;

label_0x1633f4: ;
    r5 = DYMsg(self->_visitorBadgeLabel, @selector(setText:), @" 99+ ");
    if (self->_visitorCount > 0x63) goto label_0x163408;

label_0x163408: ;
    DYMsg(self, @selector(setNeedsLayout));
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
    if (self[stack_chk_guard] != 1) goto label_0x163454;
    if (self[0x87e4ec] == lightBackdrop) goto label_0x16364c;

label_0x163454: ;
    self[v8] = 1;
    self[v9] = w2;
    if (!(v2 & 1)) goto label_0x1634f0;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x163520;

label_0x1634f0: ;
    r4 = DYMsg(v0, @selector(whiteColor));
    r5 = DYMsg(r3[0xbb0], @selector(colorWithWhite:alpha:), v2, v3);

label_0x163520: ;
    r6 = hook_or_fn_0x13eb58(r4, 2);
    r7 = DYMsg(self->_dressButton, @selector(setTintColor:), r6);
    r8 = DYMsg(self->_addFriendButton, @selector(setTintColor:), r6);
    r9 = DYMsg(self->_addFriendButton, @selector(setTitleColor:forState:), r6, 0);
    r10 = DYMsg(self->_visitorTitleLabel, @selector(setTextColor:), r6);
    r11 = DYMsg(self->_visitorBadgeLabel, @selector(setTextColor:), r6);
    r12 = DYMsg(self->_visitorBadgeLabel, @selector(setBackgroundColor:), r5);
    r13 = DYMsg(self->_starButton, @selector(setTintColor:), r6);
    r14 = DYMsg(self->_searchButton, @selector(setTintColor:), r6);
    r15 = DYMsg(self->_menuButton, @selector(setTintColor:), r6);
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 6);
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r17) goto label_0x16363c;

label_0x163600: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x163610;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = DYMsg((*DYVal(v8))[0], @selector(setGlassTintColor:), 0);
    r20 = DYMsg((*DYVal(v8))[0], @selector(refreshGlassAppearance));
    if ((0 + 1) < r17) goto label_0x163604;
    r21 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r21) goto label_0x163600;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x16365c;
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hiddenProfileElements));
    r3 = hook_or_fn_0x190cc4(@"fans.enabled", v30);
    r4 = DYMsg(self->_addFriendCard, @selector(isHidden));
    if (r4 != 0x87e000) goto label_0x163720;
    r5 = DYMsg(self->_visitorCard, @selector(isHidden));
    if (r5 != (v24 << 1)) goto label_0x163720;
    r6 = DYMsg(self->_starCard, @selector(isHidden));
    if (r3 == r6) goto label_0x163720;
    r7 = DYMsg(self->_searchCard, @selector(isHidden));
    if (r7 != (v23 << 2)) goto label_0x163720;
    r8 = DYMsg(self->_menuCard, @selector(isHidden));
    goto label_0x163724;

label_0x163720: ;

label_0x163724: ;
    r9 = DYMsg(self->_addFriendCard, @selector(setHidden:), v2);
    r10 = DYMsg(self->_visitorCard, @selector(setHidden:), (v24 != 0));
    r11 = DYMsg(self->_starCard, @selector(setHidden:), (v24 != 0));
    r12 = DYMsg(self->_searchCard, @selector(setHidden:), (v23 != 0));
    r13 = DYMsg(self->_menuCard, @selector(setHidden:), (v22 != 0));
    if (!1) goto label_0x163798;
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x163798: ;
    return;
}

// [0x1637a0..0x1637dc]
- (void)refreshAppearance {
    DYVal r1;
    r1 = DYMsg(self, @selector(applyHiddenElementsFromConfig));
    self->_hasAppliedLightBackdrop = 0;
    DYMsg(self, @selector(setLightBackdrop:), self->_lightBackdrop);
    return;
}

// [0x1637dc..0x163928]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileNavBar")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(applyHiddenElementsFromConfig));
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self->_dressCard, @selector(setFrame:), CGRectMake(14, 0.0, 36, d3));
    r6 = DYMsg(self->_addFriendCard, @selector(isHidden));
    if ((r6 & 1)) goto label_0x163874;
    r7 = DYMsg(self->_dressCard, @selector(frame));
    r8 = DYCallSDK(CGRectGetMaxX, r7, @selector(layoutSubviews));
    r9 = DYMsg(self->_addFriendCard, @selector(setFrame:), CGRectMake((14 + 8), 8, 106, 36));

label_0x163874: ;
    r10 = DYMsg(self->_menuCard, @selector(isHidden));
    if ((r10 & 1)) goto label_0x16389c;
    r11 = DYMsg(self->_menuCard, @selector(setFrame:), CGRectMake(((d9 + -14) + -36), d1, 36, d3));
    r12 = DYMsg(self->_menuCard, @selector(frame));
    r13 = DYCallSDK(CGRectGetMinX, r12);

label_0x16389c: ;
    r14 = DYMsg(self->_searchCard, @selector(isHidden));
    if ((r14 & 1)) goto label_0x1638bc;
    r15 = DYMsg(self->_searchCard, @selector(setFrame:), CGRectMake((d9 + -36), d1, 36, d3));
    r16 = DYMsg(self->_searchCard, @selector(frame));
    r17 = DYCallSDK(CGRectGetMinX, r16);

label_0x1638bc: ;
    r18 = DYMsg(self->_starCard, @selector(isHidden));
    if ((r18 & 1)) goto label_0x1638dc;
    r19 = DYMsg(self->_starCard, @selector(setFrame:), CGRectMake((d9 + -36), d1, 36, d3));
    r20 = DYMsg(self->_starCard, @selector(frame));
    r21 = DYCallSDK(CGRectGetMinX, r20);

label_0x1638dc: ;
    r22 = DYMsg(self->_visitorCard, @selector(isHidden));
    if ((r22 & 1)) goto label_0x163920;
    r23 = DYMsg(self->_visitorCard, @selector(setFrame:), CGRectMake((d9 - d2), 84, d2, 36));

label_0x163920: ;
    return;
}

// [0x163928..0x163954]
- (void)onTapDress {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileNavBarDidTapDress));
    return;
}

// [0x163954..0x163980]
- (void)onTapAddFriend {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileNavBarDidTapAddFriend));
    return;
}

// [0x163980..0x1639ac]
- (void)onTapVisitor {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileNavBarDidTapVisitor));
    return;
}

// [0x1639ac..0x163a10]
- (void)onTapStar {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(profileNavBarDidTapStar));
    if (!(r2 & 1)) goto label_0x163a08;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(profileNavBarDidTapStar));
    return;

label_0x163a08: ;
    return;
}

// [0x163a10..0x163a3c]
- (void)onTapSearch {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileNavBarDidTapSearch));
    return;
}

// [0x163a3c..0x163a68]
- (void)onTapMenu {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(profileNavBarDidTapMenu));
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


@end
