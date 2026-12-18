// ============================================================================
//  DIUpdateLogViewController.mm
//  Subsystem : DI / Features
//  Hierarchy : DIUpdateLogViewController : UIViewController
//  Layout    : Binary Class @ 0x886f60 | Instance Size: 144 bytes
//  Members   : 21 ivars, 21 properties, 63 methods, 18 helper/hook funcs
//  Pref Keys : DYInsInternal_LastMetaJSON
//  Class Refs: AVPlayer, AVPlayerViewController, CABasicAnimation, DIAudioSpectrumButton, NSArray, NSCache, NSCharacterSet, NSData (+30 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x36b584..0x36bf44] // Refs: CABasicAnimation, NSArray, NSMutableArray, NSNumber
DYVal hook_or_fn_0x36b584(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106;
    DYVal local_0x60, local_0xa8, local_0xd0;
    DYVal cond, stack_chk_guard, v0, v2, v24, v25, v29, v3, v30, v4, v5, v8;
    double d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    r3 = DYMsg(v4, @selector(length));
    if (r3) goto label_0x36b6c0;
    r4 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"solid");
    if (!r4) goto label_0x36b6c0;
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg3, r5, @"solid", arg3);
    if (!(r6 & 1)) goto label_0x36b678;
    r7 = DYMsg(arg3, @selector(componentsSeparatedByString:), @",");
    r8 = DYMsg(r7, @selector(firstObject));
    goto label_0x36b6c0;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg3, r9, @",", arg3);
    if (!(r10 & 1)) goto label_0x36b6c0;
    r11 = DYMsg(arg3, @selector(count));
    if (!r11) goto label_0x36b6c0;
    r12 = DYMsg(arg3, @selector(firstObject));
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @",", arg3);
    if (!(r14 & 1)) goto label_0x36bf38;
    goto label_0x36b66c;

label_0x36b6c0: ;
    r15 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"solid");
    if (!r15) goto label_0x36b6f0;
    r16 = hook_or_fn_0x36cc0c(r12, @"solid");
    goto label_0x36b6f4;

label_0x36b6f0: ;

label_0x36b6f4: ;
    if (!r15) goto label_0x36b70c;

label_0x36b70c: ;
    r17 = hook_or_fn_0x36cc0c(v25);
    if (!r17) goto label_0x36b740;
    r18 = DYMsg(r17, @selector(colorWithAlphaComponent:), v2);
    goto label_0x36b744;

label_0x36b740: ;

label_0x36b744: ;
    r19 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"rainbow_glow");
    if ((r19 & 1)) goto label_0x36b768;
    r20 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"neon_pulse");
    if (!(r20 & 1)) goto label_0x36b7dc;

label_0x36b768: ;
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r22 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, arg3, r22);
    if (!(r23 & 1)) goto label_0x36b7b0;
    goto label_0x36b800;
    r24 = DYMsg(objc_getClass("NSString"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, arg3, r24);
    if (!(r25 & 1)) goto label_0x36b7fc;
    r26 = DYMsg(arg3, @selector(componentsSeparatedByString:), @",");
    goto label_0x36b800;

label_0x36b7dc: ;
    r27 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"gradient");
    if (!r27) goto label_0x36be30;
    goto label_0x36b774;

label_0x36b7fc: ;
    r28 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xd0, 16);
    if (!r28) goto label_0x36b88c;

label_0x36b820: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x36b830;
    r29 = DYCallSDK(objc_enumerationMutation, 0);

label_0x36b830: ;
    r30 = DYMsg(objc_getClass("NSString"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r30);
    r32 = hook_or_fn_0x36cc0c((((*DYVal(v8)) != (*DYVal(v8))) ? v8[0] : 0), r30);
    if (!r32) goto label_0x36b86c;
    r33 = DYMsg(r32, @selector(CGColor));
    r34 = DYMsg(r21, @selector(addObject:), r33);
    if ((0 + 1) < r28) goto label_0x36b824;
    r35 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xd0, 16);
    if (r35) goto label_0x36b820;
    r36 = DYMsg(r21, @selector(count));
    if (r36 < 2) goto label_0x36b8a8;
    goto label_0x36ba7c;

label_0x36b8a8: ;
    if (!0) goto label_0x36b9c8;
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r40 = DYMsg(r39, @selector(CGColor));
    r41 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r42 = DYMsg(r41, @selector(CGColor));
    r43 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r44 = DYMsg(r43, @selector(CGColor));
    r45 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 5);
    goto label_0x36ba70;

label_0x36b9c8: ;
    r48 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r49 = DYMsg(r48, @selector(CGColor));
    r50 = DYMsg(r47[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r51 = DYMsg(r50, @selector(CGColor));
    r52 = DYMsg(r47[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r53 = DYMsg(r52, @selector(CGColor));
    r54 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 3);
    r55 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r56 = DYMsg(r55, @selector(setNumberOfLines:), 0);
    r57 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r58 = hook_or_fn_0x36ccfc(r57, r57, 3);
    r59 = DYMsg(r55, @selector(setAttributedText:), r58);
    r60 = DYMsg(r55, @selector(sizeThatFits:), r58);
    r61 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r62 = DYMsg(r61, @selector(setOpaque:), 0);
    r63 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r64 = DYMsg(r63, @selector(scale));
    r65 = DYMsg(r61, @selector(setScale:), 0);
    r66 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r61, 3);
    r67 = DYMsg(r66, @selector(imageWithActions:), &local_0xd0);
    if (!r67) goto label_0x36bbd4;
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithPatternImage:), r67);
    goto label_0x36bbe0;

label_0x36bbd4: ;
    r69 = DYMsg(v0, @selector(labelColor));
    r70 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r71 = DYMsg(r70, @selector(setNumberOfLines:), 0);
    r72 = hook_or_fn_0x36ccfc(r71, r69);
    r73 = DYMsg(r70, @selector(setAttributedText:), r72);
    r74 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"neon_pulse");
    if ((r74 & 1)) goto label_0x36bc54;
    r75 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"rainbow_glow");
    if (!r75) goto label_0x36bd08;

label_0x36bc54: ;
    r76 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r77 = DYMsg(((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain")), @selector(isEqualToString:), @"neon_pulse");
    r78 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 0.84);
    r79 = DYMsg(r76, @selector(setFromValue:), r78);
    r80 = DYMsg(r76, @selector(setToValue:), @(1.0));
    r81 = DYMsg(r76, @selector(setDuration:), @(1.0));
    r82 = DYMsg(r76, @selector(setRepeatCount:), @(1.0));
    r83 = DYMsg(r76, @selector(setAutoreverses:), 1);
    r84 = DYMsg(r70, @selector(layer));
    r85 = DYMsg(r84, @selector(addAnimation:forKey:), r76, @"di_neon_pulse");

label_0x36bd08: ;
    if (!v29[0x10]) goto label_0x36bdb4;
    r86 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, (d9 + 6)));
    if (0) goto label_0x36bd60;
    r87 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r88 = DYMsg(r86, @selector(setBackgroundColor:), r87);
    if (0) goto label_0x36bd74;

label_0x36bd74: ;
    r89 = DYMsg(r86, @selector(layer));
    r90 = DYMsg(r89, @selector(setCornerRadius:), 7);
    r91 = DYMsg(r70, @selector(setFrame:), CGRectMake(6, 3, d2, d3));
    r92 = DYMsg(r86, @selector(addSubview:), r70);
    goto label_0x36bdc8;
    r93 = DYMsg(r70, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if (stack_chk_guard != v8) goto label_0x36bf40;
    return r70;
    r94 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r95 = DYMsg(r94, @selector(setNumberOfLines:), 0);
    r96 = hook_or_fn_0x36ccfc(r95, v30, ((0 == 0) ? DYVal(v24 ) : DYVal(0)));
    r97 = DYMsg(r94, @selector(setAttributedText:), r96);
    r98 = DYMsg(r94, @selector(sizeThatFits:), r96);
    if (!((cond != 0) ? DYVal(arg2 ) : DYVal(@"plain"))) goto label_0x36bf20;
    r99 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, ((0.0 + 4) + 6)));
    if (r70) goto label_0x36bed4;
    r100 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r96, v3, v4, v5);
    r101 = DYMsg(r99, @selector(setBackgroundColor:), r100);
    if (r70) goto label_0x36bee4;

label_0x36bee4: ;
    r102 = DYMsg(r99, @selector(layer));
    r103 = DYMsg(r102, @selector(setCornerRadius:), 7);
    r104 = DYMsg(r94, @selector(setFrame:), CGRectMake(6, 3, d2, d3));
    r105 = DYMsg(r99, @selector(addSubview:), r94);
    goto label_0x36bf30;
    r106 = DYMsg(r94, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    goto label_0x36bde0;

label_0x36bf38: ;
    goto label_0x36b670;

label_0x36bf40: ;

label_0x36b66c: ;
label_0x36b670: ;
label_0x36b678: ;
label_0x36b774: ;
label_0x36b7b0: ;
label_0x36b800: ;
label_0x36b824: ;
label_0x36b86c: ;
label_0x36b88c: ;
label_0x36ba70: ;
label_0x36ba7c: ;
label_0x36bbe0: ;
label_0x36bd60: ;
label_0x36bdb4: ;
label_0x36bdc8: ;
label_0x36bde0: ;
label_0x36be30: ;
label_0x36bed4: ;
label_0x36bf20: ;
label_0x36bf30: ;
    return (DYVal)DYVal();
}

// [0x36bf44..0x36c024] // Refs: NSCharacterSet, NSString, NSURL
DYVal hook_or_fn_0x36bf44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36bfd0;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x36bfd0;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"/");
    if (!r4) goto label_0x36bfa8;
    r5 = hook_or_fn_0x364958(r4, r1, @"/", arg3);
    r6 = DYMsg(r5, @selector(stringByAppendingString:), arg0);
    r7 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r6);
    if (!r7) goto label_0x36bfd8;
    goto label_0x36c010;

label_0x36bfd0: ;
    goto label_0x36c014;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(URLFragmentAllowedCharacterSet));
    r9 = DYMsg(r6, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r8);
    r10 = DYMsg(r9, @selector(length));
    return ((r10 == 0) ? DYVal(r6 ) : DYVal(r9));

label_0x36bfa8: ;
label_0x36bfd8: ;
label_0x36c010: ;
label_0x36c014: ;
    return (DYVal)DYVal();
}

// [0x36c024..0x36c070]
DYVal hook_or_fn_0x36c024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88eed0 != -1) goto label_0x36c058;

label_0x36c040: ;
    return g_data_0x88eec8;

label_0x36c058: ;
    r1 = DYCallSDK(dispatch_once, 0x88eed0, __global_block_0x36cbd0);
    goto label_0x36c040;
    return (DYVal)DYVal();
}

// [0x36c070..0x36c344] // Refs: UIColor
DYVal hook_or_fn_0x36c070(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x0, local_0x108, local_0x40, local_0x88;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x36c318;
    if (!*(arg0 + 0x28)) goto label_0x36c318;
    if (!*(arg0 + 0x30)) goto label_0x36c318;
    r1 = DYMsg(*(arg0 + 0x30), @selector(superview));
    if (!arg1) goto label_0x36c318;
    if (r1 != *(arg0 + 0x28)) goto label_0x36c318;
    r2 = DYMsg(*(arg0 + 0x30), @selector(setImage:), arg1);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(*(arg0 + 0x30), @selector(setBackgroundColor:), r3);
    r5 = DYMsg(arg1, @selector(size));
    r6 = DYMsg(arg1, @selector(size));
    if (d8 <= 1) goto label_0x36c318;
    r7 = DYMsg(*(arg0 + 0x30), @selector(frame));
    r8 = DYCallSDK(CGRectGetHeight, r7, arg1, r3, arg3);
    if (((d9 / d8) * arg0[0x38]) <= 1) goto label_0x36c318;
    r9 = DYMsg(*(arg0 + 0x30), @selector(frame));
    r10 = DYCallSDK(CGRectGetMaxY, r9, arg1, r3, arg3);
    r11 = DYMsg(*(arg0 + 0x30), @selector(frame));
    r12 = DYMsg(*(arg0 + 0x30), @selector(setFrame:), CGRectMake(d0, ((d9 / d8) * arg0[0x38]), 48, d3));
    r13 = DYMsg(*(arg0 + 0x28), @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (!r14) goto label_0x36c1f4;

label_0x36c1a0: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4048000000000000)))) goto label_0x36c1b0;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x36c1b0: ;
    if (v8[0] == *(arg0 + 0x30)) goto label_0x36c1dc;
    r16 = DYMsg(v8[0], @selector(frame));
    r17 = DYCallSDK(CGRectGetMinY, r16);
    if (d0 < d8) goto label_0x36c1dc;
    r18 = DYMsg(v8[0], @selector(frame));
    r19 = DYMsg(v8[0], @selector(setFrame:), CGRectMake(d0, (d12 + d1), d2, d3));
    if ((0 + 1) < r14) goto label_0x36c1a4;
    r20 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x108, 16);
    if (r20) goto label_0x36c1a0;
    r21 = DYMsg(*(arg0 + 0x28), @selector(frame));
    r22 = DYCallSDK(CGRectGetMaxY, r21, &local_0x40, &local_0x108);
    r23 = DYMsg(*(arg0 + 0x28), @selector(frame));
    r24 = DYMsg(*(arg0 + 0x28), @selector(setFrame:), CGRectMake(d0, (d12 + d1), d2, (d12 + d3)));
    r25 = DYMsg(*(arg0 + 0x20), @selector(contentBox));
    r26 = DYMsg(r25, @selector(subviews));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r27) goto label_0x36c29c;

label_0x36c24c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x36c25c;
    r28 = DYCallSDK(objc_enumerationMutation, r26);
    if ((*DYVal(v8))[0] == *(arg0 + 0x28)) goto label_0x36c284;
    r29 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r30 = DYCallSDK(CGRectGetMinY, r29);
    if (d0 < d8) goto label_0x36c284;
    r31 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r32 = DYMsg((*DYVal(v8))[0], @selector(setFrame:), CGRectMake(d0, (d12 + d1), d2, d3));
    if ((0 + 1) < r27) goto label_0x36c250;
    r33 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r33) goto label_0x36c24c;
    r34 = DYMsg(*(arg0 + 0x20), @selector(contentBox));
    r35 = DYMsg(r34, @selector(frame));
    r36 = DYMsg(*(arg0 + 0x20), @selector(contentBox));
    r37 = DYMsg(r36, @selector(setFrame:), CGRectMake(d0, (d12 + d1), d2, d3));
    r38 = DYMsg(*(arg0 + 0x20), @selector(scrollView));
    r39 = DYMsg(r38, @selector(contentSize));
    r40 = DYMsg(*(arg0 + 0x20), @selector(scrollView));
    r41 = DYMsg(r40, @selector(setContentSize:), &local_0x0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x36c340;
    return arg1;

label_0x36c340: ;

label_0x36c1a4: ;
label_0x36c1dc: ;
label_0x36c1f4: ;
label_0x36c250: ;
label_0x36c25c: ;
label_0x36c284: ;
label_0x36c29c: ;
label_0x36c318: ;
    return (DYVal)DYVal();
}

// [0x36c344..0x36c3f0] // Refs: NSData
DYVal hook_or_fn_0x36c344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), arg0[0x20]);
    r2 = hook_or_fn_0x36c650(r1, arg1, arg0[0x20], arg3);
    if (!r2) goto label_0x36c3a4;
    r3 = hook_or_fn_0x36c024(r2, arg1, arg0[0x20], arg3);
    r4 = DYMsg(r3, @selector(setObject:forKey:), r2, arg0[0x28]);

label_0x36c3a4: ;
    if (!arg0[0x30]) goto label_0x36c3e0;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return r1;

label_0x36c3e0: ;
    return (DYVal)DYVal();
}

// [0x36c3f0..0x36c43c]
DYVal hook_or_fn_0x36c3f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88eeb0 != -1) goto label_0x36c424;

label_0x36c40c: ;
    return g_data_0x88eea8;

label_0x36c424: ;
    r1 = DYCallSDK(dispatch_once, 0x88eeb0, __global_block_0x36ca68);
    goto label_0x36c40c;
    return (DYVal)DYVal();
}

// [0x36c43c..0x36c570] // Refs: NSData, NSFileManager, NSHTTPURLResponse
DYVal hook_or_fn_0x36c43c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal w8;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36c478;
    r3 = DYMsg(arg2, @selector(statusCode));
    goto label_0x36c47c;

label_0x36c478: ;

label_0x36c47c: ;
    if (!arg1) goto label_0x36c51c;
    if (arg3) goto label_0x36c51c;
    if (!w8) goto label_0x36c51c;
    r4 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r5 = DYMsg(arg0[0x20], @selector(length));
    if (!r5) goto label_0x36c500;
    r6 = DYMsg(r4, @selector(removeItemAtPath:error:), arg0[0x20], 0);
    r7 = DYMsg(arg1, @selector(path));
    r8 = DYMsg(r4, @selector(moveItemAtPath:toPath:error:), r7, arg0[0x20], 0);
    if (!r8) goto label_0x36c500;
    r9 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), arg0[0x20]);
    if (r9) goto label_0x36c518;

label_0x36c500: ;
    r10 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:), arg1);

label_0x36c51c: ;
    r11 = DYCallSDK(dispatch_async, g_data_0x88eee0, &local_0x0);
    return arg1;

label_0x36c518: ;
    return (DYVal)DYVal();
}

// [0x36c570..0x36c650]
DYVal hook_or_fn_0x36c570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x36c650(arg0[0x20], v30, arg2, arg3);
    if (!r1) goto label_0x36c5b8;
    r2 = hook_or_fn_0x36c024(r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(setObject:forKey:), r1, arg0[0x28]);

label_0x36c5b8: ;
    r4 = DYCallSDK(objc_sync_enter, g_data_0x88eed8);
    r5 = DYMsg(g_data_0x88eed8, @selector(objectForKeyedSubscript:), arg0[0x28]);
    r6 = DYMsg(r5, @selector(copy));
    r7 = DYMsg(g_data_0x88eed8, @selector(removeObjectForKey:), arg0[0x28]);
    r8 = DYCallSDK(objc_sync_exit, g_data_0x88eed8, arg0[0x28]);
    r9 = DYMsg(r6, @selector(count));
    if (!r9) goto label_0x36c634;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg0[0x28]);
    return r1;
    r11 = DYCallSDK(objc_sync_exit, g_data_0x88eed8, &local_0x0, arg0[0x28]);
    r12 = __Unwind_Resume(r1, &local_0x0, arg0[0x28]);

label_0x36c634: ;
    return (DYVal)DYVal();
}

// [0x36c650..0x36c9f4] // Refs: NSDictionary, NSMutableArray, UIImage
DYVal hook_or_fn_0x36c650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x40, local_0x60, local_0x80;
    DYVal stack_chk_guard, v0, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x36c6c4;
    r2 = DYCallSDK(CGImageSourceCreateWithData, arg0, 0, arg2, arg3);
    if (!r2) goto label_0x36c6cc;
    r3 = DYCallSDK(CGImageSourceGetCount, r2, 0, arg2, arg3);
    if (r3 < 2) goto label_0x36c6e8;
    if (r3 < 61) goto label_0x36c76c;
    goto label_0x36c770;

label_0x36c6c4: ;
    goto label_0x36c9bc;

label_0x36c6cc: ;
    r4 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg0);
    goto label_0x36c9bc;

label_0x36c6e8: ;
    if (r3 != 1) goto label_0x36c974;
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x20, 4);
    r6 = DYCallSDK(CGImageSourceCreateThumbnailAtIndex, r4, 0, r5, &local_0x20);
    if (!r6) goto label_0x36c9e8;
    r7 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:), r6);
    r8 = DYCallSDK(CGImageRelease, r6, 0, r6, &local_0x20);
    goto label_0x36c988;

label_0x36c76c: ;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x60, 4);
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), ((r7 < 62) ? DYVal(r7 ) : DYVal(62)));

label_0x36c81c: ;
    if (0 >= r7) goto label_0x36c920;
    r11 = DYCallSDK(CGImageSourceCreateThumbnailAtIndex, r4, 0, r9);
    if (r11) goto label_0x36c844;
    r12 = DYCallSDK(CGImageSourceCreateImageAtIndex, r4, 0, 0);
    if (!r12) goto label_0x36c918;

label_0x36c844: ;
    r13 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:), v0);
    r14 = DYMsg(r10, @selector(addObject:), r13);
    r15 = DYCallSDK(CGImageRelease, v0, r13);
    r16 = DYCallSDK(CGImageSourceCopyPropertiesAtIndex, r4, 0, 0);
    if (!r16) goto label_0x36c908;
    r17 = DYCallSDK(CFDictionaryGetValue, r16, DYVal(kCGImagePropertyGIFDictionary), 0);
    if (!r17) goto label_0x36c900;
    r18 = DYCallSDK(CFDictionaryGetValue, r17, DYVal(kCGImagePropertyGIFUnclampedDelayTime), 0);
    if (!r18) goto label_0x36c8c0;
    r19 = DYMsg(r18, @selector(doubleValue));
    if (d0 > d12) goto label_0x36c8e0;

label_0x36c8c0: ;
    r20 = DYCallSDK(CFDictionaryGetValue, r17, DYVal(kCGImagePropertyGIFDelayTime));
    if (!r20) goto label_0x36c8f8;
    r21 = DYMsg(r20, @selector(doubleValue));
    if (d0 <= d12) goto label_0x36c8f8;
    r22 = DYMsg(r20, @selector(doubleValue));
    goto label_0x36c8fc;

label_0x36c8f8: ;

label_0x36c900: ;
    r23 = DYCallSDK(CFRelease, r16);

label_0x36c908: ;

label_0x36c918: ;
    goto label_0x36c81c;
    r24 = DYMsg(r10, @selector(count));
    if (r24 <= 1) goto label_0x36c950;
    r25 = DYMsg(objc_getClass("UIImage"), @selector(animatedImageWithImages:duration:), r10, v3);
    goto label_0x36c96c;
    r26 = DYMsg(r10, @selector(count));
    if (r26 != 1) goto label_0x36c97c;
    r27 = DYMsg(r10, @selector(firstObject));

label_0x36c96c: ;
    goto label_0x36c980;

label_0x36c974: ;
    goto label_0x36c98c;

label_0x36c97c: ;
    r28 = DYCallSDK(CFRelease, r4);
    if (!0) goto label_0x36c9a0;
    goto label_0x36c9b8;

label_0x36c9a0: ;
    r29 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg0);
    if (stack_chk_guard != v8) goto label_0x36c9f0;
    return r29;

label_0x36c9e8: ;
    goto label_0x36c988;

label_0x36c9f0: ;

label_0x36c770: ;
label_0x36c8e0: ;
label_0x36c8fc: ;
label_0x36c920: ;
label_0x36c950: ;
label_0x36c980: ;
label_0x36c988: ;
label_0x36c98c: ;
label_0x36c9b8: ;
label_0x36c9bc: ;
    return (DYVal)DYVal();
}

// [0x36c9f4..0x36ca68]
DYVal hook_or_fn_0x36c9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x36ca50;

label_0x36ca20: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x36ca30;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    return ((*DYVal(v8))[0][0x10])((*DYVal(v8))[0], arg0[0x28]);
    if ((0 + 1) < r1) goto label_0x36ca24;
    r3 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r3) goto label_0x36ca20;
    if (stack_chk_guard != (*DYVal(v8))[0][0x10]) goto label_0x36ca64;
    return arg0[0x20];

label_0x36ca64: ;

label_0x36ca24: ;
label_0x36ca30: ;
label_0x36ca50: ;
    return (DYVal)DYVal();
}

// [0x36ca68..0x36cadc] // GlobalBlock struct @ 0x748690 | Refs: NSURLSession, NSURLSessionConfiguration
DYVal __global_block_invoke_0x36ca68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(defaultSessionConfiguration));
    r2 = DYMsg(r1, @selector(setTimeoutIntervalForRequest:), arg2);
    r3 = DYMsg(r1, @selector(setTimeoutIntervalForResource:), arg2);
    r4 = DYMsg(r1, @selector(setWaitsForConnectivity:), 1);
    r5 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:), r1);
    g_data_0x88eea8 = r5;
    return r1;
}

// [0x36cadc..0x36cae0]
DYVal hook_or_fn_0x36cadc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x36cae0..0x36cb90] // GlobalBlock struct @ 0x748710 | Refs: NSFileManager
DYVal __global_block_invoke_0x36cae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = DYMsg(r1, @selector(firstObject));
    if (!r2) goto label_0x36cb24;
    goto label_0x36cb34;

label_0x36cb24: ;
    r3 = DYCallSDK(NSTemporaryDirectory);
    r4 = DYMsg(r3, @selector(stringByAppendingPathComponent:), @"dyins_log_media");
    g_data_0x88eef0 = r4;
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r5, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), g_data_0x88eef0, 1, 0, 0);
    return r3;

label_0x36cb34: ;
    return (DYVal)DYVal();
}

// [0x36cb90..0x36cbd0] // GlobalBlock struct @ 0x7486f0 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x36cb90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88eed8 = r1;
    r2 = DYCallSDK(dispatch_queue_create, "com.dyins.logmedia.decode", dispatch_queue_attr_concurrent, arg2, arg3);
    g_data_0x88eee0 = r2;
    return g_data_0x88eee0;
}

// [0x36cbd0..0x36cc0c] // GlobalBlock struct @ 0x7486d0 | Refs: NSCache
DYVal __global_block_invoke_0x36cbd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88eec8 = r1;
    return DYMsg(g_data_0x88eec8, @selector(setCountLimit:), 40);
}

// [0x36cc0c..0x36ccfc] // Refs: NSCharacterSet, NSScanner, NSString, UIColor
DYVal hook_or_fn_0x36cc0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0xc;
    DYVal v4, v5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36ccdc;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), @"#", @"");
    r6 = DYMsg(r5, @selector(length));
    if (r6 != 6) goto label_0x36cce4;
    r7 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r5);
    r8 = DYMsg(r7, @selector(scanHexInt:), &local_0xc);
    if (!r8) goto label_0x36cce4;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, @"", v4, v5);
    goto label_0x36cce8;

label_0x36ccdc: ;
    goto label_0x36ccec;

label_0x36cce4: ;
    return 0;

label_0x36cce8: ;
label_0x36ccec: ;
    return (DYVal)DYVal();
}

// [0x36ccfc..0x36ce30] // Refs: NSMutableAttributedString, NSMutableParagraphStyle, UIColor, UIFont
DYVal hook_or_fn_0x36ccfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v4, v5, v7;
    r1 = DYMsg(objc_getClass("NSMutableAttributedString"), @selector(new));
    r2 = DYMsg(arg1, @selector(pointSize));
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg2, arg3);
    if (!v7) goto label_0x36cd80;
    goto label_0x36cdb0;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);

label_0x36cdb0: ;
    r5 = hook_or_fn_0x36ce94(r1, ((arg0 == 0) ? DYVal(@"" ) : DYVal(arg0)), arg1, r3);
    r6 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r7 = DYMsg(r6, @selector(setLineSpacing:), arg1);
    r8 = DYMsg(r1, @selector(length));
    r9 = DYMsg(r1, @selector(addAttribute:value:range:), DYVal(NSParagraphStyleAttributeName), r6, 0);
    return r1;

label_0x36cd80: ;
    return (DYVal)DYVal();
}

// [0x36ce30..0x36ce94]
DYVal hook_or_fn_0x36ce30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(CGColorSpaceCreateDeviceRGB, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGGradientCreateWithColors, r1, arg0[0x20], 0, arg3);
    r3 = DYMsg(arg1, @selector(CGContext));
    r4 = DYCallSDK(CGContextDrawLinearGradient, r3, r2, 3, arg3);
    r5 = DYCallSDK(CGGradientRelease, r2, r2, 3, arg3);
    return DYCallSDK(CGColorSpaceRelease, r1, r2, 3, arg3);
}

#pragma mark - @implementation DIUpdateLogViewController

@implementation DIUpdateLogViewController

// [0x367fa4..0x3682f8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58;
    DYVal local_0x0, local_0x28;
    DYVal v3, v4, v5;
    double d1 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIUpdateLogViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), 1);
    r3 = DYMsg(self, @selector(setPageVisible:), 1);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.956863, d1, 0.964706, 1));
    self->_scrollView = r9;
    r10 = DYMsg(self->_scrollView, @selector(setAutoresizingMask:), 18);
    r11 = DYMsg(self->_scrollView, @selector(setAlwaysBounceVertical:), 1);
    r12 = DYMsg(self->_scrollView, @selector(setContentInsetAdjustmentBehavior:), 2);
    r13 = DYMsg(objc_getClass("UIRefreshControl"), @selector(new));
    self->_pullRefresh = r13;
    r14 = DYMsg(self->_pullRefresh, @selector(addTarget:action:forControlEvents:), self, @selector(fetchLatest), 0x1000);
    r15 = DYMsg(self->_scrollView, @selector(setRefreshControl:), self->_pullRefresh);
    r16 = DYMsg(self, @selector(view));
    r17 = DYMsg(r16, @selector(addSubview:), self->_scrollView);
    r18 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_contentBox = r18;
    r19 = DYMsg(self->_scrollView, @selector(addSubview:), self->_contentBox);
    r20 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_topBar = r20;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r22 = DYMsg(self->_topBar, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(self->_topBar, @selector(setClipsToBounds:), 0);
    r24 = DYMsg(self, @selector(view));
    r25 = DYMsg(r24, @selector(addSubview:), self->_topBar);
    r26 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    self->_topBarMist = r26;
    r27 = DYMsg(self->_topBarMist, @selector(setUserInteractionEnabled:), 0);
    r28 = DYMsg(self->_topBarMist, @selector(setLightBackdrop:), 1);
    r29 = DYMsg(self->_topBarMist, @selector(setIntensity:), 1);
    r30 = DYMsg(self->_topBarMist, @selector(refreshAppearance));
    r31 = DYMsg(self->_topBar, @selector(addSubview:), self->_topBarMist);
    r32 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_backBtn = r32;
    r33 = hook_or_fn_0x41bf20(@"arrow_back", @selector(viewDidLoad), 1, @selector(fetchLatest));
    r34 = DYMsg(r33, @selector(imageWithRenderingMode:), 2);
    r35 = DYMsg(self->_backBtn, @selector(setImage:forState:), r34, 0);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r37 = DYMsg(self->_backBtn, @selector(setTintColor:), r36);
    r38 = DYMsg(self->_backBtn, @selector(setAccessibilityLabel:), @"返回");
    r39 = DYMsg(self->_backBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleBack), 64);
    r40 = DYMsg(self->_topBar, @selector(addSubview:), self->_backBtn);
    r41 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_titleLbl = r41;
    r42 = DYMsg(self->_titleLbl, @selector(setText:), @"更新日志");
    r43 = DYMsg(self->_titleLbl, @selector(setTextAlignment:), 1);
    r44 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleBack));
    r45 = DYMsg(self->_titleLbl, @selector(setFont:), r44);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r47 = DYMsg(self->_titleLbl, @selector(setTextColor:), r46);
    r48 = DYMsg(self->_topBar, @selector(addSubview:), self->_titleLbl);
    r49 = DYMsg(DYMsg(objc_getClass("DIAudioSpectrumButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 36, 34));
    self->_bgmSpectrumBtn = r49;
    r50 = DYMsg(self->_bgmSpectrumBtn, @selector(setHidden:), 1);
    r51 = DYMsg(self->_bgmSpectrumBtn, @selector(setAccessibilityLabel:), @"背景音频开关");
    r52 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"背景音频开关", @selector(handleBack), 64, v5);
    r53 = DYMsg(self->_bgmSpectrumBtn, @selector(setBarColor:), r52);
    r54 = DYMsg(self->_bgmSpectrumBtn, @selector(addTarget:action:forControlEvents:), self, @selector(toggleBgm), 64);
    r55 = DYMsg(self->_topBar, @selector(addSubview:), self->_bgmSpectrumBtn);
    r56 = DYMsg(self, @selector(setPageVisible:), 1);
    r57 = DYMsg(self, @selector(primeInstantBgmFromCache));
    *&local_0x28 = /* weak */ self;
    r58 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1, @selector(toggleBgm));
    return;
}

// [0x3682f8..0x368638]
- (id)extractFirstAudioURLFromMeta:(id)extractFirstAudioURLFromMeta {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    if (!extractFirstAudioURLFromMeta) goto label_0x36836c;
    r1 = DYMsg(extractFirstAudioURLFromMeta, @selector(objectForKey:), @"changelog_bgm_url");
    if (!r1) goto label_0x36836c;
    r2 = DYMsg(extractFirstAudioURLFromMeta, @selector(objectForKeyedSubscript:), @"changelog_bgm_url");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"changelog_bgm_url");
    if (!(r4 & 1)) goto label_0x3685e4;
    r5 = DYMsg(extractFirstAudioURLFromMeta, @selector(objectForKeyedSubscript:), @"changelog_bgm_url");
    goto label_0x3685ec;
    r6 = DYMsg(extractFirstAudioURLFromMeta, @selector(objectForKeyedSubscript:), @"changelogs");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"changelogs");
    if (!(r8 & 1)) goto label_0x3683ac;
    r9 = DYMsg(extractFirstAudioURLFromMeta, @selector(objectForKeyedSubscript:), @"changelogs");
    goto label_0x3683b0;

label_0x3683b0: ;
    r10 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r10) goto label_0x3685dc;

label_0x3683e8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3683fc;
    r11 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x3683fc: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x36858c;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"bg_music_url");
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"bg_music_url");
    if (!(r16 & 1)) goto label_0x36844c;
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"bg_music_url");

label_0x36844c: ;
    r18 = DYMsg(v8, @selector(length));
    if (r18) goto label_0x368608;
    r19 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"blocks");
    r20 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, @"blocks");
    if (!(r21 & 1)) goto label_0x36849c;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"blocks");
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (!r23) goto label_0x3685a8;

label_0x3684b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3684c8;
    r24 = DYCallSDK(objc_enumerationMutation, r22);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r25);
    if (!(r26 & 1)) goto label_0x36856c;
    r27 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"type");
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"type");
    if (!(r29 & 1)) goto label_0x368568;
    r30 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"type");
    r31 = DYMsg(r30, @selector(isEqualToString:), @"audio");
    if (!r31) goto label_0x36856c;
    r32 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"url");
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, @"url");
    if (!(r34 & 1)) goto label_0x36855c;
    r35 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"url");
    r36 = DYMsg(r35, @selector(length));
    if (r36) goto label_0x368594;
    if ((0 + 1) < r23) goto label_0x3684bc;
    r37 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc0, 16);
    if (r37) goto label_0x3684b8;
    goto label_0x36859c;

label_0x36858c: ;
    goto label_0x3685c4;

label_0x368594: ;

label_0x36859c: ;
    goto label_0x3685ac;

label_0x3685a8: ;
    if (!1) goto label_0x368610;
    if ((0 + 1) < r10) goto label_0x3683f0;
    r38 = DYMsg((*DYVal(v8))[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r38) goto label_0x3683e8;

label_0x3685dc: ;
    goto label_0x368610;

label_0x3685e4: ;
    r39 = DYMsg(@"", @selector(length));
    goto label_0x36861c;

label_0x368608: ;
    if (stack_chk_guard != v8) goto label_0x368634;
    return ((r39 == 0) ? DYVal(0 ) : DYVal(@""));

label_0x368634: ;

label_0x36836c: ;
label_0x3683ac: ;
label_0x3683f0: ;
label_0x36849c: ;
label_0x3684bc: ;
label_0x3684c8: ;
label_0x36855c: ;
label_0x368568: ;
label_0x36856c: ;
label_0x3685ac: ;
label_0x3685c4: ;
label_0x3685ec: ;
label_0x368610: ;
label_0x36861c: ;
    return (id)DYVal();
}

// [0x368638..0x368714] // Keys: DYInsInternal_LastMetaJSON
- (void)primeInstantBgmFromCache {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsInternal_LastMetaJSON");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x368708;
    r4 = DYMsg(r2, @selector(dataUsingEncoding:), 4);
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r4, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x368704;
    r8 = DYMsg(self, @selector(extractFirstAudioURLFromMeta:), r5);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x368700;
    r10 = DYMsg(self, @selector(setPendingBgmURL:), r8);
    r11 = DYMsg(self, @selector(setPendingBgmAuto:), 1);
    r12 = DYMsg(self, @selector(bgmSpectrumBtn));
    r13 = DYMsg(r12, @selector(setHidden:), 0);
    r14 = DYMsg(self, @selector(startBgmIfNeeded:), r8);

label_0x368708: ;
    return;

label_0x368700: ;
label_0x368704: ;
    return;
}

// [0x368714..0x368830]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIUpdateLogViewController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(setPageVisible:), 1);
    r3 = DYMsg(self, @selector(navigationController));
    if (!r3) goto label_0x36879c;
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(isNavigationBarHidden));
    r6 = DYMsg(self, @selector(setPrevNavHidden:), r5);
    r7 = DYMsg(self, @selector(navigationController));
    r8 = DYMsg(r7, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);

label_0x36879c: ;
    r9 = DYMsg(self, @selector(pendingBgmURL));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x3687ec;
    r11 = DYMsg(self, @selector(pendingBgmAuto));
    if (!r11) goto label_0x3687ec;
    r12 = DYMsg(self, @selector(bgmAudioPlayer));
    if (r12) goto label_0x3687e8;
    r13 = DYMsg(self, @selector(bgmFallbackPlayer));
    if (!r13) goto label_0x3687f8;

label_0x3687e8: ;

label_0x3687f0: ;
    return;

label_0x3687f8: ;
    r14 = DYMsg(self, @selector(bgmDownloadTask));
    if (r14) goto label_0x3687f0;
    r15 = DYMsg(self, @selector(pendingBgmURL));
    r16 = DYMsg(self, @selector(startBgmIfNeeded:), r15);
    goto label_0x3687ec;

label_0x3687ec: ;
    return;
}

// [0x368830..0x3688f0]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIUpdateLogViewController")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(setPageVisible:), 1);
    r3 = DYMsg(self, @selector(pendingBgmURL));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3688ac;
    r5 = DYMsg(self, @selector(pendingBgmAuto));
    if (!r5) goto label_0x3688ac;
    r6 = DYMsg(self, @selector(bgmAudioPlayer));
    if (r6) goto label_0x3688a8;
    r7 = DYMsg(self, @selector(bgmFallbackPlayer));
    if (!r7) goto label_0x3688b8;

label_0x3688a8: ;

label_0x3688b0: ;
    return;

label_0x3688b8: ;
    r8 = DYMsg(self, @selector(bgmDownloadTask));
    if (r8) goto label_0x3688b0;
    r9 = DYMsg(self, @selector(pendingBgmURL));
    r10 = DYMsg(self, @selector(startBgmIfNeeded:), r9);
    goto label_0x3688ac;

label_0x3688ac: ;
    return;
}

// [0x3688f0..0x368964]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIUpdateLogViewController")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(navigationController));
    if (!r2) goto label_0x36895c;
    r3 = DYMsg(self, @selector(navigationController));
    r4 = DYMsg(self, @selector(prevNavHidden));
    r5 = DYMsg(r3, @selector(setNavigationBarHidden:animated:), r4, viewWillDisappear);

label_0x36895c: ;
    return;
}

// [0x368964..0x368a38]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIUpdateLogViewController")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(isMovingFromParentViewController));
    if ((r2 & 1)) goto label_0x368a20;
    r3 = DYMsg(self, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x368a20;
    r4 = DYMsg(self, @selector(navigationController));
    if (!r4) goto label_0x368a20;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(viewControllers));
    r7 = DYMsg(r6, @selector(containsObject:), self);
    if (!r7) goto label_0x368a14;
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(window));
    if (!r9) goto label_0x368a20;
    goto label_0x368a30;
    r10 = DYMsg(self, @selector(setPageVisible:), 0);
    r11 = DYMsg(self, @selector(stopBgm));

label_0x368a30: ;
    return;

label_0x368a14: ;
label_0x368a20: ;
    return;
}

// [0x368a38..0x368c9c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v2;
    double d0 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIUpdateLogViewController")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(lastLayoutWidth));
    if (d0 <= 0.5) goto label_0x368ab8;
    r8 = DYMsg(self, @selector(lastLayoutTopSafe));
    if (d0 > 0.5) goto label_0x368c94;
    r9 = DYMsg(self, @selector(setLastLayoutWidth:), v2);
    r10 = DYMsg(self, @selector(setLastLayoutTopSafe:), v2);
    r11 = DYMsg(self, @selector(topBar));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r13 = DYMsg(self, @selector(topBarMist));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r15 = DYMsg(self, @selector(topBar));
    r16 = DYMsg(self, @selector(topBarMist));
    r17 = DYMsg(r15, @selector(sendSubviewToBack:), r16);
    r18 = DYMsg(self, @selector(backBtn));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(8, 0.0, 44, 38));
    r20 = DYMsg(self, @selector(bgmSpectrumBtn));
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(-48, 0.0, 36, 38));
    r22 = DYMsg(self, @selector(titleLbl));
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(56, 0.0, 36, 38));
    r24 = DYMsg(self, @selector(scrollView));
    r25 = DYMsg(r24, @selector(contentInset));
    if (0.0 != 0.0) goto label_0x368c10;
    if (38 != 0.0) goto label_0x368c10;
    if ((d10 + 50) != 28) goto label_0x368c14;
    goto label_0x368c94;

label_0x368c14: ;
    r26 = DYMsg(self, @selector(scrollView));
    r27 = DYMsg(r26, @selector(setContentInset:), v2);
    r28 = DYMsg(self, @selector(scrollView));
    r29 = DYMsg(r28, @selector(setScrollIndicatorInsets:), v2);
    r30 = DYMsg(self, @selector(didAlignInitialOffset));
    if ((r30 & 1)) goto label_0x368c94;
    r31 = DYMsg(self, @selector(setDidAlignInitialOffset:), 1);
    r32 = DYMsg(self, @selector(scrollView));
    r33 = DYMsg(r32, @selector(setContentOffset:), 1);

label_0x368c94: ;
    return;

label_0x368ab8: ;
label_0x368c10: ;
    return;
}

// [0x368c9c..0x368d44]
- (void)handleBack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(setPageVisible:), 0);
    r2 = DYMsg(self, @selector(stopBgm));
    r3 = DYMsg(self, @selector(navigationController));
    if (!r3) goto label_0x368d38;
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(viewControllers));
    r6 = DYMsg(r5, @selector(count));
    if (r6 < 2) goto label_0x368d38;
    r7 = DYMsg(self, @selector(navigationController));
    r8 = DYMsg(r7, @selector(popViewControllerAnimated:), 1);
    return;
    DYMsg(r7, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;

label_0x368d38: ;
    return;
}

// [0x368d44..0x368de8]
- (void)stopBgm {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(bgmDownloadTask));
    r2 = DYMsg(r1, @selector(cancel));
    r3 = DYMsg(self, @selector(setBgmDownloadTask:), 0);
    r4 = DYMsg(self, @selector(bgmAudioPlayer));
    r5 = DYMsg(self, @selector(setBgmAudioPlayer:), 0);
    r6 = DYMsg(self, @selector(bgmFallbackPlayer));
    r7 = DYMsg(self, @selector(setBgmFallbackPlayer:), 0);
    r8 = DYMsg(self, @selector(setBgmPlaying:), 0);
    r9 = DYMsg(self, @selector(setCurrentBgmURL:), 0);
    if (!r4) goto label_0x368dc0;
    r10 = DYMsg(r4, @selector(stop));

label_0x368dc0: ;
    if (!r6) goto label_0x368dd4;
    r11 = DYMsg(r6, @selector(pause));
    r12 = DYMsg(r6, @selector(replaceCurrentItemWithPlayerItem:), 0);
    r13 = DYMsg(self, @selector(updateBgmButtonUI));
    return;

label_0x368dd4: ;
    return;
}

// [0x368de8..0x3692e8]
- (void)startBgmIfNeeded:(id)startBgmIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x120, local_0x160, local_0x168, local_0x48, local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x36bf44(startBgmIfNeeded, v30, startBgmIfNeeded);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x369248;
    r3 = DYMsg(self, @selector(currentBgmURL));
    r4 = DYMsg(r3, @selector(isEqualToString:), r1);
    if (!(r4 & 1)) goto label_0x368e70;
    r5 = DYMsg(self, @selector(bgmAudioPlayer));
    if (r5) goto label_0x368e64;
    r6 = DYMsg(self, @selector(bgmFallbackPlayer));
    if (!r6) goto label_0x369264;

label_0x368e64: ;
    goto label_0x369248;

label_0x368e74: ;
    r7 = DYMsg(self, @selector(stopBgm));
    r8 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r1);
    if (!r8) goto label_0x369240;
    r9 = DYMsg(self, @selector(setCurrentBgmURL:), r1);
    r10 = DYMsg(self, @selector(bgmSpectrumBtn));
    r11 = DYMsg(r10, @selector(setHidden:), 0);
    r12 = DYMsg(r8, @selector(pathExtension));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x368f14;
    r14 = DYMsg(r8, @selector(pathExtension));
    r15 = DYMsg(r14, @selector(lowercaseString));
    goto label_0x368f18;

label_0x368f14: ;
    r16 = DYMsg(r1, @selector(hash));
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"di_bgm_%lu");
    if (g_data_0x88eea0 != -1) goto label_0x369284;

label_0x368f5c: ;
    *&local_0x160 = /* weak */ self;
    r18 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x168, 6);
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf8), 16);
    if (!r20) goto label_0x3690e4;

label_0x36904c: ;

label_0x369050: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x369060;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x369060: ;
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@.%@");
    r23 = DYMsg(g_data_0x88ee98, @selector(stringByAppendingPathComponent:), r22);
    r24 = DYMsg(r18, @selector(attributesOfItemAtPath:error:), r23, 0);
    if (!r24) goto label_0x3690c0;
    r25 = DYMsg(r24, @selector(fileSize));
    if (r25 >= 0x401) goto label_0x3691e8;
    if ((0 + 1) < r20) goto label_0x369050;
    r26 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xf8), 16);
    if (r26) goto label_0x36904c;
    g_data_0x748378 = &local_0x48;
    r27 = (g_data_0x748378[0x28][0x10])(g_data_0x748378[0x28], 2, &local_0xe0, (v29 - 0xf8));
    r28 = __Block_object_dispose(&local_0xb0, 8, &local_0xe0, (v29 - 0xf8));
    goto label_0x369204;

label_0x3691e8: ;
    r29 = (DYVal(&local_0x120[0x10]))(&local_0x120, &local_0x120);
    if (stack_chk_guard != &local_0x120) goto label_0x36929c;
    return;

label_0x369264: ;
    r30 = DYMsg((0 + 1), @selector(bgmDownloadTask));
    if (!r30) goto label_0x368e74;
    goto label_0x369248;

label_0x369284: ;
    r31 = DYCallSDK(dispatch_once, 0x88eea0, __global_block_0x36e684);
    goto label_0x368f5c;

label_0x36929c: ;
    r32 = __Block_object_dispose(&local_0xb0, 8);
    goto label_0x3692d0;
    goto label_0x3692cc;
    goto label_0x3692cc;
    goto label_0x3692cc;
    goto label_0x3692cc;
    goto label_0x3692cc;
    goto label_0x3692cc;

label_0x3692cc: ;

label_0x3692d0: ;
    goto label_0x3692e4;
    r33 = __Unwind_Resume(&local_0x160);

label_0x368e70: ;
label_0x368f18: ;
label_0x3690c0: ;
label_0x3690e4: ;
label_0x369204: ;
label_0x369240: ;
label_0x369248: ;
label_0x3692e4: ;
    return;
}

// [0x3692e8..0x36940c]
- (void)toggleBgm {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(bgmAudioPlayer));
    if (!r1) goto label_0x369314;
    goto label_0x36932c;

label_0x369314: ;
    r2 = DYMsg(self, @selector(bgmFallbackPlayer));
    if (!r2) goto label_0x3693b4;

label_0x36932c: ;
    r3 = DYMsg(self, @selector(bgmPlaying));
    r4 = DYMsg(self, @selector(bgmAudioPlayer));
    if (!r3) goto label_0x369370;
    r5 = DYMsg(r4, @selector(pause));
    r6 = DYMsg(self, @selector(bgmFallbackPlayer));
    r7 = DYMsg(r6, @selector(pause));
    goto label_0x369390;

label_0x369370: ;
    r8 = DYMsg(v0, @selector(play));
    r9 = DYMsg(self, @selector(bgmFallbackPlayer));
    r10 = DYMsg(r9, @selector(play));
    r11 = DYMsg(self, @selector(setBgmPlaying:), v2);
    DYMsg(self, @selector(updateBgmButtonUI));
    return;

label_0x3693b4: ;
    r12 = DYMsg(self, @selector(pendingBgmURL));
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x369404;
    r14 = DYMsg(self, @selector(setPendingBgmAuto:), 1);
    r15 = DYMsg(self, @selector(setCurrentBgmURL:), 0);
    r16 = DYMsg(self, @selector(pendingBgmURL));
    r17 = DYMsg(self, @selector(startBgmIfNeeded:), r16);
    return;

label_0x369404: ;
    return;

label_0x369390: ;
    return;
}

// [0x36940c..0x3694a4]
- (void)updateBgmButtonUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(pendingBgmURL));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x36943c;
    goto label_0x369458;

label_0x36943c: ;
    r3 = DYMsg(self, @selector(currentBgmURL));
    r4 = DYMsg(r3, @selector(length));
    r5 = DYMsg(self, @selector(bgmSpectrumBtn));
    r6 = DYMsg(r5, @selector(setHidden:), (r4 == 0));
    r7 = DYMsg(self, @selector(bgmSpectrumBtn));
    r8 = DYMsg(self, @selector(bgmPlaying));
    r9 = DYMsg(r7, @selector(setPlaying:), r8);
    return;

label_0x369458: ;
    return;
}

// [0x3694a4..0x369514]
- (void)fetchLatest {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v29;
    *(v29 - 0x18) = /* weak */ self;
    r1 = hook_or_fn_0x36d538(&local_0x0, (v29 - 0x18));
    return;
    r2 = __Unwind_Resume((v29 - 0x18), (v29 - 0x18));
    return;
}

// [0x369514..0x3695cc] // Keys: DYInsInternal_LastMetaJSON
- (void)renderFromCachedMeta {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsInternal_LastMetaJSON");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x3695a4;
    r4 = DYMsg(r2, @selector(dataUsingEncoding:), 4);
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r4, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x36959c;
    goto label_0x3695a8;

label_0x3695a4: ;
    r8 = DYMsg(self, @selector(renderWithMeta:), ((0 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(0)));
    return;

label_0x36959c: ;
label_0x3695a8: ;
    return;
}

// [0x3695cc..0x3696e8]
- (id)makeCardWithWidth:(double)width dark:(BOOL)dark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v2, v3, v4, v5;
    double d8 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 0.0, (d8 + -32), 40));
    if (!width) goto label_0x369628;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), width, dark, v4, v5);
    goto label_0x369634;

label_0x369628: ;
    r3 = DYMsg(v0, @selector(whiteColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerRadius:), 18);
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r9 = DYMsg(r1, @selector(layer));
    r10 = DYMsg(r9, @selector(setBorderWidth:), 0.5);
    if (!width) goto label_0x3696a0;
    goto label_0x3696ac;

label_0x3696a0: ;

label_0x3696ac: ;
    r11 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderColor:), r12);
    return r1;

label_0x369634: ;
    return (id)DYVal();
}

// [0x3696e8..0x369770]
- (void)handleOpenDownload {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(pendingDownloadURL));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x369768;
    r3 = DYMsg(self, @selector(pendingDownloadURL));
    r4 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r3);
    if (!r4) goto label_0x36975c;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(openURL:options:completionHandler:), r4, NSDictionary0__struct, 0);

label_0x36975c: ;
    return;

label_0x369768: ;
    return;
}

// [0x369770..0x369848]
- (void)handlePlayVideoTap:(id)handlePlayVideoTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    r1 = DYCallSDK(objc_getAssociatedObject, handlePlayVideoTap, "di_vid_url", handlePlayVideoTap);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x36983c;
    r3 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r1);
    if (!r3) goto label_0x36983c;
    r4 = DYMsg(self, @selector(bgmPlaying));
    if (!r4) goto label_0x3697d4;
    r5 = DYMsg(self, @selector(toggleBgm));

label_0x3697d4: ;
    r6 = DYMsg(objc_getClass("AVPlayerViewController"), @selector(new));
    r7 = DYMsg(objc_getClass("AVPlayer"), @selector(playerWithURL:), r3);
    r8 = DYMsg(r6, @selector(setPlayer:), r7);
    r9 = DYMsg(self, @selector(presentViewController:animated:completion:), r6, 1, &local_0x8);
    return;

label_0x36983c: ;
    return;
}

// [0x369848..0x3698d0]
- (void)handlePlayAudioBlockTap:(id)handlePlayAudioBlockTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYCallSDK(objc_getAssociatedObject, handlePlayAudioBlockTap, "di_aud_url", handlePlayAudioBlockTap);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3698c4;
    r3 = DYMsg(self, @selector(currentBgmURL));
    r4 = DYMsg(r3, @selector(isEqualToString:), r1);
    if (!r4) goto label_0x3698a4;
    r5 = DYMsg(self, @selector(toggleBgm));
    goto label_0x3698c4;
    r6 = DYMsg(self, @selector(setPendingBgmURL:), r1);
    r7 = DYMsg(self, @selector(setPendingBgmAuto:), 1);
    r8 = DYMsg(self, @selector(setCurrentBgmURL:), 0);
    r9 = DYMsg(self, @selector(startBgmIfNeeded:), r1);

label_0x3698c4: ;
    return;

label_0x3698a4: ;
    return;
}

// [0x3698d0..0x36b1d0]
- (void)renderWithMeta:(id)meta {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286;
    DYVal local_0x168, local_0x1a8, local_0x1b0, local_0x1b8, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2b8, local_0x338, local_0x3b8;
    DYVal stack_chk_guard, v0, v10, v2, v3, v4, v5, v8, w8;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(contentBox));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x3b8, 16);
    if (!r4) goto label_0x369990;

label_0x369954: ;

label_0x369958: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x369968;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x369968: ;
    r6 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r4) goto label_0x369958;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x3b8, 16);
    if (r7) goto label_0x369954;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x240, &local_0x3b8, 16, v5);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), &local_0x240, &local_0x3b8);
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, &local_0x240, &local_0x3b8);
    r13 = DYMsg(meta, @selector(objectForKeyedSubscript:), @"update");
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, @"update", &local_0x3b8);
    if (!(r15 & 1)) goto label_0x369a58;
    r16 = DYMsg(meta, @selector(objectForKeyedSubscript:), @"update");
    goto label_0x369a60;
    r17 = DYMsg(meta, @selector(objectForKeyedSubscript:), @"changelogs");
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"changelogs", &local_0x3b8);
    if (!(r19 & 1)) goto label_0x369aac;
    r20 = DYMsg(meta, @selector(objectForKeyedSubscript:), @"changelogs");
    goto label_0x369ab4;
    r21 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"url");
    r22 = DYMsg(objc_getClass("NSString"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22, @"url", &local_0x3b8);
    if (!(r23 & 1)) goto label_0x369afc;
    r24 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"url");
    goto label_0x369b04;
    r25 = DYMsg(self, @selector(setPendingDownloadURL:), @"");
    r26 = DYMsg(self, @selector(extractFirstAudioURLFromMeta:), meta);
    r27 = DYMsg(meta, @selector(objectForKeyedSubscript:), @"changelog_bgm_autoplay");
    if (!r27) goto label_0x369b70;
    r28 = DYMsg(meta, @selector(objectForKeyedSubscript:), @"changelog_bgm_autoplay");
    r29 = DYMsg(r28, @selector(boolValue));
    goto label_0x369b74;

label_0x369b70: ;
    r30 = DYMsg(r26, @selector(length));
    if (!r30) goto label_0x369bd4;
    r31 = DYMsg(self, @selector(setPendingBgmURL:), r26);
    r32 = DYMsg(self, @selector(setPendingBgmAuto:), 1);
    r33 = DYMsg(self, @selector(bgmSpectrumBtn));
    r34 = DYMsg(r33, @selector(setHidden:), 0);
    r35 = DYMsg(self, @selector(pageVisible));
    if (w8 != 1) goto label_0x369c00;
    r36 = DYMsg(self, @selector(startBgmIfNeeded:), r26);
    goto label_0x369c00;

label_0x369bd4: ;
    r37 = DYMsg(self, @selector(setPendingBgmURL:), 0);
    r38 = DYMsg(self, @selector(stopBgm));
    r39 = DYMsg(self, @selector(bgmSpectrumBtn));
    r40 = DYMsg(r39, @selector(setHidden:), 1);
    r41 = NSArray0__struct.count;
    if (!r41) goto label_0x36af4c;
    r42 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x338, 16);
    if (!r42) goto label_0x36af48;

label_0x369cd4: ;

label_0x369cd8: ;
    if ((*DYVal(v8)) == (*DYVal(v10))) goto label_0x369ce8;
    r43 = DYCallSDK(objc_enumerationMutation, NSArray0__struct);

label_0x369ce8: ;
    r44 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r44);
    if (!(r45 & 1)) goto label_0x36af08;
    r46 = DYMsg(self, @selector(makeCardWithWidth:dark:), 0, v3);
    r47 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"version");
    r48 = DYMsg(objc_getClass("NSString"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, r47, r48, @"version");
    if (!(r49 & 1)) goto label_0x369d80;
    r50 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"version");
    r51 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r52 = DYMsg(objc_getClass("NSString"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r51, r52, @"title");
    if (!(r53 & 1)) goto label_0x369dec;
    r54 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r55 = DYMsg(r54, @selector(length));
    if (!r55) goto label_0x369dec;
    r56 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    goto label_0x369e2c;
    r57 = DYMsg(r50, @selector(length));
    if (!r57) goto label_0x369e1c;
    r58 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"v%@ 更新日志");
    goto label_0x369e28;

label_0x369e1c: ;

label_0x369e28: ;
    if (!(r53 & 1)) goto label_0x369e30;
    r59 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title_color");
    r60 = DYMsg(objc_getClass("NSString"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, r59, r60, @"title_color");
    if (!(r61 & 1)) goto label_0x369e80;
    r62 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title_color");
    goto label_0x369e84;

label_0x369e80: ;
    r63 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r64 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title_style");
    r65 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title_colors");
    r66 = hook_or_fn_0x36b584(r65, r63, r64, r65);
    r67 = DYMsg(r66, @selector(bounds));
    r68 = DYCallSDK(CGRectGetHeight, r67, r63, r64, r65);
    r69 = DYMsg(r66, @selector(setFrame:), CGRectMake(16, 16, d2, d3));
    r70 = DYMsg(r46, @selector(addSubview:), r66);
    r71 = DYMsg(r66, @selector(bounds));
    r72 = DYCallSDK(CGRectGetHeight, r71, r63, r66, r65);
    r73 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"blocks");
    r74 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r75 = DYCallSDK(objc_opt_isKindOfClass, r73, r74, @"blocks", r65);
    if (!(r75 & 1)) goto label_0x369fa8;
    r76 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"blocks");
    r77 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x2b8, 16);
    if (!r77) goto label_0x36ae88;

label_0x369ff4: ;
    if ((*@selector(doubleValue)) == (*DYVal(r77))) goto label_0x36a038;
    r78 = DYCallSDK(objc_enumerationMutation, r76);

label_0x36a038: ;
    r79 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, v8[v10], r79);
    if (!(r80 & 1)) goto label_0x36ae24;
    r81 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"type");
    r82 = DYMsg(objc_getClass("NSString"), @selector(class));
    r83 = DYCallSDK(objc_opt_isKindOfClass, r81, r82, @"type");
    if (!(r83 & 1)) goto label_0x36a0b0;
    r84 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"type");
    r85 = DYMsg(r84, @selector(isEqualToString:), @"text");
    if (!r85) goto label_0x36a1c4;
    r86 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"text");
    r87 = DYMsg(objc_getClass("NSString"), @selector(class));
    r88 = DYCallSDK(objc_opt_isKindOfClass, r86, r87, @"text");
    if (!(r88 & 1)) goto label_0x36a118;
    r89 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"text");
    r90 = DYMsg(r89, @selector(length));
    if (!r90) goto label_0x36ae18;
    r91 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"font_size");
    r92 = DYCallSDK(objc_opt_respondsToSelector, r91, @selector(doubleValue), @"font_size");
    if (!(r92 & 1)) goto label_0x36a170;
    r93 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"font_size");
    r94 = DYMsg(r93, @selector(doubleValue));
    r95 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"bold");
    r96 = DYMsg(r95, @selector(boolValue));
    if (!(r96 & 1)) goto label_0x36a388;
    r97 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"bold", v3);
    goto label_0x36a39c;

label_0x36a1c4: ;
    r98 = DYMsg(r84, @selector(isEqualToString:), @"image");
    if (!r98) goto label_0x36a2e0;
    r99 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"url");
    r100 = hook_or_fn_0x36bf44(r99, @"url");
    r101 = DYMsg(r100, @selector(length));
    if (!r101) goto label_0x36ae18;
    r102 = hook_or_fn_0x36c024(r101, @"url");
    r103 = DYMsg(r102, @selector(objectForKey:), r100);
    if (!r103) goto label_0x36a298;
    r104 = DYMsg(r103, @selector(size));
    if (d0 <= 1) goto label_0x36a298;
    r105 = DYMsg(r103, @selector(size));
    if (1 <= 1) goto label_0x36a298;
    r106 = DYMsg(r103, @selector(size));
    r107 = DYMsg(r103, @selector(size));

label_0x36a298: ;
    r108 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, d2, d3));
    if (((v0 == 0) & 1)) goto label_0x36a62c;
    r109 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x36a644;

label_0x36a2e0: ;
    r110 = DYMsg(r84, @selector(isEqualToString:), @"video");
    if (!r110) goto label_0x36a580;
    r111 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"url");
    r112 = hook_or_fn_0x36bf44(r111, @"url");
    r113 = DYMsg(r112, @selector(length));
    if (!r113) goto label_0x36ae18;
    r114 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"caption");
    r115 = DYMsg(objc_getClass("NSString"), @selector(class));
    r116 = DYCallSDK(objc_opt_isKindOfClass, r114, r115, @"caption");
    if (!(r116 & 1)) goto label_0x36a7b8;
    r117 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"caption");
    r118 = DYMsg(r117, @selector(length));
    if (!r118) goto label_0x36a7a8;
    r119 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"caption");
    goto label_0x36a7b4;

label_0x36a388: ;
    r120 = DYMsg(v0, @selector(systemFontOfSize:), d0);
    r121 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"color");
    r122 = DYMsg(objc_getClass("NSString"), @selector(class));
    r123 = DYCallSDK(objc_opt_isKindOfClass, r121, r122, @"color");
    if (!(r123 & 1)) goto label_0x36a3ec;
    r124 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"color");
    goto label_0x36a3f0;

label_0x36a3ec: ;
    r125 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"highlight_color");
    r126 = DYMsg(objc_getClass("NSString"), @selector(class));
    r127 = DYCallSDK(objc_opt_isKindOfClass, r125, r126, @"highlight_color");
    if (!(r127 & 1)) goto label_0x36a444;
    r128 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"highlight_color");
    goto label_0x36a448;

label_0x36a444: ;
    r129 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"style");
    r130 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"colors");
    r131 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"italic");
    r132 = DYMsg(r131, @selector(boolValue));
    r133 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"strikethrough");
    r134 = DYMsg(r133, @selector(boolValue));
    r135 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"underline");
    r136 = DYMsg(r135, @selector(boolValue));
    r137 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"highlight");
    r138 = DYMsg(r137, @selector(boolValue));
    r139 = hook_or_fn_0x36b584(r138, r120, r129, r130);
    r140 = DYMsg(r139, @selector(bounds));
    r141 = DYCallSDK(CGRectGetHeight, r140, r120, r129, r130);
    r142 = DYMsg(r139, @selector(setFrame:), CGRectMake(16, d1, d2, d3));
    r143 = DYMsg(r46, @selector(addSubview:), r139);
    r144 = DYMsg(r139, @selector(bounds));
    r145 = DYCallSDK(CGRectGetHeight, r144, r120, r139, r130);
    goto label_0x36aabc;

label_0x36a580: ;
    r146 = DYMsg(r84, @selector(isEqualToString:), @"audio");
    if (!r146) goto label_0x36ae1c;
    r147 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"url");
    r148 = hook_or_fn_0x36bf44(r147, @"url");
    r149 = DYMsg(r148, @selector(length));
    if (!r149) goto label_0x36ae18;
    r150 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"title");
    r151 = DYMsg(objc_getClass("NSString"), @selector(class));
    r152 = DYCallSDK(objc_opt_isKindOfClass, r150, r151, @"title");
    if (!(r152 & 1)) goto label_0x36a9b0;
    r153 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"title");
    r154 = DYMsg(r153, @selector(length));
    if (!r154) goto label_0x36a9a0;
    r155 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"title");
    goto label_0x36a9ac;

label_0x36a62c: ;
    r156 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x36a644: ;
    r157 = DYMsg(v0, @selector(setBackgroundColor:), v2);
    if ((v8 == 0)) goto label_0x36a68c;
    r158 = DYMsg(0, @selector(setContentMode:), 1);
    r159 = DYMsg(0, @selector(layer));
    r160 = DYMsg(r159, @selector(setCornerRadius:), 12);
    r161 = DYMsg(0, @selector(setClipsToBounds:), 1);
    r162 = DYMsg(r161, @selector(setImage:), 1);
    goto label_0x36a6b8;
    r163 = DYMsg(0, @selector(setContentMode:), 1);
    r164 = DYMsg(0, @selector(layer));
    r165 = DYMsg(r164, @selector(setCornerRadius:), 12);
    r166 = DYMsg(0, @selector(setClipsToBounds:), 1);

label_0x36a6b8: ;
    r167 = DYMsg(r46, @selector(addSubview:), v2);
    if (!(v8 == 0)) goto label_0x36ad60;
    *&local_0x1b8 = /* weak */ self;
    *&local_0x1b0 = /* weak */ r46;
    *&local_0x1a8 = /* weak */ 0;
    r168 = DYMsg(r148, @selector(length));
    if (!r168) goto label_0x36a798;
    r169 = hook_or_fn_0x36c024(r168, &local_0x1a8);
    r170 = DYMsg(r169, @selector(objectForKey:), r148);
    if (!r170) goto label_0x36a8bc;
    (DYVal(&local_0x168))(&local_0x168, r170, r148);
    return;
    goto label_0x36ad24;

label_0x36a798: ;
    (v8)(&local_0x168, 0);
    return;
    goto label_0x36ad28;

label_0x36a7a8: ;
    r171 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r172 = DYMsg(r171, @selector(setFrame:), CGRectMake(16, d1, d2, 44));
    r173 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r174 = DYMsg(r171, @selector(setBackgroundColor:), r173);
    r175 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"▶ %@");
    r176 = DYMsg(r171, @selector(setTitle:forState:), r175, 0);
    r177 = DYMsg(r171, @selector(setTitleColor:forState:), r8, 0);
    r178 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r8, 0);
    r179 = DYMsg(r171, @selector(titleLabel));
    r180 = DYMsg(r179, @selector(setFont:), r178);
    r181 = DYMsg(r171, @selector(layer));
    r182 = DYMsg(r181, @selector(setCornerRadius:), 11);
    r183 = DYCallSDK(objc_setAssociatedObject, r181, "di_vid_url", r178, 3);
    r184 = DYMsg(r171, @selector(addTarget:action:forControlEvents:), r178, 3, 64);
    r185 = DYMsg(r46, @selector(addSubview:), r171);
    goto label_0x36aab8;

label_0x36a8bc: ;
    if (g_data_0x88eee8 != -1) goto label_0x36ae3c;

label_0x36a8cc: ;
    r186 = DYMsg(r148, @selector(length));
    if (!r186) goto label_0x36aac4;
    r187 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r148);
    r188 = DYMsg(r187, @selector(pathExtension));
    r189 = DYMsg(r188, @selector(lowercaseString));
    r190 = DYMsg(r189, @selector(length));
    if (!r190) goto label_0x36a92c;
    r191 = DYMsg(r189, @selector(length));
    if (r191 < 7) goto label_0x36a938;

label_0x36a938: ;
    if (g_data_0x88eef8 != -1) goto label_0x36ae54;

label_0x36a948: ;
    r192 = DYMsg(r148, @selector(hash));
    r193 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"m_%lu.%@");
    r194 = DYMsg(g_data_0x88eef0, @selector(stringByAppendingPathComponent:), r193);
    goto label_0x36aac8;

label_0x36a9a0: ;
    r195 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r196 = DYMsg(r195, @selector(setFrame:), CGRectMake(16, d1, d2, 42));
    r197 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r198 = DYMsg(r195, @selector(setBackgroundColor:), r197);
    r199 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"♫  %@");
    r200 = DYMsg(r195, @selector(setTitle:forState:), r199, 0);
    r201 = DYMsg(r195, @selector(setTitleColor:forState:), r8, 0);
    r202 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r8, 0);
    r203 = DYMsg(r195, @selector(titleLabel));
    r204 = DYMsg(r203, @selector(setFont:), r202);
    r205 = DYMsg(r195, @selector(layer));
    r206 = DYMsg(r205, @selector(setCornerRadius:), 11);
    r207 = DYCallSDK(objc_setAssociatedObject, r205, "di_aud_url", r202, 3);
    r208 = DYMsg(r195, @selector(addTarget:action:forControlEvents:), self, @selector(handlePlayAudioBlockTap:), 64);
    r209 = DYMsg(r46, @selector(addSubview:), r195);

label_0x36aab8: ;

label_0x36aabc: ;
    goto label_0x36ae10;

label_0x36aac4: ;
    r210 = DYMsg(0, @selector(length));
    if (!r210) goto label_0x36ab88;
    r211 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r212 = DYMsg(r211, @selector(attributesOfItemAtPath:error:), 0, 0);
    if (!r212) goto label_0x36ab8c;
    r213 = DYMsg(r212, @selector(fileSize));
    if (r213 < 0x41) goto label_0x36ab8c;
    r214 = DYCallSDK(dispatch_async, g_data_0x88eee0, &local_0x280, 0, 0);
    goto label_0x36ad18;

label_0x36ab88: ;

label_0x36ab8c: ;
    r215 = DYCallSDK(objc_sync_enter, g_data_0x88eed8);
    r216 = DYMsg(g_data_0x88eed8, @selector(objectForKeyedSubscript:), r148);
    if (!r216) goto label_0x36abd4;
    r217 = DYMsg(&local_0x168, @selector(copy));
    r218 = DYMsg(r216, @selector(addObject:), r217);
    goto label_0x36ac10;
    r219 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r220 = DYMsg(&local_0x168, @selector(copy));
    r221 = DYMsg(r219, @selector(addObject:), r220);
    r222 = DYMsg(g_data_0x88eed8, @selector(setObject:forKeyedSubscript:), r219, r148);

label_0x36ac10: ;
    r223 = DYCallSDK(objc_sync_exit, g_data_0x88eed8);
    if (!(r216 == 0)) goto label_0x36ad1c;
    r224 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r148);
    if (!r224) goto label_0x36ace4;
    r225 = DYMsg(objc_getClass("NSURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r224, 1, v4);
    r226 = hook_or_fn_0x36c3f0(r225, r224, 1);
    r227 = DYMsg(r226, @selector(downloadTaskWithRequest:completionHandler:), r225, &local_0x280);
    r228 = DYMsg(r227, @selector(resume));
    goto label_0x36ad18;

label_0x36ace4: ;
    r229 = DYCallSDK(objc_sync_enter, g_data_0x88eed8);
    r230 = DYMsg(g_data_0x88eed8, @selector(removeObjectForKey:), r148);
    r231 = DYCallSDK(objc_sync_exit, g_data_0x88eed8, r148);
    (v8)(&local_0x168, 0, r148);
    return;

label_0x36ad28: ;
    r232 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"caption");
    r233 = DYMsg(objc_getClass("NSString"), @selector(class));
    r234 = DYCallSDK(objc_opt_isKindOfClass, r232, r233, @"caption");
    if (!(r234 & 1)) goto label_0x36ada4;
    r235 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"caption");
    r236 = DYMsg(r235, @selector(length));
    if (!r236) goto label_0x36ae0c;
    r237 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, d1, d2, 18));
    r238 = DYMsg(r237, @selector(setText:), r235);
    r239 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12);
    r240 = DYMsg(r237, @selector(setFont:), r239);
    r241 = DYMsg(r237, @selector(setTextColor:), r9);
    r242 = DYMsg(r46, @selector(addSubview:), r237);

label_0x36ae24: ;
    if ((v10 + 1) < r77) goto label_0x36a01c;
    goto label_0x36ae6c;

label_0x36ae3c: ;
    r243 = DYCallSDK(dispatch_once, 0x88eee8, __global_block_0x36cb90);
    goto label_0x36a8cc;

label_0x36ae54: ;
    r244 = DYCallSDK(dispatch_once, 0x88eef8, __global_block_0x36cae0);
    goto label_0x36a948;

label_0x36ae6c: ;
    r245 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x2b8, 16);
    if (r245) goto label_0x369ff4;
    r246 = DYMsg(r46, @selector(setFrame:), CGRectMake(16, d1, d2, (d14 + 8)));
    r247 = DYMsg(self, @selector(contentBox));
    r248 = DYMsg(r247, @selector(addSubview:), r46);
    r249 = DYMsg(r46, @selector(frame));
    r250 = DYCallSDK(CGRectGetMaxY, r249, r46, &local_0x2b8);

label_0x36af08: ;
    if ((0 + 1) < r42) goto label_0x369cd8;
    r251 = DYMsg(NSArray0__struct, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x338, 16);
    if (r251) goto label_0x369cd4;
    if (!(0 + 1)) goto label_0x36af4c;
    goto label_0x36b104;
    r252 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"log");
    r253 = DYMsg(objc_getClass("NSString"), @selector(class));
    r254 = DYCallSDK(objc_opt_isKindOfClass, r252, r253, @"log", &local_0x338);
    if (!(r254 & 1)) goto label_0x36af94;
    r255 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"log");
    goto label_0x36af9c;

label_0x36af94: ;
    r256 = DYMsg(self, @selector(makeCardWithWidth:dark:), 0, v3);
    r257 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 16, d2, 22));
    r258 = DYMsg(r257, @selector(setText:), @"更新日志");
    r259 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"更新日志", v3);
    r260 = DYMsg(r257, @selector(setFont:), r259);
    r261 = DYMsg(r257, @selector(setTextColor:), r8);
    r262 = DYMsg(r256, @selector(addSubview:), r257);
    r263 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, DYVal(UIFontWeightBold), d2, 20));
    r264 = DYMsg(@"", @selector(length));
    r265 = DYMsg(r263, @selector(setText:), ((r264 == 0) ? DYVal(@"暂无更新日志" ) : DYVal(@"")));
    r266 = DYMsg(r263, @selector(setNumberOfLines:), 0);
    r267 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r268 = DYMsg(r263, @selector(setFont:), r267);
    r269 = DYMsg(@"", @selector(length));
    r270 = DYMsg(r263, @selector(setTextColor:), ((r269 == 0) ? DYVal(r9 ) : DYVal(r8)));
    r271 = DYMsg(r263, @selector(sizeThatFits:), ((r269 == 0) ? DYVal(r9 ) : DYVal(r8)));
    r272 = DYMsg(r263, @selector(setFrame:), CGRectMake(16, 2, d2, (14 + 2)));
    r273 = DYMsg(r256, @selector(addSubview:), r263);
    r274 = DYMsg(r263, @selector(frame));
    r275 = DYCallSDK(CGRectGetMaxY, r274, r263);
    r276 = DYMsg(r256, @selector(setFrame:), CGRectMake(16, 16, (d2 + -32), (16 + 16)));
    r277 = DYMsg(self, @selector(contentBox));
    r278 = DYMsg(r277, @selector(addSubview:), r256);
    r279 = DYMsg(r256, @selector(frame));
    r280 = DYCallSDK(CGRectGetMaxY, r279, r256);

label_0x36b104: ;
    r281 = DYMsg(self, @selector(contentBox));
    r282 = DYMsg(r281, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r283 = DYMsg(self, @selector(scrollView));
    r284 = DYMsg(r283, @selector(setContentSize:), v2);
    if (stack_chk_guard != v8) goto label_0x36b180;
    return;

label_0x36b180: ;
    goto label_0x36b188;
    r285 = DYCallSDK(objc_sync_exit, g_data_0x88eed8);
    goto label_0x36b198;

label_0x36b198: ;
    goto label_0x36b1cc;
    r286 = __Unwind_Resume(&local_0x1b8);

label_0x369990: ;
label_0x369a58: ;
label_0x369a60: ;
label_0x369aac: ;
label_0x369ab4: ;
label_0x369afc: ;
label_0x369b04: ;
label_0x369b74: ;
label_0x369c00: ;
label_0x369d80: ;
label_0x369dec: ;
label_0x369e2c: ;
label_0x369e30: ;
label_0x369e84: ;
label_0x369fa8: ;
label_0x36a01c: ;
label_0x36a0b0: ;
label_0x36a118: ;
label_0x36a170: ;
label_0x36a39c: ;
label_0x36a3f0: ;
label_0x36a448: ;
label_0x36a68c: ;
label_0x36a7b4: ;
label_0x36a7b8: ;
label_0x36a92c: ;
label_0x36a9ac: ;
label_0x36a9b0: ;
label_0x36aac8: ;
label_0x36abd4: ;
label_0x36ad18: ;
label_0x36ad1c: ;
label_0x36ad24: ;
label_0x36ad60: ;
label_0x36ada4: ;
label_0x36ae0c: ;
label_0x36ae10: ;
label_0x36ae18: ;
label_0x36ae1c: ;
label_0x36ae88: ;
label_0x36af48: ;
label_0x36af4c: ;
label_0x36af9c: ;
label_0x36b188: ;
label_0x36b1cc: ;
    return;
}

// [0x36b1d0..0x36b1dc]
- (id)scrollView {
    return self->_scrollView;
}

// [0x36b1dc..0x36b208]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x36b208..0x36b214]
- (id)pullRefresh {
    return self->_pullRefresh;
}

// [0x36b214..0x36b240]
- (void)setPullRefresh:(id)pullRefresh {
    self->_pullRefresh = pullRefresh;
    return;
}

// [0x36b240..0x36b24c]
- (id)contentBox {
    return self->_contentBox;
}

// [0x36b24c..0x36b278]
- (void)setContentBox:(id)contentBox {
    self->_contentBox = contentBox;
    return;
}

// [0x36b278..0x36b284]
- (id)topBar {
    return self->_topBar;
}

// [0x36b284..0x36b2b0]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x36b2b0..0x36b2bc]
- (id)topBarMist {
    return self->_topBarMist;
}

// [0x36b2bc..0x36b2e8]
- (void)setTopBarMist:(id)topBarMist {
    self->_topBarMist = topBarMist;
    return;
}

// [0x36b2e8..0x36b2f4]
- (id)backBtn {
    return self->_backBtn;
}

// [0x36b2f4..0x36b320]
- (void)setBackBtn:(id)backBtn {
    self->_backBtn = backBtn;
    return;
}

// [0x36b320..0x36b32c]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x36b32c..0x36b358]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x36b358..0x36b364]
- (id)bgmSpectrumBtn {
    return self->_bgmSpectrumBtn;
}

// [0x36b364..0x36b390]
- (void)setBgmSpectrumBtn:(id)bgmSpectrumBtn {
    self->_bgmSpectrumBtn = bgmSpectrumBtn;
    return;
}

// [0x36b390..0x36b39c]
- (id)bgmAudioPlayer {
    return self->_bgmAudioPlayer;
}

// [0x36b39c..0x36b3c8]
- (void)setBgmAudioPlayer:(id)bgmAudioPlayer {
    self->_bgmAudioPlayer = bgmAudioPlayer;
    return;
}

// [0x36b3c8..0x36b3d4]
- (id)bgmFallbackPlayer {
    return self->_bgmFallbackPlayer;
}

// [0x36b3d4..0x36b400]
- (void)setBgmFallbackPlayer:(id)bgmFallbackPlayer {
    self->_bgmFallbackPlayer = bgmFallbackPlayer;
    return;
}

// [0x36b400..0x36b40c]
- (id)bgmDownloadTask {
    return self->_bgmDownloadTask;
}

// [0x36b40c..0x36b438]
- (void)setBgmDownloadTask:(id)bgmDownloadTask {
    self->_bgmDownloadTask = bgmDownloadTask;
    return;
}

// [0x36b438..0x36b444]
- (BOOL)bgmPlaying {
    return self->_bgmPlaying;
}

// [0x36b444..0x36b450]
- (void)setBgmPlaying:(BOOL)bgmPlaying {
    self->_bgmPlaying = bgmPlaying;
    return;
}

// [0x36b450..0x36b45c]
- (id)currentBgmURL {
    return self->_currentBgmURL;
}

// [0x36b45c..0x36b468]
- (void)setCurrentBgmURL:(id)currentBgmURL {
    self->_currentBgmURL = currentBgmURL;
    return;
}

// [0x36b468..0x36b474]
- (id)pendingBgmURL {
    return self->_pendingBgmURL;
}

// [0x36b474..0x36b480]
- (void)setPendingBgmURL:(id)pendingBgmURL {
    self->_pendingBgmURL = pendingBgmURL;
    return;
}

// [0x36b480..0x36b48c]
- (BOOL)pendingBgmAuto {
    return self->_pendingBgmAuto;
}

// [0x36b48c..0x36b498]
- (void)setPendingBgmAuto:(BOOL)pendingBgmAuto {
    self->_pendingBgmAuto = pendingBgmAuto;
    return;
}

// [0x36b498..0x36b4a4]
- (BOOL)pageVisible {
    return self->_pageVisible;
}

// [0x36b4a4..0x36b4b0]
- (void)setPageVisible:(BOOL)pageVisible {
    self->_pageVisible = pageVisible;
    return;
}

// [0x36b4b0..0x36b4bc]
- (id)pendingDownloadURL {
    return self->_pendingDownloadURL;
}

// [0x36b4bc..0x36b4c8]
- (void)setPendingDownloadURL:(id)pendingDownloadURL {
    self->_pendingDownloadURL = pendingDownloadURL;
    return;
}

// [0x36b4c8..0x36b4d4]
- (BOOL)prevNavHidden {
    return self->_prevNavHidden;
}

// [0x36b4d4..0x36b4e0]
- (void)setPrevNavHidden:(BOOL)prevNavHidden {
    self->_prevNavHidden = prevNavHidden;
    return;
}

// [0x36b4e0..0x36b4ec]
- (double)lastLayoutWidth {
    return self->_lastLayoutWidth;
}

// [0x36b4ec..0x36b4f8]
- (void)setLastLayoutWidth:(double)lastLayoutWidth {
    self->_lastLayoutWidth = lastLayoutWidth;
    return;
}

// [0x36b4f8..0x36b504]
- (double)lastLayoutTopSafe {
    return self->_lastLayoutTopSafe;
}

// [0x36b504..0x36b510]
- (void)setLastLayoutTopSafe:(double)lastLayoutTopSafe {
    self->_lastLayoutTopSafe = lastLayoutTopSafe;
    return;
}

// [0x36b510..0x36b51c]
- (BOOL)didAlignInitialOffset {
    return self->_didAlignInitialOffset;
}

// [0x36b51c..0x36b528]
- (void)setDidAlignInitialOffset:(BOOL)didAlignInitialOffset {
    self->_didAlignInitialOffset = didAlignInitialOffset;
    return;
}


@end
