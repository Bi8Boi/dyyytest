// ============================================================================
//  DITopDropCustomizeVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DITopDropCustomizeVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>
//  Layout    : Binary Class @ 0x888d38 | Instance Size: 48 bytes
//  Members   : 5 ivars, 9 properties, 29 methods, 26 helper/hook funcs
//  Pref Keys : DYInsTopDropMenuAnimStyle, DYInsTopDropMenuCustomize, DYInsTopDropMenuDimBackground, DYInsTopDropMenuEnabled, DYInsTopDropMenuEnabledMap, DYInsTopDropMenuGlassMode, DYInsTopDropMenuLayoutStyle, DYInsTopDropMenuOrder (+4 more)
//  Class Refs: AFDSnackBar, AWEPlayInteractionSnackBar, BDImageCache, CABasicAnimation, CAEmitterCell, CAEmitterLayer, CAGradientLayer, CAMediaTimingFunction (+26 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x46fb2c..0x470174] // Refs: CABasicAnimation, CAEmitterCell, CAEmitterLayer, CAGradientLayer
DYVal hook_or_fn_0x46fb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x47015c;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectIsEmpty, r1, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x47015c;
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYMsg(r4, @selector(setUserInteractionEnabled:), 0);
    r6 = DYMsg(r4, @selector(setClipsToBounds:), 1);
    r7 = DYCallSDK(CGRectGetHeight, r6, v30, 1, arg3);
    r8 = DYMsg(r4, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), d0);
    r10 = DYMsg(r4, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r12 = DYMsg(arg0, @selector(addSubview:), r4);
    r13 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r14 = DYCallSDK(CGRectGetWidth, r13, v30, r4, arg3);
    r15 = DYCallSDK(CGRectGetWidth, r14, v30, r4, arg3);
    r16 = DYCallSDK(CGRectGetHeight, r15, v30, r4, arg3);
    r17 = DYMsg(r13, @selector(setFrame:), CGRectMake(d0, 0.0, d2, d3));
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, arg3);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, arg3);
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, arg3);
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, arg3);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, arg3);
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r4, arg3);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 6);
    r31 = DYMsg(r13, @selector(setColors:), r30);
    r32 = DYMsg(r13, @selector(setLocations:), @[@(0.22), @(0.36), @(0.47), @(0.5), @(0.54), @(0.68)]);
    r33 = DYMsg(r13, @selector(setStartPoint:), @[@(0.22), @(0.36), @(0.47), @(0.5), @(0.54), @(0.68)]);
    r34 = DYMsg(r13, @selector(setEndPoint:), @[@(0.22), @(0.36), @(0.47), @(0.5), @(0.54), @(0.68)]);
    r35 = DYMsg(r4, @selector(layer));
    r36 = DYMsg(r35, @selector(addSublayer:), r13);
    r37 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.translation.x");
    r38 = DYCallSDK(CGRectGetWidth, r37, v30, @"transform.translation.x", 6);
    r39 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (1 * -0.9));
    r40 = DYMsg(r37, @selector(setFromValue:), r39);
    r41 = DYCallSDK(CGRectGetWidth, r39, v30, r39, 6);
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), ((1 * -0.9) * 0.9));
    r43 = DYMsg(r37, @selector(setToValue:), r42);
    r44 = DYMsg(r37, @selector(setDuration:), r42);
    r45 = DYMsg(r37, @selector(setRepeatCount:), r42);
    r46 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r47 = DYMsg(r37, @selector(setTimingFunction:), r46);
    r48 = DYMsg(r37, @selector(setRemovedOnCompletion:), 0);
    r49 = DYMsg(r13, @selector(addAnimation:forKey:), r37, @"di_starlight_sweep");
    r50 = DYMsg(objc_getClass("CAEmitterLayer"), @selector(layer));
    r51 = DYMsg(r50, @selector(setFrame:), CGRectMake(3.4, -0.9, d2, d3));
    r52 = DYCallSDK(CGRectGetMidX, r51, v30, r37, @"di_starlight_sweep");
    r53 = DYCallSDK(CGRectGetMidY, r52, v30, r37, @"di_starlight_sweep");
    r54 = DYMsg(r50, @selector(setEmitterPosition:), r37);
    r55 = DYCallSDK(CGRectGetWidth, r54, v30, r37, @"di_starlight_sweep");
    r56 = DYCallSDK(CGRectGetHeight, r55, v30, r37, @"di_starlight_sweep");
    r57 = DYMsg(r50, @selector(setEmitterSize:), r37);
    r58 = DYMsg(r50, @selector(setEmitterShape:), DYVal(kCAEmitterLayerRectangle));
    r59 = DYMsg(r50, @selector(setEmitterMode:), DYVal(kCAEmitterLayerSurface));
    r60 = DYMsg(r50, @selector(setRenderMode:), DYVal(kCAEmitterLayerAdditive));
    r61 = DYMsg(objc_getClass("CAEmitterCell"), @selector(emitterCell));
    r62 = hook_or_fn_0x46edfc(1, v30, DYVal(kCAEmitterLayerAdditive), @"di_starlight_sweep");
    r63 = DYMsg(r62, @selector(CGImage));
    r64 = DYMsg(r61, @selector(setContents:), r63);
    r65 = DYMsg(r61, @selector(setBirthRate:), r63);
    r66 = DYMsg(r61, @selector(setLifetime:), r63);
    r67 = DYMsg(r61, @selector(setLifetimeRange:), r63);
    r68 = DYMsg(r61, @selector(setVelocity:), r63);
    r69 = DYMsg(r61, @selector(setVelocityRange:), r63);
    r70 = DYMsg(r61, @selector(setEmissionLongitude:), r63);
    r71 = DYMsg(r61, @selector(setEmissionRange:), r63);
    r72 = DYMsg(r61, @selector(setScale:), r63);
    r73 = DYMsg(r61, @selector(setScaleRange:), r63);
    r74 = DYMsg(r61, @selector(setScaleSpeed:), r63);
    r75 = DYMsg(r61, @selector(setAlphaRange:), r63);
    r76 = DYMsg(r61, @selector(setAlphaSpeed:), r63);
    r77 = DYMsg(r61, @selector(setSpin:), r63);
    r78 = DYMsg(r61, @selector(setSpinRange:), r63);
    r79 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r63, @"di_starlight_sweep");
    r80 = DYMsg(r79, @selector(CGColor));
    r81 = DYMsg(r61, @selector(setColor:), r80);
    r82 = DYMsg(objc_getClass("CAEmitterCell"), @selector(emitterCell));
    r83 = hook_or_fn_0x46edfc(0, v30, r80, @"di_starlight_sweep");
    r84 = DYMsg(r83, @selector(CGImage));
    r85 = DYMsg(r82, @selector(setContents:), r84);
    r86 = DYMsg(r82, @selector(setBirthRate:), r84);
    r87 = DYMsg(r82, @selector(setLifetime:), r84);
    r88 = DYMsg(r82, @selector(setLifetimeRange:), r84);
    r89 = DYMsg(r82, @selector(setVelocity:), r84);
    r90 = DYMsg(r82, @selector(setVelocityRange:), r84);
    r91 = DYMsg(r82, @selector(setEmissionLongitude:), r84);
    r92 = DYMsg(r82, @selector(setEmissionRange:), r84);
    r93 = DYMsg(r82, @selector(setScale:), r84);
    r94 = DYMsg(r82, @selector(setScaleRange:), r84);
    r95 = DYMsg(r82, @selector(setAlphaRange:), r84);
    r96 = DYMsg(r82, @selector(setAlphaSpeed:), r84);
    r97 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r84, @"di_starlight_sweep");
    r98 = DYMsg(r97, @selector(CGColor));
    r99 = DYMsg(r82, @selector(setColor:), r98);
    r100 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r101 = DYMsg(r50, @selector(setEmitterCells:), r100);
    r102 = DYMsg(r4, @selector(layer));
    r103 = DYMsg(r102, @selector(addSublayer:), r50);
    if (stack_chk_guard != stack_chk_guard) goto label_0x470170;
    return arg0;

label_0x470170: ;

label_0x47015c: ;
    return (DYVal)DYVal();
}

// [0x470174..0x4703e4] // Refs: CAGradientLayer, CAShapeLayer, NSArray, UIBezierPath
DYVal hook_or_fn_0x470174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x4703cc;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectIsEmpty, r1, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x4703cc;
    r3 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYMsg(r3, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    r15 = DYMsg(r3, @selector(setColors:), r14);
    r16 = DYMsg(r3, @selector(setStartPoint:), r14);
    r17 = DYMsg(r3, @selector(setEndPoint:), r14);
    r18 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r19 = DYMsg(r18, @selector(setLineWidth:), r14);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(r18, @selector(setFillColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(r18, @selector(setStrokeColor:), r24);
    r26 = DYMsg(arg0, @selector(bounds));
    r27 = DYCallSDK(CGRectInset, r26, v30, r24, 4);
    r28 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r24, 4);
    r29 = DYMsg(r28, @selector(CGPath));
    r30 = DYMsg(r18, @selector(setPath:), r29);
    r31 = DYMsg(r3, @selector(setMask:), r18);
    r32 = DYMsg(arg0, @selector(layer));
    r33 = DYMsg(r32, @selector(addSublayer:), r3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4703e0;
    return arg0;

label_0x4703e0: ;

label_0x4703cc: ;
    return (DYVal)DYVal();
}

// [0x4703e4..0x470834] // Refs: BDImageCache, NSURL, UIColor, UIImage
DYVal hook_or_fn_0x4703e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x10, local_0x40, local_0x80;
    DYVal stack_chk_guard, v0, v8, w1;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x470788;
    if (!g_data_0x8907d8) goto label_0x470454;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x470440;
    r2 = DYMsg(g_data_0x8907e0, @selector(length));
    if (!r2) goto label_0x470440;
    r3 = DYMsg(g_data_0x8907e0, @selector(isEqualToString:), arg2);
    if (!r3) goto label_0x470454;

label_0x470440: ;
    r4 = DYMsg(arg0, @selector(setImage:), g_data_0x8907d8);
    goto label_0x470788;
    if (!DYCallSDK(NSClassFromString, @"BDImageCache")) goto label_0x4705c0;
    r5 = DYMsg(arg1, @selector(count));
    if (!r5) goto label_0x4705bc;
    r6 = DYCallSDK(NSSelectorFromString, @"sharedImageCache", g_data_0x8907d8);
    r7 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"BDImageCache"), r6, g_data_0x8907d8);
    if (!(r7 & 1)) goto label_0x4705bc;
    r8 = DYMsg(DYCallSDK(NSClassFromString, @"BDImageCache"), r6, g_data_0x8907d8);
    if (!r8) goto label_0x4705bc;
    r9 = DYCallSDK(NSSelectorFromString, @"imageFromMemoryCacheForKey:", r6, g_data_0x8907d8);
    r10 = DYCallSDK(NSSelectorFromString, @"imageFromDiskCacheForKey:", r6, g_data_0x8907d8);
    r11 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r11) goto label_0x4705a4;

label_0x4704e4: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x4704f4;
    r12 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x4704f4: ;
    r13 = DYMsg(v8[0], @selector(length));
    if (!r13) goto label_0x47058c;
    r14 = DYCallSDK(objc_opt_respondsToSelector, r8, r9);
    if (!(r14 & 1)) goto label_0x470548;
    r15 = DYMsg(r8, r9, v8[0]);
    r16 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, v8[0]);
    if (!(r17 & 1)) goto label_0x470544;
    r18 = DYMsg(r15, @selector(size));
    if (d0 >= d8) goto label_0x4705ac;
    r19 = DYCallSDK(objc_opt_respondsToSelector, r8, r10, v8[0]);
    if (!(r19 & 1)) goto label_0x47058c;
    r20 = DYMsg(r8, r10, v8[0]);
    r21 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, v8[0]);
    if (!(r22 & 1)) goto label_0x470588;
    r23 = DYMsg(r20, @selector(size));
    if (d0 >= d8) goto label_0x4705ac;
    if ((0 + 1) < r11) goto label_0x4704e8;
    r24 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r24) goto label_0x4704e4;

label_0x4705a4: ;
    goto label_0x4705b0;

label_0x4705ac: ;
    if (!0) goto label_0x4705c0;

label_0x4705bc: ;
    if (!0) goto label_0x470608;
    g_data_0x8907d8 = 0;
    r25 = DYMsg(arg2, @selector(copy));
    g_data_0x8907e0 = r25;
    r26 = hook_or_fn_0x4467f0(0);
    r27 = DYMsg(arg0, @selector(setImage:), 0);
    goto label_0x470780;
    r28 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");
    r29 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r30 = DYMsg(arg0, @selector(setTintColor:), r29);
    r31 = DYMsg(arg0, @selector(setImage:), r28);
    *&local_0x80 = /* weak */ arg0;
    r32 = hook_or_fn_0x445f44(&local_0x10, &local_0x80, r28);
    r33 = DYMsg(arg1, @selector(count));
    if (!r33) goto label_0x47076c;
    r34 = DYCallSDK(NSSelectorFromString, @"setImageWithURLArray:placeholder:", &local_0x80, r28);
    r35 = DYCallSDK(NSSelectorFromString, @"bd_setImageWithURL:placeholder:", &local_0x80, r28);
    r36 = DYCallSDK(objc_opt_respondsToSelector, arg0, r34, r28);
    if (!(r36 & 1)) goto label_0x4706cc;
    r37 = DYMsg(arg0, r34, arg1);
    goto label_0x470760;
    r38 = DYCallSDK(objc_opt_respondsToSelector, arg0, r35, arg1, r28);
    if (!(r38 & 1)) goto label_0x470760;
    r39 = DYMsg(arg1, @selector(firstObject));
    r40 = DYMsg(r39, @selector(hasPrefix:), @"http://");
    if (!r40) goto label_0x47072c;
    r41 = DYMsg(r39, @selector(substringFromIndex:), 7);
    r42 = DYMsg(@"https://", @selector(stringByAppendingString:), r41);

label_0x47072c: ;
    r43 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r42);
    if (!r43) goto label_0x470758;
    r44 = DYMsg(arg0, r35, r43);
    r45 = hook_or_fn_0x470944(arg0, arg1, 0, arg2);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4707a4;
    return arg0;

label_0x4707a4: ;
    if (w1 != 1) goto label_0x4707fc;
    r46 = DYCallSDK(objc_begin_catch, v0);
    r47 = DYCallSDK(objc_end_catch, r46);
    goto label_0x470758;
    goto label_0x4707f8;
    if (w1 != 1) goto label_0x4707fc;
    r48 = DYCallSDK(objc_begin_catch, r47);
    r49 = DYCallSDK(objc_end_catch, r48);
    goto label_0x470760;
    goto label_0x470818;
    goto label_0x470818;
    goto label_0x470818;
    goto label_0x4707f8;
    goto label_0x470818;
    goto label_0x470818;
    goto label_0x4707f8;
    goto label_0x4707f8;
    goto label_0x4707f8;

label_0x4707f8: ;
    goto label_0x470830;
    goto label_0x470818;
    goto label_0x470818;
    goto label_0x470818;
    goto label_0x470818;
    if (w1 != 1) goto label_0x470830;
    r50 = DYCallSDK(objc_begin_catch, &local_0x80);
    r51 = DYCallSDK(objc_end_catch, r50);
    goto label_0x4705bc;
    r52 = __Unwind_Resume(r51);

label_0x470454: ;
label_0x4704e8: ;
label_0x470544: ;
label_0x470548: ;
label_0x470588: ;
label_0x47058c: ;
label_0x4705b0: ;
label_0x4705c0: ;
label_0x470608: ;
label_0x4706cc: ;
label_0x470758: ;
label_0x470760: ;
label_0x47076c: ;
label_0x470780: ;
label_0x470788: ;
label_0x4707fc: ;
label_0x470818: ;
label_0x470830: ;
    return (DYVal)DYVal();
}

// [0x470834..0x4708c8] // Refs: UIColor
DYVal hook_or_fn_0x470834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x492394(arg0[0x20], arg0[0x30], 1, arg3);
    r2 = DYMsg(arg0[0x20], @selector(layer));
    r3 = DYMsg(r2, @selector(setBorderWidth:), 0.85);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(arg0[0x20], @selector(layer));
    r7 = DYMsg(r6, @selector(setBorderColor:), r5);
    return r4;
}

// [0x4708c8..0x470944]
DYVal hook_or_fn_0x4708c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    if (!arg1) goto label_0x470938;
    r1 = DYMsg(arg1, @selector(size));
    if (d0 > 16) goto label_0x470938;
    g_data_0x8907d8 = arg1;
    r2 = DYMsg(arg0[0x20], @selector(length));
    if (!r2) goto label_0x470920;
    r3 = DYMsg(arg0[0x20], @selector(copy));
    g_data_0x8907e0 = r3;
    if (!*(arg0 + 0x28)) goto label_0x470938;
    r4 = DYMsg(*(arg0 + 0x28), @selector(setImage:), arg1);

label_0x470938: ;
    return arg1;

label_0x470920: ;
    return (DYVal)DYVal();
}

// [0x470944..0x470afc] // Refs: NSMutableURLRequest, NSURL, NSURLSession
DYVal hook_or_fn_0x470944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x48, local_0x8;
    DYVal v4;
    if (!arg0) goto label_0x470ad0;
    r1 = DYMsg(arg1, @selector(count));
    if (arg2 >= r1) goto label_0x470ad0;
    r2 = DYMsg(arg1, @selector(objectAtIndexedSubscript:), arg2);
    r3 = DYMsg(r2, @selector(hasPrefix:), @"http://");
    if (!r3) goto label_0x4709cc;
    r4 = DYMsg(r2, @selector(substringFromIndex:), 7);
    r5 = DYMsg(@"https://", @selector(stringByAppendingString:), r4);

label_0x4709cc: ;
    r6 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r5);
    if (!r6) goto label_0x470ab8;
    r7 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r6, 2, v4);
    r8 = DYMsg(r7, @selector(setValue:forHTTPHeaderField:), @"Aweme/41.5.0 (iPhone; iOS 17.0)", @"User-Agent");
    *&local_0x48 = /* weak */ arg0;
    r9 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r10 = DYMsg(r9, @selector(dataTaskWithRequest:completionHandler:), r7, &local_0x8);
    r11 = DYMsg(r10, @selector(resume));
    goto label_0x470ac8;

label_0x470ab8: ;
    r12 = hook_or_fn_0x470944(arg0, arg1, (r10 + 1), arg3);
    return arg0;
    goto label_0x470af4;
    r13 = __Unwind_Resume(arg0, arg1, (r10 + 1), arg3);

label_0x470ac8: ;
label_0x470ad0: ;
label_0x470af4: ;
    return (DYVal)DYVal();
}

// [0x470afc..0x470c30] // Refs: UIImage
DYVal hook_or_fn_0x470afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    if (arg3) goto label_0x470b44;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 32) goto label_0x470b44;
    r2 = DYMsg(arg1, @selector(length));
    if (r2 >= 32) goto label_0x470bc8;

label_0x470b3c: ;
    goto label_0x470be8;

label_0x470b44: ;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x470bc8: ;
    r4 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r4) goto label_0x470bf0;
    goto label_0x470b48;
    r5 = DYCallSDK(CGImageSourceCreateWithData, arg1, 0, arg1);
    if (!r5) goto label_0x470be8;
    r6 = DYCallSDK(CGImageSourceCreateImageAtIndex, r5, 0, 0);
    r7 = DYCallSDK(CFRelease, r5, 0, 0);
    if (!r6) goto label_0x470b3c;
    r8 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:), r6);
    r9 = DYCallSDK(CGImageRelease, r6, 0, r6);
    goto label_0x470be8;

label_0x470b48: ;
label_0x470be8: ;
label_0x470bf0: ;
    return (DYVal)DYVal();
}

// [0x470c30..0x470cc0]
DYVal hook_or_fn_0x470c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x470c94;
    g_data_0x8907d8 = arg0[0x20];
    r1 = DYMsg(arg0[0x28], @selector(copy));
    g_data_0x8907e0 = r1;
    r2 = hook_or_fn_0x4467f0(arg0[0x20], arg1, arg2, arg3);
    if (!*(arg0 + 0x38)) goto label_0x470cb8;
    r3 = DYMsg(*(arg0 + 0x38), @selector(setImage:), arg0[0x20]);
    goto label_0x470cac;
    r4 = hook_or_fn_0x470944(*(arg0 + 0x38), arg1, (arg0[0x40] + 1), arg3);

label_0x470cac: ;
    return *(arg0 + 0x38);

label_0x470cb8: ;
    return v0;

label_0x470c94: ;
    return (DYVal)DYVal();
}

// [0x4727b0..0x4727f4] // Keys: DYInsTopDropMenuEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x4727b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4727ec;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsTopDropMenuEnabled");

label_0x4727ec: ;
    return v0;
}

// [0x4727f4..0x47281c]
DYVal hook_or_fn_0x4727f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bce0 != -1) goto label_0x472808;
    return arg0;

label_0x472808: ;
    return DYCallSDK(dispatch_once, 0x88bce0, __global_block_0x4729d4);
}

// [0x47281c..0x472840] // GlobalBlock struct @ 0x74e450 | Keys: DYInsTopDropMenuCustomize
DYVal __global_block_invoke_0x47281c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsTopDropMenuCustomize", @"双击面板功能自选与排序", @"管理排序", __global_block_0x472840);
}

// [0x472840..0x4728c0] // GlobalBlock struct @ 0x74e470 | Refs: DITopDropCustomizeVC, UINavigationController
DYVal __global_block_invoke_0x472840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("DITopDropCustomizeVC"), @selector(new));
    r2 = DYMsg(arg2, @selector(navigationController));
    if (!r2) goto label_0x472890;
    r3 = DYMsg(arg2, @selector(navigationController));
    r4 = DYMsg(r3, @selector(pushViewController:animated:), r1, 1);
    goto label_0x4728ac;

label_0x472890: ;
    if (!arg2) goto label_0x4728b0;
    r5 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r6 = DYMsg(r5, @selector(setModalPresentationStyle:), 1);
    r7 = DYMsg(arg2, @selector(presentViewController:animated:completion:), r5, 1, 0);
    return arg2;

label_0x4728ac: ;
label_0x4728b0: ;
    return (DYVal)DYVal();
}

// [0x4728c0..0x4728dc] // GlobalBlock struct @ 0x74e430 | Keys: DYInsTopDropMenuAnimStyle
DYVal __global_block_invoke_0x4728c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsTopDropMenuAnimStyle", @"双击面板呼出动效", @[@"顶部柔落", @"侧面滑出", @"渐显", @"粒子", @"液态聚散", @"微风浮现"], arg3);
}

// [0x4728dc..0x47290c] // GlobalBlock struct @ 0x74e3f0 | Keys: DYInsTopDropMenuRowSpacing
DYVal __global_block_invoke_0x4728dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsTopDropMenuRowSpacing", @"双击面板行间距", 0, 4);
}

// [0x47290c..0x472910] // GlobalBlock struct @ 0x74e410
DYVal __global_block_invoke_0x47290c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x472910..0x47292c] // GlobalBlock struct @ 0x74e3d0 | Keys: DYInsTopDropMenuDimBackground
DYVal __global_block_invoke_0x472910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsTopDropMenuDimBackground", @"双击面板呼出背景效果", @[@"关闭", @"变暗", @"模糊"], arg3);
}

// [0x47292c..0x472948] // GlobalBlock struct @ 0x74e3b0 | Keys: DYInsTopDropMenuLayoutStyle
DYVal __global_block_invoke_0x47292c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsTopDropMenuLayoutStyle", @"双击面板样式", @[@"一体胶囊", @"图标与文字分离"], arg3);
}

// [0x472948..0x472964] // GlobalBlock struct @ 0x74e390 | Keys: DYInsTopDropMenuGlassMode
DYVal __global_block_invoke_0x472948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsTopDropMenuGlassMode", @"双击面板液态材质", @[@"清透液态玻璃", @"标准液态玻璃"], arg3);
}

// [0x472964..0x4729b8] // GlobalBlock struct @ 0x74e350 | Keys: DYInsTopDropMenuEnabled
DYVal __global_block_invoke_0x472964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsTopDropMenuEnabled", @"启用双击面板", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4729b8, 0, arg3);
    return r1;
}

// [0x4729b8..0x4729d4] // GlobalBlock struct @ 0x74e370
DYVal __global_block_invoke_0x4729b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4727b0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4729cc;
    r2 = hook_or_fn_0x4727f4(r1, arg1, arg2, arg3);

label_0x4729cc: ;
    return hook_or_fn_0x4b5278();
}

// [0x4729d4..0x472a8c] // GlobalBlock struct @ 0x74e5a0 | Refs: AFDSnackBar, AWEPlayInteractionSnackBar, UIWindow
DYVal __global_block_invoke_0x4729d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDSnackBar"), arg1, arg2, arg3);
    g_data_0x890818 = r1;
    DYins_GatedHookMethod("DIInsTopDropMenu", DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(didMoveToWindow), &hook_or_fn_0x472a8c, 0x890820);
    DYins_GatedHookMethod("DIInsTopDropMenu", DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472ad4, 0x890828);
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), DYCallSDK(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472ad4);
    g_data_0x890830 = r2;
    DYins_GatedHookMethod("DIInsTopDropMenu", DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(didMoveToWindow), &hook_or_fn_0x472afc, 0x890838);
    DYins_GatedHookMethod("DIInsTopDropMenu", DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472b44, 0x890840);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "UIWindow"), DYCallSDK(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472b44);
    g_data_0x890848 = r3;
    return DYins_GatedHookMethod("DIInsTopDropMenu", DYCallSDK(objc_getClass, "UIWindow"), @selector(sendEvent:), &hook_or_fn_0x472b6c);
}

// [0x472a8c..0x472ad4]
DYVal hook_or_fn_0x472a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890820)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x472acc;
    return hook_or_fn_0x473204(arg0, arg1, arg2, arg3);

label_0x472acc: ;
    return v0;
}

// [0x472ad4..0x472afc]
DYVal hook_or_fn_0x472ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890828)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x473204(arg0, arg1, arg2, arg3);
}

// [0x472afc..0x472b44]
DYVal hook_or_fn_0x472afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890838)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x472b3c;
    return hook_or_fn_0x473204(arg0, arg1, arg2, arg3);

label_0x472b3c: ;
    return v0;
}

// [0x472b44..0x472b6c]
DYVal hook_or_fn_0x472b44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890840)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x473204(arg0, arg1, arg2, arg3);
}

// [0x472b6c..0x472fb8] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x472b6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x40, local_0x8, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x4727b0(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x472d3c;
    r2 = DYMsg(arg0, @selector(windowLevel));
    if (d0 != DYVal(UIWindowLevelNormal)) goto label_0x472d3c;
    r3 = DYMsg(arg2, @selector(type));
    if (r3) goto label_0x472d3c;
    r4 = DYMsg(arg2, @selector(allTouches));
    r5 = DYMsg(r4, @selector(count));
    if (r5 != 1) goto label_0x472c28;
    r6 = DYMsg(r4, @selector(anyObject));
    r7 = DYMsg(r6, @selector(locationInView:), arg0);
    r8 = DYMsg(arg0, @selector(safeAreaInsets));
    r9 = DYMsg(r6, @selector(phase));
    if (!r9) goto label_0x472c34;
    r10 = DYMsg(r6, @selector(phase));
    if (r10 != 1) goto label_0x472c54;
    if (!(g_data_0x88bf1b & 1)) goto label_0x472c54;
    r11 = DYCallSDK(hypot, r10, arg1, arg0, v30);
    if ((d9 - d0) > 16) goto label_0x472d10;
    goto label_0x472d34;

label_0x472c28: ;
    g_data_0x88bf1b = 0;
    goto label_0x472d38;
    if (d8 ls (d10 + 54)) goto label_0x472cc0;
    goto label_0x472d20;
    r12 = DYMsg(r6, @selector(phase));
    if (r12 != 3) goto label_0x472d04;
    if (!(g_data_0x88bf1b & 1)) goto label_0x472d04;
    g_data_0x88bf1b = 0;
    r13 = DYCallSDK(CACurrentMediaTime, r12);
    if ((d10 - (d10 + 54)) > 0.38) goto label_0x472cac;
    r14 = DYCallSDK(hypot, r13);
    if ((d9 - (d10 - (d10 + 54))) <= 56) goto label_0x472d5c;

label_0x472cac: ;
    g_data_0x890878 = d8;
    goto label_0x472d34;
    if (!arg0) goto label_0x472d18;
    r15 = DYMsg(arg0, @selector(rootViewController));
    if (!r15) goto label_0x472cf8;
    r16 = DYMsg(r15, @selector(presentedViewController));
    if (!r16) goto label_0x472da8;

label_0x472cf8: ;
    goto label_0x472d1c;
    r17 = DYMsg(r6, @selector(phase));
    if (r17 != 4) goto label_0x472d34;

label_0x472d10: ;
    *(r15 + 0xf1b) = 0;
    goto label_0x472d34;

label_0x472d18: ;

label_0x472d20: ;
    g_data_0x88bf1b = 0;

label_0x472d3c: ;
    return (g_data_0x890850)(arg0, arg1, arg2);
    if (stack_chk_guard != g_data_0x890850) goto label_0x472fb4;
    return arg2;

label_0x472d5c: ;
    *(r15 + 0x868) = 0;
    r18 = hook_or_fn_0x45e814();
    *&local_0x80 = /* weak */ arg0;
    r19 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    goto label_0x472d34;

label_0x472da8: ;

label_0x472dac: ;
    if (!&local_0x8) goto label_0x472ee0;
    r20 = DYMsg(&local_0x8, @selector(presentedViewController));
    if (r20) goto label_0x472cf8;
    r21 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, &local_0x8, r21);
    if (!(r22 & 1)) goto label_0x472e18;
    r23 = DYMsg(&local_0x8, @selector(selectedIndex));
    if (!r23) goto label_0x472df8;
    r24 = DYMsg(&local_0x8, @selector(selectedIndex));
    if (r24 != 1) goto label_0x472fac;

label_0x472df8: ;
    r25 = DYMsg(&local_0x8, @selector(selectedViewController));
    goto label_0x472dac;

label_0x472e18: ;
    r26 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x472eec;
    r28 = DYMsg(r25, @selector(topViewController));
    r29 = DYMsg(r25, @selector(viewControllers));
    r30 = DYMsg(r29, @selector(count));
    if (r30 < 2) goto label_0x472ea8;
    if (!r28) goto label_0x472ea8;
    r31 = DYMsg(r28, @selector(class));
    r32 = DYCallSDK(NSStringFromClass, r31, r26);
    r33 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(containsString:), @"AwemeDetail");
    if ((r33 & 1)) goto label_0x472ea4;
    r34 = DYMsg(((r32 == 0) ? DYVal(@"" ) : DYVal(r32)), @selector(containsString:), @"FeedTable");
    if (!r34) goto label_0x472ed4;
    if ((1 & 1)) goto label_0x472dac;
    goto label_0x472fa0;

label_0x472ed4: ;
    goto label_0x472eb8;

label_0x472ee0: ;
    goto label_0x472f0c;
    r35 = DYMsg(r28, @selector(class));
    r36 = DYCallSDK(NSStringFromClass, r35);
    r37 = DYMsg(@[@"Setting", @"IM", @"Chat", @"Message", @"Profile", @"Search", @"UpdateLog", @"DI"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r37) goto label_0x472f8c;

label_0x472f28: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x472f40;
    r38 = DYCallSDK(objc_enumerationMutation, @[@"Setting", @"IM", @"Chat", @"Message", @"Profile", @"Search", @"UpdateLog", @"DI"]);
    r39 = DYMsg(((r36 == 0) ? DYVal(@"" ) : DYVal(r36)), @selector(containsString:), (*DYVal(v8))[0]);
    if (!r39) goto label_0x472f6c;
    r40 = DYMsg(((r36 == 0) ? DYVal(@"" ) : DYVal(r36)), @selector(containsString:), @"Feed");
    if ((r40 & 1)) goto label_0x472f6c;
    r41 = DYMsg(((r36 == 0) ? DYVal(@"" ) : DYVal(r36)), @selector(containsString:), @"AwemeDetail");
    if (!r41) goto label_0x472f94;
    if ((0 + 1) < r37) goto label_0x472f2c;
    r42 = DYMsg(@[@"Setting", @"IM", @"Chat", @"Message", @"Profile", @"Search", @"UpdateLog", @"DI"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r42) goto label_0x472f28;

label_0x472f8c: ;
    goto label_0x472f98;

label_0x472f94: ;
    goto label_0x472cfc;

label_0x472fa0: ;
    goto label_0x472cfc;
    goto label_0x472cf8;

label_0x472fb4: ;

label_0x472c34: ;
label_0x472c54: ;
label_0x472cc0: ;
label_0x472cfc: ;
label_0x472d04: ;
label_0x472d1c: ;
label_0x472d34: ;
label_0x472d38: ;
label_0x472ea4: ;
label_0x472ea8: ;
label_0x472eb8: ;
label_0x472eec: ;
label_0x472f0c: ;
label_0x472f2c: ;
label_0x472f40: ;
label_0x472f6c: ;
label_0x472f98: ;
label_0x472fac: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DITopDropCustomizeVC

@implementation DITopDropCustomizeVC

// [0x470cc0..0x4718f8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DITopDropCustomizeVC")), @selector(viewDidLoad));
    r2 = hook_or_fn_0x46f358(r1, @selector(viewDidLoad));
    r3 = DYMsg(self, @selector(setOrder:), r2);
    r4 = hook_or_fn_0x46f4fc(r2, @selector(viewDidLoad), r2);
    r5 = DYMsg(self, @selector(setEnabledMap:), r4);
    r6 = DYMsg(self, @selector(order));
    r7 = DYMsg(r6, @selector(copy));
    r8 = DYMsg(self, @selector(setFilteredOrder:), r7);
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"恢复默认", self, @selector(resetDefaults));
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"双击面板自选与排序", r11);
    r13 = DYMsg(r12, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(self, @selector(view));
    r15 = DYMsg(r14, @selector(addSubview:), r12);
    r16 = DYMsg(objc_getClass("UIView"), @selector(new));
    r17 = DYMsg(r16, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r19 = DYMsg(r16, @selector(setBackgroundColor:), r18);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(addSubview:), r16);
    r22 = DYMsg(objc_getClass("UITextField"), @selector(new));
    r23 = DYMsg(self, @selector(setSearchField:), r22);
    r24 = DYMsg(self, @selector(searchField));
    r25 = DYMsg(r24, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r27 = DYMsg(self, @selector(searchField));
    r28 = DYMsg(r27, @selector(setBackgroundColor:), r26);
    r29 = DYMsg(self, @selector(searchField));
    r30 = DYMsg(r29, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 11);
    r32 = DYMsg(self, @selector(searchField));
    r33 = DYMsg(r32, @selector(layer));
    r34 = DYMsg(r33, @selector(setBorderWidth:), 0.6);
    r35 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r36 = DYMsg(r35, @selector(CGColor));
    r37 = DYMsg(self, @selector(searchField));
    r38 = DYMsg(r37, @selector(layer));
    r39 = DYMsg(r38, @selector(setBorderColor:), r36);
    r40 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14.5);
    r41 = DYMsg(self, @selector(searchField));
    r42 = DYMsg(r41, @selector(setFont:), r40);
    r43 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r44 = DYMsg(self, @selector(searchField));
    r45 = DYMsg(r44, @selector(setTextColor:), r43);
    r46 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x78), 1);
    r48 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"搜索功能名称...", r47);
    r49 = DYMsg(self, @selector(searchField));
    r50 = DYMsg(r49, @selector(setAttributedPlaceholder:), r48);
    r51 = DYMsg(self, @selector(searchField));
    r52 = DYMsg(r51, @selector(setClearButtonMode:), 1);
    r53 = DYMsg(self, @selector(searchField));
    r54 = DYMsg(r53, @selector(setReturnKeyType:), 9);
    r55 = DYMsg(self, @selector(searchField));
    r56 = DYMsg(r55, @selector(setDelegate:), self);
    r57 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(10, 9, 16, 16));
    r58 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r59 = DYMsg(objc_getClass("DAITheme"), @selector(amberSymbol:tint:), @"magnifyingglass", r58);
    r60 = DYMsg(r57, @selector(setImage:), r59);
    r61 = DYMsg(r57, @selector(setContentMode:), 1);
    r62 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 34, 16));
    r63 = DYMsg(r62, @selector(addSubview:), r57);
    r64 = DYMsg(self, @selector(searchField));
    r65 = DYMsg(r64, @selector(setLeftView:), r62);
    r66 = DYMsg(self, @selector(searchField));
    r67 = DYMsg(r66, @selector(setLeftViewMode:), 3);
    r68 = DYMsg(self, @selector(searchField));
    r69 = DYMsg(r68, @selector(addTarget:action:forControlEvents:), self, @selector(handleSearchChanged), 0x20000);
    r70 = DYMsg(self, @selector(searchField));
    r71 = DYMsg(r16, @selector(addSubview:), r70);
    r72 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @selector(handleSearchChanged));
    r73 = DYMsg(self, @selector(setTableView:), r72);
    r74 = DYMsg(self, @selector(tableView));
    r75 = DYMsg(r74, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r76 = DYMsg(self, @selector(tableView));
    r77 = DYMsg(r76, @selector(setDataSource:), self);
    r78 = DYMsg(self, @selector(tableView));
    r79 = DYMsg(r78, @selector(setDelegate:), self);
    r80 = DYMsg(self, @selector(tableView));
    r81 = DYMsg(r80, @selector(setEditing:), 1);
    r82 = DYMsg(self, @selector(tableView));
    r83 = DYMsg(r82, @selector(setAllowsSelectionDuringEditing:), 1);
    r84 = DYMsg(self, @selector(tableView));
    r85 = DYMsg(r84, @selector(setKeyboardDismissMode:), 1);
    r86 = DYMsg(self, @selector(tableView));
    r87 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), r86);
    r88 = DYMsg(self, @selector(view));
    r89 = DYMsg(self, @selector(tableView));
    r90 = DYMsg(r88, @selector(addSubview:), r89);
    r91 = DYMsg(r12, @selector(topAnchor));
    r92 = DYMsg(self, @selector(view));
    r93 = DYMsg(r92, @selector(topAnchor));
    r94 = DYMsg(r91, @selector(constraintEqualToAnchor:), r93);
    r95 = DYMsg(r12, @selector(leadingAnchor));
    r96 = DYMsg(self, @selector(view));
    r97 = DYMsg(r96, @selector(leadingAnchor));
    r98 = DYMsg(r95, @selector(constraintEqualToAnchor:), r97);
    r99 = DYMsg(r12, @selector(trailingAnchor));
    r100 = DYMsg(self, @selector(view));
    r101 = DYMsg(r100, @selector(trailingAnchor));
    r102 = DYMsg(r99, @selector(constraintEqualToAnchor:), r101);
    r103 = DYMsg(r12, @selector(bottomAnchor));
    r104 = DYMsg(self, @selector(view));
    r105 = DYMsg(r104, @selector(safeAreaLayoutGuide));
    r106 = DYMsg(r105, @selector(topAnchor));
    r107 = DYMsg(r103, @selector(constraintEqualToAnchor:constant:), r106, @selector(handleSearchChanged));
    r108 = DYMsg(r16, @selector(topAnchor));
    r109 = DYMsg(r12, @selector(bottomAnchor));
    r110 = DYMsg(r108, @selector(constraintEqualToAnchor:), r109);
    r111 = DYMsg(r16, @selector(leadingAnchor));
    r112 = DYMsg(self, @selector(view));
    r113 = DYMsg(r112, @selector(leadingAnchor));
    r114 = DYMsg(r111, @selector(constraintEqualToAnchor:), r113);
    r115 = DYMsg(r16, @selector(trailingAnchor));
    r116 = DYMsg(self, @selector(view));
    r117 = DYMsg(r116, @selector(trailingAnchor));
    r118 = DYMsg(r115, @selector(constraintEqualToAnchor:), r117);
    r119 = DYMsg(r16, @selector(heightAnchor));
    r120 = DYMsg(r119, @selector(constraintEqualToConstant:), r117);
    r121 = DYMsg(self, @selector(searchField));
    r122 = DYMsg(r121, @selector(topAnchor));
    r123 = DYMsg(r16, @selector(topAnchor));
    r124 = DYMsg(r122, @selector(constraintEqualToAnchor:constant:), r123, @selector(handleSearchChanged));
    r125 = DYMsg(self, @selector(searchField));
    r126 = DYMsg(r125, @selector(leadingAnchor));
    r127 = DYMsg(r16, @selector(leadingAnchor));
    r128 = DYMsg(r126, @selector(constraintEqualToAnchor:constant:), r127, @selector(handleSearchChanged));
    r129 = DYMsg(self, @selector(searchField));
    r130 = DYMsg(r129, @selector(trailingAnchor));
    r131 = DYMsg(r16, @selector(trailingAnchor));
    r132 = DYMsg(r130, @selector(constraintEqualToAnchor:constant:), r131, @selector(handleSearchChanged));
    r133 = DYMsg(self, @selector(searchField));
    r134 = DYMsg(r133, @selector(heightAnchor));
    r135 = DYMsg(r134, @selector(constraintEqualToConstant:), r131);
    r136 = DYMsg(self, @selector(tableView));
    r137 = DYMsg(r136, @selector(topAnchor));
    r138 = DYMsg(r16, @selector(bottomAnchor));
    r139 = DYMsg(r137, @selector(constraintEqualToAnchor:), r138);
    r140 = DYMsg(self, @selector(tableView));
    r141 = DYMsg(r140, @selector(leadingAnchor));
    r142 = DYMsg(self, @selector(view));
    r143 = DYMsg(r142, @selector(leadingAnchor));
    r144 = DYMsg(r141, @selector(constraintEqualToAnchor:), r143);
    r145 = DYMsg(self, @selector(tableView));
    r146 = DYMsg(r145, @selector(trailingAnchor));
    r147 = DYMsg(self, @selector(view));
    r148 = DYMsg(r147, @selector(trailingAnchor));
    r149 = DYMsg(r146, @selector(constraintEqualToAnchor:), r148);
    r150 = DYMsg(self, @selector(tableView));
    r151 = DYMsg(r150, @selector(bottomAnchor));
    r152 = DYMsg(self, @selector(view));
    r153 = DYMsg(r152, @selector(bottomAnchor));
    r154 = DYMsg(r151, @selector(constraintEqualToAnchor:), r153);
    r155 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf8), 16);
    r156 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r155);
    if (stack_chk_guard != 0x4042000000000000) goto label_0x4718f4;
    return;

label_0x4718f4: ;
    return;
}

// [0x4718f8..0x471944]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DITopDropCustomizeVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x471944..0x4719c0]
- (BOOL)isFiltering {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    return (r5 != 0);
}

// [0x4719c0..0x471ba0]
- (void)handleSearchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(lowercaseString));
    r6 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (!r6) goto label_0x471b4c;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(self, @selector(order));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x471b38;

label_0x471a88: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x471a98;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x471a98: ;
    r11 = hook_or_fn_0x46f674(v8[0]);
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"t");
    r13 = DYMsg(r12, @selector(lowercaseString));
    r14 = DYMsg(((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), @selector(containsString:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if ((r14 & 1)) goto label_0x471b18;
    r15 = DYMsg(v8[0], @selector(lowercaseString));
    r16 = DYMsg(r15, @selector(containsString:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r16) goto label_0x471b1c;
    r17 = DYMsg(r7, @selector(addObject:), v8[0]);
    if ((0 + 1) < r9) goto label_0x471a8c;
    r18 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x471a88;
    r19 = DYMsg(self, @selector(setFilteredOrder:), r7);
    goto label_0x471b6c;

label_0x471b4c: ;
    r20 = DYMsg(self, @selector(order));
    r21 = DYMsg(r20, @selector(copy));
    r22 = DYMsg(self, @selector(setFilteredOrder:), r21);
    r23 = DYMsg(self, @selector(tableView));
    r24 = DYMsg(r23, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x471b9c;
    return;

label_0x471b9c: ;

label_0x471a8c: ;
label_0x471b18: ;
label_0x471b1c: ;
label_0x471b38: ;
label_0x471b6c: ;
    return;
}

// [0x471ba0..0x471bb8]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x471bb8..0x471d18] // Keys: DYInsTopDropMenuEnabledMap, DYInsTopDropMenuOrder, DYInsTopDropMenuShowAuthor, DYInsTopDropMenuShowBrightness
- (void)resetDefaults {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsTopDropMenuOrder");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"DYInsTopDropMenuEnabledMap");
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(removeObjectForKey:), @"DYInsTopDropMenuShowAuthor");
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(removeObjectForKey:), @"DYInsTopDropMenuShowVolume");
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(removeObjectForKey:), @"DYInsTopDropMenuShowBrightness");
    r11 = hook_or_fn_0x46f358(r9, @"DYInsTopDropMenuShowBrightness");
    r12 = DYMsg(self, @selector(setOrder:), r11);
    r13 = hook_or_fn_0x46f4fc(r11, r11);
    r14 = DYMsg(self, @selector(setEnabledMap:), r13);
    r15 = DYMsg(self, @selector(searchField));
    r16 = DYMsg(r15, @selector(setText:), @"");
    r17 = DYMsg(self, @selector(order));
    r18 = DYMsg(r17, @selector(copy));
    r19 = DYMsg(self, @selector(setFilteredOrder:), r18);
    r20 = DYMsg(self, @selector(tableView));
    r21 = DYMsg(r20, @selector(reloadData));
    return;
}

// [0x471d18..0x471e7c]
- (id)panelExtraSwitches {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x18, local_0x30, local_0x48, local_0x60;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x68), &local_0x60, 3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x30, 3);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x0, 3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x50), 3);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x471e78;
    return r4;

label_0x471e78: ;
    return (id)DYVal();
}

// [0x471e7c..0x471e80]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x471e80..0x471ecc]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, tmp2;
    r1 = DYMsg(self, @selector(isFiltering));
    tmp2 = ((titleForHeaderInSection == 0) ? ((r1 != 0) ? DYVal(0 ) : DYVal(@"面板附加组件")) : ((r1 != 0) ? DYVal(@"搜索结果（清空搜索可拖动排序）" ) : DYVal(@"开关功能项 · 长按右侧手柄拖动排序")));
    return tmp2;
}

// [0x471ecc..0x471f2c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!numberOfRowsInSection) goto label_0x471ef4;
    r1 = DYMsg(self, @selector(filteredOrder));
    goto label_0x471f18;

label_0x471ef4: ;
    r2 = DYMsg(self, @selector(isFiltering));
    if (!(r2 & 1)) goto label_0x471f08;
    goto label_0x471f24;

label_0x471f08: ;
    r3 = DYMsg(self, @selector(panelExtraSwitches));
    r4 = DYMsg(r3, @selector(count));

label_0x471f24: ;
    return v0;

label_0x471f18: ;
    return (NSInteger)DYVal();
}

// [0x471f2c..0x472290] // Keys: DYInsTopDropMenuShowAuthor
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v3, v30;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 0, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r1);
    r3 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r4 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r4) goto label_0x4720ec;
    r5 = DYMsg(self, @selector(filteredOrder));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = hook_or_fn_0x46f674(r7, v30, r6, 0);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"t");
    r10 = DYMsg(r1, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setText:), ((r9 == 0) ? DYVal(r7 ) : DYVal(r9)));
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r9 == 0) ? DYVal(r7 ) : DYVal(r9)), 0);
    r13 = DYMsg(r1, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setFont:), r12);
    r15 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"i");
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(amberSymbol:tint:), ((r15 == 0) ? DYVal(@"sparkles" ) : DYVal(r15)), r16);
    r18 = DYMsg(r1, @selector(imageView));
    r19 = DYMsg(r18, @selector(setImage:), r17);
    r20 = DYMsg(self, @selector(enabledMap));
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), r7);
    r22 = DYMsg(r21, @selector(boolValue));
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r22, self, @selector(toggleSwitch:));
    goto label_0x472268;

label_0x4720ec: ;
    r24 = DYMsg(r23, @selector(panelExtraSwitches));
    r25 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r26 = DYMsg(r24, @selector(objectAtIndexedSubscript:), r25);
    r27 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"key");
    r28 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"t");
    r29 = DYMsg(r1, @selector(textLabel));
    r30 = DYMsg(r29, @selector(setText:), r28);
    r31 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r28, v3);
    r32 = DYMsg(r1, @selector(textLabel));
    r33 = DYMsg(r32, @selector(setFont:), r31);
    r34 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"i");
    r35 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r36 = DYMsg(objc_getClass("DAITheme"), @selector(amberSymbol:tint:), r34, r35);
    r37 = DYMsg(r1, @selector(imageView));
    r38 = DYMsg(r37, @selector(setImage:), r36);
    r39 = DYMsg(r27, @selector(isEqualToString:), @"DYInsTopDropMenuShowAuthor");
    if (!r39) goto label_0x47221c;
    r40 = hook_or_fn_0x46f2fc(r39, @"DYInsTopDropMenuShowAuthor", r35);
    goto label_0x472238;
    r41 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r42 = DYMsg(r41, @selector(boolForKey:), r27);

label_0x472238: ;
    r43 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r42, r23, @selector(toggleExtraSwitch:));
    r44 = DYCallSDK(objc_setAssociatedObject, r43, "dropExtraPrefKey", r27, 3);
    r45 = DYMsg(r1, @selector(setEditingAccessoryView:), r43);
    return r1;

label_0x47221c: ;
label_0x472268: ;
    return (id)DYVal();
}

// [0x472290..0x472314]
- (void)toggleExtraSwitch:(id)toggleExtraSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(objc_getAssociatedObject, toggleExtraSwitch, "dropExtraPrefKey", toggleExtraSwitch);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x472304;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(toggleExtraSwitch, @selector(isOn));
    r5 = DYMsg(r3, @selector(setBool:forKey:), r4, r1);
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(synchronize));
    return;

label_0x472304: ;
    return;
}

// [0x472314..0x4723d4] // Keys: DYInsTopDropMenuEnabledMap
- (void)toggleSwitch:(id)toggleSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYCallSDK(objc_getAssociatedObject, toggleSwitch, "dropItemID", toggleSwitch);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4723c4;
    r3 = DYMsg(toggleSwitch, @selector(isOn));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r3);
    r5 = DYMsg(self, @selector(enabledMap));
    r6 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r4, r1);
    r7 = DYMsg(self, @selector(enabledMap));
    r8 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r9 = DYMsg(r8, @selector(setObject:forKey:), r7, @"DYInsTopDropMenuEnabledMap");
    return;

label_0x4723c4: ;
    return;
}

// [0x4723d4..0x4723d8]
- (NSInteger)tableView:(id)tableView editingStyleForRowAtIndexPath:(id)editingStyleForRowAtIndexPath {
    return 0;
}

// [0x4723d8..0x4723dc]
- (BOOL)tableView:(id)tableView shouldIndentWhileEditingRowAtIndexPath:(id)shouldIndentWhileEditingRowAtIndexPath {
    return 0;
}

// [0x4723dc..0x472414]
- (BOOL)tableView:(id)tableView canMoveRowAtIndexPath:(id)canMoveRowAtIndexPath {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(canMoveRowAtIndexPath, @selector(section));
    if (r1 != 1) goto label_0x472408;
    r2 = DYMsg(self, @selector(isFiltering));
    goto label_0x47240c;

label_0x472408: ;

label_0x47240c: ;
    return v0;
}

// [0x472414..0x47246c]
- (id)tableView:(id)tableView targetIndexPathForMoveFromRowAtIndexPath:(id)targetIndexPathForMoveFromRowAtIndexPath toProposedIndexPath:(id)toProposedIndexPath {
    DYVal r1, r2;
    r1 = DYMsg(toProposedIndexPath, @selector(section));
    if (r1 != 1) goto label_0x472440;
    goto label_0x47245c;

label_0x472440: ;
    r2 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), 0, 1);
    return r2;

label_0x47245c: ;
    return (id)DYVal();
}

// [0x47246c..0x4725b0] // Keys: DYInsTopDropMenuOrder
- (void)tableView:(id)tableView moveRowAtIndexPath:(id)moveRowAtIndexPath toIndexPath:(id)toIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(moveRowAtIndexPath, @selector(section));
    if (r1 != 1) goto label_0x47259c;
    r2 = DYMsg(toIndexPath, @selector(section));
    if (r2 != 1) goto label_0x47259c;
    r3 = DYMsg(self, @selector(isFiltering));
    if ((r3 & 1)) goto label_0x47259c;
    r4 = DYMsg(moveRowAtIndexPath, @selector(row));
    r5 = DYMsg(toIndexPath, @selector(row));
    if (r4 == r5) goto label_0x47259c;
    r6 = DYMsg(self, @selector(order));
    r7 = DYMsg(moveRowAtIndexPath, @selector(row));
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(self, @selector(order));
    r10 = DYMsg(moveRowAtIndexPath, @selector(row));
    r11 = DYMsg(r9, @selector(removeObjectAtIndex:), r10);
    r12 = DYMsg(self, @selector(order));
    r13 = DYMsg(toIndexPath, @selector(row));
    r14 = DYMsg(r12, @selector(insertObject:atIndex:), r8, r13);
    r15 = DYMsg(self, @selector(order));
    r16 = DYMsg(r15, @selector(copy));
    r17 = DYMsg(self, @selector(setFilteredOrder:), r16);
    r18 = DYMsg(self, @selector(order));
    r19 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r20 = DYMsg(r19, @selector(setObject:forKey:), r18, @"DYInsTopDropMenuOrder");
    r21 = DYMsg(tableView, @selector(reloadData));
    return;

label_0x47259c: ;
    return;
}

// [0x4725b0..0x4725bc]
- (id)tableView {
    return self->_tableView;
}

// [0x4725bc..0x4725e8]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x4725e8..0x4725f4]
- (id)searchField {
    return self->_searchField;
}

// [0x4725f4..0x472620]
- (void)setSearchField:(id)searchField {
    self->_searchField = searchField;
    return;
}

// [0x472620..0x47262c]
- (id)order {
    return self->_order;
}

// [0x47262c..0x472658]
- (void)setOrder:(id)order {
    self->_order = order;
    return;
}

// [0x472658..0x472664]
- (id)enabledMap {
    return self->_enabledMap;
}

// [0x472664..0x472690]
- (void)setEnabledMap:(id)enabledMap {
    self->_enabledMap = enabledMap;
    return;
}

// [0x472690..0x47269c]
- (id)filteredOrder {
    return self->_filteredOrder;
}

// [0x47269c..0x4726c8]
- (void)setFilteredOrder:(id)filteredOrder {
    self->_filteredOrder = filteredOrder;
    return;
}


@end
