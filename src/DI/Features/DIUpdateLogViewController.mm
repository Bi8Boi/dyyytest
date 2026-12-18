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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    r3 = [(id)v4 length];
    if (r3) goto label_0x36b6c0;
    r4 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"solid"];
    if (!r4) goto label_0x36b6c0;
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r5, @"solid", arg3);
    if (!(r6 & 1)) goto label_0x36b678;
    r7 = [(id)arg3 componentsSeparatedByString:@","];
    r8 = [(id)r7 firstObject];
    goto label_0x36b6c0;
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r9, @",", arg3);
    if (!(r10 & 1)) goto label_0x36b6c0;
    r11 = [(id)arg3 count];
    if (!r11) goto label_0x36b6c0;
    r12 = [(id)arg3 firstObject];
    r13 = [NSString class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @",", arg3);
    if (!(r14 & 1)) goto label_0x36bf38;
    goto label_0x36b66c;

label_0x36b6c0: ;
    r15 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"solid"];
    if (!r15) goto label_0x36b6f0;
    r16 = hook_or_fn_0x36cc0c(r12, @"solid");
    goto label_0x36b6f4;

label_0x36b6f0: ;

label_0x36b6f4: ;
    if (!r15) goto label_0x36b70c;

label_0x36b70c: ;
    r17 = hook_or_fn_0x36cc0c(v25);
    if (!r17) goto label_0x36b740;
    r18 = [(id)r17 colorWithAlphaComponent:v2];
    goto label_0x36b744;

label_0x36b740: ;

label_0x36b744: ;
    r19 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"rainbow_glow"];
    if ((r19 & 1)) goto label_0x36b768;
    r20 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"neon_pulse"];
    if (!(r20 & 1)) goto label_0x36b7dc;

label_0x36b768: ;
    r21 = [NSMutableArray array];
    r22 = [NSArray class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r22);
    if (!(r23 & 1)) goto label_0x36b7b0;
    goto label_0x36b800;
    r24 = [NSString class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r24);
    if (!(r25 & 1)) goto label_0x36b7fc;
    r26 = [(id)arg3 componentsSeparatedByString:@","];
    goto label_0x36b800;

label_0x36b7dc: ;
    r27 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"gradient"];
    if (!r27) goto label_0x36be30;
    goto label_0x36b774;

label_0x36b7fc: ;
    r28 = [0 countByEnumeratingWithState:&local_0x60 objects:&local_0xd0 count:16];
    if (!r28) goto label_0x36b88c;

label_0x36b820: ;
    if ((*v8) == (*v8)) goto label_0x36b830;
    r29 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x36b830: ;
    r30 = [NSString class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r30);
    r32 = hook_or_fn_0x36cc0c((((*v8) != (*v8)) ? v8[0] : 0), r30);
    if (!r32) goto label_0x36b86c;
    r33 = [(id)r32 CGColor];
    r34 = [(id)r21 addObject:r33];
    if ((0 + 1) < r28) goto label_0x36b824;
    r35 = [0 countByEnumeratingWithState:&local_0x60 objects:&local_0xd0 count:16];
    if (r35) goto label_0x36b820;
    r36 = [(id)r21 count];
    if (r36 < 2) goto label_0x36b8a8;
    goto label_0x36ba7c;

label_0x36b8a8: ;
    if (!0) goto label_0x36b9c8;
    r37 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r38 = [(id)r37 CGColor];
    r39 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r40 = [(id)r39 CGColor];
    r41 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r42 = [(id)r41 CGColor];
    r43 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r44 = [(id)r43 CGColor];
    r45 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r46 = [(id)r45 CGColor];
    r47 = [NSArray arrayWithObjects:&local_0xa8 count:5];
    goto label_0x36ba70;

label_0x36b9c8: ;
    r48 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r49 = [(id)r48 CGColor];
    r50 = [r47[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r51 = [(id)r50 CGColor];
    r52 = [r47[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r53 = [(id)r52 CGColor];
    r54 = [NSArray arrayWithObjects:&local_0xa8 count:3];
    r55 = [UILabel new];
    r56 = [(id)r55 setNumberOfLines:0];
    r57 = [UIColor blackColor];
    r58 = hook_or_fn_0x36ccfc(r57, r57, 3);
    r59 = [(id)r55 setAttributedText:r58];
    r60 = [(id)r55 sizeThatFits:r58];
    r61 = [UIGraphicsImageRendererFormat defaultFormat];
    r62 = [(id)r61 setOpaque:0];
    r63 = UIScreen.mainScreen;
    r64 = [(id)r63 scale];
    r65 = [(id)r61 setScale:0];
    r66 = [[UIGraphicsImageRenderer alloc] initWithSize:r61 format:3];
    r67 = [(id)r66 imageWithActions:&local_0xd0];
    if (!r67) goto label_0x36bbd4;
    r68 = [UIColor colorWithPatternImage:r67];
    goto label_0x36bbe0;

label_0x36bbd4: ;
    r69 = [(id)v0 labelColor];
    r70 = [UILabel new];
    r71 = [(id)r70 setNumberOfLines:0];
    r72 = hook_or_fn_0x36ccfc(r71, r69);
    r73 = [(id)r70 setAttributedText:r72];
    r74 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"neon_pulse"];
    if ((r74 & 1)) goto label_0x36bc54;
    r75 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"rainbow_glow"];
    if (!r75) goto label_0x36bd08;

label_0x36bc54: ;
    r76 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r77 = [((cond != 0) ? arg2 : @"plain") isEqualToString:@"neon_pulse"];
    r78 = [NSNumber numberWithDouble:0.84];
    r79 = [(id)r76 setFromValue:r78];
    r80 = [(id)r76 setToValue:@(1.0)];
    r81 = [(id)r76 setDuration:@(1.0)];
    r82 = [(id)r76 setRepeatCount:@(1.0)];
    r83 = [(id)r76 setAutoreverses:1];
    r84 = [(id)r70 layer];
    r85 = [(id)r84 addAnimation:r76 forKey:@"di_neon_pulse"];

label_0x36bd08: ;
    if (!v29[0x10]) goto label_0x36bdb4;
    r86 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, (d9 + 6))];
    if (0) goto label_0x36bd60;
    r87 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r88 = [(id)r86 setBackgroundColor:r87];
    if (0) goto label_0x36bd74;

label_0x36bd74: ;
    r89 = [(id)r86 layer];
    r90 = [(id)r89 setCornerRadius:7];
    r91 = [(id)r70 setFrame:CGRectMake(6, 3, d2, d3)];
    r92 = [(id)r86 addSubview:r70];
    goto label_0x36bdc8;
    r93 = [(id)r70 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if ((*stack_chk_guard) != v8) goto label_0x36bf40;
    return r70;
    r94 = [UILabel new];
    r95 = [(id)r94 setNumberOfLines:0];
    r96 = hook_or_fn_0x36ccfc(r95, v30, ((0 == 0) ? v24 : 0));
    r97 = [(id)r94 setAttributedText:r96];
    r98 = [(id)r94 sizeThatFits:r96];
    if (!((cond != 0) ? arg2 : @"plain")) goto label_0x36bf20;
    r99 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, ((0.0 + 4) + 6))];
    if (r70) goto label_0x36bed4;
    r100 = [UIColor colorWithRed:r96 green:v3 blue:v4 alpha:v5];
    r101 = [(id)r99 setBackgroundColor:r100];
    if (r70) goto label_0x36bee4;

label_0x36bee4: ;
    r102 = [(id)r99 layer];
    r103 = [(id)r102 setCornerRadius:7];
    r104 = [(id)r94 setFrame:CGRectMake(6, 3, d2, d3)];
    r105 = [(id)r99 addSubview:r94];
    goto label_0x36bf30;
    r106 = [(id)r94 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36bfd0;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x36bfd0;
    r4 = [(id)arg0 hasPrefix:@"/"];
    if (!r4) goto label_0x36bfa8;
    r5 = hook_or_fn_0x364958(r4, r1, @"/", arg3);
    r6 = [(id)r5 stringByAppendingString:arg0];
    r7 = [NSURL URLWithString:r6];
    if (!r7) goto label_0x36bfd8;
    goto label_0x36c010;

label_0x36bfd0: ;
    goto label_0x36c014;
    r8 = [NSCharacterSet URLFragmentAllowedCharacterSet];
    r9 = [(id)r6 stringByAddingPercentEncodingWithAllowedCharacters:r8];
    r10 = [(id)r9 length];
    return ((r10 == 0) ? r6 : r9);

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
    r1 = DY_SDK_CALL(dispatch_once, 0x88eed0, __global_block_0x36cbd0);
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
    r1 = [(id)*(arg0 + 0x30) superview];
    if (!arg1) goto label_0x36c318;
    if (r1 != *(arg0 + 0x28)) goto label_0x36c318;
    r2 = [(id)*(arg0 + 0x30) setImage:arg1];
    r3 = [UIColor clearColor];
    r4 = [(id)*(arg0 + 0x30) setBackgroundColor:r3];
    r5 = [(id)arg1 size];
    r6 = [(id)arg1 size];
    if (d8 <= 1) goto label_0x36c318;
    r7 = [(id)*(arg0 + 0x30) frame];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, arg1, r3, arg3);
    if (((d9 / d8) * arg0[0x38]) <= 1) goto label_0x36c318;
    r9 = [(id)*(arg0 + 0x30) frame];
    r10 = DY_SDK_CALL(CGRectGetMaxY, r9, arg1, r3, arg3);
    r11 = [(id)*(arg0 + 0x30) frame];
    r12 = [(id)*(arg0 + 0x30) setFrame:CGRectMake(d0, ((d9 / d8) * arg0[0x38]), 48, d3)];
    r13 = [(id)*(arg0 + 0x28) subviews];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x108 count:16];
    if (!r14) goto label_0x36c1f4;

label_0x36c1a0: ;
    if ((*v8) == (*0x4048000000000000)) goto label_0x36c1b0;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x36c1b0: ;
    if (v8[0] == *(arg0 + 0x30)) goto label_0x36c1dc;
    r16 = [v8[0] frame];
    r17 = DY_SDK_CALL(CGRectGetMinY, r16);
    if (d0 < d8) goto label_0x36c1dc;
    r18 = [v8[0] frame];
    r19 = [v8[0] setFrame:CGRectMake(d0, (d12 + d1), d2, d3)];
    if ((0 + 1) < r14) goto label_0x36c1a4;
    r20 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x108 count:16];
    if (r20) goto label_0x36c1a0;
    r21 = [(id)*(arg0 + 0x28) frame];
    r22 = DY_SDK_CALL(CGRectGetMaxY, r21, &local_0x40, &local_0x108);
    r23 = [(id)*(arg0 + 0x28) frame];
    r24 = [(id)*(arg0 + 0x28) setFrame:CGRectMake(d0, (d12 + d1), d2, (d12 + d3))];
    r25 = [(id)*(arg0 + 0x20) contentBox];
    r26 = [(id)r25 subviews];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r27) goto label_0x36c29c;

label_0x36c24c: ;
    if ((*v8) == (*v8)) goto label_0x36c25c;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);
    if ((*v8)[0] == *(arg0 + 0x28)) goto label_0x36c284;
    r29 = [(*v8)[0] frame];
    r30 = DY_SDK_CALL(CGRectGetMinY, r29);
    if (d0 < d8) goto label_0x36c284;
    r31 = [(*v8)[0] frame];
    r32 = [(*v8)[0] setFrame:CGRectMake(d0, (d12 + d1), d2, d3)];
    if ((0 + 1) < r27) goto label_0x36c250;
    r33 = [(id)r26 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r33) goto label_0x36c24c;
    r34 = [(id)*(arg0 + 0x20) contentBox];
    r35 = [(id)r34 frame];
    r36 = [(id)*(arg0 + 0x20) contentBox];
    r37 = [(id)r36 setFrame:CGRectMake(d0, (d12 + d1), d2, d3)];
    r38 = [(id)*(arg0 + 0x20) scrollView];
    r39 = [(id)r38 contentSize];
    r40 = [(id)*(arg0 + 0x20) scrollView];
    r41 = [(id)r40 setContentSize:&local_0x0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x36c340;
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
    r1 = [NSData dataWithContentsOfFile:arg0[0x20]];
    r2 = hook_or_fn_0x36c650(r1, arg1, arg0[0x20], arg3);
    if (!r2) goto label_0x36c3a4;
    r3 = hook_or_fn_0x36c024(r2, arg1, arg0[0x20], arg3);
    r4 = [(id)r3 setObject:r2 forKey:arg0[0x28]];

label_0x36c3a4: ;
    if (!arg0[0x30]) goto label_0x36c3e0;
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88eeb0, __global_block_0x36ca68);
    goto label_0x36c40c;
    return (DYVal)DYVal();
}

// [0x36c43c..0x36c570] // Refs: NSData, NSFileManager, NSHTTPURLResponse
DYVal hook_or_fn_0x36c43c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal w8;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36c478;
    r3 = [(id)arg2 statusCode];
    goto label_0x36c47c;

label_0x36c478: ;

label_0x36c47c: ;
    if (!arg1) goto label_0x36c51c;
    if (arg3) goto label_0x36c51c;
    if (!w8) goto label_0x36c51c;
    r4 = [NSFileManager defaultManager];
    r5 = [arg0[0x20] length];
    if (!r5) goto label_0x36c500;
    r6 = [(id)r4 removeItemAtPath:arg0[0x20] error:0];
    r7 = [(id)arg1 path];
    r8 = [(id)r4 moveItemAtPath:r7 toPath:arg0[0x20] error:0];
    if (!r8) goto label_0x36c500;
    r9 = [NSData dataWithContentsOfFile:arg0[0x20]];
    if (r9) goto label_0x36c518;

label_0x36c500: ;
    r10 = [NSData dataWithContentsOfURL:arg1];

label_0x36c51c: ;
    r11 = DY_SDK_CALL(dispatch_async, g_data_0x88eee0, &local_0x0);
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
    r3 = [(id)r2 setObject:r1 forKey:arg0[0x28]];

label_0x36c5b8: ;
    r4 = DY_SDK_CALL(objc_sync_enter, g_data_0x88eed8);
    r5 = [(id)g_data_0x88eed8 objectForKeyedSubscript:arg0[0x28]];
    r6 = [(id)r5 copy];
    r7 = [(id)g_data_0x88eed8 removeObjectForKey:arg0[0x28]];
    r8 = DY_SDK_CALL(objc_sync_exit, g_data_0x88eed8, arg0[0x28]);
    r9 = [(id)r6 count];
    if (!r9) goto label_0x36c634;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg0[0x28]);
    return r1;
    r11 = DY_SDK_CALL(objc_sync_exit, g_data_0x88eed8, &local_0x0, arg0[0x28]);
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x36c6c4;
    r2 = DY_SDK_CALL(CGImageSourceCreateWithData, arg0, 0, arg2, arg3);
    if (!r2) goto label_0x36c6cc;
    r3 = DY_SDK_CALL(CGImageSourceGetCount, r2, 0, arg2, arg3);
    if (r3 < 2) goto label_0x36c6e8;
    if (r3 < 61) goto label_0x36c76c;
    goto label_0x36c770;

label_0x36c6c4: ;
    goto label_0x36c9bc;

label_0x36c6cc: ;
    r4 = [UIImage imageWithData:arg0];
    goto label_0x36c9bc;

label_0x36c6e8: ;
    if (r3 != 1) goto label_0x36c974;
    r5 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x20 count:4];
    r6 = DY_SDK_CALL(CGImageSourceCreateThumbnailAtIndex, r4, 0, r5, &local_0x20);
    if (!r6) goto label_0x36c9e8;
    r7 = [UIImage imageWithCGImage:r6];
    r8 = DY_SDK_CALL(CGImageRelease, r6, 0, r6, &local_0x20);
    goto label_0x36c988;

label_0x36c76c: ;
    r9 = [NSDictionary dictionaryWithObjects:&local_0x80 forKeys:&local_0x60 count:4];
    r10 = [NSMutableArray arrayWithCapacity:((r7 < 62) ? r7 : 62)];

label_0x36c81c: ;
    if (0 >= r7) goto label_0x36c920;
    r11 = DY_SDK_CALL(CGImageSourceCreateThumbnailAtIndex, r4, 0, r9);
    if (r11) goto label_0x36c844;
    r12 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, r4, 0, 0);
    if (!r12) goto label_0x36c918;

label_0x36c844: ;
    r13 = [UIImage imageWithCGImage:v0];
    r14 = [(id)r10 addObject:r13];
    r15 = DY_SDK_CALL(CGImageRelease, v0, r13);
    r16 = DY_SDK_CALL(CGImageSourceCopyPropertiesAtIndex, r4, 0, 0);
    if (!r16) goto label_0x36c908;
    r17 = DY_SDK_CALL(CFDictionaryGetValue, r16, (*kCGImagePropertyGIFDictionary), 0);
    if (!r17) goto label_0x36c900;
    r18 = DY_SDK_CALL(CFDictionaryGetValue, r17, (*kCGImagePropertyGIFUnclampedDelayTime), 0);
    if (!r18) goto label_0x36c8c0;
    r19 = [(id)r18 doubleValue];
    if (d0 hi d12) goto label_0x36c8e0;

label_0x36c8c0: ;
    r20 = DY_SDK_CALL(CFDictionaryGetValue, r17, (*kCGImagePropertyGIFDelayTime));
    if (!r20) goto label_0x36c8f8;
    r21 = [(id)r20 doubleValue];
    if (d0 <= d12) goto label_0x36c8f8;
    r22 = [(id)r20 doubleValue];
    goto label_0x36c8fc;

label_0x36c8f8: ;

label_0x36c900: ;
    r23 = DY_SDK_CALL(CFRelease, r16);

label_0x36c908: ;

label_0x36c918: ;
    goto label_0x36c81c;
    r24 = [(id)r10 count];
    if (r24 ls 1) goto label_0x36c950;
    r25 = [UIImage animatedImageWithImages:r10 duration:v3];
    goto label_0x36c96c;
    r26 = [(id)r10 count];
    if (r26 != 1) goto label_0x36c97c;
    r27 = [(id)r10 firstObject];

label_0x36c96c: ;
    goto label_0x36c980;

label_0x36c974: ;
    goto label_0x36c98c;

label_0x36c97c: ;
    r28 = DY_SDK_CALL(CFRelease, r4);
    if (!0) goto label_0x36c9a0;
    goto label_0x36c9b8;

label_0x36c9a0: ;
    r29 = [UIImage imageWithData:arg0];
    if ((*stack_chk_guard) != v8) goto label_0x36c9f0;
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
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x36ca50;

label_0x36ca20: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x36ca30;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    return ((*v8)[0][0x10])((*v8)[0], arg0[0x28]);
    if ((0 + 1) < r1) goto label_0x36ca24;
    r3 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r3) goto label_0x36ca20;
    if ((*stack_chk_guard) != (*v8)[0][0x10]) goto label_0x36ca64;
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
    r1 = [NSURLSessionConfiguration defaultSessionConfiguration];
    r2 = [(id)r1 setTimeoutIntervalForRequest:arg2];
    r3 = [(id)r1 setTimeoutIntervalForResource:arg2];
    r4 = [(id)r1 setWaitsForConnectivity:1];
    r5 = [NSURLSession sessionWithConfiguration:r1];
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
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    if (!r2) goto label_0x36cb24;
    goto label_0x36cb34;

label_0x36cb24: ;
    r3 = DY_SDK_CALL(NSTemporaryDirectory);
    r4 = [(id)r3 stringByAppendingPathComponent:@"dyins_log_media"];
    g_data_0x88eef0 = r4;
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 createDirectoryAtPath:g_data_0x88eef0 withIntermediateDirectories:1 attributes:0 error:0];
    return r3;

label_0x36cb34: ;
    return (DYVal)DYVal();
}

// [0x36cb90..0x36cbd0] // GlobalBlock struct @ 0x7486f0 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x36cb90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x88eed8 = r1;
    r2 = DY_SDK_CALL(dispatch_queue_create, "com.dyins.logmedia.decode", dispatch_queue_attr_concurrent, arg2, arg3);
    g_data_0x88eee0 = r2;
    return g_data_0x88eee0;
}

// [0x36cbd0..0x36cc0c] // GlobalBlock struct @ 0x7486d0 | Refs: NSCache
DYVal __global_block_invoke_0x36cbd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSCache new];
    g_data_0x88eec8 = r1;
    return [(id)g_data_0x88eec8 setCountLimit:40];
}

// [0x36cc0c..0x36ccfc] // Refs: NSCharacterSet, NSScanner, NSString, UIColor
DYVal hook_or_fn_0x36cc0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0xc;
    DYVal v4, v5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x36ccdc;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 stringByReplacingOccurrencesOfString:@"#" withString:@""];
    r6 = [(id)r5 length];
    if (r6 != 6) goto label_0x36cce4;
    r7 = [NSScanner scannerWithString:r5];
    r8 = [(id)r7 scanHexInt:&local_0xc];
    if (!r8) goto label_0x36cce4;
    r9 = [UIColor colorWithRed:&local_0xc green:@"" blue:v4 alpha:v5];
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
    r1 = [NSMutableAttributedString new];
    r2 = [(id)arg1 pointSize];
    r3 = [UIFont systemFontOfSize:arg2 weight:arg3];
    if (!v7) goto label_0x36cd80;
    goto label_0x36cdb0;
    r4 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];

label_0x36cdb0: ;
    r5 = hook_or_fn_0x36ce94(r1, ((arg0 == 0) ? @"" : arg0), arg1, r3);
    r6 = [NSMutableParagraphStyle new];
    r7 = [(id)r6 setLineSpacing:arg1];
    r8 = [(id)r1 length];
    r9 = [(id)r1 addAttribute:(*NSParagraphStyleAttributeName) value:r6 range:0];
    return r1;

label_0x36cd80: ;
    return (DYVal)DYVal();
}

// [0x36ce30..0x36ce94]
DYVal hook_or_fn_0x36ce30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGGradientCreateWithColors, r1, arg0[0x20], 0, arg3);
    r3 = [(id)arg1 CGContext];
    r4 = DY_SDK_CALL(CGContextDrawLinearGradient, r3, r2, 3, arg3);
    r5 = DY_SDK_CALL(CGGradientRelease, r2, r2, 3, arg3);
    return DY_SDK_CALL(CGColorSpaceRelease, r1, r2, 3, arg3);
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
    r1 = [super viewDidLoad];
    r2 = [self setOverrideUserInterfaceStyle:1];
    r3 = [self setPageVisible:1];
    r4 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r5 = [self view];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [self view];
    r8 = [(id)r7 bounds];
    r9 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.956863, d1, 0.964706, 1)];
    self->_scrollView = r9;
    r10 = [self->_scrollView setAutoresizingMask:18];
    r11 = [self->_scrollView setAlwaysBounceVertical:1];
    r12 = [self->_scrollView setContentInsetAdjustmentBehavior:2];
    r13 = [UIRefreshControl new];
    self->_pullRefresh = r13;
    r14 = [self->_pullRefresh addTarget:self action:@selector(fetchLatest) forControlEvents:0x1000];
    r15 = [self->_scrollView setRefreshControl:self->_pullRefresh];
    r16 = [self view];
    r17 = [(id)r16 addSubview:self->_scrollView];
    r18 = [UIView new];
    self->_contentBox = r18;
    r19 = [self->_scrollView addSubview:self->_contentBox];
    r20 = [UIView new];
    self->_topBar = r20;
    r21 = [UIColor clearColor];
    r22 = [self->_topBar setBackgroundColor:r21];
    r23 = [self->_topBar setClipsToBounds:0];
    r24 = [self view];
    r25 = [(id)r24 addSubview:self->_topBar];
    r26 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    self->_topBarMist = r26;
    r27 = [self->_topBarMist setUserInteractionEnabled:0];
    r28 = [self->_topBarMist setLightBackdrop:1];
    r29 = [self->_topBarMist setIntensity:1];
    r30 = [self->_topBarMist refreshAppearance];
    r31 = [self->_topBar addSubview:self->_topBarMist];
    r32 = [UIButton buttonWithType:1];
    self->_backBtn = r32;
    r33 = hook_or_fn_0x41bf20(@"arrow_back", @selector(viewDidLoad), 1, @selector(fetchLatest));
    r34 = [(id)r33 imageWithRenderingMode:2];
    r35 = [self->_backBtn setImage:r34 forState:0];
    r36 = [UIColor blackColor];
    r37 = [self->_backBtn setTintColor:r36];
    r38 = [self->_backBtn setAccessibilityLabel:@"返回"];
    r39 = [self->_backBtn addTarget:self action:@selector(handleBack) forControlEvents:64];
    r40 = [self->_topBar addSubview:self->_backBtn];
    r41 = [UILabel new];
    self->_titleLbl = r41;
    r42 = [self->_titleLbl setText:@"更新日志"];
    r43 = [self->_titleLbl setTextAlignment:1];
    r44 = [UIFont systemFontOfSize:1 weight:@selector(handleBack)];
    r45 = [self->_titleLbl setFont:r44];
    r46 = [UIColor blackColor];
    r47 = [self->_titleLbl setTextColor:r46];
    r48 = [self->_topBar addSubview:self->_titleLbl];
    r49 = [[DIAudioSpectrumButton alloc] initWithFrame:CGRectMake(0.0, 0.0, 36, 34)];
    self->_bgmSpectrumBtn = r49;
    r50 = [self->_bgmSpectrumBtn setHidden:1];
    r51 = [self->_bgmSpectrumBtn setAccessibilityLabel:@"背景音频开关"];
    r52 = [UIColor colorWithRed:@"背景音频开关" green:@selector(handleBack) blue:64 alpha:v5];
    r53 = [self->_bgmSpectrumBtn setBarColor:r52];
    r54 = [self->_bgmSpectrumBtn addTarget:self action:@selector(toggleBgm) forControlEvents:64];
    r55 = [self->_topBar addSubview:self->_bgmSpectrumBtn];
    r56 = [self setPageVisible:1];
    r57 = [self primeInstantBgmFromCache];
    *&local_0x28 = /* weak */ self;
    r58 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1, @selector(toggleBgm));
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
    r1 = [extractFirstAudioURLFromMeta objectForKey:@"changelog_bgm_url"];
    if (!r1) goto label_0x36836c;
    r2 = [extractFirstAudioURLFromMeta objectForKeyedSubscript:@"changelog_bgm_url"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"changelog_bgm_url");
    if (!(r4 & 1)) goto label_0x3685e4;
    r5 = [extractFirstAudioURLFromMeta objectForKeyedSubscript:@"changelog_bgm_url"];
    goto label_0x3685ec;
    r6 = [extractFirstAudioURLFromMeta objectForKeyedSubscript:@"changelogs"];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"changelogs");
    if (!(r8 & 1)) goto label_0x3683ac;
    r9 = [extractFirstAudioURLFromMeta objectForKeyedSubscript:@"changelogs"];
    goto label_0x3683b0;

label_0x3683b0: ;
    r10 = [NSArray0__struct countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r10) goto label_0x3685dc;

label_0x3683e8: ;
    if ((*v8) == (*v8)) goto label_0x3683fc;
    r11 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x3683fc: ;
    r12 = [NSDictionary class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r12);
    if (!(r13 & 1)) goto label_0x36858c;
    r14 = [v8[0] objectForKeyedSubscript:@"bg_music_url"];
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"bg_music_url");
    if (!(r16 & 1)) goto label_0x36844c;
    r17 = [v8[0] objectForKeyedSubscript:@"bg_music_url"];

label_0x36844c: ;
    r18 = [(id)v8 length];
    if (r18) goto label_0x368608;
    r19 = [v8[0] objectForKeyedSubscript:@"blocks"];
    r20 = [NSArray class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20, @"blocks");
    if (!(r21 & 1)) goto label_0x36849c;
    r22 = [v8[0] objectForKeyedSubscript:@"blocks"];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r23) goto label_0x3685a8;

label_0x3684b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3684c8;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);
    r25 = [NSDictionary class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r25);
    if (!(r26 & 1)) goto label_0x36856c;
    r27 = [(*v8)[0] objectForKeyedSubscript:@"type"];
    r28 = [NSString class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, @"type");
    if (!(r29 & 1)) goto label_0x368568;
    r30 = [(*v8)[0] objectForKeyedSubscript:@"type"];
    r31 = [(id)r30 isEqualToString:@"audio"];
    if (!r31) goto label_0x36856c;
    r32 = [(*v8)[0] objectForKeyedSubscript:@"url"];
    r33 = [NSString class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33, @"url");
    if (!(r34 & 1)) goto label_0x36855c;
    r35 = [(*v8)[0] objectForKeyedSubscript:@"url"];
    r36 = [(id)r35 length];
    if (r36) goto label_0x368594;
    if ((0 + 1) < r23) goto label_0x3684bc;
    r37 = [(id)r22 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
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
    r38 = [(*v8)[0] countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r38) goto label_0x3683e8;

label_0x3685dc: ;
    goto label_0x368610;

label_0x3685e4: ;
    r39 = [@"" length];
    goto label_0x36861c;

label_0x368608: ;
    if ((*stack_chk_guard) != v8) goto label_0x368634;
    return ((r39 == 0) ? 0 : @"");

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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsInternal_LastMetaJSON"];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x368708;
    r4 = [(id)r2 dataUsingEncoding:4];
    r5 = [NSJSONSerialization JSONObjectWithData:r4 options:0 error:0];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x368704;
    r8 = [self extractFirstAudioURLFromMeta:r5];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x368700;
    r10 = [self setPendingBgmURL:r8];
    r11 = [self setPendingBgmAuto:1];
    r12 = [self bgmSpectrumBtn];
    r13 = [(id)r12 setHidden:0];
    r14 = [self startBgmIfNeeded:r8];

label_0x368708: ;
    return;

label_0x368700: ;
label_0x368704: ;
    return;
}

// [0x368714..0x368830]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self setPageVisible:1];
    r3 = [self navigationController];
    if (!r3) goto label_0x36879c;
    r4 = [self navigationController];
    r5 = [(id)r4 isNavigationBarHidden];
    r6 = [self setPrevNavHidden:r5];
    r7 = [self navigationController];
    r8 = [(id)r7 setNavigationBarHidden:1 animated:viewWillAppear];

label_0x36879c: ;
    r9 = [self pendingBgmURL];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x3687ec;
    r11 = [self pendingBgmAuto];
    if (!r11) goto label_0x3687ec;
    r12 = [self bgmAudioPlayer];
    if (r12) goto label_0x3687e8;
    r13 = [self bgmFallbackPlayer];
    if (!r13) goto label_0x3687f8;

label_0x3687e8: ;

label_0x3687f0: ;
    return;

label_0x3687f8: ;
    r14 = [self bgmDownloadTask];
    if (r14) goto label_0x3687f0;
    r15 = [self pendingBgmURL];
    r16 = [self startBgmIfNeeded:r15];
    goto label_0x3687ec;

label_0x3687ec: ;
    return;
}

// [0x368830..0x3688f0]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self setPageVisible:1];
    r3 = [self pendingBgmURL];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x3688ac;
    r5 = [self pendingBgmAuto];
    if (!r5) goto label_0x3688ac;
    r6 = [self bgmAudioPlayer];
    if (r6) goto label_0x3688a8;
    r7 = [self bgmFallbackPlayer];
    if (!r7) goto label_0x3688b8;

label_0x3688a8: ;

label_0x3688b0: ;
    return;

label_0x3688b8: ;
    r8 = [self bgmDownloadTask];
    if (r8) goto label_0x3688b0;
    r9 = [self pendingBgmURL];
    r10 = [self startBgmIfNeeded:r9];
    goto label_0x3688ac;

label_0x3688ac: ;
    return;
}

// [0x3688f0..0x368964]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self navigationController];
    if (!r2) goto label_0x36895c;
    r3 = [self navigationController];
    r4 = [self prevNavHidden];
    r5 = [(id)r3 setNavigationBarHidden:r4 animated:viewWillDisappear];

label_0x36895c: ;
    return;
}

// [0x368964..0x368a38]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self isMovingFromParentViewController];
    if ((r2 & 1)) goto label_0x368a20;
    r3 = [self isBeingDismissed];
    if ((r3 & 1)) goto label_0x368a20;
    r4 = [self navigationController];
    if (!r4) goto label_0x368a20;
    r5 = [self navigationController];
    r6 = [(id)r5 viewControllers];
    r7 = [(id)r6 containsObject:self];
    if (!r7) goto label_0x368a14;
    r8 = [self view];
    r9 = [(id)r8 window];
    if (!r9) goto label_0x368a20;
    goto label_0x368a30;
    r10 = [self setPageVisible:0];
    r11 = [self stopBgm];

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
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 safeAreaInsets];
    r7 = [self lastLayoutWidth];
    if (d0 <= 0.5) goto label_0x368ab8;
    r8 = [self lastLayoutTopSafe];
    if (d0 > 0.5) goto label_0x368c94;
    r9 = [self setLastLayoutWidth:v2];
    r10 = [self setLastLayoutTopSafe:v2];
    r11 = [self topBar];
    r12 = [(id)r11 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r13 = [self topBarMist];
    r14 = [(id)r13 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r15 = [self topBar];
    r16 = [self topBarMist];
    r17 = [(id)r15 sendSubviewToBack:r16];
    r18 = [self backBtn];
    r19 = [(id)r18 setFrame:CGRectMake(8, 0.0, 44, 38)];
    r20 = [self bgmSpectrumBtn];
    r21 = [(id)r20 setFrame:CGRectMake(-48, 0.0, 36, 38)];
    r22 = [self titleLbl];
    r23 = [(id)r22 setFrame:CGRectMake(56, 0.0, 36, 38)];
    r24 = [self scrollView];
    r25 = [(id)r24 contentInset];
    if (0.0 != 0.0) goto label_0x368c10;
    if (38 != 0.0) goto label_0x368c10;
    if ((d10 + 50) != 28) goto label_0x368c14;
    goto label_0x368c94;

label_0x368c14: ;
    r26 = [self scrollView];
    r27 = [(id)r26 setContentInset:v2];
    r28 = [self scrollView];
    r29 = [(id)r28 setScrollIndicatorInsets:v2];
    r30 = [self didAlignInitialOffset];
    if ((r30 & 1)) goto label_0x368c94;
    r31 = [self setDidAlignInitialOffset:1];
    r32 = [self scrollView];
    r33 = [(id)r32 setContentOffset:1];

label_0x368c94: ;
    return;

label_0x368ab8: ;
label_0x368c10: ;
    return;
}

// [0x368c9c..0x368d44]
- (void)handleBack {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self setPageVisible:0];
    r2 = [self stopBgm];
    r3 = [self navigationController];
    if (!r3) goto label_0x368d38;
    r4 = [self navigationController];
    r5 = [(id)r4 viewControllers];
    r6 = [(id)r5 count];
    if (r6 < 2) goto label_0x368d38;
    r7 = [self navigationController];
    r8 = [(id)r7 popViewControllerAnimated:1];
    return;
    [(id)r7 dismissViewControllerAnimated:1 completion:0];
    return;

label_0x368d38: ;
    return;
}

// [0x368d44..0x368de8]
- (void)stopBgm {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self bgmDownloadTask];
    r2 = [(id)r1 cancel];
    r3 = [self setBgmDownloadTask:0];
    r4 = [self bgmAudioPlayer];
    r5 = [self setBgmAudioPlayer:0];
    r6 = [self bgmFallbackPlayer];
    r7 = [self setBgmFallbackPlayer:0];
    r8 = [self setBgmPlaying:0];
    r9 = [self setCurrentBgmURL:0];
    if (!r4) goto label_0x368dc0;
    r10 = [(id)r4 stop];

label_0x368dc0: ;
    if (!r6) goto label_0x368dd4;
    r11 = [(id)r6 pause];
    r12 = [(id)r6 replaceCurrentItemWithPlayerItem:0];
    r13 = [self updateBgmButtonUI];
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
    r2 = [(id)r1 length];
    if (!r2) goto label_0x369248;
    r3 = [self currentBgmURL];
    r4 = [(id)r3 isEqualToString:r1];
    if (!(r4 & 1)) goto label_0x368e70;
    r5 = [self bgmAudioPlayer];
    if (r5) goto label_0x368e64;
    r6 = [self bgmFallbackPlayer];
    if (!r6) goto label_0x369264;

label_0x368e64: ;
    goto label_0x369248;

label_0x368e74: ;
    r7 = [self stopBgm];
    r8 = [NSURL URLWithString:r1];
    if (!r8) goto label_0x369240;
    r9 = [self setCurrentBgmURL:r1];
    r10 = [self bgmSpectrumBtn];
    r11 = [(id)r10 setHidden:0];
    r12 = [(id)r8 pathExtension];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x368f14;
    r14 = [(id)r8 pathExtension];
    r15 = [(id)r14 lowercaseString];
    goto label_0x368f18;

label_0x368f14: ;
    r16 = [(id)r1 hash];
    r17 = [NSString stringWithFormat:@"di_bgm_%lu"];
    if (g_data_0x88eea0 != -1) goto label_0x369284;

label_0x368f5c: ;
    *&local_0x160 = /* weak */ self;
    r18 = [NSFileManager defaultManager];
    r19 = [NSArray arrayWithObjects:&local_0x168 count:6];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xf8) count:16];
    if (!r20) goto label_0x3690e4;

label_0x36904c: ;

label_0x369050: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x369060;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x369060: ;
    r22 = [NSString stringWithFormat:@"%@.%@"];
    r23 = [(id)g_data_0x88ee98 stringByAppendingPathComponent:r22];
    r24 = [(id)r18 attributesOfItemAtPath:r23 error:0];
    if (!r24) goto label_0x3690c0;
    r25 = [(id)r24 fileSize];
    if (r25 >= 0x401) goto label_0x3691e8;
    if ((0 + 1) < r20) goto label_0x369050;
    r26 = [(id)r19 countByEnumeratingWithState:&local_0xe0 objects:(v29 - 0xf8) count:16];
    if (r26) goto label_0x36904c;
    g_data_0x748378 = &local_0x48;
    r27 = (g_data_0x748378[0x28][0x10])(g_data_0x748378[0x28], 2, &local_0xe0, (v29 - 0xf8));
    r28 = __Block_object_dispose(&local_0xb0, 8, &local_0xe0, (v29 - 0xf8));
    goto label_0x369204;

label_0x3691e8: ;
    r29 = (&local_0x120[0x10])(&local_0x120, &local_0x120);
    if ((*stack_chk_guard) != &local_0x120) goto label_0x36929c;
    return;

label_0x369264: ;
    r30 = [(0 + 1) bgmDownloadTask];
    if (!r30) goto label_0x368e74;
    goto label_0x369248;

label_0x369284: ;
    r31 = DY_SDK_CALL(dispatch_once, 0x88eea0, __global_block_0x36e684);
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
    r1 = [self bgmAudioPlayer];
    if (!r1) goto label_0x369314;
    goto label_0x36932c;

label_0x369314: ;
    r2 = [self bgmFallbackPlayer];
    if (!r2) goto label_0x3693b4;

label_0x36932c: ;
    r3 = [self bgmPlaying];
    r4 = [self bgmAudioPlayer];
    if (!r3) goto label_0x369370;
    r5 = [(id)r4 pause];
    r6 = [self bgmFallbackPlayer];
    r7 = [(id)r6 pause];
    goto label_0x369390;

label_0x369370: ;
    r8 = [(id)v0 play];
    r9 = [self bgmFallbackPlayer];
    r10 = [(id)r9 play];
    r11 = [self setBgmPlaying:v2];
    [self updateBgmButtonUI];
    return;

label_0x3693b4: ;
    r12 = [self pendingBgmURL];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x369404;
    r14 = [self setPendingBgmAuto:1];
    r15 = [self setCurrentBgmURL:0];
    r16 = [self pendingBgmURL];
    r17 = [self startBgmIfNeeded:r16];
    return;

label_0x369404: ;
    return;

label_0x369390: ;
    return;
}

// [0x36940c..0x3694a4]
- (void)updateBgmButtonUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self pendingBgmURL];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x36943c;
    goto label_0x369458;

label_0x36943c: ;
    r3 = [self currentBgmURL];
    r4 = [(id)r3 length];
    r5 = [self bgmSpectrumBtn];
    r6 = [(id)r5 setHidden:(r4 == 0)];
    r7 = [self bgmSpectrumBtn];
    r8 = [self bgmPlaying];
    r9 = [(id)r7 setPlaying:r8];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 stringForKey:@"DYInsInternal_LastMetaJSON"];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x3695a4;
    r4 = [(id)r2 dataUsingEncoding:4];
    r5 = [NSJSONSerialization JSONObjectWithData:r4 options:0 error:0];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x36959c;
    goto label_0x3695a8;

label_0x3695a4: ;
    r8 = [self renderWithMeta:((0 == 0) ? NSDictionary0__struct : 0)];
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
    r1 = [[UIView alloc] initWithFrame:CGRectMake(16, 0.0, (d8 + -32), 40)];
    if (!width) goto label_0x369628;
    r2 = [UIColor colorWithRed:width green:dark blue:v4 alpha:v5];
    goto label_0x369634;

label_0x369628: ;
    r3 = [(id)v0 whiteColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 layer];
    r6 = [(id)r5 setCornerRadius:18];
    r7 = [(id)r1 layer];
    r8 = [(id)r7 setCornerCurve:(*kCACornerCurveContinuous)];
    r9 = [(id)r1 layer];
    r10 = [(id)r9 setBorderWidth:0.5];
    if (!width) goto label_0x3696a0;
    goto label_0x3696ac;

label_0x3696a0: ;

label_0x3696ac: ;
    r11 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r12 = [(id)r11 CGColor];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setBorderColor:r12];
    return r1;

label_0x369634: ;
    return (id)DYVal();
}

// [0x3696e8..0x369770]
- (void)handleOpenDownload {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self pendingDownloadURL];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x369768;
    r3 = [self pendingDownloadURL];
    r4 = [NSURL URLWithString:r3];
    if (!r4) goto label_0x36975c;
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 openURL:r4 options:NSDictionary0__struct completionHandler:0];

label_0x36975c: ;
    return;

label_0x369768: ;
    return;
}

// [0x369770..0x369848]
- (void)handlePlayVideoTap:(id)handlePlayVideoTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, handlePlayVideoTap, "di_vid_url", handlePlayVideoTap);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x36983c;
    r3 = [NSURL URLWithString:r1];
    if (!r3) goto label_0x36983c;
    r4 = [self bgmPlaying];
    if (!r4) goto label_0x3697d4;
    r5 = [self toggleBgm];

label_0x3697d4: ;
    r6 = [AVPlayerViewController new];
    r7 = [AVPlayer playerWithURL:r3];
    r8 = [(id)r6 setPlayer:r7];
    r9 = [self presentViewController:r6 animated:1 completion:&local_0x8];
    return;

label_0x36983c: ;
    return;
}

// [0x369848..0x3698d0]
- (void)handlePlayAudioBlockTap:(id)handlePlayAudioBlockTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, handlePlayAudioBlockTap, "di_aud_url", handlePlayAudioBlockTap);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3698c4;
    r3 = [self currentBgmURL];
    r4 = [(id)r3 isEqualToString:r1];
    if (!r4) goto label_0x3698a4;
    r5 = [self toggleBgm];
    goto label_0x3698c4;
    r6 = [self setPendingBgmURL:r1];
    r7 = [self setPendingBgmAuto:1];
    r8 = [self setCurrentBgmURL:0];
    r9 = [self startBgmIfNeeded:r1];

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
    r1 = [self contentBox];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x240 objects:&local_0x3b8 count:16];
    if (!r4) goto label_0x369990;

label_0x369954: ;

label_0x369958: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x369968;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x369968: ;
    r6 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r4) goto label_0x369958;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x240 objects:&local_0x3b8 count:16];
    if (r7) goto label_0x369954;
    r8 = [UIColor colorWithRed:&local_0x240 green:&local_0x3b8 blue:16 alpha:v5];
    r9 = [UIColor colorWithWhite:&local_0x240 alpha:&local_0x3b8];
    r10 = [self view];
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, &local_0x240, &local_0x3b8);
    r13 = [meta objectForKeyedSubscript:@"update"];
    r14 = [NSDictionary class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, @"update", &local_0x3b8);
    if (!(r15 & 1)) goto label_0x369a58;
    r16 = [meta objectForKeyedSubscript:@"update"];
    goto label_0x369a60;
    r17 = [meta objectForKeyedSubscript:@"changelogs"];
    r18 = [NSArray class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, @"changelogs", &local_0x3b8);
    if (!(r19 & 1)) goto label_0x369aac;
    r20 = [meta objectForKeyedSubscript:@"changelogs"];
    goto label_0x369ab4;
    r21 = [NSDictionary0__struct objectForKeyedSubscript:@"url"];
    r22 = [NSString class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, @"url", &local_0x3b8);
    if (!(r23 & 1)) goto label_0x369afc;
    r24 = [NSDictionary0__struct objectForKeyedSubscript:@"url"];
    goto label_0x369b04;
    r25 = [self setPendingDownloadURL:@""];
    r26 = [self extractFirstAudioURLFromMeta:meta];
    r27 = [meta objectForKeyedSubscript:@"changelog_bgm_autoplay"];
    if (!r27) goto label_0x369b70;
    r28 = [meta objectForKeyedSubscript:@"changelog_bgm_autoplay"];
    r29 = [(id)r28 boolValue];
    goto label_0x369b74;

label_0x369b70: ;
    r30 = [(id)r26 length];
    if (!r30) goto label_0x369bd4;
    r31 = [self setPendingBgmURL:r26];
    r32 = [self setPendingBgmAuto:1];
    r33 = [self bgmSpectrumBtn];
    r34 = [(id)r33 setHidden:0];
    r35 = [self pageVisible];
    if (w8 != 1) goto label_0x369c00;
    r36 = [self startBgmIfNeeded:r26];
    goto label_0x369c00;

label_0x369bd4: ;
    r37 = [self setPendingBgmURL:0];
    r38 = [self stopBgm];
    r39 = [self bgmSpectrumBtn];
    r40 = [(id)r39 setHidden:1];
    r41 = NSArray0__struct.count;
    if (!r41) goto label_0x36af4c;
    r42 = [NSArray0__struct countByEnumeratingWithState:&local_0x200 objects:&local_0x338 count:16];
    if (!r42) goto label_0x36af48;

label_0x369cd4: ;

label_0x369cd8: ;
    if ((*v8) == (*v10)) goto label_0x369ce8;
    r43 = DY_SDK_CALL(objc_enumerationMutation, NSArray0__struct);

label_0x369ce8: ;
    r44 = [NSDictionary class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r44);
    if (!(r45 & 1)) goto label_0x36af08;
    r46 = [self makeCardWithWidth:0 dark:v3];
    r47 = [v8[0] objectForKeyedSubscript:@"version"];
    r48 = [NSString class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, r47, r48, @"version");
    if (!(r49 & 1)) goto label_0x369d80;
    r50 = [v8[0] objectForKeyedSubscript:@"version"];
    r51 = [v8[0] objectForKeyedSubscript:@"title"];
    r52 = [NSString class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r51, r52, @"title");
    if (!(r53 & 1)) goto label_0x369dec;
    r54 = [v8[0] objectForKeyedSubscript:@"title"];
    r55 = [(id)r54 length];
    if (!r55) goto label_0x369dec;
    r56 = [v8[0] objectForKeyedSubscript:@"title"];
    goto label_0x369e2c;
    r57 = [(id)r50 length];
    if (!r57) goto label_0x369e1c;
    r58 = [NSString stringWithFormat:@"v%@ 更新日志"];
    goto label_0x369e28;

label_0x369e1c: ;

label_0x369e28: ;
    if (!(r53 & 1)) goto label_0x369e30;
    r59 = [v8[0] objectForKeyedSubscript:@"title_color"];
    r60 = [NSString class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r60, @"title_color");
    if (!(r61 & 1)) goto label_0x369e80;
    r62 = [v8[0] objectForKeyedSubscript:@"title_color"];
    goto label_0x369e84;

label_0x369e80: ;
    r63 = [UIFont systemFontOfSize:v2 weight:v3];
    r64 = [v8[0] objectForKeyedSubscript:@"title_style"];
    r65 = [v8[0] objectForKeyedSubscript:@"title_colors"];
    r66 = hook_or_fn_0x36b584(r65, r63, r64, r65);
    r67 = [(id)r66 bounds];
    r68 = DY_SDK_CALL(CGRectGetHeight, r67, r63, r64, r65);
    r69 = [(id)r66 setFrame:CGRectMake(16, 16, d2, d3)];
    r70 = [(id)r46 addSubview:r66];
    r71 = [(id)r66 bounds];
    r72 = DY_SDK_CALL(CGRectGetHeight, r71, r63, r66, r65);
    r73 = [v8[0] objectForKeyedSubscript:@"blocks"];
    r74 = [NSArray class];
    r75 = DY_SDK_CALL(objc_opt_isKindOfClass, r73, r74, @"blocks", r65);
    if (!(r75 & 1)) goto label_0x369fa8;
    r76 = [v8[0] objectForKeyedSubscript:@"blocks"];
    r77 = [(id)r76 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x2b8 count:16];
    if (!r77) goto label_0x36ae88;

label_0x369ff4: ;
    if ((*@selector(doubleValue)) == (*r77)) goto label_0x36a038;
    r78 = DY_SDK_CALL(objc_enumerationMutation, r76);

label_0x36a038: ;
    r79 = [NSDictionary class];
    r80 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[v10], r79);
    if (!(r80 & 1)) goto label_0x36ae24;
    r81 = [v8[v10] objectForKeyedSubscript:@"type"];
    r82 = [NSString class];
    r83 = DY_SDK_CALL(objc_opt_isKindOfClass, r81, r82, @"type");
    if (!(r83 & 1)) goto label_0x36a0b0;
    r84 = [v8[v10] objectForKeyedSubscript:@"type"];
    r85 = [(id)r84 isEqualToString:@"text"];
    if (!r85) goto label_0x36a1c4;
    r86 = [v8[v10] objectForKeyedSubscript:@"text"];
    r87 = [NSString class];
    r88 = DY_SDK_CALL(objc_opt_isKindOfClass, r86, r87, @"text");
    if (!(r88 & 1)) goto label_0x36a118;
    r89 = [v8[v10] objectForKeyedSubscript:@"text"];
    r90 = [(id)r89 length];
    if (!r90) goto label_0x36ae18;
    r91 = [v8[v10] objectForKeyedSubscript:@"font_size"];
    r92 = DY_SDK_CALL(objc_opt_respondsToSelector, r91, @selector(doubleValue), @"font_size");
    if (!(r92 & 1)) goto label_0x36a170;
    r93 = [v8[v10] objectForKeyedSubscript:@"font_size"];
    r94 = [(id)r93 doubleValue];
    r95 = [v8[v10] objectForKeyedSubscript:@"bold"];
    r96 = [(id)r95 boolValue];
    if (!(r96 & 1)) goto label_0x36a388;
    r97 = [UIFont systemFontOfSize:@"bold" weight:v3];
    goto label_0x36a39c;

label_0x36a1c4: ;
    r98 = [(id)r84 isEqualToString:@"image"];
    if (!r98) goto label_0x36a2e0;
    r99 = [v8[v10] objectForKeyedSubscript:@"url"];
    r100 = hook_or_fn_0x36bf44(r99, @"url");
    r101 = [(id)r100 length];
    if (!r101) goto label_0x36ae18;
    r102 = hook_or_fn_0x36c024(r101, @"url");
    r103 = [(id)r102 objectForKey:r100];
    if (!r103) goto label_0x36a298;
    r104 = [(id)r103 size];
    if (d0 <= 1) goto label_0x36a298;
    r105 = [(id)r103 size];
    if (1 <= 1) goto label_0x36a298;
    r106 = [(id)r103 size];
    r107 = [(id)r103 size];

label_0x36a298: ;
    r108 = [[UIImageView alloc] initWithFrame:CGRectMake(16, d1, d2, d3)];
    if (((v0 == 0) & 1)) goto label_0x36a62c;
    r109 = [UIColor clearColor];
    goto label_0x36a644;

label_0x36a2e0: ;
    r110 = [(id)r84 isEqualToString:@"video"];
    if (!r110) goto label_0x36a580;
    r111 = [v8[v10] objectForKeyedSubscript:@"url"];
    r112 = hook_or_fn_0x36bf44(r111, @"url");
    r113 = [(id)r112 length];
    if (!r113) goto label_0x36ae18;
    r114 = [v8[v10] objectForKeyedSubscript:@"caption"];
    r115 = [NSString class];
    r116 = DY_SDK_CALL(objc_opt_isKindOfClass, r114, r115, @"caption");
    if (!(r116 & 1)) goto label_0x36a7b8;
    r117 = [v8[v10] objectForKeyedSubscript:@"caption"];
    r118 = [(id)r117 length];
    if (!r118) goto label_0x36a7a8;
    r119 = [v8[v10] objectForKeyedSubscript:@"caption"];
    goto label_0x36a7b4;

label_0x36a388: ;
    r120 = [(id)v0 systemFontOfSize:d0];
    r121 = [v8[v10] objectForKeyedSubscript:@"color"];
    r122 = [NSString class];
    r123 = DY_SDK_CALL(objc_opt_isKindOfClass, r121, r122, @"color");
    if (!(r123 & 1)) goto label_0x36a3ec;
    r124 = [v8[v10] objectForKeyedSubscript:@"color"];
    goto label_0x36a3f0;

label_0x36a3ec: ;
    r125 = [v8[v10] objectForKeyedSubscript:@"highlight_color"];
    r126 = [NSString class];
    r127 = DY_SDK_CALL(objc_opt_isKindOfClass, r125, r126, @"highlight_color");
    if (!(r127 & 1)) goto label_0x36a444;
    r128 = [v8[v10] objectForKeyedSubscript:@"highlight_color"];
    goto label_0x36a448;

label_0x36a444: ;
    r129 = [v8[v10] objectForKeyedSubscript:@"style"];
    r130 = [v8[v10] objectForKeyedSubscript:@"colors"];
    r131 = [v8[v10] objectForKeyedSubscript:@"italic"];
    r132 = [(id)r131 boolValue];
    r133 = [v8[v10] objectForKeyedSubscript:@"strikethrough"];
    r134 = [(id)r133 boolValue];
    r135 = [v8[v10] objectForKeyedSubscript:@"underline"];
    r136 = [(id)r135 boolValue];
    r137 = [v8[v10] objectForKeyedSubscript:@"highlight"];
    r138 = [(id)r137 boolValue];
    r139 = hook_or_fn_0x36b584(r138, r120, r129, r130);
    r140 = [(id)r139 bounds];
    r141 = DY_SDK_CALL(CGRectGetHeight, r140, r120, r129, r130);
    r142 = [(id)r139 setFrame:CGRectMake(16, d1, d2, d3)];
    r143 = [(id)r46 addSubview:r139];
    r144 = [(id)r139 bounds];
    r145 = DY_SDK_CALL(CGRectGetHeight, r144, r120, r139, r130);
    goto label_0x36aabc;

label_0x36a580: ;
    r146 = [(id)r84 isEqualToString:@"audio"];
    if (!r146) goto label_0x36ae1c;
    r147 = [v8[v10] objectForKeyedSubscript:@"url"];
    r148 = hook_or_fn_0x36bf44(r147, @"url");
    r149 = [(id)r148 length];
    if (!r149) goto label_0x36ae18;
    r150 = [v8[v10] objectForKeyedSubscript:@"title"];
    r151 = [NSString class];
    r152 = DY_SDK_CALL(objc_opt_isKindOfClass, r150, r151, @"title");
    if (!(r152 & 1)) goto label_0x36a9b0;
    r153 = [v8[v10] objectForKeyedSubscript:@"title"];
    r154 = [(id)r153 length];
    if (!r154) goto label_0x36a9a0;
    r155 = [v8[v10] objectForKeyedSubscript:@"title"];
    goto label_0x36a9ac;

label_0x36a62c: ;
    r156 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x36a644: ;
    r157 = [(id)v0 setBackgroundColor:v2];
    if ((v8 == 0)) goto label_0x36a68c;
    r158 = [0 setContentMode:1];
    r159 = [0 layer];
    r160 = [(id)r159 setCornerRadius:12];
    r161 = [0 setClipsToBounds:1];
    r162 = [(id)r161 setImage:1];
    goto label_0x36a6b8;
    r163 = [0 setContentMode:1];
    r164 = [0 layer];
    r165 = [(id)r164 setCornerRadius:12];
    r166 = [0 setClipsToBounds:1];

label_0x36a6b8: ;
    r167 = [(id)r46 addSubview:v2];
    if (!(v8 == 0)) goto label_0x36ad60;
    *&local_0x1b8 = /* weak */ self;
    *&local_0x1b0 = /* weak */ r46;
    *&local_0x1a8 = /* weak */ 0;
    r168 = [(id)r148 length];
    if (!r168) goto label_0x36a798;
    r169 = hook_or_fn_0x36c024(r168, &local_0x1a8);
    r170 = [(id)r169 objectForKey:r148];
    if (!r170) goto label_0x36a8bc;
    (&local_0x168)(&local_0x168, r170, r148);
    return;
    goto label_0x36ad24;

label_0x36a798: ;
    (v8)(&local_0x168, 0);
    return;
    goto label_0x36ad28;

label_0x36a7a8: ;
    r171 = [UIButton buttonWithType:1];
    r172 = [(id)r171 setFrame:CGRectMake(16, d1, d2, 44)];
    r173 = [UIColor colorWithWhite:1 alpha:v3];
    r174 = [(id)r171 setBackgroundColor:r173];
    r175 = [NSString stringWithFormat:@"▶ %@"];
    r176 = [(id)r171 setTitle:r175 forState:0];
    r177 = [(id)r171 setTitleColor:r8 forState:0];
    r178 = [UIFont systemFontOfSize:r8 weight:0];
    r179 = [(id)r171 titleLabel];
    r180 = [(id)r179 setFont:r178];
    r181 = [(id)r171 layer];
    r182 = [(id)r181 setCornerRadius:11];
    r183 = DY_SDK_CALL(objc_setAssociatedObject, r181, "di_vid_url", r178, 3);
    r184 = [(id)r171 addTarget:r178 action:3 forControlEvents:64];
    r185 = [(id)r46 addSubview:r171];
    goto label_0x36aab8;

label_0x36a8bc: ;
    if (g_data_0x88eee8 != -1) goto label_0x36ae3c;

label_0x36a8cc: ;
    r186 = [(id)r148 length];
    if (!r186) goto label_0x36aac4;
    r187 = [NSURL URLWithString:r148];
    r188 = [(id)r187 pathExtension];
    r189 = [(id)r188 lowercaseString];
    r190 = [(id)r189 length];
    if (!r190) goto label_0x36a92c;
    r191 = [(id)r189 length];
    if (r191 < 7) goto label_0x36a938;

label_0x36a938: ;
    if (g_data_0x88eef8 != -1) goto label_0x36ae54;

label_0x36a948: ;
    r192 = [(id)r148 hash];
    r193 = [NSString stringWithFormat:@"m_%lu.%@"];
    r194 = [(id)g_data_0x88eef0 stringByAppendingPathComponent:r193];
    goto label_0x36aac8;

label_0x36a9a0: ;
    r195 = [UIButton buttonWithType:1];
    r196 = [(id)r195 setFrame:CGRectMake(16, d1, d2, 42)];
    r197 = [UIColor colorWithWhite:1 alpha:v3];
    r198 = [(id)r195 setBackgroundColor:r197];
    r199 = [NSString stringWithFormat:@"♫  %@"];
    r200 = [(id)r195 setTitle:r199 forState:0];
    r201 = [(id)r195 setTitleColor:r8 forState:0];
    r202 = [UIFont systemFontOfSize:r8 weight:0];
    r203 = [(id)r195 titleLabel];
    r204 = [(id)r203 setFont:r202];
    r205 = [(id)r195 layer];
    r206 = [(id)r205 setCornerRadius:11];
    r207 = DY_SDK_CALL(objc_setAssociatedObject, r205, "di_aud_url", r202, 3);
    r208 = [(id)r195 addTarget:self action:@selector(handlePlayAudioBlockTap:) forControlEvents:64];
    r209 = [(id)r46 addSubview:r195];

label_0x36aab8: ;

label_0x36aabc: ;
    goto label_0x36ae10;

label_0x36aac4: ;
    r210 = [0 length];
    if (!r210) goto label_0x36ab88;
    r211 = [NSFileManager defaultManager];
    r212 = [(id)r211 attributesOfItemAtPath:0 error:0];
    if (!r212) goto label_0x36ab8c;
    r213 = [(id)r212 fileSize];
    if (r213 < 0x41) goto label_0x36ab8c;
    r214 = DY_SDK_CALL(dispatch_async, g_data_0x88eee0, &local_0x280, 0, 0);
    goto label_0x36ad18;

label_0x36ab88: ;

label_0x36ab8c: ;
    r215 = DY_SDK_CALL(objc_sync_enter, g_data_0x88eed8);
    r216 = [(id)g_data_0x88eed8 objectForKeyedSubscript:r148];
    if (!r216) goto label_0x36abd4;
    r217 = [&local_0x168 copy];
    r218 = [(id)r216 addObject:r217];
    goto label_0x36ac10;
    r219 = [NSMutableArray array];
    r220 = [&local_0x168 copy];
    r221 = [(id)r219 addObject:r220];
    r222 = [(id)g_data_0x88eed8 setObject:r219 forKeyedSubscript:r148];

label_0x36ac10: ;
    r223 = DY_SDK_CALL(objc_sync_exit, g_data_0x88eed8);
    if (!(r216 == 0)) goto label_0x36ad1c;
    r224 = [NSURL URLWithString:r148];
    if (!r224) goto label_0x36ace4;
    r225 = [NSURLRequest requestWithURL:r224 cachePolicy:1 timeoutInterval:v4];
    r226 = hook_or_fn_0x36c3f0(r225, r224, 1);
    r227 = [(id)r226 downloadTaskWithRequest:r225 completionHandler:&local_0x280];
    r228 = [(id)r227 resume];
    goto label_0x36ad18;

label_0x36ace4: ;
    r229 = DY_SDK_CALL(objc_sync_enter, g_data_0x88eed8);
    r230 = [(id)g_data_0x88eed8 removeObjectForKey:r148];
    r231 = DY_SDK_CALL(objc_sync_exit, g_data_0x88eed8, r148);
    (v8)(&local_0x168, 0, r148);
    return;

label_0x36ad28: ;
    r232 = [v8[v10] objectForKeyedSubscript:@"caption"];
    r233 = [NSString class];
    r234 = DY_SDK_CALL(objc_opt_isKindOfClass, r232, r233, @"caption");
    if (!(r234 & 1)) goto label_0x36ada4;
    r235 = [v8[v10] objectForKeyedSubscript:@"caption"];
    r236 = [(id)r235 length];
    if (!r236) goto label_0x36ae0c;
    r237 = [[UILabel alloc] initWithFrame:CGRectMake(16, d1, d2, 18)];
    r238 = [(id)r237 setText:r235];
    r239 = [UIFont systemFontOfSize:12];
    r240 = [(id)r237 setFont:r239];
    r241 = [(id)r237 setTextColor:r9];
    r242 = [(id)r46 addSubview:r237];

label_0x36ae24: ;
    if ((v10 + 1) < r77) goto label_0x36a01c;
    goto label_0x36ae6c;

label_0x36ae3c: ;
    r243 = DY_SDK_CALL(dispatch_once, 0x88eee8, __global_block_0x36cb90);
    goto label_0x36a8cc;

label_0x36ae54: ;
    r244 = DY_SDK_CALL(dispatch_once, 0x88eef8, __global_block_0x36cae0);
    goto label_0x36a948;

label_0x36ae6c: ;
    r245 = [(id)r76 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x2b8 count:16];
    if (r245) goto label_0x369ff4;
    r246 = [(id)r46 setFrame:CGRectMake(16, d1, d2, (d14 + 8))];
    r247 = [self contentBox];
    r248 = [(id)r247 addSubview:r46];
    r249 = [(id)r46 frame];
    r250 = DY_SDK_CALL(CGRectGetMaxY, r249, r46, &local_0x2b8);

label_0x36af08: ;
    if ((0 + 1) < r42) goto label_0x369cd8;
    r251 = [NSArray0__struct countByEnumeratingWithState:&local_0x200 objects:&local_0x338 count:16];
    if (r251) goto label_0x369cd4;
    if (!(0 + 1)) goto label_0x36af4c;
    goto label_0x36b104;
    r252 = [NSDictionary0__struct objectForKeyedSubscript:@"log"];
    r253 = [NSString class];
    r254 = DY_SDK_CALL(objc_opt_isKindOfClass, r252, r253, @"log", &local_0x338);
    if (!(r254 & 1)) goto label_0x36af94;
    r255 = [NSDictionary0__struct objectForKeyedSubscript:@"log"];
    goto label_0x36af9c;

label_0x36af94: ;
    r256 = [self makeCardWithWidth:0 dark:v3];
    r257 = [[UILabel alloc] initWithFrame:CGRectMake(16, 16, d2, 22)];
    r258 = [(id)r257 setText:@"更新日志"];
    r259 = [UIFont systemFontOfSize:@"更新日志" weight:v3];
    r260 = [(id)r257 setFont:r259];
    r261 = [(id)r257 setTextColor:r8];
    r262 = [(id)r256 addSubview:r257];
    r263 = [[UILabel alloc] initWithFrame:CGRectMake(16, (*UIFontWeightBold), d2, 20)];
    r264 = [@"" length];
    r265 = [(id)r263 setText:((r264 == 0) ? @"暂无更新日志" : @"")];
    r266 = [(id)r263 setNumberOfLines:0];
    r267 = [UIFont systemFontOfSize:14];
    r268 = [(id)r263 setFont:r267];
    r269 = [@"" length];
    r270 = [(id)r263 setTextColor:((r269 == 0) ? r9 : r8)];
    r271 = [(id)r263 sizeThatFits:((r269 == 0) ? r9 : r8)];
    r272 = [(id)r263 setFrame:CGRectMake(16, 2, d2, (14 + 2))];
    r273 = [(id)r256 addSubview:r263];
    r274 = [(id)r263 frame];
    r275 = DY_SDK_CALL(CGRectGetMaxY, r274, r263);
    r276 = [(id)r256 setFrame:CGRectMake(16, 16, (d2 + -32), (16 + 16))];
    r277 = [self contentBox];
    r278 = [(id)r277 addSubview:r256];
    r279 = [(id)r256 frame];
    r280 = DY_SDK_CALL(CGRectGetMaxY, r279, r256);

label_0x36b104: ;
    r281 = [self contentBox];
    r282 = [(id)r281 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r283 = [self scrollView];
    r284 = [(id)r283 setContentSize:v2];
    if ((*stack_chk_guard) != v8) goto label_0x36b180;
    return;

label_0x36b180: ;
    goto label_0x36b188;
    r285 = DY_SDK_CALL(objc_sync_exit, g_data_0x88eed8);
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

// [0x36b528..0x36b584]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
