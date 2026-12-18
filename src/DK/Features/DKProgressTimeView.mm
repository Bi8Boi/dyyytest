// ============================================================================
//  DKProgressTimeView.mm
//  Subsystem : DK / Features
//  Hierarchy : DKProgressTimeView : UIView
//  Layout    : Binary Class @ 0x87ff58 | Instance Size: 56 bytes
//  Members   : 7 ivars, 7 properties, 16 methods, 56 helper/hook funcs
//  Pref Keys : DYInsPlaybackAllBottomBarsMode, DYInsProgressHide, DYInsProgressPlayedOnly, DYInsProgressTimeStyle, DYInsRelatedBarOffset, DYInsSearchCameraMode, DYInsSearchRemoveAllRanks, DYInsSearchRemoveGuess (+1 more)
//  Class Refs: AWEDPlayerProgressContainerView, AWEDProgressCoreContainer, AWEDProgressCoreDataID, AWEFeedProgressSlider, CALayer, DIXFeedBottomOverlay, DKPadTimeInsets, NSArray (+20 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x007cb0..0x007f34] // Keys: DYInsProgressPlayedOnly | Refs: CALayer, UIView
DYVal hook_or_fn_0x007cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x140, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DKPrefBool(@"DYInsProgressPlayedOnly", v30, arg2, arg3);
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x007d58;

label_0x007d20: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x007d30;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x007d30: ;
    r5 = hook_or_fn_0x02d0ac(v8[0]);
    if ((0 + 1) < r3) goto label_0x007d24;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (r6) goto label_0x007d20;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(sliderRightView), &local_0x80, (v29 - 0xf0));
    if (!(r7 & 1)) goto label_0x007d88;
    r8 = [(id)arg0 sliderRightView];
    goto label_0x007d8c;

label_0x007d88: ;
    r9 = hook_or_fn_0x02d0ac(0);
    if (g_data_0x88c0f0 != -1) goto label_0x007f14;
    r10 = [(id)g_data_0x88c0e8 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (!r10) goto label_0x007e54;

label_0x007dd8: ;
    if ((*v8) == g_data_0x88c000) goto label_0x007de8;
    r11 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88c0e8);

label_0x007de8: ;
    r12 = [(id)arg0 valueForKey:v8[0]];
    r13 = [CALayer class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, v8[0]);
    if (!(r14 & 1)) goto label_0x007e20;
    r15 = [(id)r12 setHidden:r1];
    if ((0 + 1) < r10) goto label_0x007ddc;
    goto label_0x007e44;
    if (r13 != 1) goto label_0x007f30;
    r16 = DY_SDK_CALL(objc_begin_catch, r12, r13, r1);
    r17 = DY_SDK_CALL(objc_end_catch, r16, r13, r1);
    goto label_0x007e24;
    r18 = [(id)g_data_0x88c0e8 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (r18) goto label_0x007dd8;
    r19 = [(id)arg0 layer];
    r20 = [(id)r19 sublayers];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (!r21) goto label_0x007ef8;

label_0x007e98: ;
    if ((*v8) == (*v8)) goto label_0x007ea8;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);
    r23 = [(*v8)[0] delegate];
    r24 = [UIView class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24);
    if ((r25 & 1)) goto label_0x007ee0;
    r26 = [(*v8)[0] setHidden:r1];
    if ((0 + 1) < r21) goto label_0x007e9c;
    r27 = [(id)r20 countByEnumeratingWithState:&local_0x0 objects:&local_0xc0 count:16];
    if (r27) goto label_0x007e98;
    if ((*stack_chk_guard) != (*v8)) goto label_0x007f2c;
    return arg0;

label_0x007f14: ;
    r28 = DY_SDK_CALL(dispatch_once, 0x88c0f0, __global_block_0x007f34);
    goto label_0x007db0;

label_0x007f2c: ;

label_0x007f30: ;
    r29 = __Unwind_Resume();

label_0x007d24: ;
label_0x007d58: ;
label_0x007d8c: ;
label_0x007db0: ;
label_0x007ddc: ;
label_0x007e20: ;
label_0x007e24: ;
label_0x007e44: ;
label_0x007e54: ;
label_0x007e9c: ;
label_0x007ea8: ;
label_0x007ee0: ;
label_0x007ef8: ;
    return (DYVal)DYVal();
}

// [0x007f34..0x007f4c] // GlobalBlock struct @ 0x739368
DYVal __global_block_invoke_0x007f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88c0e8 = @[@"_sliderLeftLayer", @"_bufferLayer", @"_thumbContainerLayer", @"_thumbLayer"];
    return g_data_0x88c0e8;
}

// [0x008868..0x00889c] // Keys: DYInsProgressHide, DYInsProgressPlayedOnly
DYVal hook_or_fn_0x008868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DKPrefBool(@"DYInsProgressPlayedOnly", arg1, arg2, arg3);
    if (!r1) goto label_0x008894;
    r2 = hook_or_fn_0x02c5e4(@"DYInsProgressHide", arg1, arg2, arg3);

label_0x008894: ;
    return v0;
}

// [0x00889c..0x0088c4] // Keys: DYInsProgressTimeStyle
DYVal hook_or_fn_0x00889c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c590(@"DYInsProgressTimeStyle", arg1, arg2, arg3);
    return (((r1 - 1) < 5) ? r1 : 0);
}

// [0x0088c4..0x008910]
DYVal hook_or_fn_0x0088c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88c178 != -1) goto label_0x0088f8;

label_0x0088e0: ;
    return g_data_0x88c170;

label_0x0088f8: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88c178, __global_block_0x008910);
    goto label_0x0088e0;
    return (DYVal)DYVal();
}

// [0x008910..0x00894c] // GlobalBlock struct @ 0x7393e8 | Refs: UIFont
DYVal __global_block_invoke_0x008910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [UIFont monospacedDigitSystemFontOfSize:arg2 weight:arg3];
    g_data_0x88c170 = r1;
    return g_data_0x88c170;
}

// [0x00894c..0x0089d4] // Refs: NSString
DYVal hook_or_fn_0x00894c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2;
    if (arg0 > 0xe0f) goto label_0x00899c;
    goto label_0x0089c0;

label_0x00899c: ;

label_0x0089c0: ;
    r1 = [(id)v0 stringWithFormat:v2];
    return r1;
}

// [0x0089d4..0x008ac8] // Refs: NSAttributedString, NSDictionary, UIColor
DYVal hook_or_fn_0x0089d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v2, v3;
    if (g_data_0x88c168 != -1) goto label_0x008aac;

label_0x008a04: ;
    r1 = hook_or_fn_0x0088c4([NSAttributedString alloc]);
    r2 = [UIColor colorWithWhite:v2 alpha:v3];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r4 = [[NSAttributedString alloc] initWithString:arg0 attributes:r3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x008ac4;
    return r4;

label_0x008aac: ;
    r5 = DY_SDK_CALL(dispatch_once, 0x88c168, __global_block_0x00927c);
    goto label_0x008a04;

label_0x008ac4: ;
    return (DYVal)DYVal();
}

// [0x008ac8..0x00907c] // Refs: DKPadTimeInsets, NSNumber, UIDevice
DYVal hook_or_fn_0x008ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v2, v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = UIDevice.currentDevice;
    r2 = [(id)r1 userInterfaceIdiom];
    if (!arg0) goto label_0x008b50;
    if (r2 != 1) goto label_0x008b50;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd70, v30, arg3);
    r4 = [(id)arg0 superview];
    r5 = [(id)arg0 translatesAutoresizingMaskIntoConstraints];
    if (!(r5 & 1)) goto label_0x008b58;
    goto label_0x008ca0;
    goto label_0x008f5c;

label_0x008b58: ;
    r6 = [(id)r4 constraints];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r7) goto label_0x008c8c;

label_0x008b94: ;
    if ((*v8) == (*v8)) goto label_0x008ba4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x008ba4: ;
    r9 = [v8[0] isActive];
    if (!r9) goto label_0x008c14;
    r10 = [v8[0] firstItem];
    if (r10 != arg0) goto label_0x008c10;
    r11 = [v8[0] secondItem];
    if (r11 != r4) goto label_0x008c0c;
    r12 = [v8[0] relation];
    if (r12) goto label_0x008c0c;
    r13 = [v8[0] multiplier];
    if (d0 == d9) goto label_0x008c20;
    if ((0 + 1) < r7) goto label_0x008b98;
    goto label_0x008c7c;
    r14 = [v8[0] firstAttribute];
    r15 = [v8[0] secondAttribute];
    if (r14 != r15) goto label_0x008c74;
    r16 = [v8[0] firstAttribute];
    if (r16 != 1) goto label_0x008c54;

label_0x008c54: ;
    r17 = [v8[0] firstAttribute];
    if (r17 != 2) goto label_0x008c14;
    goto label_0x008c10;

label_0x008c74: ;
    goto label_0x008c14;
    r18 = [(id)r6 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r18) goto label_0x008b94;
    goto label_0x008c90;

label_0x008c8c: ;

label_0x008ca0: ;
    if (!r3) goto label_0x008df8;
    r19 = [(id)r3 left];
    if (r19 == r18) goto label_0x008cd0;
    goto label_0x008d00;

label_0x008cd0: ;
    r20 = [(id)r3 right];
    if (d8 == 0.0) goto label_0x008df8;
    r21 = [(id)r3 left];
    if (!r21) goto label_0x008d74;
    r22 = [(id)r3 left];
    r23 = [(id)r22 constant];
    r24 = [(id)r3 lastLeft];
    if (d9 <= 0.001) goto label_0x008d74;
    r25 = [(id)r3 baseLeft];
    r26 = [(id)r3 left];
    r27 = [(id)r26 setConstant:v2];

label_0x008d74: ;
    r28 = [(id)r3 right];
    if (!r28) goto label_0x008de4;
    r29 = [(id)r3 right];
    r30 = [(id)r29 constant];
    r31 = [(id)r3 lastRight];
    if (d9 <= 0.001) goto label_0x008de4;
    r32 = [(id)r3 baseRight];
    r33 = [(id)r3 right];
    r34 = [(id)r33 setConstant:v2];
    r35 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd70, 0, 1);

label_0x008df8: ;
    if (d8 ls 0.0) goto label_0x008f44;
    if (!(r18 != 0)) goto label_0x008f44;
    if (!arg1) goto label_0x008e34;
    if (!0) goto label_0x008f44;
    r36 = [0 inset];
    if (d0 > 0.001) goto label_0x008e84;
    goto label_0x008f44;

label_0x008e34: ;
    if (0) goto label_0x008e84;
    r37 = [DKPadTimeInsets new];
    r38 = [(id)r37 setLeft:r18];
    r39 = [(id)r37 setRight:(0 + 1)];
    r40 = [(id)r18 constant];
    r41 = [(id)r37 setLastLeft:(0 + 1)];
    r42 = [(id)r37 setBaseLeft:(0 + 1)];
    r43 = [(0 + 1) constant];
    r44 = [(id)r37 setLastRight:(0 + 1)];
    r45 = [(id)r37 setBaseRight:(0 + 1)];
    r46 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd70, r37, 1);
    r47 = [(id)r18 constant];
    r48 = [(id)r37 lastLeft];
    if (d0 > 0.001) goto label_0x008eac;
    r49 = [(id)r18 constant];
    r50 = [(id)r37 setBaseLeft:r37];
    r51 = [(0 + 1) constant];
    r52 = [(id)r37 lastRight];
    if (d0 > 0.001) goto label_0x008ecc;
    r53 = [(0 + 1) constant];
    r54 = [(id)r37 setBaseRight:r37];

label_0x008ecc: ;
    r55 = [(id)r37 baseLeft];
    r56 = [(id)r37 setLastLeft:v2];
    r57 = [(id)r37 baseRight];
    r58 = [(id)r37 setLastRight:v2];
    r59 = [(id)r37 setInset:v2];
    r60 = [(id)r18 constant];
    r61 = [(id)r37 lastLeft];
    if (((d8 + d0) - d8) > d10) goto label_0x008f20;
    r62 = [(id)r37 lastLeft];
    r63 = [(id)r18 setConstant:v2];
    r64 = [(0 + 1) constant];
    r65 = [(id)r37 lastRight];
    if (((d8 + d0) - d8) > d10) goto label_0x008f44;
    r66 = [(id)r37 lastRight];
    r67 = [(0 + 1) setConstant:v2];
    if (((r18 != 0) & 1)) goto label_0x009064;

label_0x008f5c: ;
    r68 = hook_or_fn_0x00912c(arg0);
    r69 = hook_or_fn_0x00916c(r68);
    if (!r69) goto label_0x009060;
    r70 = DY_SDK_CALL(objc_getAssociatedObject, r69, g_data_0x88b190);
    r71 = [(id)r70 doubleValue];
    if (d9 != d8) goto label_0x008fc0;
    r72 = DY_SDK_CALL(objc_setAssociatedObject, r69, g_data_0x88b198, 0, 1);
    goto label_0x009060;

label_0x008fc0: ;
    r73 = DY_SDK_CALL(objc_getAssociatedObject);
    if ((arg1 & 1)) goto label_0x00905c;
    if (!r73) goto label_0x008fe4;
    r74 = [(id)r73 doubleValue];
    if (d0 == d8) goto label_0x00905c;

label_0x008fe4: ;
    r75 = [NSNumber numberWithDouble:d0];
    r76 = DY_SDK_CALL(objc_setAssociatedObject, r69, g_data_0x88b198, r75, 1);
    *&local_0x30 = /* weak */ arg0;
    r77 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x70, r75, 1);
    if ((*stack_chk_guard) != &hook_or_fn_0x0091b8) goto label_0x009078;
    return arg0;

label_0x009078: ;

label_0x008b50: ;
label_0x008b98: ;
label_0x008c0c: ;
label_0x008c10: ;
label_0x008c14: ;
label_0x008c20: ;
label_0x008c7c: ;
label_0x008c90: ;
label_0x008d00: ;
label_0x008de4: ;
label_0x008e84: ;
label_0x008eac: ;
label_0x008f20: ;
label_0x008f44: ;
label_0x00905c: ;
label_0x009060: ;
label_0x009064: ;
    return (DYVal)DYVal();
}

// [0x00907c..0x00912c] // Refs: NSDictionary
DYVal hook_or_fn_0x00907c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x00894c(arg0, v30, arg2, arg3);
    r2 = [(id)r1 length];
    if (0x88b7b8[((r2 < 31) ? r2 : 31)] hi 0.0) goto label_0x009110;
    r3 = hook_or_fn_0x0088c4(r2, v30, arg2, arg3);
    r4 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r5 = [(id)r1 sizeWithAttributes:r4];
    0x88b7b8[((r2 < 31) ? r2 : 31)] = (d0 + 8);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x009128;
    return r1;

label_0x009128: ;

label_0x009110: ;
    return (DYVal)DYVal();
}

// [0x00912c..0x00916c] // Refs: AWEDProgressCoreContainer
DYVal hook_or_fn_0x00912c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [(id)arg0 progressSliderDelegate];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(NSClassFromString, @"AWEDProgressCoreContainer"), arg2, arg3);
    return ((cond != 0) ? r1 : 0);
}

// [0x00916c..0x0091b8]
DYVal hook_or_fn_0x00916c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(edc), arg2, arg3);
    if (!(r1 & 1)) goto label_0x0091a4;
    r2 = [(id)arg0 edc];
    goto label_0x0091a8;

label_0x0091a4: ;
    return 0;

label_0x0091a8: ;
    return (DYVal)DYVal();
}

// [0x0091b8..0x00927c]
DYVal hook_or_fn_0x0091b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x00912c(*(arg0 + 0x20), arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(stateChangeContainer), arg2, arg3);
    if (!(r2 & 1)) goto label_0x009208;
    r3 = [(id)r1 stateChangeContainer];
    goto label_0x00920c;

label_0x009208: ;

label_0x00920c: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(reapplyCurrentStateAppearance));
    if (!(r4 & 1)) goto label_0x009224;
    r5 = [0 reapplyCurrentStateAppearance];

label_0x009224: ;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(chapterContainer));
    if (!(r6 & 1)) goto label_0x00924c;
    r7 = [(id)r1 chapterContainer];
    goto label_0x009250;

label_0x00924c: ;

label_0x009250: ;
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(progressTimingViewDidLayoutSubviews));
    if (!(r8 & 1)) goto label_0x009268;
    r9 = [0 progressTimingViewDidLayoutSubviews];
    return r1;

label_0x009268: ;
    return (DYVal)DYVal();
}

// [0x00927c..0x0092f4] // GlobalBlock struct @ 0x7393c8 | Refs: NSShadow, UIColor
DYVal __global_block_invoke_0x00927c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSShadow new];
    g_data_0x88c160 = r1;
    r2 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r3 = [(id)g_data_0x88c160 setShadowColor:r2];
    r4 = [(id)g_data_0x88c160 setShadowOffset:r2];
    return [(id)g_data_0x88c160 setShadowBlurRadius:r2];
}

// [0x0092f4..0x0092f8]
DYVal hook_or_fn_0x0092f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refresh];
}

// [0x0092f8..0x009300]
DYVal hook_or_fn_0x0092f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg1[0x20];
}

// [0x009300..0x009308]
DYVal hook_or_fn_0x009300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x00943c..0x0094d4]
DYVal hook_or_fn_0x00943c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v23, v30;
    r1 = (g_data_0x88c108)(arg0, arg1, v30, arg3);
    r2 = [(id)arg0 progressSlider];
    r3 = [(id)r2 superview];
    r4 = hook_or_fn_0x009ad4(r3, arg1, v30, arg3);
    r5 = [(id)arg0 videoDuration];
    r6 = [(id)r4 setElapsed:v23 total:arg3];
    return r2;
}

// [0x0094d4..0x00954c]
DYVal hook_or_fn_0x0094d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88c110)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 progressSlider];
    r3 = [(id)r2 superview];
    r4 = hook_or_fn_0x009ad4(r3, arg1, arg2, arg3);
    r5 = [(id)r4 setWakeup:(arg2 == 2)];
    return r2;
}

// [0x00954c..0x0096ac] // Refs: AWEDProgressCoreDataID, NSNumber
DYVal hook_or_fn_0x00954c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    double d0 = 0.0;
    r1 = (g_data_0x88c120)(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(edc), arg2, arg3);
    if (!(r2 & 1)) goto label_0x00968c;
    r3 = [(id)arg0 edc];
    if (!r3) goto label_0x009684;
    r4 = hook_or_fn_0x00889c(r3, @selector(edc), arg2, arg3);
    if (r4 != 1) goto label_0x009658;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEDProgressCoreDataID"), @selector(progressStatusVideoDuration), arg2, arg3);
    if (!(r5 & 1)) goto label_0x009624;
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, @selector(sharedDataOfID:), arg2, arg3);
    if (!(r6 & 1)) goto label_0x009624;
    r7 = [DY_SDK_CALL(NSClassFromString, @"AWEDProgressCoreDataID") progressStatusVideoDuration];
    r8 = [(id)r3 sharedDataOfID:r7];
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, @selector(doubleValue), r7, arg3);
    if (!(r9 & 1)) goto label_0x009620;
    r10 = [(id)r8 doubleValue];
    if (d0 > 0.0) goto label_0x009698;

label_0x009624: ;
    r11 = DY_SDK_CALL(objc_getAssociatedObject, r3, g_data_0x88b188);
    r12 = [(id)r11 integerValue];
    r13 = hook_or_fn_0x00907c(r12, g_data_0x88b188);

label_0x009658: ;
    r14 = [NSNumber numberWithDouble:d0];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b190, r14, 1);

label_0x00968c: ;
    return v0;

label_0x009698: ;
    goto label_0x009644;

label_0x009620: ;
label_0x009644: ;
label_0x009684: ;
    return (DYVal)DYVal();
}

// [0x0096ac..0x009700]
DYVal hook_or_fn_0x0096ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88c130)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 superview];
    r3 = hook_or_fn_0x009ad4(r2, arg1, arg2, arg3);
    r4 = [(id)r3 layoutLabels];
    return r2;
}

// [0x009700..0x009754]
DYVal hook_or_fn_0x009700(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88c138)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 superview];
    r3 = hook_or_fn_0x009ad4(r2, arg1, arg2, arg3);
    r4 = [(id)r3 syncVisibility];
    return r2;
}

// [0x009754..0x0097a8]
DYVal hook_or_fn_0x009754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88c140)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 superview];
    r3 = hook_or_fn_0x009ad4(r2, arg1, arg2, arg3);
    r4 = [(id)r3 syncVisibility];
    return r2;
}

// [0x0097a8..0x009854]
DYVal hook_or_fn_0x0097a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v3;
    double d8 = 0.0;
    r1 = (g_data_0x88c148)(arg0, arg1, arg2, arg3);
    if (d8 == 0.0) goto label_0x0097e0;
    return r1;

label_0x0097e0: ;
    r2 = [(id)arg0 superview];
    r3 = hook_or_fn_0x009ad4(r2);
    if (!r3) goto label_0x009848;
    r4 = hook_or_fn_0x00912c(arg0);
    r5 = [(id)r4 videoDuration];
    r6 = [(id)r3 setElapsed:0 total:v3];

label_0x009848: ;
    return r3;
}

// [0x009854..0x00988c]
DYVal hook_or_fn_0x009854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x00889c(arg0, arg1, arg2, arg3);
    if (r1 != 1) goto label_0x009878;
    return r1;

label_0x009878: ;
    return (g_data_0x88c158)(arg0, arg1, g_data_0x88c158);
}

// [0x00988c..0x0098f8] // GlobalBlock struct @ 0x739388 | Keys: DYInsProgressTimeStyle
DYVal __global_block_invoke_0x00988c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsProgressTimeStyle", @"显示视频时长", @[@"关闭", @"两端", @"右端 · 上方", @"右端 · 下方", @"两端 · 上方", @"两端 · 下方"], arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"显示视频时长", @[@"关闭", @"两端", @"右端 · 上方", @"右端 · 下方", @"两端 · 上方", @"两端 · 下方"], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0098f8, @[@"关闭", @"两端", @"右端 · 上方", @"右端 · 下方", @"两端 · 上方", @"两端 · 下方"], arg3);
    return r1;
}

// [0x0098f8..0x0098fc] // GlobalBlock struct @ 0x7393a8
DYVal __global_block_invoke_0x0098f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0098fc(arg0, arg1, arg2, arg3);
}

// [0x0098fc..0x00997c]
DYVal hook_or_fn_0x0098fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88c0f8 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x009960;

label_0x009934: ;
    if ((*v8) == g_data_0x88c000) goto label_0x009944;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x00997c((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x009938;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x009934;
    r6 = hook_or_fn_0x4d1078(r1, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x009978;
    return r6;

label_0x009978: ;

label_0x009938: ;
label_0x009944: ;
label_0x009960: ;
    return (DYVal)DYVal();
}

// [0x00997c..0x009ad4] // Refs: DKProgressTimeView
DYVal hook_or_fn_0x00997c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v23;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x009ad4(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x008868(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0099b8;
    r3 = hook_or_fn_0x00889c(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x009a70;

label_0x0099b8: ;
    r4 = hook_or_fn_0x009afc(arg0);
    if (!r4) goto label_0x009a70;
    if (r1) goto label_0x009a50;
    r5 = [(id)arg0 bounds];
    r6 = [[DKProgressTimeView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a140, r6, 1);
    r8 = [(id)arg0 addSubview:r6];
    r9 = [(id)r6 setSlider:r4];
    r10 = hook_or_fn_0x00912c(r4, g_data_0x88a140, r4, 1);
    r11 = [(id)r10 lastProgressDuration];
    r12 = [(id)r10 videoDuration];
    r13 = [(id)r6 setElapsed:v23 total:1];
    r14 = [(id)r6 setSlider:r4];
    r15 = [(id)arg0 bounds];
    r16 = [(id)r6 setFrame:CGRectMake(0.0, (d0 / 1000), d2, d3)];
    r17 = [(id)r6 syncVisibility];
    r18 = [(id)r6 refresh];
    goto label_0x009ac0;

label_0x009a70: ;
    if (!r6) goto label_0x009ac4;
    r19 = [(id)r6 removeFromSuperview];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a140, 0, 1);
    r21 = [(id)r6 slider];
    if (!r21) goto label_0x009ac4;
    r22 = [(id)r6 slider];
    r23 = [(id)r6 wakeup];
    r24 = hook_or_fn_0x008ac8(r22, r23, 0, 1);
    return arg0;

label_0x009a50: ;
label_0x009ac0: ;
label_0x009ac4: ;
    return (DYVal)DYVal();
}

// [0x009ad4..0x009afc]
DYVal hook_or_fn_0x009ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg0) goto label_0x009af8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a140, arg2, arg3);

label_0x009af8: ;
    return v0;
}

// [0x009afc..0x009b9c] // Refs: AWEFeedProgressSlider
DYVal hook_or_fn_0x009afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x009b70;

label_0x009b40: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x009b50;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r4 & 1)) goto label_0x009b78;
    if ((0 + 1) < r2) goto label_0x009b44;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x009b40;

label_0x009b70: ;
    goto label_0x009b7c;
    if ((*stack_chk_guard) != v8) goto label_0x009b98;
    return 0;

label_0x009b98: ;

label_0x009b44: ;
label_0x009b50: ;
label_0x009b78: ;
label_0x009b7c: ;
    return (DYVal)DYVal();
}

// [0x009b9c..0x009cb8] // Refs: AWEDPlayerProgressContainerView
DYVal hook_or_fn_0x009b9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x00889c(arg0, v30, arg2, arg3);
    if (r1 != 4) goto label_0x009c90;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x009c04;
    r3 = hook_or_fn_0x009afc(arg0, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"), arg2, arg3);
    goto label_0x009c80;
    r4 = [(id)arg0 superview];
    r5 = [(id)r4 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x009c7c;

label_0x009c34: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x009c44;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if (!(r8 & 1)) goto label_0x009c68;
    r9 = hook_or_fn_0x009afc((*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if (r9) goto label_0x009c88;
    if ((0 + 1) < r6) goto label_0x009c38;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x009c34;

label_0x009c7c: ;

label_0x009c80: ;
    goto label_0x009c90;
    if ((*stack_chk_guard) != v8) goto label_0x009cb4;
    return v30;

label_0x009cb4: ;

label_0x009c04: ;
label_0x009c38: ;
label_0x009c44: ;
label_0x009c68: ;
label_0x009c88: ;
label_0x009c90: ;
    return (DYVal)DYVal();
}

// [0x009cbc..0x00a448] // Keys: DYInsPlaybackAllBottomBarsMode, DYInsRelatedBarOffset | Refs: DIXFeedBottomOverlay, NSHashTable, NSValue, UIApplication
DYVal hook_or_fn_0x009cbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91;
    DYVal local_0x10, local_0x140, local_0x50, local_0x90, local_0xc0;
    DYVal stack_chk_guard, v2, v3, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d14 = 0.0, d15 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x02c6b4(arg0, v30, arg2, arg3);
    r2 = [(id)arg0 accessibilityLabel];
    r3 = [(id)r2 isEqualToString:@"bottom"];
    if (!r1) goto label_0x009d38;
    r4 = [(id)r1 bottomContainerView];
    if (((r4 == arg0) & 1)) goto label_0x009d3c;
    goto label_0x009d48;

label_0x009d38: ;
    if (!0) goto label_0x009d4c;
    r5 = hook_or_fn_0x01d768(arg0);
    if (!r1) goto label_0x009d4c;

label_0x009d4c: ;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd71);
    if (!(0 & 1)) goto label_0x009e38;
    if (g_data_0x88c180) goto label_0x009d9c;
    r7 = [NSHashTable weakObjectsHashTable];
    g_data_0x88c180 = r7;
    r8 = [(id)g_data_0x88c180 addObject:arg0];
    r9 = [(id)arg0 isHidden];
    if ((r9 & 1)) goto label_0x009dd8;
    r10 = [(id)arg0 alpha];
    if (d0 < 0.05) goto label_0x009dd8;
    r11 = hook_or_fn_0x02d268(arg0, 0x88bd71, arg0);
    if (d0 < 0.05) goto label_0x009dd8;
    r12 = [(id)arg0 bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, 0x88bd71, arg0);
    if (d0 >= 16) goto label_0x00a134;

label_0x009dd8: ;

label_0x009ddc: ;
    r14 = hook_or_fn_0x0283d4(@"DYInsRelatedBarOffset");
    r15 = hook_or_fn_0x44d0c8(r14);
    if (!(r15 & 1)) goto label_0x009e58;

label_0x009dfc: ;
    if (d8 ls 0.5) goto label_0x009f48;
    if (d8 == 0.5) goto label_0x009fd0;
    r16 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r17 = hook_or_fn_0x02cf4c(arg0, &local_0x90);
    goto label_0x009fc4;

label_0x009e38: ;
    if (!r6) goto label_0x00a104;
    r18 = hook_or_fn_0x02cf4c(arg0, &local_0x90);
    r19 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd71, 0, 1);
    goto label_0x00a104;

label_0x009e58: ;
    r20 = hook_or_fn_0x4509b4();
    if (!0) goto label_0x009dfc;
    if ((r20 & 1)) goto label_0x009dfc;
    r21 = hook_or_fn_0x020708(r20);
    if (!r21) goto label_0x009dfc;
    r22 = [(id)arg0 nextResponder];
    if (!r22) goto label_0x00a150;

label_0x009e9c: ;
    r23 = [UIViewController class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23);
    if (!(r24 & 1)) goto label_0x009f28;
    r25 = [(id)r22 class];
    r26 = DY_SDK_CALL(NSStringFromClass, r25, r23);
    r27 = [(id)r26 containsString:@"AwemeDetail"];
    if ((r27 & 1)) goto label_0x00a120;
    r28 = [(id)r26 containsString:@"IMDetail"];
    if ((r28 & 1)) goto label_0x00a120;
    r29 = [(id)r26 containsString:@"DetailTableViewController"];
    if ((r29 & 1)) goto label_0x00a120;
    r30 = [(id)r26 containsString:@"SearchDetail"];
    if ((r30 & 1)) goto label_0x00a120;
    r31 = [(id)r26 isEqualToString:@"AWEFeedTableViewController"];
    if ((r31 & 1)) goto label_0x00a14c;
    r32 = [(id)r26 isEqualToString:@"AWENormalModeTabBarController"];
    if ((r32 & 1)) goto label_0x00a150;

label_0x009f28: ;
    r33 = [(id)r22 nextResponder];
    if (!r33) goto label_0x00a150;
    goto label_0x009e9c;

label_0x009f48: ;
    if (!arg0) goto label_0x009f68;
    r34 = [(id)arg0 transform];
    goto label_0x009f6c;

label_0x009f68: ;
    if (d8 != 0.5) goto label_0x009f7c;
    if (!(0 & 1)) goto label_0x009fd0;
    r35 = hook_or_fn_0x02cf4c(arg0, &local_0x90);
    if (!arg0) goto label_0x009fc0;
    r36 = [(id)arg0 transform];
    if (CGAffineTransformIdentity[0x20] <= -2) goto label_0x009fc0;
    r37 = [(id)arg0 setTransform:&local_0x90];

label_0x009fc0: ;

label_0x009fc4: ;
    r38 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd71, 1);

label_0x009fd0: ;
    r39 = [(id)arg0 superview];
    if (!r39) goto label_0x00a104;
    r40 = [(id)arg0 frame];
    r41 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd72);
    if (!r41) goto label_0x00a028;
    r42 = [(id)r41 CGRectValue];
    if (d0 <= 0.5) goto label_0x00a100;

label_0x00a028: ;
    r43 = [NSValue valueWithCGRect:v2];
    r44 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd72, r43, 1);
    r45 = [(id)arg0 superview];
    r46 = hook_or_fn_0x006e90(r45, 0x88bd72, r43, 1);
    if (!DY_SDK_CALL(NSClassFromString, @"DIXFeedBottomOverlay")) goto label_0x00a100;
    r47 = [(id)arg0 superview];
    r48 = [(id)r47 subviews];
    r49 = [(id)r48 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (!r49) goto label_0x00a0fc;

label_0x00a0bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x00a0cc;
    r50 = DY_SDK_CALL(objc_enumerationMutation, r48);

label_0x00a0cc: ;
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"DIXFeedBottomOverlay"));
    if (!(r51 & 1)) goto label_0x00a0e4;
    r52 = [v8[0] setNeedsLayout];
    if ((0 + 1) < r49) goto label_0x00a0c0;
    r53 = [(id)r48 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (r53) goto label_0x00a0bc;
    if ((*stack_chk_guard) != v8) goto label_0x00a444;
    return arg0;
    goto label_0x009dfc;

label_0x00a134: ;
    r54 = hook_or_fn_0x02c5e4(@"DYInsPlaybackAllBottomBarsMode");
    goto label_0x009ddc;
    r55 = [(id)arg0 superview];
    if (!r55) goto label_0x009dfc;
    r56 = [(id)arg0 window];
    if (!r56) goto label_0x00a1b0;

label_0x00a18c: ;
    r57 = [(id)arg0 window];
    if (r57 == r56) goto label_0x00a238;
    goto label_0x00a28c;
    r58 = UIApplication.sharedApplication;
    r59 = [(id)r58 windows];
    r60 = [(id)r59 countByEnumeratingWithState:&local_0x50 objects:&local_0x140 count:16];
    if (!r60) goto label_0x00a230;

label_0x00a1f4: ;
    if ((*v8) == (*v8)) goto label_0x00a204;
    r61 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x00a204: ;
    r62 = [v8[0] isKeyWindow];
    if ((r62 & 1)) goto label_0x00a3c8;
    if ((0 + 1) < r60) goto label_0x00a1f8;
    r63 = [(id)r59 countByEnumeratingWithState:&local_0x50 objects:&local_0x140 count:16];
    if (r63) goto label_0x00a1f4;
    goto label_0x00a3d4;

label_0x00a238: ;
    r64 = [(id)arg0 superview];
    r65 = [(id)arg0 superview];
    r66 = [(id)r65 bounds];
    r67 = [(id)r64 convertRect:v8[0] toView:v3];
    r68 = DY_SDK_CALL(CGRectGetMinY, r64, v8[0]);
    r69 = [v8[0] bounds];
    r70 = DY_SDK_CALL(CGRectGetHeight, r69, v8[0]);

label_0x00a29c: ;
    r71 = [(id)arg0 superview];
    r72 = [(id)r71 bounds];
    r73 = DY_SDK_CALL(CGRectGetHeight, r72);
    r74 = [(id)arg0 bounds];
    r75 = DY_SDK_CALL(CGRectGetWidth, r74);
    r76 = [(id)arg0 bounds];
    r77 = DY_SDK_CALL(CGRectGetHeight, r76);
    r78 = [(id)arg0 center];
    r79 = [(id)arg0 center];
    r80 = DY_SDK_CALL(CGRectGetMaxY, r79);
    if (!1) goto label_0x00a328;
    if (!(d0 <= 2.5)) goto label_0x00a328;
    r81 = [(id)arg0 superview];
    r82 = [(id)r81 convertRect:v8[0] toView:v3];
    r83 = DY_SDK_CALL(CGRectGetMaxY, r82, v8[0]);

label_0x00a328: ;
    if (!(d0 <= 2.5)) goto label_0x00a3c0;
    if (d14 < 400) goto label_0x00a3c0;
    if (!1) goto label_0x00a364;
    r84 = [v8[0] safeAreaInsets];
    goto label_0x00a36c;

label_0x00a364: ;

label_0x00a36c: ;
    r85 = hook_or_fn_0x45a55c();
    if (d10 <= (((d15 - d1) + -4) + 2)) goto label_0x00a3c0;
    if (d11 <= ((d14 - d1) + 2)) goto label_0x00a3c0;
    goto label_0x009dfc;
    if (v8[0]) goto label_0x00a18c;

label_0x00a3d4: ;
    r86 = [1[0xbd0] sharedApplication];
    r87 = [(id)r86 windows];
    r88 = [(id)r87 firstObject];
    if (r88) goto label_0x00a18c;
    r89 = UIScreen.mainScreen;
    r90 = [(id)r89 bounds];
    r91 = DY_SDK_CALL(CGRectGetHeight, r90);
    goto label_0x00a29c;

label_0x00a444: ;

label_0x009d3c: ;
label_0x009d48: ;
label_0x009d9c: ;
label_0x009f6c: ;
label_0x009f7c: ;
label_0x00a0c0: ;
label_0x00a0e4: ;
label_0x00a0fc: ;
label_0x00a100: ;
label_0x00a104: ;
label_0x00a120: ;
label_0x00a14c: ;
label_0x00a150: ;
label_0x00a1b0: ;
label_0x00a1f8: ;
label_0x00a230: ;
label_0x00a28c: ;
label_0x00a3c0: ;
label_0x00a3c8: ;
    return (DYVal)DYVal();
}

// [0x00a524..0x00a550]
DYVal hook_or_fn_0x00a524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c190)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x01dce4(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x007144(arg0, arg1, arg2, arg3);
}

// [0x00a550..0x00a57c]
DYVal hook_or_fn_0x00a550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c198)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x01dce4(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x007144(arg0, arg1, arg2, arg3);
}

// [0x00a57c..0x00a5a4]
DYVal hook_or_fn_0x00a57c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c1a0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x007144(arg0, arg1, arg2, arg3);
}

// [0x00a5a4..0x00a5cc]
DYVal hook_or_fn_0x00a5a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c1a8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x007144(arg0, arg1, arg2, arg3);
}

// [0x00a5cc..0x00a600]
DYVal hook_or_fn_0x00a5cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c1b0)(arg0, arg1, arg2, arg3);
    if (!(arg2 & 1)) goto label_0x00a5f4;
    return r1;

label_0x00a5f4: ;
    return hook_or_fn_0x007144(arg0);
}

// [0x00a600..0x00a640]
DYVal hook_or_fn_0x00a600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = (g_data_0x88c1b8)(arg0, arg1, &local_0x0, arg3);
    r2 = hook_or_fn_0x007144(arg0, arg1, &local_0x0, arg3);
    return r2;
}

// [0x00a640..0x00a67c] // Keys: DYInsSearchCameraMode
DYVal hook_or_fn_0x00a640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c5e4(@"DYInsSearchCameraMode", arg1, arg2, arg3);
    if (r1 != 2) goto label_0x00a668;
    return 0;

label_0x00a668: ;
    return (g_data_0x88c1c8)(arg0, arg1, g_data_0x88c1c8);
}

// [0x00a67c..0x00a6ac]
DYVal hook_or_fn_0x00a67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c1d8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00a7c0(r1, arg1, arg2, arg3);
    return r1;
}

// [0x00a6ac..0x00a6e8]
DYVal hook_or_fn_0x00a6ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88c1e0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00a754(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x00a7c0(r2, arg1, arg2, arg3);
    return r2;
}

// [0x00a6e8..0x00a718]
DYVal hook_or_fn_0x00a6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c1f0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00a7c0(r1, arg1, arg2, arg3);
    return r1;
}

// [0x00a718..0x00a754]
DYVal hook_or_fn_0x00a718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88c1f8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00a754(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x00a7c0(r2, arg1, arg2, arg3);
    return r2;
}

// [0x00a754..0x00a7c0] // Refs: UIView
DYVal hook_or_fn_0x00a754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(class_getInstanceVariable, r1, "_scanButton", arg2, arg3);
    if (!r2) goto label_0x00a794;
    r3 = DY_SDK_CALL(object_getIvar, arg0, r2, arg2, arg3);
    goto label_0x00a798;

label_0x00a794: ;

label_0x00a798: ;
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r4);
    return ((cond != 0) ? 0 : 0);
}

// [0x00a7c0..0x00a7f8] // Keys: DYInsSearchCameraMode
DYVal hook_or_fn_0x00a7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x02c5e4(@"DYInsSearchCameraMode", arg1, arg2, arg3);
    r2 = [(id)arg0 bounds];
    r3 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x00a7f8..0x00a9e0] // Refs: NSString, NSURLComponents
DYVal hook_or_fn_0x00a7f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x00a8e8;
    r3 = [NSURLComponents componentsWithString:arg0];
    r4 = [(id)arg1 stringByAppendingString:@"/template.js"];
    r5 = [(id)r3 path];
    r6 = [(id)r5 lastPathComponent];
    r7 = [(id)r6 isEqualToString:@"template.js"];
    if (!r7) goto label_0x00a8f0;
    r8 = [(id)r3 path];
    r9 = [(id)r8 stringByDeletingLastPathComponent];
    r10 = [(id)r9 lastPathComponent];
    r11 = [(id)r10 isEqualToString:arg1];
    if (!(r11 & 1)) goto label_0x00a8f8;
    goto label_0x00a9b8;

label_0x00a8e8: ;
    goto label_0x00a9c0;
    r12 = [(id)r3 queryItems];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r13) goto label_0x00a9b0;

label_0x00a928: ;
    if ((*v8) == (*v8)) goto label_0x00a938;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x00a938: ;
    r15 = [v8[0] name];
    r16 = [(id)r15 isEqualToString:@"bundle"];
    if (!(r16 & 1)) goto label_0x00a984;
    r17 = [v8[0] value];
    r18 = [(id)r17 isEqualToString:r4];
    if ((r18 & 1)) goto label_0x00a9a4;
    goto label_0x00a988;
    if ((0 + 1) < r13) goto label_0x00a92c;
    r19 = [(id)r12 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r19) goto label_0x00a928;
    goto label_0x00a9a8;

label_0x00a9a4: ;

label_0x00a9a8: ;
    goto label_0x00a9b4;

label_0x00a9b0: ;
    if ((*stack_chk_guard) != v8) goto label_0x00a9dc;
    return 0;

label_0x00a9dc: ;

label_0x00a8f0: ;
label_0x00a8f8: ;
label_0x00a92c: ;
label_0x00a984: ;
label_0x00a988: ;
label_0x00a9b4: ;
label_0x00a9b8: ;
label_0x00a9c0: ;
    return (DYVal)DYVal();
}

// [0x00a9e0..0x00aac4] // Refs: NSDictionary
DYVal hook_or_fn_0x00a9e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00aa54;
    r3 = [(id)arg0 objectForKeyedSubscript:@"abParams"];
    r4 = hook_or_fn_0x00aac4(r3, r1, @"abParams", arg3);
    r5 = [(id)r4 objectForKeyedSubscript:@"search_transfer_v2_page_conf"];
    if (!r5) goto label_0x00aa5c;
    goto label_0x00aaa8;

label_0x00aa54: ;
    goto label_0x00aab4;

label_0x00aa5c: ;
    r6 = [(id)arg0 objectForKeyedSubscript:@"settings"];
    r7 = hook_or_fn_0x00aac4(r6, @"settings");
    r8 = [(id)r7 objectForKeyedSubscript:@"search_transfer_v2_page_conf"];
    return (r8 != 0);

label_0x00aaa8: ;
label_0x00aab4: ;
    return (DYVal)DYVal();
}

// [0x00aac4..0x00ab00] // Refs: NSDictionary
DYVal hook_or_fn_0x00aac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : NSDictionary0__struct);
}

// [0x00ab00..0x00ab84] // Keys: DYInsSearchRemoveAllRanks, DYInsSearchRemoveGuess, DYInsSearchRemoveHistory | Refs: NSMutableSet
DYVal hook_or_fn_0x00ab00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSMutableSet set];
    r2 = DKPrefBool(@"DYInsSearchRemoveHistory", arg1, arg2, arg3);
    if (!r2) goto label_0x00ab40;
    r3 = [(id)r1 addObject:@"history"];

label_0x00ab40: ;
    r4 = DKPrefBool(@"DYInsSearchRemoveGuess");
    if (!r4) goto label_0x00ab5c;
    r5 = [(id)r1 addObject:@"guessSearch"];

label_0x00ab5c: ;
    r6 = DKPrefBool(@"DYInsSearchRemoveAllRanks");
    if (!r6) goto label_0x00ab78;
    r7 = [(id)r1 addObject:@"billboard"];

label_0x00ab78: ;
    return r1;
}

// [0x00ab84..0x00ad40] // Refs: NSDictionary, NSJSONSerialization, NSString
DYVal hook_or_fn_0x00ab84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x00abc4;
    r3 = hook_or_fn_0x00ad40(arg0, arg1, v30, arg3);
    goto label_0x00ad14;

label_0x00abc4: ;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x00ad14;
    r6 = [(id)arg0 hasPrefix:@"{"];
    if ((r6 & 1)) goto label_0x00ac14;
    r7 = [(id)arg0 stringByRemovingPercentEncoding];
    r8 = [(id)r7 dataUsingEncoding:4];
    if ((r6 & 1)) goto label_0x00ac30;

label_0x00ac30: ;
    if (!r8) goto label_0x00ac64;
    r9 = [NSJSONSerialization JSONObjectWithData:r8 options:0 error:0];
    r10 = hook_or_fn_0x00aac4(r9, r8, 0);
    goto label_0x00ac68;
    r11 = hook_or_fn_0x00ad40(NSDictionary0__struct, arg1, r8, 0);
    if (r11 == NSDictionary0__struct) goto label_0x00acc0;
    r12 = [NSJSONSerialization dataWithJSONObject:r11 options:0 error:0];
    if (!r12) goto label_0x00acc0;
    r13 = [[NSString alloc] initWithData:r12 encoding:4];
    if (!r6) goto label_0x00accc;
    goto label_0x00acf8;
    goto label_0x00ad00;

label_0x00accc: ;
    if (g_data_0x88c208 != -1) goto label_0x00ad28;

label_0x00acdc: ;
    r14 = [(id)r13 stringByAddingPercentEncodingWithAllowedCharacters:g_data_0x88c200];
    return r14;

label_0x00ad28: ;
    r15 = DY_SDK_CALL(dispatch_once, 0x88c208, __global_block_0x00aeb8);
    goto label_0x00acdc;

label_0x00ac14: ;
label_0x00ac64: ;
label_0x00ac68: ;
label_0x00acc0: ;
label_0x00acf8: ;
label_0x00ad00: ;
label_0x00ad14: ;
    return (DYVal)DYVal();
}

// [0x00ad40..0x00aeb8] // Refs: NSArray
DYVal hook_or_fn_0x00ad40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0;
    r1 = [(id)arg0 objectForKeyedSubscript:@"pageComponents"];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"pageComponents", arg3);
    if (!(r3 & 1)) goto label_0x00ae84;
    r4 = [(id)r1 count];
    if (0 >= r4) goto label_0x00ae60;
    r5 = [(id)r1 objectAtIndexedSubscript:0];
    r6 = hook_or_fn_0x00aac4(r5, r2, 0, arg3);
    r7 = [(id)r6 objectForKeyedSubscript:@"key"];
    r8 = [(id)arg1 containsObject:r7];
    if (!r8) goto label_0x00ae50;
    r9 = [(id)r6 objectForKeyedSubscript:@"show"];
    r10 = [(id)r9 isEqual:kCFBooleanFalse];
    if (!(r10 & 1)) goto label_0x00ae28;
    goto label_0x00ae54;
    r11 = [(id)r6 mutableCopy];
    r12 = [(id)r11 setObject:kCFBooleanFalse forKeyedSubscript:@"show"];
    if (r12) goto label_0x00ae44;
    r13 = [(id)r1 mutableCopy];

label_0x00ae44: ;
    r14 = [(id)v0 setObject:r11 atIndexedSubscript:0];
    goto label_0x00adac;

label_0x00ae60: ;
    if (!v0) goto label_0x00ae90;
    r15 = [@"show" mutableCopy];
    r16 = [(id)r15 setObject:v0 forKeyedSubscript:@"pageComponents"];
    goto label_0x00ae9c;
    goto label_0x00aea0;

label_0x00ae90: ;
    return @"show";

label_0x00adac: ;
label_0x00ae28: ;
label_0x00ae50: ;
label_0x00ae54: ;
label_0x00ae84: ;
label_0x00ae9c: ;
label_0x00aea0: ;
    return (DYVal)DYVal();
}

// [0x00aeb8..0x00aef4] // GlobalBlock struct @ 0x739438 | Refs: NSCharacterSet
DYVal __global_block_invoke_0x00aeb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSCharacterSet characterSetWithCharactersInString:@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.!~*'()"];
    g_data_0x88c200 = r1;
    return g_data_0x88c200;
}

// [0x00aef4..0x00af80]
DYVal hook_or_fn_0x00aef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] objectForKeyedSubscript:arg1];
    r2 = hook_or_fn_0x00aac4(r1, arg1, arg1, arg3);
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 setObject:arg3 forKeyedSubscript:arg2];
    r5 = [arg0[0x20] setObject:r3 forKeyedSubscript:arg1];
    *(arg0[0x28][0x8] + 0x18) = 1;
    return r3;
}

// [0x00af80..0x00af9c]
DYVal hook_or_fn_0x00af80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
}

// [0x00af9c..0x00afbc]
DYVal hook_or_fn_0x00af9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

#pragma mark - @implementation DKProgressTimeView

@implementation DKProgressTimeView

// [0x007f4c..0x007fc8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x007fbc;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setAccessibilityElementsHidden:1];
    r4 = [UILabel new];
    r1->_leadingLabel = r4;
    r5 = [UILabel new];
    r1->_trailingLabel = r5;
    r6 = [(id)r1 addSubview:r1->_leadingLabel];
    r7 = [(id)r1 addSubview:r1->_trailingLabel];

label_0x007fbc: ;
    return r1;
}

// [0x007fc8..0x008098]
- (void)setElapsed:(NSInteger)elapsed total:(NSInteger)total {
    DYVal r1, r2, r3, r4, r5;
    DYVal v25, v26, v30;
    if (elapsed == self[v25]) goto label_0x008090;
    if (total == self[v26]) goto label_0x00807c;
    r1 = [self slider];
    r2 = hook_or_fn_0x00912c(r1, v30, elapsed, total);
    r3 = hook_or_fn_0x00916c(r2, v30, elapsed, total);
    if (!r3) goto label_0x008078;
    r4 = [NSNumber numberWithInteger:total];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r3, g_data_0x88b188, r4, 1);

label_0x00807c: ;
    self[v25] = elapsed;
    self[v26] = total;
    [self refresh];
    return;

label_0x008090: ;
    return;

label_0x008078: ;
    return;
}

// [0x008098..0x008110]
- (void)setWakeup:(BOOL)wakeup {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v6;
    if (self->_wakeup == wakeup) goto label_0x00810c;
    self->_wakeup = wakeup;
    r1 = [self syncVisibility];
    r2 = [UIView transitionWithView:self duration:0x500000 options:&local_0x8 animations:0 completion:v6];

label_0x00810c: ;
    return;
}

// [0x008110..0x00818c]
- (void)syncVisibility {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self slider];
    if (!r1) goto label_0x008180;
    if ((self->_wakeup & 1)) goto label_0x00816c;
    r2 = hook_or_fn_0x00912c(r1);
    r3 = [(id)r2 shouldTransparentProgressSliderOnStableState];
    if ((r3 & 1)) goto label_0x008170;
    r4 = [(id)r1 alpha];
    r5 = [self setAlpha:1];
    r6 = [(id)r1 isHidden];
    r7 = [self setHidden:r6];

label_0x008180: ;
    return;

label_0x00816c: ;
label_0x008170: ;
    return;
}

// [0x00818c..0x0081d4]
- (double)pixelAligned:(double)pixelAligned {
    DYVal r1, r2;
    double d8 = 0.0;
    r1 = [self traitCollection];
    r2 = [(id)r1 displayScale];
    return ((d8 * 1) / 1);
}

// [0x0081d4..0x008518]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v0, v10, v2, v28, v30, v8;
    r1 = [self slider];
    r2 = hook_or_fn_0x008868(r1, v30);
    r3 = hook_or_fn_0x00889c(r2, v30);
    if (!r1) goto label_0x00850c;
    if (!((r3 == 0) ? r2 : (0 + 1))) goto label_0x00850c;
    if (!r2) goto label_0x0082c8;
    r4 = hook_or_fn_0x00894c(((self[v28] > 0) ? ((self[v10] < self[v28]) ? self[v10] : self[v28]) : self[v10]), v30);
    r5 = hook_or_fn_0x0089d4(r4, v30);
    r6 = [self->_leadingLabel setAttributedText:r5];
    r7 = [self->_leadingLabel setHidden:0];
    r8 = [self->_trailingLabel setHidden:1];
    r9 = hook_or_fn_0x008ac8(r1, self->_wakeup, 1);
    r10 = [self layoutLabels];
    goto label_0x00850c;

label_0x0082c8: ;
    if (r4 == 1) goto label_0x0082e0;
    r11 = hook_or_fn_0x00894c();
    goto label_0x008384;

label_0x0082e0: ;
    if (v8 < 0xe10) goto label_0x008354;
    r12 = [NSString stringWithFormat:@"%ld"];
    r13 = [(id)r12 length];
    goto label_0x008378;

label_0x008354: ;

label_0x008378: ;
    r14 = [(id)v0 stringWithFormat:v2];

label_0x008384: ;
    r15 = hook_or_fn_0x00894c(self[v28]);
    if (r4 hi 5) goto label_0x00843c;
    if (r4 == 5) goto label_0x00843c;
    r16 = hook_or_fn_0x0089d4(v0);
    r17 = [self->_leadingLabel setAttributedText:r16];
    r18 = hook_or_fn_0x0089d4(r15, r16);
    r19 = [self->_trailingLabel setAttributedText:r18];
    goto label_0x0084c8;

label_0x00843c: ;
    r20 = [[NSMutableAttributedString alloc] init];
    r21 = hook_or_fn_0x0089d4(v0);
    r22 = [(id)r20 appendAttributedString:r21];
    r23 = hook_or_fn_0x0089d4(@" / ", r21);
    r24 = [(id)r20 appendAttributedString:r23];
    r25 = hook_or_fn_0x0089d4(r15, r23);
    r26 = [(id)r20 appendAttributedString:r25];
    r27 = [self->_trailingLabel setAttributedText:r20];

label_0x0084c8: ;
    r28 = [self->_leadingLabel setHidden:(r4 != 1)];
    r29 = [self->_trailingLabel setHidden:0];
    if (r4 != 1) goto label_0x0084f0;
    r30 = hook_or_fn_0x00907c(self[v28], 0);

label_0x0084f0: ;
    r31 = hook_or_fn_0x008ac8(r1, self->_wakeup);
    r32 = [self layoutLabels];

label_0x00850c: ;
    return;
}

// [0x008518..0x0087c8]
- (void)layoutLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v2, v3, v30;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d13 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self slider];
    r2 = hook_or_fn_0x008868(r1, v30);
    r3 = hook_or_fn_0x00889c(r2, v30);
    if (!r1) goto label_0x0087bc;
    if (!((r3 == 0) ? r2 : (0 + 1))) goto label_0x0087bc;
    r4 = hook_or_fn_0x0088c4(r3, v30);
    r5 = [(id)r1 bounds];
    r6 = [self convertRect:r1 fromView:v3];
    if (!r2) goto label_0x0085f8;
    self->_inlineFits = 0;
    r7 = [(*&(self->_leadingLabel)) sizeThatFits:r1];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, v30, r1);
    r9 = [(id)r4 capHeight];
    r10 = [(id)r4 ascender];
    r11 = [self pixelAligned:r1];
    r12 = [(id)r4 lineHeight];
    r13 = DY_SDK_CALL(CGRectGetMinX, r12, v30, r1);
    r14 = [self pixelAligned:r1];
    goto label_0x0087a8;

label_0x0085f8: ;
    r15 = [self->_trailingLabel sizeThatFits:v2];
    if (&(self->_leadingLabel) hi 5) goto label_0x008644;
    if (&(self->_leadingLabel) == 5) goto label_0x008644;
    r16 = [self->_leadingLabel sizeThatFits:v2];

label_0x008644: ;
    if (&(self->_leadingLabel) != 1) goto label_0x008678;
    r17 = DY_SDK_CALL(CGRectGetMinX);
    if (((d0 + -8) - d10) >= -0.5) goto label_0x0086a0;
    self->_inlineFits = 0;
    goto label_0x008704;
    self->_inlineFits = 0;
    if (&(self->_leadingLabel) != 2) goto label_0x008704;
    r18 = DY_SDK_CALL(CGRectGetMaxY, r17);
    goto label_0x008720;

label_0x0086a0: ;
    r19 = DY_SDK_CALL(CGRectGetMaxX);
    r20 = [self bounds];
    r21 = DY_SDK_CALL(CGRectGetWidth, r20);
    self->_inlineFits = ((d13 + (d0 + 8)) ls ((d0 + 8) + 0.5));
    if ((d13 + (d0 + 8)) hi ((d0 + 8) + 0.5)) goto label_0x008704;
    r22 = DY_SDK_CALL(CGRectGetMaxY, r21);
    r23 = [(id)r4 capHeight];
    goto label_0x008720;

label_0x008704: ;
    r24 = DY_SDK_CALL(CGRectGetMaxY);
    r25 = [(id)r4 capHeight];

label_0x008720: ;
    r26 = [(id)r4 ascender];
    r27 = [self pixelAligned:v2];
    r28 = [(id)r4 lineHeight];
    r29 = DY_SDK_CALL(CGRectGetMaxX, r28);
    r30 = [self pixelAligned:v2];
    r31 = [self->_trailingLabel setFrame:CGRectMake(((d14 - d0) - -8), -8, d2, d3)];
    if (&(self->_leadingLabel) hi 5) goto label_0x0087b8;
    if (&(self->_leadingLabel) == 5) goto label_0x0087b8;
    r32 = DY_SDK_CALL(CGRectGetMinX, r31);
    r33 = [self pixelAligned:v2];

label_0x0087a8: ;
    r34 = [(*&(self->_leadingLabel)) setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x0087bc: ;
    return;

label_0x008678: ;
label_0x0087b8: ;
    return;
}

// [0x0087c8..0x0087e4]
- (id)slider {
    return self->_slider;
}

// [0x0087e4..0x0087f4]
- (void)setSlider:(id)slider {
    self->_slider = slider;
    return;
}

// [0x0087f4..0x008800]
- (NSInteger)elapsed {
    return self->_elapsed;
}

// [0x008800..0x00880c]
- (NSInteger)total {
    return self->_total;
}

// [0x00880c..0x008818]
- (BOOL)wakeup {
    return self->_wakeup;
}

// [0x008818..0x008824]
- (BOOL)inlineFits {
    return self->_inlineFits;
}

// [0x008824..0x008830]
- (id)leadingLabel {
    return self->_leadingLabel;
}

// [0x008830..0x00883c]
- (id)trailingLabel {
    return self->_trailingLabel;
}

// [0x00883c..0x008868]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
