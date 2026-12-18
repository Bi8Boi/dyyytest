// ============================================================================
//  DIInsLiveRightStackHUD.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsLiveRightStackHUD : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888928 | Instance Size: 72 bytes
//  Members   : 8 ivars, 12 properties, 26 methods, 33 helper/hook funcs
//  Pref Keys : DYInsFriendSendMessageMode, DYInsStyleRightStackAlpha, DYInsStyleRightStackOffsetX, DYInsStyleRightStackOffsetY, DYInsStyleRightStackScale, DYInsStyleRightStackSpacing
//  Class Refs: AFDColorRingConfig, AFDColorRingFacade, CAGradientLayer, NSArray, NSHashTable, NSMutableArray, NSMutableDictionary, NSMutableSet (+16 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x44a7ac..0x44a9f0] // Refs: NSArray, NSScanner, NSString, UIColor
DYVal hook_or_fn_0x44a7ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x30, local_0x70;
    DYVal stack_chk_guard, v4, v5, v8;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x44a9c4;
    r3 = DYMsg(arg0, @selector(count));
    if (!r3) goto label_0x44a9c4;
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r4) goto label_0x44a9bc;

label_0x44a814: ;

label_0x44a818: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x44a828;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x44a828: ;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x44a848;
    goto label_0x44a96c;

label_0x44a848: ;
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x44a918;
    r10 = DYMsg(v8[0], @selector(stringByReplacingOccurrencesOfString:withString:), @"#", @"");
    r11 = DYMsg(r10, @selector(length));
    if (r11 < 6) goto label_0x44a94c;
    r12 = DYMsg(r10, @selector(substringToIndex:), 6);
    r13 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r12);
    r14 = DYMsg(r13, @selector(scanHexInt:), &local_0x28);
    if (!r14) goto label_0x44a954;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x28, @"", v4, v5);
    goto label_0x44a964;

label_0x44a918: ;
    r16 = DYCallSDK(CFGetTypeID, r15);
    r17 = DYCallSDK(CGColorGetTypeID, r16);
    if (r16 != r17) goto label_0x44a994;
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r15);
    goto label_0x44a96c;

label_0x44a94c: ;
    goto label_0x44a968;

label_0x44a954: ;

label_0x44a964: ;

label_0x44a96c: ;
    if (!0) goto label_0x44a994;
    r19 = DYMsg(0, @selector(getHue:saturation:brightness:alpha:), &local_0x28, &local_0x20, &local_0x18, &local_0x10);
    if (!r19) goto label_0x44a98c;

label_0x44a98c: ;
    if ((0 + 1) < r4) goto label_0x44a818;
    r20 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r20) goto label_0x44a814;
    goto label_0x44a9c8;

label_0x44a9c4: ;
    if (stack_chk_guard != v8) goto label_0x44a9ec;
    return 0;

label_0x44a9ec: ;

label_0x44a968: ;
label_0x44a994: ;
label_0x44a9bc: ;
label_0x44a9c8: ;
    return (DYVal)DYVal();
}

// [0x44a9f0..0x44aafc] // Refs: NSArray, NSString, UIColor
DYVal hook_or_fn_0x44a9f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r11, r12, r13, r14, r15, tmp10;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x44aa54;
    r3 = DYMsg(arg0, @selector(count));
    if (!r3) goto label_0x44aa54;
    r4 = DYMsg(arg0, @selector(firstObject));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x44aa60;
    if (!(arg1 & 1)) goto label_0x44aa90;
    r7 = hook_or_fn_0x44ab48(r6, r5, arg2, arg3);
    goto label_0x44aa9c;
    goto label_0x44aaa4;

label_0x44aa60: ;
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r4, r8);
    if (!(r9 & 1)) goto label_0x44aab4;
    tmp10 = ((arg0 != 0) ? DYVal(@[@"#DBE0E6", @"#DBE0E6"] ) : DYVal(@[@"#FFD400", @"#FF7000", @"#FF0067", @"#E700CB"]));
    goto label_0x44aaa0;

label_0x44aa90: ;
    r11 = hook_or_fn_0x44aafc();

label_0x44aa9c: ;
    return v0;

label_0x44aab4: ;
    r12 = DYCallSDK(CFGetTypeID, r4);
    r13 = DYCallSDK(CGColorGetTypeID, r12);
    if (r12 != r13) goto label_0x44aae0;
    if (!(v0 & 1)) goto label_0x44aaec;
    r14 = hook_or_fn_0x44ac6c(r13);
    goto label_0x44aa9c;
    goto label_0x44aaa0;

label_0x44aaec: ;
    r15 = hook_or_fn_0x44abcc();
    goto label_0x44aa9c;

label_0x44aa54: ;
label_0x44aaa0: ;
label_0x44aaa4: ;
label_0x44aae0: ;
    return (DYVal)DYVal();
}

// [0x44aafc..0x44ab48]
DYVal hook_or_fn_0x44aafc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x8904a8 != -1) goto label_0x44ab30;

label_0x44ab18: ;
    return g_data_0x8904a0;

label_0x44ab30: ;
    r1 = DYCallSDK(dispatch_once, 0x8904a8, __global_block_0x44acec);
    goto label_0x44ab18;
    return (DYVal)DYVal();
}

// [0x44ab48..0x44abcc] // Refs: NSArray, UIColor
DYVal hook_or_fn_0x44ab48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal stack_chk_guard, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x44abc8;
    return r2;

label_0x44abc8: ;
    return (DYVal)DYVal();
}

// [0x44abcc..0x44ac6c] // Refs: NSMutableArray
DYVal hook_or_fn_0x44abcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 4);
    r2 = hook_or_fn_0x44aafc(r1, arg1, 4, arg3);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x44ac50;

label_0x44ac18: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x44ac28;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(CGColor));
    r6 = DYMsg(r1, @selector(addObject:), r5);
    if ((0 + 1) < r3) goto label_0x44ac1c;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x44ac18;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x44ac68;
    return r1;

label_0x44ac68: ;

label_0x44ac1c: ;
label_0x44ac28: ;
label_0x44ac50: ;
    return (DYVal)DYVal();
}

// [0x44ac6c..0x44acec] // Refs: NSArray
DYVal hook_or_fn_0x44ac6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x44ab48(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYMsg(r2, @selector(CGColor));
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x44ace8;
    return r5;

label_0x44ace8: ;
    return (DYVal)DYVal();
}

// [0x44acec..0x44add8] // GlobalBlock struct @ 0x74ca58 | Refs: NSArray, UIColor
DYVal __global_block_invoke_0x44acec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal stack_chk_guard, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    g_data_0x8904a0 = r5;
    if (stack_chk_guard != stack_chk_guard) goto label_0x44add4;
    return r1;

label_0x44add4: ;
    return (DYVal)DYVal();
}

// [0x44add8..0x44b04c] // Refs: CAGradientLayer
DYVal hook_or_fn_0x44add8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v2, v30, v8;
    if (!arg0) goto label_0x44b030;
    r1 = hook_or_fn_0x45ee4c(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x44b030;
    r2 = hook_or_fn_0x449f9c(arg0, @"config", arg2, arg3);
    if (!r2) goto label_0x44ae24;
    r3 = hook_or_fn_0x44a684(r2, @"config", arg2, arg3);

label_0x44ae24: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(gradientLayer));
    if (!(r4 & 1)) goto label_0x44ae60;
    r5 = DYMsg(arg0, @selector(performSelector:), @selector(gradientLayer));
    goto label_0x44ae64;
    if (@selector(gradientLayer) != 1) goto label_0x44b048;
    r6 = DYCallSDK(objc_begin_catch, r5, @selector(gradientLayer), @selector(gradientLayer));
    r7 = DYCallSDK(objc_end_catch, r6, @selector(gradientLayer), @selector(gradientLayer));

label_0x44ae60: ;

label_0x44ae64: ;
    r8 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, 0, r8);
    if (!(r9 & 1)) goto label_0x44af10;
    r10 = DYMsg(0, @selector(colors));
    r11 = hook_or_fn_0x44a7ac(r10, r8);
    if (!r11) goto label_0x44aeb4;
    r12 = hook_or_fn_0x44ac6c(r10, r8);
    goto label_0x44aec0;

label_0x44aeb4: ;
    r13 = hook_or_fn_0x44abcc();

label_0x44aec0: ;
    r14 = DYMsg(0, @selector(setColors:), v0);
    if (!(r11 & 1)) goto label_0x44aee4;
    goto label_0x44aef0;

label_0x44aee4: ;

label_0x44aef0: ;
    r15 = DYMsg(0, @selector(setLocations:), v2);
    r16 = DYMsg(0, @selector(setStartPoint:), v2);
    r17 = DYMsg(0, @selector(setEndPoint:), v2);
    r18 = DYMsg(arg0, @selector(layer));
    r19 = DYMsg(r18, @selector(sublayers));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r20) goto label_0x44b020;

label_0x44af48: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x44af58;
    r21 = DYCallSDK(objc_enumerationMutation, r19);
    r22 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r22);
    if (!(r23 & 1)) goto label_0x44b00c;
    r24 = DYMsg((*DYVal(v8))[0], @selector(colors));
    r25 = hook_or_fn_0x44a7ac(r24, r22);
    if (!r25) goto label_0x44afac;
    r26 = hook_or_fn_0x44ac6c(r24, r22);
    goto label_0x44afc0;

label_0x44afac: ;
    r27 = hook_or_fn_0x44abcc();

label_0x44afc0: ;
    r28 = DYMsg((*DYVal(v8))[0], @selector(setColors:), v2);
    if (!(r25 & 1)) goto label_0x44afdc;
    goto label_0x44afe8;

label_0x44afe8: ;
    r29 = DYMsg((*DYVal(v8))[0], @selector(setLocations:), v2);
    r30 = DYMsg((*DYVal(v8))[0], @selector(setStartPoint:), v2);
    r31 = DYMsg((*DYVal(v8))[0], @selector(setEndPoint:), v2);
    if ((0 + 1) < r20) goto label_0x44af4c;
    r32 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r32) goto label_0x44af48;
    if (stack_chk_guard != v8) goto label_0x44b044;
    return arg0;

label_0x44b044: ;

label_0x44b048: ;
    r33 = __Unwind_Resume();

label_0x44af10: ;
label_0x44af4c: ;
label_0x44af58: ;
label_0x44afdc: ;
label_0x44b00c: ;
label_0x44b020: ;
label_0x44b030: ;
    return (DYVal)DYVal();
}

// [0x44b04c..0x44b418] // Refs: CAGradientLayer, UIImageView
DYVal hook_or_fn_0x44b04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x44b3fc;
    r1 = hook_or_fn_0x45ee4c(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x44b3fc;
    r2 = DYMsg(arg0, @selector(isHidden));
    if (!(r2 & 1)) goto label_0x44b088;
    goto label_0x44b09c;
    r3 = DYMsg(arg0, @selector(alpha));

label_0x44b09c: ;
    r4 = DYMsg(arg0, @selector(superview));
    if (!(d0 > 0.05)) goto label_0x44b20c;
    r5 = DYMsg(arg0, @selector(viewWithTag:), 0x265d);
    if (r5) goto label_0x44b0fc;
    r6 = DYMsg(arg0, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r8 = DYMsg(r7, @selector(setTag:), 0x265d);
    r9 = DYMsg(r7, @selector(setContentMode:), 1);
    r10 = DYMsg(r7, @selector(setUserInteractionEnabled:), 0);
    r11 = DYMsg(arg0, @selector(addSubview:), r7);
    r12 = DYMsg(arg0, @selector(subviews));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0x100), 16);
    if (!r13) goto label_0x44b178;

label_0x44b134: ;

label_0x44b138: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x44b148;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x44b148: ;
    r15 = DYMsg(v8[0], @selector(tag));
    if (r15 == 0x265d) goto label_0x44b160;
    r16 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r13) goto label_0x44b138;
    r17 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0x100), 16);
    if (r17) goto label_0x44b134;
    r18 = DYMsg(arg0, @selector(bounds));
    r19 = DYCallSDK(CGRectGetWidth, r18, &local_0x110, (v29 - 0x100));
    r20 = DYMsg(arg0, @selector(bounds));
    r21 = DYCallSDK(CGRectGetHeight, r20, &local_0x110, (v29 - 0x100));
    r22 = DYMsg(arg0, @selector(bounds));
    r23 = DYCallSDK(CGRectGetWidth, r22, &local_0x110, (v29 - 0x100));
    r24 = DYMsg(arg0, @selector(bounds));
    r25 = DYCallSDK(CGRectGetHeight, r24, &local_0x110, (v29 - 0x100));
    r26 = DYMsg(r7, @selector(setFrame:), CGRectMake(((((d0 * 0.86) * 0.72) - d8) - d9), (((((d0 * 0.86) * 0.72) - d8) - d9) * 0.5), d2, d3));
    r27 = hook_or_fn_0x449ff8(r26, &local_0x110, (v29 - 0x100));
    r28 = DYMsg(r7, @selector(setImage:), r27);
    r29 = DYMsg(r7, @selector(setHidden:), 0);

label_0x44b20c: ;
    if (!v0) goto label_0x44b3f8;
    r30 = DYMsg(v0, @selector(subviews));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x250, 16);
    if (!r31) goto label_0x44b3f0;

label_0x44b258: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x44b26c;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x44b26c: ;
    r33 = DYMsg(v8[0], @selector(class));
    r34 = DYCallSDK(NSStringFromClass, r33);
    r35 = DYMsg(r34, @selector(isEqualToString:), @"AFDColorRingView");
    if (!r35) goto label_0x44b3d8;
    if (!(d0 > 0.05)) goto label_0x44b3c4;
    r36 = DYMsg(v8[0], @selector(setHidden:), 0);
    r37 = DYMsg(v8[0], @selector(subviews));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (!r38) goto label_0x44b3ac;

label_0x44b2d4: ;

label_0x44b2d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x44b2e8;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x44b2e8: ;
    r40 = DYMsg(v8[0], @selector(layer));
    r41 = DYMsg(r40, @selector(sublayers));
    r42 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r42) goto label_0x44b390;

label_0x44b328: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x44b338;
    r43 = DYCallSDK(objc_enumerationMutation, r41);

label_0x44b338: ;
    r44 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r44);
    if (!(r45 & 1)) goto label_0x44b378;
    r46 = hook_or_fn_0x449eb8(v8[0], r44);
    r47 = DYMsg(v8[0], @selector(setColors:), r46);
    r48 = DYMsg(v8[0], @selector(setLocations:), @[@(0.0), @(0.52), @(1.0)]);
    if ((0 + 1) < r42) goto label_0x44b32c;
    r49 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r49) goto label_0x44b328;
    if ((0 + 1) < r38) goto label_0x44b2d8;
    r50 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (r50) goto label_0x44b2d4;

label_0x44b3c4: ;
    r51 = DYMsg(v8[0], @selector(bounds));
    r52 = hook_or_fn_0x44a0d8(v8[0], (d0 > 0.05));
    if ((r50 + 1) < (0 + 1)) goto label_0x44b260;
    r53 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x250, 16);
    if (r53) goto label_0x44b258;

label_0x44b3f8: ;
    if (stack_chk_guard != v8) goto label_0x44b414;
    return @selector(iconOnlyMode);

label_0x44b414: ;

label_0x44b088: ;
label_0x44b0fc: ;
label_0x44b160: ;
label_0x44b178: ;
label_0x44b260: ;
label_0x44b32c: ;
label_0x44b378: ;
label_0x44b390: ;
label_0x44b3ac: ;
label_0x44b3d8: ;
label_0x44b3f0: ;
label_0x44b3fc: ;
    return (DYVal)DYVal();
}

// [0x44b418..0x44b460]
DYVal hook_or_fn_0x44b418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x44b44c;
    r2 = hook_or_fn_0x44b460(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsObject:), arg0);
    goto label_0x44b450;

label_0x44b44c: ;
    return 0;

label_0x44b450: ;
    return (DYVal)DYVal();
}

// [0x44b460..0x44b4ac]
DYVal hook_or_fn_0x44b460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890488 != -1) goto label_0x44b494;

label_0x44b47c: ;
    return g_data_0x890480;

label_0x44b494: ;
    r1 = DYCallSDK(dispatch_once, 0x890488, __global_block_0x44b4ac);
    goto label_0x44b47c;
    return (DYVal)DYVal();
}

// [0x44b4ac..0x44b4e0] // GlobalBlock struct @ 0x74ca18 | Refs: NSMutableSet
DYVal __global_block_invoke_0x44b4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x890480 = r1;
    return g_data_0x890480;
}

// [0x44b4e0..0x44b51c]
DYVal hook_or_fn_0x44b4e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x44b510;
    r2 = hook_or_fn_0x44b460(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(addObject:), arg0);

label_0x44b510: ;
    return arg0;
}

// [0x44b51c..0x44b564]
DYVal hook_or_fn_0x44b51c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x44b550;
    r2 = hook_or_fn_0x44b564(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsObject:), arg0);
    goto label_0x44b554;

label_0x44b550: ;
    return 0;

label_0x44b554: ;
    return (DYVal)DYVal();
}

// [0x44b564..0x44b5b0]
DYVal hook_or_fn_0x44b564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x890498 != -1) goto label_0x44b598;

label_0x44b580: ;
    return g_data_0x890490;

label_0x44b598: ;
    r1 = DYCallSDK(dispatch_once, 0x890498, __global_block_0x44b5b0);
    goto label_0x44b580;
    return (DYVal)DYVal();
}

// [0x44b5b0..0x44b5e4] // GlobalBlock struct @ 0x74ca38 | Refs: NSMutableSet
DYVal __global_block_invoke_0x44b5b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x890490 = r1;
    return g_data_0x890490;
}

// [0x44b5e4..0x44b620]
DYVal hook_or_fn_0x44b5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x44b614;
    r2 = hook_or_fn_0x44b564(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(addObject:), arg0);

label_0x44b614: ;
    return arg0;
}

// [0x44b620..0x44b9f4] // Refs: AFDColorRingConfig, AFDColorRingFacade, NSArray, NSNumber
DYVal hook_or_fn_0x44b620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x44b68c;
    r2 = hook_or_fn_0x44b564(r1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(containsObject:), arg1);
    if (!(r3 & 1)) goto label_0x44b664;
    goto label_0x44b9d8;

label_0x44b664: ;
    r4 = hook_or_fn_0x44b460();
    r5 = DYMsg(r4, @selector(containsObject:), arg1);
    if (!(r5 & 1)) goto label_0x44b68c;
    goto label_0x44b9dc;

label_0x44b68c: ;
    if (!arg0) goto label_0x44b7cc;
    r6 = hook_or_fn_0x449f9c(arg0, @"storyRing");
    if (!r6) goto label_0x44b7c8;
    r7 = hook_or_fn_0x449f9c(r6, @"storyCount");
    r8 = DYCallSDK(objc_opt_respondsToSelector, r7, @selector(integerValue));
    if (!(r8 & 1)) goto label_0x44b708;
    r9 = DYMsg(r7, @selector(integerValue));
    if (r9 < 1) goto label_0x44b708;
    r10 = DYMsg(arg1, @selector(length));
    if (!r10) goto label_0x44b7b4;
    r11 = hook_or_fn_0x44b564(r10, @selector(integerValue));
    r12 = DYMsg(r11, @selector(addObject:), arg1);
    goto label_0x44b7b0;

label_0x44b708: ;
    r13 = hook_or_fn_0x449f9c(r6, @"hasUnreadStory");
    r14 = DYCallSDK(objc_opt_respondsToSelector, r13, @selector(boolValue));
    if (!(r14 & 1)) goto label_0x44b75c;
    r15 = DYMsg(r13, @selector(boolValue));
    if (!r15) goto label_0x44b75c;
    r16 = DYMsg(arg1, @selector(length));
    if (!r16) goto label_0x44b7b0;
    r17 = hook_or_fn_0x44b564(r16, @selector(boolValue));
    r18 = DYMsg(r17, @selector(addObject:), arg1);
    goto label_0x44b7ac;

label_0x44b75c: ;
    r19 = hook_or_fn_0x449f9c(r6, @"storyRingsModelArray");
    r20 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x44b7bc;
    r22 = DYMsg(r19, @selector(count));
    if (!r22) goto label_0x44b7bc;
    r23 = DYMsg(arg1, @selector(length));
    if (!r23) goto label_0x44b7ac;
    r24 = hook_or_fn_0x44b564(r23, r20);
    r25 = DYMsg(r24, @selector(addObject:), arg1);

label_0x44b7b4: ;
    goto label_0x44b9d4;
    r26 = DYMsg(arg1, @selector(length));
    if (!r26) goto label_0x44b964;
    if (g_data_0x8903c0 != -1) goto label_0x44b97c;

label_0x44b7e4: ;
    r27 = DYCallSDK(CACurrentMediaTime);
    r28 = DYMsg(g_data_0x8903b8, @selector(objectForKeyedSubscript:), arg1);
    if (!r28) goto label_0x44b824;
    r29 = DYMsg(r28, @selector(doubleValue));
    if ((d8 - d0) <= 6) goto label_0x44b824;
    goto label_0x44b9d8;

label_0x44b824: ;
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r31 = DYMsg(g_data_0x8903b8, @selector(setObject:forKeyedSubscript:), r30, arg1);
    if (!DYCallSDK(NSClassFromString, @"AFDColorRingConfig")) goto label_0x44b9d8;
    if (!DYCallSDK(NSClassFromString, @"AFDColorRingFacade")) goto label_0x44b9d8;
    r32 = DYCallSDK(NSSelectorFromString, @"initWithUserModel:scene:type:", r30, arg1);
    r33 = DYCallSDK(NSSelectorFromString, @"initWithUID:scene:type:", r30, arg1);
    if (!arg0) goto label_0x44b8a8;
    r34 = DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(instancesRespondToSelector:), r32);
    if (!r34) goto label_0x44b8a8;
    r35 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(alloc)), r32, arg0);
    if (r35) goto label_0x44b8dc;
    r36 = DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(instancesRespondToSelector:), r33);
    if (!r36) goto label_0x44b9cc;
    r37 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(alloc)), r33, arg1);
    if (!r37) goto label_0x44b9d0;
    r38 = DYCallSDK(NSSelectorFromString, @"initWithConfig:", r33, arg1, @"others_homepage_profile");
    r39 = DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingFacade"), @selector(instancesRespondToSelector:), r38);
    if (!r39) goto label_0x44b9d0;
    r40 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingFacade"), @selector(alloc)), r38, r37);
    if (!r40) goto label_0x44b9d0;
    r41 = hook_or_fn_0x449f9c(r40, @"currentStatus", r37, @"others_homepage_profile");
    r42 = DYCallSDK(objc_opt_respondsToSelector, r41, @selector(integerValue), r37, @"others_homepage_profile");
    if (!(r42 & 1)) goto label_0x44b96c;
    r43 = DYMsg(r41, @selector(integerValue));
    if ((r43 - 1) > 1) goto label_0x44b96c;
    r44 = hook_or_fn_0x44b564(r43, @selector(integerValue), r37, @"others_homepage_profile");
    r45 = DYMsg(r44, @selector(addObject:), arg1);
    goto label_0x44b970;

label_0x44b964: ;
    goto label_0x44b9dc;

label_0x44b96c: ;
    goto label_0x44b9d4;

label_0x44b97c: ;
    r46 = DYCallSDK(dispatch_once, 0x8903c0, __global_block_0x44b9f4);
    goto label_0x44b7e4;
    if (__global_block_0x44b9f4 != 1) goto label_0x44b9f0;
    r47 = DYCallSDK(objc_begin_catch, r46, __global_block_0x44b9f4);
    r48 = DYCallSDK(objc_end_catch, r47, __global_block_0x44b9f4);
    goto label_0x44b9d0;
    if (__global_block_0x44b9f4 != 1) goto label_0x44b9f0;
    r49 = DYCallSDK(objc_begin_catch, r48, __global_block_0x44b9f4);
    r50 = DYCallSDK(objc_end_catch, r49, __global_block_0x44b9f4);
    goto label_0x44b8a8;
    if (__global_block_0x44b9f4 != 1) goto label_0x44b9f0;
    r51 = DYCallSDK(objc_begin_catch, r50, __global_block_0x44b9f4);
    r52 = DYCallSDK(objc_end_catch, r51, __global_block_0x44b9f4);

label_0x44b9cc: ;

label_0x44b9d0: ;
    return 0;

label_0x44b9f0: ;
    r53 = __Unwind_Resume();

label_0x44b7ac: ;
label_0x44b7b0: ;
label_0x44b7bc: ;
label_0x44b7c8: ;
label_0x44b7cc: ;
label_0x44b8a8: ;
label_0x44b8dc: ;
label_0x44b970: ;
label_0x44b9d4: ;
label_0x44b9d8: ;
label_0x44b9dc: ;
    return (DYVal)DYVal();
}

// [0x44b9f4..0x44ba28] // GlobalBlock struct @ 0x74c9d8 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x44b9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x8903b8 = r1;
    return g_data_0x8903b8;
}

// [0x44ba28..0x44bcb8] // Refs: AFDColorRingConfig, AFDColorRingFacade
DYVal hook_or_fn_0x44ba28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x8;
    DYVal v30, w1;
    if (!DYCallSDK(NSClassFromString, @"AFDColorRingConfig")) goto label_0x44bc88;
    if (!DYCallSDK(NSClassFromString, @"AFDColorRingFacade")) goto label_0x44bc88;
    r1 = DYCallSDK(NSSelectorFromString, @"initWithUserModel:scene:type:", arg1, arg2, v30);
    r2 = DYCallSDK(NSSelectorFromString, @"initWithUID:scene:type:", arg1, arg2, v30);
    if (!arg0) goto label_0x44baa4;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(instancesRespondToSelector:), r1);
    if (!r3) goto label_0x44baa4;
    r4 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(alloc)), r1, arg0);
    if (r4) goto label_0x44bae0;
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x44bc7c;
    r6 = DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(instancesRespondToSelector:), r2);
    if (!r6) goto label_0x44bc7c;
    r7 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingConfig"), @selector(alloc)), r2, arg1);
    if (!r7) goto label_0x44bc80;

label_0x44bae0: ;
    r8 = DYCallSDK(NSSelectorFromString, @"setShouldShowLoadingOnClick:");
    r9 = DYCallSDK(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x44bafc;
    r10 = DYMsg(r7, r8, 0);
    r11 = DYCallSDK(NSSelectorFromString, @"initWithConfig:", r8, 0);
    r12 = DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingFacade"), @selector(instancesRespondToSelector:), r11);
    if (!r12) goto label_0x44bc80;
    r13 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AFDColorRingFacade"), @selector(alloc)), r11, r7);
    if (!r13) goto label_0x44bc80;
    if (!arg2) goto label_0x44bb4c;
    r14 = DYCallSDK(NSSelectorFromString, @"setTransitionStartView:", r11, r7);
    r15 = DYCallSDK(objc_opt_respondsToSelector, r13, r14, r7);
    if (!(r15 & 1)) goto label_0x44bb4c;
    r16 = DYMsg(r13, r14, arg2);

label_0x44bb4c: ;
    r17 = hook_or_fn_0x449f9c(r13, @"transitionManager");
    r18 = DYCallSDK(NSSelectorFromString, @"transferToStory25Feed", @"transitionManager");
    if (!r17) goto label_0x44bbf0;
    r19 = DYCallSDK(objc_opt_respondsToSelector, r17, r18);
    if (!(r19 & 1)) goto label_0x44bbf0;
    if (g_data_0x8903d0 != -1) goto label_0x44bc00;

label_0x44bb90: ;
    r20 = DYMsg(g_data_0x8903c8, @selector(addObject:), r13);
    r21 = DYCallSDK(dispatch_time, 0, 0xee6b2800, r13);
    r22 = DYCallSDK(dispatch_after, r21, dispatch_main_q, &local_0x8);
    g_data_0x88bf09 = 1;
    r23 = DYMsg(r17, r18, &local_0x8);

label_0x44bbe4: ;
    g_data_0x88bf09 = 0;
    goto label_0x44bbf4;

label_0x44bbf0: ;
    goto label_0x44bc84;

label_0x44bc00: ;
    r24 = DYCallSDK(dispatch_once, 0x8903d0, __global_block_0x44bcc4);
    goto label_0x44bb90;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r25 = DYCallSDK(objc_begin_catch, r24, __global_block_0x44bcc4);
    r26 = DYCallSDK(objc_end_catch, r25, __global_block_0x44bcc4);
    goto label_0x44bbe4;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r27 = DYCallSDK(objc_begin_catch, r26, __global_block_0x44bcc4);
    r28 = DYCallSDK(objc_end_catch, r27, __global_block_0x44bcc4);
    goto label_0x44bb4c;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r29 = DYCallSDK(objc_begin_catch, r28, __global_block_0x44bcc4);
    r30 = DYCallSDK(objc_end_catch, r29, __global_block_0x44bcc4);
    goto label_0x44bafc;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r31 = DYCallSDK(objc_begin_catch, r30, __global_block_0x44bcc4);
    r32 = DYCallSDK(objc_end_catch, r31, __global_block_0x44bcc4);
    goto label_0x44bc80;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r33 = DYCallSDK(objc_begin_catch, r32, __global_block_0x44bcc4);
    r34 = DYCallSDK(objc_end_catch, r33, __global_block_0x44bcc4);

label_0x44bc7c: ;

label_0x44bc80: ;
    return 0;
    if (w1 != 1) goto label_0x44bcb4;
    r35 = DYCallSDK(objc_begin_catch, 0);
    r36 = DYCallSDK(objc_end_catch, r35);
    goto label_0x44baa4;

label_0x44bcb4: ;
    r37 = __Unwind_Resume();

label_0x44baa4: ;
label_0x44bafc: ;
label_0x44bbf4: ;
label_0x44bc84: ;
label_0x44bc88: ;
    return (DYVal)DYVal();
}

// [0x44bcb8..0x44bcc4]
DYVal hook_or_fn_0x44bcb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(g_data_0x8903c8, @selector(removeObject:), arg0[0x20]);
}

// [0x44bcc4..0x44bcf8] // GlobalBlock struct @ 0x74c9f8 | Refs: NSMutableArray
DYVal __global_block_invoke_0x44bcc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x8903c8 = r1;
    return g_data_0x8903c8;
}

// [0x44bd6c..0x44bdb0]
DYVal hook_or_fn_0x44bd6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x8904c0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x44be0c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x44bda4;
    r3 = hook_or_fn_0x44be00(r2, arg1, arg2, arg3);
    goto label_0x44bda8;

label_0x44bda4: ;

label_0x44bda8: ;
    return v0;
}

// [0x44bdb0..0x44be00]
DYVal hook_or_fn_0x44bdb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x44be00(arg0, arg1, arg2, arg3);
    if (r1 != 2) goto label_0x44bdd8;
    return r1;

label_0x44bdd8: ;
    return (g_data_0x8904c8)(arg0, arg1, arg2);
    r2 = hook_or_fn_0x44be0c(arg0, arg1, arg2);
    return hook_or_fn_0x44be9c(arg0, arg1, arg2);
}

// [0x44be00..0x44be0c] // Keys: DYInsFriendSendMessageMode
DYVal hook_or_fn_0x44be00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02c5e4(@"DYInsFriendSendMessageMode", arg1, arg2, arg3);
}

// [0x44be0c..0x44be9c] // Refs: NSHashTable, NSThread
DYVal hook_or_fn_0x44be0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    if (!arg0) goto label_0x44be90;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x44be6c;
    if (g_data_0x8904b0) goto label_0x44be64;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8904b0 = r2;
    r3 = DYMsg(g_data_0x8904b0, @selector(addObject:), arg0);
    goto label_0x44be90;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg0, arg3);
    return arg0;

label_0x44be64: ;
label_0x44be6c: ;
label_0x44be90: ;
    return (DYVal)DYVal();
}

// [0x44be9c..0x44bee4]
DYVal hook_or_fn_0x44be9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x44bee4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x44bed8;
    r2 = hook_or_fn_0x44be00(r1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(bounds));
    r4 = hook_or_fn_0x02d0ac(r1, arg1, arg2, arg3);

label_0x44bed8: ;
    return r1;
}

// [0x44bee4..0x44bf4c] // Refs: UIView
DYVal hook_or_fn_0x44bee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(sendMessageView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x44bf20;
    r2 = DYMsg(arg0, @selector(sendMessageView));
    goto label_0x44bf24;

label_0x44bf20: ;

label_0x44bf24: ;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, 0, r3);
    return ((cond != 0) ? DYVal(0 ) : DYVal(0));
}

// [0x44bf4c..0x44bf54]
DYVal hook_or_fn_0x44bf4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x44be0c(arg0[0x20], arg1, arg2, arg3);
}

// [0x44cbd8..0x44cc88] // Keys: DYInsStyleRightStackAlpha, DYInsStyleRightStackOffsetX, DYInsStyleRightStackOffsetY, DYInsStyleRightStackScale | Refs: NSUserDefaults
DYVal hook_or_fn_0x44cbd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x44cce8(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setDouble:forKey:), @"DYInsStyleRightStackOffsetX", arg3);
    r4 = DYMsg(r2, @selector(setDouble:forKey:), @"DYInsStyleRightStackOffsetY", arg3);
    r5 = DYMsg(r2, @selector(setDouble:forKey:), @"DYInsStyleRightStackScale", arg3);
    r6 = DYMsg(r2, @selector(setDouble:forKey:), @"DYInsStyleRightStackAlpha", arg3);
    r7 = DYMsg(r2, @selector(setDouble:forKey:), @"DYInsStyleRightStackSpacing", arg3);
    return r2;
}

// [0x44cc88..0x44ccb4]
DYVal hook_or_fn_0x44cc88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x44ccb4..0x44cce8] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x44ccb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(postNotificationName:object:), @"DIInsRightStackHUDStateDidChangeNotification", 0);
    return r2;
}

// [0x44cce8..0x44ce84] // Keys: DYInsStyleRightStackAlpha, DYInsStyleRightStackOffsetX, DYInsStyleRightStackOffsetY, DYInsStyleRightStackScale | Refs: NSUserDefaults
DYVal hook_or_fn_0x44cce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v8;
    double d0 = 0.0, d8 = 0.0;
    if (!(g_data_0x88bf0a & 1)) goto label_0x44ccf8;
    return arg0;

label_0x44ccf8: ;
    *(v8 + 0xf0a) = 1;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleRightStackOffsetX");
    r3 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleRightStackOffsetY");
    r4 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleRightStackScale");
    r5 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleRightStackAlpha");
    r6 = DYMsg(r1, @selector(objectForKey:), @"DYInsStyleRightStackSpacing");
    if (!r2) goto label_0x44cdc0;
    r7 = DYMsg(r2, @selector(doubleValue));

label_0x44cdc0: ;
    g_data_0x8904d0 = d0;
    if (!r3) goto label_0x44cdd4;
    r8 = DYMsg(r3, @selector(doubleValue));

label_0x44cdd4: ;
    g_data_0x8904d8 = d8;
    if (!r4) goto label_0x44ce0c;
    r9 = DYMsg(r4, @selector(doubleValue));

label_0x44ce0c: ;
    g_data_0x88b3f0 = d0;
    if (!r5) goto label_0x44ce34;
    r10 = DYMsg(r5, @selector(doubleValue));

label_0x44ce34: ;
    g_data_0x88b3e8 = d8;
    if (!r6) goto label_0x44ce58;
    r11 = DYMsg(r6, @selector(doubleValue));
    goto label_0x44ce5c;

label_0x44ce58: ;

label_0x44ce5c: ;
    g_data_0x88b3f8 = d0;
    return r1;
}

#pragma mark - @implementation DIInsLiveRightStackHUD

@implementation DIInsLiveRightStackHUD

// [0x44bf54..0x44c3f8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal v3, v5, v6, v7;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsLiveRightStackHUD")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x44c3e0;
    r2 = DYMsg(r1, @selector(layer));
    r3 = DYMsg(r2, @selector(setCornerRadius:), 22);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r6 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderWidth:), 0.6);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(r1, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderColor:), r10);
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setZPosition:), r10);
    r15 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 20);
    r16 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r15);
    r17 = DYMsg(r1, @selector(bounds));
    r18 = DYMsg(r16, @selector(setFrame:), CGRectMake(9999, 0.22, d2, d3));
    r19 = DYMsg(r16, @selector(setAutoresizingMask:), 18);
    r20 = DYMsg(r1, @selector(addSubview:), r16);
    r21 = DYCallSDK(CGRectGetWidth, r20, @selector(initWithFrame:), r16);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 12, (d10 + -124), 22));
    r23 = DYMsg(r22, @selector(setText:), @"右侧按钮实时调节");
    r24 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"右侧按钮实时调节", v3);
    r25 = DYMsg(r22, @selector(setFont:), r24);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r27 = DYMsg(r22, @selector(setTextColor:), r26);
    r28 = DYMsg(r1, @selector(addSubview:), r22);
    r29 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake((d10 + -108), 10, (d10 + -124), 26));
    r31 = DYMsg(r29, @selector(setTitle:forState:), @"重置", 0);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"重置", 0);
    r33 = DYMsg(r29, @selector(setTitleColor:forState:), r32, 0);
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r32, 0);
    r35 = DYMsg(r29, @selector(titleLabel));
    r36 = DYMsg(r35, @selector(setFont:), r34);
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r34, 0);
    r38 = DYMsg(r29, @selector(setBackgroundColor:), r37);
    r39 = DYMsg(r29, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 13);
    r41 = DYMsg(r29, @selector(addTarget:action:forControlEvents:), r1, @selector(handleReset), 64);
    r42 = DYMsg(r1, @selector(addSubview:), r29);
    r43 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r44 = DYMsg(r43, @selector(setFrame:), CGRectMake((d10 + -56), 10, 44, 26));
    r45 = DYMsg(r43, @selector(setTitle:forState:), @"完成", 0);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r47 = DYMsg(r43, @selector(setTitleColor:forState:), r46, 0);
    r48 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r46, 0);
    r49 = DYMsg(r43, @selector(titleLabel));
    r50 = DYMsg(r49, @selector(setFont:), r48);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r52 = DYMsg(r43, @selector(setBackgroundColor:), r51);
    r53 = DYMsg(r43, @selector(layer));
    r54 = DYMsg(r53, @selector(setCornerRadius:), 13);
    r55 = DYMsg(r43, @selector(addTarget:action:forControlEvents:), r1, @selector(handleDone), 64);
    r56 = DYMsg(r1, @selector(addSubview:), r43);
    r57 = hook_or_fn_0x44d008(r56, @selector(initWithFrame:), r43, @selector(handleDone));
    r58 = DYMsg(r1, @selector(makeRow:y:slider:min:max:val:), @"左右偏移", &(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_slX), 64, v5, v6, v7);
    ((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_lblX = r58;
    r59 = hook_or_fn_0x44d038(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_lblX, @selector(initWithFrame:), @"左右偏移", &(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_slX));
    r60 = DYMsg(r1, @selector(makeRow:y:slider:min:max:val:), @"上下偏移", &(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_slY), 64, v5, v6, v7);
    ((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_lblY = r60;
    r61 = hook_or_fn_0x44d068(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_lblY, @selector(initWithFrame:), @"上下偏移", &(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_slY));
    r62 = DYMsg(r1, @selector(makeRow:y:slider:min:max:val:), @"整体缩放", &(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_slS), 64, v5, v6, v7);
    ((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_lblS = r62;
    r63 = hook_or_fn_0x44d098(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_lblS, @selector(initWithFrame:), @"整体缩放", &(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_slS));
    r64 = DYMsg(r1, @selector(makeRow:y:slider:min:max:val:), @"透明度", &(((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_slA), 64, v5, v6, v7);
    ((DIInsLiveRightStackHUD *)(id)DYVal(r1))->_lblA = r64;
    r65 = DYMsg(r1, @selector(refreshLabels));
    r66 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handlePan:));
    r67 = DYMsg(r66, @selector(setDelegate:), r1);
    r68 = DYMsg(r66, @selector(setCancelsTouchesInView:), 0);
    r69 = DYMsg(r1, @selector(addGestureRecognizer:), r66);

label_0x44c3e0: ;
    return r1;
}

// [0x44c3f8..0x44c410]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1;
    r1 = hook_or_fn_0x44cf74(shouldReceiveTouch, gestureRecognizer, shouldReceiveTouch);
    return r1;
}

// [0x44c410..0x44c5b4]
- (id)makeRow:(id)makeRow y:(double)y slider:(id *)slider min:(float)min max:(float)max val:(float)val {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    double d11 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, makeRow, y);
    r3 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, y, 70, 16));
    r4 = DYMsg(r3, @selector(setText:), makeRow);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), makeRow, y);
    r6 = DYMsg(r3, @selector(setFont:), r5);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r5, y);
    r8 = DYMsg(r3, @selector(setTextColor:), r7);
    r9 = DYMsg(self, @selector(addSubview:), r3);
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d12 + -76), 1, 60, 16));
    r11 = DYMsg(r10, @selector(setTextAlignment:), 2);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, y);
    r13 = DYMsg(r10, @selector(setFont:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r15 = DYMsg(r10, @selector(setTextColor:), r14);
    r16 = DYMsg(self, @selector(addSubview:), r10);
    r17 = DYMsg(DYMsg(objc_getClass("UISlider"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, (d11 + 16), (d12 + -32), 26));
    r18 = DYMsg(r17, @selector(setMinimumValue:), r10);
    r19 = DYMsg(r17, @selector(setMaximumValue:), r10);
    r20 = DYMsg(r17, @selector(setValue:), r10);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r22 = DYMsg(r17, @selector(setMinimumTrackTintColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r21, y);
    r24 = DYMsg(r17, @selector(setMaximumTrackTintColor:), r23);
    r25 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, @selector(handleSliderChanged), 0x1000);
    r26 = DYMsg(r17, @selector(addTarget:action:forControlEvents:), self, @selector(handleSliderCommit), 448);
    r27 = DYMsg(self, @selector(addSubview:), r17);
    if (!y) goto label_0x44c5a0;
    *y = r17;
    return r10;

label_0x44c5a0: ;
    return (id)DYVal();
}

// [0x44c5b4..0x44c6fc]
- (void)refreshLabels {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(self, @selector(slY));
    r2 = DYMsg(r1, @selector(value));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%+.0fpt");
    r4 = DYMsg(self, @selector(lblY));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(slX));
    r7 = DYMsg(r6, @selector(value));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%+.0fpt");
    r9 = DYMsg(self, @selector(lblX));
    r10 = DYMsg(r9, @selector(setText:), r8);
    r11 = DYMsg(self, @selector(slS));
    r12 = DYMsg(r11, @selector(value));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r14 = DYMsg(self, @selector(lblS));
    r15 = DYMsg(r14, @selector(setText:), r13);
    r16 = DYMsg(self, @selector(slA));
    r17 = DYMsg(r16, @selector(value));
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f%%");
    r19 = DYMsg(self, @selector(lblA));
    r20 = DYMsg(r19, @selector(setText:), r18);
    return;
}

// [0x44c6fc..0x44c7e8]
- (void)handleSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(refreshLabels));
    g_data_0x88bf0a = 1;
    r2 = DYMsg(self, @selector(slX));
    r3 = DYMsg(r2, @selector(value));
    g_data_0x8904d0 = d0;
    r4 = DYMsg(self, @selector(slY));
    r5 = DYMsg(r4, @selector(value));
    g_data_0x8904d8 = d0;
    r6 = DYMsg(self, @selector(slS));
    r7 = DYMsg(r6, @selector(value));
    g_data_0x88b3f0 = 0.6;
    r8 = DYMsg(self, @selector(slA));
    r9 = DYMsg(r8, @selector(value));
    g_data_0x88b3e8 = 0.15;
    r10 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r11 = DYMsg(r10, @selector(postNotificationName:object:), @"DIInsRightStackLiveDidChangeNotification", 0);
    return;
}

// [0x44c7e8..0x44c7ec]
- (void)handleSliderCommit {
    hook_or_fn_0x44cbd8(self);
    return;
}

// [0x44c7ec..0x44c87c]
- (void)handleReset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = DYMsg(self, @selector(slX));
    r2 = DYMsg(r1, @selector(setValue:), v2);
    r3 = DYMsg(self, @selector(slY));
    r4 = DYMsg(r3, @selector(setValue:), v2);
    r5 = DYMsg(self, @selector(slS));
    r6 = DYMsg(r5, @selector(setValue:), v2);
    r7 = DYMsg(self, @selector(slA));
    r8 = DYMsg(r7, @selector(setValue:), v2);
    r9 = hook_or_fn_0x44ce84(r7);
    DYMsg(self, @selector(refreshLabels));
    return;
}

// [0x44c87c..0x44c8d4]
- (void)handleDone {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = hook_or_fn_0x44cbd8(self);
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x44c8d4..0x44c9d4]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v3, v30;
    r1 = DYMsg(self, @selector(superview));
    r2 = DYMsg(handlePan, @selector(translationInView:), r1);
    r3 = DYMsg(self, @selector(center));
    r4 = DYMsg(self, @selector(superview));
    if (!r4) goto label_0x44c99c;
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, r1);
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30, r1);
    r9 = DYMsg(self, @selector(superview));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, v30, r1);
    r12 = DYMsg(self, @selector(superview));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYCallSDK(CGRectGetHeight, r13, v30, r1);

label_0x44c99c: ;
    r15 = DYMsg(self, @selector(setCenter:), v2);
    r16 = DYMsg(self, @selector(superview));
    r17 = DYMsg(handlePan, @selector(setTranslation:inView:), r16, v3);
    return;
}

// [0x44c9d4..0x44c9e0]
- (id)slY {
    return self->_slY;
}

// [0x44c9e0..0x44ca0c]
- (void)setSlY:(id)slY {
    self->_slY = slY;
    return;
}

// [0x44ca0c..0x44ca18]
- (id)slX {
    return self->_slX;
}

// [0x44ca18..0x44ca44]
- (void)setSlX:(id)slX {
    self->_slX = slX;
    return;
}

// [0x44ca44..0x44ca50]
- (id)slS {
    return self->_slS;
}

// [0x44ca50..0x44ca7c]
- (void)setSlS:(id)slS {
    self->_slS = slS;
    return;
}

// [0x44ca7c..0x44ca88]
- (id)slA {
    return self->_slA;
}

// [0x44ca88..0x44cab4]
- (void)setSlA:(id)slA {
    self->_slA = slA;
    return;
}

// [0x44cab4..0x44cac0]
- (id)lblY {
    return self->_lblY;
}

// [0x44cac0..0x44caec]
- (void)setLblY:(id)lblY {
    self->_lblY = lblY;
    return;
}

// [0x44caec..0x44caf8]
- (id)lblX {
    return self->_lblX;
}

// [0x44caf8..0x44cb24]
- (void)setLblX:(id)lblX {
    self->_lblX = lblX;
    return;
}

// [0x44cb24..0x44cb30]
- (id)lblS {
    return self->_lblS;
}

// [0x44cb30..0x44cb5c]
- (void)setLblS:(id)lblS {
    self->_lblS = lblS;
    return;
}

// [0x44cb5c..0x44cb68]
- (id)lblA {
    return self->_lblA;
}

// [0x44cb68..0x44cb94]
- (void)setLblA:(id)lblA {
    self->_lblA = lblA;
    return;
}


@end
