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
    r1 = [(id)arg0 ambientImageView];
    r2 = [(id)r1 setImage:v19];
    return r1;
}

// [0x1814c0..0x1814ec]
DYVal hook_or_fn_0x1814c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v19;
    r1 = [(id)arg0 ambientImageView];
    r2 = [(id)r1 setImage:v19];
    return r1;
}

// [0x182320..0x1823a8] // Refs: UIColor
DYVal hook_or_fn_0x182320(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x182368;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x182380;

label_0x182368: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];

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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x18153c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_detailStyle = 1;
    r4 = [(id)r1 setupUI];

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
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:v21 weight:v3];
    r2 = [[TKKSGlassCardView alloc] initWithCornerRadius:v21 tintAlpha:v3];
    self->_backGlass = r2;
    r3 = [self->_backGlass setInteractiveGlass:1];
    r4 = [UIButton buttonWithType:1];
    self->_backButton = r4;
    r5 = [UIImage systemImageNamed:@"chevron.left" withConfiguration:r1];
    r6 = [self->_backButton setImage:r5 forState:0];
    r7 = [self->_backButton addTarget:self action:@selector(tapBack) forControlEvents:64];
    r8 = [self->_backGlass contentView];
    r9 = [(id)r8 addSubview:self->_backButton];
    r10 = [self addSubview:self->_backGlass];
    r11 = [[UILabel alloc] init];
    self->_collapsedTitleLabel = r11;
    r12 = [UIFont systemFontOfSize:self->_backGlass weight:@selector(tapBack)];
    r13 = [self->_collapsedTitleLabel setFont:r12];
    r14 = [self->_collapsedTitleLabel setTextAlignment:1];
    r15 = [self->_collapsedTitleLabel setAlpha:0.0];
    r16 = [self addSubview:self->_collapsedTitleLabel];
    r17 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_collapsedTitleLabel tintAlpha:@selector(tapBack)];
    self->_urgeGlass = r17;
    r18 = [self->_urgeGlass setInteractiveGlass:1];
    r19 = [UIButton buttonWithType:1];
    self->_urgeButton = r19;
    r20 = [UIFont systemFontOfSize:1 weight:@selector(tapBack)];
    r21 = [self->_urgeButton titleLabel];
    r22 = [(id)r21 setFont:r20];
    r23 = [UIImageSymbolConfiguration configurationWithPointSize:v21 weight:@selector(tapBack)];
    r24 = [UIImage systemImageNamed:@"sparkles" withConfiguration:r23];
    r25 = [self->_urgeButton setImage:r24 forState:0];
    r26 = [self->_urgeButton setTitle:@" 求更新" forState:0];
    r27 = [self->_urgeButton addTarget:self action:@selector(tapUrge) forControlEvents:64];
    r28 = [self->_urgeGlass contentView];
    r29 = [(id)r28 addSubview:self->_urgeButton];
    r30 = [self->_urgeGlass setHidden:1];
    r31 = [self addSubview:self->_urgeGlass];
    r32 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_urgeGlass tintAlpha:@selector(tapUrge)];
    self->_starGlass = r32;
    r33 = [self->_starGlass setInteractiveGlass:1];
    r34 = [UIButton buttonWithType:1];
    self->_starButton = r34;
    r35 = [UIImage systemImageNamed:@"star.circle" withConfiguration:r1];
    r36 = [self->_starButton setImage:r35 forState:0];
    r37 = [self->_starButton addTarget:self action:@selector(tapStar) forControlEvents:64];
    r38 = [self->_starGlass contentView];
    r39 = [(id)r38 addSubview:self->_starButton];
    r40 = hook_or_fn_0x190cc4(@"fans.enabled", v30, self->_starButton, @selector(tapStar));
    r41 = [self->_starGlass setHidden:self->_starButton];
    r42 = [self addSubview:self->_starGlass];
    r43 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_starGlass tintAlpha:@selector(tapStar)];
    self->_searchGlass = r43;
    r44 = [self->_searchGlass setInteractiveGlass:1];
    r45 = [UIButton buttonWithType:1];
    self->_searchButton = r45;
    r46 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r1];
    r47 = [self->_searchButton setImage:r46 forState:0];
    r48 = [self->_searchButton addTarget:self action:@selector(tapSearch) forControlEvents:64];
    r49 = [self->_searchGlass contentView];
    r50 = [(id)r49 addSubview:self->_searchButton];
    r51 = [self addSubview:self->_searchGlass];
    r52 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_searchGlass tintAlpha:@selector(tapSearch)];
    self->_moreGlass = r52;
    r53 = [self->_moreGlass setInteractiveGlass:1];
    r54 = [UIButton buttonWithType:1];
    self->_moreButton = r54;
    r55 = [UIImage systemImageNamed:@"ellipsis" withConfiguration:r1];
    r56 = [self->_moreButton setImage:r55 forState:0];
    r57 = [self->_moreButton addTarget:self action:@selector(tapMore) forControlEvents:64];
    r58 = [self->_moreGlass contentView];
    r59 = [(id)r58 addSubview:self->_moreButton];
    r60 = [self addSubview:self->_moreGlass];
    r61 = [self applyInkColors];
    r62 = [TKKSConfig shared];
    r63 = [(id)r62 hiddenUserDetailElements];
    self->_hiddenElements = r63;
    r64 = [self updateControlVisibility];
    return;
}

// [0x181950..0x18197c]
- (void)setDetailStyle:(NSInteger)detailStyle {
    DYVal r1;
    self->_detailStyle = detailStyle;
    r1 = [self updateUrgeVisibility];
    [self setNeedsLayout];
    return;
}

// [0x18197c..0x1819a8]
- (void)setShowsUrgePill:(BOOL)showsUrgePill {
    DYVal r1;
    self->_showsUrgePill = showsUrgePill;
    r1 = [self updateUrgeVisibility];
    [self setNeedsLayout];
    return;
}

// [0x1819a8..0x1819d4]
- (void)setHiddenElements:(NSUInteger)hiddenElements {
    DYVal r1;
    self->_hiddenElements = hiddenElements;
    r1 = [self updateControlVisibility];
    [self setNeedsLayout];
    return;
}

// [0x1819d4..0x181a3c]
- (void)updateControlVisibility {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    r1 = [self->_backGlass setHidden:v2];
    r2 = hook_or_fn_0x190cc4(@"fans.enabled");
    r3 = [self->_starGlass setHidden:v2];
    r4 = [self->_searchGlass setHidden:v2];
    r5 = [self->_moreGlass setHidden:v2];
    [self updateUrgeVisibility];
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
    [v0->_urgeGlass setHidden:v2];
    return;
}

// [0x181a8c..0x181af8]
- (void)setCollapsedTitle:(id)collapsedTitle progress:(double)progress {
    DYVal r1, r2, r3, r4, r5;
    r1 = collapsedTitle.length;
    if (!r1) goto label_0x181adc;
    r2 = [self->_collapsedTitleLabel text];
    r3 = [(id)r2 isEqualToString:collapsedTitle];
    if ((r3 & 1)) goto label_0x181adc;
    r4 = [self->_collapsedTitleLabel setText:collapsedTitle];
    r5 = [self->_collapsedTitleLabel setAlpha:1];
    return;

label_0x181adc: ;
    return;
}

// [0x181af8..0x181b40]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal r1, r2;
    self->_lightBackdrop = lightBackdrop;
    r1 = [self overrideUserInterfaceStyle];
    if (r1 == ((lightBackdrop != 0) ? 1 : (1 + 1))) goto label_0x181b30;
    r2 = [self setOverrideUserInterfaceStyle:((lightBackdrop != 0) ? 1 : (1 + 1))];

label_0x181b30: ;
    [self applyInkColors];
    return;
}

// [0x181b40..0x181c14]
- (void)applyInkColors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v2;
    r1 = hook_or_fn_0x182320(self->_lightBackdrop);
    r2 = [self->_backGlass setTintAlpha:v2];
    r3 = [self->_urgeGlass setTintAlpha:v2];
    r4 = [self->_starGlass setTintAlpha:v2];
    r5 = [self->_searchGlass setTintAlpha:v2];
    r6 = [self->_moreGlass setTintAlpha:v2];
    r7 = [self->_backButton setTintColor:r1];
    r8 = [self->_starButton setTintColor:r1];
    r9 = [self->_searchButton setTintColor:r1];
    r10 = [self->_moreButton setTintColor:r1];
    r11 = [self->_urgeButton setTintColor:r1];
    r12 = [self->_urgeButton setTitleColor:r1 forState:0];
    r13 = [self->_collapsedTitleLabel setTextColor:r1];
    return;
}

// [0x181c14..0x181c7c]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self->_backGlass refreshGlassAppearance];
    r2 = [self->_urgeGlass refreshGlassAppearance];
    r3 = [self->_starGlass refreshGlassAppearance];
    r4 = [self->_searchGlass refreshGlassAppearance];
    r5 = [self->_moreGlass refreshGlassAppearance];
    r6 = [self applyInkColors];
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 hiddenUserDetailElements];
    r9 = [self setHiddenElements:r8];
    return;
}

// [0x181c7c..0x181eb8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    double d1 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];
    r4 = [self->_backGlass isHidden];
    r5 = [self->_moreGlass isHidden];
    r6 = [self->_searchGlass isHidden];
    r7 = [self->_starGlass isHidden];
    r8 = [self->_urgeGlass isHidden];
    if ((r4 & 1)) goto label_0x181d44;
    r9 = [self->_backGlass setFrame:CGRectMake(14, 0.5, d2, d3)];
    r10 = [self->_backButton setFrame:CGRectMake(0.0, 0.0, d2, d3)];

label_0x181d44: ;
    if (!(r5 & 1)) goto label_0x181e48;
    if (!(r6 & 1)) goto label_0x181e7c;

label_0x181d54: ;
    if ((r7 & 1)) goto label_0x181d8c;
    r11 = [self->_starGlass setFrame:CGRectMake((d11 + -36), d1, d2, d3)];
    r12 = [self->_starButton setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r13 = [self->_starGlass frame];
    r14 = DY_SDK_CALL(CGRectGetMinX, r13);

label_0x181d8c: ;
    if ((r8 & 1)) goto label_0x181de8;
    r15 = [self->_urgeGlass setFrame:CGRectMake((d11 + -78), ((d8 + -32) * 0.5), 0.5, d3)];
    r16 = [self->_urgeButton setFrame:CGRectMake(0.0, 0.0, 0.5, d3)];
    r17 = [self->_urgeGlass frame];
    r18 = DY_SDK_CALL(CGRectGetMinX, r17);

label_0x181de8: ;
    if ((r4 & 1)) goto label_0x181e00;
    r19 = [self->_backGlass frame];
    r20 = DY_SDK_CALL(CGRectGetMaxX, r19);

label_0x181e00: ;
    r21 = [self->_collapsedTitleLabel setFrame:CGRectMake(((d9 - -2) * 0.5), 0.0, -2, d3)];
    return;
    r22 = [self->_moreGlass setFrame:CGRectMake((d11 + -36), 0.0, -2, d3)];
    r23 = [self->_moreButton setFrame:CGRectMake(0.0, 0.0, -2, d3)];
    r24 = [self->_moreGlass frame];
    r25 = DY_SDK_CALL(CGRectGetMinX, r24);
    if ((r6 & 1)) goto label_0x181d54;
    r26 = [self->_searchGlass setFrame:CGRectMake(((0.0 + -8) + -36), -8, -2, d3)];
    r27 = [self->_searchButton setFrame:CGRectMake(0.0, 0.0, -2, d3)];
    r28 = [self->_searchGlass frame];
    r29 = DY_SDK_CALL(CGRectGetMinX, r28);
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
    r1 = [super hitTest:hitTest withEvent:withEvent];
    return ((r1 == self) ? 0 : r1);
}

// [0x181ef8..0x181f24]
- (void)tapBack {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailNavBarDidTapBack];
    return;
}

// [0x181f24..0x181f50]
- (void)tapUrge {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailNavBarDidTapUrge];
    return;
}

// [0x181f50..0x181fb4]
- (void)tapStar {
    DYVal r1, r2, r3, r4;
    r1 = [self delegate];
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(userDetailNavBarDidTapStar));
    if (!(r2 & 1)) goto label_0x181fac;
    r3 = [self delegate];
    r4 = [(id)r3 userDetailNavBarDidTapStar];
    return;

label_0x181fac: ;
    return;
}

// [0x181fb4..0x181fe0]
- (void)tapSearch {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailNavBarDidTapSearch];
    return;
}

// [0x181fe0..0x18200c]
- (void)tapMore {
    DYVal r1, r2;
    r1 = [self delegate];
    r2 = [(id)r1 userDetailNavBarDidTapMore];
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

// [0x1822d0..0x182320]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
