// ============================================================================
//  TKKSDailySkylightCardView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSDailySkylightCardView : UIView <UICollectionViewDataSource, UICollectionViewDelegate>
//  Layout    : Binary Class @ 0x882910 | Instance Size: 152 bytes
//  Members   : 19 ivars, 23 properties, 53 methods, 0 helper/hook funcs
//  Pref Keys : tkks.dailyCard.collapsed.v1
//  Class Refs: CABasicAnimation, CAMediaTimingFunction, NSMutableString, NSString, NSUserDefaults, TKKSConfig, TKKSDailyAvatarCell, TKKSGlassCardView (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSDailySkylightCardView

@implementation TKKSDailySkylightCardView

// [0x134cc8..0x134d58] // Keys: tkks.dailyCard.collapsed.v1
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    DYVal v1;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x134d4c;
    r1->_items = NSArray0__struct;
    r1->_nativeContentHeight = 0x405c000000000000;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"tkks.dailyCard.collapsed.v1"];
    r1->_collapsed = r3;
    r4 = [(id)r1 setupUI];

label_0x134d4c: ;
    return r1;
}

// [0x134d58..0x135280]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal v3, v5;
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [[TKKSGlassCardView alloc] initWithCornerRadius:r1 tintAlpha:v3];
    self->_glassCard = r3;
    r4 = [self->_glassCard setCardMaterialKey:@"card_daily"];
    r5 = [self addSubview:self->_glassCard];
    r6 = [[UIControl alloc] init];
    self->_headerHitArea = r6;
    r7 = [self->_headerHitArea addTarget:self action:@selector(handleHeaderTap) forControlEvents:64];
    r8 = [self->_glassCard contentView];
    r9 = [(id)r8 addSubview:self->_headerHitArea];
    r10 = [[UIView alloc] init];
    self->_liveDot = r10;
    r11 = [UIColor colorWithRed:self->_headerHitArea green:@selector(handleHeaderTap) blue:64 alpha:v5];
    r12 = [self->_liveDot setBackgroundColor:r11];
    r13 = [self->_liveDot layer];
    r14 = [(id)r13 setCornerRadius:3.5];
    r15 = [self->_liveDot setUserInteractionEnabled:0];
    r16 = [self->_headerHitArea addSubview:self->_liveDot];
    r17 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r18 = [(id)r17 setFromValue:@(1.0)];
    r19 = [(id)r17 setToValue:@(0.32)];
    r20 = [(id)r17 setDuration:@(0.32)];
    r21 = [(id)r17 setAutoreverses:1];
    r22 = [(id)r17 setRepeatCount:1];
    r23 = [self->_liveDot layer];
    r24 = [(id)r23 addAnimation:r17 forKey:@"tkksLiveDotPulse"];
    r25 = [[UILabel alloc] init];
    self->_titleLabel = r25;
    r26 = [self->_titleLabel setText:((self->_collapsed != 0) ? @"好友日常 · 轻点展开" : @"好友日常")];
    r27 = [UIFont systemFontOfSize:((self->_collapsed != 0) ? @"好友日常 · 轻点展开" : @"好友日常") weight:@"tkksLiveDotPulse"];
    r28 = [self->_titleLabel setFont:r27];
    r29 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r30 = [self->_titleLabel setTextColor:r29];
    r31 = [self->_titleLabel setUserInteractionEnabled:0];
    r32 = [self->_headerHitArea addSubview:self->_titleLabel];
    r33 = [[UILabel alloc] init];
    self->_countPill = r33;
    r34 = [self->_countPill setText:@"同步中"];
    r35 = [UIFont systemFontOfSize:@"同步中" weight:@"tkksLiveDotPulse"];
    r36 = [self->_countPill setFont:r35];
    r37 = [UIColor colorWithRed:r35 green:@"tkksLiveDotPulse" blue:64 alpha:v5];
    r38 = [self->_countPill setTextColor:r37];
    r39 = [UIColor colorWithRed:r37 green:@"tkksLiveDotPulse" blue:64 alpha:v5];
    r40 = [(id)r39 colorWithAlphaComponent:r37];
    r41 = [self->_countPill setBackgroundColor:r40];
    r42 = [self->_countPill setTextAlignment:1];
    r43 = [self->_countPill layer];
    r44 = [(id)r43 setCornerRadius:9];
    r45 = [self->_countPill setClipsToBounds:1];
    r46 = [self->_countPill setUserInteractionEnabled:0];
    r47 = [self->_headerHitArea addSubview:self->_countPill];
    r48 = [UIImageSymbolConfiguration configurationWithPointSize:self->_countPill weight:@"tkksLiveDotPulse"];
    r49 = [UIButton buttonWithType:1];
    self->_refreshBtn = r49;
    r50 = [self->_refreshBtn layer];
    r51 = [(id)r50 setCornerRadius:12];
    r52 = [UIImage systemImageNamed:@"arrow.clockwise" withConfiguration:r48];
    r53 = [self->_refreshBtn setImage:r52 forState:0];
    r54 = [self->_refreshBtn addTarget:self action:@selector(handleRefreshTap) forControlEvents:64];
    r55 = [self->_glassCard contentView];
    r56 = [(id)r55 addSubview:self->_refreshBtn];
    r57 = [UIButton buttonWithType:1];
    self->_collapseBtn = r57;
    r58 = [self->_collapseBtn layer];
    r59 = [(id)r58 setCornerRadius:12];
    r60 = [self->_collapseBtn addTarget:self action:@selector(handleCollapseTap) forControlEvents:64];
    r61 = [self->_glassCard contentView];
    r62 = [(id)r61 addSubview:self->_collapseBtn];
    r63 = [[UIView alloc] init];
    self->_nativeHostView = r63;
    r64 = [UIColor clearColor];
    r65 = [self->_nativeHostView setBackgroundColor:r64];
    r66 = [self->_nativeHostView setClipsToBounds:1];
    r67 = [self->_nativeHostView layer];
    r68 = [(id)r67 setCornerRadius:16];
    r69 = [self->_glassCard contentView];
    r70 = [(id)r69 addSubview:self->_nativeHostView];
    r71 = [[UICollectionViewFlowLayout alloc] init];
    r72 = [(id)r71 setScrollDirection:1];
    r73 = [(id)r71 setItemSize:1];
    r74 = [(id)r71 setMinimumLineSpacing:1];
    r75 = [[UICollectionView alloc] initWithFrame:r71 collectionViewLayout:@selector(handleCollapseTap)];
    self->_fallbackCollectionView = r75;
    r76 = [UIColor clearColor];
    r77 = [self->_fallbackCollectionView setBackgroundColor:r76];
    r78 = [self->_fallbackCollectionView setShowsHorizontalScrollIndicator:0];
    r79 = [self->_fallbackCollectionView setContentInset:0];
    r80 = [self->_fallbackCollectionView setDataSource:self];
    r81 = [self->_fallbackCollectionView setDelegate:self];
    r82 = [TKKSDailyAvatarCell class];
    r83 = [self->_fallbackCollectionView registerClass:r82 forCellWithReuseIdentifier:@"DailyCell"];
    r84 = [self->_glassCard contentView];
    r85 = [(id)r84 addSubview:self->_fallbackCollectionView];
    r86 = [self applyAppearance];
    return;
}

// [0x135280..0x1352ec]
- (double)preferredHeight {
    DYVal v0;
    if (!(self->_collapsed & 1)) goto label_0x13529c;
    return 38;

label_0x13529c: ;
    return ((v0->_nativeContentHeight + 36) + 6);
}

// [0x1352ec..0x135308]
- (void)handleHeaderTap {
    if (self->_collapsed != 1) goto label_0x135304;
    [self handleCollapseTap];
    return;

label_0x135304: ;
    return;
}

// [0x135308..0x1353b4] // Keys: tkks.dailyCard.collapsed.v1
- (void)handleCollapseTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v1;
    self->_collapsed = self->_collapsed;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setBool:self->_collapsed forKey:@"tkks.dailyCard.collapsed.v1"];
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r4 = [(id)r3 impactOccurred];
    r5 = [self applyAppearance];
    r6 = [self setNeedsLayout];
    r7 = [self onLayoutHeightChanged];
    if (!r7) goto label_0x1353ac;
    r8 = [self onLayoutHeightChanged];
    (r8[0x10])(r8, _cmd, 0, @"tkks.dailyCard.collapsed.v1");
    return;
    return;

label_0x1353ac: ;
    return;
}

// [0x1353b4..0x1354bc]
- (void)handleRefreshTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r4 = [(id)r3 setFromValue:@(9007199261256542)];
    r5 = [(id)r3 setToValue:@(6.283185307179586)];
    r6 = [(id)r3 setDuration:@(6.283185307179586)];
    r7 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r8 = [(id)r3 setTimingFunction:r7];
    r9 = [self->_refreshBtn imageView];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 addAnimation:r3 forKey:@"tkksSpinRefresh"];
    r12 = [self onRefreshRequested];
    if (!r12) goto label_0x1354b0;
    r13 = [self onRefreshRequested];
    (r13[0x10])(r13, _cmd, r3, @"tkksSpinRefresh");
    return;

label_0x1354b0: ;
    return;
}

// [0x1354bc..0x135754]
- (void)applyAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2, v3, v9;
    r1 = [TKKSConfig shared];
    r2 = [self traitCollection];
    r3 = [(id)r1 isDarkActiveForTraitCollection:r2];
    r4 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r5 = hook_or_fn_0x13eb58(r4, 0, __global_block_0x13e4fc);
    r6 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r7 = hook_or_fn_0x13eb58(r6, 0, __global_block_0x13e5bc);
    r8 = [UIColor colorWithWhite:__global_block_0x13e5bc alpha:v3];
    r9 = [self->_titleLabel setText:((self->_collapsed != 0) ? @"好友日常 · 轻点展开" : @"好友日常")];
    r10 = [self->_titleLabel setTextColor:r5];
    r11 = [self->_refreshBtn setBackgroundColor:r8];
    r12 = [self->_refreshBtn setTintColor:r7];
    r13 = [self->_collapseBtn setBackgroundColor:r8];
    r14 = [self->_collapseBtn setTintColor:r7];
    r15 = [UIImageSymbolConfiguration configurationWithPointSize:r7 weight:v3];
    r16 = [UIImage systemImageNamed:((self->_collapsed != 0) ? @"chevron.down" : @"chevron.up") withConfiguration:r15];
    r17 = [self->_collapseBtn setImage:r16 forState:0];
    if (self->_hasNativeHosted != 1) goto label_0x1356d4;
    if (!self->_hostedNativeView) goto label_0x1356e0;
    r18 = [self->_hostedNativeView superview];
    goto label_0x1356e4;

label_0x1356d4: ;
    goto label_0x1356e8;

label_0x1356e0: ;

label_0x1356e8: ;
    r19 = [self->_nativeHostView setHidden:v2];
    r20 = [self->_fallbackCollectionView setHidden:v2];
    if ((self->_hostedNativeView & 1)) goto label_0x13573c;
    r21 = [self->_nativeHostView bringSubviewToFront:*(self + v9[0x2c])];
    return;

label_0x1356e4: ;
label_0x13573c: ;
    return;
}

// [0x135754..0x135788]
- (void)reloadFromConfig {
    DYVal r1, r2, r3;
    r1 = [self->_glassCard refreshGlassAppearance];
    r2 = [self applyAppearance];
    r3 = [self->_fallbackCollectionView reloadData];
    [self setNeedsLayout];
    return;
}

// [0x135788..0x13589c]
- (void)updateHostedStateWithItemCount:(NSInteger)itemCount hasNativeView:(BOOL)hasNativeView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    self->_hasNativeHosted = hasNativeView;
    self->_hostedNativeCount = 0;
    if (!hasNativeView) goto label_0x1357f4;
    if (itemCount < 1) goto label_0x135848;
    r1 = [NSString stringWithFormat:@"%ld 项"];
    goto label_0x135850;

label_0x1357f4: ;
    r2 = [self->_items count];
    if (!r2) goto label_0x135870;
    r3 = [self->_items count];
    r4 = [NSString stringWithFormat:@"%lu 项"];
    r5 = [self->_countPill setText:r4];
    goto label_0x135868;

label_0x135848: ;

label_0x135850: ;
    r6 = [self->_countPill setText:@"已连接"];
    if (r4 < 1) goto label_0x135880;

label_0x135868: ;
    goto label_0x135880;

label_0x135870: ;
    r7 = [self->_countPill setText:@"同步中"];
    r8 = [self applyAppearance];
    [self setNeedsLayout];
    return;

label_0x135880: ;
    return;
}

// [0x13589c..0x135a10]
- (void)updateWithItems:(id)items {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = [((items == 0) ? NSArray0__struct : items) count];
    r2 = [NSMutableString stringWithFormat:@"%lu:"];
    r3 = [((items == 0) ? NSArray0__struct : items) countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r3) goto label_0x135940;

label_0x135900: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x135910;
    r4 = DY_SDK_CALL(objc_enumerationMutation, ((items == 0) ? NSArray0__struct : items));
    r5 = [(*v8)[0] dailyDisplaySignature];
    r6 = [(id)r2 appendString:r5];
    if ((0 + 1) < r3) goto label_0x135904;
    r7 = [((items == 0) ? NSArray0__struct : items) countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r7) goto label_0x135900;
    r8 = [self setItems:((items == 0) ? NSArray0__struct : items)];
    if ((self->_hasNativeHosted & 1)) goto label_0x1359b8;
    r9 = [((items == 0) ? NSArray0__struct : items) count];
    if (!r9) goto label_0x135998;
    r10 = [((items == 0) ? NSArray0__struct : items) count];
    r11 = [NSString stringWithFormat:@"%lu 项"];
    goto label_0x1359a0;

label_0x135998: ;

label_0x1359a0: ;
    r12 = [self->_countPill setText:@"同步中"];
    if (!r9) goto label_0x1359b8;

label_0x1359b8: ;
    r13 = [self applyAppearance];
    if (!self->_appliedItemsSignature) goto label_0x1359d8;
    r14 = [self->_appliedItemsSignature isEqualToString:r2];
    if ((r14 & 1)) goto label_0x1359f0;
    self->_appliedItemsSignature = r2;
    r15 = [self->_fallbackCollectionView reloadData];
    if ((*stack_chk_guard) != 0) goto label_0x135a0c;
    return;

label_0x135a0c: ;

label_0x135904: ;
label_0x135910: ;
label_0x135940: ;
label_0x1359d8: ;
label_0x1359f0: ;
    return;
}

// [0x135a10..0x135c6c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v2;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];
    r4 = [self->_glassCard setFrame:CGRectMake(16, 0.0, d2, d3)];
    r5 = [self->_headerHitArea setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r6 = [self->_liveDot setFrame:CGRectMake(14, ((d10 + -7) * 0.5), 7, 7)];
    r7 = [self->_titleLabel sizeThatFits:v2];
    r8 = [self->_titleLabel setFrame:CGRectMake(26, 56, (d8 + -154), 18)];
    r9 = [self->_countPill sizeThatFits:v2];
    r10 = [self->_titleLabel frame];
    r11 = DY_SDK_CALL(CGRectGetMaxX, r10, @selector(layoutSubviews));
    r12 = [self->_countPill setFrame:CGRectMake(((80 + 14) + 6), 6, (d8 + -154), 18)];
    r13 = [self->_collapseBtn setFrame:CGRectMake((d8 + -34), (d10 + -24), 24, 24)];
    r14 = [self->_refreshBtn setFrame:CGRectMake((d8 + -64), (d10 + -24), 24, 24)];
    if ((self->_collapsed & 1)) goto label_0x135c64;
    r15 = [self->_nativeHostView setFrame:CGRectMake(4, 34, 24, 24)];
    r16 = [self->_fallbackCollectionView setFrame:CGRectMake(0.0, 36, 24, 24)];
    if (!self->_hostedNativeView) goto label_0x135c64;
    r17 = [self->_hostedNativeView superview];
    if (r17 != self->_nativeHostView) goto label_0x135c64;
    r18 = [self->_hostedNativeView frame];
    r19 = [self->_nativeHostView bounds];
    r20 = DY_SDK_CALL(CGRectEqualToRect, r19, @selector(layoutSubviews));
    if ((r20 & 1)) goto label_0x135c64;
    r21 = [self->_nativeHostView bounds];
    r22 = [self->_hostedNativeView setFrame:CGRectMake(0.0, 36, 24, 24)];
    r23 = [self->_hostedNativeView setNeedsLayout];

label_0x135c64: ;
    return;
}

// [0x135c6c..0x135c98]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2;
    r1 = [self items];
    r2 = [(id)r1 count];
    return r2;
}

// [0x135c98..0x135d0c]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5;
    r1 = [collectionView dequeueReusableCellWithReuseIdentifier:@"DailyCell" forIndexPath:cellForItemAtIndexPath];
    r2 = [self items];
    r3 = [cellForItemAtIndexPath item];
    r4 = [(id)r2 objectAtIndexedSubscript:r3];
    r5 = [(id)r1 configureWithItem:r4];
    return r1;
}

// [0x135d0c..0x135d9c]
- (void)collectionView:(id)collectionView didSelectItemAtIndexPath:(id)didSelectItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [collectionView cellForItemAtIndexPath:didSelectItemAtIndexPath];
    r2 = [TKKSDailyAvatarCell class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, didSelectItemAtIndexPath, didSelectItemAtIndexPath);
    if (!(r3 & 1)) goto label_0x135d90;
    r4 = [(id)r1 representedItem];
    if (!r4) goto label_0x135d8c;
    r5 = [self onTapDailyItem];
    if (!r5) goto label_0x135d8c;
    r6 = [self onTapDailyItem];
    (r6[0x10])(r6, r4, didSelectItemAtIndexPath, didSelectItemAtIndexPath);
    return;

label_0x135d90: ;
    return;

label_0x135d8c: ;
    return;
}

// [0x135d9c..0x135da8]
- (id)nativeHostView {
    return self->_nativeHostView;
}

// [0x135da8..0x135dd4]
- (void)setNativeHostView:(id)nativeHostView {
    self->_nativeHostView = nativeHostView;
    return;
}

// [0x135dd4..0x135df0]
- (id)hostedNativeView {
    return self->_hostedNativeView;
}

// [0x135df0..0x135e00]
- (void)setHostedNativeView:(id)hostedNativeView {
    self->_hostedNativeView = hostedNativeView;
    return;
}

// [0x135e00..0x135e0c]
- (double)nativeContentHeight {
    return self->_nativeContentHeight;
}

// [0x135e0c..0x135e18]
- (void)setNativeContentHeight:(double)nativeContentHeight {
    self->_nativeContentHeight = nativeContentHeight;
    return;
}

// [0x135e18..0x135e24]
- (BOOL)collapsed {
    return self->_collapsed;
}

// [0x135e24..0x135e30]
- (void)setCollapsed:(BOOL)collapsed {
    self->_collapsed = collapsed;
    return;
}

// [0x135e30..0x135e3c]
- (id /* block */)onTapDailyItem {
    return self->_onTapDailyItem;
}

// [0x135e3c..0x135e48]
- (void)setOnTapDailyItem:(id /* block */)onTapDailyItem {
    self->_onTapDailyItem = onTapDailyItem;
    return;
}

// [0x135e48..0x135e54]
- (id /* block */)onRefreshRequested {
    return self->_onRefreshRequested;
}

// [0x135e54..0x135e60]
- (void)setOnRefreshRequested:(id /* block */)onRefreshRequested {
    self->_onRefreshRequested = onRefreshRequested;
    return;
}

// [0x135e60..0x135e6c]
- (id /* block */)onLayoutHeightChanged {
    return self->_onLayoutHeightChanged;
}

// [0x135e6c..0x135e78]
- (void)setOnLayoutHeightChanged:(id /* block */)onLayoutHeightChanged {
    self->_onLayoutHeightChanged = onLayoutHeightChanged;
    return;
}

// [0x135e78..0x135e84]
- (id)glassCard {
    return self->_glassCard;
}

// [0x135e84..0x135eb0]
- (void)setGlassCard:(id)glassCard {
    self->_glassCard = glassCard;
    return;
}

// [0x135eb0..0x135ebc]
- (id)headerHitArea {
    return self->_headerHitArea;
}

// [0x135ebc..0x135ee8]
- (void)setHeaderHitArea:(id)headerHitArea {
    self->_headerHitArea = headerHitArea;
    return;
}

// [0x135ee8..0x135ef4]
- (id)liveDot {
    return self->_liveDot;
}

// [0x135ef4..0x135f20]
- (void)setLiveDot:(id)liveDot {
    self->_liveDot = liveDot;
    return;
}

// [0x135f20..0x135f2c]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x135f2c..0x135f58]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x135f58..0x135f64]
- (id)countPill {
    return self->_countPill;
}

// [0x135f64..0x135f90]
- (void)setCountPill:(id)countPill {
    self->_countPill = countPill;
    return;
}

// [0x135f90..0x135f9c]
- (id)refreshBtn {
    return self->_refreshBtn;
}

// [0x135f9c..0x135fc8]
- (void)setRefreshBtn:(id)refreshBtn {
    self->_refreshBtn = refreshBtn;
    return;
}

// [0x135fc8..0x135fd4]
- (id)collapseBtn {
    return self->_collapseBtn;
}

// [0x135fd4..0x136000]
- (void)setCollapseBtn:(id)collapseBtn {
    self->_collapseBtn = collapseBtn;
    return;
}

// [0x136000..0x13600c]
- (id)fallbackCollectionView {
    return self->_fallbackCollectionView;
}

// [0x13600c..0x136038]
- (void)setFallbackCollectionView:(id)fallbackCollectionView {
    self->_fallbackCollectionView = fallbackCollectionView;
    return;
}

// [0x136038..0x136044]
- (id)items {
    return self->_items;
}

// [0x136044..0x136050]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x136050..0x13605c]
- (id)appliedItemsSignature {
    return self->_appliedItemsSignature;
}

// [0x13605c..0x136068]
- (void)setAppliedItemsSignature:(id)appliedItemsSignature {
    self->_appliedItemsSignature = appliedItemsSignature;
    return;
}

// [0x136068..0x136074]
- (BOOL)hasNativeHosted {
    return self->_hasNativeHosted;
}

// [0x136074..0x136080]
- (void)setHasNativeHosted:(BOOL)hasNativeHosted {
    self->_hasNativeHosted = hasNativeHosted;
    return;
}

// [0x136080..0x13608c]
- (NSInteger)hostedNativeCount {
    return self->_hostedNativeCount;
}

// [0x13608c..0x136098]
- (void)setHostedNativeCount:(NSInteger)hostedNativeCount {
    self->_hostedNativeCount = hostedNativeCount;
    return;
}

// [0x136098..0x1360fc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
