// ============================================================================
//  TKKSUserDetailNavBar.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailNavBar : UIView
//  Layout    : Binary Class @ 0x882d98 | Instance Size: 128 bytes
//  Members   : 16 ivars, 16 properties, 47 methods, 3 helper/hook funcs
//  Class Refs: TKKSConfig, TKKSGlassCardView, UIButton, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UILabel
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x181494..0x1814c0]
DYVal hook_or_fn_0x181494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(ambientImageView));
    r2 = DYMsg(r1, @selector(setImage:), v19);
    return r1;
}

// [0x1814c0..0x1814ec]
DYVal hook_or_fn_0x1814c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = DYMsg(arg0, @selector(ambientImageView));
    r2 = DYMsg(r1, @selector(setImage:), v19);
    return r1;
}

// [0x182320..0x1823a8] // Refs: UIColor
DYVal hook_or_fn_0x182320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x182368;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x182380;

label_0x182368: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x182380: ;
    r3 = hook_or_fn_0x13eb58(5);
    return r3;
}

#pragma mark - @implementation TKKSUserDetailNavBar

@implementation TKKSUserDetailNavBar

// [0x1814ec..0x181548]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailNavBar")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x18153c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSUserDetailNavBar *)(id)DYVal(r1))->_detailStyle = 1;
    r4 = DYMsg(r1, @selector(setupUI));

label_0x18153c: ;
    return r1;
}

// [0x181548..0x181950]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal v21, v3, v30;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), v21, v3);
    r2 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v21, v3);
    self->_backGlass = r2;
    r3 = DYMsg(self->_backGlass, @selector(setInteractiveGlass:), 1);
    r4 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_backButton = r4;
    r5 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.left", r1);
    r6 = DYMsg(self->_backButton, @selector(setImage:forState:), r5, 0);
    r7 = DYMsg(self->_backButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapBack), 64);
    r8 = DYMsg(self->_backGlass, @selector(contentView));
    r9 = DYMsg(r8, @selector(addSubview:), self->_backButton);
    r10 = DYMsg(self, @selector(addSubview:), self->_backGlass);
    r11 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_collapsedTitleLabel = r11;
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_backGlass, @selector(tapBack));
    r13 = DYMsg(self->_collapsedTitleLabel, @selector(setFont:), r12);
    r14 = DYMsg(self->_collapsedTitleLabel, @selector(setTextAlignment:), 1);
    r15 = DYMsg(self->_collapsedTitleLabel, @selector(setAlpha:), 0.0);
    r16 = DYMsg(self, @selector(addSubview:), self->_collapsedTitleLabel);
    r17 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_collapsedTitleLabel, @selector(tapBack));
    self->_urgeGlass = r17;
    r18 = DYMsg(self->_urgeGlass, @selector(setInteractiveGlass:), 1);
    r19 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_urgeButton = r19;
    r20 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(tapBack));
    r21 = DYMsg(self->_urgeButton, @selector(titleLabel));
    r22 = DYMsg(r21, @selector(setFont:), r20);
    r23 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), v21, @selector(tapBack));
    r24 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"sparkles", r23);
    r25 = DYMsg(self->_urgeButton, @selector(setImage:forState:), r24, 0);
    r26 = DYMsg(self->_urgeButton, @selector(setTitle:forState:), @" 求更新", 0);
    r27 = DYMsg(self->_urgeButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapUrge), 64);
    r28 = DYMsg(self->_urgeGlass, @selector(contentView));
    r29 = DYMsg(r28, @selector(addSubview:), self->_urgeButton);
    r30 = DYMsg(self->_urgeGlass, @selector(setHidden:), 1);
    r31 = DYMsg(self, @selector(addSubview:), self->_urgeGlass);
    r32 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_urgeGlass, @selector(tapUrge));
    self->_starGlass = r32;
    r33 = DYMsg(self->_starGlass, @selector(setInteractiveGlass:), 1);
    r34 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_starButton = r34;
    r35 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"star.circle", r1);
    r36 = DYMsg(self->_starButton, @selector(setImage:forState:), r35, 0);
    r37 = DYMsg(self->_starButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapStar), 64);
    r38 = DYMsg(self->_starGlass, @selector(contentView));
    r39 = DYMsg(r38, @selector(addSubview:), self->_starButton);
    r40 = hook_or_fn_0x190cc4(@"fans.enabled", v30, self->_starButton, @selector(tapStar));
    r41 = DYMsg(self->_starGlass, @selector(setHidden:), self->_starButton);
    r42 = DYMsg(self, @selector(addSubview:), self->_starGlass);
    r43 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_starGlass, @selector(tapStar));
    self->_searchGlass = r43;
    r44 = DYMsg(self->_searchGlass, @selector(setInteractiveGlass:), 1);
    r45 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_searchButton = r45;
    r46 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r1);
    r47 = DYMsg(self->_searchButton, @selector(setImage:forState:), r46, 0);
    r48 = DYMsg(self->_searchButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapSearch), 64);
    r49 = DYMsg(self->_searchGlass, @selector(contentView));
    r50 = DYMsg(r49, @selector(addSubview:), self->_searchButton);
    r51 = DYMsg(self, @selector(addSubview:), self->_searchGlass);
    r52 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), self->_searchGlass, @selector(tapSearch));
    self->_moreGlass = r52;
    r53 = DYMsg(self->_moreGlass, @selector(setInteractiveGlass:), 1);
    r54 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_moreButton = r54;
    r55 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"ellipsis", r1);
    r56 = DYMsg(self->_moreButton, @selector(setImage:forState:), r55, 0);
    r57 = DYMsg(self->_moreButton, @selector(addTarget:action:forControlEvents:), self, @selector(tapMore), 64);
    r58 = DYMsg(self->_moreGlass, @selector(contentView));
    r59 = DYMsg(r58, @selector(addSubview:), self->_moreButton);
    r60 = DYMsg(self, @selector(addSubview:), self->_moreGlass);
    r61 = DYMsg(self, @selector(applyInkColors));
    r62 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r63 = DYMsg(r62, @selector(hiddenUserDetailElements));
    self->_hiddenElements = r63;
    r64 = DYMsg(self, @selector(updateControlVisibility));
    return;
}

// [0x181950..0x18197c]
- (void)setDetailStyle:(NSInteger)detailStyle {
    DYVal r1;
    self->_detailStyle = detailStyle;
    r1 = DYMsg(self, @selector(updateUrgeVisibility));
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x18197c..0x1819a8]
- (void)setShowsUrgePill:(BOOL)showsUrgePill {
    DYVal r1;
    self->_showsUrgePill = showsUrgePill;
    r1 = DYMsg(self, @selector(updateUrgeVisibility));
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x1819a8..0x1819d4]
- (void)setHiddenElements:(NSUInteger)hiddenElements {
    DYVal r1;
    self->_hiddenElements = hiddenElements;
    r1 = DYMsg(self, @selector(updateControlVisibility));
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x1819d4..0x181a3c]
- (void)updateControlVisibility {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = DYMsg(self->_backGlass, @selector(setHidden:), v2);
    r2 = hook_or_fn_0x190cc4(@"fans.enabled");
    r3 = DYMsg(self->_starGlass, @selector(setHidden:), v2);
    r4 = DYMsg(self->_searchGlass, @selector(setHidden:), v2);
    r5 = DYMsg(self->_moreGlass, @selector(setHidden:), v2);
    DYMsg(self, @selector(updateUrgeVisibility));
    return;
}

// [0x181a3c..0x181a8c]
- (void)updateUrgeVisibility {
    DYVal v0, v2;
    if (((self->_hiddenElements >> 1) & 1)) goto label_0x181a78;
    if (self->_showsUrgePill != 1) goto label_0x181a78;
    goto label_0x181a7c;

label_0x181a78: ;

label_0x181a7c: ;
    DYMsg(((TKKSUserDetailNavBar *)(id)DYVal(v0))->_urgeGlass, @selector(setHidden:), v2);
    return;
}

// [0x181a8c..0x181af8]
- (void)setCollapsedTitle:(id)collapsedTitle progress:(double)progress {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(collapsedTitle, @selector(length));
    if (!r1) goto label_0x181adc;
    r2 = DYMsg(self->_collapsedTitleLabel, @selector(text));
    r3 = DYMsg(r2, @selector(isEqualToString:), collapsedTitle);
    if ((r3 & 1)) goto label_0x181adc;
    r4 = DYMsg(self->_collapsedTitleLabel, @selector(setText:), collapsedTitle);
    r5 = DYMsg(self->_collapsedTitleLabel, @selector(setAlpha:), 1);
    return;

label_0x181adc: ;
    return;
}

// [0x181af8..0x181b40]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2;
    self->_lightBackdrop = lightBackdrop;
    r1 = DYMsg(self, @selector(overrideUserInterfaceStyle));
    if (r1 == ((lightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x181b30;
    r2 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), ((lightBackdrop != 0) ? 1 : (1 + 1)));

label_0x181b30: ;
    DYMsg(self, @selector(applyInkColors));
    return;
}

// [0x181b40..0x181c14]
- (void)applyInkColors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v2;
    r1 = hook_or_fn_0x182320(self->_lightBackdrop);
    r2 = DYMsg(self->_backGlass, @selector(setTintAlpha:), v2);
    r3 = DYMsg(self->_urgeGlass, @selector(setTintAlpha:), v2);
    r4 = DYMsg(self->_starGlass, @selector(setTintAlpha:), v2);
    r5 = DYMsg(self->_searchGlass, @selector(setTintAlpha:), v2);
    r6 = DYMsg(self->_moreGlass, @selector(setTintAlpha:), v2);
    r7 = DYMsg(self->_backButton, @selector(setTintColor:), r1);
    r8 = DYMsg(self->_starButton, @selector(setTintColor:), r1);
    r9 = DYMsg(self->_searchButton, @selector(setTintColor:), r1);
    r10 = DYMsg(self->_moreButton, @selector(setTintColor:), r1);
    r11 = DYMsg(self->_urgeButton, @selector(setTintColor:), r1);
    r12 = DYMsg(self->_urgeButton, @selector(setTitleColor:forState:), r1, 0);
    r13 = DYMsg(self->_collapsedTitleLabel, @selector(setTextColor:), r1);
    return;
}

// [0x181c14..0x181c7c]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self->_backGlass, @selector(refreshGlassAppearance));
    r2 = DYMsg(self->_urgeGlass, @selector(refreshGlassAppearance));
    r3 = DYMsg(self->_starGlass, @selector(refreshGlassAppearance));
    r4 = DYMsg(self->_searchGlass, @selector(refreshGlassAppearance));
    r5 = DYMsg(self->_moreGlass, @selector(refreshGlassAppearance));
    r6 = DYMsg(self, @selector(applyInkColors));
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(hiddenUserDetailElements));
    r9 = DYMsg(self, @selector(setHiddenElements:), r8);
    return;
}

// [0x181c7c..0x181eb8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    double d1 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailNavBar")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYMsg(self->_backGlass, @selector(isHidden));
    r5 = DYMsg(self->_moreGlass, @selector(isHidden));
    r6 = DYMsg(self->_searchGlass, @selector(isHidden));
    r7 = DYMsg(self->_starGlass, @selector(isHidden));
    r8 = DYMsg(self->_urgeGlass, @selector(isHidden));
    if ((r4 & 1)) goto label_0x181d44;
    r9 = DYMsg(self->_backGlass, @selector(setFrame:), CGRectMake(14, 0.5, d2, d3));
    r10 = DYMsg(self->_backButton, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x181d44: ;
    if (!(r5 & 1)) goto label_0x181e48;
    if (!(r6 & 1)) goto label_0x181e7c;

label_0x181d54: ;
    if ((r7 & 1)) goto label_0x181d8c;
    r11 = DYMsg(self->_starGlass, @selector(setFrame:), CGRectMake((d11 + -36), d1, d2, d3));
    r12 = DYMsg(self->_starButton, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r13 = DYMsg(self->_starGlass, @selector(frame));
    r14 = DYCallSDK(CGRectGetMinX, r13);

label_0x181d8c: ;
    if ((r8 & 1)) goto label_0x181de8;
    r15 = DYMsg(self->_urgeGlass, @selector(setFrame:), CGRectMake((d11 + -78), ((d8 + -32) * 0.5), 0.5, d3));
    r16 = DYMsg(self->_urgeButton, @selector(setFrame:), CGRectMake(0.0, 0.0, 0.5, d3));
    r17 = DYMsg(self->_urgeGlass, @selector(frame));
    r18 = DYCallSDK(CGRectGetMinX, r17);

label_0x181de8: ;
    if ((r4 & 1)) goto label_0x181e00;
    r19 = DYMsg(self->_backGlass, @selector(frame));
    r20 = DYCallSDK(CGRectGetMaxX, r19);

label_0x181e00: ;
    r21 = DYMsg(self->_collapsedTitleLabel, @selector(setFrame:), CGRectMake(((d9 - -2) * 0.5), 0.0, -2, d3));
    return;
    r22 = DYMsg(self->_moreGlass, @selector(setFrame:), CGRectMake((d11 + -36), 0.0, -2, d3));
    r23 = DYMsg(self->_moreButton, @selector(setFrame:), CGRectMake(0.0, 0.0, -2, d3));
    r24 = DYMsg(self->_moreGlass, @selector(frame));
    r25 = DYCallSDK(CGRectGetMinX, r24);
    if ((r6 & 1)) goto label_0x181d54;
    r26 = DYMsg(self->_searchGlass, @selector(setFrame:), CGRectMake(((0.0 + -8) + -36), -8, -2, d3));
    r27 = DYMsg(self->_searchButton, @selector(setFrame:), CGRectMake(0.0, 0.0, -2, d3));
    r28 = DYMsg(self->_searchGlass, @selector(frame));
    r29 = DYCallSDK(CGRectGetMinX, r28);
    if (!(r7 & 1)) goto label_0x181d58;
    goto label_0x181d8c;

label_0x181d58: ;
label_0x181e48: ;
label_0x181e7c: ;
    return;
}

// [0x181eb8..0x181ef8]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSUserDetailNavBar")), @selector(hitTest:withEvent:), hitTest, withEvent);
    return ((r1 == self) ? DYVal(0 ) : DYVal(r1));
}

// [0x181ef8..0x181f24]
- (void)tapBack {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailNavBarDidTapBack));
    return;
}

// [0x181f24..0x181f50]
- (void)tapUrge {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailNavBarDidTapUrge));
    return;
}

// [0x181f50..0x181fb4]
- (void)tapStar {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(userDetailNavBarDidTapStar));
    if (!(r2 & 1)) goto label_0x181fac;
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(r3, @selector(userDetailNavBarDidTapStar));
    return;

label_0x181fac: ;
    return;
}

// [0x181fb4..0x181fe0]
- (void)tapSearch {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailNavBarDidTapSearch));
    return;
}

// [0x181fe0..0x18200c]
- (void)tapMore {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(delegate));
    r2 = DYMsg(r1, @selector(userDetailNavBarDidTapMore));
    return;
}

// [0x18200c..0x182028]
- (id)delegate {
    return self->_delegate;
}

// [0x182028..0x182038]
- (void)setDelegate:(id)delegate {
    self->_delegate = delegate;
    return;
}

// [0x182038..0x182044]
- (NSInteger)detailStyle {
    return self->_detailStyle;
}

// [0x182044..0x182050]
- (BOOL)showsUrgePill {
    return self->_showsUrgePill;
}

// [0x182050..0x18205c]
- (NSUInteger)hiddenElements {
    return self->_hiddenElements;
}

// [0x18205c..0x182068]
- (id)backGlass {
    return self->_backGlass;
}

// [0x182068..0x182094]
- (void)setBackGlass:(id)backGlass {
    self->_backGlass = backGlass;
    return;
}

// [0x182094..0x1820a0]
- (id)backButton {
    return self->_backButton;
}

// [0x1820a0..0x1820cc]
- (void)setBackButton:(id)backButton {
    self->_backButton = backButton;
    return;
}

// [0x1820cc..0x1820d8]
- (id)collapsedTitleLabel {
    return self->_collapsedTitleLabel;
}

// [0x1820d8..0x182104]
- (void)setCollapsedTitleLabel:(id)collapsedTitleLabel {
    self->_collapsedTitleLabel = collapsedTitleLabel;
    return;
}

// [0x182104..0x182110]
- (id)urgeGlass {
    return self->_urgeGlass;
}

// [0x182110..0x18213c]
- (void)setUrgeGlass:(id)urgeGlass {
    self->_urgeGlass = urgeGlass;
    return;
}

// [0x18213c..0x182148]
- (id)urgeButton {
    return self->_urgeButton;
}

// [0x182148..0x182174]
- (void)setUrgeButton:(id)urgeButton {
    self->_urgeButton = urgeButton;
    return;
}

// [0x182174..0x182180]
- (id)starGlass {
    return self->_starGlass;
}

// [0x182180..0x1821ac]
- (void)setStarGlass:(id)starGlass {
    self->_starGlass = starGlass;
    return;
}

// [0x1821ac..0x1821b8]
- (id)starButton {
    return self->_starButton;
}

// [0x1821b8..0x1821e4]
- (void)setStarButton:(id)starButton {
    self->_starButton = starButton;
    return;
}

// [0x1821e4..0x1821f0]
- (id)searchGlass {
    return self->_searchGlass;
}

// [0x1821f0..0x18221c]
- (void)setSearchGlass:(id)searchGlass {
    self->_searchGlass = searchGlass;
    return;
}

// [0x18221c..0x182228]
- (id)searchButton {
    return self->_searchButton;
}

// [0x182228..0x182254]
- (void)setSearchButton:(id)searchButton {
    self->_searchButton = searchButton;
    return;
}

// [0x182254..0x182260]
- (id)moreGlass {
    return self->_moreGlass;
}

// [0x182260..0x18228c]
- (void)setMoreGlass:(id)moreGlass {
    self->_moreGlass = moreGlass;
    return;
}

// [0x18228c..0x182298]
- (id)moreButton {
    return self->_moreButton;
}

// [0x182298..0x1822c4]
- (void)setMoreButton:(id)moreButton {
    self->_moreButton = moreButton;
    return;
}

// [0x1822c4..0x1822d0]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}


@end
