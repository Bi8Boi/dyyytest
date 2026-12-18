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
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x47015c;
    r3 = [(id)arg0 bounds];
    r4 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [(id)r4 setUserInteractionEnabled:0];
    r6 = [(id)r4 setClipsToBounds:1];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, v30, 1, arg3);
    r8 = [(id)r4 layer];
    r9 = [(id)r8 setCornerRadius:d0];
    r10 = [(id)r4 layer];
    r11 = [(id)r10 setCornerCurve:(*kCACornerCurveContinuous)];
    r12 = [(id)arg0 addSubview:r4];
    r13 = CAGradientLayer.layer;
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, v30, r4, arg3);
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, v30, r4, arg3);
    r16 = DY_SDK_CALL(CGRectGetHeight, r15, v30, r4, arg3);
    r17 = [(id)r13 setFrame:CGRectMake(d0, 0.0, d2, d3)];
    r18 = [UIColor colorWithWhite:r4 alpha:arg3];
    r19 = [(id)r18 CGColor];
    r20 = [UIColor colorWithWhite:r4 alpha:arg3];
    r21 = [(id)r20 CGColor];
    r22 = [UIColor colorWithWhite:r4 alpha:arg3];
    r23 = [(id)r22 CGColor];
    r24 = [UIColor colorWithWhite:r4 alpha:arg3];
    r25 = [(id)r24 CGColor];
    r26 = [UIColor colorWithWhite:r4 alpha:arg3];
    r27 = [(id)r26 CGColor];
    r28 = [UIColor colorWithWhite:r4 alpha:arg3];
    r29 = [(id)r28 CGColor];
    r30 = [NSArray arrayWithObjects:&local_0x18 count:6];
    r31 = [(id)r13 setColors:r30];
    r32 = [(id)r13 setLocations:@[@(0.22), @(0.36), @(0.47), @(0.5), @(0.54), @(0.68)]];
    r33 = [(id)r13 setStartPoint:@[@(0.22), @(0.36), @(0.47), @(0.5), @(0.54), @(0.68)]];
    r34 = [(id)r13 setEndPoint:@[@(0.22), @(0.36), @(0.47), @(0.5), @(0.54), @(0.68)]];
    r35 = [(id)r4 layer];
    r36 = [(id)r35 addSublayer:r13];
    r37 = [CABasicAnimation animationWithKeyPath:@"transform.translation.x"];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, v30, @"transform.translation.x", 6);
    r39 = [NSNumber numberWithDouble:(1 * -0.9)];
    r40 = [(id)r37 setFromValue:r39];
    r41 = DY_SDK_CALL(CGRectGetWidth, r39, v30, r39, 6);
    r42 = [NSNumber numberWithDouble:((1 * -0.9) * 0.9)];
    r43 = [(id)r37 setToValue:r42];
    r44 = [(id)r37 setDuration:r42];
    r45 = [(id)r37 setRepeatCount:r42];
    r46 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r47 = [(id)r37 setTimingFunction:r46];
    r48 = [(id)r37 setRemovedOnCompletion:0];
    r49 = [(id)r13 addAnimation:r37 forKey:@"di_starlight_sweep"];
    r50 = CAEmitterLayer.layer;
    r51 = [(id)r50 setFrame:CGRectMake(3.4, -0.9, d2, d3)];
    r52 = DY_SDK_CALL(CGRectGetMidX, r51, v30, r37, @"di_starlight_sweep");
    r53 = DY_SDK_CALL(CGRectGetMidY, r52, v30, r37, @"di_starlight_sweep");
    r54 = [(id)r50 setEmitterPosition:r37];
    r55 = DY_SDK_CALL(CGRectGetWidth, r54, v30, r37, @"di_starlight_sweep");
    r56 = DY_SDK_CALL(CGRectGetHeight, r55, v30, r37, @"di_starlight_sweep");
    r57 = [(id)r50 setEmitterSize:r37];
    r58 = [(id)r50 setEmitterShape:(*kCAEmitterLayerRectangle)];
    r59 = [(id)r50 setEmitterMode:(*kCAEmitterLayerSurface)];
    r60 = [(id)r50 setRenderMode:(*kCAEmitterLayerAdditive)];
    r61 = [CAEmitterCell emitterCell];
    r62 = hook_or_fn_0x46edfc(1, v30, (*kCAEmitterLayerAdditive), @"di_starlight_sweep");
    r63 = [(id)r62 CGImage];
    r64 = [(id)r61 setContents:r63];
    r65 = [(id)r61 setBirthRate:r63];
    r66 = [(id)r61 setLifetime:r63];
    r67 = [(id)r61 setLifetimeRange:r63];
    r68 = [(id)r61 setVelocity:r63];
    r69 = [(id)r61 setVelocityRange:r63];
    r70 = [(id)r61 setEmissionLongitude:r63];
    r71 = [(id)r61 setEmissionRange:r63];
    r72 = [(id)r61 setScale:r63];
    r73 = [(id)r61 setScaleRange:r63];
    r74 = [(id)r61 setScaleSpeed:r63];
    r75 = [(id)r61 setAlphaRange:r63];
    r76 = [(id)r61 setAlphaSpeed:r63];
    r77 = [(id)r61 setSpin:r63];
    r78 = [(id)r61 setSpinRange:r63];
    r79 = [UIColor colorWithWhite:r63 alpha:@"di_starlight_sweep"];
    r80 = [(id)r79 CGColor];
    r81 = [(id)r61 setColor:r80];
    r82 = [CAEmitterCell emitterCell];
    r83 = hook_or_fn_0x46edfc(0, v30, r80, @"di_starlight_sweep");
    r84 = [(id)r83 CGImage];
    r85 = [(id)r82 setContents:r84];
    r86 = [(id)r82 setBirthRate:r84];
    r87 = [(id)r82 setLifetime:r84];
    r88 = [(id)r82 setLifetimeRange:r84];
    r89 = [(id)r82 setVelocity:r84];
    r90 = [(id)r82 setVelocityRange:r84];
    r91 = [(id)r82 setEmissionLongitude:r84];
    r92 = [(id)r82 setEmissionRange:r84];
    r93 = [(id)r82 setScale:r84];
    r94 = [(id)r82 setScaleRange:r84];
    r95 = [(id)r82 setAlphaRange:r84];
    r96 = [(id)r82 setAlphaSpeed:r84];
    r97 = [UIColor colorWithWhite:r84 alpha:@"di_starlight_sweep"];
    r98 = [(id)r97 CGColor];
    r99 = [(id)r82 setColor:r98];
    r100 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r101 = [(id)r50 setEmitterCells:r100];
    r102 = [(id)r4 layer];
    r103 = [(id)r102 addSublayer:r50];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x470170;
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
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectIsEmpty, r1, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x4703cc;
    r3 = CAGradientLayer.layer;
    r4 = [(id)arg0 bounds];
    r5 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r7 = [(id)r6 CGColor];
    r8 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r9 = [(id)r8 CGColor];
    r10 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r11 = [(id)r10 CGColor];
    r12 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r13 = [(id)r12 CGColor];
    r14 = [NSArray arrayWithObjects:&local_0x8 count:4];
    r15 = [(id)r3 setColors:r14];
    r16 = [(id)r3 setStartPoint:r14];
    r17 = [(id)r3 setEndPoint:r14];
    r18 = CAShapeLayer.layer;
    r19 = [(id)r18 setLineWidth:r14];
    r20 = [UIColor clearColor];
    r21 = [(id)r20 CGColor];
    r22 = [(id)r18 setFillColor:r21];
    r23 = [UIColor blackColor];
    r24 = [(id)r23 CGColor];
    r25 = [(id)r18 setStrokeColor:r24];
    r26 = [(id)arg0 bounds];
    r27 = DY_SDK_CALL(CGRectInset, r26, v30, r24, 4);
    r28 = [UIBezierPath bezierPathWithRoundedRect:r24 cornerRadius:4];
    r29 = [(id)r28 CGPath];
    r30 = [(id)r18 setPath:r29];
    r31 = [(id)r3 setMask:r18];
    r32 = [(id)arg0 layer];
    r33 = [(id)r32 addSublayer:r3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4703e0;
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
    r1 = [(id)arg2 length];
    if (!r1) goto label_0x470440;
    r2 = [(id)g_data_0x8907e0 length];
    if (!r2) goto label_0x470440;
    r3 = [(id)g_data_0x8907e0 isEqualToString:arg2];
    if (!r3) goto label_0x470454;

label_0x470440: ;
    r4 = [(id)arg0 setImage:g_data_0x8907d8];
    goto label_0x470788;
    if (!DY_SDK_CALL(NSClassFromString, @"BDImageCache")) goto label_0x4705c0;
    r5 = [(id)arg1 count];
    if (!r5) goto label_0x4705bc;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"sharedImageCache", g_data_0x8907d8);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"BDImageCache"), r6, g_data_0x8907d8);
    if (!(r7 & 1)) goto label_0x4705bc;
    r8 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"BDImageCache"), r6, g_data_0x8907d8);
    if (!r8) goto label_0x4705bc;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"imageFromMemoryCacheForKey:", r6, g_data_0x8907d8);
    r10 = DY_SDK_CALL(NSSelectorFromString, @"imageFromDiskCacheForKey:", r6, g_data_0x8907d8);
    r11 = [(id)arg1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r11) goto label_0x4705a4;

label_0x4704e4: ;
    if ((*v8) == g_data_0x890000) goto label_0x4704f4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x4704f4: ;
    r13 = [v8[0] length];
    if (!r13) goto label_0x47058c;
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r9);
    if (!(r14 & 1)) goto label_0x470548;
    r15 = objc_msgSend(r8, r9, v8[0]);
    r16 = [UIImage class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, v8[0]);
    if (!(r17 & 1)) goto label_0x470544;
    r18 = [(id)r15 size];
    if (d0 >= d8) goto label_0x4705ac;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r10, v8[0]);
    if (!(r19 & 1)) goto label_0x47058c;
    r20 = objc_msgSend(r8, r10, v8[0]);
    r21 = [UIImage class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, v8[0]);
    if (!(r22 & 1)) goto label_0x470588;
    r23 = [(id)r20 size];
    if (d0 >= d8) goto label_0x4705ac;
    if ((0 + 1) < r11) goto label_0x4704e8;
    r24 = [(id)arg1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r24) goto label_0x4704e4;

label_0x4705a4: ;
    goto label_0x4705b0;

label_0x4705ac: ;
    if (!0) goto label_0x4705c0;

label_0x4705bc: ;
    if (!0) goto label_0x470608;
    g_data_0x8907d8 = 0;
    r25 = [(id)arg2 copy];
    g_data_0x8907e0 = r25;
    r26 = hook_or_fn_0x4467f0(0);
    r27 = [(id)arg0 setImage:0];
    goto label_0x470780;
    r28 = [UIImage systemImageNamed:@"person.crop.circle.fill"];
    r29 = [UIColor whiteColor];
    r30 = [(id)arg0 setTintColor:r29];
    r31 = [(id)arg0 setImage:r28];
    *&local_0x80 = /* weak */ arg0;
    r32 = hook_or_fn_0x445f44(&local_0x10, &local_0x80, r28);
    r33 = [(id)arg1 count];
    if (!r33) goto label_0x47076c;
    r34 = DY_SDK_CALL(NSSelectorFromString, @"setImageWithURLArray:placeholder:", &local_0x80, r28);
    r35 = DY_SDK_CALL(NSSelectorFromString, @"bd_setImageWithURL:placeholder:", &local_0x80, r28);
    r36 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r34, r28);
    if (!(r36 & 1)) goto label_0x4706cc;
    r37 = objc_msgSend(arg0, r34, arg1);
    goto label_0x470760;
    r38 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r35, arg1, r28);
    if (!(r38 & 1)) goto label_0x470760;
    r39 = [(id)arg1 firstObject];
    r40 = [(id)r39 hasPrefix:@"http://"];
    if (!r40) goto label_0x47072c;
    r41 = [(id)r39 substringFromIndex:7];
    r42 = [@"https://" stringByAppendingString:r41];

label_0x47072c: ;
    r43 = [NSURL URLWithString:r42];
    if (!r43) goto label_0x470758;
    r44 = objc_msgSend(arg0, r35, r43);
    r45 = hook_or_fn_0x470944(arg0, arg1, 0, arg2);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4707a4;
    return arg0;

label_0x4707a4: ;
    if (w1 != 1) goto label_0x4707fc;
    r46 = DY_SDK_CALL(objc_begin_catch, v0);
    r47 = DY_SDK_CALL(objc_end_catch, r46);
    goto label_0x470758;
    goto label_0x4707f8;
    if (w1 != 1) goto label_0x4707fc;
    r48 = DY_SDK_CALL(objc_begin_catch, r47);
    r49 = DY_SDK_CALL(objc_end_catch, r48);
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
    r50 = DY_SDK_CALL(objc_begin_catch, &local_0x80);
    r51 = DY_SDK_CALL(objc_end_catch, r50);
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
    r2 = [arg0[0x20] layer];
    r3 = [(id)r2 setBorderWidth:0.85];
    r4 = [UIColor colorWithWhite:1 alpha:arg3];
    r5 = [(id)r4 CGColor];
    r6 = [arg0[0x20] layer];
    r7 = [(id)r6 setBorderColor:r5];
    return r4;
}

// [0x4708c8..0x470944]
DYVal hook_or_fn_0x4708c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    if (!arg1) goto label_0x470938;
    r1 = [(id)arg1 size];
    if (d0 > 16) goto label_0x470938;
    g_data_0x8907d8 = arg1;
    r2 = [arg0[0x20] length];
    if (!r2) goto label_0x470920;
    r3 = [arg0[0x20] copy];
    g_data_0x8907e0 = r3;
    if (!*(arg0 + 0x28)) goto label_0x470938;
    r4 = [(id)*(arg0 + 0x28) setImage:arg1];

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
    r1 = [(id)arg1 count];
    if (arg2 >= r1) goto label_0x470ad0;
    r2 = [(id)arg1 objectAtIndexedSubscript:arg2];
    r3 = [(id)r2 hasPrefix:@"http://"];
    if (!r3) goto label_0x4709cc;
    r4 = [(id)r2 substringFromIndex:7];
    r5 = [@"https://" stringByAppendingString:r4];

label_0x4709cc: ;
    r6 = [NSURL URLWithString:r5];
    if (!r6) goto label_0x470ab8;
    r7 = [NSMutableURLRequest requestWithURL:r6 cachePolicy:2 timeoutInterval:v4];
    r8 = [(id)r7 setValue:@"Aweme/41.5.0 (iPhone; iOS 17.0)" forHTTPHeaderField:@"User-Agent"];
    *&local_0x48 = /* weak */ arg0;
    r9 = [NSURLSession sharedSession];
    r10 = [(id)r9 dataTaskWithRequest:r7 completionHandler:&local_0x8];
    r11 = [(id)r10 resume];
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
    r1 = [(id)arg1 length];
    if (r1 < 32) goto label_0x470b44;
    r2 = [(id)arg1 length];
    if (r2 >= 32) goto label_0x470bc8;

label_0x470b3c: ;
    goto label_0x470be8;

label_0x470b44: ;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x470bc8: ;
    r4 = [UIImage imageWithData:arg1];
    if (!r4) goto label_0x470bf0;
    goto label_0x470b48;
    r5 = DY_SDK_CALL(CGImageSourceCreateWithData, arg1, 0, arg1);
    if (!r5) goto label_0x470be8;
    r6 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, r5, 0, 0);
    r7 = DY_SDK_CALL(CFRelease, r5, 0, 0);
    if (!r6) goto label_0x470b3c;
    r8 = [UIImage imageWithCGImage:r6];
    r9 = DY_SDK_CALL(CGImageRelease, r6, 0, r6);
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
    r1 = [arg0[0x28] copy];
    g_data_0x8907e0 = r1;
    r2 = hook_or_fn_0x4467f0(arg0[0x20], arg1, arg2, arg3);
    if (!*(arg0 + 0x38)) goto label_0x470cb8;
    r3 = [(id)*(arg0 + 0x38) setImage:arg0[0x20]];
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
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsTopDropMenuEnabled"];

label_0x4727ec: ;
    return v0;
}

// [0x4727f4..0x47281c]
DYVal hook_or_fn_0x4727f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bce0 != -1) goto label_0x472808;
    return arg0;

label_0x472808: ;
    return DY_SDK_CALL(dispatch_once, 0x88bce0, __global_block_0x4729d4);
}

// [0x47281c..0x472840] // GlobalBlock struct @ 0x74e450 | Keys: DYInsTopDropMenuCustomize
DYVal __global_block_invoke_0x47281c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsTopDropMenuCustomize", @"双击面板功能自选与排序", @"管理排序", __global_block_0x472840);
}

// [0x472840..0x4728c0] // GlobalBlock struct @ 0x74e470 | Refs: DITopDropCustomizeVC, UINavigationController
DYVal __global_block_invoke_0x472840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [DITopDropCustomizeVC new];
    r2 = [(id)arg2 navigationController];
    if (!r2) goto label_0x472890;
    r3 = [(id)arg2 navigationController];
    r4 = [(id)r3 pushViewController:r1 animated:1];
    goto label_0x4728ac;

label_0x472890: ;
    if (!arg2) goto label_0x4728b0;
    r5 = [[UINavigationController alloc] initWithRootViewController:r1];
    r6 = [(id)r5 setModalPresentationStyle:1];
    r7 = [(id)arg2 presentViewController:r5 animated:1 completion:0];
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
    r1 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AFDSnackBar"), arg1, arg2, arg3);
    g_data_0x890818 = r1;
    DYins_GatedHookMethod("DIInsTopDropMenu", DY_SDK_CALL(objc_getClass, "AFDSnackBar"), @selector(didMoveToWindow), &hook_or_fn_0x472a8c, 0x890820);
    DYins_GatedHookMethod("DIInsTopDropMenu", DY_SDK_CALL(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472ad4, 0x890828);
    r2 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWEPlayInteractionSnackBar"), DY_SDK_CALL(objc_getClass, "AFDSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472ad4);
    g_data_0x890830 = r2;
    DYins_GatedHookMethod("DIInsTopDropMenu", DY_SDK_CALL(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(didMoveToWindow), &hook_or_fn_0x472afc, 0x890838);
    DYins_GatedHookMethod("DIInsTopDropMenu", DY_SDK_CALL(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472b44, 0x890840);
    r3 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "UIWindow"), DY_SDK_CALL(objc_getClass, "AWEPlayInteractionSnackBar"), @selector(layoutSubviews), &hook_or_fn_0x472b44);
    g_data_0x890848 = r3;
    return DYins_GatedHookMethod("DIInsTopDropMenu", DY_SDK_CALL(objc_getClass, "UIWindow"), @selector(sendEvent:), &hook_or_fn_0x472b6c);
}

// [0x472a8c..0x472ad4]
DYVal hook_or_fn_0x472a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890820)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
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
    r2 = [(id)arg0 window];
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
    r2 = [(id)arg0 windowLevel];
    if (d0 != (*UIWindowLevelNormal)) goto label_0x472d3c;
    r3 = [(id)arg2 type];
    if (r3) goto label_0x472d3c;
    r4 = [(id)arg2 allTouches];
    r5 = [(id)r4 count];
    if (r5 != 1) goto label_0x472c28;
    r6 = [(id)r4 anyObject];
    r7 = [(id)r6 locationInView:arg0];
    r8 = [(id)arg0 safeAreaInsets];
    r9 = [(id)r6 phase];
    if (!r9) goto label_0x472c34;
    r10 = [(id)r6 phase];
    if (r10 != 1) goto label_0x472c54;
    if (!(g_data_0x88bf1b & 1)) goto label_0x472c54;
    r11 = DY_SDK_CALL(hypot, r10, arg1, arg0, v30);
    if ((d9 - d0) > 16) goto label_0x472d10;
    goto label_0x472d34;

label_0x472c28: ;
    g_data_0x88bf1b = 0;
    goto label_0x472d38;
    if (d8 ls (d10 + 54)) goto label_0x472cc0;
    goto label_0x472d20;
    r12 = [(id)r6 phase];
    if (r12 != 3) goto label_0x472d04;
    if (!(g_data_0x88bf1b & 1)) goto label_0x472d04;
    g_data_0x88bf1b = 0;
    r13 = DY_SDK_CALL(CACurrentMediaTime, r12);
    if ((d10 - (d10 + 54)) hi 0.38) goto label_0x472cac;
    r14 = DY_SDK_CALL(hypot, r13);
    if ((d9 - (d10 - (d10 + 54))) ls 56) goto label_0x472d5c;

label_0x472cac: ;
    g_data_0x890878 = d8;
    goto label_0x472d34;
    if (!arg0) goto label_0x472d18;
    r15 = [(id)arg0 rootViewController];
    if (!r15) goto label_0x472cf8;
    r16 = [(id)r15 presentedViewController];
    if (!r16) goto label_0x472da8;

label_0x472cf8: ;
    goto label_0x472d1c;
    r17 = [(id)r6 phase];
    if (r17 != 4) goto label_0x472d34;

label_0x472d10: ;
    *(r15 + 0xf1b) = 0;
    goto label_0x472d34;

label_0x472d18: ;

label_0x472d20: ;
    g_data_0x88bf1b = 0;

label_0x472d3c: ;
    return (g_data_0x890850)(arg0, arg1, arg2);
    if ((*stack_chk_guard) != g_data_0x890850) goto label_0x472fb4;
    return arg2;

label_0x472d5c: ;
    *(r15 + 0x868) = 0;
    r18 = hook_or_fn_0x45e814();
    *&local_0x80 = /* weak */ arg0;
    r19 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    goto label_0x472d34;

label_0x472da8: ;

label_0x472dac: ;
    if (!&local_0x8) goto label_0x472ee0;
    r20 = [&local_0x8 presentedViewController];
    if (r20) goto label_0x472cf8;
    r21 = [UITabBarController class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, &local_0x8, r21);
    if (!(r22 & 1)) goto label_0x472e18;
    r23 = [&local_0x8 selectedIndex];
    if (!r23) goto label_0x472df8;
    r24 = [&local_0x8 selectedIndex];
    if (r24 != 1) goto label_0x472fac;

label_0x472df8: ;
    r25 = [&local_0x8 selectedViewController];
    goto label_0x472dac;

label_0x472e18: ;
    r26 = [UINavigationController class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x472eec;
    r28 = [(id)r25 topViewController];
    r29 = [(id)r25 viewControllers];
    r30 = [(id)r29 count];
    if (r30 < 2) goto label_0x472ea8;
    if (!r28) goto label_0x472ea8;
    r31 = [(id)r28 class];
    r32 = DY_SDK_CALL(NSStringFromClass, r31, r26);
    r33 = [((r32 == 0) ? @"" : r32) containsString:@"AwemeDetail"];
    if ((r33 & 1)) goto label_0x472ea4;
    r34 = [((r32 == 0) ? @"" : r32) containsString:@"FeedTable"];
    if (!r34) goto label_0x472ed4;
    if ((1 & 1)) goto label_0x472dac;
    goto label_0x472fa0;

label_0x472ed4: ;
    goto label_0x472eb8;

label_0x472ee0: ;
    goto label_0x472f0c;
    r35 = [(id)r28 class];
    r36 = DY_SDK_CALL(NSStringFromClass, r35);
    r37 = [@[@"Setting", @"IM", @"Chat", @"Message", @"Profile", @"Search", @"UpdateLog", @"DI"] countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r37) goto label_0x472f8c;

label_0x472f28: ;
    if ((*v8) == (*v8)) goto label_0x472f40;
    r38 = DY_SDK_CALL(objc_enumerationMutation, @[@"Setting", @"IM", @"Chat", @"Message", @"Profile", @"Search", @"UpdateLog", @"DI"]);
    r39 = [((r36 == 0) ? @"" : r36) containsString:(*v8)[0]];
    if (!r39) goto label_0x472f6c;
    r40 = [((r36 == 0) ? @"" : r36) containsString:@"Feed"];
    if ((r40 & 1)) goto label_0x472f6c;
    r41 = [((r36 == 0) ? @"" : r36) containsString:@"AwemeDetail"];
    if (!r41) goto label_0x472f94;
    if ((0 + 1) < r37) goto label_0x472f2c;
    r42 = [@[@"Setting", @"IM", @"Chat", @"Message", @"Profile", @"Search", @"UpdateLog", @"DI"] countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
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
    r1 = [super viewDidLoad];
    r2 = hook_or_fn_0x46f358(r1, @selector(viewDidLoad));
    r3 = [self setOrder:r2];
    r4 = hook_or_fn_0x46f4fc(r2, @selector(viewDidLoad), r2);
    r5 = [self setEnabledMap:r4];
    r6 = [self order];
    r7 = [(id)r6 copy];
    r8 = [self setFilteredOrder:r7];
    r9 = [DAITheme applyAmberStyleToViewController:self];
    r10 = [DAITheme makeTopBarPillButtonWithTitle:@"恢复默认" target:self action:@selector(resetDefaults)];
    r11 = [NSArray arrayWithObjects:(v29 - 0x68) count:1];
    r12 = [DAITheme buildDYinsTopBarForViewController:self title:@"双击面板自选与排序" rightButtons:r11];
    r13 = [(id)r12 setTranslatesAutoresizingMaskIntoConstraints:0];
    r14 = [self view];
    r15 = [(id)r14 addSubview:r12];
    r16 = [UIView new];
    r17 = [(id)r16 setTranslatesAutoresizingMaskIntoConstraints:0];
    r18 = [DAITheme canvasBg];
    r19 = [(id)r16 setBackgroundColor:r18];
    r20 = [self view];
    r21 = [(id)r20 addSubview:r16];
    r22 = [UITextField new];
    r23 = [self setSearchField:r22];
    r24 = [self searchField];
    r25 = [(id)r24 setTranslatesAutoresizingMaskIntoConstraints:0];
    r26 = [DAITheme cardBg];
    r27 = [self searchField];
    r28 = [(id)r27 setBackgroundColor:r26];
    r29 = [self searchField];
    r30 = [(id)r29 layer];
    r31 = [(id)r30 setCornerRadius:11];
    r32 = [self searchField];
    r33 = [(id)r32 layer];
    r34 = [(id)r33 setBorderWidth:0.6];
    r35 = [DAITheme cardBorder];
    r36 = [(id)r35 CGColor];
    r37 = [self searchField];
    r38 = [(id)r37 layer];
    r39 = [(id)r38 setBorderColor:r36];
    r40 = [UIFont systemFontOfSize:14.5];
    r41 = [self searchField];
    r42 = [(id)r41 setFont:r40];
    r43 = [DAITheme primaryText];
    r44 = [self searchField];
    r45 = [(id)r44 setTextColor:r43];
    r46 = [DAITheme secondaryText];
    r47 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x78) count:1];
    r48 = [[NSAttributedString alloc] initWithString:@"搜索功能名称..." attributes:r47];
    r49 = [self searchField];
    r50 = [(id)r49 setAttributedPlaceholder:r48];
    r51 = [self searchField];
    r52 = [(id)r51 setClearButtonMode:1];
    r53 = [self searchField];
    r54 = [(id)r53 setReturnKeyType:9];
    r55 = [self searchField];
    r56 = [(id)r55 setDelegate:self];
    r57 = [[UIImageView alloc] initWithFrame:CGRectMake(10, 9, 16, 16)];
    r58 = [DAITheme secondaryText];
    r59 = [DAITheme amberSymbol:@"magnifyingglass" tint:r58];
    r60 = [(id)r57 setImage:r59];
    r61 = [(id)r57 setContentMode:1];
    r62 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 34, 16)];
    r63 = [(id)r62 addSubview:r57];
    r64 = [self searchField];
    r65 = [(id)r64 setLeftView:r62];
    r66 = [self searchField];
    r67 = [(id)r66 setLeftViewMode:3];
    r68 = [self searchField];
    r69 = [(id)r68 addTarget:self action:@selector(handleSearchChanged) forControlEvents:0x20000];
    r70 = [self searchField];
    r71 = [(id)r16 addSubview:r70];
    r72 = [[UITableView alloc] initWithFrame:2 style:@selector(handleSearchChanged)];
    r73 = [self setTableView:r72];
    r74 = [self tableView];
    r75 = [(id)r74 setTranslatesAutoresizingMaskIntoConstraints:0];
    r76 = [self tableView];
    r77 = [(id)r76 setDataSource:self];
    r78 = [self tableView];
    r79 = [(id)r78 setDelegate:self];
    r80 = [self tableView];
    r81 = [(id)r80 setEditing:1];
    r82 = [self tableView];
    r83 = [(id)r82 setAllowsSelectionDuringEditing:1];
    r84 = [self tableView];
    r85 = [(id)r84 setKeyboardDismissMode:1];
    r86 = [self tableView];
    r87 = [DAITheme applyAmberStyleToTableView:r86];
    r88 = [self view];
    r89 = [self tableView];
    r90 = [(id)r88 addSubview:r89];
    r91 = [(id)r12 topAnchor];
    r92 = [self view];
    r93 = [(id)r92 topAnchor];
    r94 = [(id)r91 constraintEqualToAnchor:r93];
    r95 = [(id)r12 leadingAnchor];
    r96 = [self view];
    r97 = [(id)r96 leadingAnchor];
    r98 = [(id)r95 constraintEqualToAnchor:r97];
    r99 = [(id)r12 trailingAnchor];
    r100 = [self view];
    r101 = [(id)r100 trailingAnchor];
    r102 = [(id)r99 constraintEqualToAnchor:r101];
    r103 = [(id)r12 bottomAnchor];
    r104 = [self view];
    r105 = [(id)r104 safeAreaLayoutGuide];
    r106 = [(id)r105 topAnchor];
    r107 = [(id)r103 constraintEqualToAnchor:r106 constant:@selector(handleSearchChanged)];
    r108 = [(id)r16 topAnchor];
    r109 = [(id)r12 bottomAnchor];
    r110 = [(id)r108 constraintEqualToAnchor:r109];
    r111 = [(id)r16 leadingAnchor];
    r112 = [self view];
    r113 = [(id)r112 leadingAnchor];
    r114 = [(id)r111 constraintEqualToAnchor:r113];
    r115 = [(id)r16 trailingAnchor];
    r116 = [self view];
    r117 = [(id)r116 trailingAnchor];
    r118 = [(id)r115 constraintEqualToAnchor:r117];
    r119 = [(id)r16 heightAnchor];
    r120 = [(id)r119 constraintEqualToConstant:r117];
    r121 = [self searchField];
    r122 = [(id)r121 topAnchor];
    r123 = [(id)r16 topAnchor];
    r124 = [(id)r122 constraintEqualToAnchor:r123 constant:@selector(handleSearchChanged)];
    r125 = [self searchField];
    r126 = [(id)r125 leadingAnchor];
    r127 = [(id)r16 leadingAnchor];
    r128 = [(id)r126 constraintEqualToAnchor:r127 constant:@selector(handleSearchChanged)];
    r129 = [self searchField];
    r130 = [(id)r129 trailingAnchor];
    r131 = [(id)r16 trailingAnchor];
    r132 = [(id)r130 constraintEqualToAnchor:r131 constant:@selector(handleSearchChanged)];
    r133 = [self searchField];
    r134 = [(id)r133 heightAnchor];
    r135 = [(id)r134 constraintEqualToConstant:r131];
    r136 = [self tableView];
    r137 = [(id)r136 topAnchor];
    r138 = [(id)r16 bottomAnchor];
    r139 = [(id)r137 constraintEqualToAnchor:r138];
    r140 = [self tableView];
    r141 = [(id)r140 leadingAnchor];
    r142 = [self view];
    r143 = [(id)r142 leadingAnchor];
    r144 = [(id)r141 constraintEqualToAnchor:r143];
    r145 = [self tableView];
    r146 = [(id)r145 trailingAnchor];
    r147 = [self view];
    r148 = [(id)r147 trailingAnchor];
    r149 = [(id)r146 constraintEqualToAnchor:r148];
    r150 = [self tableView];
    r151 = [(id)r150 bottomAnchor];
    r152 = [self view];
    r153 = [(id)r152 bottomAnchor];
    r154 = [(id)r151 constraintEqualToAnchor:r153];
    r155 = [NSArray arrayWithObjects:(v29 - 0xf8) count:16];
    r156 = [NSLayoutConstraint activateConstraints:r155];
    if ((*stack_chk_guard) != 0x4042000000000000) goto label_0x4718f4;
    return;

label_0x4718f4: ;
    return;
}

// [0x4718f8..0x471944]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    return;
}

// [0x471944..0x4719c0]
- (BOOL)isFiltering {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self searchField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    return (r5 != 0);
}

// [0x4719c0..0x471ba0]
- (void)handleSearchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [self searchField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 lowercaseString];
    r6 = [((r5 == 0) ? @"" : r5) length];
    if (!r6) goto label_0x471b4c;
    r7 = [NSMutableArray array];
    r8 = [self order];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r9) goto label_0x471b38;

label_0x471a88: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x471a98;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x471a98: ;
    r11 = hook_or_fn_0x46f674(v8[0]);
    r12 = [(id)r11 objectForKeyedSubscript:@"t"];
    r13 = [(id)r12 lowercaseString];
    r14 = [((r13 == 0) ? @"" : r13) containsString:((r5 == 0) ? @"" : r5)];
    if ((r14 & 1)) goto label_0x471b18;
    r15 = [v8[0] lowercaseString];
    r16 = [(id)r15 containsString:((r5 == 0) ? @"" : r5)];
    if (!r16) goto label_0x471b1c;
    r17 = [(id)r7 addObject:v8[0]];
    if ((0 + 1) < r9) goto label_0x471a8c;
    r18 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x471a88;
    r19 = [self setFilteredOrder:r7];
    goto label_0x471b6c;

label_0x471b4c: ;
    r20 = [self order];
    r21 = [(id)r20 copy];
    r22 = [self setFilteredOrder:r21];
    r23 = [self tableView];
    r24 = [(id)r23 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x471b9c;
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
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x471bb8..0x471d18] // Keys: DYInsTopDropMenuEnabledMap, DYInsTopDropMenuOrder, DYInsTopDropMenuShowAuthor, DYInsTopDropMenuShowBrightness
- (void)resetDefaults {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 removeObjectForKey:@"DYInsTopDropMenuOrder"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 removeObjectForKey:@"DYInsTopDropMenuEnabledMap"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 removeObjectForKey:@"DYInsTopDropMenuShowAuthor"];
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 removeObjectForKey:@"DYInsTopDropMenuShowVolume"];
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 removeObjectForKey:@"DYInsTopDropMenuShowBrightness"];
    r11 = hook_or_fn_0x46f358(r9, @"DYInsTopDropMenuShowBrightness");
    r12 = [self setOrder:r11];
    r13 = hook_or_fn_0x46f4fc(r11, r11);
    r14 = [self setEnabledMap:r13];
    r15 = [self searchField];
    r16 = [(id)r15 setText:@""];
    r17 = [self order];
    r18 = [(id)r17 copy];
    r19 = [self setFilteredOrder:r18];
    r20 = [self tableView];
    r21 = [(id)r20 reloadData];
    return;
}

// [0x471d18..0x471e7c]
- (id)panelExtraSwitches {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x18, local_0x30, local_0x48, local_0x60;
    DYVal stack_chk_guard, v29;
    r1 = [NSDictionary dictionaryWithObjects:(v29 - 0x68) forKeys:&local_0x60 count:3];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x30 count:3];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x0 count:3];
    r4 = [NSArray arrayWithObjects:(v29 - 0x50) count:3];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x471e78;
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
    r1 = [self isFiltering];
    tmp2 = ((titleForHeaderInSection == 0) ? ((r1 != 0) ? 0 : @"面板附加组件") : ((r1 != 0) ? @"搜索结果（清空搜索可拖动排序）" : @"开关功能项 · 长按右侧手柄拖动排序"));
    return tmp2;
}

// [0x471ecc..0x471f2c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!numberOfRowsInSection) goto label_0x471ef4;
    r1 = [self filteredOrder];
    goto label_0x471f18;

label_0x471ef4: ;
    r2 = [self isFiltering];
    if (!(r2 & 1)) goto label_0x471f08;
    goto label_0x471f24;

label_0x471f08: ;
    r3 = [self panelExtraSwitches];
    r4 = [(id)r3 count];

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
    r1 = [[UITableViewCell alloc] initWithStyle:0 reuseIdentifier:0];
    r2 = [DAITheme styleCell:r1];
    r3 = [(id)r1 setSelectionStyle:0];
    r4 = [cellForRowAtIndexPath section];
    if (!r4) goto label_0x4720ec;
    r5 = [self filteredOrder];
    r6 = [cellForRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = hook_or_fn_0x46f674(r7, v30, r6, 0);
    r9 = [(id)r8 objectForKeyedSubscript:@"t"];
    r10 = [(id)r1 textLabel];
    r11 = [(id)r10 setText:((r9 == 0) ? r7 : r9)];
    r12 = [UIFont systemFontOfSize:((r9 == 0) ? r7 : r9) weight:0];
    r13 = [(id)r1 textLabel];
    r14 = [(id)r13 setFont:r12];
    r15 = [(id)r8 objectForKeyedSubscript:@"i"];
    r16 = [DAITheme primaryText];
    r17 = [DAITheme amberSymbol:((r15 == 0) ? @"sparkles" : r15) tint:r16];
    r18 = [(id)r1 imageView];
    r19 = [(id)r18 setImage:r17];
    r20 = [self enabledMap];
    r21 = [(id)r20 objectForKeyedSubscript:r7];
    r22 = [(id)r21 boolValue];
    r23 = [DAITheme amberSwitchOn:r22 target:self action:@selector(toggleSwitch:)];
    goto label_0x472268;

label_0x4720ec: ;
    r24 = [(id)r23 panelExtraSwitches];
    r25 = [cellForRowAtIndexPath row];
    r26 = [(id)r24 objectAtIndexedSubscript:r25];
    r27 = [(id)r26 objectForKeyedSubscript:@"key"];
    r28 = [(id)r26 objectForKeyedSubscript:@"t"];
    r29 = [(id)r1 textLabel];
    r30 = [(id)r29 setText:r28];
    r31 = [UIFont systemFontOfSize:r28 weight:v3];
    r32 = [(id)r1 textLabel];
    r33 = [(id)r32 setFont:r31];
    r34 = [(id)r26 objectForKeyedSubscript:@"i"];
    r35 = [DAITheme primaryText];
    r36 = [DAITheme amberSymbol:r34 tint:r35];
    r37 = [(id)r1 imageView];
    r38 = [(id)r37 setImage:r36];
    r39 = [(id)r27 isEqualToString:@"DYInsTopDropMenuShowAuthor"];
    if (!r39) goto label_0x47221c;
    r40 = hook_or_fn_0x46f2fc(r39, @"DYInsTopDropMenuShowAuthor", r35);
    goto label_0x472238;
    r41 = NSUserDefaults.standardUserDefaults;
    r42 = [(id)r41 boolForKey:r27];

label_0x472238: ;
    r43 = [DAITheme amberSwitchOn:r42 target:r23 action:@selector(toggleExtraSwitch:)];
    r44 = DY_SDK_CALL(objc_setAssociatedObject, r43, "dropExtraPrefKey", r27, 3);
    r45 = [(id)r1 setEditingAccessoryView:r43];
    return r1;

label_0x47221c: ;
label_0x472268: ;
    return (id)DYVal();
}

// [0x472290..0x472314]
- (void)toggleExtraSwitch:(id)toggleExtraSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, toggleExtraSwitch, "dropExtraPrefKey", toggleExtraSwitch);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x472304;
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [toggleExtraSwitch isOn];
    r5 = [(id)r3 setBool:r4 forKey:r1];
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 synchronize];
    return;

label_0x472304: ;
    return;
}

// [0x472314..0x4723d4] // Keys: DYInsTopDropMenuEnabledMap
- (void)toggleSwitch:(id)toggleSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, toggleSwitch, "dropItemID", toggleSwitch);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4723c4;
    r3 = [toggleSwitch isOn];
    r4 = [NSNumber numberWithBool:r3];
    r5 = [self enabledMap];
    r6 = [(id)r5 setObject:r4 forKeyedSubscript:r1];
    r7 = [self enabledMap];
    r8 = NSUserDefaults.standardUserDefaults;
    r9 = [(id)r8 setObject:r7 forKey:@"DYInsTopDropMenuEnabledMap"];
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
    r1 = [canMoveRowAtIndexPath section];
    if (r1 != 1) goto label_0x472408;
    r2 = [self isFiltering];
    goto label_0x47240c;

label_0x472408: ;

label_0x47240c: ;
    return v0;
}

// [0x472414..0x47246c]
- (id)tableView:(id)tableView targetIndexPathForMoveFromRowAtIndexPath:(id)targetIndexPathForMoveFromRowAtIndexPath toProposedIndexPath:(id)toProposedIndexPath {
    DYVal r1, r2;
    r1 = [toProposedIndexPath section];
    if (r1 != 1) goto label_0x472440;
    goto label_0x47245c;

label_0x472440: ;
    r2 = [NSIndexPath indexPathForRow:0 inSection:1];
    return r2;

label_0x47245c: ;
    return (id)DYVal();
}

// [0x47246c..0x4725b0] // Keys: DYInsTopDropMenuOrder
- (void)tableView:(id)tableView moveRowAtIndexPath:(id)moveRowAtIndexPath toIndexPath:(id)toIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [moveRowAtIndexPath section];
    if (r1 != 1) goto label_0x47259c;
    r2 = [toIndexPath section];
    if (r2 != 1) goto label_0x47259c;
    r3 = [self isFiltering];
    if ((r3 & 1)) goto label_0x47259c;
    r4 = [moveRowAtIndexPath row];
    r5 = [toIndexPath row];
    if (r4 == r5) goto label_0x47259c;
    r6 = [self order];
    r7 = [moveRowAtIndexPath row];
    r8 = [(id)r6 objectAtIndexedSubscript:r7];
    r9 = [self order];
    r10 = [moveRowAtIndexPath row];
    r11 = [(id)r9 removeObjectAtIndex:r10];
    r12 = [self order];
    r13 = [toIndexPath row];
    r14 = [(id)r12 insertObject:r8 atIndex:r13];
    r15 = [self order];
    r16 = [(id)r15 copy];
    r17 = [self setFilteredOrder:r16];
    r18 = [self order];
    r19 = NSUserDefaults.standardUserDefaults;
    r20 = [(id)r19 setObject:r18 forKey:@"DYInsTopDropMenuOrder"];
    r21 = [tableView reloadData];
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

// [0x4726c8..0x4726fc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
