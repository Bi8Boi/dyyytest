// ============================================================================
//  TKKSProfileTabPillBar.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileTabPillBar : UIView
//  Layout    : Binary Class @ 0x8825c8 | Instance Size: 80 bytes
//  Members   : 10 ivars, 10 properties, 29 methods, 4 helper/hook funcs
//  Class Refs: NSArray, NSCharacterSet, NSDictionary, NSLayoutConstraint, NSMutableArray, NSString, TKKSConfig, TKKSGlassCardView (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x16f160..0x16f1e0] // Refs: TKKSConfig
DYVal hook_or_fn_0x16f160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x28) avatarImageView];
    r2 = [(id)r1 image];
    if (!r2) goto label_0x16f1d4;
    if (r2 == arg0[0x20]) goto label_0x16f1d4;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 saveNamedImage:r2 forKey:@"profile_self_avatar"];

label_0x16f1d4: ;
    return r2;
}

// [0x16f1e0..0x16f280] // Refs: NSDictionary
DYVal hook_or_fn_0x16f1e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 rangeValue];
    r2 = [arg0[0x20] length];
    if ((r1 + arg1) hi r2) goto label_0x16f268;
    r3 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r4 = [(r1 + arg1) addAttributes:r3 range:r1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x16f27c;
    return arg2;

label_0x16f27c: ;

label_0x16f268: ;
    return (DYVal)DYVal();
}

// [0x16f280..0x16f2d0]
DYVal hook_or_fn_0x16f280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) delegate];
    r2 = [(id)r1 profileHeaderDidTapMentionURL:arg1 releasedAt:arg3];
    return *(arg0 + 0x20);
}

// [0x17089c..0x170960]
DYVal hook_or_fn_0x17089c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (arg0[0x38] != 1) goto label_0x1708c8;
    goto label_0x170928;

label_0x1708c8: ;
    if (((arg0[0x28] >> 63) & 1)) goto label_0x170928;
    r1 = [arg0[0x20]->_pillCards count];
    if (arg0[0x28] >= r1) goto label_0x170928;
    if (arg0[0x28] == arg0[0x20]) goto label_0x170900;
    r2 = [arg0[0x20] stylePillAtIndex:arg0[0x28] active:0];

label_0x170900: ;
    if (((arg0[0x30] >> 63) & 1)) goto label_0x170958;
    r3 = [arg0[0x20]->_pillCards count];
    if (arg0[0x30] >= r3) goto label_0x170958;
    return [arg0[0x20] stylePillAtIndex:arg0[0x30] active:1];

label_0x170928: ;
    r4 = [arg0[0x20]->_pillCards count];
    if (0 >= r4) goto label_0x170958;
    r5 = [arg0[0x20] stylePillAtIndex:0 active:(0 == arg0[0x30])];
    goto label_0x17092c;

label_0x170958: ;
    return v0;

label_0x17092c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSProfileTabPillBar

@implementation TKKSProfileTabPillBar

// [0x16f2d0..0x16f3a8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x16f39c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [NSMutableArray array];
    r1->_pillCards = r4;
    r5 = [NSMutableArray array];
    r1->_pillButtons = r5;
    r1->_styledSelectedIndex = -1;
    r6 = [[UIScrollView alloc] init];
    r1->_scrollView = r6;
    r7 = [r1->_scrollView setShowsHorizontalScrollIndicator:0];
    r8 = [r1->_scrollView setShowsVerticalScrollIndicator:0];
    r9 = [r1->_scrollView setAlwaysBounceHorizontal:1];
    r10 = [UIColor clearColor];
    r11 = [r1->_scrollView setBackgroundColor:r10];
    r12 = [(id)r1 addSubview:r1->_scrollView];

label_0x16f39c: ;
    return r1;
}

// [0x16f3a8..0x16f8f0]
- (void)updateWithTitles:(id)titles selectedIndex:(NSInteger)selectedIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x90, local_0xd0, local_0xf0;
    DYVal stack_chk_guard, v8;
    r1 = titles.count;
    if (!r1) goto label_0x16f8d4;
    r2 = [TKKSConfig configurableProfileTabTitles];
    r3 = titles.count;
    r4 = [NSMutableArray arrayWithCapacity:r3];
    r5 = titles.count;
    if (0 >= r5) goto label_0x16f4f8;
    r6 = [titles objectAtIndexedSubscript:0];
    r7 = [NSString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, 0, selectedIndex);
    if (!(r8 & 1)) goto label_0x16f480;
    r9 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r10 = [(id)r6 stringByTrimmingCharactersInSet:r9];
    r11 = [(id)r10 length];
    if (r11) goto label_0x16f4e4;
    r12 = [(id)r2 count];
    if (0 >= r12) goto label_0x16f4b0;
    r13 = [(id)r2 objectAtIndexedSubscript:0];
    goto label_0x16f4d0;

label_0x16f4b0: ;
    r14 = [(id)r13 lastObject];
    r15 = [(id)r4 addObject:((r14 == 0) ? @"作品" : r14)];
    goto label_0x16f424;
    r16 = [self->_titles isEqualToArray:r4];
    if (!(r16 & 1)) goto label_0x16f54c;
    r17 = [self->_pillCards count];
    r18 = [(id)r4 count];
    if (r17 != r18) goto label_0x16f54c;
    r19 = [self setSelectedIndex:selectedIndex animated:0];
    goto label_0x16f8c4;
    r20 = [(id)r4 copy];
    self->_titles = r20;
    r21 = [(id)r4 count];
    self->_selectedIndex = ((selectedIndex < (r21 - 1)) ? selectedIndex : (r21 - 1));
    r22 = [self->_pillCards countByEnumeratingWithState:&local_0x90 objects:&local_0xf0 count:16];
    if (!r22) goto label_0x16f5e4;

label_0x16f5b0: ;
    if ((*v8) == (*0)) goto label_0x16f5c0;
    r23 = DY_SDK_CALL(objc_enumerationMutation, self->_pillCards);

label_0x16f5c0: ;
    r24 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r22) goto label_0x16f5b4;
    r25 = [self->_pillCards countByEnumeratingWithState:&local_0x90 objects:&local_0xf0 count:16];
    if (r25) goto label_0x16f5b0;
    r26 = [self->_pillCards removeAllObjects];
    r27 = [self->_pillButtons removeAllObjects];
    r28 = [(id)r4 count];
    if (0 >= r28) goto label_0x16f8a4;
    r29 = [[TKKSGlassCardView alloc] initWithCornerRadius:&local_0x90 tintAlpha:&local_0xf0];
    r30 = [(id)r29 setInteractiveGlass:1];
    r31 = [self->_scrollView addSubview:r29];
    r32 = [self->_pillCards addObject:r29];
    r33 = [UIButton buttonWithType:0];
    r34 = [(id)r33 setTranslatesAutoresizingMaskIntoConstraints:0];
    r35 = [(id)r33 setTag:0];
    r36 = [(id)r4 objectAtIndexedSubscript:0];
    r37 = [(id)r33 setTitle:r36 forState:0];
    r38 = [(id)r33 addTarget:self action:@selector(onTapPill:) forControlEvents:64];
    r39 = [(id)r29 contentView];
    r40 = [(id)r39 addSubview:r33];
    r41 = [(id)r33 topAnchor];
    r42 = [(id)r29 contentView];
    r43 = [(id)r42 topAnchor];
    r44 = [(id)r41 constraintEqualToAnchor:r43];
    r45 = [(id)r33 bottomAnchor];
    r46 = [(id)r29 contentView];
    r47 = [(id)r46 bottomAnchor];
    r48 = [(id)r45 constraintEqualToAnchor:r47];
    r49 = [(id)r33 leadingAnchor];
    r50 = [(id)r29 contentView];
    r51 = [(id)r50 leadingAnchor];
    r52 = [(id)r49 constraintEqualToAnchor:r51];
    r53 = [(id)r33 trailingAnchor];
    r54 = [(id)r29 contentView];
    r55 = [(id)r54 trailingAnchor];
    r56 = [(id)r53 constraintEqualToAnchor:r55];
    r57 = [NSArray arrayWithObjects:&local_0xd0 count:4];
    r58 = [NSLayoutConstraint activateConstraints:r57];
    r59 = [self->_pillButtons addObject:r33];
    goto label_0x16f624;

label_0x16f8a4: ;
    self->_styledSelectedIndex = -1;
    r60 = [self applySelectionStylingForceAll:1 animated:0];
    r61 = [self setNeedsLayout];

label_0x16f8c4: ;
    goto label_0x16f8d8;

label_0x16f8d4: ;
    if ((*stack_chk_guard) != v8) goto label_0x16f8ec;
    return;

label_0x16f8ec: ;

label_0x16f424: ;
label_0x16f480: ;
label_0x16f4d0: ;
label_0x16f4e4: ;
label_0x16f4f8: ;
label_0x16f54c: ;
label_0x16f5b4: ;
label_0x16f5e4: ;
label_0x16f624: ;
label_0x16f8d8: ;
    return;
}

// [0x16f8f0..0x16f9e4]
- (void)setSelectedIndex:(NSInteger)selectedIndex animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v8;
    r1 = [self->_pillCards count];
    if (!r1) goto label_0x16f9d0;
    r2 = [self->_pillCards count];
    if (selectedIndex != self->_selectedIndex) goto label_0x16f95c;
    if (self->_styledSelectedIndex == selectedIndex) goto label_0x16f9dc;

label_0x16f95c: ;
    self[v8] = selectedIndex;
    r3 = [self applySelectionStylingForceAll:0 animated:animated];
    r4 = [self->_pillCards count];
    if (selectedIndex >= r4) goto label_0x16f9dc;
    r5 = [self->_pillCards objectAtIndexedSubscript:selectedIndex];
    r6 = [(id)r5 frame];
    r7 = DY_SDK_CALL(CGRectInset, r6, selectedIndex, animated);
    r8 = DY_SDK_CALL(CGRectIsEmpty, r5, selectedIndex, animated);
    if ((r8 & 1)) goto label_0x16f9dc;
    [self->_scrollView scrollRectToVisible:animated animated:animated];
    return;

label_0x16f9d0: ;
    self->_selectedIndex = r5;

label_0x16f9dc: ;
    return;
}

// [0x16f9e4..0x170290]
- (void)stylePillAtIndex:(NSUInteger)stylePillAtIndex active:(BOOL)active {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = [self->_pillCards count];
    if (stylePillAtIndex >= r1) goto label_0x16fae8;
    r2 = [self->_pillCards objectAtIndexedSubscript:stylePillAtIndex];
    r3 = [self->_pillButtons objectAtIndexedSubscript:stylePillAtIndex];
    r4 = hook_or_fn_0x13ebe0(((self->_usesVisitorPalette != 0) ? 6 : 4), v30, stylePillAtIndex, active);
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 textColorForZone:((self->_usesVisitorPalette != 0) ? 6 : 4)];
    if (!r6) goto label_0x16fafc;
    r7 = hook_or_fn_0x13f7c0(r6, 0, ((self->_usesVisitorPalette != 0) ? 6 : 4), active);
    goto label_0x16fb00;

label_0x16fae8: ;
    return;

label_0x16fafc: ;

label_0x16fb00: ;
    if (self->_lightBackdrop != 1) goto label_0x16fc40;
    r8 = [(id)r2 setReadabilityFillColor:0];
    r9 = [(id)r2 setReadabilityBorderColor:0];
    if (!active) goto label_0x16fd94;
    if (!0) goto label_0x16ff68;
    r10 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r11 = [(id)r2 setGlassTintColor:r10];
    r12 = [(id)r2 setTintAlpha:r10];
    r13 = [UIColor colorWithRed:r10 green:v3 blue:v4 alpha:v5];
    r14 = [(id)r2 setReadabilityFillColor:r13];
    r15 = [UIColor colorWithWhite:r13 alpha:v3];
    r16 = [(id)r2 setReadabilityBorderColor:r15];
    r17 = [(id)r2 layer];
    r18 = [(id)r17 setShadowOpacity:r15];
    r19 = [(id)r6 colorWithAlphaComponent:r15];
    r20 = [(id)r3 setTitleColor:r19 forState:0];
    r21 = [(id)r3 titleLabel];
    r22 = [(id)r21 setFont:r4];
    r23 = [(id)r3 titleLabel];
    r24 = hook_or_fn_0x16f074(r23, r4, 0);
    goto label_0x170140;

label_0x16fc40: ;
    r25 = [(id)r2 layer];
    r26 = [(id)r25 setShadowOpacity:v2];
    if (!active) goto label_0x16fe90;
    r27 = [UIColor colorWithWhite:v2 alpha:v3];
    r28 = [(id)r2 setGlassTintColor:r27];
    r29 = [(id)r2 setTintAlpha:r27];
    r30 = [UIColor colorWithWhite:r27 alpha:v3];
    r31 = [(id)r2 setReadabilityFillColor:r30];
    r32 = [UIColor colorWithWhite:r30 alpha:v3];
    r33 = [(id)r2 setReadabilityBorderColor:r32];
    r34 = [UIColor whiteColor];
    r35 = hook_or_fn_0x13eb58(r34, ((self->_usesVisitorPalette != 0) ? 6 : 4), r32);
    r36 = [(id)r3 setTitleColor:r35 forState:0];
    r37 = [(id)r3 titleLabel];
    r38 = [(id)r37 setFont:r4];
    r39 = [(id)r3 titleLabel];
    r40 = hook_or_fn_0x16f074(r39, ((self->_usesVisitorPalette != 0) ? 6 : 4), r4, 0);
    goto label_0x16ff60;

label_0x16fd94: ;
    r41 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r42 = [(id)r2 setGlassTintColor:r41];
    r43 = [(id)r2 setTintAlpha:r41];
    r44 = [(id)r2 layer];
    r45 = [(id)r44 setShadowOpacity:r41];
    r46 = [UIColor colorWithRed:r41 green:v3 blue:v4 alpha:v5];
    r47 = hook_or_fn_0x13eb58(r46, ((self->_usesVisitorPalette != 0) ? 6 : 4), r41);
    r48 = [(id)r3 setTitleColor:r47 forState:0];
    r49 = [(id)r3 titleLabel];
    r50 = [(id)r49 setFont:r4];
    r51 = [(id)r3 titleLabel];
    r52 = [(id)r51 layer];
    r53 = [(id)r52 setShadowOpacity:r4];
    goto label_0x170138;
    r54 = [(id)r2 setGlassTintColor:0];
    r55 = [(id)r2 setTintAlpha:0];
    r56 = [(id)r2 setReadabilityFillColor:0];
    r57 = [(id)r2 setReadabilityBorderColor:0];
    r58 = [((self->_backdropLuminance >= 0.35) ? 8 : 0)[0xbb0] colorWithWhite:0 alpha:0];
    r59 = hook_or_fn_0x13eb58(r58, ((self->_usesVisitorPalette != 0) ? 6 : 4), 0, 0);
    r60 = [(id)r3 setTitleColor:r59 forState:0];
    r61 = [(id)r3 titleLabel];
    r62 = [(id)r61 setFont:r4];
    r63 = [(id)r3 titleLabel];
    r64 = hook_or_fn_0x16f074(r63, ((self->_usesVisitorPalette != 0) ? 6 : 4), r4, 0);

label_0x16ff60: ;
    goto label_0x170140;

label_0x16ff68: ;
    r65 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r66 = [(id)r2 setGlassTintColor:r65];
    r67 = [(id)r2 setTintAlpha:r65];
    r68 = [((self->_backdropLuminance >= 0.35) ? 8 : 0)[0xbb0] colorWithWhite:r65 alpha:v3];
    r69 = [(id)r2 setReadabilityFillColor:r68];
    r70 = [((self->_backdropLuminance >= 0.35) ? 8 : 0)[0xbb0] colorWithWhite:r68 alpha:v3];
    r71 = [(id)r2 setReadabilityBorderColor:r70];
    r72 = [((self->_backdropLuminance >= 0.35) ? 8 : 0)[0xbb0] colorWithRed:r70 green:v3 blue:v4 alpha:v5];
    r73 = [(id)r72 CGColor];
    r74 = [(id)r2 layer];
    r75 = [(id)r74 setShadowColor:r73];
    r76 = [(id)r2 layer];
    r77 = [(id)r76 setShadowOpacity:r73];
    r78 = [(id)r2 layer];
    r79 = [(id)r78 setShadowRadius:r73];
    r80 = [(id)r2 layer];
    r81 = [(id)r80 setShadowOffset:r73];
    r82 = [((self->_backdropLuminance >= 0.35) ? 8 : 0)[0xbb0] colorWithRed:r73 green:v3 blue:v4 alpha:v5];
    r83 = hook_or_fn_0x13eb58(r82, ((self->_usesVisitorPalette != 0) ? 6 : 4), r73);
    r84 = [(id)r3 setTitleColor:r83 forState:0];
    r85 = [(id)r3 titleLabel];
    r86 = [(id)r85 setFont:r4];
    r87 = [(id)r3 titleLabel];
    r88 = [(id)r87 layer];
    r89 = [(id)r88 setShadowOpacity:r4];

label_0x170138: ;
    if (self->_usesVisitorPalette != 1) goto label_0x170268;
    if (self->_lightBackdrop != 1) goto label_0x170184;
    if (!active) goto label_0x1701c4;
    r90 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x1701ec;

label_0x170184: ;
    if (!active) goto label_0x1701f8;
    r91 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x170228;

label_0x1701c4: ;
    r92 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r93 = [(id)r2 setReadabilityFillColor:r92];
    goto label_0x170264;

label_0x1701f8: ;
    r94 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r95 = [(id)r2 setReadabilityFillColor:r94];
    r96 = [UIColor whiteColor];
    r97 = hook_or_fn_0x13eb58(r96, ((self->_usesVisitorPalette != 0) ? 6 : 4), r94);
    r98 = [(id)r3 setTitleColor:r97 forState:0];
    r99 = [(id)r2 refreshGlassAppearance];
    return;

label_0x16fe90: ;
label_0x170140: ;
label_0x1701ec: ;
label_0x170228: ;
label_0x170264: ;
label_0x170268: ;
    return;
}

// [0x170290..0x1702e4]
- (void)setBackdropLuminance:(double)backdropLuminance {
    DYVal v0;
    self->_backdropLuminance = backdropLuminance;
    if (((backdropLuminance < 0.35) & 1)) goto label_0x1702d0;
    if (!(self->_lightBackdrop & 1)) goto label_0x1702d4;

label_0x1702d0: ;
    return;

label_0x1702d4: ;
    [(id)v0 applySelectionStylingForceAll:1 animated:0];
    return;
}

// [0x1702e4..0x170330]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal v0;
    self->_lightBackdrop = lightBackdrop;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x170320;
    if (self->_styledSelectedIndex != self->_selectedIndex) goto label_0x170320;
    return;

label_0x170320: ;
    [(id)v0 applySelectionStylingForceAll:1 animated:0];
    return;
}

// [0x170330..0x170474]
- (void)applySelectionStylingForceAll:(BOOL)applySelectionStylingForceAll animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8, local_0x90;
    DYVal v30, v5, v6, v7;
    self->_styledSelectedIndex = self->_selectedIndex;
    if ((applySelectionStylingForceAll & 1)) goto label_0x170464;
    if (!animated) goto label_0x170464;
    if (self->_styledSelectedIndex == self->_selectedIndex) goto label_0x170464;
    if (((self->_selectedIndex >> 63) & 1)) goto label_0x170464;
    r1 = [self->_pillCards count];
    if (self->_selectedIndex >= r1) goto label_0x170464;
    r2 = [UIView animateWithDuration:applySelectionStylingForceAll delay:&local_0x90 options:0 animations:v5 completion:v6];
    r3 = [self->_pillCards objectAtIndexedSubscript:self->_selectedIndex];
    r4 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, v30, self->_selectedIndex, &local_0x90);
    r5 = [(id)r3 setTransform:&local_0x30];
    r6 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x170468;
    (&local_0x90[0x10])(&local_0x90, v30, 2, &local_0x8);
    return;
    return;

label_0x170464: ;
label_0x170468: ;
    return;
}

// [0x170474..0x1704fc]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self->_pillCards countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x1704d8;

label_0x1704ac: ;
    if ((*v8) == (*0)) goto label_0x1704bc;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self->_pillCards);
    r3 = [(*v8)[0] refreshGlassAppearance];
    if ((0 + 1) < r1) goto label_0x1704b0;
    r4 = [self->_pillCards countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x1704ac;
    r5 = [self applySelectionStylingForceAll:1 animated:0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x1704f8;
    return;

label_0x1704f8: ;

label_0x1704b0: ;
label_0x1704bc: ;
label_0x1704d8: ;
    return;
}

// [0x1704fc..0x1706cc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18, local_0x20;
    DYVal stack_chk_guard, v2, v3;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self->_scrollView setFrame:CGRectMake(d0, d1, d2, d3)];
    r4 = [self bounds];

label_0x170588: ;
    r5 = [self->_pillCards count];
    if (0 >= r5) goto label_0x170690;
    r6 = [self->_titles count];
    if (0 >= r6) goto label_0x1705c4;
    r7 = [self->_titles objectAtIndexedSubscript:0];
    goto label_0x1705c8;

label_0x1705c4: ;

label_0x1705c8: ;
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r8);
    r10 = [UIFont systemFontOfSize:v2 weight:v3];
    r11 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x18 count:1];
    r12 = [((0 != r6) ? 0 : @"") sizeWithAttributes:r11];
    r13 = [self->_pillCards objectAtIndexedSubscript:0];
    r14 = [(id)r13 setFrame:CGRectMake((13.5 + d12), 56, d2, 34)];
    goto label_0x170588;
    r15 = [self bounds];
    r16 = [self bounds];
    r17 = [self->_scrollView setContentSize:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1706c8;
    return;

label_0x1706c8: ;

label_0x170690: ;
    return;
}

// [0x1706cc..0x170718]
- (void)onTapPill:(id)onTapPill {
    DYVal r1, r2, r3, r4, r5;
    r1 = [onTapPill tag];
    r2 = [self setSelectedIndex:r1 animated:1];
    r3 = [self delegate];
    r4 = [onTapPill tag];
    r5 = [(id)r3 profileTabPillBarDidSelectIndex:r4];
    return;
}

// [0x170718..0x170734]
- (id)delegate {
    return self->_delegate;
}

// [0x170734..0x170744]
- (void)setDelegate:(id)delegate {
    self->_delegate = delegate;
    return;
}

// [0x170744..0x170750]
- (NSInteger)selectedIndex {
    return self->_selectedIndex;
}

// [0x170750..0x17075c]
- (void)setSelectedIndex:(NSInteger)selectedIndex {
    self->_selectedIndex = selectedIndex;
    return;
}

// [0x17075c..0x170768]
- (BOOL)usesVisitorPalette {
    return self->_usesVisitorPalette;
}

// [0x170768..0x170774]
- (void)setUsesVisitorPalette:(BOOL)usesVisitorPalette {
    self->_usesVisitorPalette = usesVisitorPalette;
    return;
}

// [0x170774..0x170780]
- (double)backdropLuminance {
    return self->_backdropLuminance;
}

// [0x170780..0x17078c]
- (id)scrollView {
    return self->_scrollView;
}

// [0x17078c..0x1707b8]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x1707b8..0x1707c4]
- (id)pillCards {
    return self->_pillCards;
}

// [0x1707c4..0x1707f0]
- (void)setPillCards:(id)pillCards {
    self->_pillCards = pillCards;
    return;
}

// [0x1707f0..0x1707fc]
- (id)pillButtons {
    return self->_pillButtons;
}

// [0x1707fc..0x170828]
- (void)setPillButtons:(id)pillButtons {
    self->_pillButtons = pillButtons;
    return;
}

// [0x170828..0x170834]
- (id)titles {
    return self->_titles;
}

// [0x170834..0x170840]
- (void)setTitles:(id)titles {
    self->_titles = titles;
    return;
}

// [0x170840..0x17084c]
- (NSInteger)styledSelectedIndex {
    return self->_styledSelectedIndex;
}

// [0x17084c..0x170858]
- (void)setStyledSelectedIndex:(NSInteger)styledSelectedIndex {
    self->_styledSelectedIndex = styledSelectedIndex;
    return;
}

// [0x170858..0x170864]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x170864..0x17089c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
