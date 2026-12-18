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
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x44a9c4;
    r3 = [(id)arg0 count];
    if (!r3) goto label_0x44a9c4;
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r4) goto label_0x44a9bc;

label_0x44a814: ;

label_0x44a818: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x44a828;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x44a828: ;
    r6 = [UIColor class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x44a848;
    goto label_0x44a96c;

label_0x44a848: ;
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x44a918;
    r10 = [v8[0] stringByReplacingOccurrencesOfString:@"#" withString:@""];
    r11 = [(id)r10 length];
    if (r11 < 6) goto label_0x44a94c;
    r12 = [(id)r10 substringToIndex:6];
    r13 = [NSScanner scannerWithString:r12];
    r14 = [(id)r13 scanHexInt:&local_0x28];
    if (!r14) goto label_0x44a954;
    r15 = [UIColor colorWithRed:&local_0x28 green:@"" blue:v4 alpha:v5];
    goto label_0x44a964;

label_0x44a918: ;
    r16 = DY_SDK_CALL(CFGetTypeID, r15);
    r17 = DY_SDK_CALL(CGColorGetTypeID, r16);
    if (r16 != r17) goto label_0x44a994;
    r18 = [UIColor colorWithCGColor:r15];
    goto label_0x44a96c;

label_0x44a94c: ;
    goto label_0x44a968;

label_0x44a954: ;

label_0x44a964: ;

label_0x44a96c: ;
    if (!0) goto label_0x44a994;
    r19 = [0 getHue:&local_0x28 saturation:&local_0x20 brightness:&local_0x18 alpha:&local_0x10];
    if (!r19) goto label_0x44a98c;

label_0x44a98c: ;
    if ((0 + 1) < r4) goto label_0x44a818;
    r20 = [(id)arg0 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r20) goto label_0x44a814;
    goto label_0x44a9c8;

label_0x44a9c4: ;
    if ((*stack_chk_guard) != v8) goto label_0x44a9ec;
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
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x44aa54;
    r3 = [(id)arg0 count];
    if (!r3) goto label_0x44aa54;
    r4 = [(id)arg0 firstObject];
    r5 = [UIColor class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x44aa60;
    if (!(arg1 & 1)) goto label_0x44aa90;
    r7 = hook_or_fn_0x44ab48(r6, r5, arg2, arg3);
    goto label_0x44aa9c;
    goto label_0x44aaa4;

label_0x44aa60: ;
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r8);
    if (!(r9 & 1)) goto label_0x44aab4;
    tmp10 = ((arg0 != 0) ? @[@"#DBE0E6", @"#DBE0E6"] : @[@"#FFD400", @"#FF7000", @"#FF0067", @"#E700CB"]);
    goto label_0x44aaa0;

label_0x44aa90: ;
    r11 = hook_or_fn_0x44aafc();

label_0x44aa9c: ;
    return v0;

label_0x44aab4: ;
    r12 = DY_SDK_CALL(CFGetTypeID, r4);
    r13 = DY_SDK_CALL(CGColorGetTypeID, r12);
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
    r1 = DY_SDK_CALL(dispatch_once, 0x8904a8, __global_block_0x44acec);
    goto label_0x44ab18;
    return (DYVal)DYVal();
}

// [0x44ab48..0x44abcc] // Refs: NSArray, UIColor
DYVal hook_or_fn_0x44ab48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal stack_chk_guard, v4, v5;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r2 = [NSArray arrayWithObjects:&local_0x8 count:2];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x44abc8;
    return r2;

label_0x44abc8: ;
    return (DYVal)DYVal();
}

// [0x44abcc..0x44ac6c] // Refs: NSMutableArray
DYVal hook_or_fn_0x44abcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray arrayWithCapacity:4];
    r2 = hook_or_fn_0x44aafc(r1, arg1, 4, arg3);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x44ac50;

label_0x44ac18: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x44ac28;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] CGColor];
    r6 = [(id)r1 addObject:r5];
    if ((0 + 1) < r3) goto label_0x44ac1c;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x44ac18;
    if ((*stack_chk_guard) != (*v8)) goto label_0x44ac68;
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
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 CGColor];
    r4 = [(id)r2 CGColor];
    r5 = [NSArray arrayWithObjects:&local_0x8 count:2];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x44ace8;
    return r5;

label_0x44ace8: ;
    return (DYVal)DYVal();
}

// [0x44acec..0x44add8] // GlobalBlock struct @ 0x74ca58 | Refs: NSArray, UIColor
DYVal __global_block_invoke_0x44acec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal stack_chk_guard, v4, v5;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r3 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r4 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r5 = [NSArray arrayWithObjects:&local_0x8 count:4];
    g_data_0x8904a0 = r5;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x44add4;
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
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(gradientLayer));
    if (!(r4 & 1)) goto label_0x44ae60;
    r5 = [(id)arg0 performSelector:@selector(gradientLayer)];
    goto label_0x44ae64;
    if (@selector(gradientLayer) != 1) goto label_0x44b048;
    r6 = DY_SDK_CALL(objc_begin_catch, r5, @selector(gradientLayer), @selector(gradientLayer));
    r7 = DY_SDK_CALL(objc_end_catch, r6, @selector(gradientLayer), @selector(gradientLayer));

label_0x44ae60: ;

label_0x44ae64: ;
    r8 = [CAGradientLayer class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r8);
    if (!(r9 & 1)) goto label_0x44af10;
    r10 = [0 colors];
    r11 = hook_or_fn_0x44a7ac(r10, r8);
    if (!r11) goto label_0x44aeb4;
    r12 = hook_or_fn_0x44ac6c(r10, r8);
    goto label_0x44aec0;

label_0x44aeb4: ;
    r13 = hook_or_fn_0x44abcc();

label_0x44aec0: ;
    r14 = [0 setColors:v0];
    if (!(r11 & 1)) goto label_0x44aee4;
    goto label_0x44aef0;

label_0x44aee4: ;

label_0x44aef0: ;
    r15 = [0 setLocations:v2];
    r16 = [0 setStartPoint:v2];
    r17 = [0 setEndPoint:v2];
    r18 = [(id)arg0 layer];
    r19 = [(id)r18 sublayers];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r20) goto label_0x44b020;

label_0x44af48: ;
    if ((*v8) == (*v8)) goto label_0x44af58;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = [CAGradientLayer class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r22);
    if (!(r23 & 1)) goto label_0x44b00c;
    r24 = [(*v8)[0] colors];
    r25 = hook_or_fn_0x44a7ac(r24, r22);
    if (!r25) goto label_0x44afac;
    r26 = hook_or_fn_0x44ac6c(r24, r22);
    goto label_0x44afc0;

label_0x44afac: ;
    r27 = hook_or_fn_0x44abcc();

label_0x44afc0: ;
    r28 = [(*v8)[0] setColors:v2];
    if (!(r25 & 1)) goto label_0x44afdc;
    goto label_0x44afe8;

label_0x44afe8: ;
    r29 = [(*v8)[0] setLocations:v2];
    r30 = [(*v8)[0] setStartPoint:v2];
    r31 = [(*v8)[0] setEndPoint:v2];
    if ((0 + 1) < r20) goto label_0x44af4c;
    r32 = [(id)r19 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r32) goto label_0x44af48;
    if ((*stack_chk_guard) != v8) goto label_0x44b044;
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
    r2 = [(id)arg0 isHidden];
    if (!(r2 & 1)) goto label_0x44b088;
    goto label_0x44b09c;
    r3 = [(id)arg0 alpha];

label_0x44b09c: ;
    r4 = [(id)arg0 superview];
    if (!(d0 > 0.05)) goto label_0x44b20c;
    r5 = [(id)arg0 viewWithTag:0x265d];
    if (r5) goto label_0x44b0fc;
    r6 = [(id)arg0 bounds];
    r7 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r8 = [(id)r7 setTag:0x265d];
    r9 = [(id)r7 setContentMode:1];
    r10 = [(id)r7 setUserInteractionEnabled:0];
    r11 = [(id)arg0 addSubview:r7];
    r12 = [(id)arg0 subviews];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0x100) count:16];
    if (!r13) goto label_0x44b178;

label_0x44b134: ;

label_0x44b138: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x44b148;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x44b148: ;
    r15 = [v8[0] tag];
    if (r15 == 0x265d) goto label_0x44b160;
    r16 = [v8[0] setHidden:1];
    if ((0 + 1) < r13) goto label_0x44b138;
    r17 = [(id)r12 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0x100) count:16];
    if (r17) goto label_0x44b134;
    r18 = [(id)arg0 bounds];
    r19 = DY_SDK_CALL(CGRectGetWidth, r18, &local_0x110, (v29 - 0x100));
    r20 = [(id)arg0 bounds];
    r21 = DY_SDK_CALL(CGRectGetHeight, r20, &local_0x110, (v29 - 0x100));
    r22 = [(id)arg0 bounds];
    r23 = DY_SDK_CALL(CGRectGetWidth, r22, &local_0x110, (v29 - 0x100));
    r24 = [(id)arg0 bounds];
    r25 = DY_SDK_CALL(CGRectGetHeight, r24, &local_0x110, (v29 - 0x100));
    r26 = [(id)r7 setFrame:CGRectMake(((((d0 * 0.86) * 0.72) - d8) - d9), (((((d0 * 0.86) * 0.72) - d8) - d9) * 0.5), d2, d3)];
    r27 = hook_or_fn_0x449ff8(r26, &local_0x110, (v29 - 0x100));
    r28 = [(id)r7 setImage:r27];
    r29 = [(id)r7 setHidden:0];

label_0x44b20c: ;
    if (!v0) goto label_0x44b3f8;
    r30 = [(id)v0 subviews];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0xd0 objects:&local_0x250 count:16];
    if (!r31) goto label_0x44b3f0;

label_0x44b258: ;
    if ((*v8) == (*v8)) goto label_0x44b26c;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x44b26c: ;
    r33 = [v8[0] class];
    r34 = DY_SDK_CALL(NSStringFromClass, r33);
    r35 = [(id)r34 isEqualToString:@"AFDColorRingView"];
    if (!r35) goto label_0x44b3d8;
    if (!(d0 > 0.05)) goto label_0x44b3c4;
    r36 = [v8[0] setHidden:0];
    r37 = [v8[0] subviews];
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d0 count:16];
    if (!r38) goto label_0x44b3ac;

label_0x44b2d4: ;

label_0x44b2d8: ;
    if ((*v8) == (*v8)) goto label_0x44b2e8;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x44b2e8: ;
    r40 = [v8[0] layer];
    r41 = [(id)r40 sublayers];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r42) goto label_0x44b390;

label_0x44b328: ;
    if ((*v8) == (*v8)) goto label_0x44b338;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x44b338: ;
    r44 = [CAGradientLayer class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r44);
    if (!(r45 & 1)) goto label_0x44b378;
    r46 = hook_or_fn_0x449eb8(v8[0], r44);
    r47 = [v8[0] setColors:r46];
    r48 = [v8[0] setLocations:@[@(0.0), @(0.52), @(1.0)]];
    if ((0 + 1) < r42) goto label_0x44b32c;
    r49 = [(id)r41 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r49) goto label_0x44b328;
    if ((0 + 1) < r38) goto label_0x44b2d8;
    r50 = [(id)r37 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d0 count:16];
    if (r50) goto label_0x44b2d4;

label_0x44b3c4: ;
    r51 = [v8[0] bounds];
    r52 = hook_or_fn_0x44a0d8(v8[0], (d0 > 0.05));
    if ((r50 + 1) < (0 + 1)) goto label_0x44b260;
    r53 = [(id)r46 countByEnumeratingWithState:&local_0xd0 objects:&local_0x250 count:16];
    if (r53) goto label_0x44b258;

label_0x44b3f8: ;
    if ((*stack_chk_guard) != v8) goto label_0x44b414;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x44b44c;
    r2 = hook_or_fn_0x44b460(r1, arg1, arg2, arg3);
    r3 = [(id)r2 containsObject:arg0];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x890488, __global_block_0x44b4ac);
    goto label_0x44b47c;
    return (DYVal)DYVal();
}

// [0x44b4ac..0x44b4e0] // GlobalBlock struct @ 0x74ca18 | Refs: NSMutableSet
DYVal __global_block_invoke_0x44b4ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableSet set];
    g_data_0x890480 = r1;
    return g_data_0x890480;
}

// [0x44b4e0..0x44b51c]
DYVal hook_or_fn_0x44b4e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x44b510;
    r2 = hook_or_fn_0x44b460(r1, arg1, arg2, arg3);
    r3 = [(id)r2 addObject:arg0];

label_0x44b510: ;
    return arg0;
}

// [0x44b51c..0x44b564]
DYVal hook_or_fn_0x44b51c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x44b550;
    r2 = hook_or_fn_0x44b564(r1, arg1, arg2, arg3);
    r3 = [(id)r2 containsObject:arg0];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x890498, __global_block_0x44b5b0);
    goto label_0x44b580;
    return (DYVal)DYVal();
}

// [0x44b5b0..0x44b5e4] // GlobalBlock struct @ 0x74ca38 | Refs: NSMutableSet
DYVal __global_block_invoke_0x44b5b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableSet set];
    g_data_0x890490 = r1;
    return g_data_0x890490;
}

// [0x44b5e4..0x44b620]
DYVal hook_or_fn_0x44b5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x44b614;
    r2 = hook_or_fn_0x44b564(r1, arg1, arg2, arg3);
    r3 = [(id)r2 addObject:arg0];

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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x44b68c;
    r2 = hook_or_fn_0x44b564(r1, arg1, v30, arg3);
    r3 = [(id)r2 containsObject:arg1];
    if (!(r3 & 1)) goto label_0x44b664;
    goto label_0x44b9d8;

label_0x44b664: ;
    r4 = hook_or_fn_0x44b460();
    r5 = [(id)r4 containsObject:arg1];
    if (!(r5 & 1)) goto label_0x44b68c;
    goto label_0x44b9dc;

label_0x44b68c: ;
    if (!arg0) goto label_0x44b7cc;
    r6 = hook_or_fn_0x449f9c(arg0, @"storyRing");
    if (!r6) goto label_0x44b7c8;
    r7 = hook_or_fn_0x449f9c(r6, @"storyCount");
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, @selector(integerValue));
    if (!(r8 & 1)) goto label_0x44b708;
    r9 = [(id)r7 integerValue];
    if (r9 < 1) goto label_0x44b708;
    r10 = [(id)arg1 length];
    if (!r10) goto label_0x44b7b4;
    r11 = hook_or_fn_0x44b564(r10, @selector(integerValue));
    r12 = [(id)r11 addObject:arg1];
    goto label_0x44b7b0;

label_0x44b708: ;
    r13 = hook_or_fn_0x449f9c(r6, @"hasUnreadStory");
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, @selector(boolValue));
    if (!(r14 & 1)) goto label_0x44b75c;
    r15 = [(id)r13 boolValue];
    if (!r15) goto label_0x44b75c;
    r16 = [(id)arg1 length];
    if (!r16) goto label_0x44b7b0;
    r17 = hook_or_fn_0x44b564(r16, @selector(boolValue));
    r18 = [(id)r17 addObject:arg1];
    goto label_0x44b7ac;

label_0x44b75c: ;
    r19 = hook_or_fn_0x449f9c(r6, @"storyRingsModelArray");
    r20 = [NSArray class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x44b7bc;
    r22 = [(id)r19 count];
    if (!r22) goto label_0x44b7bc;
    r23 = [(id)arg1 length];
    if (!r23) goto label_0x44b7ac;
    r24 = hook_or_fn_0x44b564(r23, r20);
    r25 = [(id)r24 addObject:arg1];

label_0x44b7b4: ;
    goto label_0x44b9d4;
    r26 = [(id)arg1 length];
    if (!r26) goto label_0x44b964;
    if (g_data_0x8903c0 != -1) goto label_0x44b97c;

label_0x44b7e4: ;
    r27 = DY_SDK_CALL(CACurrentMediaTime);
    r28 = [(id)g_data_0x8903b8 objectForKeyedSubscript:arg1];
    if (!r28) goto label_0x44b824;
    r29 = [(id)r28 doubleValue];
    if ((d8 - d0) <= 6) goto label_0x44b824;
    goto label_0x44b9d8;

label_0x44b824: ;
    r30 = [NSNumber numberWithDouble:d0];
    r31 = [(id)g_data_0x8903b8 setObject:r30 forKeyedSubscript:arg1];
    if (!DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig")) goto label_0x44b9d8;
    if (!DY_SDK_CALL(NSClassFromString, @"AFDColorRingFacade")) goto label_0x44b9d8;
    r32 = DY_SDK_CALL(NSSelectorFromString, @"initWithUserModel:scene:type:", r30, arg1);
    r33 = DY_SDK_CALL(NSSelectorFromString, @"initWithUID:scene:type:", r30, arg1);
    if (!arg0) goto label_0x44b8a8;
    r34 = [DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") instancesRespondToSelector:r32];
    if (!r34) goto label_0x44b8a8;
    r35 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") alloc], r32, arg0);
    if (r35) goto label_0x44b8dc;
    r36 = [DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") instancesRespondToSelector:r33];
    if (!r36) goto label_0x44b9cc;
    r37 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") alloc], r33, arg1);
    if (!r37) goto label_0x44b9d0;
    r38 = DY_SDK_CALL(NSSelectorFromString, @"initWithConfig:", r33, arg1, @"others_homepage_profile");
    r39 = [DY_SDK_CALL(NSClassFromString, @"AFDColorRingFacade") instancesRespondToSelector:r38];
    if (!r39) goto label_0x44b9d0;
    r40 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AFDColorRingFacade") alloc], r38, r37);
    if (!r40) goto label_0x44b9d0;
    r41 = hook_or_fn_0x449f9c(r40, @"currentStatus", r37, @"others_homepage_profile");
    r42 = DY_SDK_CALL(objc_opt_respondsToSelector, r41, @selector(integerValue), r37, @"others_homepage_profile");
    if (!(r42 & 1)) goto label_0x44b96c;
    r43 = [(id)r41 integerValue];
    if ((r43 - 1) hi 1) goto label_0x44b96c;
    r44 = hook_or_fn_0x44b564(r43, @selector(integerValue), r37, @"others_homepage_profile");
    r45 = [(id)r44 addObject:arg1];
    goto label_0x44b970;

label_0x44b964: ;
    goto label_0x44b9dc;

label_0x44b96c: ;
    goto label_0x44b9d4;

label_0x44b97c: ;
    r46 = DY_SDK_CALL(dispatch_once, 0x8903c0, __global_block_0x44b9f4);
    goto label_0x44b7e4;
    if (__global_block_0x44b9f4 != 1) goto label_0x44b9f0;
    r47 = DY_SDK_CALL(objc_begin_catch, r46, __global_block_0x44b9f4);
    r48 = DY_SDK_CALL(objc_end_catch, r47, __global_block_0x44b9f4);
    goto label_0x44b9d0;
    if (__global_block_0x44b9f4 != 1) goto label_0x44b9f0;
    r49 = DY_SDK_CALL(objc_begin_catch, r48, __global_block_0x44b9f4);
    r50 = DY_SDK_CALL(objc_end_catch, r49, __global_block_0x44b9f4);
    goto label_0x44b8a8;
    if (__global_block_0x44b9f4 != 1) goto label_0x44b9f0;
    r51 = DY_SDK_CALL(objc_begin_catch, r50, __global_block_0x44b9f4);
    r52 = DY_SDK_CALL(objc_end_catch, r51, __global_block_0x44b9f4);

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
    r1 = [NSMutableDictionary dictionary];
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
    if (!DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig")) goto label_0x44bc88;
    if (!DY_SDK_CALL(NSClassFromString, @"AFDColorRingFacade")) goto label_0x44bc88;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"initWithUserModel:scene:type:", arg1, arg2, v30);
    r2 = DY_SDK_CALL(NSSelectorFromString, @"initWithUID:scene:type:", arg1, arg2, v30);
    if (!arg0) goto label_0x44baa4;
    r3 = [DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") instancesRespondToSelector:r1];
    if (!r3) goto label_0x44baa4;
    r4 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") alloc], r1, arg0);
    if (r4) goto label_0x44bae0;
    r5 = [(id)arg1 length];
    if (!r5) goto label_0x44bc7c;
    r6 = [DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") instancesRespondToSelector:r2];
    if (!r6) goto label_0x44bc7c;
    r7 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AFDColorRingConfig") alloc], r2, arg1);
    if (!r7) goto label_0x44bc80;

label_0x44bae0: ;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"setShouldShowLoadingOnClick:");
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x44bafc;
    r10 = objc_msgSend(r7, r8, 0);
    r11 = DY_SDK_CALL(NSSelectorFromString, @"initWithConfig:", r8, 0);
    r12 = [DY_SDK_CALL(NSClassFromString, @"AFDColorRingFacade") instancesRespondToSelector:r11];
    if (!r12) goto label_0x44bc80;
    r13 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AFDColorRingFacade") alloc], r11, r7);
    if (!r13) goto label_0x44bc80;
    if (!arg2) goto label_0x44bb4c;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"setTransitionStartView:", r11, r7);
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r14, r7);
    if (!(r15 & 1)) goto label_0x44bb4c;
    r16 = objc_msgSend(r13, r14, arg2);

label_0x44bb4c: ;
    r17 = hook_or_fn_0x449f9c(r13, @"transitionManager");
    r18 = DY_SDK_CALL(NSSelectorFromString, @"transferToStory25Feed", @"transitionManager");
    if (!r17) goto label_0x44bbf0;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, r17, r18);
    if (!(r19 & 1)) goto label_0x44bbf0;
    if (g_data_0x8903d0 != -1) goto label_0x44bc00;

label_0x44bb90: ;
    r20 = [(id)g_data_0x8903c8 addObject:r13];
    r21 = DY_SDK_CALL(dispatch_time, 0, 0xee6b2800, r13);
    r22 = DY_SDK_CALL(dispatch_after, r21, dispatch_main_q, &local_0x8);
    g_data_0x88bf09 = 1;
    r23 = objc_msgSend(r17, r18, &local_0x8);

label_0x44bbe4: ;
    g_data_0x88bf09 = 0;
    goto label_0x44bbf4;

label_0x44bbf0: ;
    goto label_0x44bc84;

label_0x44bc00: ;
    r24 = DY_SDK_CALL(dispatch_once, 0x8903d0, __global_block_0x44bcc4);
    goto label_0x44bb90;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r25 = DY_SDK_CALL(objc_begin_catch, r24, __global_block_0x44bcc4);
    r26 = DY_SDK_CALL(objc_end_catch, r25, __global_block_0x44bcc4);
    goto label_0x44bbe4;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r27 = DY_SDK_CALL(objc_begin_catch, r26, __global_block_0x44bcc4);
    r28 = DY_SDK_CALL(objc_end_catch, r27, __global_block_0x44bcc4);
    goto label_0x44bb4c;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r29 = DY_SDK_CALL(objc_begin_catch, r28, __global_block_0x44bcc4);
    r30 = DY_SDK_CALL(objc_end_catch, r29, __global_block_0x44bcc4);
    goto label_0x44bafc;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r31 = DY_SDK_CALL(objc_begin_catch, r30, __global_block_0x44bcc4);
    r32 = DY_SDK_CALL(objc_end_catch, r31, __global_block_0x44bcc4);
    goto label_0x44bc80;
    if (__global_block_0x44bcc4 != 1) goto label_0x44bcb4;
    r33 = DY_SDK_CALL(objc_begin_catch, r32, __global_block_0x44bcc4);
    r34 = DY_SDK_CALL(objc_end_catch, r33, __global_block_0x44bcc4);

label_0x44bc7c: ;

label_0x44bc80: ;
    return 0;
    if (w1 != 1) goto label_0x44bcb4;
    r35 = DY_SDK_CALL(objc_begin_catch, 0);
    r36 = DY_SDK_CALL(objc_end_catch, r35);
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
    return [(id)g_data_0x8903c8 removeObject:arg0[0x20]];
}

// [0x44bcc4..0x44bcf8] // GlobalBlock struct @ 0x74c9f8 | Refs: NSMutableArray
DYVal __global_block_invoke_0x44bcc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableArray array];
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
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x44be6c;
    if (g_data_0x8904b0) goto label_0x44be64;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x8904b0 = r2;
    r3 = [(id)g_data_0x8904b0 addObject:arg0];
    goto label_0x44be90;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg0, arg3);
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
    r3 = [(id)r1 bounds];
    r4 = hook_or_fn_0x02d0ac(r1, arg1, arg2, arg3);

label_0x44bed8: ;
    return r1;
}

// [0x44bee4..0x44bf4c] // Refs: UIView
DYVal hook_or_fn_0x44bee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal cond;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(sendMessageView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x44bf20;
    r2 = [(id)arg0 sendMessageView];
    goto label_0x44bf24;

label_0x44bf20: ;

label_0x44bf24: ;
    r3 = [UIView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r3);
    return ((cond != 0) ? 0 : 0);
}

// [0x44bf4c..0x44bf54]
DYVal hook_or_fn_0x44bf4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x44be0c(arg0[0x20], arg1, arg2, arg3);
}

// [0x44cbd8..0x44cc88] // Keys: DYInsStyleRightStackAlpha, DYInsStyleRightStackOffsetX, DYInsStyleRightStackOffsetY, DYInsStyleRightStackScale | Refs: NSUserDefaults
DYVal hook_or_fn_0x44cbd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x44cce8(arg0, arg1, arg2, arg3);
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setDouble:@"DYInsStyleRightStackOffsetX" forKey:arg3];
    r4 = [(id)r2 setDouble:@"DYInsStyleRightStackOffsetY" forKey:arg3];
    r5 = [(id)r2 setDouble:@"DYInsStyleRightStackScale" forKey:arg3];
    r6 = [(id)r2 setDouble:@"DYInsStyleRightStackAlpha" forKey:arg3];
    r7 = [(id)r2 setDouble:@"DYInsStyleRightStackSpacing" forKey:arg3];
    return r2;
}

// [0x44cc88..0x44ccb4]
DYVal hook_or_fn_0x44cc88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

// [0x44ccb4..0x44cce8] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x44ccb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] removeFromSuperview];
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 postNotificationName:@"DIInsRightStackHUDStateDidChangeNotification" object:0];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsStyleRightStackOffsetX"];
    r3 = [(id)r1 objectForKey:@"DYInsStyleRightStackOffsetY"];
    r4 = [(id)r1 objectForKey:@"DYInsStyleRightStackScale"];
    r5 = [(id)r1 objectForKey:@"DYInsStyleRightStackAlpha"];
    r6 = [(id)r1 objectForKey:@"DYInsStyleRightStackSpacing"];
    if (!r2) goto label_0x44cdc0;
    r7 = [(id)r2 doubleValue];

label_0x44cdc0: ;
    g_data_0x8904d0 = d0;
    if (!r3) goto label_0x44cdd4;
    r8 = [(id)r3 doubleValue];

label_0x44cdd4: ;
    g_data_0x8904d8 = d8;
    if (!r4) goto label_0x44ce0c;
    r9 = [(id)r4 doubleValue];

label_0x44ce0c: ;
    g_data_0x88b3f0 = d0;
    if (!r5) goto label_0x44ce34;
    r10 = [(id)r5 doubleValue];

label_0x44ce34: ;
    g_data_0x88b3e8 = d8;
    if (!r6) goto label_0x44ce58;
    r11 = [(id)r6 doubleValue];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x44c3e0;
    r2 = [(id)r1 layer];
    r3 = [(id)r2 setCornerRadius:22];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
    r6 = [(id)r1 setClipsToBounds:1];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setBorderWidth:0.6];
    r9 = [UIColor colorWithWhite:1 alpha:v3];
    r10 = [(id)r9 CGColor];
    r11 = [(id)r1 layer];
    r12 = [(id)r11 setBorderColor:r10];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setZPosition:r10];
    r15 = [UIBlurEffect effectWithStyle:20];
    r16 = [[UIVisualEffectView alloc] initWithEffect:r15];
    r17 = [(id)r1 bounds];
    r18 = [(id)r16 setFrame:CGRectMake(9999, 0.22, d2, d3)];
    r19 = [(id)r16 setAutoresizingMask:18];
    r20 = [(id)r1 addSubview:r16];
    r21 = DY_SDK_CALL(CGRectGetWidth, r20, @selector(initWithFrame:), r16);
    r22 = [[UILabel alloc] initWithFrame:CGRectMake(16, 12, (d10 + -124), 22)];
    r23 = [(id)r22 setText:@"右侧按钮实时调节"];
    r24 = [UIFont systemFontOfSize:@"右侧按钮实时调节" weight:v3];
    r25 = [(id)r22 setFont:r24];
    r26 = [UIColor whiteColor];
    r27 = [(id)r22 setTextColor:r26];
    r28 = [(id)r1 addSubview:r22];
    r29 = [UIButton buttonWithType:1];
    r30 = [(id)r29 setFrame:CGRectMake((d10 + -108), 10, (d10 + -124), 26)];
    r31 = [(id)r29 setTitle:@"重置" forState:0];
    r32 = [UIColor colorWithWhite:@"重置" alpha:0];
    r33 = [(id)r29 setTitleColor:r32 forState:0];
    r34 = [UIFont systemFontOfSize:r32 weight:0];
    r35 = [(id)r29 titleLabel];
    r36 = [(id)r35 setFont:r34];
    r37 = [UIColor colorWithWhite:r34 alpha:0];
    r38 = [(id)r29 setBackgroundColor:r37];
    r39 = [(id)r29 layer];
    r40 = [(id)r39 setCornerRadius:13];
    r41 = [(id)r29 addTarget:r1 action:@selector(handleReset) forControlEvents:64];
    r42 = [(id)r1 addSubview:r29];
    r43 = [UIButton buttonWithType:1];
    r44 = [(id)r43 setFrame:CGRectMake((d10 + -56), 10, 44, 26)];
    r45 = [(id)r43 setTitle:@"完成" forState:0];
    r46 = [UIColor blackColor];
    r47 = [(id)r43 setTitleColor:r46 forState:0];
    r48 = [UIFont systemFontOfSize:r46 weight:0];
    r49 = [(id)r43 titleLabel];
    r50 = [(id)r49 setFont:r48];
    r51 = [UIColor whiteColor];
    r52 = [(id)r43 setBackgroundColor:r51];
    r53 = [(id)r43 layer];
    r54 = [(id)r53 setCornerRadius:13];
    r55 = [(id)r43 addTarget:r1 action:@selector(handleDone) forControlEvents:64];
    r56 = [(id)r1 addSubview:r43];
    r57 = hook_or_fn_0x44d008(r56, @selector(initWithFrame:), r43, @selector(handleDone));
    r58 = [(id)r1 makeRow:@"左右偏移" y:&(r1->_slX) slider:64 min:v5 max:v6 val:v7];
    r1->_lblX = r58;
    r59 = hook_or_fn_0x44d038(r1->_lblX, @selector(initWithFrame:), @"左右偏移", &(r1->_slX));
    r60 = [(id)r1 makeRow:@"上下偏移" y:&(r1->_slY) slider:64 min:v5 max:v6 val:v7];
    r1->_lblY = r60;
    r61 = hook_or_fn_0x44d068(r1->_lblY, @selector(initWithFrame:), @"上下偏移", &(r1->_slY));
    r62 = [(id)r1 makeRow:@"整体缩放" y:&(r1->_slS) slider:64 min:v5 max:v6 val:v7];
    r1->_lblS = r62;
    r63 = hook_or_fn_0x44d098(r1->_lblS, @selector(initWithFrame:), @"整体缩放", &(r1->_slS));
    r64 = [(id)r1 makeRow:@"透明度" y:&(r1->_slA) slider:64 min:v5 max:v6 val:v7];
    r1->_lblA = r64;
    r65 = [(id)r1 refreshLabels];
    r66 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handlePan:)];
    r67 = [(id)r66 setDelegate:r1];
    r68 = [(id)r66 setCancelsTouchesInView:0];
    r69 = [(id)r1 addGestureRecognizer:r66];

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
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, makeRow, y);
    r3 = [[UILabel alloc] initWithFrame:CGRectMake(16, y, 70, 16)];
    r4 = [(id)r3 setText:makeRow];
    r5 = [UIFont systemFontOfSize:makeRow weight:y];
    r6 = [(id)r3 setFont:r5];
    r7 = [UIColor colorWithWhite:r5 alpha:y];
    r8 = [(id)r3 setTextColor:r7];
    r9 = [self addSubview:r3];
    r10 = [[UILabel alloc] initWithFrame:CGRectMake((d12 + -76), 1, 60, 16)];
    r11 = [(id)r10 setTextAlignment:2];
    r12 = [UIFont monospacedDigitSystemFontOfSize:2 weight:y];
    r13 = [(id)r10 setFont:r12];
    r14 = [UIColor whiteColor];
    r15 = [(id)r10 setTextColor:r14];
    r16 = [self addSubview:r10];
    r17 = [[UISlider alloc] initWithFrame:CGRectMake(16, (d11 + 16), (d12 + -32), 26)];
    r18 = [(id)r17 setMinimumValue:r10];
    r19 = [(id)r17 setMaximumValue:r10];
    r20 = [(id)r17 setValue:r10];
    r21 = [UIColor whiteColor];
    r22 = [(id)r17 setMinimumTrackTintColor:r21];
    r23 = [UIColor colorWithWhite:r21 alpha:y];
    r24 = [(id)r17 setMaximumTrackTintColor:r23];
    r25 = [(id)r17 addTarget:self action:@selector(handleSliderChanged) forControlEvents:0x1000];
    r26 = [(id)r17 addTarget:self action:@selector(handleSliderCommit) forControlEvents:448];
    r27 = [self addSubview:r17];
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
    r1 = [self slY];
    r2 = [(id)r1 value];
    r3 = [NSString stringWithFormat:@"%+.0fpt"];
    r4 = [self lblY];
    r5 = [(id)r4 setText:r3];
    r6 = [self slX];
    r7 = [(id)r6 value];
    r8 = [NSString stringWithFormat:@"%+.0fpt"];
    r9 = [self lblX];
    r10 = [(id)r9 setText:r8];
    r11 = [self slS];
    r12 = [(id)r11 value];
    r13 = [NSString stringWithFormat:@"%.0f%%"];
    r14 = [self lblS];
    r15 = [(id)r14 setText:r13];
    r16 = [self slA];
    r17 = [(id)r16 value];
    r18 = [NSString stringWithFormat:@"%.0f%%"];
    r19 = [self lblA];
    r20 = [(id)r19 setText:r18];
    return;
}

// [0x44c6fc..0x44c7e8]
- (void)handleSliderChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0;
    r1 = [self refreshLabels];
    g_data_0x88bf0a = 1;
    r2 = [self slX];
    r3 = [(id)r2 value];
    g_data_0x8904d0 = d0;
    r4 = [self slY];
    r5 = [(id)r4 value];
    g_data_0x8904d8 = d0;
    r6 = [self slS];
    r7 = [(id)r6 value];
    g_data_0x88b3f0 = 0.6;
    r8 = [self slA];
    r9 = [(id)r8 value];
    g_data_0x88b3e8 = 0.15;
    r10 = NSNotificationCenter.defaultCenter;
    r11 = [(id)r10 postNotificationName:@"DIInsRightStackLiveDidChangeNotification" object:0];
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
    r1 = [self slX];
    r2 = [(id)r1 setValue:v2];
    r3 = [self slY];
    r4 = [(id)r3 setValue:v2];
    r5 = [self slS];
    r6 = [(id)r5 setValue:v2];
    r7 = [self slA];
    r8 = [(id)r7 setValue:v2];
    r9 = hook_or_fn_0x44ce84(r7);
    [self refreshLabels];
    return;
}

// [0x44c87c..0x44c8d4]
- (void)handleDone {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = hook_or_fn_0x44cbd8(self);
    r2 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;
}

// [0x44c8d4..0x44c9d4]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v2, v3, v30;
    r1 = [self superview];
    r2 = [handlePan translationInView:r1];
    r3 = [self center];
    r4 = [self superview];
    if (!r4) goto label_0x44c99c;
    r5 = [self bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, r1);
    r7 = [self bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, r1);
    r9 = [self superview];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, v30, r1);
    r12 = [self superview];
    r13 = [(id)r12 bounds];
    r14 = DY_SDK_CALL(CGRectGetHeight, r13, v30, r1);

label_0x44c99c: ;
    r15 = [self setCenter:v2];
    r16 = [self superview];
    r17 = [handlePan setTranslation:r16 inView:v3];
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

// [0x44cb94..0x44cbd8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
