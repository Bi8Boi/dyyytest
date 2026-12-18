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
    return DYMsg(arg0, @selector(setEffect:), arg2);
}

// [0x1746b0..0x174704]
DYVal hook_or_fn_0x1746b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg0[0x28] != 1) goto label_0x1746dc;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    goto label_0x1746e0;

label_0x1746e0: ;
    r2 = DYMsg(arg0[0x20], @selector(cardView));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;

label_0x1746dc: ;
    return (DYVal)DYVal();
}

// [0x174704..0x174774] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x174704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setText:), arg0);
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg0, arg3);
    r4 = DYMsg(r1, @selector(setFont:), r3);
    r5 = DYMsg(r1, @selector(setTextColor:), arg1);
    r6 = DYMsg(r1, @selector(setLineBreakMode:), 4);
    return r1;
}

// [0x174774..0x174840] // Refs: NSString, UIColor
DYVal hook_or_fn_0x174774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (arg0 > 0x63) goto label_0x1747bc;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x1747c4;

label_0x1747bc: ;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r3 = hook_or_fn_0x174704(@"99+", r2);
    r4 = DYMsg(r3, @selector(setTextAlignment:), 1);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r6 = DYMsg(r3, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(r3, @selector(setClipsToBounds:), 1);
    r8 = DYMsg(r3, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 8);
    return r3;

label_0x1747c4: ;
    return (DYVal)DYVal();
}

// [0x174840..0x174888] // GlobalBlock struct @ 0x73f080 | Refs: UIColor
DYVal __global_block_invoke_0x174840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x174864;
    goto label_0x174874;

label_0x174864: ;

label_0x174874: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    return r2;
}

// [0x174888..0x1748d0] // GlobalBlock struct @ 0x73f060 | Refs: UIColor
DYVal __global_block_invoke_0x174888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x1748ac;
    goto label_0x1748bc;

label_0x1748ac: ;

label_0x1748bc: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    return r2;
}

// [0x1766f8..0x176748]
DYVal hook_or_fn_0x1766f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x176730;
    r2 = DYMsg(arg0, @selector(rangeOfComposedCharacterSequenceAtIndex:), 0);
    r3 = DYMsg(arg0, @selector(substringWithRange:), r2);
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
    r1 = DYMsg(arg0[0x20]->_previewCard, @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20]->_previewCard, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x17677c..0x1767a4]
DYVal hook_or_fn_0x17677c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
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
    r1 = DYMsg(arg1, @selector(isHidden));
    if ((r1 & 1)) goto label_0x1769fc;
    r2 = DYMsg(arg1, @selector(alpha));
    if (arg2 > 8) goto label_0x1769fc;
    if (d0 > 0.05) goto label_0x1769fc;
    r3 = DYMsg(arg1, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"DIInsLiquidGlassTabBarView");
    if ((r5 & 1)) goto label_0x176858;
    r6 = DYMsg(r4, @selector(isEqualToString:), @"TKKSLiquidDockBarView");
    if ((r6 & 1)) goto label_0x176858;
    r7 = DYMsg(r4, @selector(isEqualToString:), @"AWENormalModeTabBar");
    if (!r7) goto label_0x176970;
    r8 = DYMsg(arg1, @selector(bounds));
    r9 = DYMsg(arg1, @selector(convertRect:toView:), arg0[0x20], v30);
    if (d3 > 36) goto label_0x1769f8;
    if (d8 <= (arg0[0x38] * 0.65)) goto label_0x1769f8;
    r10 = DYMsg(r4, @selector(isEqualToString:), @"DIInsLiquidGlassTabBarView");
    if (!r10) goto label_0x1769e0;
    r11 = DYMsg(arg1, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r12) goto label_0x1769dc;

label_0x1768ec: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x1768fc;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x1768fc: ;
    r14 = DYMsg(v8[0], @selector(isHidden));
    if ((r14 & 1)) goto label_0x176954;
    r15 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d9) goto label_0x176954;
    r16 = DYMsg(v8[0], @selector(bounds));
    if (d3 < 40) goto label_0x176954;
    r17 = DYMsg(v8[0], @selector(bounds));
    if (d3 > 68) goto label_0x176954;
    r18 = DYMsg(v8[0], @selector(bounds));
    r19 = DYMsg(v8[0], @selector(convertRect:toView:), arg0[0x20], v3);
    if (d1 > (arg0[0x38] * d10)) goto label_0x1769d8;
    if ((0 + 1) < r12) goto label_0x1768f0;
    r20 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r20) goto label_0x1768ec;
    goto label_0x1769dc;
    r21 = DYMsg(arg1, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r22) goto label_0x1769d0;

label_0x176990: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1769a0;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = (arg0[0x30][0x8][0x28][0x10])(arg0[0x30][0x8][0x28], (*DYVal(v8))[0], (r11 + 1));
    if ((0 + 1) < r22) goto label_0x176994;
    r25 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r25) goto label_0x176990;
    goto label_0x1769f8;

label_0x1769d8: ;
    if (arg0[0x28][0x8][0x18] <= 0.0) goto label_0x1769f8;
    *(arg0[0x28][0x8] + 0x18) = d8;
    if (stack_chk_guard != arg0[0x28][0x8]) goto label_0x176a14;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailFloatingView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x174984;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSRailFloatingView *)(id)DYVal(r1))->_scrubIndex = -1;
    ((TKKSRailFloatingView *)(id)DYVal(r1))->_previewIndex = -1;
    r4 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), r2, v3);
    ((TKKSRailFloatingView *)(id)DYVal(r1))->_railGlass = r4;
    r5 = DYMsg(((TKKSRailFloatingView *)(id)DYVal(r1))->_railGlass, @selector(setInteractiveGlass:), 1);
    r6 = DYMsg(((TKKSRailFloatingView *)(id)DYVal(r1))->_railGlass, @selector(setUserInteractionEnabled:), 0);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSRailFloatingView *)(id)DYVal(r1))->_buttonViews = r7;
    r8 = DYMsg(r1, @selector(addSubview:), ((TKKSRailFloatingView *)(id)DYVal(r1))->_railGlass);

label_0x174984: ;
    return r1;
}

// [0x174990..0x174a14]
- (CGSize)railSizeForCount:(NSUInteger)railSizeForCount windowSize:(CGSize)windowSize {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(self, @selector(bottomMode));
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
    r1 = DYMsg(layoutInHost, @selector(bounds));
    if (d2 > 40) goto label_0x174db0;
    r2 = DYMsg(self, @selector(owner));
    r3 = DYMsg(r2, @selector(groups));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(self, @selector(railSizeForCount:windowSize:), r4, animated);
    r6 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, layoutInHost, r6, r4, animated);
    r8 = DYMsg(layoutInHost, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, r6, r4, animated);
    r10 = DYMsg(r9, @selector(isEqualToString:), @"TKKSMessageOverlayView");
    r11 = DYMsg(self, @selector(owner));
    if (!(r7 & 1)) goto label_0x174afc;
    if ((v26 & 1)) goto label_0x174b10;
    goto label_0x174b30;

label_0x174afc: ;
    r12 = DYMsg(v0, @selector(window));
    if (!(v26 & 1)) goto label_0x174aec;

label_0x174b10: ;
    if (!r12) goto label_0x174b1c;
    goto label_0x174b20;

label_0x174b1c: ;

label_0x174b20: ;
    r13 = DYMsg(v0, @selector(safeAreaInsets));
    r14 = DYMsg(self, @selector(bottomMode));
    if (!r14) goto label_0x174b78;
    r15 = hook_or_fn_0x45a55c(r14);
    if ((layoutInHost != r11) != 1) goto label_0x174cf8;
    if (!r15) goto label_0x174bf0;
    goto label_0x174cf8;
    r16 = DYMsg(self, @selector(railOnLeft));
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
    r17 = DYMsg(r12, @selector(bounds));
    g_data_0x73f0c8 = &local_0x40;
    (DYVal(&local_0x40[0x10]))(&local_0x40, r12, 0);
    return;
    r18 = __Block_object_dispose(&local_0x80, 8, 0);
    r19 = __Block_object_dispose(&local_0xb0, 8, 0);
    goto label_0x174cb8;

label_0x174cb4: ;

label_0x174cb8: ;
    if (!r12) goto label_0x174ce0;
    if (layoutInHost <= r12) goto label_0x174ce0;
    r20 = DYMsg(layoutInHost, @selector(convertPoint:fromView:), r12, v3);

label_0x174ce0: ;
    if (d13 > 120) goto label_0x174cf8;

label_0x174cf8: ;
    r21 = DYMsg(self, @selector(center));
    r22 = DYMsg(self, @selector(frame));
    r23 = DYCallSDK(CGRectIsEmpty, r22);
    r24 = DYMsg(self, @selector(setFrame:), CGRectMake((d10 - d8), 0.5, d2, d3));
    r25 = DYMsg(self, @selector(bounds));
    r26 = DYMsg(self->_railGlass, @selector(setFrame:), CGRectMake((d10 - d8), 0.5, d2, d3));
    r27 = DYMsg(self, @selector(rebuildButtons));
    r28 = DYMsg(self, @selector(layoutPreviewIfNeeded));
    if (!animated) goto label_0x174dac;
    if ((r23 & 1)) goto label_0x174dac;
    r29 = DYMsg(self, @selector(center));
    if (d11 == (d10 - d8)) goto label_0x174dac;
    r30 = DYMsg(self, @selector(center));
    r31 = DYMsg(self, @selector(setCenter:), v2);
    r32 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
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
    DYMsg(self, @selector(rebuildButtons));
    return;
}

// [0x174dd0..0x1750a0]
- (void)applySelectedAppearanceToButton:(id)applySelectedAppearanceToButton selected:(BOOL)selected group:(id)group {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v2, v3;
    double d3 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(railSelectedStyle));
    r3 = DYMsg(applySelectedAppearanceToButton, @selector(viewWithTag:), 901);
    if (!selected) goto label_0x174f54;
    if (r2 < 1) goto label_0x174f54;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(applySelectedAppearanceToButton, @selector(setBackgroundColor:), r4);
    if (!r3) goto label_0x174e6c;
    r6 = DYMsg(r3, @selector(accessibilityLabel));
    r7 = DYMsg(r6, @selector(integerValue));
    if (r7 == r2) goto label_0x174fa4;
    r8 = DYMsg(r3, @selector(removeFromSuperview));
    r9 = hook_or_fn_0x174418(r2, 0, r4, selected);
    if (!r9) goto label_0x174fa0;
    r10 = DYMsg(applySelectedAppearanceToButton, @selector(bounds));
    r11 = DYMsg(r9, @selector(setFrame:), CGRectMake(14, 0.78, group, d3));
    r12 = DYMsg(r9, @selector(setTag:), 901);
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r14 = DYMsg(r9, @selector(setAccessibilityLabel:), r13);
    r15 = DYMsg(r9, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderWidth:), 0.85);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174888);
    r18 = DYMsg(r17, @selector(colorWithAlphaComponent:), __global_block_0x174888);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(r9, @selector(layer));
    r21 = DYMsg(r20, @selector(setBorderColor:), r19);
    r22 = DYMsg(applySelectedAppearanceToButton, @selector(insertSubview:atIndex:), r9, 0);
    goto label_0x174fa0;
    r23 = DYMsg(r3, @selector(removeFromSuperview));
    r24 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    if (!selected) goto label_0x174f7c;
    goto label_0x174f84;

label_0x174f7c: ;

label_0x174f84: ;
    r25 = DYMsg(r24, @selector(colorWithAlphaComponent:), v2);
    r26 = DYMsg(applySelectedAppearanceToButton, @selector(setBackgroundColor:), r25);

label_0x174fa4: ;
    r27 = DYMsg(applySelectedAppearanceToButton, @selector(viewWithTag:), 902);
    r28 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, 902);
    if (!(r29 & 1)) goto label_0x17508c;
    r30 = DYMsg(r27, @selector(text));
    r31 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(length));
    if (r31 >= 2) goto label_0x17500c;
    goto label_0x175020;
    r32 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(length));

label_0x175020: ;
    r33 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r34 = DYMsg(r27, @selector(setFont:), r33);
    if (!selected) goto label_0x17506c;
    if (r2) goto label_0x17506c;
    r35 = DYMsg(objc_getClass("UIColor"), @selector(systemBackgroundColor));
    goto label_0x17507c;
    r36 = DYMsg(r35, @selector(colorWithDynamicProvider:), __global_block_0x174888);
    r37 = DYMsg(r27, @selector(setTextColor:), r36);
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
    r1 = DYMsg(self->_railGlass, @selector(contentView));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r4) goto label_0x175138;

label_0x175108: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x175118;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x175118: ;
    r6 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r4) goto label_0x17510c;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r7) goto label_0x175108;
    r8 = DYMsg(self->_buttonViews, @selector(removeAllObjects));
    r9 = DYMsg(self, @selector(owner));
    r10 = DYMsg(r9, @selector(groups));
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x1754d0;
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (self->_scrubbing != 1) goto label_0x1751b0;
    if (!((self->_scrubIndex >> 63) & 1)) goto label_0x1751d0;

label_0x1751b0: ;
    r13 = DYMsg(self, @selector(owner));
    r14 = DYMsg(r13, @selector(selectedIndex));
    r15 = DYMsg(self, @selector(bottomMode));
    r16 = DYMsg(self, @selector(bounds));
    r17 = DYMsg(r10, @selector(count));
    if (r17 < 2) goto label_0x17521c;
    r18 = DYMsg(r10, @selector(count));

label_0x17521c: ;
    r19 = DYMsg(r10, @selector(count));
    if (0 >= r19) goto label_0x1754cc;
    r20 = DYMsg(r10, @selector(objectAtIndexedSubscript:), 0);
    r21 = DYMsg(self, @selector(bottomMode));
    r22 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, 44, d3));
    r23 = DYMsg(r22, @selector(setUserInteractionEnabled:), 0);
    r24 = DYMsg(r22, @selector(layer));
    r25 = DYMsg(r24, @selector(setCornerRadius:), 14);
    r26 = DYMsg(r22, @selector(setClipsToBounds:), 0);
    r27 = DYMsg(r20, @selector(groupId));
    r28 = DYMsg(r12, @selector(railCustomIconForGroupId:), r27);
    if (!r28) goto label_0x175330;
    r29 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(9, 9, 26, 26));
    r30 = DYMsg(r29, @selector(setImage:), r28);
    r31 = DYMsg(r29, @selector(setContentMode:), 2);
    r32 = DYMsg(r29, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 6);
    r34 = DYMsg(r29, @selector(setClipsToBounds:), 1);
    r35 = DYMsg(r29, @selector(setTag:), 903);
    r36 = DYMsg(r22, @selector(addSubview:), r29);
    goto label_0x175410;

label_0x175330: ;
    r37 = DYMsg(r20, @selector(groupId));
    r38 = DYMsg(r12, @selector(railCustomLabelForGroupId:), r37);
    if (!r38) goto label_0x175364;
    goto label_0x175388;

label_0x175364: ;
    r39 = DYMsg(r20, @selector(name));
    r40 = hook_or_fn_0x1766f8(r39);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174888);
    r42 = hook_or_fn_0x174704(r40, r41, __global_block_0x174888);
    r43 = DYMsg(r42, @selector(setTag:), 902);
    r44 = DYMsg(r42, @selector(setNumberOfLines:), 2);
    r45 = DYMsg(r42, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r46 = DYMsg(r42, @selector(setMinimumScaleFactor:), 1);
    r47 = DYMsg(r42, @selector(setTextAlignment:), 1);
    r48 = DYMsg(r22, @selector(bounds));
    r49 = DYCallSDK(CGRectInset, r48, r41, 1);
    r50 = DYMsg(r42, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r51 = DYMsg(r22, @selector(addSubview:), r42);

label_0x175410: ;
    r52 = DYMsg(self, @selector(applySelectedAppearanceToButton:selected:group:), r22, (r14 == 0), r20);
    r53 = DYMsg(r20, @selector(unread));
    if (r53 < 1) goto label_0x17548c;
    r54 = DYMsg(r20, @selector(unread));
    r55 = hook_or_fn_0x174774(r54, r22, (r14 == 0));
    r56 = DYMsg(r55, @selector(sizeThatFits:), r22);
    r57 = DYMsg(r55, @selector(setFrame:), CGRectMake(((44 - d2) + d14), -5, d2, 16));
    r58 = DYMsg(r22, @selector(addSubview:), r55);
    r59 = DYMsg(self->_railGlass, @selector(contentView));
    r60 = DYMsg(r59, @selector(addSubview:), r22);
    r61 = DYMsg(self[r42], @selector(addObject:), r22);
    goto label_0x17523c;
    if (stack_chk_guard != 0) goto label_0x1754e4;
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
    r1 = DYMsg(self, @selector(owner));
    r2 = DYMsg(r1, @selector(selectedIndex));

label_0x175548: ;
    r3 = DYMsg(self, @selector(owner));
    r4 = DYMsg(r3, @selector(groups));

label_0x1755a4: ;
    r5 = DYMsg(self->_buttonViews, @selector(count));
    if (0 >= r5) goto label_0x1756d0;
    r6 = DYMsg(r4, @selector(count));
    if (0 >= r6) goto label_0x1755d8;
    r7 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x1755dc;

label_0x1755d8: ;

label_0x1755dc: ;
    r8 = DYMsg(self->_buttonViews, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(self, @selector(applySelectedAppearanceToButton:selected:group:), r8, (r2 == 0), 0);
    if (self->_scrubbing == 1) goto label_0x17563c;
    if (!r8) goto label_0x175648;

label_0x17562c: ;
    r10 = DYMsg(r8, @selector(transform));
    goto label_0x175654;

label_0x17563c: ;
    r11 = DYCallSDK(CGAffineTransformMakeScale);
    if (r8) goto label_0x17562c;

label_0x175648: ;

label_0x175654: ;
    r12 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x90, &local_0x60);
    if ((r12 & 1)) goto label_0x1756c0;
    r13 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, &local_0x8);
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
    r1 = DYMsg(self, @selector(owner));
    r2 = DYMsg(r1, @selector(groups));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x175760;
    r4 = DYMsg(self, @selector(bottomMode));
    r5 = DYMsg(self, @selector(bounds));
    if (cond != 0) goto label_0x175768;
    goto label_0x175790;

label_0x175760: ;
    goto label_0x1757b4;

label_0x175768: ;
    r6 = DYMsg(self, @selector(bottomMode));

label_0x1757b4: ;
    return v0;

label_0x175790: ;
    return (NSInteger)DYVal();
}

// [0x1757bc..0x175850]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4;
    self->_scrubbing = 1;
    r1 = DYMsg(touchesBegan, @selector(anyObject));
    r2 = DYMsg(r1, @selector(locationInView:), self);
    r3 = DYMsg(self, @selector(indexAtPoint:), self);
    if (((r3 >> 63) & 1)) goto label_0x175848;
    self->_scrubIndex = r3;
    r4 = DYMsg(self, @selector(updateButtonHighlight));
    self->_previewShown = 1;
    DYMsg(self, @selector(showPreviewForIndex:), r3);
    return;

label_0x175848: ;
    return;
}

// [0x175850..0x1758dc]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    if (self->_scrubbing != 1) goto label_0x1758d8;
    r1 = DYMsg(touchesMoved, @selector(anyObject));
    r2 = DYMsg(withEvent, @selector(coalescedTouchesForTouch:), r1);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1758c0;
    r4 = DYMsg(r2, @selector(lastObject));
    r5 = DYMsg(self, @selector(updateScrubWithTouch:), r4);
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
    r1 = DYMsg(touchesEnded, @selector(anyObject));
    r2 = DYMsg(r1, @selector(locationInView:), self);
    r3 = DYMsg(self, @selector(indexAtPoint:), self);
    if (!((r3 >> 63) & 1)) goto label_0x175930;

label_0x175930: ;
    self->_scrubbing = 0;
    self->_previewShown = 0;
    self[v8] = -1;
    r4 = DYMsg(self, @selector(hidePreview));
    if (((self->_scrubIndex >> 63) & 1)) goto label_0x17596c;
    r5 = DYMsg(self, @selector(owner));
    r6 = DYMsg(r5, @selector(selectGroupAtIndex:), self->_scrubIndex);

label_0x17596c: ;
    DYMsg(self, @selector(updateButtonHighlight));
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
    r1 = DYMsg(self, @selector(hidePreview));
    DYMsg(self, @selector(updateButtonHighlight));
    return;
}

// [0x1759d0..0x175a48]
- (void)updateScrubWithTouch:(id)touch {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(touch, @selector(locationInView:), self);
    r2 = DYMsg(self, @selector(indexAtPoint:), self);
    if (((r2 >> 63) & 1)) goto label_0x175a40;
    if (r2 == self->_scrubIndex) goto label_0x175a24;
    self->_scrubIndex = r2;
    r3 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(selectionChanged));
    r5 = DYMsg(self, @selector(updateButtonHighlight));

label_0x175a24: ;
    if (self->_previewShown != 1) goto label_0x175a40;
    DYMsg(self, @selector(showPreviewForIndex:), r2);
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
    r1 = DYMsg(self, @selector(owner));
    r2 = DYMsg(r1, @selector(groups));
    if (((showPreviewForIndex >> 63) & 1)) goto label_0x176570;
    r3 = DYMsg(r2, @selector(count));
    if (showPreviewForIndex >= r3) goto label_0x176570;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), showPreviewForIndex);
    r5 = DYMsg(self, @selector(owner));
    r6 = DYMsg(r5, @selector(previewHostView));
    if (!r6) goto label_0x175b0c;
    goto label_0x175b50;

label_0x175b0c: ;
    r7 = DYMsg(self, @selector(owner));
    r8 = DYMsg(r7, @selector(performSelector:), @selector(resolvedOverlayHostView));
    if (!r8) goto label_0x175b38;
    goto label_0x175b4c;

label_0x175b38: ;
    r9 = DYMsg(self, @selector(window));
    if (!r9) goto label_0x176568;
    if (self->_previewCard) goto label_0x175c4c;
    r10 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_previewCard = r10;
    r11 = DYMsg(self->_previewCard, @selector(setAlpha:), 0.0);
    r12 = DYMsg(self->_previewCard, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerRadius:), 24);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(self->_previewCard, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowColor:), r15);
    r18 = DYMsg(self->_previewCard, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowOpacity:), r15);
    r20 = DYMsg(self->_previewCard, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowRadius:), r15);
    r22 = DYMsg(self->_previewCard, @selector(layer));
    r23 = DYMsg(r22, @selector(setShadowOffset:), r15);
    r24 = DYMsg(self->_previewCard, @selector(setUserInteractionEnabled:), 0);
    r25 = DYMsg(r9, @selector(addSubview:), self->_previewCard);

label_0x175c4c: ;
    r26 = DYMsg(v0, @selector(subviews));
    r27 = DYMsg(r26, @selector(copy));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x138, 16);
    if (!r28) goto label_0x175cbc;

label_0x175c84: ;

label_0x175c88: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x175c98;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x175c98: ;
    r30 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r28) goto label_0x175c88;
    r31 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x138, 16);
    if (r31) goto label_0x175c84;
    r32 = DYMsg(r9, @selector(traitCollection));
    r33 = DYMsg(r32, @selector(userInterfaceStyle));
    r34 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r35 = DYMsg(r34, @selector(railSelectedStyle));
    if (r35 < 1) goto label_0x175d40;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r37 = DYMsg(self->_previewCard, @selector(setBackgroundColor:), r36);
    goto label_0x175d8c;

label_0x175d40: ;
    if (r36 != 2) goto label_0x175d60;
    goto label_0x175d6c;

label_0x175d60: ;

label_0x175d6c: ;
    r38 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r39 = DYMsg(self->_previewCard, @selector(setBackgroundColor:), r38);

label_0x175d8c: ;
    r40 = DYMsg(self->_previewCard, @selector(layer));
    r41 = DYMsg(r40, @selector(setShadowOpacity:), v2);
    r42 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 248, 220));
    r43 = DYMsg(r42, @selector(layer));
    r44 = DYMsg(r43, @selector(setCornerRadius:), 24);
    r45 = DYMsg(r42, @selector(layer));
    r46 = DYMsg(r45, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r47 = DYMsg(r42, @selector(setClipsToBounds:), 1);
    r48 = DYMsg(r42, @selector(setAutoresizingMask:), 18);
    if (r35 < 1) goto label_0x175e40;
    r49 = hook_or_fn_0x174418(r35, 0, 18);
    if (!r49) goto label_0x175e3c;
    r50 = DYMsg(r42, @selector(bounds));
    r51 = DYMsg(r49, @selector(setFrame:), CGRectMake(24, 0.78, 248, 220));
    r52 = DYMsg(r42, @selector(addSubview:), r49);

label_0x175e40: ;
    r53 = DYMsg(self->_previewCard, @selector(addSubview:), r42);
    r54 = DYMsg(r4, @selector(name));
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174888);
    r56 = hook_or_fn_0x174704(r54, r55, __global_block_0x174888);
    r57 = DYMsg(r56, @selector(setFrame:), CGRectMake(16, 14, 168, 24));
    r58 = DYMsg(r42, @selector(addSubview:), r56);
    r59 = DYMsg(r4, @selector(unread));
    if (r59 < 1) goto label_0x175f34;
    r60 = DYMsg(r4, @selector(unread));
    r61 = hook_or_fn_0x174774(r60, r55, r56);
    r62 = DYMsg(r61, @selector(sizeThatFits:), r56);
    r63 = DYMsg(r61, @selector(setFrame:), CGRectMake((232 - 168), 14, 168, 20));
    r64 = DYMsg(r61, @selector(layer));
    r65 = DYMsg(r64, @selector(setCornerRadius:), 10);
    r66 = DYMsg(r42, @selector(addSubview:), r61);
    r67 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 48, 216, 92));
    r68 = DYMsg(r67, @selector(layer));
    r69 = DYMsg(r68, @selector(setCornerRadius:), 16);
    r70 = DYMsg(r67, @selector(layer));
    r71 = DYMsg(r70, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r72 = DYMsg(r67, @selector(setClipsToBounds:), 1);
    r73 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r74 = DYMsg(r73, @selector(colorWithAlphaComponent:), 1);
    r75 = DYMsg(r67, @selector(setBackgroundColor:), r74);
    r76 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r77 = DYMsg(r4, @selector(groupId));
    r78 = DYMsg(r76, @selector(railCustomLabelForGroupId:), r77);
    if (!r78) goto label_0x17601c;
    goto label_0x176048;

label_0x17601c: ;
    r79 = DYMsg(r4, @selector(name));
    r80 = hook_or_fn_0x1766f8(r79);
    r81 = DYMsg(r80, @selector(length));
    if (r35 < 1) goto label_0x176094;
    r82 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174888);
    goto label_0x1760ac;

label_0x176094: ;
    r83 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x1760ac: ;
    r84 = hook_or_fn_0x174704(r80, v0);
    r85 = DYMsg(r84, @selector(setTextAlignment:), 1);
    r86 = DYMsg(r67, @selector(bounds));
    r87 = DYMsg(r84, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r88 = DYMsg(r67, @selector(addSubview:), r84);
    r89 = DYMsg(r42, @selector(addSubview:), r67);
    r90 = DYMsg(r4, @selector(items));
    r91 = DYMsg(r90, @selector(count));
    r92 = DYMsg(r4, @selector(unread));
    r93 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 个会话 · %ld 条未读");
    r94 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174840);
    r95 = hook_or_fn_0x174704(r93, r94, __global_block_0x174840);
    r96 = DYMsg(r95, @selector(setFrame:), CGRectMake(16, 148, 216, 18));
    r97 = DYMsg(r42, @selector(addSubview:), r95);
    r98 = DYMsg(r4, @selector(items));
    r99 = DYMsg(r98, @selector(count));

label_0x1761e8: ;
    if (((r99 < 2) ? DYVal(r99 ) : DYVal(2)) == 0) goto label_0x176448;
    r100 = DYMsg(r4, @selector(items));
    r101 = DYMsg(r100, @selector(objectAtIndexedSubscript:), 0);
    r102 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 22, 22));
    r103 = DYMsg(r102, @selector(setContentMode:), 2);
    r104 = DYMsg(r102, @selector(setClipsToBounds:), 1);
    r105 = DYMsg(r102, @selector(layer));
    r106 = DYMsg(r105, @selector(setCornerRadius:), 11);
    r107 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r108 = DYMsg(r102, @selector(setBackgroundColor:), r107);
    r109 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r110 = DYMsg(r101, @selector(avatarURL));
    r111 = DYMsg(r101, @selector(placeholderAvatar));
    r112 = DYMsg(r101, @selector(title));
    r113 = DYMsg(r109, @selector(loadURL:placeholder:title:intoImageView:), r110, r111, r112, r102);
    r114 = DYMsg(r102, @selector(setFrame:), CGRectMake(16, 0.25, 22, 22));
    r115 = DYMsg(r42, @selector(addSubview:), r102);
    r116 = DYMsg(r101, @selector(title));
    r117 = DYMsg(r101, @selector(subtitle));
    r118 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  %@");
    r119 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174888);
    r120 = hook_or_fn_0x174704(r118, r119, __global_block_0x174888, r111);
    r121 = DYMsg(r120, @selector(setFrame:), CGRectMake(46, (d9 + d11), 22, 18));
    r122 = DYMsg(r42, @selector(addSubview:), r120);
    r123 = DYMsg(r101, @selector(hasUnreadDot));
    r124 = DYMsg(r101, @selector(unreadCount));
    if (!((r117 > 0) ? DYVal(r124 ) : DYVal(r123))) goto label_0x17642c;
    r125 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(224, (d9 + d13), 7, 7));
    r126 = DYMsg(r125, @selector(layer));
    r127 = DYMsg(r126, @selector(setCornerRadius:), 3.5);
    r128 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r129 = DYMsg(r125, @selector(setBackgroundColor:), r128);
    r130 = DYMsg(r42, @selector(addSubview:), r125);

label_0x17642c: ;
    goto label_0x1761e8;

label_0x176448: ;
    r131 = DYMsg(r9, @selector(bounds));
    r132 = DYMsg(r9, @selector(bounds));
    r133 = DYMsg(r120[r125], @selector(setFrame:), CGRectMake((((d3 - (d9 + 10)) * 0.5) + -30), 40, 248, d3));
    r134 = DYMsg(r120[r125], @selector(bounds));
    r135 = DYMsg(r42, @selector(setFrame:), CGRectMake((((d3 - (d9 + 10)) * 0.5) + -30), 40, 248, d3));
    r136 = DYMsg(r120[r125], @selector(alpha));
    if ((((d3 - (d9 + 10)) * 0.5) + -30) <= 0.99) goto label_0x176538;
    r137 = DYCallSDK(CGAffineTransformMakeScale, r136);
    r138 = DYMsg(r120[r125], @selector(setTransform:), &local_0x90);
    r139 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x68, 0, v5, v6, v7, 0x5c0000);

label_0x176538: ;
    r140 = DYMsg(r9, @selector(bringSubviewToFront:), r120[r125]);
    r141 = DYMsg(r9, @selector(bringSubviewToFront:), r120);

label_0x176574: ;
    if (stack_chk_guard != v8) goto label_0x17658c;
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
    DYMsg(self, @selector(showPreviewForIndex:), self->_scrubIndex);
    return;

label_0x1765c8: ;
    return;
}

// [0x1765cc..0x176608]
- (void)hidePreview {
    DYVal r1;
    r1 = DYMsg(self->_previewCard, @selector(removeFromSuperview));
    self->_previewCard = 0;
    self->_previewIndex = -1;
    self->_previewShown = 0;
    return;
}

// [0x176608..0x176668]
- (void)removeFromSuperview {
    DYVal r1, r2;
    self->_scrubbing = 0;
    r1 = DYMsg(self->_previewCard, @selector(removeFromSuperview));
    self->_previewCard = 0;
    self->_previewIndex = -1;
    self->_previewShown = 0;
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailFloatingView")), @selector(removeFromSuperview));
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


@end
