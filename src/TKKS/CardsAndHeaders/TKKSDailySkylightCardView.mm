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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSDailySkylightCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x134d4c;
    ((TKKSDailySkylightCardView *)(id)DYVal(r1))->_items = NSArray0__struct;
    ((TKKSDailySkylightCardView *)(id)DYVal(r1))->_nativeContentHeight = 0x405c000000000000;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"tkks.dailyCard.collapsed.v1");
    ((TKKSDailySkylightCardView *)(id)DYVal(r1))->_collapsed = r3;
    r4 = DYMsg(r1, @selector(setupUI));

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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r1, v3);
    self->_glassCard = r3;
    r4 = DYMsg(self->_glassCard, @selector(setCardMaterialKey:), @"card_daily");
    r5 = DYMsg(self, @selector(addSubview:), self->_glassCard);
    r6 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(init));
    self->_headerHitArea = r6;
    r7 = DYMsg(self->_headerHitArea, @selector(addTarget:action:forControlEvents:), self, @selector(handleHeaderTap), 64);
    r8 = DYMsg(self->_glassCard, @selector(contentView));
    r9 = DYMsg(r8, @selector(addSubview:), self->_headerHitArea);
    r10 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_liveDot = r10;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), self->_headerHitArea, @selector(handleHeaderTap), 64, v5);
    r12 = DYMsg(self->_liveDot, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(self->_liveDot, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerRadius:), 3.5);
    r15 = DYMsg(self->_liveDot, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(self->_headerHitArea, @selector(addSubview:), self->_liveDot);
    r17 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r18 = DYMsg(r17, @selector(setFromValue:), @(1.0));
    r19 = DYMsg(r17, @selector(setToValue:), @(0.32));
    r20 = DYMsg(r17, @selector(setDuration:), @(0.32));
    r21 = DYMsg(r17, @selector(setAutoreverses:), 1);
    r22 = DYMsg(r17, @selector(setRepeatCount:), 1);
    r23 = DYMsg(self->_liveDot, @selector(layer));
    r24 = DYMsg(r23, @selector(addAnimation:forKey:), r17, @"tkksLiveDotPulse");
    r25 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_titleLabel = r25;
    r26 = DYMsg(self->_titleLabel, @selector(setText:), ((self->_collapsed != 0) ? DYVal(@"好友日常 · 轻点展开" ) : DYVal(@"好友日常")));
    r27 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((self->_collapsed != 0) ? DYVal(@"好友日常 · 轻点展开" ) : DYVal(@"好友日常")), @"tkksLiveDotPulse");
    r28 = DYMsg(self->_titleLabel, @selector(setFont:), r27);
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r30 = DYMsg(self->_titleLabel, @selector(setTextColor:), r29);
    r31 = DYMsg(self->_titleLabel, @selector(setUserInteractionEnabled:), 0);
    r32 = DYMsg(self->_headerHitArea, @selector(addSubview:), self->_titleLabel);
    r33 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_countPill = r33;
    r34 = DYMsg(self->_countPill, @selector(setText:), @"同步中");
    r35 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"同步中", @"tkksLiveDotPulse");
    r36 = DYMsg(self->_countPill, @selector(setFont:), r35);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r35, @"tkksLiveDotPulse", 64, v5);
    r38 = DYMsg(self->_countPill, @selector(setTextColor:), r37);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r37, @"tkksLiveDotPulse", 64, v5);
    r40 = DYMsg(r39, @selector(colorWithAlphaComponent:), r37);
    r41 = DYMsg(self->_countPill, @selector(setBackgroundColor:), r40);
    r42 = DYMsg(self->_countPill, @selector(setTextAlignment:), 1);
    r43 = DYMsg(self->_countPill, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerRadius:), 9);
    r45 = DYMsg(self->_countPill, @selector(setClipsToBounds:), 1);
    r46 = DYMsg(self->_countPill, @selector(setUserInteractionEnabled:), 0);
    r47 = DYMsg(self->_headerHitArea, @selector(addSubview:), self->_countPill);
    r48 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), self->_countPill, @"tkksLiveDotPulse");
    r49 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_refreshBtn = r49;
    r50 = DYMsg(self->_refreshBtn, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerRadius:), 12);
    r52 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"arrow.clockwise", r48);
    r53 = DYMsg(self->_refreshBtn, @selector(setImage:forState:), r52, 0);
    r54 = DYMsg(self->_refreshBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleRefreshTap), 64);
    r55 = DYMsg(self->_glassCard, @selector(contentView));
    r56 = DYMsg(r55, @selector(addSubview:), self->_refreshBtn);
    r57 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_collapseBtn = r57;
    r58 = DYMsg(self->_collapseBtn, @selector(layer));
    r59 = DYMsg(r58, @selector(setCornerRadius:), 12);
    r60 = DYMsg(self->_collapseBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleCollapseTap), 64);
    r61 = DYMsg(self->_glassCard, @selector(contentView));
    r62 = DYMsg(r61, @selector(addSubview:), self->_collapseBtn);
    r63 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_nativeHostView = r63;
    r64 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r65 = DYMsg(self->_nativeHostView, @selector(setBackgroundColor:), r64);
    r66 = DYMsg(self->_nativeHostView, @selector(setClipsToBounds:), 1);
    r67 = DYMsg(self->_nativeHostView, @selector(layer));
    r68 = DYMsg(r67, @selector(setCornerRadius:), 16);
    r69 = DYMsg(self->_glassCard, @selector(contentView));
    r70 = DYMsg(r69, @selector(addSubview:), self->_nativeHostView);
    r71 = DYMsg(DYMsg(objc_getClass("UICollectionViewFlowLayout"), @selector(alloc)), @selector(init));
    r72 = DYMsg(r71, @selector(setScrollDirection:), 1);
    r73 = DYMsg(r71, @selector(setItemSize:), 1);
    r74 = DYMsg(r71, @selector(setMinimumLineSpacing:), 1);
    r75 = DYMsg(DYMsg(objc_getClass("UICollectionView"), @selector(alloc)), @selector(initWithFrame:collectionViewLayout:), r71, @selector(handleCollapseTap));
    self->_fallbackCollectionView = r75;
    r76 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r77 = DYMsg(self->_fallbackCollectionView, @selector(setBackgroundColor:), r76);
    r78 = DYMsg(self->_fallbackCollectionView, @selector(setShowsHorizontalScrollIndicator:), 0);
    r79 = DYMsg(self->_fallbackCollectionView, @selector(setContentInset:), 0);
    r80 = DYMsg(self->_fallbackCollectionView, @selector(setDataSource:), self);
    r81 = DYMsg(self->_fallbackCollectionView, @selector(setDelegate:), self);
    r82 = DYMsg(objc_getClass("TKKSDailyAvatarCell"), @selector(class));
    r83 = DYMsg(self->_fallbackCollectionView, @selector(registerClass:forCellWithReuseIdentifier:), r82, @"DailyCell");
    r84 = DYMsg(self->_glassCard, @selector(contentView));
    r85 = DYMsg(r84, @selector(addSubview:), self->_fallbackCollectionView);
    r86 = DYMsg(self, @selector(applyAppearance));
    return;
}

// [0x135280..0x1352ec]
- (double)preferredHeight {
    DYVal v0;
    if (!(self->_collapsed & 1)) goto label_0x13529c;
    return 38;

label_0x13529c: ;
    return ((((TKKSDailySkylightCardView *)(id)DYVal(v0))->_nativeContentHeight + 36) + 6);
}

// [0x1352ec..0x135308]
- (void)handleHeaderTap {
    if (self->_collapsed != 1) goto label_0x135304;
    DYMsg(self, @selector(handleCollapseTap));
    return;

label_0x135304: ;
    return;
}

// [0x135308..0x1353b4] // Keys: tkks.dailyCard.collapsed.v1
- (void)handleCollapseTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v1;
    self->_collapsed = self->_collapsed;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), self->_collapsed, @"tkks.dailyCard.collapsed.v1");
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r4 = DYMsg(r3, @selector(impactOccurred));
    r5 = DYMsg(self, @selector(applyAppearance));
    r6 = DYMsg(self, @selector(setNeedsLayout));
    r7 = DYMsg(self, @selector(onLayoutHeightChanged));
    if (!r7) goto label_0x1353ac;
    r8 = DYMsg(self, @selector(onLayoutHeightChanged));
    (r8[0x10])(r8, _cmd, 0, @"tkks.dailyCard.collapsed.v1");
    return;
    return;

label_0x1353ac: ;
    return;
}

// [0x1353b4..0x1354bc]
- (void)handleRefreshTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r4 = DYMsg(r3, @selector(setFromValue:), @(9007199261256542));
    r5 = DYMsg(r3, @selector(setToValue:), @(6.283185307179586));
    r6 = DYMsg(r3, @selector(setDuration:), @(6.283185307179586));
    r7 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r8 = DYMsg(r3, @selector(setTimingFunction:), r7);
    r9 = DYMsg(self->_refreshBtn, @selector(imageView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(addAnimation:forKey:), r3, @"tkksSpinRefresh");
    r12 = DYMsg(self, @selector(onRefreshRequested));
    if (!r12) goto label_0x1354b0;
    r13 = DYMsg(self, @selector(onRefreshRequested));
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(traitCollection));
    r3 = DYMsg(r1, @selector(isDarkActiveForTraitCollection:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r5 = hook_or_fn_0x13eb58(r4, 0, __global_block_0x13e4fc);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r7 = hook_or_fn_0x13eb58(r6, 0, __global_block_0x13e5bc);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), __global_block_0x13e5bc, v3);
    r9 = DYMsg(self->_titleLabel, @selector(setText:), ((self->_collapsed != 0) ? DYVal(@"好友日常 · 轻点展开" ) : DYVal(@"好友日常")));
    r10 = DYMsg(self->_titleLabel, @selector(setTextColor:), r5);
    r11 = DYMsg(self->_refreshBtn, @selector(setBackgroundColor:), r8);
    r12 = DYMsg(self->_refreshBtn, @selector(setTintColor:), r7);
    r13 = DYMsg(self->_collapseBtn, @selector(setBackgroundColor:), r8);
    r14 = DYMsg(self->_collapseBtn, @selector(setTintColor:), r7);
    r15 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), r7, v3);
    r16 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((self->_collapsed != 0) ? DYVal(@"chevron.down" ) : DYVal(@"chevron.up")), r15);
    r17 = DYMsg(self->_collapseBtn, @selector(setImage:forState:), r16, 0);
    if (self->_hasNativeHosted != 1) goto label_0x1356d4;
    if (!self->_hostedNativeView) goto label_0x1356e0;
    r18 = DYMsg(self->_hostedNativeView, @selector(superview));
    goto label_0x1356e4;

label_0x1356d4: ;
    goto label_0x1356e8;

label_0x1356e0: ;

label_0x1356e8: ;
    r19 = DYMsg(self->_nativeHostView, @selector(setHidden:), v2);
    r20 = DYMsg(self->_fallbackCollectionView, @selector(setHidden:), v2);
    if ((self->_hostedNativeView & 1)) goto label_0x13573c;
    r21 = DYMsg(self->_nativeHostView, @selector(bringSubviewToFront:), *(self + v9[0x2c]));
    return;

label_0x1356e4: ;
label_0x13573c: ;
    return;
}

// [0x135754..0x135788]
- (void)reloadFromConfig {
    DYVal r1, r2, r3;
    r1 = DYMsg(self->_glassCard, @selector(refreshGlassAppearance));
    r2 = DYMsg(self, @selector(applyAppearance));
    r3 = DYMsg(self->_fallbackCollectionView, @selector(reloadData));
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x135788..0x13589c]
- (void)updateHostedStateWithItemCount:(NSInteger)itemCount hasNativeView:(BOOL)hasNativeView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    self->_hasNativeHosted = hasNativeView;
    self->_hostedNativeCount = 0;
    if (!hasNativeView) goto label_0x1357f4;
    if (itemCount < 1) goto label_0x135848;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 项");
    goto label_0x135850;

label_0x1357f4: ;
    r2 = DYMsg(self->_items, @selector(count));
    if (!r2) goto label_0x135870;
    r3 = DYMsg(self->_items, @selector(count));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 项");
    r5 = DYMsg(self->_countPill, @selector(setText:), r4);
    goto label_0x135868;

label_0x135848: ;

label_0x135850: ;
    r6 = DYMsg(self->_countPill, @selector(setText:), @"已连接");
    if (r4 < 1) goto label_0x135880;

label_0x135868: ;
    goto label_0x135880;

label_0x135870: ;
    r7 = DYMsg(self->_countPill, @selector(setText:), @"同步中");
    r8 = DYMsg(self, @selector(applyAppearance));
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x135880: ;
    return;
}

// [0x13589c..0x135a10]
- (void)updateWithItems:(id)items {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(((items == 0) ? DYVal(NSArray0__struct ) : DYVal(items)), @selector(count));
    r2 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%lu:");
    r3 = DYMsg(((items == 0) ? DYVal(NSArray0__struct ) : DYVal(items)), @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r3) goto label_0x135940;

label_0x135900: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x135910;
    r4 = DYCallSDK(objc_enumerationMutation, ((items == 0) ? DYVal(NSArray0__struct ) : DYVal(items)));
    r5 = DYMsg((*DYVal(v8))[0], @selector(dailyDisplaySignature));
    r6 = DYMsg(r2, @selector(appendString:), r5);
    if ((0 + 1) < r3) goto label_0x135904;
    r7 = DYMsg(((items == 0) ? DYVal(NSArray0__struct ) : DYVal(items)), @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r7) goto label_0x135900;
    r8 = DYMsg(self, @selector(setItems:), ((items == 0) ? DYVal(NSArray0__struct ) : DYVal(items)));
    if ((self->_hasNativeHosted & 1)) goto label_0x1359b8;
    r9 = DYMsg(((items == 0) ? DYVal(NSArray0__struct ) : DYVal(items)), @selector(count));
    if (!r9) goto label_0x135998;
    r10 = DYMsg(((items == 0) ? DYVal(NSArray0__struct ) : DYVal(items)), @selector(count));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 项");
    goto label_0x1359a0;

label_0x135998: ;

label_0x1359a0: ;
    r12 = DYMsg(self->_countPill, @selector(setText:), @"同步中");
    if (!r9) goto label_0x1359b8;

label_0x1359b8: ;
    r13 = DYMsg(self, @selector(applyAppearance));
    if (!self->_appliedItemsSignature) goto label_0x1359d8;
    r14 = DYMsg(self->_appliedItemsSignature, @selector(isEqualToString:), r2);
    if ((r14 & 1)) goto label_0x1359f0;
    self->_appliedItemsSignature = r2;
    r15 = DYMsg(self->_fallbackCollectionView, @selector(reloadData));
    if (stack_chk_guard != 0) goto label_0x135a0c;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSDailySkylightCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYMsg(self->_glassCard, @selector(setFrame:), CGRectMake(16, 0.0, d2, d3));
    r5 = DYMsg(self->_headerHitArea, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r6 = DYMsg(self->_liveDot, @selector(setFrame:), CGRectMake(14, ((d10 + -7) * 0.5), 7, 7));
    r7 = DYMsg(self->_titleLabel, @selector(sizeThatFits:), v2);
    r8 = DYMsg(self->_titleLabel, @selector(setFrame:), CGRectMake(26, 56, (d8 + -154), 18));
    r9 = DYMsg(self->_countPill, @selector(sizeThatFits:), v2);
    r10 = DYMsg(self->_titleLabel, @selector(frame));
    r11 = DYCallSDK(CGRectGetMaxX, r10, @selector(layoutSubviews));
    r12 = DYMsg(self->_countPill, @selector(setFrame:), CGRectMake(((80 + 14) + 6), 6, (d8 + -154), 18));
    r13 = DYMsg(self->_collapseBtn, @selector(setFrame:), CGRectMake((d8 + -34), (d10 + -24), 24, 24));
    r14 = DYMsg(self->_refreshBtn, @selector(setFrame:), CGRectMake((d8 + -64), (d10 + -24), 24, 24));
    if ((self->_collapsed & 1)) goto label_0x135c64;
    r15 = DYMsg(self->_nativeHostView, @selector(setFrame:), CGRectMake(4, 34, 24, 24));
    r16 = DYMsg(self->_fallbackCollectionView, @selector(setFrame:), CGRectMake(0.0, 36, 24, 24));
    if (!self->_hostedNativeView) goto label_0x135c64;
    r17 = DYMsg(self->_hostedNativeView, @selector(superview));
    if (r17 != self->_nativeHostView) goto label_0x135c64;
    r18 = DYMsg(self->_hostedNativeView, @selector(frame));
    r19 = DYMsg(self->_nativeHostView, @selector(bounds));
    r20 = DYCallSDK(CGRectEqualToRect, r19, @selector(layoutSubviews));
    if ((r20 & 1)) goto label_0x135c64;
    r21 = DYMsg(self->_nativeHostView, @selector(bounds));
    r22 = DYMsg(self->_hostedNativeView, @selector(setFrame:), CGRectMake(0.0, 36, 24, 24));
    r23 = DYMsg(self->_hostedNativeView, @selector(setNeedsLayout));

label_0x135c64: ;
    return;
}

// [0x135c6c..0x135c98]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x135c98..0x135d0c]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(collectionView, @selector(dequeueReusableCellWithReuseIdentifier:forIndexPath:), @"DailyCell", cellForItemAtIndexPath);
    r2 = DYMsg(self, @selector(items));
    r3 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(r1, @selector(configureWithItem:), r4);
    return r1;
}

// [0x135d0c..0x135d9c]
- (void)collectionView:(id)collectionView didSelectItemAtIndexPath:(id)didSelectItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(collectionView, @selector(cellForItemAtIndexPath:), didSelectItemAtIndexPath);
    r2 = DYMsg(objc_getClass("TKKSDailyAvatarCell"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, didSelectItemAtIndexPath, didSelectItemAtIndexPath);
    if (!(r3 & 1)) goto label_0x135d90;
    r4 = DYMsg(r1, @selector(representedItem));
    if (!r4) goto label_0x135d8c;
    r5 = DYMsg(self, @selector(onTapDailyItem));
    if (!r5) goto label_0x135d8c;
    r6 = DYMsg(self, @selector(onTapDailyItem));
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


@end
