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
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (!r3) goto label_0x007d58;

label_0x007d20: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x007d30;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x007d30: ;
    r5 = hook_or_fn_0x02d0ac(v8[0]);
    if ((0 + 1) < r3) goto label_0x007d24;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xf0), 16);
    if (r6) goto label_0x007d20;
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(sliderRightView), &local_0x80, (v29 - 0xf0));
    if (!(r7 & 1)) goto label_0x007d88;
    r8 = DYMsg(arg0, @selector(sliderRightView));
    goto label_0x007d8c;

label_0x007d88: ;
    r9 = hook_or_fn_0x02d0ac(0);
    if (g_data_0x88c0f0 != -1) goto label_0x007f14;
    r10 = DYMsg(g_data_0x88c0e8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (!r10) goto label_0x007e54;

label_0x007dd8: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x007de8;
    r11 = DYCallSDK(objc_enumerationMutation, g_data_0x88c0e8);

label_0x007de8: ;
    r12 = DYMsg(arg0, @selector(valueForKey:), v8[0]);
    r13 = DYMsg(objc_getClass("CALayer"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, v8[0]);
    if (!(r14 & 1)) goto label_0x007e20;
    r15 = DYMsg(r12, @selector(setHidden:), r1);
    if ((0 + 1) < r10) goto label_0x007ddc;
    goto label_0x007e44;
    if (r13 != 1) goto label_0x007f30;
    r16 = DYCallSDK(objc_begin_catch, r12, r13, r1);
    r17 = DYCallSDK(objc_end_catch, r16, r13, r1);
    goto label_0x007e24;
    r18 = DYMsg(g_data_0x88c0e8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x140, 16);
    if (r18) goto label_0x007dd8;
    r19 = DYMsg(arg0, @selector(layer));
    r20 = DYMsg(r19, @selector(sublayers));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (!r21) goto label_0x007ef8;

label_0x007e98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x007ea8;
    r22 = DYCallSDK(objc_enumerationMutation, r20);
    r23 = DYMsg((*DYVal(v8))[0], @selector(delegate));
    r24 = DYMsg(objc_getClass("UIView"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24);
    if ((r25 & 1)) goto label_0x007ee0;
    r26 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), r1);
    if ((0 + 1) < r21) goto label_0x007e9c;
    r27 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc0, 16);
    if (r27) goto label_0x007e98;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x007f2c;
    return arg0;

label_0x007f14: ;
    r28 = DYCallSDK(dispatch_once, 0x88c0f0, __global_block_0x007f34);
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
    r1 = DYCallSDK(dispatch_once, 0x88c178, __global_block_0x008910);
    goto label_0x0088e0;
    return (DYVal)DYVal();
}

// [0x008910..0x00894c] // GlobalBlock struct @ 0x7393e8 | Refs: UIFont
DYVal __global_block_invoke_0x008910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), arg2, arg3);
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
    r1 = DYMsg(v0, @selector(stringWithFormat:), v2);
    return r1;
}

// [0x0089d4..0x008ac8] // Refs: NSAttributedString, NSDictionary, UIColor
DYVal hook_or_fn_0x0089d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v2, v3;
    if (g_data_0x88c168 != -1) goto label_0x008aac;

label_0x008a04: ;
    r1 = hook_or_fn_0x0088c4(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r4 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), arg0, r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x008ac4;
    return r4;

label_0x008aac: ;
    r5 = DYCallSDK(dispatch_once, 0x88c168, __global_block_0x00927c);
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
    r1 = DYMsg(objc_getClass("UIDevice"), @selector(currentDevice));
    r2 = DYMsg(r1, @selector(userInterfaceIdiom));
    if (!arg0) goto label_0x008b50;
    if (r2 != 1) goto label_0x008b50;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd70, v30, arg3);
    r4 = DYMsg(arg0, @selector(superview));
    r5 = DYMsg(arg0, @selector(translatesAutoresizingMaskIntoConstraints));
    if (!(r5 & 1)) goto label_0x008b58;
    goto label_0x008ca0;
    goto label_0x008f5c;

label_0x008b58: ;
    r6 = DYMsg(r4, @selector(constraints));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r7) goto label_0x008c8c;

label_0x008b94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x008ba4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x008ba4: ;
    r9 = DYMsg(v8[0], @selector(isActive));
    if (!r9) goto label_0x008c14;
    r10 = DYMsg(v8[0], @selector(firstItem));
    if (r10 != arg0) goto label_0x008c10;
    r11 = DYMsg(v8[0], @selector(secondItem));
    if (r11 != r4) goto label_0x008c0c;
    r12 = DYMsg(v8[0], @selector(relation));
    if (r12) goto label_0x008c0c;
    r13 = DYMsg(v8[0], @selector(multiplier));
    if (d0 == d9) goto label_0x008c20;
    if ((0 + 1) < r7) goto label_0x008b98;
    goto label_0x008c7c;
    r14 = DYMsg(v8[0], @selector(firstAttribute));
    r15 = DYMsg(v8[0], @selector(secondAttribute));
    if (r14 != r15) goto label_0x008c74;
    r16 = DYMsg(v8[0], @selector(firstAttribute));
    if (r16 != 1) goto label_0x008c54;

label_0x008c54: ;
    r17 = DYMsg(v8[0], @selector(firstAttribute));
    if (r17 != 2) goto label_0x008c14;
    goto label_0x008c10;

label_0x008c74: ;
    goto label_0x008c14;
    r18 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r18) goto label_0x008b94;
    goto label_0x008c90;

label_0x008c8c: ;

label_0x008ca0: ;
    if (!r3) goto label_0x008df8;
    r19 = DYMsg(r3, @selector(left));
    if (r19 == r18) goto label_0x008cd0;
    goto label_0x008d00;

label_0x008cd0: ;
    r20 = DYMsg(r3, @selector(right));
    if (d8 == 0.0) goto label_0x008df8;
    r21 = DYMsg(r3, @selector(left));
    if (!r21) goto label_0x008d74;
    r22 = DYMsg(r3, @selector(left));
    r23 = DYMsg(r22, @selector(constant));
    r24 = DYMsg(r3, @selector(lastLeft));
    if (d9 <= 0.001) goto label_0x008d74;
    r25 = DYMsg(r3, @selector(baseLeft));
    r26 = DYMsg(r3, @selector(left));
    r27 = DYMsg(r26, @selector(setConstant:), v2);

label_0x008d74: ;
    r28 = DYMsg(r3, @selector(right));
    if (!r28) goto label_0x008de4;
    r29 = DYMsg(r3, @selector(right));
    r30 = DYMsg(r29, @selector(constant));
    r31 = DYMsg(r3, @selector(lastRight));
    if (d9 <= 0.001) goto label_0x008de4;
    r32 = DYMsg(r3, @selector(baseRight));
    r33 = DYMsg(r3, @selector(right));
    r34 = DYMsg(r33, @selector(setConstant:), v2);
    r35 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd70, 0, 1);

label_0x008df8: ;
    if (d8 <= 0.0) goto label_0x008f44;
    if (!(r18 != 0)) goto label_0x008f44;
    if (!arg1) goto label_0x008e34;
    if (!0) goto label_0x008f44;
    r36 = DYMsg(0, @selector(inset));
    if (d0 > 0.001) goto label_0x008e84;
    goto label_0x008f44;

label_0x008e34: ;
    if (0) goto label_0x008e84;
    r37 = DYMsg(objc_getClass("DKPadTimeInsets"), @selector(new));
    r38 = DYMsg(r37, @selector(setLeft:), r18);
    r39 = DYMsg(r37, @selector(setRight:), (0 + 1));
    r40 = DYMsg(r18, @selector(constant));
    r41 = DYMsg(r37, @selector(setLastLeft:), (0 + 1));
    r42 = DYMsg(r37, @selector(setBaseLeft:), (0 + 1));
    r43 = DYMsg((0 + 1), @selector(constant));
    r44 = DYMsg(r37, @selector(setLastRight:), (0 + 1));
    r45 = DYMsg(r37, @selector(setBaseRight:), (0 + 1));
    r46 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd70, r37, 1);
    r47 = DYMsg(r18, @selector(constant));
    r48 = DYMsg(r37, @selector(lastLeft));
    if (d0 > 0.001) goto label_0x008eac;
    r49 = DYMsg(r18, @selector(constant));
    r50 = DYMsg(r37, @selector(setBaseLeft:), r37);
    r51 = DYMsg((0 + 1), @selector(constant));
    r52 = DYMsg(r37, @selector(lastRight));
    if (d0 > 0.001) goto label_0x008ecc;
    r53 = DYMsg((0 + 1), @selector(constant));
    r54 = DYMsg(r37, @selector(setBaseRight:), r37);

label_0x008ecc: ;
    r55 = DYMsg(r37, @selector(baseLeft));
    r56 = DYMsg(r37, @selector(setLastLeft:), v2);
    r57 = DYMsg(r37, @selector(baseRight));
    r58 = DYMsg(r37, @selector(setLastRight:), v2);
    r59 = DYMsg(r37, @selector(setInset:), v2);
    r60 = DYMsg(r18, @selector(constant));
    r61 = DYMsg(r37, @selector(lastLeft));
    if (((d8 + d0) - d8) > d10) goto label_0x008f20;
    r62 = DYMsg(r37, @selector(lastLeft));
    r63 = DYMsg(r18, @selector(setConstant:), v2);
    r64 = DYMsg((0 + 1), @selector(constant));
    r65 = DYMsg(r37, @selector(lastRight));
    if (((d8 + d0) - d8) > d10) goto label_0x008f44;
    r66 = DYMsg(r37, @selector(lastRight));
    r67 = DYMsg((0 + 1), @selector(setConstant:), v2);
    if (((r18 != 0) & 1)) goto label_0x009064;

label_0x008f5c: ;
    r68 = hook_or_fn_0x00912c(arg0);
    r69 = hook_or_fn_0x00916c(r68);
    if (!r69) goto label_0x009060;
    r70 = DYCallSDK(objc_getAssociatedObject, r69, g_data_0x88b190);
    r71 = DYMsg(r70, @selector(doubleValue));
    if (d9 != d8) goto label_0x008fc0;
    r72 = DYCallSDK(objc_setAssociatedObject, r69, g_data_0x88b198, 0, 1);
    goto label_0x009060;

label_0x008fc0: ;
    r73 = DYCallSDK(objc_getAssociatedObject);
    if ((arg1 & 1)) goto label_0x00905c;
    if (!r73) goto label_0x008fe4;
    r74 = DYMsg(r73, @selector(doubleValue));
    if (d0 == d8) goto label_0x00905c;

label_0x008fe4: ;
    r75 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r76 = DYCallSDK(objc_setAssociatedObject, r69, g_data_0x88b198, r75, 1);
    *&local_0x30 = /* weak */ arg0;
    r77 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x70, r75, 1);
    if (stack_chk_guard != &hook_or_fn_0x0091b8) goto label_0x009078;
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
    r2 = DYMsg(r1, @selector(length));
    if (DYVal(0x88b7b8)[((r2 < 31) ? DYVal(r2 ) : DYVal(31))] > 0.0) goto label_0x009110;
    r3 = hook_or_fn_0x0088c4(r2, v30, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r5 = DYMsg(r1, @selector(sizeWithAttributes:), r4);
    DYVal(0x88b7b8)[((r2 < 31) ? DYVal(r2 ) : DYVal(31))] = (d0 + 8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x009128;
    return r1;

label_0x009128: ;

label_0x009110: ;
    return (DYVal)DYVal();
}

// [0x00912c..0x00916c] // Refs: AWEDProgressCoreContainer
DYVal hook_or_fn_0x00912c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(arg0, @selector(progressSliderDelegate));
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEDProgressCoreContainer"), arg2, arg3);
    return ((cond != 0) ? DYVal(r1 ) : DYVal(0));
}

// [0x00916c..0x0091b8]
DYVal hook_or_fn_0x00916c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(edc), arg2, arg3);
    if (!(r1 & 1)) goto label_0x0091a4;
    r2 = DYMsg(arg0, @selector(edc));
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
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(stateChangeContainer), arg2, arg3);
    if (!(r2 & 1)) goto label_0x009208;
    r3 = DYMsg(r1, @selector(stateChangeContainer));
    goto label_0x00920c;

label_0x009208: ;

label_0x00920c: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(reapplyCurrentStateAppearance));
    if (!(r4 & 1)) goto label_0x009224;
    r5 = DYMsg(0, @selector(reapplyCurrentStateAppearance));

label_0x009224: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(chapterContainer));
    if (!(r6 & 1)) goto label_0x00924c;
    r7 = DYMsg(r1, @selector(chapterContainer));
    goto label_0x009250;

label_0x00924c: ;

label_0x009250: ;
    r8 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(progressTimingViewDidLayoutSubviews));
    if (!(r8 & 1)) goto label_0x009268;
    r9 = DYMsg(0, @selector(progressTimingViewDidLayoutSubviews));
    return r1;

label_0x009268: ;
    return (DYVal)DYVal();
}

// [0x00927c..0x0092f4] // GlobalBlock struct @ 0x7393c8 | Refs: NSShadow, UIColor
DYVal __global_block_invoke_0x00927c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSShadow"), @selector(new));
    g_data_0x88c160 = r1;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r3 = DYMsg(g_data_0x88c160, @selector(setShadowColor:), r2);
    r4 = DYMsg(g_data_0x88c160, @selector(setShadowOffset:), r2);
    return DYMsg(g_data_0x88c160, @selector(setShadowBlurRadius:), r2);
}

// [0x0092f4..0x0092f8]
DYVal hook_or_fn_0x0092f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refresh));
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
    r2 = DYMsg(arg0, @selector(progressSlider));
    r3 = DYMsg(r2, @selector(superview));
    r4 = hook_or_fn_0x009ad4(r3, arg1, v30, arg3);
    r5 = DYMsg(arg0, @selector(videoDuration));
    r6 = DYMsg(r4, @selector(setElapsed:total:), v23, arg3);
    return r2;
}

// [0x0094d4..0x00954c]
DYVal hook_or_fn_0x0094d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88c110)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(progressSlider));
    r3 = DYMsg(r2, @selector(superview));
    r4 = hook_or_fn_0x009ad4(r3, arg1, arg2, arg3);
    r5 = DYMsg(r4, @selector(setWakeup:), (arg2 == 2));
    return r2;
}

// [0x00954c..0x0096ac] // Refs: AWEDProgressCoreDataID, NSNumber
DYVal hook_or_fn_0x00954c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    double d0 = 0.0;
    r1 = (g_data_0x88c120)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(edc), arg2, arg3);
    if (!(r2 & 1)) goto label_0x00968c;
    r3 = DYMsg(arg0, @selector(edc));
    if (!r3) goto label_0x009684;
    r4 = hook_or_fn_0x00889c(r3, @selector(edc), arg2, arg3);
    if (r4 != 1) goto label_0x009658;
    r5 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEDProgressCoreDataID"), @selector(progressStatusVideoDuration), arg2, arg3);
    if (!(r5 & 1)) goto label_0x009624;
    r6 = DYCallSDK(objc_opt_respondsToSelector, r3, @selector(sharedDataOfID:), arg2, arg3);
    if (!(r6 & 1)) goto label_0x009624;
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"AWEDProgressCoreDataID"), @selector(progressStatusVideoDuration));
    r8 = DYMsg(r3, @selector(sharedDataOfID:), r7);
    r9 = DYCallSDK(objc_opt_respondsToSelector, r8, @selector(doubleValue), r7, arg3);
    if (!(r9 & 1)) goto label_0x009620;
    r10 = DYMsg(r8, @selector(doubleValue));
    if (d0 > 0.0) goto label_0x009698;

label_0x009624: ;
    r11 = DYCallSDK(objc_getAssociatedObject, r3, g_data_0x88b188);
    r12 = DYMsg(r11, @selector(integerValue));
    r13 = hook_or_fn_0x00907c(r12, g_data_0x88b188);

label_0x009658: ;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r15 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b190, r14, 1);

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
    r2 = DYMsg(arg0, @selector(superview));
    r3 = hook_or_fn_0x009ad4(r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(layoutLabels));
    return r2;
}

// [0x009700..0x009754]
DYVal hook_or_fn_0x009700(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88c138)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    r3 = hook_or_fn_0x009ad4(r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(syncVisibility));
    return r2;
}

// [0x009754..0x0097a8]
DYVal hook_or_fn_0x009754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88c140)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    r3 = hook_or_fn_0x009ad4(r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(syncVisibility));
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
    r2 = DYMsg(arg0, @selector(superview));
    r3 = hook_or_fn_0x009ad4(r2);
    if (!r3) goto label_0x009848;
    r4 = hook_or_fn_0x00912c(arg0);
    r5 = DYMsg(r4, @selector(videoDuration));
    r6 = DYMsg(r3, @selector(setElapsed:total:), 0, v3);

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
    r1 = DYMsg(g_data_0x88c0f8, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x009960;

label_0x009934: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x009944;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x00997c((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x009938;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x009934;
    r6 = hook_or_fn_0x4d1078(r1, &local_0x0, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x009978;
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
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYMsg(DYMsg(objc_getClass("DKProgressTimeView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a140, r6, 1);
    r8 = DYMsg(arg0, @selector(addSubview:), r6);
    r9 = DYMsg(r6, @selector(setSlider:), r4);
    r10 = hook_or_fn_0x00912c(r4, g_data_0x88a140, r4, 1);
    r11 = DYMsg(r10, @selector(lastProgressDuration));
    r12 = DYMsg(r10, @selector(videoDuration));
    r13 = DYMsg(r6, @selector(setElapsed:total:), v23, 1);
    r14 = DYMsg(r6, @selector(setSlider:), r4);
    r15 = DYMsg(arg0, @selector(bounds));
    r16 = DYMsg(r6, @selector(setFrame:), CGRectMake(0.0, (d0 / 1000), d2, d3));
    r17 = DYMsg(r6, @selector(syncVisibility));
    r18 = DYMsg(r6, @selector(refresh));
    goto label_0x009ac0;

label_0x009a70: ;
    if (!r6) goto label_0x009ac4;
    r19 = DYMsg(r6, @selector(removeFromSuperview));
    r20 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88a140, 0, 1);
    r21 = DYMsg(r6, @selector(slider));
    if (!r21) goto label_0x009ac4;
    r22 = DYMsg(r6, @selector(slider));
    r23 = DYMsg(r6, @selector(wakeup));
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88a140, arg2, arg3);

label_0x009af8: ;
    return v0;
}

// [0x009afc..0x009b9c] // Refs: AWEFeedProgressSlider
DYVal hook_or_fn_0x009afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x009b70;

label_0x009b40: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x009b50;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r4 & 1)) goto label_0x009b78;
    if ((0 + 1) < r2) goto label_0x009b44;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x009b40;

label_0x009b70: ;
    goto label_0x009b7c;
    if (stack_chk_guard != v8) goto label_0x009b98;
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
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x009c04;
    r3 = hook_or_fn_0x009afc(arg0, DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"), arg2, arg3);
    goto label_0x009c80;
    r4 = DYMsg(arg0, @selector(superview));
    r5 = DYMsg(r4, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x009c7c;

label_0x009c34: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x009c44;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if (!(r8 & 1)) goto label_0x009c68;
    r9 = hook_or_fn_0x009afc((*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if (r9) goto label_0x009c88;
    if ((0 + 1) < r6) goto label_0x009c38;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x009c34;

label_0x009c7c: ;

label_0x009c80: ;
    goto label_0x009c90;
    if (stack_chk_guard != v8) goto label_0x009cb4;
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
    r2 = DYMsg(arg0, @selector(accessibilityLabel));
    r3 = DYMsg(r2, @selector(isEqualToString:), @"bottom");
    if (!r1) goto label_0x009d38;
    r4 = DYMsg(r1, @selector(bottomContainerView));
    if (((r4 == arg0) & 1)) goto label_0x009d3c;
    goto label_0x009d48;

label_0x009d38: ;
    if (!0) goto label_0x009d4c;
    r5 = hook_or_fn_0x01d768(arg0);
    if (!r1) goto label_0x009d4c;

label_0x009d4c: ;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd71);
    if (!(0 & 1)) goto label_0x009e38;
    if (g_data_0x88c180) goto label_0x009d9c;
    r7 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88c180 = r7;
    r8 = DYMsg(g_data_0x88c180, @selector(addObject:), arg0);
    r9 = DYMsg(arg0, @selector(isHidden));
    if ((r9 & 1)) goto label_0x009dd8;
    r10 = DYMsg(arg0, @selector(alpha));
    if (d0 < 0.05) goto label_0x009dd8;
    r11 = hook_or_fn_0x02d268(arg0, 0x88bd71, arg0);
    if (d0 < 0.05) goto label_0x009dd8;
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12, 0x88bd71, arg0);
    if (d0 >= 16) goto label_0x00a134;

label_0x009dd8: ;

label_0x009ddc: ;
    r14 = hook_or_fn_0x0283d4(@"DYInsRelatedBarOffset");
    r15 = hook_or_fn_0x44d0c8(r14);
    if (!(r15 & 1)) goto label_0x009e58;

label_0x009dfc: ;
    if (d8 <= 0.5) goto label_0x009f48;
    if (d8 == 0.5) goto label_0x009fd0;
    r16 = DYCallSDK(CGAffineTransformMakeTranslation);
    r17 = hook_or_fn_0x02cf4c(arg0, &local_0x90);
    goto label_0x009fc4;

label_0x009e38: ;
    if (!r6) goto label_0x00a104;
    r18 = hook_or_fn_0x02cf4c(arg0, &local_0x90);
    r19 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd71, 0, 1);
    goto label_0x00a104;

label_0x009e58: ;
    r20 = hook_or_fn_0x4509b4();
    if (!0) goto label_0x009dfc;
    if ((r20 & 1)) goto label_0x009dfc;
    r21 = hook_or_fn_0x020708(r20);
    if (!r21) goto label_0x009dfc;
    r22 = DYMsg(arg0, @selector(nextResponder));
    if (!r22) goto label_0x00a150;

label_0x009e9c: ;
    r23 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23);
    if (!(r24 & 1)) goto label_0x009f28;
    r25 = DYMsg(r22, @selector(class));
    r26 = DYCallSDK(NSStringFromClass, r25, r23);
    r27 = DYMsg(r26, @selector(containsString:), @"AwemeDetail");
    if ((r27 & 1)) goto label_0x00a120;
    r28 = DYMsg(r26, @selector(containsString:), @"IMDetail");
    if ((r28 & 1)) goto label_0x00a120;
    r29 = DYMsg(r26, @selector(containsString:), @"DetailTableViewController");
    if ((r29 & 1)) goto label_0x00a120;
    r30 = DYMsg(r26, @selector(containsString:), @"SearchDetail");
    if ((r30 & 1)) goto label_0x00a120;
    r31 = DYMsg(r26, @selector(isEqualToString:), @"AWEFeedTableViewController");
    if ((r31 & 1)) goto label_0x00a14c;
    r32 = DYMsg(r26, @selector(isEqualToString:), @"AWENormalModeTabBarController");
    if ((r32 & 1)) goto label_0x00a150;

label_0x009f28: ;
    r33 = DYMsg(r22, @selector(nextResponder));
    if (!r33) goto label_0x00a150;
    goto label_0x009e9c;

label_0x009f48: ;
    if (!arg0) goto label_0x009f68;
    r34 = DYMsg(arg0, @selector(transform));
    goto label_0x009f6c;

label_0x009f68: ;
    if (d8 != 0.5) goto label_0x009f7c;
    if (!(0 & 1)) goto label_0x009fd0;
    r35 = hook_or_fn_0x02cf4c(arg0, &local_0x90);
    if (!arg0) goto label_0x009fc0;
    r36 = DYMsg(arg0, @selector(transform));
    if (CGAffineTransformIdentity[0x20] <= -2) goto label_0x009fc0;
    r37 = DYMsg(arg0, @selector(setTransform:), &local_0x90);

label_0x009fc0: ;

label_0x009fc4: ;
    r38 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd71, 1);

label_0x009fd0: ;
    r39 = DYMsg(arg0, @selector(superview));
    if (!r39) goto label_0x00a104;
    r40 = DYMsg(arg0, @selector(frame));
    r41 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd72);
    if (!r41) goto label_0x00a028;
    r42 = DYMsg(r41, @selector(CGRectValue));
    if (d0 <= 0.5) goto label_0x00a100;

label_0x00a028: ;
    r43 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v2);
    r44 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd72, r43, 1);
    r45 = DYMsg(arg0, @selector(superview));
    r46 = hook_or_fn_0x006e90(r45, 0x88bd72, r43, 1);
    if (!DYCallSDK(NSClassFromString, @"DIXFeedBottomOverlay")) goto label_0x00a100;
    r47 = DYMsg(arg0, @selector(superview));
    r48 = DYMsg(r47, @selector(subviews));
    r49 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (!r49) goto label_0x00a0fc;

label_0x00a0bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x00a0cc;
    r50 = DYCallSDK(objc_enumerationMutation, r48);

label_0x00a0cc: ;
    r51 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"DIXFeedBottomOverlay"));
    if (!(r51 & 1)) goto label_0x00a0e4;
    r52 = DYMsg(v8[0], @selector(setNeedsLayout));
    if ((0 + 1) < r49) goto label_0x00a0c0;
    r53 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (r53) goto label_0x00a0bc;
    if (stack_chk_guard != v8) goto label_0x00a444;
    return arg0;
    goto label_0x009dfc;

label_0x00a134: ;
    r54 = hook_or_fn_0x02c5e4(@"DYInsPlaybackAllBottomBarsMode");
    goto label_0x009ddc;
    r55 = DYMsg(arg0, @selector(superview));
    if (!r55) goto label_0x009dfc;
    r56 = DYMsg(arg0, @selector(window));
    if (!r56) goto label_0x00a1b0;

label_0x00a18c: ;
    r57 = DYMsg(arg0, @selector(window));
    if (r57 == r56) goto label_0x00a238;
    goto label_0x00a28c;
    r58 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r59 = DYMsg(r58, @selector(windows));
    r60 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x140, 16);
    if (!r60) goto label_0x00a230;

label_0x00a1f4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x00a204;
    r61 = DYCallSDK(objc_enumerationMutation, r59);

label_0x00a204: ;
    r62 = DYMsg(v8[0], @selector(isKeyWindow));
    if ((r62 & 1)) goto label_0x00a3c8;
    if ((0 + 1) < r60) goto label_0x00a1f8;
    r63 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x140, 16);
    if (r63) goto label_0x00a1f4;
    goto label_0x00a3d4;

label_0x00a238: ;
    r64 = DYMsg(arg0, @selector(superview));
    r65 = DYMsg(arg0, @selector(superview));
    r66 = DYMsg(r65, @selector(bounds));
    r67 = DYMsg(r64, @selector(convertRect:toView:), v8[0], v3);
    r68 = DYCallSDK(CGRectGetMinY, r64, v8[0]);
    r69 = DYMsg(v8[0], @selector(bounds));
    r70 = DYCallSDK(CGRectGetHeight, r69, v8[0]);

label_0x00a29c: ;
    r71 = DYMsg(arg0, @selector(superview));
    r72 = DYMsg(r71, @selector(bounds));
    r73 = DYCallSDK(CGRectGetHeight, r72);
    r74 = DYMsg(arg0, @selector(bounds));
    r75 = DYCallSDK(CGRectGetWidth, r74);
    r76 = DYMsg(arg0, @selector(bounds));
    r77 = DYCallSDK(CGRectGetHeight, r76);
    r78 = DYMsg(arg0, @selector(center));
    r79 = DYMsg(arg0, @selector(center));
    r80 = DYCallSDK(CGRectGetMaxY, r79);
    if (!1) goto label_0x00a328;
    if (!(d0 <= 2.5)) goto label_0x00a328;
    r81 = DYMsg(arg0, @selector(superview));
    r82 = DYMsg(r81, @selector(convertRect:toView:), v8[0], v3);
    r83 = DYCallSDK(CGRectGetMaxY, r82, v8[0]);

label_0x00a328: ;
    if (!(d0 <= 2.5)) goto label_0x00a3c0;
    if (d14 < 400) goto label_0x00a3c0;
    if (!1) goto label_0x00a364;
    r84 = DYMsg(v8[0], @selector(safeAreaInsets));
    goto label_0x00a36c;

label_0x00a364: ;

label_0x00a36c: ;
    r85 = hook_or_fn_0x45a55c();
    if (d10 <= (((d15 - d1) + -4) + 2)) goto label_0x00a3c0;
    if (d11 <= ((d14 - d1) + 2)) goto label_0x00a3c0;
    goto label_0x009dfc;
    if (v8[0]) goto label_0x00a18c;

label_0x00a3d4: ;
    r86 = DYMsg(DYVal(1)[0xbd0], @selector(sharedApplication));
    r87 = DYMsg(r86, @selector(windows));
    r88 = DYMsg(r87, @selector(firstObject));
    if (r88) goto label_0x00a18c;
    r89 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r90 = DYMsg(r89, @selector(bounds));
    r91 = DYCallSDK(CGRectGetHeight, r90);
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
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(class_getInstanceVariable, r1, "_scanButton", arg2, arg3);
    if (!r2) goto label_0x00a794;
    r3 = DYCallSDK(object_getIvar, arg0, r2, arg2, arg3);
    goto label_0x00a798;

label_0x00a794: ;

label_0x00a798: ;
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, 0, r4);
    return ((cond != 0) ? DYVal(0 ) : DYVal(0));
}

// [0x00a7c0..0x00a7f8] // Keys: DYInsSearchCameraMode
DYVal hook_or_fn_0x00a7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x02c5e4(@"DYInsSearchCameraMode", arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(bounds));
    r3 = hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x00a7f8..0x00a9e0] // Refs: NSString, NSURLComponents
DYVal hook_or_fn_0x00a7f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x00a8e8;
    r3 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), arg0);
    r4 = DYMsg(arg1, @selector(stringByAppendingString:), @"/template.js");
    r5 = DYMsg(r3, @selector(path));
    r6 = DYMsg(r5, @selector(lastPathComponent));
    r7 = DYMsg(r6, @selector(isEqualToString:), @"template.js");
    if (!r7) goto label_0x00a8f0;
    r8 = DYMsg(r3, @selector(path));
    r9 = DYMsg(r8, @selector(stringByDeletingLastPathComponent));
    r10 = DYMsg(r9, @selector(lastPathComponent));
    r11 = DYMsg(r10, @selector(isEqualToString:), arg1);
    if (!(r11 & 1)) goto label_0x00a8f8;
    goto label_0x00a9b8;

label_0x00a8e8: ;
    goto label_0x00a9c0;
    r12 = DYMsg(r3, @selector(queryItems));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r13) goto label_0x00a9b0;

label_0x00a928: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x00a938;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x00a938: ;
    r15 = DYMsg(v8[0], @selector(name));
    r16 = DYMsg(r15, @selector(isEqualToString:), @"bundle");
    if (!(r16 & 1)) goto label_0x00a984;
    r17 = DYMsg(v8[0], @selector(value));
    r18 = DYMsg(r17, @selector(isEqualToString:), r4);
    if ((r18 & 1)) goto label_0x00a9a4;
    goto label_0x00a988;
    if ((0 + 1) < r13) goto label_0x00a92c;
    r19 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r19) goto label_0x00a928;
    goto label_0x00a9a8;

label_0x00a9a4: ;

label_0x00a9a8: ;
    goto label_0x00a9b4;

label_0x00a9b0: ;
    if (stack_chk_guard != v8) goto label_0x00a9dc;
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00aa54;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"abParams");
    r4 = hook_or_fn_0x00aac4(r3, r1, @"abParams", arg3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"search_transfer_v2_page_conf");
    if (!r5) goto label_0x00aa5c;
    goto label_0x00aaa8;

label_0x00aa54: ;
    goto label_0x00aab4;

label_0x00aa5c: ;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"settings");
    r7 = hook_or_fn_0x00aac4(r6, @"settings");
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"search_transfer_v2_page_conf");
    return (r8 != 0);

label_0x00aaa8: ;
label_0x00aab4: ;
    return (DYVal)DYVal();
}

// [0x00aac4..0x00ab00] // Refs: NSDictionary
DYVal hook_or_fn_0x00aac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct));
}

// [0x00ab00..0x00ab84] // Keys: DYInsSearchRemoveAllRanks, DYInsSearchRemoveGuess, DYInsSearchRemoveHistory | Refs: NSMutableSet
DYVal hook_or_fn_0x00ab00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r2 = DKPrefBool(@"DYInsSearchRemoveHistory", arg1, arg2, arg3);
    if (!r2) goto label_0x00ab40;
    r3 = DYMsg(r1, @selector(addObject:), @"history");

label_0x00ab40: ;
    r4 = DKPrefBool(@"DYInsSearchRemoveGuess");
    if (!r4) goto label_0x00ab5c;
    r5 = DYMsg(r1, @selector(addObject:), @"guessSearch");

label_0x00ab5c: ;
    r6 = DKPrefBool(@"DYInsSearchRemoveAllRanks");
    if (!r6) goto label_0x00ab78;
    r7 = DYMsg(r1, @selector(addObject:), @"billboard");

label_0x00ab78: ;
    return r1;
}

// [0x00ab84..0x00ad40] // Refs: NSDictionary, NSJSONSerialization, NSString
DYVal hook_or_fn_0x00ab84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x00abc4;
    r3 = hook_or_fn_0x00ad40(arg0, arg1, v30, arg3);
    goto label_0x00ad14;

label_0x00abc4: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x00ad14;
    r6 = DYMsg(arg0, @selector(hasPrefix:), @"{");
    if ((r6 & 1)) goto label_0x00ac14;
    r7 = DYMsg(arg0, @selector(stringByRemovingPercentEncoding));
    r8 = DYMsg(r7, @selector(dataUsingEncoding:), 4);
    if ((r6 & 1)) goto label_0x00ac30;

label_0x00ac30: ;
    if (!r8) goto label_0x00ac64;
    r9 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r8, 0, 0);
    r10 = hook_or_fn_0x00aac4(r9, r8, 0);
    goto label_0x00ac68;
    r11 = hook_or_fn_0x00ad40(NSDictionary0__struct, arg1, r8, 0);
    if (r11 == NSDictionary0__struct) goto label_0x00acc0;
    r12 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), r11, 0, 0);
    if (!r12) goto label_0x00acc0;
    r13 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r12, 4);
    if (!r6) goto label_0x00accc;
    goto label_0x00acf8;
    goto label_0x00ad00;

label_0x00accc: ;
    if (g_data_0x88c208 != -1) goto label_0x00ad28;

label_0x00acdc: ;
    r14 = DYMsg(r13, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), g_data_0x88c200);
    return r14;

label_0x00ad28: ;
    r15 = DYCallSDK(dispatch_once, 0x88c208, __global_block_0x00aeb8);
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
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"pageComponents");
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"pageComponents", arg3);
    if (!(r3 & 1)) goto label_0x00ae84;
    r4 = DYMsg(r1, @selector(count));
    if (0 >= r4) goto label_0x00ae60;
    r5 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r6 = hook_or_fn_0x00aac4(r5, r2, 0, arg3);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"key");
    r8 = DYMsg(arg1, @selector(containsObject:), r7);
    if (!r8) goto label_0x00ae50;
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"show");
    r10 = DYMsg(r9, @selector(isEqual:), kCFBooleanFalse);
    if (!(r10 & 1)) goto label_0x00ae28;
    goto label_0x00ae54;
    r11 = DYMsg(r6, @selector(mutableCopy));
    r12 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"show");
    if (r12) goto label_0x00ae44;
    r13 = DYMsg(r1, @selector(mutableCopy));

label_0x00ae44: ;
    r14 = DYMsg(v0, @selector(setObject:atIndexedSubscript:), r11, 0);
    goto label_0x00adac;

label_0x00ae60: ;
    if (!v0) goto label_0x00ae90;
    r15 = DYMsg(@"show", @selector(mutableCopy));
    r16 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), v0, @"pageComponents");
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.!~*'()");
    g_data_0x88c200 = r1;
    return g_data_0x88c200;
}

// [0x00aef4..0x00af80]
DYVal hook_or_fn_0x00aef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), arg1);
    r2 = hook_or_fn_0x00aac4(r1, arg1, arg1, arg3);
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), arg3, arg2);
    r5 = DYMsg(arg0[0x20], @selector(setObject:forKeyedSubscript:), r3, arg1);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKProgressTimeView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x007fbc;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setAccessibilityElementsHidden:), 1);
    r4 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DKProgressTimeView *)(id)DYVal(r1))->_leadingLabel = r4;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DKProgressTimeView *)(id)DYVal(r1))->_trailingLabel = r5;
    r6 = DYMsg(r1, @selector(addSubview:), ((DKProgressTimeView *)(id)DYVal(r1))->_leadingLabel);
    r7 = DYMsg(r1, @selector(addSubview:), ((DKProgressTimeView *)(id)DYVal(r1))->_trailingLabel);

label_0x007fbc: ;
    return r1;
}

// [0x007fc8..0x008098]
- (void)setElapsed:(NSInteger)elapsed total:(NSInteger)total {
    DYVal r1, r2, r3, r4, r5;
    DYVal v25, v26, v30;
    if (elapsed == self[v25]) goto label_0x008090;
    if (total == self[v26]) goto label_0x00807c;
    r1 = DYMsg(self, @selector(slider));
    r2 = hook_or_fn_0x00912c(r1, v30, elapsed, total);
    r3 = hook_or_fn_0x00916c(r2, v30, elapsed, total);
    if (!r3) goto label_0x008078;
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), total);
    r5 = DYCallSDK(objc_setAssociatedObject, r3, g_data_0x88b188, r4, 1);

label_0x00807c: ;
    self[v25] = elapsed;
    self[v26] = total;
    DYMsg(self, @selector(refresh));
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
    r1 = DYMsg(self, @selector(syncVisibility));
    r2 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), self, 0x500000, &local_0x8, 0, v6);

label_0x00810c: ;
    return;
}

// [0x008110..0x00818c]
- (void)syncVisibility {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(slider));
    if (!r1) goto label_0x008180;
    if ((self->_wakeup & 1)) goto label_0x00816c;
    r2 = hook_or_fn_0x00912c(r1);
    r3 = DYMsg(r2, @selector(shouldTransparentProgressSliderOnStableState));
    if ((r3 & 1)) goto label_0x008170;
    r4 = DYMsg(r1, @selector(alpha));
    r5 = DYMsg(self, @selector(setAlpha:), 1);
    r6 = DYMsg(r1, @selector(isHidden));
    r7 = DYMsg(self, @selector(setHidden:), r6);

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
    r1 = DYMsg(self, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(displayScale));
    return ((d8 * 1) / 1);
}

// [0x0081d4..0x008518]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v0, v10, v2, v28, v30, v8;
    r1 = DYMsg(self, @selector(slider));
    r2 = hook_or_fn_0x008868(r1, v30);
    r3 = hook_or_fn_0x00889c(r2, v30);
    if (!r1) goto label_0x00850c;
    if (!((r3 == 0) ? r2 : (0 + 1))) goto label_0x00850c;
    if (!r2) goto label_0x0082c8;
    r4 = hook_or_fn_0x00894c(((self[v28] > 0) ? ((self[v10] < self[v28]) ? DYVal(self[v10] ) : DYVal(self[v28])) : self[v10]), v30);
    r5 = hook_or_fn_0x0089d4(r4, v30);
    r6 = DYMsg(self->_leadingLabel, @selector(setAttributedText:), r5);
    r7 = DYMsg(self->_leadingLabel, @selector(setHidden:), 0);
    r8 = DYMsg(self->_trailingLabel, @selector(setHidden:), 1);
    r9 = hook_or_fn_0x008ac8(r1, self->_wakeup, 1);
    r10 = DYMsg(self, @selector(layoutLabels));
    goto label_0x00850c;

label_0x0082c8: ;
    if (r4 == 1) goto label_0x0082e0;
    r11 = hook_or_fn_0x00894c();
    goto label_0x008384;

label_0x0082e0: ;
    if (v8 < 0xe10) goto label_0x008354;
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r13 = DYMsg(r12, @selector(length));
    goto label_0x008378;

label_0x008354: ;

label_0x008378: ;
    r14 = DYMsg(v0, @selector(stringWithFormat:), v2);

label_0x008384: ;
    r15 = hook_or_fn_0x00894c(self[v28]);
    if (r4 > 5) goto label_0x00843c;
    if (r4 == 5) goto label_0x00843c;
    r16 = hook_or_fn_0x0089d4(v0);
    r17 = DYMsg(self->_leadingLabel, @selector(setAttributedText:), r16);
    r18 = hook_or_fn_0x0089d4(r15, r16);
    r19 = DYMsg(self->_trailingLabel, @selector(setAttributedText:), r18);
    goto label_0x0084c8;

label_0x00843c: ;
    r20 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(init));
    r21 = hook_or_fn_0x0089d4(v0);
    r22 = DYMsg(r20, @selector(appendAttributedString:), r21);
    r23 = hook_or_fn_0x0089d4(@" / ", r21);
    r24 = DYMsg(r20, @selector(appendAttributedString:), r23);
    r25 = hook_or_fn_0x0089d4(r15, r23);
    r26 = DYMsg(r20, @selector(appendAttributedString:), r25);
    r27 = DYMsg(self->_trailingLabel, @selector(setAttributedText:), r20);

label_0x0084c8: ;
    r28 = DYMsg(self->_leadingLabel, @selector(setHidden:), (r4 != 1));
    r29 = DYMsg(self->_trailingLabel, @selector(setHidden:), 0);
    if (r4 != 1) goto label_0x0084f0;
    r30 = hook_or_fn_0x00907c(self[v28], 0);

label_0x0084f0: ;
    r31 = hook_or_fn_0x008ac8(r1, self->_wakeup);
    r32 = DYMsg(self, @selector(layoutLabels));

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
    r1 = DYMsg(self, @selector(slider));
    r2 = hook_or_fn_0x008868(r1, v30);
    r3 = hook_or_fn_0x00889c(r2, v30);
    if (!r1) goto label_0x0087bc;
    if (!((r3 == 0) ? r2 : (0 + 1))) goto label_0x0087bc;
    r4 = hook_or_fn_0x0088c4(r3, v30);
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYMsg(self, @selector(convertRect:fromView:), r1, v3);
    if (!r2) goto label_0x0085f8;
    self->_inlineFits = 0;
    r7 = DYMsg((*&(self->_leadingLabel)), @selector(sizeThatFits:), r1);
    r8 = DYCallSDK(CGRectGetMaxY, r7, v30, r1);
    r9 = DYMsg(r4, @selector(capHeight));
    r10 = DYMsg(r4, @selector(ascender));
    r11 = DYMsg(self, @selector(pixelAligned:), r1);
    r12 = DYMsg(r4, @selector(lineHeight));
    r13 = DYCallSDK(CGRectGetMinX, r12, v30, r1);
    r14 = DYMsg(self, @selector(pixelAligned:), r1);
    goto label_0x0087a8;

label_0x0085f8: ;
    r15 = DYMsg(self->_trailingLabel, @selector(sizeThatFits:), v2);
    if (&(self->_leadingLabel) > 5) goto label_0x008644;
    if (&(self->_leadingLabel) == 5) goto label_0x008644;
    r16 = DYMsg(self->_leadingLabel, @selector(sizeThatFits:), v2);

label_0x008644: ;
    if (&(self->_leadingLabel) != 1) goto label_0x008678;
    r17 = DYCallSDK(CGRectGetMinX);
    if (((d0 + -8) - d10) >= -0.5) goto label_0x0086a0;
    self->_inlineFits = 0;
    goto label_0x008704;
    self->_inlineFits = 0;
    if (&(self->_leadingLabel) != 2) goto label_0x008704;
    r18 = DYCallSDK(CGRectGetMaxY, r17);
    goto label_0x008720;

label_0x0086a0: ;
    r19 = DYCallSDK(CGRectGetMaxX);
    r20 = DYMsg(self, @selector(bounds));
    r21 = DYCallSDK(CGRectGetWidth, r20);
    self->_inlineFits = ((d13 + (d0 + 8)) ls ((d0 + 8) + 0.5));
    if ((d13 + (d0 + 8)) hi ((d0 + 8) + 0.5)) goto label_0x008704;
    r22 = DYCallSDK(CGRectGetMaxY, r21);
    r23 = DYMsg(r4, @selector(capHeight));
    goto label_0x008720;

label_0x008704: ;
    r24 = DYCallSDK(CGRectGetMaxY);
    r25 = DYMsg(r4, @selector(capHeight));

label_0x008720: ;
    r26 = DYMsg(r4, @selector(ascender));
    r27 = DYMsg(self, @selector(pixelAligned:), v2);
    r28 = DYMsg(r4, @selector(lineHeight));
    r29 = DYCallSDK(CGRectGetMaxX, r28);
    r30 = DYMsg(self, @selector(pixelAligned:), v2);
    r31 = DYMsg(self->_trailingLabel, @selector(setFrame:), CGRectMake(((d14 - d0) - -8), -8, d2, d3));
    if (&(self->_leadingLabel) > 5) goto label_0x0087b8;
    if (&(self->_leadingLabel) == 5) goto label_0x0087b8;
    r32 = DYCallSDK(CGRectGetMinX, r31);
    r33 = DYMsg(self, @selector(pixelAligned:), v2);

label_0x0087a8: ;
    r34 = DYMsg((*&(self->_leadingLabel)), @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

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


@end
