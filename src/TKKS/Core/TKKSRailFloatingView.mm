// ============================================================================
//  TKKSRailFloatingView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSRailFloatingView : UIView
//  Layout    : Binary Class @ 0x882848 | Instance Size: 96 bytes
//  Members   : 11 ivars, 3 properties, 24 methods, 12 helper/hook funcs
//  Class Refs: NSMutableArray, NSString, TKKSConfig, TKKSGlassCardView, TKKSImageLoader, UIColor, UIFont, UIImageView (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1746ac..0x1746b0]
DYVal hook_or_fn_0x1746ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)arg0 setEffect:arg2];
}

// [0x1746b0..0x174704]
DYVal hook_or_fn_0x1746b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg0[0x28] != 1) goto label_0x1746dc;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    goto label_0x1746e0;

label_0x1746e0: ;
    r2 = [arg0[0x20] cardView];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;

label_0x1746dc: ;
    return (DYVal)DYVal();
}

// [0x174704..0x174774] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x174704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [[UILabel alloc] init];
    r2 = [(id)r1 setText:arg0];
    r3 = [UIFont systemFontOfSize:arg0 weight:arg3];
    r4 = [(id)r1 setFont:r3];
    r5 = [(id)r1 setTextColor:arg1];
    r6 = [(id)r1 setLineBreakMode:4];
    return r1;
}

// [0x174774..0x174840] // Refs: NSString, UIColor
DYVal hook_or_fn_0x174774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (arg0 > 0x63) goto label_0x1747bc;
    r1 = [NSString stringWithFormat:@"%ld"];
    goto label_0x1747c4;

label_0x1747bc: ;
    r2 = [UIColor whiteColor];
    r3 = hook_or_fn_0x174704(@"99+", r2);
    r4 = [(id)r3 setTextAlignment:1];
    r5 = [UIColor systemRedColor];
    r6 = [(id)r3 setBackgroundColor:r5];
    r7 = [(id)r3 setClipsToBounds:1];
    r8 = [(id)r3 layer];
    r9 = [(id)r8 setCornerRadius:8];
    return r3;

label_0x1747c4: ;
    return (DYVal)DYVal();
}

// [0x174840..0x174888] // GlobalBlock struct @ 0x73f080 | Refs: UIColor
DYVal __global_block_invoke_0x174840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x174864;
    goto label_0x174874;

label_0x174864: ;

label_0x174874: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];
    return r2;
}

// [0x174888..0x1748d0] // GlobalBlock struct @ 0x73f060 | Refs: UIColor
DYVal __global_block_invoke_0x174888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x1748ac;
    goto label_0x1748bc;

label_0x1748ac: ;

label_0x1748bc: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];
    return r2;
}

// [0x1766f8..0x176748]
DYVal hook_or_fn_0x1766f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x176730;
    r2 = [(id)arg0 rangeOfComposedCharacterSequenceAtIndex:0];
    r3 = [(id)arg0 substringWithRange:r2];
    goto label_0x176738;

label_0x176730: ;
    return @"组";

label_0x176738: ;
    return (DYVal)DYVal();
}

// [0x176748..0x17677c]
DYVal hook_or_fn_0x176748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20]->_previewCard setAlpha:1];
    r2 = [arg0[0x20]->_previewCard setTransform:&local_0x0];
    return r2;
}

// [0x17677c..0x1767a4]
DYVal hook_or_fn_0x17677c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x1767a4..0x1767c0]
DYVal hook_or_fn_0x1767a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    return arg1[0x28];
}

// [0x1767c0..0x1767c4]
DYVal hook_or_fn_0x1767c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x1767c4..0x176a18]
DYVal hook_or_fn_0x1767c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x100, local_0x40, local_0x80;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg1) goto label_0x1769fc;
    r1 = [(id)arg1 isHidden];
    if ((r1 & 1)) goto label_0x1769fc;
    r2 = [(id)arg1 alpha];
    if (arg2 > 8) goto label_0x1769fc;
    if (d0 > 0.05) goto label_0x1769fc;
    r3 = [(id)arg1 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = [(id)r4 isEqualToString:@"DIInsLiquidGlassTabBarView"];
    if ((r5 & 1)) goto label_0x176858;
    r6 = [(id)r4 isEqualToString:@"TKKSLiquidDockBarView"];
    if ((r6 & 1)) goto label_0x176858;
    r7 = [(id)r4 isEqualToString:@"AWENormalModeTabBar"];
    if (!r7) goto label_0x176970;
    r8 = [(id)arg1 bounds];
    r9 = [(id)arg1 convertRect:arg0[0x20] toView:v30];
    if (d3 hi 36) goto label_0x1769f8;
    if (d8 <= (arg0[0x38] * 0.65)) goto label_0x1769f8;
    r10 = [(id)r4 isEqualToString:@"DIInsLiquidGlassTabBarView"];
    if (!r10) goto label_0x1769e0;
    r11 = [(id)arg1 subviews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (!r12) goto label_0x1769dc;

label_0x1768ec: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x1768fc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x1768fc: ;
    r14 = [v8[0] isHidden];
    if ((r14 & 1)) goto label_0x176954;
    r15 = [v8[0] alpha];
    if (d0 <= d9) goto label_0x176954;
    r16 = [v8[0] bounds];
    if (d3 < 40) goto label_0x176954;
    r17 = [v8[0] bounds];
    if (d3 hi 68) goto label_0x176954;
    r18 = [v8[0] bounds];
    r19 = [v8[0] convertRect:arg0[0x20] toView:v3];
    if (d1 > (arg0[0x38] * d10)) goto label_0x1769d8;
    if ((0 + 1) < r12) goto label_0x1768f0;
    r20 = [(id)r11 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (r20) goto label_0x1768ec;
    goto label_0x1769dc;
    r21 = [(id)arg1 subviews];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r22) goto label_0x1769d0;

label_0x176990: ;
    if ((*v8) == (*v8)) goto label_0x1769a0;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    r24 = (arg0[0x30][0x8][0x28][0x10])(arg0[0x30][0x8][0x28], (*v8)[0], (r11 + 1));
    if ((0 + 1) < r22) goto label_0x176994;
    r25 = [(id)r21 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r25) goto label_0x176990;
    goto label_0x1769f8;

label_0x1769d8: ;
    if (arg0[0x28][0x8][0x18] <= 0.0) goto label_0x1769f8;
    *(arg0[0x28][0x8] + 0x18) = d8;
    if ((*stack_chk_guard) != arg0[0x28][0x8]) goto label_0x176a14;
    return arg1;

label_0x176a14: ;

label_0x176858: ;
label_0x1768f0: ;
label_0x176954: ;
label_0x176970: ;
label_0x176994: ;
label_0x1769a0: ;
label_0x1769d0: ;
label_0x1769dc: ;
label_0x1769e0: ;
label_0x1769f8: ;
label_0x1769fc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSRailFloatingView

@implementation TKKSRailFloatingView

// [0x1748d0..0x174990]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x174984;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_scrubIndex = -1;
    r1->_previewIndex = -1;
    r4 = [[TKKSGlassCardView alloc] initWithCornerRadius:r2 tintAlpha:v3];
    r1->_railGlass = r4;
    r5 = [r1->_railGlass setInteractiveGlass:1];
    r6 = [r1->_railGlass setUserInteractionEnabled:0];
    r7 = [NSMutableArray array];
    r1->_buttonViews = r7;
    r8 = [(id)r1 addSubview:r1->_railGlass];

label_0x174984: ;
    return r1;
}

// [0x174990..0x174a14]
- (CGSize)railSizeForCount:(NSUInteger)railSizeForCount windowSize:(CGSize)windowSize {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0;
    r1 = [self bottomMode];
    if (!r1) goto label_0x1749ec;
    goto label_0x174a04;

label_0x1749ec: ;

label_0x174a04: ;
    return CGSizeMake(d0, d1);
}

// [0x174a14..0x174dcc]
- (void)layoutInHost:(id)layoutInHost animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x40, local_0x8, local_0x80, local_0xb0;
    DYVal v0, v2, v26, v3, v5, v6, v7;
    double d10 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!layoutInHost) goto label_0x174db0;
    r1 = layoutInHost.bounds;
    if (d2 > 40) goto label_0x174db0;
    r2 = [self owner];
    r3 = [(id)r2 groups];
    r4 = [(id)r3 count];
    r5 = [self railSizeForCount:r4 windowSize:animated];
    r6 = [UIWindow class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, layoutInHost, r6, r4, animated);
    r8 = [layoutInHost class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, r6, r4, animated);
    r10 = [(id)r9 isEqualToString:@"TKKSMessageOverlayView"];
    r11 = [self owner];
    if (!(r7 & 1)) goto label_0x174afc;
    if ((v26 & 1)) goto label_0x174b10;
    goto label_0x174b30;

label_0x174afc: ;
    r12 = [(id)v0 window];
    if (!(v26 & 1)) goto label_0x174aec;

label_0x174b10: ;
    if (!r12) goto label_0x174b1c;
    goto label_0x174b20;

label_0x174b1c: ;

label_0x174b20: ;
    r13 = [(id)v0 safeAreaInsets];
    r14 = [self bottomMode];
    if (!r14) goto label_0x174b78;
    r15 = hook_or_fn_0x45a55c(r14);
    if ((layoutInHost != r11) != 1) goto label_0x174cf8;
    if (!r15) goto label_0x174bf0;
    goto label_0x174cf8;
    r16 = [self railOnLeft];
    if (layoutInHost == r11) goto label_0x174bb0;
    if (!(v26 & 1)) goto label_0x174bd4;
    goto label_0x174d08;

label_0x174bb0: ;
    goto label_0x174be8;

label_0x174bd4: ;

label_0x174be8: ;
    goto label_0x174d08;

label_0x174bf0: ;
    if (!r12) goto label_0x174cb4;
    r17 = [(id)r12 bounds];
    g_data_0x73f0c8 = &local_0x40;
    (&local_0x40[0x10])(&local_0x40, r12, 0);
    return;
    r18 = __Block_object_dispose(&local_0x80, 8, 0);
    r19 = __Block_object_dispose(&local_0xb0, 8, 0);
    goto label_0x174cb8;

label_0x174cb4: ;

label_0x174cb8: ;
    if (!r12) goto label_0x174ce0;
    if (layoutInHost <= r12) goto label_0x174ce0;
    r20 = [layoutInHost convertPoint:r12 fromView:v3];

label_0x174ce0: ;
    if (d13 > 120) goto label_0x174cf8;

label_0x174cf8: ;
    r21 = [self center];
    r22 = [self frame];
    r23 = DY_SDK_CALL(CGRectIsEmpty, r22);
    r24 = [self setFrame:CGRectMake((d10 - d8), 0.5, d2, d3)];
    r25 = [self bounds];
    r26 = [self->_railGlass setFrame:CGRectMake((d10 - d8), 0.5, d2, d3)];
    r27 = [self rebuildButtons];
    r28 = [self layoutPreviewIfNeeded];
    if (!animated) goto label_0x174dac;
    if ((r23 & 1)) goto label_0x174dac;
    r29 = [self center];
    if (d11 == (d10 - d8)) goto label_0x174dac;
    r30 = [self center];
    r31 = [self setCenter:v2];
    r32 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
    r33 = __Block_object_dispose(&local_0x80, 8, 6, &local_0x8);
    r34 = __Block_object_dispose(&local_0xb0, 8, 6, &local_0x8);
    r35 = __Unwind_Resume(layoutInHost, 8, 6, &local_0x8);

label_0x174aec: ;
label_0x174b30: ;
label_0x174b78: ;
label_0x174d08: ;
label_0x174dac: ;
label_0x174db0: ;
    return;
}

// [0x174dcc..0x174dd0]
- (void)reloadRail {
    [self rebuildButtons];
    return;
}

// [0x174dd0..0x1750a0]
- (void)applySelectedAppearanceToButton:(id)applySelectedAppearanceToButton selected:(BOOL)selected group:(id)group {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v2, v3;
    double d3 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 railSelectedStyle];
    r3 = [applySelectedAppearanceToButton viewWithTag:901];
    if (!selected) goto label_0x174f54;
    if (r2 < 1) goto label_0x174f54;
    r4 = [UIColor clearColor];
    r5 = [applySelectedAppearanceToButton setBackgroundColor:r4];
    if (!r3) goto label_0x174e6c;
    r6 = [(id)r3 accessibilityLabel];
    r7 = [(id)r6 integerValue];
    if (r7 == r2) goto label_0x174fa4;
    r8 = [(id)r3 removeFromSuperview];
    r9 = hook_or_fn_0x174418(r2, 0, r4, selected);
    if (!r9) goto label_0x174fa0;
    r10 = applySelectedAppearanceToButton.bounds;
    r11 = [(id)r9 setFrame:CGRectMake(14, 0.78, group, d3)];
    r12 = [(id)r9 setTag:901];
    r13 = [NSString stringWithFormat:@"%ld"];
    r14 = [(id)r9 setAccessibilityLabel:r13];
    r15 = [(id)r9 layer];
    r16 = [(id)r15 setBorderWidth:0.85];
    r17 = [UIColor colorWithDynamicProvider:__global_block_0x174888];
    r18 = [(id)r17 colorWithAlphaComponent:__global_block_0x174888];
    r19 = [(id)r18 CGColor];
    r20 = [(id)r9 layer];
    r21 = [(id)r20 setBorderColor:r19];
    r22 = [applySelectedAppearanceToButton insertSubview:r9 atIndex:0];
    goto label_0x174fa0;
    r23 = [(id)r3 removeFromSuperview];
    r24 = [UIColor labelColor];
    if (!selected) goto label_0x174f7c;
    goto label_0x174f84;

label_0x174f7c: ;

label_0x174f84: ;
    r25 = [(id)r24 colorWithAlphaComponent:v2];
    r26 = [applySelectedAppearanceToButton setBackgroundColor:r25];

label_0x174fa4: ;
    r27 = [applySelectedAppearanceToButton viewWithTag:902];
    r28 = [UILabel class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, 902);
    if (!(r29 & 1)) goto label_0x17508c;
    r30 = [(id)r27 text];
    r31 = [((r30 == 0) ? @"" : r30) length];
    if (r31 >= 2) goto label_0x17500c;
    goto label_0x175020;
    r32 = [((r30 == 0) ? @"" : r30) length];

label_0x175020: ;
    r33 = [UIFont systemFontOfSize:v2 weight:v3];
    r34 = [(id)r27 setFont:r33];
    if (!selected) goto label_0x17506c;
    if (r2) goto label_0x17506c;
    r35 = [UIColor systemBackgroundColor];
    goto label_0x17507c;
    r36 = [(id)r35 colorWithDynamicProvider:__global_block_0x174888];
    r37 = [(id)r27 setTextColor:r36];
    return;

label_0x174e6c: ;
label_0x174f54: ;
label_0x174fa0: ;
label_0x17500c: ;
label_0x17506c: ;
label_0x17507c: ;
label_0x17508c: ;
    return;
}

// [0x1750a0..0x1754e8]
- (void)rebuildButtons {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self->_railGlass contentView];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r4) goto label_0x175138;

label_0x175108: ;
    if ((*v8) == (*0)) goto label_0x175118;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x175118: ;
    r6 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r4) goto label_0x17510c;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r7) goto label_0x175108;
    r8 = [self->_buttonViews removeAllObjects];
    r9 = [self owner];
    r10 = [(id)r9 groups];
    r11 = [(id)r10 count];
    if (!r11) goto label_0x1754d0;
    r12 = [TKKSConfig shared];
    if (self->_scrubbing != 1) goto label_0x1751b0;
    if (!((self->_scrubIndex >> 63) & 1)) goto label_0x1751d0;

label_0x1751b0: ;
    r13 = [self owner];
    r14 = [(id)r13 selectedIndex];
    r15 = [self bottomMode];
    r16 = [self bounds];
    r17 = [(id)r10 count];
    if (r17 < 2) goto label_0x17521c;
    r18 = [(id)r10 count];

label_0x17521c: ;
    r19 = [(id)r10 count];
    if (0 >= r19) goto label_0x1754cc;
    r20 = [(id)r10 objectAtIndexedSubscript:0];
    r21 = [self bottomMode];
    r22 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, 44, d3)];
    r23 = [(id)r22 setUserInteractionEnabled:0];
    r24 = [(id)r22 layer];
    r25 = [(id)r24 setCornerRadius:14];
    r26 = [(id)r22 setClipsToBounds:0];
    r27 = [(id)r20 groupId];
    r28 = [(id)r12 railCustomIconForGroupId:r27];
    if (!r28) goto label_0x175330;
    r29 = [[UIImageView alloc] initWithFrame:CGRectMake(9, 9, 26, 26)];
    r30 = [(id)r29 setImage:r28];
    r31 = [(id)r29 setContentMode:2];
    r32 = [(id)r29 layer];
    r33 = [(id)r32 setCornerRadius:6];
    r34 = [(id)r29 setClipsToBounds:1];
    r35 = [(id)r29 setTag:903];
    r36 = [(id)r22 addSubview:r29];
    goto label_0x175410;

label_0x175330: ;
    r37 = [(id)r20 groupId];
    r38 = [(id)r12 railCustomLabelForGroupId:r37];
    if (!r38) goto label_0x175364;
    goto label_0x175388;

label_0x175364: ;
    r39 = [(id)r20 name];
    r40 = hook_or_fn_0x1766f8(r39);
    r41 = [UIColor colorWithDynamicProvider:__global_block_0x174888];
    r42 = hook_or_fn_0x174704(r40, r41, __global_block_0x174888);
    r43 = [(id)r42 setTag:902];
    r44 = [(id)r42 setNumberOfLines:2];
    r45 = [(id)r42 setAdjustsFontSizeToFitWidth:1];
    r46 = [(id)r42 setMinimumScaleFactor:1];
    r47 = [(id)r42 setTextAlignment:1];
    r48 = [(id)r22 bounds];
    r49 = DY_SDK_CALL(CGRectInset, r48, r41, 1);
    r50 = [(id)r42 setFrame:CGRectMake(16, d1, d2, d3)];
    r51 = [(id)r22 addSubview:r42];

label_0x175410: ;
    r52 = [self applySelectedAppearanceToButton:r22 selected:(r14 == 0) group:r20];
    r53 = [(id)r20 unread];
    if (r53 < 1) goto label_0x17548c;
    r54 = [(id)r20 unread];
    r55 = hook_or_fn_0x174774(r54, r22, (r14 == 0));
    r56 = [(id)r55 sizeThatFits:r22];
    r57 = [(id)r55 setFrame:CGRectMake(((44 - d2) + d14), -5, d2, 16)];
    r58 = [(id)r22 addSubview:r55];
    r59 = [self->_railGlass contentView];
    r60 = [(id)r59 addSubview:r22];
    r61 = [self[r42] addObject:r22];
    goto label_0x17523c;
    if ((*stack_chk_guard) != 0) goto label_0x1754e4;
    return;

label_0x1754e4: ;

label_0x17510c: ;
label_0x175138: ;
label_0x1751d0: ;
label_0x17523c: ;
label_0x175388: ;
label_0x17548c: ;
label_0x1754cc: ;
label_0x1754d0: ;
    return;
}

// [0x1754e8..0x175700]
- (void)updateButtonHighlight {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x60, local_0x8, local_0x90;
    DYVal v5, v6, v7;
    if (self->_scrubbing != 1) goto label_0x17552c;
    if (!((self->_scrubIndex >> 63) & 1)) goto label_0x175548;

label_0x17552c: ;
    r1 = [self owner];
    r2 = [(id)r1 selectedIndex];

label_0x175548: ;
    r3 = [self owner];
    r4 = [(id)r3 groups];

label_0x1755a4: ;
    r5 = [self->_buttonViews count];
    if (0 >= r5) goto label_0x1756d0;
    r6 = [(id)r4 count];
    if (0 >= r6) goto label_0x1755d8;
    r7 = [(id)r4 objectAtIndexedSubscript:0];
    goto label_0x1755dc;

label_0x1755d8: ;

label_0x1755dc: ;
    r8 = [self->_buttonViews objectAtIndexedSubscript:0];
    r9 = [self applySelectedAppearanceToButton:r8 selected:(r2 == 0) group:0];
    if (self->_scrubbing == 1) goto label_0x17563c;
    if (!r8) goto label_0x175648;

label_0x17562c: ;
    r10 = [(id)r8 transform];
    goto label_0x175654;

label_0x17563c: ;
    r11 = DY_SDK_CALL(CGAffineTransformMakeScale);
    if (r8) goto label_0x17562c;

label_0x175648: ;

label_0x175654: ;
    r12 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x90, &local_0x60);
    if ((r12 & 1)) goto label_0x1756c0;
    r13 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:&local_0x8];
    goto label_0x1755a4;
    return;

label_0x1756c0: ;
label_0x1756d0: ;
    return;
}

// [0x175700..0x1757bc]
- (NSInteger)indexAtPoint:(CGPoint)indexAtPoint {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal cond, v0;
    r1 = [self owner];
    r2 = [(id)r1 groups];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x175760;
    r4 = [self bottomMode];
    r5 = [self bounds];
    if (cond != 0) goto label_0x175768;
    goto label_0x175790;

label_0x175760: ;
    goto label_0x1757b4;

label_0x175768: ;
    r6 = [self bottomMode];

label_0x1757b4: ;
    return v0;

label_0x175790: ;
    return (NSInteger)DYVal();
}

// [0x1757bc..0x175850]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    self->_scrubbing = 1;
    r1 = [touchesBegan anyObject];
    r2 = [(id)r1 locationInView:self];
    r3 = [self indexAtPoint:self];
    if (((r3 >> 63) & 1)) goto label_0x175848;
    self->_scrubIndex = r3;
    r4 = [self updateButtonHighlight];
    self->_previewShown = 1;
    [self showPreviewForIndex:r3];
    return;

label_0x175848: ;
    return;
}

// [0x175850..0x1758dc]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    if (self->_scrubbing != 1) goto label_0x1758d8;
    r1 = [touchesMoved anyObject];
    r2 = [withEvent coalescedTouchesForTouch:r1];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1758c0;
    r4 = [(id)r2 lastObject];
    r5 = [self updateScrubWithTouch:r4];
    return;

label_0x1758d8: ;
    return;

label_0x1758c0: ;
    return;
}

// [0x1758dc..0x175988]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    if (self->_scrubbing != 1) goto label_0x175980;
    r1 = [touchesEnded anyObject];
    r2 = [(id)r1 locationInView:self];
    r3 = [self indexAtPoint:self];
    if (!((r3 >> 63) & 1)) goto label_0x175930;

label_0x175930: ;
    self->_scrubbing = 0;
    self->_previewShown = 0;
    self[v8] = -1;
    r4 = [self hidePreview];
    if (((self->_scrubIndex >> 63) & 1)) goto label_0x17596c;
    r5 = [self owner];
    r6 = [(id)r5 selectGroupAtIndex:self->_scrubIndex];

label_0x17596c: ;
    [self updateButtonHighlight];
    return;

label_0x175980: ;
    return;
}

// [0x175988..0x1759d0]
- (void)touchesCancelled:(id)touchesCancelled withEvent:(id)withEvent {
    DYVal r1;
    self->_scrubbing = 0;
    self->_previewShown = 0;
    self->_scrubIndex = -1;
    r1 = [self hidePreview];
    [self updateButtonHighlight];
    return;
}

// [0x1759d0..0x175a48]
- (void)updateScrubWithTouch:(id)touch {
    DYVal r1, r2, r3, r4, r5;
    r1 = [touch locationInView:self];
    r2 = [self indexAtPoint:self];
    if (((r2 >> 63) & 1)) goto label_0x175a40;
    if (r2 == self->_scrubIndex) goto label_0x175a24;
    self->_scrubIndex = r2;
    r3 = [[UISelectionFeedbackGenerator alloc] init];
    r4 = [(id)r3 selectionChanged];
    r5 = [self updateButtonHighlight];

label_0x175a24: ;
    if (self->_previewShown != 1) goto label_0x175a40;
    [self showPreviewForIndex:r2];
    return;

label_0x175a40: ;
    return;
}

// [0x175a48..0x176590]
- (void)showPreviewForIndex:(NSInteger)showPreviewForIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141;
    DYVal local_0x138, local_0x68, local_0x90, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v3, v5, v6, v7, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!self->_previewCard) goto label_0x175a90;
    if (self->_previewIndex == showPreviewForIndex) goto label_0x176574;

label_0x175a90: ;
    self[v8] = showPreviewForIndex;
    r1 = [self owner];
    r2 = [(id)r1 groups];
    if (((showPreviewForIndex >> 63) & 1)) goto label_0x176570;
    r3 = [(id)r2 count];
    if (showPreviewForIndex >= r3) goto label_0x176570;
    r4 = [(id)r2 objectAtIndexedSubscript:showPreviewForIndex];
    r5 = [self owner];
    r6 = [(id)r5 previewHostView];
    if (!r6) goto label_0x175b0c;
    goto label_0x175b50;

label_0x175b0c: ;
    r7 = [self owner];
    r8 = [(id)r7 performSelector:@selector(resolvedOverlayHostView)];
    if (!r8) goto label_0x175b38;
    goto label_0x175b4c;

label_0x175b38: ;
    r9 = [self window];
    if (!r9) goto label_0x176568;
    if (self->_previewCard) goto label_0x175c4c;
    r10 = [[UIView alloc] init];
    self->_previewCard = r10;
    r11 = [self->_previewCard setAlpha:0.0];
    r12 = [self->_previewCard layer];
    r13 = [(id)r12 setCornerRadius:24];
    r14 = [UIColor blackColor];
    r15 = [(id)r14 CGColor];
    r16 = [self->_previewCard layer];
    r17 = [(id)r16 setShadowColor:r15];
    r18 = [self->_previewCard layer];
    r19 = [(id)r18 setShadowOpacity:r15];
    r20 = [self->_previewCard layer];
    r21 = [(id)r20 setShadowRadius:r15];
    r22 = [self->_previewCard layer];
    r23 = [(id)r22 setShadowOffset:r15];
    r24 = [self->_previewCard setUserInteractionEnabled:0];
    r25 = [(id)r9 addSubview:self->_previewCard];

label_0x175c4c: ;
    r26 = [(id)v0 subviews];
    r27 = [(id)r26 copy];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0xf0 objects:&local_0x138 count:16];
    if (!r28) goto label_0x175cbc;

label_0x175c84: ;

label_0x175c88: ;
    if ((*v8) == (*v8)) goto label_0x175c98;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x175c98: ;
    r30 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r28) goto label_0x175c88;
    r31 = [(id)r27 countByEnumeratingWithState:&local_0xf0 objects:&local_0x138 count:16];
    if (r31) goto label_0x175c84;
    r32 = [(id)r9 traitCollection];
    r33 = [(id)r32 userInterfaceStyle];
    r34 = [TKKSConfig shared];
    r35 = [(id)r34 railSelectedStyle];
    if (r35 < 1) goto label_0x175d40;
    r36 = [UIColor clearColor];
    r37 = [self->_previewCard setBackgroundColor:r36];
    goto label_0x175d8c;

label_0x175d40: ;
    if (r36 != 2) goto label_0x175d60;
    goto label_0x175d6c;

label_0x175d60: ;

label_0x175d6c: ;
    r38 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r39 = [self->_previewCard setBackgroundColor:r38];

label_0x175d8c: ;
    r40 = [self->_previewCard layer];
    r41 = [(id)r40 setShadowOpacity:v2];
    r42 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 248, 220)];
    r43 = [(id)r42 layer];
    r44 = [(id)r43 setCornerRadius:24];
    r45 = [(id)r42 layer];
    r46 = [(id)r45 setCornerCurve:(*kCACornerCurveContinuous)];
    r47 = [(id)r42 setClipsToBounds:1];
    r48 = [(id)r42 setAutoresizingMask:18];
    if (r35 < 1) goto label_0x175e40;
    r49 = hook_or_fn_0x174418(r35, 0, 18);
    if (!r49) goto label_0x175e3c;
    r50 = [(id)r42 bounds];
    r51 = [(id)r49 setFrame:CGRectMake(24, 0.78, 248, 220)];
    r52 = [(id)r42 addSubview:r49];

label_0x175e40: ;
    r53 = [self->_previewCard addSubview:r42];
    r54 = [(id)r4 name];
    r55 = [UIColor colorWithDynamicProvider:__global_block_0x174888];
    r56 = hook_or_fn_0x174704(r54, r55, __global_block_0x174888);
    r57 = [(id)r56 setFrame:CGRectMake(16, 14, 168, 24)];
    r58 = [(id)r42 addSubview:r56];
    r59 = [(id)r4 unread];
    if (r59 < 1) goto label_0x175f34;
    r60 = [(id)r4 unread];
    r61 = hook_or_fn_0x174774(r60, r55, r56);
    r62 = [(id)r61 sizeThatFits:r56];
    r63 = [(id)r61 setFrame:CGRectMake((232 - 168), 14, 168, 20)];
    r64 = [(id)r61 layer];
    r65 = [(id)r64 setCornerRadius:10];
    r66 = [(id)r42 addSubview:r61];
    r67 = [[UIView alloc] initWithFrame:CGRectMake(16, 48, 216, 92)];
    r68 = [(id)r67 layer];
    r69 = [(id)r68 setCornerRadius:16];
    r70 = [(id)r67 layer];
    r71 = [(id)r70 setCornerCurve:(*kCACornerCurveContinuous)];
    r72 = [(id)r67 setClipsToBounds:1];
    r73 = [UIColor labelColor];
    r74 = [(id)r73 colorWithAlphaComponent:1];
    r75 = [(id)r67 setBackgroundColor:r74];
    r76 = [TKKSConfig shared];
    r77 = [(id)r4 groupId];
    r78 = [(id)r76 railCustomLabelForGroupId:r77];
    if (!r78) goto label_0x17601c;
    goto label_0x176048;

label_0x17601c: ;
    r79 = [(id)r4 name];
    r80 = hook_or_fn_0x1766f8(r79);
    r81 = [(id)r80 length];
    if (r35 < 1) goto label_0x176094;
    r82 = [UIColor colorWithDynamicProvider:__global_block_0x174888];
    goto label_0x1760ac;

label_0x176094: ;
    r83 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x1760ac: ;
    r84 = hook_or_fn_0x174704(r80, v0);
    r85 = [(id)r84 setTextAlignment:1];
    r86 = [(id)r67 bounds];
    r87 = [(id)r84 setFrame:CGRectMake(d0, d1, d2, d3)];
    r88 = [(id)r67 addSubview:r84];
    r89 = [(id)r42 addSubview:r67];
    r90 = [(id)r4 items];
    r91 = [(id)r90 count];
    r92 = [(id)r4 unread];
    r93 = [NSString stringWithFormat:@"%lu 个会话 · %ld 条未读"];
    r94 = [UIColor colorWithDynamicProvider:__global_block_0x174840];
    r95 = hook_or_fn_0x174704(r93, r94, __global_block_0x174840);
    r96 = [(id)r95 setFrame:CGRectMake(16, 148, 216, 18)];
    r97 = [(id)r42 addSubview:r95];
    r98 = [(id)r4 items];
    r99 = [(id)r98 count];

label_0x1761e8: ;
    if (((r99 < 2) ? r99 : 2) == 0) goto label_0x176448;
    r100 = [(id)r4 items];
    r101 = [(id)r100 objectAtIndexedSubscript:0];
    r102 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, 22, 22)];
    r103 = [(id)r102 setContentMode:2];
    r104 = [(id)r102 setClipsToBounds:1];
    r105 = [(id)r102 layer];
    r106 = [(id)r105 setCornerRadius:11];
    r107 = [UIColor colorWithWhite:1 alpha:v3];
    r108 = [(id)r102 setBackgroundColor:r107];
    r109 = [TKKSImageLoader shared];
    r110 = [(id)r101 avatarURL];
    r111 = [(id)r101 placeholderAvatar];
    r112 = [(id)r101 title];
    r113 = [(id)r109 loadURL:r110 placeholder:r111 title:r112 intoImageView:r102];
    r114 = [(id)r102 setFrame:CGRectMake(16, 0.25, 22, 22)];
    r115 = [(id)r42 addSubview:r102];
    r116 = [(id)r101 title];
    r117 = [(id)r101 subtitle];
    r118 = [NSString stringWithFormat:@"%@  %@"];
    r119 = [UIColor colorWithDynamicProvider:__global_block_0x174888];
    r120 = hook_or_fn_0x174704(r118, r119, __global_block_0x174888, r111);
    r121 = [(id)r120 setFrame:CGRectMake(46, (d9 + d11), 22, 18)];
    r122 = [(id)r42 addSubview:r120];
    r123 = [(id)r101 hasUnreadDot];
    r124 = [(id)r101 unreadCount];
    if (!((r117 > 0) ? r124 : r123)) goto label_0x17642c;
    r125 = [[UIView alloc] initWithFrame:CGRectMake(224, (d9 + d13), 7, 7)];
    r126 = [(id)r125 layer];
    r127 = [(id)r126 setCornerRadius:3.5];
    r128 = [UIColor systemRedColor];
    r129 = [(id)r125 setBackgroundColor:r128];
    r130 = [(id)r42 addSubview:r125];

label_0x17642c: ;
    goto label_0x1761e8;

label_0x176448: ;
    r131 = [(id)r9 bounds];
    r132 = [(id)r9 bounds];
    r133 = [r120[r125] setFrame:CGRectMake((((d3 - (d9 + 10)) * 0.5) + -30), 40, 248, d3)];
    r134 = [r120[r125] bounds];
    r135 = [(id)r42 setFrame:CGRectMake((((d3 - (d9 + 10)) * 0.5) + -30), 40, 248, d3)];
    r136 = [r120[r125] alpha];
    if ((((d3 - (d9 + 10)) * 0.5) + -30) <= 0.99) goto label_0x176538;
    r137 = DY_SDK_CALL(CGAffineTransformMakeScale, r136);
    r138 = [r120[r125] setTransform:&local_0x90];
    r139 = [UIView animateWithDuration:2 delay:&local_0x68 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x176538: ;
    r140 = [(id)r9 bringSubviewToFront:r120[r125]];
    r141 = [(id)r9 bringSubviewToFront:r120];

label_0x176574: ;
    if ((*stack_chk_guard) != v8) goto label_0x17658c;
    return;

label_0x17658c: ;

label_0x175b4c: ;
label_0x175b50: ;
label_0x175cbc: ;
label_0x175e3c: ;
label_0x175f34: ;
label_0x176048: ;
label_0x176568: ;
label_0x176570: ;
    return;
}

// [0x176590..0x1765cc]
- (void)layoutPreviewIfNeeded {
    if (!self->_previewCard) goto label_0x1765c8;
    if (self->_scrubbing != 1) goto label_0x1765c8;
    if (((self->_scrubIndex >> 63) & 1)) goto label_0x1765c8;
    [self showPreviewForIndex:self->_scrubIndex];
    return;

label_0x1765c8: ;
    return;
}

// [0x1765cc..0x176608]
- (void)hidePreview {
    DYVal r1;
    r1 = [self->_previewCard removeFromSuperview];
    self->_previewCard = 0;
    self->_previewIndex = -1;
    self->_previewShown = 0;
    return;
}

// [0x176608..0x176668]
- (void)removeFromSuperview {
    DYVal r1, r2;
    self->_scrubbing = 0;
    r1 = [self->_previewCard removeFromSuperview];
    self->_previewCard = 0;
    self->_previewIndex = -1;
    self->_previewShown = 0;
    r2 = [super removeFromSuperview];
    return;
}

// [0x176668..0x176684]
- (id)owner {
    return self->_owner;
}

// [0x176684..0x176694]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x176694..0x1766a0]
- (BOOL)bottomMode {
    return self->_bottomMode;
}

// [0x1766a0..0x1766ac]
- (void)setBottomMode:(BOOL)bottomMode {
    self->_bottomMode = bottomMode;
    return;
}

// [0x1766ac..0x1766b8]
- (BOOL)railOnLeft {
    return self->_railOnLeft;
}

// [0x1766b8..0x1766c4]
- (void)setRailOnLeft:(BOOL)railOnLeft {
    self->_railOnLeft = railOnLeft;
    return;
}

// [0x1766c4..0x1766f8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
