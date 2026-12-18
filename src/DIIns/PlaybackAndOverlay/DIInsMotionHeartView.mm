// ============================================================================
//  DIInsMotionHeartView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsMotionHeartView : UIView
//  Layout    : Binary Class @ 0x888248 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 9 methods, 96 helper/hook funcs
//  Pref Keys : DYInsConfirmLike, DYInsDoubleTapOpenComment
//  Class Refs: CABasicAnimation, CAGradientLayer, CAKeyframeAnimation, CALayer, CAMediaTimingFunction, CATransaction, DIXFeedBottomOverlay, NSArray (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x41b79c..0x41b930] // Refs: NSArray
DYVal hook_or_fn_0x41b79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x20;
    DYVal stack_chk_guard, v30, v4;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r1, arg1, v30, arg3);
    r3 = hook_or_fn_0x41b99c(arg0[0x28], arg1, v30, arg3);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = hook_or_fn_0x41b99c(arg0[0x2c], arg1, v30, arg3);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = hook_or_fn_0x41b99c(arg0[0x30], arg1, v30, arg3);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 3);
    r10 = DYCallSDK(CGGradientCreateWithColors, r2, r9, &local_0x0, 3);
    r11 = DYCallSDK(CGRectGetMinX, r10, r9, &local_0x0, 3);
    r12 = DYCallSDK(CGRectGetWidth, r11, r9, &local_0x0, 3);
    r13 = DYCallSDK(CGRectGetMinY, r12, r9, &local_0x0, 3);
    r14 = DYCallSDK(CGRectGetHeight, r13, r9, &local_0x0, 3);
    r15 = DYCallSDK(CGRectGetMinX, r14, r9, &local_0x0, 3);
    r16 = DYCallSDK(CGRectGetWidth, r15, r9, &local_0x0, 3);
    r17 = DYCallSDK(CGRectGetMinY, r16, r9, &local_0x0, 3);
    r18 = DYCallSDK(CGRectGetHeight, r17, r9, &local_0x0, 3);
    r19 = DYCallSDK(CGContextDrawLinearGradient, r1, r10, 3, 3);
    r20 = DYCallSDK(CGGradientRelease, r10, r10, 3, 3);
    r21 = DYCallSDK(CGColorSpaceRelease, r2, r10, 3, 3);
    r22 = DYMsg(arg0[0x20], @selector(drawInRect:blendMode:alpha:), 22, 3, v4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x41b92c;
    return r9;

label_0x41b92c: ;
    return (DYVal)DYVal();
}

// [0x41b930..0x41b99c] // Refs: UIColor
DYVal hook_or_fn_0x41b930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYCallSDK(CGContextSetShadowWithColor, r1, r3, arg2, arg3);
    return DYMsg(arg0[0x20], @selector(drawInRect:), arg2);
}

// [0x41b99c..0x41b9b8] // Refs: UIColor
DYVal hook_or_fn_0x41b99c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x41b9b8..0x41bc3c] // Refs: NSString, UIColor, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41b9b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r11, r12, r13, r14, r15, tmp10;
    DYVal local_0x28;
    DYVal v3;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"feed|%ld|%d|%.1fx%.1.0f");
    r2 = hook_or_fn_0x41afb8(r1, arg1, @"feed|%ld|%d|%.1fx%.1.0f", arg3);
    r3 = DYMsg(r2, @selector(objectForKey:), r1);
    if (!r3) goto label_0x41ba38;
    goto label_0x41bc1c;

label_0x41ba38: ;
    return ((0x41ba5c + (DYVal(0x5c23b0)[r3] << 2)))();
    if (!arg1) goto label_0x41bbb0;
    r4 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_35_0x610710.png */ &kAsset_0x610710, 1005);
    if (d8 <= 0.0) goto label_0x41bb24;
    if (d9 == 0.0) goto label_0x41bb24;
    r5 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r6 = DYMsg(r5, @selector(setOpaque:), 0);
    r7 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r5, v3);
    r8 = DYMsg(r7, @selector(imageWithActions:), &local_0x28);
    r9 = DYMsg(r8, @selector(imageWithRenderingMode:), 1);

label_0x41bb24: ;
    goto label_0x41bbf8;
    tmp10 = ((r4 != 0) ? DYVal(/* Embedded Asset) : DYVal(Resources/asset_png_27_0x60f243.png */ &kAsset_0x60f243 : /* Embedded Asset: Resources/asset_png_23_0x60e4e7.png */ &kAsset_0x60e4e7));
    goto label_0x41bbbc;
    if (!r4) goto label_0x41bba0;
    goto label_0x41bbbc;
    goto label_0x41bbbc;
    goto label_0x41bbbc;
    goto label_0x41bbbc;

label_0x41bba0: ;
    goto label_0x41bbbc;

label_0x41bbb0: ;

label_0x41bbbc: ;
    r11 = hook_or_fn_0x41b148();
    r12 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r13 = hook_or_fn_0x41b1a4(r11, r12, 1);

label_0x41bbf8: ;
    if (!r13) goto label_0x41bc1c;
    r14 = hook_or_fn_0x41afb8(r11);
    r15 = DYMsg(r14, @selector(setObject:forKey:), r13, r1);
    return r13;

label_0x41bc1c: ;
    return (DYVal)DYVal();
}

// [0x41bc3c..0x41bcc8] // Refs: UIColor
DYVal hook_or_fn_0x41bc3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2, v30;
    r1 = DYCallSDK(CGRectInset, arg1, arg1, v30, arg3);
    if (arg0[0x40] != 1) goto label_0x41bcb0;
    r2 = DYMsg(arg1, @selector(CGContext));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYCallSDK(CGContextSetShadowWithColor, r2, r4, v30, arg3);

label_0x41bcb0: ;
    r6 = DYMsg(arg0[0x20], @selector(drawInRect:), v2);
    return arg1;
}

// [0x41bcc8..0x41bddc] // Refs: NSString, UIColor
DYVal hook_or_fn_0x41bcc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!arg0) goto label_0x41bcf0;
    goto label_0x41bd04;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = hook_or_fn_0x41aee8(r1, v30, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"pp|%d|%@|%.1.0f");
    r4 = hook_or_fn_0x41afb8(r2, v30, @"pp|%d|%@|%.1.0f", arg3);
    r5 = DYMsg(r4, @selector(objectForKey:), r3);
    if (!r5) goto label_0x41bd70;
    goto label_0x41bdc0;

label_0x41bd70: ;
    r6 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_29_0x60fa64.png */ &kAsset_0x60fa64, 381);
    r7 = hook_or_fn_0x41b1a4(r6, r1, 0);
    if (!r7) goto label_0x41bdc0;
    r8 = hook_or_fn_0x41afb8(r6, r1, 0);
    r9 = DYMsg(r8, @selector(setObject:forKey:), r7, r3);
    return r7;

label_0x41bcf0: ;
label_0x41bd04: ;
label_0x41bdc0: ;
    return (DYVal)DYVal();
}

// [0x41bddc..0x41bf20] // Refs: NSString, UIColor
DYVal hook_or_fn_0x41bddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r7, r8, r9, r10, tmp6;
    DYVal v30;
    if (!arg1) goto label_0x41be10;
    goto label_0x41be24;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = hook_or_fn_0x41aee8(r1, arg1, v30, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"vol|%d|%@|%.1.0f");
    r4 = hook_or_fn_0x41afb8(r2, arg1, @"vol|%d|%@|%.1.0f", arg3);
    r5 = DYMsg(r4, @selector(objectForKey:), r3);
    if (!r5) goto label_0x41be8c;
    goto label_0x41bef8;

label_0x41be8c: ;
    tmp6 = ((r5 != 0) ? DYVal(/* Embedded Asset) : DYVal(Resources/asset_png_31_0x60fdd3.png */ &kAsset_0x60fdd3 : /* Embedded Asset: Resources/asset_png_30_0x60fbe1.png */ &kAsset_0x60fbe1));
    r7 = hook_or_fn_0x41b148(tmp6, ((r5 != 0) ? DYVal(483 ) : DYVal(498)));
    r8 = hook_or_fn_0x41b1a4(r7, r1, 0);
    if (!r8) goto label_0x41bef8;
    r9 = hook_or_fn_0x41afb8(r7, r1, 0);
    r10 = DYMsg(r9, @selector(setObject:forKey:), r8, r3);
    return r8;

label_0x41be10: ;
label_0x41be24: ;
label_0x41bef8: ;
    return (DYVal)DYVal();
}

// [0x41bf20..0x41c6e4] // Refs: NSString
DYVal hook_or_fn_0x41bf20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal v0, v30;
    r1 = DYMsg(arg0, @selector(length));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set_ins|%@|%.1.0f");
    r3 = hook_or_fn_0x41afb8(r2, v30, @"set_ins|%@|%.1.0f", arg3);
    r4 = DYMsg(r3, @selector(objectForKey:), r2);
    if (!r4) goto label_0x41bfa0;
    goto label_0x41c0a8;

label_0x41bfa0: ;
    r5 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(hasPrefix:), @"sf:");
    if (!r5) goto label_0x41bff0;
    r6 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(length));
    if (r6 < 4) goto label_0x41bff0;
    r7 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(substringFromIndex:), 3);
    r8 = hook_or_fn_0x41c6e4(r7, @"slider.horizontal.3", 3);
    if (r8) goto label_0x41c08c;

label_0x41bff0: ;
    r9 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"home");
    if (!r9) goto label_0x41c018;
    goto label_0x41c074;

label_0x41c018: ;
    r10 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"reels");
    if (!r10) goto label_0x41c040;
    goto label_0x41c074;

label_0x41c040: ;
    r11 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"dm");
    if ((r11 & 1)) goto label_0x41c060;
    r12 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"share");
    if (!r12) goto label_0x41c0c4;

label_0x41c060: ;

label_0x41c074: ;
    r13 = hook_or_fn_0x41c884();

label_0x41c084: ;
    if (!v0) goto label_0x41c0a0;

label_0x41c08c: ;
    r14 = hook_or_fn_0x41afb8();
    r15 = DYMsg(r14, @selector(setObject:forKey:), v0, r2);
    return v0;

label_0x41c0c4: ;
    r16 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"search");
    if (!r16) goto label_0x41c0ec;
    goto label_0x41c074;

label_0x41c0ec: ;
    r17 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"profile");
    if (!r17) goto label_0x41c114;
    goto label_0x41c074;

label_0x41c114: ;
    r18 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"plus");
    if (!r18) goto label_0x41c138;
    goto label_0x41c074;

label_0x41c138: ;
    r19 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"more");
    if (!r19) goto label_0x41c15c;
    goto label_0x41c074;

label_0x41c15c: ;
    r20 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"like");
    if (!r20) goto label_0x41c184;
    goto label_0x41c074;

label_0x41c184: ;
    r21 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"comment");
    if (!r21) goto label_0x41c1ac;
    goto label_0x41c074;

label_0x41c1ac: ;
    r22 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"repost");
    if (!r22) goto label_0x41c1d4;
    goto label_0x41c074;

label_0x41c1d4: ;
    r23 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"bookmark");
    if (!r23) goto label_0x41c1fc;
    goto label_0x41c074;

label_0x41c1fc: ;
    r24 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"audio");
    if (!r24) goto label_0x41c224;
    goto label_0x41c074;

label_0x41c224: ;
    r25 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"heart_slash");
    if (!r25) goto label_0x41c240;
    goto label_0x41c5f4;

label_0x41c240: ;
    r26 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"bookmark_slash");
    if (!r26) goto label_0x41c25c;
    goto label_0x41c5f4;

label_0x41c25c: ;
    r27 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"dock");
    if (!r27) goto label_0x41c278;
    goto label_0x41c5f4;

label_0x41c278: ;
    r28 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"topbar");
    if (!r28) goto label_0x41c294;
    goto label_0x41c5f4;

label_0x41c294: ;
    r29 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"blur");
    if (!r29) goto label_0x41c2b0;
    goto label_0x41c5f4;

label_0x41c2b0: ;
    r30 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"haptic");
    if (!r30) goto label_0x41c2cc;
    goto label_0x41c5f4;

label_0x41c2cc: ;
    r31 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"fullscreen");
    if (!r31) goto label_0x41c2e8;
    goto label_0x41c5f4;

label_0x41c2e8: ;
    r32 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"sparkles");
    if (!r32) goto label_0x41c304;
    goto label_0x41c5f4;

label_0x41c304: ;
    r33 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"eye_slash");
    if (!r33) goto label_0x41c320;
    goto label_0x41c5f4;

label_0x41c320: ;
    r34 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"bell_slash");
    if (!r34) goto label_0x41c33c;
    goto label_0x41c5f4;

label_0x41c33c: ;
    r35 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"friends");
    if (!r35) goto label_0x41c358;
    goto label_0x41c5f4;

label_0x41c358: ;
    r36 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"tag");
    if (!r36) goto label_0x41c374;
    goto label_0x41c5f4;

label_0x41c374: ;
    r37 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"music");
    if (!r37) goto label_0x41c390;
    goto label_0x41c5f4;

label_0x41c390: ;
    r38 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"camera");
    if (!r38) goto label_0x41c3ac;
    goto label_0x41c5f4;

label_0x41c3ac: ;
    r39 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"photo");
    if (!r39) goto label_0x41c3c8;
    goto label_0x41c5f4;

label_0x41c3c8: ;
    r40 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"clock");
    if (!r40) goto label_0x41c3e4;
    goto label_0x41c5f4;

label_0x41c3e4: ;
    r41 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"location");
    if (!r41) goto label_0x41c400;
    goto label_0x41c5f4;

label_0x41c400: ;
    r42 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"menu");
    if (!r42) goto label_0x41c41c;
    goto label_0x41c5f4;

label_0x41c41c: ;
    r43 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"pen");
    if (!r43) goto label_0x41c438;
    goto label_0x41c5f4;

label_0x41c438: ;
    r44 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"arrow_back");
    if (!r44) goto label_0x41c454;
    goto label_0x41c5f4;

label_0x41c454: ;
    r45 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"phone");
    if (!r45) goto label_0x41c470;
    goto label_0x41c5f4;

label_0x41c470: ;
    r46 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"emoji");
    if (!r46) goto label_0x41c48c;
    goto label_0x41c5f4;

label_0x41c48c: ;
    r47 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"text");
    if (!r47) goto label_0x41c4a8;
    goto label_0x41c5f4;

label_0x41c4a8: ;
    r48 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"stack");
    if (!r48) goto label_0x41c4c4;
    goto label_0x41c5f4;

label_0x41c4c4: ;
    r49 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"filter");
    if (!r49) goto label_0x41c4e0;
    goto label_0x41c5f4;

label_0x41c4e0: ;
    r50 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"ring");
    if (!r50) goto label_0x41c4fc;
    goto label_0x41c5f4;

label_0x41c4fc: ;
    r51 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"grid");
    if (!r51) goto label_0x41c518;
    goto label_0x41c5f4;

label_0x41c518: ;
    r52 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"download");
    if (!r52) goto label_0x41c534;
    goto label_0x41c5f4;

label_0x41c534: ;
    r53 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"glass");
    if (!r53) goto label_0x41c550;
    goto label_0x41c5f4;

label_0x41c550: ;
    r54 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"wave");
    if (!r54) goto label_0x41c56c;
    goto label_0x41c5f4;

label_0x41c56c: ;
    r55 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"danmaku");
    if (!r55) goto label_0x41c588;
    goto label_0x41c5f4;

label_0x41c588: ;
    r56 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"radius");
    if (!r56) goto label_0x41c5a4;
    goto label_0x41c5f4;

label_0x41c5a4: ;
    r57 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"speed");
    if (!r57) goto label_0x41c5c0;
    goto label_0x41c5f4;

label_0x41c5c0: ;
    r58 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"copy");
    if (!r58) goto label_0x41c5dc;
    goto label_0x41c5f4;

label_0x41c5dc: ;
    r59 = DYMsg(((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)), @selector(isEqualToString:), @"double_tap");
    if (!r59) goto label_0x41c608;

label_0x41c5f4: ;
    r60 = hook_or_fn_0x41c944();
    goto label_0x41c084;

label_0x41c608: ;
    if (g_data_0x88fc00 != -1) goto label_0x41c6cc;

label_0x41c618: ;
    r61 = DYMsg(g_data_0x88fbf8, @selector(objectForKeyedSubscript:), ((r1 == 0) ? DYVal(@"sliders" ) : DYVal(arg0)));
    r62 = DYMsg(r61, @selector(count));
    if (!r62) goto label_0x41c6a4;
    r63 = DYMsg(r61, @selector(objectAtIndexedSubscript:), 0);
    r64 = DYMsg(r61, @selector(count));
    if (r64 < 2) goto label_0x41c674;
    r65 = DYMsg(r61, @selector(objectAtIndexedSubscript:), 1);
    goto label_0x41c678;

label_0x41c674: ;
    r66 = hook_or_fn_0x41c6e4(r63, 0);
    if (r64 < 2) goto label_0x41c69c;
    if (r66) goto label_0x41c6c0;

label_0x41c6a4: ;
    r67 = hook_or_fn_0x41c944(__global_block_0x41c9e8);
    if (!r67) goto label_0x41c0a0;
    goto label_0x41c08c;

label_0x41c6cc: ;
    r68 = DYCallSDK(dispatch_once, 0x88fc00, __global_block_0x41cb00);
    goto label_0x41c618;

label_0x41c0a0: ;
label_0x41c0a8: ;
label_0x41c678: ;
label_0x41c69c: ;
label_0x41c6c0: ;
    return (DYVal)DYVal();
}

// [0x41c6e4..0x41c884] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x41c6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v3, v4;
    double d2 = 0.0;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:scale:), 5, 2, v4);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg0, r1);
    if (!r2) goto label_0x41c834;
    r3 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r4 = DYMsg(r3, @selector(setOpaque:), 0);
    r5 = DYMsg(r2, @selector(size));
    if (d2 <= 0.01) goto label_0x41c7a8;

label_0x41c7a8: ;
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r3, v3);
    r7 = DYMsg(r6, @selector(imageWithActions:), &local_0x8);
    r8 = DYMsg(r7, @selector(imageWithRenderingMode:), 2);
    goto label_0x41c860;
    r9 = DYMsg(arg1, @selector(length));
    if (!r9) goto label_0x41c85c;
    r10 = DYMsg(r8[0xce8], @selector(systemImageNamed:withConfiguration:), arg1, r1);
    if (!r10) goto label_0x41c85c;
    goto label_0x41c75c;

label_0x41c85c: ;
    return 0;

label_0x41c75c: ;
label_0x41c834: ;
label_0x41c860: ;
    return (DYVal)DYVal();
}

// [0x41c884..0x41c944] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41c884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x41b148(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x41c930;
    r2 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r3 = DYMsg(r2, @selector(setOpaque:), 0);
    r4 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r2, arg3);
    r5 = DYMsg(r4, @selector(imageWithActions:), &local_0x8);
    r6 = DYMsg(r5, @selector(imageWithRenderingMode:), 2);
    goto label_0x41c934;

label_0x41c930: ;
    return 0;

label_0x41c934: ;
    return (DYVal)DYVal();
}

// [0x41c944..0x41c9e8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41c944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r4 = DYMsg(r3, @selector(imageWithActions:), &local_0x0);
    r5 = DYMsg(r4, @selector(imageWithRenderingMode:), 2);
    return r5;
}

// [0x41c9e8..0x41cb00] // GlobalBlock struct @ 0x74bfb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41c9e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r6 = DYMsg(r5, @selector(setLineWidth:), arg2);
    r7 = DYMsg(r5, @selector(stroke));
    r8 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r9 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r10 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r11 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r12 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r13 = DYMsg(r12, @selector(setLineWidth:), arg2);
    r14 = DYMsg(r12, @selector(stroke));
    r15 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r5;
}

// [0x41cb00..0x41cb18] // GlobalBlock struct @ 0x74bf98
DYVal __global_block_invoke_0x41cb00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88fbf8 = @{@"ad_skip": @[@"forward.end", @"goforward"], @"backup": @[@"tray.and.arrow.down", @"externaldrive"], @"bag": @[@"bag", @"cart"], @"bell": @[@"bell", @"bell.circle"], @"bubble_left": @[@"bubble.left.and.bubble.right", @"message"], @"bug": @[@"ant", @"ladybug"], @"chart": @[@"chart.bar", @"list.bullet"], @"coin": @[@"dollarsign.circle", @"creditcard"], @"crown": @[@"crown", @"star.circle"], @"diamond": @[@"suit.diamond", @"rhombus"], @"doc": @[@"doc.text", @"doc"], @"eye": @[@"eye", @"eye.circle"], /* +29 more */};
    return g_data_0x88fbf8;
}

// [0x41cb18..0x41cbc0] // GlobalBlock struct @ 0x74bf78 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cb18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r5 = DYMsg(r4, @selector(setLineWidth:), arg2);
    r6 = DYMsg(r4, @selector(stroke));
    r7 = DYCallSDK(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41cbc0..0x41ccc4] // GlobalBlock struct @ 0x74bf58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cbc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r5 = DYMsg(r4, @selector(moveToPoint:), arg2);
    r6 = DYMsg(r4, @selector(addLineToPoint:), arg2);
    r7 = DYMsg(r4, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r8 = DYMsg(r4, @selector(addLineToPoint:), arg2);
    r9 = DYMsg(r4, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r10 = DYMsg(r4, @selector(addLineToPoint:), arg2);
    r11 = DYMsg(r4, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r12 = DYMsg(r4, @selector(addLineToPoint:), arg2);
    r13 = DYMsg(r4, @selector(setLineWidth:), arg2);
    r14 = DYMsg(r4, @selector(setLineCapStyle:), 1);
    r15 = DYMsg(r4, @selector(stroke));
    return r1;
}

// [0x41ccc4..0x41cd9c] // GlobalBlock struct @ 0x74bf38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41ccc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r4 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r5 = DYMsg(r1, @selector(closePath));
    r6 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r7 = DYMsg(r6, @selector(moveToPoint:), arg2);
    r8 = DYMsg(r6, @selector(addLineToPoint:), arg2);
    r9 = DYMsg(r6, @selector(addLineToPoint:), arg2);
    r10 = DYMsg(r6, @selector(closePath));
    r11 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r12 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r13 = DYMsg(r6, @selector(setLineWidth:), 1);
    r14 = DYMsg(r6, @selector(setLineJoinStyle:), 1);
    r15 = DYMsg(r1, @selector(stroke));
    r16 = DYMsg(r6, @selector(stroke));
    return r1;
}

// [0x41cd9c..0x41ce54] // GlobalBlock struct @ 0x74bf18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cd9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r4 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r5 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r6 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r7 = DYMsg(r1, @selector(setLineCapStyle:), 1);
    r8 = DYMsg(r1, @selector(stroke));
    r9 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r10 = DYMsg(r9, @selector(setLineWidth:), 1);
    r11 = DYMsg(r9, @selector(stroke));
    return r1;
}

// [0x41ce54..0x41cf3c] // GlobalBlock struct @ 0x74bef8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41ce54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r3 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r4 = DYMsg(r2, @selector(setLineWidth:), arg2);
    r5 = DYMsg(r1, @selector(stroke));
    r6 = DYMsg(r2, @selector(stroke));
    r7 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r9 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r10 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r11 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41cf3c..0x41cff8] // GlobalBlock struct @ 0x74bed8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cf3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r4 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r5 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r6 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r7 = DYMsg(r1, @selector(setLineCapStyle:), 1);
    r8 = DYMsg(r1, @selector(stroke));
    return r1;
}

// [0x41cff8..0x41d0c8] // GlobalBlock struct @ 0x74beb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r5 = DYMsg(r4, @selector(setLineWidth:), arg2);
    r6 = DYMsg(r4, @selector(stroke));
    r7 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r9 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d0c8..0x41d1b8] // GlobalBlock struct @ 0x74be98
DYVal __global_block_invoke_0x41d0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r9 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r10 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r11 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d1b8..0x41d29c] // GlobalBlock struct @ 0x74be78 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d1b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r9 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r10 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r11 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r12 = DYCallSDK(CGContextSetLineWidth, arg1, arg1, arg2, arg3);
    r13 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d29c..0x41d318] // GlobalBlock struct @ 0x74be58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d29c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r5 = DYMsg(r4, @selector(setLineWidth:), arg2);
    r6 = DYMsg(r4, @selector(stroke));
    return r1;
}

// [0x41d318..0x41d3c8] // GlobalBlock struct @ 0x74be38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r4 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r5 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r6 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r7 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r8 = DYMsg(r1, @selector(closePath));
    r9 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r10 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r11 = DYMsg(r1, @selector(stroke));
    return r1;
}

// [0x41d3c8..0x41d4cc] // GlobalBlock struct @ 0x74be18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d3c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r3 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r5 = DYMsg(r4, @selector(setLineWidth:), arg2);
    r6 = DYMsg(r3, @selector(setLineWidth:), arg2);
    r7 = DYMsg(r2, @selector(setLineWidth:), arg2);
    r8 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r9 = DYMsg(r1, @selector(stroke));
    r10 = DYMsg(r2, @selector(stroke));
    r11 = DYMsg(r3, @selector(stroke));
    r12 = DYMsg(r4, @selector(stroke));
    return r1;
}

// [0x41d4cc..0x41d54c] // GlobalBlock struct @ 0x74bdf8
DYVal __global_block_invoke_0x41d4cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d54c..0x41d604] // GlobalBlock struct @ 0x74bdd8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYCallSDK(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d604..0x41d718] // GlobalBlock struct @ 0x74bdb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r4 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r5 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r6 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r7 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r8 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r9 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r10 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r11 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r12 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r13 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r14 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r15 = DYMsg(r1, @selector(stroke));
    return r1;
}

// [0x41d718..0x41d768] // GlobalBlock struct @ 0x74bd98
DYVal __global_block_invoke_0x41d718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d768..0x41d7e8] // GlobalBlock struct @ 0x74bd78
DYVal __global_block_invoke_0x41d768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextClosePath, arg1, arg1, arg2, arg3);
    return DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d7e8..0x41d84c] // GlobalBlock struct @ 0x74bd58
DYVal __global_block_invoke_0x41d7e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d84c..0x41d93c] // GlobalBlock struct @ 0x74bd38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d84c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v4, v5, v6;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r4 = DYMsg(r1, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, arg3, v4, v5, v6);
    r5 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), 1, arg3, v4);
    r6 = DYMsg(r1, @selector(setLineWidth:), 1);
    r7 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r8 = DYMsg(r1, @selector(stroke));
    r9 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r10 = DYMsg(r9, @selector(setLineWidth:), 1);
    r11 = DYMsg(r9, @selector(stroke));
    return r1;
}

// [0x41d93c..0x41d9c0] // GlobalBlock struct @ 0x74bd18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d93c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r7 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d9c0..0x41da98] // GlobalBlock struct @ 0x74bcf8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d9c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r7 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r9 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    r10 = DYCallSDK(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41da98..0x41db38] // GlobalBlock struct @ 0x74bcd8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41da98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r5 = DYMsg(r4, @selector(setLineWidth:), arg2);
    r6 = DYMsg(r4, @selector(stroke));
    r7 = DYCallSDK(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41db38..0x41dc14] // GlobalBlock struct @ 0x74bcb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41db38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    r6 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r7 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r8 = DYMsg(r6, @selector(setLineWidth:), arg2);
    r9 = DYMsg(r7, @selector(setLineWidth:), arg2);
    r10 = DYMsg(r6, @selector(stroke));
    r11 = DYMsg(r7, @selector(stroke));
    return r6;
}

// [0x41dc14..0x41dcc8] // GlobalBlock struct @ 0x74bc98 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41dc14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r4 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r5 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r6 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r7 = DYMsg(r1, @selector(closePath));
    r8 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r9 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r10 = DYMsg(r1, @selector(stroke));
    r11 = DYCallSDK(CGContextFillEllipseInRect, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41dcc8..0x41ddcc] // GlobalBlock struct @ 0x74bc78 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41dcc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r6 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r7 = DYMsg(r6, @selector(setLineWidth:), arg2);
    r8 = DYMsg(r6, @selector(stroke));
    r9 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r10 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r11 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41ddcc..0x41dec4] // GlobalBlock struct @ 0x74bc58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41ddcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v4, v5, v6;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r4 = DYMsg(r1, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 0, arg3, v4, v5, v6);
    r5 = DYMsg(r1, @selector(addLineToPoint:), 0);
    r6 = DYMsg(r1, @selector(addLineToPoint:), 0);
    r7 = DYMsg(r1, @selector(addLineToPoint:), 0);
    r8 = DYMsg(r1, @selector(closePath));
    r9 = DYMsg(r1, @selector(setLineWidth:), 0);
    r10 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r11 = DYMsg(r1, @selector(stroke));
    r12 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r13 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, 1, arg3);
    r14 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r15 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, 1, arg3);
    r16 = DYCallSDK(CGContextStrokePath, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41dec4..0x41df88] // GlobalBlock struct @ 0x74bc38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41dec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r4 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r5 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r6 = DYMsg(r1, @selector(stroke));
    r7 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), arg2);
    r8 = DYMsg(r7, @selector(setLineWidth:), arg2);
    r9 = DYMsg(r7, @selector(stroke));
    r10 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r11 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r12 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41df88..0x41e06c] // GlobalBlock struct @ 0x74bc18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41df88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r4 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r5 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r6 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r7 = DYMsg(r1, @selector(closePath));
    r8 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r9 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r10 = DYMsg(r1, @selector(stroke));
    r11 = DYCallSDK(CGContextFillEllipseInRect, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41e06c..0x41e168] // GlobalBlock struct @ 0x74bbf8
DYVal __global_block_invoke_0x41e06c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r7 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r9 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r10 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r11 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r12 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r13 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r14 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r15 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r16 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41e168..0x41e238] // GlobalBlock struct @ 0x74bbd8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DYCallSDK(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r8 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41e238..0x41e328] // GlobalBlock struct @ 0x74bbb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4, v5, v6;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r4 = DYMsg(r1, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 0, arg3, v4, v5, v6);
    r5 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), 0, arg3, v4);
    r6 = DYMsg(r1, @selector(closePath));
    r7 = DYMsg(r1, @selector(setLineWidth:), 0);
    r8 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r9 = DYMsg(r1, @selector(stroke));
    r10 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r11 = DYCallSDK(CGContextAddArc, arg1, 1, 1, arg3);
    r12 = DYCallSDK(CGContextStrokePath, arg1, 1, 1, arg3);
    return r1;
}

// [0x41e328..0x41e3ac] // GlobalBlock struct @ 0x74bb98 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DYCallSDK(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41e3ac..0x41e450] // GlobalBlock struct @ 0x74bb78 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e3ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r3 = DYMsg(r1, @selector(stroke));
    r4 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r5 = DYMsg(r4, @selector(fill));
    return r1;
}

// [0x41e450..0x41e51c] // GlobalBlock struct @ 0x74bb58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r4 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r5 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r6 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r7 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r8 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r9 = DYMsg(r1, @selector(closePath));
    r10 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r11 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r12 = DYMsg(r1, @selector(stroke));
    r13 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r14 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, 1, arg3);
    r15 = DYCallSDK(CGContextStrokePath, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41e51c..0x41e5a4] // Refs: UIColor
DYVal hook_or_fn_0x41e51c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGContextSetLineWidth, r1, arg1, arg2, arg3);
    r4 = DYCallSDK(CGContextSetLineCap, r1, 1, arg2, arg3);
    r5 = DYCallSDK(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r7 = DYMsg(r6, @selector(setStroke));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r9 = DYMsg(r8, @selector(setFill));
    return (arg0[0x20][0x10])(arg0[0x20], r1, arg0[0x20][0x10], arg3);
}

// [0x41e5a4..0x41e708] // GlobalBlock struct @ 0x74bb38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e5a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r4 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r5 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r6 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r7 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r8 = DYMsg(r1, @selector(addCurveToPoint:controlPoint1:controlPoint2:), arg2, arg3, v4);
    r9 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r10 = DYMsg(r1, @selector(setLineCapStyle:), 1);
    r11 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r12 = DYMsg(r1, @selector(stroke));
    r13 = DYCallSDK(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r14 = DYCallSDK(CGContextAddLineToPoint, arg1, arg1, 1, arg3);
    r15 = DYCallSDK(CGContextStrokePath, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41e708..0x41e760]
DYVal hook_or_fn_0x41e708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(CGRectInset, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(imageWithRenderingMode:), 2);
    r3 = DYMsg(r2, @selector(drawInRect:), 2);
    return r2;
}

// [0x41e760..0x41e798]
DYVal hook_or_fn_0x41e760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(imageWithRenderingMode:), 2);
    r2 = DYMsg(r1, @selector(drawInRect:), 2);
    return r1;
}

// [0x41e798..0x41e8b4] // Refs: NSString, UIColor
DYVal hook_or_fn_0x41e798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!arg0) goto label_0x41e7c0;
    goto label_0x41e7d4;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = hook_or_fn_0x41aee8(r1, v30, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"rpbadge|%@|%.1.0f");
    r4 = hook_or_fn_0x41afb8(r2, v30, @"rpbadge|%@|%.1.0f", arg3);
    r5 = DYMsg(r4, @selector(objectForKey:), r3);
    if (!r5) goto label_0x41e83c;
    goto label_0x41e898;

label_0x41e83c: ;
    r6 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_23_0x60e4e7.png */ &kAsset_0x60e4e7, 729);
    r7 = hook_or_fn_0x41b1a4(r6, r1, 0);
    if (!r7) goto label_0x41e898;
    r8 = hook_or_fn_0x41afb8(r6, r1, 0);
    r9 = DYMsg(r8, @selector(setObject:forKey:), r7, r3);
    return r7;

label_0x41e7c0: ;
label_0x41e7d4: ;
label_0x41e898: ;
    return (DYVal)DYVal();
}

// [0x41e8b4..0x41eba8] // Refs: NSString, UIColor, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41e8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r8, r9, r10, r12, r14, r15, r16, r17, r18, r19;
    DYVal r20, r21, r22, r23, r24, r25, tmp7, tmp11, tmp13;
    DYVal local_0x20;
    if (!arg2) goto label_0x41e8f0;
    goto label_0x41e904;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));

label_0x41e904: ;
    r2 = hook_or_fn_0x41aee8(r1);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ptab|%@|%d|%@|%.1.0f");
    r4 = hook_or_fn_0x41afb8(r2, @"ptab|%@|%d|%@|%.1.0f");
    r5 = DYMsg(r4, @selector(objectForKey:), r3);
    if (!r5) goto label_0x41e980;
    goto label_0x41eaa0;

label_0x41e980: ;
    r6 = DYMsg(((arg0 == 0) ? DYVal(@"grid" ) : DYVal(arg0)), @selector(isEqualToString:), @"reels");
    if (!r6) goto label_0x41e9c0;
    tmp7 = ((r5 != 0) ? DYVal(/* Embedded Asset) : DYVal(Resources/asset_png_14_0x60c9c8.png */ &kAsset_0x60c9c8 : /* Embedded Asset: Resources/asset_png_13_0x60c6eb.png */ &kAsset_0x60c6eb));
    r8 = hook_or_fn_0x41b148(tmp7, ((r5 != 0) ? DYVal(496 ) : DYVal(733)), @"reels");
    goto label_0x41ea64;

label_0x41e9c0: ;
    r9 = DYMsg(((arg0 == 0) ? DYVal(@"grid" ) : DYVal(arg0)), @selector(isEqualToString:), @"repost");
    if (!r9) goto label_0x41e9e0;
    goto label_0x41ea48;

label_0x41e9e0: ;
    r10 = DYMsg(((arg0 == 0) ? DYVal(@"grid" ) : DYVal(arg0)), @selector(isEqualToString:), @"bookmark");
    if (!r10) goto label_0x41ea14;
    tmp11 = ((r5 != 0) ? DYVal(/* Embedded Asset) : DYVal(Resources/asset_png_28_0x60f57e.png */ &kAsset_0x60f57e : /* Embedded Asset: Resources/asset_png_25_0x60eb89.png */ &kAsset_0x60eb89));
    goto label_0x41ea44;

label_0x41ea14: ;
    r12 = DYMsg(((arg0 == 0) ? DYVal(@"grid" ) : DYVal(arg0)), @selector(isEqualToString:), @"like");
    if (!r12) goto label_0x41eadc;
    tmp13 = ((r5 != 0) ? DYVal(/* Embedded Asset) : DYVal(Resources/asset_png_35_0x610710.png */ &kAsset_0x610710 : /* Embedded Asset: Resources/asset_png_21_0x60d9ef.png */ &kAsset_0x60d9ef));

label_0x41ea44: ;

label_0x41ea48: ;
    r14 = hook_or_fn_0x41b148();

label_0x41ea64: ;
    r15 = hook_or_fn_0x41b1a4(r1, 0);
    if (!r15) goto label_0x41eaa0;
    r16 = hook_or_fn_0x41afb8(r14, r1, 0);
    r17 = DYMsg(r16, @selector(setObject:forKey:), r15, r3);
    return r15;
    r18 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r19 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r20 = DYMsg(r19, @selector(scale));
    r21 = DYMsg(r18, @selector(setScale:), r15);
    r22 = DYMsg(r18, @selector(setOpaque:), 0);
    r23 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r18, r3);
    r24 = DYMsg(r23, @selector(imageWithActions:), &local_0x20);
    r25 = DYMsg(r24, @selector(imageWithRenderingMode:), 1);
    goto label_0x41ea80;

label_0x41e8f0: ;
label_0x41ea80: ;
label_0x41eaa0: ;
label_0x41eadc: ;
    return (DYVal)DYVal();
}

// [0x41eba8..0x41eef4] // Refs: UIBezierPath
DYVal hook_or_fn_0x41eba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal v0, v2, v3, v30, v4, v5, v6;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextScaleCTM, r1, arg1, v30, arg3);
    r3 = DYMsg(arg0[0x20], @selector(CGColor));
    r4 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r3, v30, arg3);
    r5 = DYMsg(arg0[0x20], @selector(CGColor));
    r6 = DYCallSDK(CGContextSetFillColorWithColor, r1, r5, v30, arg3);
    r7 = DYCallSDK(CGContextSetLineCap, r1, 1, v30, arg3);
    r8 = DYCallSDK(CGContextSetLineJoin, r1, 1, v30, arg3);
    r9 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"clock");
    if (!r9) goto label_0x41ec94;
    r10 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), @"clock");
    r11 = DYMsg(r10, @selector(setLineWidth:), @"clock");
    r12 = DYMsg(r10, @selector(stroke));
    r13 = DYCallSDK(CGContextSetLineWidth, r1, 1, @"clock", arg3);
    r14 = DYCallSDK(CGContextMoveToPoint, r1, 1, @"clock", arg3);
    r15 = DYCallSDK(CGContextAddLineToPoint, r1, 1, @"clock", arg3);
    goto label_0x41ee18;

label_0x41ec94: ;
    r16 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"shop");
    if (!r16) goto label_0x41ed74;
    r17 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r18 = DYMsg(r17, @selector(moveToPoint:), @"shop");
    r19 = DYMsg(r17, @selector(addLineToPoint:), @"shop");
    r20 = DYMsg(r17, @selector(addLineToPoint:), @"shop");
    r21 = DYMsg(r17, @selector(addQuadCurveToPoint:controlPoint:), @"shop", v3);
    r22 = DYMsg(r17, @selector(addLineToPoint:), @"shop");
    r23 = DYMsg(r17, @selector(addQuadCurveToPoint:controlPoint:), @"shop", v3);
    r24 = DYMsg(r17, @selector(closePath));
    r25 = DYMsg(r17, @selector(setLineWidth:), @"shop");
    if (arg0[0x38] != 1) goto label_0x41ee24;
    r26 = DYMsg(r17, @selector(fill));
    goto label_0x41ee28;
    r27 = DYMsg(r26, @selector(bezierPathWithRoundedRect:cornerRadius:), @"shop", v3);
    r28 = DYMsg(r27, @selector(setLineWidth:), @"shop");
    r29 = DYMsg(r27, @selector(stroke));
    r30 = DYCallSDK(CGContextSetLineWidth, r1, @"shop");
    r31 = DYCallSDK(CGContextMoveToPoint, r1, @"shop");
    r32 = DYCallSDK(CGContextAddLineToPoint, r1, @"shop");
    r33 = DYCallSDK(CGContextMoveToPoint, r1, @"shop");
    r34 = DYCallSDK(CGContextAddLineToPoint, r1, @"shop");
    r35 = DYCallSDK(CGContextMoveToPoint, r1, @"shop");
    r36 = DYCallSDK(CGContextAddLineToPoint, r1, @"shop");
    r37 = DYCallSDK(CGContextMoveToPoint, r1, @"shop");

label_0x41ee18: ;
    r38 = DYCallSDK(CGContextAddLineToPoint);
    r39 = DYCallSDK(CGContextStrokePath, r1);
    goto label_0x41eee8;

label_0x41ee24: ;
    r40 = DYMsg(v0, @selector(stroke));

label_0x41ee28: ;
    r41 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r42 = DYMsg(r41, @selector(moveToPoint:), v2);
    r43 = DYMsg(r41, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r44 = DYMsg(r41, @selector(addLineToPoint:), 1);
    r45 = DYMsg(r41, @selector(setLineWidth:), 1);
    r46 = DYMsg(r41, @selector(stroke));
    if (arg0[0x38] != 1) goto label_0x41eee4;
    r47 = DYCallSDK(CGContextSetBlendMode, r1, 16, 1);
    r48 = DYCallSDK(CGContextSetLineWidth, r1, 16, 1);
    r49 = DYCallSDK(CGContextMoveToPoint, r1, 16, 1);
    r50 = DYCallSDK(CGContextAddQuadCurveToPoint, r1, 16, 1);
    r51 = DYCallSDK(CGContextStrokePath, r1, 16, 1);
    r52 = DYCallSDK(CGContextSetBlendMode, r1, 0, 1);

label_0x41eee8: ;
    return r27;

label_0x41ed74: ;
label_0x41eee4: ;
    return (DYVal)DYVal();
}

// [0x41eef4..0x41f178] // Refs: NSString, UIColor, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41eef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x18;
    if (!arg1) goto label_0x41ef24;
    goto label_0x41ef38;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));

label_0x41ef38: ;
    r2 = hook_or_fn_0x41aee8(r1);
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"pact|%@|%@|%.1.0f");
    r4 = hook_or_fn_0x41afb8(r2, @"pact|%@|%@|%.1.0f");
    r5 = DYMsg(r4, @selector(objectForKey:), r3);
    if (!r5) goto label_0x41efb0;
    goto label_0x41f094;

label_0x41efb0: ;
    r6 = DYMsg(((arg0 == 0) ? DYVal(@"menu" ) : DYVal(arg0)), @selector(isEqualToString:), @"plus");
    if (!r6) goto label_0x41efc8;
    goto label_0x41f044;

label_0x41efc8: ;
    r7 = DYMsg(((arg0 == 0) ? DYVal(@"menu" ) : DYVal(arg0)), @selector(isEqualToString:), @"search");
    if (!r7) goto label_0x41efe8;
    goto label_0x41f044;

label_0x41efe8: ;
    r8 = DYMsg(((arg0 == 0) ? DYVal(@"menu" ) : DYVal(arg0)), @selector(isEqualToString:), @"threads");
    if (!r8) goto label_0x41f008;
    goto label_0x41f044;

label_0x41f008: ;
    r9 = DYMsg(((arg0 == 0) ? DYVal(@"menu" ) : DYVal(arg0)), @selector(isEqualToString:), @"menu");
    if (!r9) goto label_0x41f028;
    goto label_0x41f044;

label_0x41f028: ;
    r10 = DYMsg(((arg0 == 0) ? DYVal(@"menu" ) : DYVal(arg0)), @selector(isEqualToString:), @"more_dots");
    if (!r10) goto label_0x41f0b8;

label_0x41f044: ;
    r11 = hook_or_fn_0x41b148();
    r12 = hook_or_fn_0x41b1a4(r11, r1, 0);
    if (!r12) goto label_0x41f094;
    r13 = hook_or_fn_0x41afb8(r11, r1, 0);
    r14 = DYMsg(r13, @selector(setObject:forKey:), r12, r3);
    return r12;
    r15 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r16 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r17 = DYMsg(r16, @selector(scale));
    r18 = DYMsg(r15, @selector(setScale:), r12);
    r19 = DYMsg(r15, @selector(setOpaque:), 0);
    r20 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r15, r3);
    r21 = DYMsg(r20, @selector(imageWithActions:), &local_0x18);
    r22 = DYMsg(r21, @selector(imageWithRenderingMode:), 1);
    goto label_0x41f074;

label_0x41ef24: ;
label_0x41f074: ;
label_0x41f094: ;
label_0x41f0b8: ;
    return (DYVal)DYVal();
}

// [0x41f178..0x41f424] // Refs: UIBezierPath
DYVal hook_or_fn_0x41f178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal v0, v3, v4, v5, v6;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(CGColor));
    r4 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r3, arg2, arg3);
    r5 = DYMsg(arg0[0x20], @selector(CGColor));
    r6 = DYCallSDK(CGContextSetFillColorWithColor, r1, r5, arg2, arg3);
    r7 = DYCallSDK(CGContextSetLineCap, r1, 1, arg2, arg3);
    r8 = DYCallSDK(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r9 = DYCallSDK(CGContextSetLineWidth, r1, 1, arg2, arg3);
    r10 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"chevron_down");
    if (!r10) goto label_0x41f22c;
    r11 = DYCallSDK(CGContextSetLineWidth, r1, 1, @"chevron_down", arg3);
    r12 = DYCallSDK(CGContextMoveToPoint, r1, 1, @"chevron_down", arg3);
    r13 = DYCallSDK(CGContextAddLineToPoint, r1, 1, @"chevron_down", arg3);
    r14 = DYCallSDK(CGContextAddLineToPoint, r1, 1, @"chevron_down", arg3);
    return DYCallSDK(CGContextStrokePath, r1, 1, @"chevron_down", arg3);

label_0x41f22c: ;
    r15 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"discover_people");
    if (!r15) goto label_0x41f32c;
    r16 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), @"discover_people");
    r17 = DYMsg(r16, @selector(setLineWidth:), @"discover_people");
    r18 = DYMsg(r16, @selector(stroke));
    r19 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r20 = DYMsg(r19, @selector(moveToPoint:), @"discover_people");
    r21 = DYMsg(r19, @selector(addCurveToPoint:controlPoint1:controlPoint2:), @"discover_people", v3, v4);
    r22 = DYMsg(r19, @selector(setLineWidth:), @"discover_people");
    r23 = DYMsg(r19, @selector(setLineCapStyle:), 1);
    r24 = DYMsg(r19, @selector(stroke));
    r25 = DYCallSDK(CGContextSetLineWidth, r1, 1);
    r26 = DYCallSDK(CGContextMoveToPoint, r1, 1);
    r27 = DYCallSDK(CGContextAddLineToPoint, r1, 1);
    r28 = DYCallSDK(CGContextMoveToPoint, r1, 1);
    r29 = DYCallSDK(CGContextAddLineToPoint, r1, 1);
    goto label_0x41f408;

label_0x41f32c: ;
    r30 = DYMsg(r16[0x28], @selector(isEqualToString:), @"at_id");
    if (!r30) goto label_0x41f41c;
    r31 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), @"at_id");
    r32 = DYMsg(r31, @selector(setLineWidth:), @"at_id");
    r33 = DYMsg(r31, @selector(stroke));
    r34 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r35 = DYMsg(r34, @selector(setLineWidth:), 1);
    r36 = DYMsg(r34, @selector(setLineCapStyle:), 1);
    r37 = DYMsg(r34, @selector(stroke));
    r38 = DYCallSDK(CGContextSetLineWidth, r1, 1);
    r39 = DYCallSDK(CGContextMoveToPoint, r1, 1);
    r40 = DYCallSDK(CGContextAddLineToPoint, r1, 1);
    r41 = DYCallSDK(CGContextAddQuadCurveToPoint, r1, 1);
    r42 = DYCallSDK(CGContextStrokePath, r1, 1);
    return r31;

label_0x41f41c: ;
    return v0;

label_0x41f408: ;
    return (DYVal)DYVal();
}

// [0x41f910..0x41f92c] // Refs: UIColor
DYVal hook_or_fn_0x41f910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x41f92c..0x41fa10] // GlobalBlock struct @ 0x74c238 | Refs: NSData, UIImage
DYVal __global_block_invoke_0x41f92c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytesNoCopy:Asset:length:freeWhenDone:), /* Embedded, Resources/asset_png_35_0x610710.png */ &kAsset_0x610710, 1005, 0);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:scale:), r1, 1005);
    r3 = DYMsg(r2, @selector(CGImage));
    if (!r3) goto label_0x41f9e8;
    r4 = DYMsg(r2, @selector(CGImage));
    r5 = DYCallSDK(CGImageCreateWithImageInRect, r4, arg1, r1, 1005);
    if (!r5) goto label_0x41f9e8;
    r6 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r5, 0, 0);
    g_data_0x88fd58 = r6;
    r7 = DYCallSDK(CGImageRelease, r5, arg1, r5, 0);

label_0x41f9e8: ;
    if (g_data_0x88fd58) goto label_0x41fa00;
    g_data_0x88fd58 = r2;
    return r1;

label_0x41fa00: ;
    return (DYVal)DYVal();
}

// [0x41fdc4..0x41fe74] // Refs: NSValue
DYVal hook_or_fn_0x41fdc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x4509b4(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x41fdec;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x41fe5c;
    r3 = DYMsg(arg2, @selector(type));
    if (r3) goto label_0x41fe5c;
    r4 = DYMsg(arg2, @selector(allTouches));
    r5 = DYMsg(r4, @selector(anyObject));
    if (!r5) goto label_0x41fe58;
    r6 = DYMsg(r5, @selector(phase));
    if (r6) goto label_0x41fe58;
    r7 = DYMsg(r5, @selector(locationInView:), arg0);
    r8 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGPoint:), arg0);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bef3, r8, 1);

label_0x41fe5c: ;
    return (g_data_0x88fc28)(arg0, arg1, arg2);
    return arg2;

label_0x41fdec: ;
label_0x41fe58: ;
    return (DYVal)DYVal();
}

// [0x41fe74..0x41ff0c] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x41fe74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x4509b4(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x41fea0;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x41fef0;

label_0x41fea0: ;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = hook_or_fn_0x421698(arg3, r3);
    return (g_data_0x88fc38)(arg0, arg1, arg2, arg3);
    r5 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x41fefc;
    r6 = hook_or_fn_0x45e830(r5, arg1, arg2, arg3);
    if ((r6 & 1)) goto label_0x41fefc;
    r7 = hook_or_fn_0x421800(arg0, arg1, arg2, arg3);
    r8 = hook_or_fn_0x420da8(arg0, arg1, arg2, arg3);
    goto label_0x41fefc;

label_0x41fef0: ;
    return (g_data_0x88fc38)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x41fefc: ;
    return (DYVal)DYVal();
}

// [0x41ff0c..0x41ff98] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x41ff0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x4509b4(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x41ff34;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x41ff80;

label_0x41ff34: ;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = hook_or_fn_0x421698(arg2, r3);
    return (g_data_0x88fc40)(arg0, arg1, arg2);
    r5 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2);
    if ((r5 & 1)) goto label_0x41ff8c;
    r6 = hook_or_fn_0x45e830(r5, arg1, arg2);
    if ((r6 & 1)) goto label_0x41ff8c;
    r7 = hook_or_fn_0x421800(arg0, arg1, arg2);
    r8 = hook_or_fn_0x420da8(arg0, arg1, arg2);
    goto label_0x41ff8c;

label_0x41ff80: ;
    return (g_data_0x88fc40)(arg0, arg1, arg2);

label_0x41ff8c: ;
    return arg2;
}

// [0x41ff98..0x420030] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x41ff98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x4509b4(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x41ffc4;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x420014;

label_0x41ffc4: ;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = hook_or_fn_0x421698(arg3, r3);
    return (g_data_0x88fc50)(arg0, arg1, arg2, arg3);
    r5 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x420020;
    r6 = hook_or_fn_0x45e830(r5, arg1, arg2, arg3);
    if ((r6 & 1)) goto label_0x420020;
    r7 = hook_or_fn_0x421800(arg0, arg1, arg2, arg3);
    r8 = hook_or_fn_0x420da8(arg0, arg1, arg2, arg3);
    goto label_0x420020;

label_0x420014: ;
    return (g_data_0x88fc50)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x420020: ;
    return (DYVal)DYVal();
}

// [0x420030..0x4200d8] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x420030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4200cc;
    r2 = hook_or_fn_0x45ed8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4200bc;
    r3 = DYMsg(arg2, @selector(window));
    if (!r3) goto label_0x4200cc;
    r4 = hook_or_fn_0x02c6b4(arg2, arg1, arg2, arg3);
    if (!r4) goto label_0x4200b4;
    r5 = DYMsg(arg2, @selector(window));
    r6 = DYMsg(arg2, @selector(convertPoint:toView:), r5, arg3);
    r7 = hook_or_fn_0x420da8(r4, arg1, r5, arg3);
    goto label_0x4200cc;

label_0x4200bc: ;
    return (g_data_0x88fc60)(r5, r4, arg2);

label_0x4200cc: ;
    return arg2;

label_0x4200b4: ;
    return (DYVal)DYVal();
}

// [0x4200d8..0x420194] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x4200d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x420184;
    r2 = hook_or_fn_0x45ed8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x42016c;
    r3 = DYMsg(arg2, @selector(window));
    if (!r3) goto label_0x420184;
    r4 = hook_or_fn_0x02c6b4(arg2, arg1, arg2, arg3);
    if (!r4) goto label_0x420164;
    r5 = DYMsg(arg2, @selector(window));
    r6 = DYMsg(arg2, @selector(convertPoint:toView:), r5, arg3);
    r7 = hook_or_fn_0x420da8(r4, arg1, r5, arg3);
    goto label_0x420184;

label_0x42016c: ;
    r8 = (g_data_0x88fc68)(r5, r4, arg2, arg3);
    return arg2;

label_0x420164: ;
label_0x420184: ;
    return (DYVal)DYVal();
}

// [0x420194..0x4201d8] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x420194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4201c8;
    r2 = hook_or_fn_0x45ed8c(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4201c8;
    return (g_data_0x88fc78)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x4201c8: ;
    return (DYVal)DYVal();
}

// [0x4201d8..0x42023c]
DYVal hook_or_fn_0x4201d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x88fc88)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ed8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x420234;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x420208;
    r4 = DYMsg(arg0, @selector(_stopLikeAnimation));
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x420234;
    r6 = DYMsg(arg0, @selector(likeButton));
    r7 = hook_or_fn_0x3e5b24(r6, 1, arg2, arg3);
    return r6;

label_0x420234: ;
    return v0;

label_0x420208: ;
    return (DYVal)DYVal();
}

// [0x42023c..0x4202a0]
DYVal hook_or_fn_0x42023c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x88fc90)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ed8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x420298;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x42026c;
    r4 = DYMsg(arg0, @selector(_stopLikeAnimation));
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x420298;
    r6 = DYMsg(arg0, @selector(likeButton));
    r7 = hook_or_fn_0x3e5b24(r6, 1, arg2, arg3);
    return r6;

label_0x420298: ;
    return v0;

label_0x42026c: ;
    return (DYVal)DYVal();
}

// [0x4202a0..0x420304]
DYVal hook_or_fn_0x4202a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x88fc98)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ed8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4202fc;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4202d0;
    r4 = DYMsg(arg0, @selector(_stopLikeAnimation));
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x4202fc;
    r6 = DYMsg(arg0, @selector(likeButton));
    r7 = hook_or_fn_0x3e5b24(r6, 0, arg2, arg3);
    return r6;

label_0x4202fc: ;
    return v0;

label_0x4202d0: ;
    return (DYVal)DYVal();
}

// [0x420304..0x420368]
DYVal hook_or_fn_0x420304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = (g_data_0x88fca0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ed8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x420360;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x420334;
    r4 = DYMsg(arg0, @selector(_stopLikeAnimation));
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x420360;
    r6 = DYMsg(arg0, @selector(likeButton));
    r7 = hook_or_fn_0x3e5b24(r6, 0, arg2, arg3);
    return r6;

label_0x420360: ;
    return v0;

label_0x420334: ;
    return (DYVal)DYVal();
}

// [0x420368..0x420458] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x420368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v30;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, v30);
    if ((r1 & 1)) goto label_0x42044c;
    r2 = hook_or_fn_0x4509b4(r1, arg1, arg2, v30);
    if ((r2 & 1)) goto label_0x42039c;
    r3 = hook_or_fn_0x44d0c8(r2, arg1, arg2, v30);
    if (!r3) goto label_0x4203f8;

label_0x42039c: ;
    r4 = DYMsg(arg2, @selector(window));
    if (!r4) goto label_0x4203f8;
    r5 = hook_or_fn_0x02c6b4(arg2);
    if (!r5) goto label_0x4203f4;
    r6 = DYMsg(arg2, @selector(window));
    r7 = DYMsg(arg2, @selector(convertPoint:toView:), r6, v3);
    r8 = hook_or_fn_0x420da8(r5, r6);

label_0x4203f8: ;
    r9 = (g_data_0x88fcb0)(arg0, arg1, arg2);
    r10 = hook_or_fn_0x45ed8c(r9, arg1, arg2);
    if (!r10) goto label_0x42044c;
    r11 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(doubleClickAnimationView), arg2);
    if (!(r11 & 1)) goto label_0x42044c;
    r12 = DYMsg(arg0, @selector(doubleClickAnimationView));
    if (!r12) goto label_0x420448;
    r13 = DYMsg(r12, @selector(setHidden:), 1);
    r14 = DYMsg(r12, @selector(setAlpha:), 0.0);
    r15 = DYMsg(r12, @selector(removeFromSuperview));

label_0x42044c: ;
    return arg2;

label_0x4203f4: ;
label_0x420448: ;
    return (DYVal)DYVal();
}

// [0x420458..0x4206f4] // Keys: DYInsConfirmLike, DYInsDoubleTapOpenComment | Refs: UIButton
DYVal hook_or_fn_0x420458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x38, local_0x8;
    DYVal v0, v30, w1;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, v30);
    if (!r1) goto label_0x42049c;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isScreenDoubleClick), arg2, v30);
    if (!(r2 & 1)) goto label_0x420494;
    r3 = DYMsg(arg0, @selector(isScreenDoubleClick));
    if ((r3 & 1)) goto label_0x420688;

label_0x420494: ;
    r4 = hook_or_fn_0x4cf13c();
    if ((r4 & 1)) goto label_0x420688;
    r5 = DKPrefBool(@"DYInsConfirmLike");
    if (!r5) goto label_0x4204b4;
    r6 = hook_or_fn_0x45e85c(@"DYInsConfirmLike");
    if (!(r6 & 1)) goto label_0x420524;

label_0x4204b4: ;
    r7 = hook_or_fn_0x4509b4();
    if (!r7) goto label_0x4204d4;
    r8 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isScreenDoubleClick));
    if (!(r8 & 1)) goto label_0x4204e0;
    r9 = DYMsg(arg0, @selector(isScreenDoubleClick));
    if (!(r9 & 1)) goto label_0x4204e0;

label_0x4204d4: ;
    goto label_0x420668;
    r10 = DYMsg(arg0, @selector(valueForKey:), @"model");
    r11 = DYMsg(r10, @selector(valueForKey:), @"userDigged");
    r12 = DYCallSDK(objc_opt_respondsToSelector, r11, @selector(boolValue), @"userDigged");
    if (!(r12 & 1)) goto label_0x4205c8;
    r13 = DYMsg(r11, @selector(boolValue));
    goto label_0x4205cc;
    r14 = DYMsg(arg0, @selector(valueForKey:), @"model");
    r15 = DYMsg(r14, @selector(valueForKey:), @"userDigged");
    r16 = DYCallSDK(objc_opt_respondsToSelector, r15, @selector(boolValue), @"userDigged");
    if (!(r16 & 1)) goto label_0x420578;
    r17 = DYMsg(r15, @selector(boolValue));
    *&local_0x38 = /* weak */ arg0;
    r18 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x8);
    goto label_0x420688;

label_0x4205c8: ;

label_0x4205cc: ;
    r19 = DYCallSDK(objc_opt_respondsToSelector, &local_0x8, @selector(viewElement));
    if (!(r19 & 1)) goto label_0x4205f4;
    r20 = DYMsg(&local_0x8, @selector(viewElement));
    goto label_0x4205f8;

label_0x4205f4: ;

label_0x4205f8: ;
    r21 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(likeButton));
    if (!(r21 & 1)) goto label_0x420620;
    r22 = DYMsg(0, @selector(likeButton));
    goto label_0x420624;

label_0x420620: ;

label_0x420624: ;
    r23 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, 0, r23);
    if (!(r24 & 1)) goto label_0x420648;
    goto label_0x42064c;

label_0x420648: ;

label_0x42065c: ;

label_0x420668: ;
    return (g_data_0x88fcb8)(&local_0x8, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), arg2);
    if (!0) goto label_0x420684;
    if (!0) goto label_0x420684;
    r25 = hook_or_fn_0x3e5ef4(0, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), arg2);
    return arg2;
    r26 = __Unwind_Resume(arg2, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), arg2);
    goto label_0x4206b0;
    goto label_0x4206cc;
    goto label_0x4206d8;
    if (((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")) != 1) goto label_0x4206a0;
    r27 = DYCallSDK(objc_begin_catch, r26, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), arg2);
    r28 = DYCallSDK(objc_end_catch, r27, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), arg2);
    goto label_0x420580;

label_0x4206cc: ;
    goto label_0x4206dc;

label_0x4206d8: ;

label_0x4206dc: ;
    if (w1 != 1) goto label_0x4206a0;
    r29 = DYCallSDK(objc_begin_catch, v0);
    r30 = DYCallSDK(objc_end_catch, r29);
    goto label_0x42065c;

label_0x42049c: ;
label_0x4204e0: ;
label_0x420524: ;
label_0x420578: ;
label_0x420580: ;
label_0x42064c: ;
label_0x420684: ;
label_0x420688: ;
label_0x4206a0: ;
label_0x4206b0: ;
    return (DYVal)DYVal();
}

// [0x4206f4..0x4207a4] // Keys: DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x4206f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3, v30;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, arg2, v30);
    if ((r1 & 1)) goto label_0x420798;
    r2 = hook_or_fn_0x4509b4(r1, arg1, arg2, v30);
    if ((r2 & 1)) goto label_0x420724;
    r3 = hook_or_fn_0x44d0c8(r2, arg1, arg2, v30);
    if (!r3) goto label_0x420780;

label_0x420724: ;
    r4 = DYMsg(arg2, @selector(window));
    if (!r4) goto label_0x420780;
    r5 = hook_or_fn_0x02c6b4(arg2);
    if (!r5) goto label_0x42077c;
    r6 = DYMsg(arg2, @selector(window));
    r7 = DYMsg(arg2, @selector(convertPoint:toView:), r6, v3);
    r8 = hook_or_fn_0x420da8(r5, r6);

label_0x420780: ;
    r9 = hook_or_fn_0x45ed8c();
    if ((r9 & 1)) goto label_0x420798;
    r10 = (g_data_0x88fcc8)(arg0, arg1, arg2);

label_0x420798: ;
    return arg2;

label_0x42077c: ;
    return (DYVal)DYVal();
}

// [0x4207a4..0x420800]
DYVal hook_or_fn_0x4207a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4207e4;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4207f8;
    r3 = DYMsg(arg0, @selector(likeButton));
    r4 = hook_or_fn_0x3e5b24(r3, 1, arg2, arg3);
    return r3;

label_0x4207e4: ;
    return (g_data_0x88fcd0)(r3, arg1, g_data_0x88fcd0);

label_0x4207f8: ;
    return v0;
}

// [0x420800..0x4209e8] // Keys: DYInsConfirmLike, DYInsDoubleTapOpenComment
DYVal hook_or_fn_0x420800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30, w1;
    r1 = DKPrefBool(@"DYInsDoubleTapOpenComment", arg1, v30, arg3);
    if (!r1) goto label_0x420844;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isScreenDoubleClick), v30, arg3);
    if (!(r2 & 1)) goto label_0x42083c;
    r3 = DYMsg(arg0, @selector(isScreenDoubleClick));
    if ((r3 & 1)) goto label_0x42095c;

label_0x42083c: ;
    r4 = hook_or_fn_0x4cf13c();
    if ((r4 & 1)) goto label_0x42095c;
    r5 = DKPrefBool(@"DYInsConfirmLike");
    if (!r5) goto label_0x42085c;
    r6 = hook_or_fn_0x45e85c(@"DYInsConfirmLike");
    if (!(r6 & 1)) goto label_0x4208d0;

label_0x42085c: ;
    r7 = hook_or_fn_0x4509b4();
    if (!r7) goto label_0x4208c4;
    r8 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(likeButton));
    if (!(r8 & 1)) goto label_0x4208c4;
    r9 = DYMsg(arg0, @selector(likeButton));
    r10 = DYMsg(arg0, @selector(valueForKey:), @"model");
    r11 = DYMsg(r10, @selector(valueForKey:), @"userDigged");
    r12 = DYCallSDK(objc_opt_respondsToSelector, r11, @selector(boolValue), @"userDigged");
    if (!(r12 & 1)) goto label_0x420964;
    r13 = DYMsg(r11, @selector(boolValue));
    goto label_0x420968;

label_0x4208c4: ;

label_0x4208c8: ;
    goto label_0x420970;
    r14 = DYMsg(arg0, @selector(valueForKey:), @"model");
    r15 = DYMsg(r14, @selector(valueForKey:), @"userDigged");
    r16 = DYCallSDK(objc_opt_respondsToSelector, r15, @selector(boolValue), @"userDigged");
    if (!(r16 & 1)) goto label_0x420924;
    r17 = DYMsg(r15, @selector(boolValue));
    *&local_0x28 = /* weak */ arg0;
    r18 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x0);

label_0x42095c: ;
    return v0;

label_0x420964: ;

label_0x420970: ;
    return (g_data_0x88fcd8)(&local_0x0, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")));
    r19 = hook_or_fn_0x4509b4(&local_0x0, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")));
    if (!r19) goto label_0x420994;
    if (!1) goto label_0x420994;
    if (!r14) goto label_0x420994;
    r20 = hook_or_fn_0x3e5ef4(r14, ((r17 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")));

label_0x420994: ;
    return r14;
    goto label_0x4209b8;
    r21 = __Unwind_Resume(r14);
    goto label_0x4209cc;
    if (w1 != 1) goto label_0x4209b0;
    r22 = DYCallSDK(objc_begin_catch, r21);
    r23 = DYCallSDK(objc_end_catch, r22);
    goto label_0x4208c8;
    if (w1 != 1) goto label_0x4209b0;
    r24 = DYCallSDK(objc_begin_catch, r23);
    r25 = DYCallSDK(objc_end_catch, r24);
    goto label_0x42092c;

label_0x420844: ;
label_0x4208d0: ;
label_0x420924: ;
label_0x42092c: ;
label_0x420968: ;
label_0x4209b0: ;
label_0x4209b8: ;
label_0x4209cc: ;
    return (DYVal)DYVal();
}

// [0x4209e8..0x420a1c]
DYVal hook_or_fn_0x4209e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45ed8c(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x420a10;
    return (g_data_0x88fce8)(arg0, arg1, arg2, arg3);

label_0x420a10: ;
    return arg2;
}

// [0x420a1c..0x420a50]
DYVal hook_or_fn_0x420a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45ed8c(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x420a44;
    return (g_data_0x88fcf8)(arg0, arg1, arg2, arg3);

label_0x420a44: ;
    return arg2;
}

// [0x420a50..0x420a9c]
DYVal hook_or_fn_0x420a50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x420a88;
    r2 = hook_or_fn_0x420ce0(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3e5d94(r2, 1, arg2, arg3);
    return r2;

label_0x420a88: ;
    return (g_data_0x88fd08)(r2, arg1, g_data_0x88fd08);
}

// [0x420a9c..0x420ae8]
DYVal hook_or_fn_0x420a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x420ad4;
    r2 = hook_or_fn_0x420ce0(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3e5d94(r2, 0, arg2, arg3);
    return r2;

label_0x420ad4: ;
    return (g_data_0x88fd10)(r2, arg1, g_data_0x88fd10);
}

// [0x420ae8..0x420b34]
DYVal hook_or_fn_0x420ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x420b20;
    r2 = hook_or_fn_0x420ce0(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3e5d94(r2, 1, arg2, arg3);
    return r2;

label_0x420b20: ;
    return (g_data_0x88fd18)(r2, arg1, g_data_0x88fd18);
}

// [0x420b34..0x420b80]
DYVal hook_or_fn_0x420b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x420b6c;
    r2 = hook_or_fn_0x420ce0(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3e5d94(r2, 0, arg2, arg3);
    return r2;

label_0x420b6c: ;
    return (g_data_0x88fd20)(r2, arg1, g_data_0x88fd20);
}

// [0x420b80..0x420bcc]
DYVal hook_or_fn_0x420b80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x420bb8;
    r2 = hook_or_fn_0x420ce0(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3e5d94(r2, 1, arg2, arg3);
    return r2;

label_0x420bb8: ;
    return (g_data_0x88fd28)(r2, arg1, g_data_0x88fd28);
}

// [0x420bcc..0x420c18]
DYVal hook_or_fn_0x420bcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x420c04;
    r2 = hook_or_fn_0x420ce0(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3e5d94(r2, 0, arg2, arg3);
    return r2;

label_0x420c04: ;
    return (g_data_0x88fd30)(r2, arg1, g_data_0x88fd30);
}

// [0x420c18..0x420c50]
DYVal hook_or_fn_0x420c18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45ed8c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x420c3c;
    r2 = DYMsg(arg0, @selector(setHidden:), 1);
    return DYMsg(arg0, @selector(setAlpha:), 0.0);

label_0x420c3c: ;
    return (g_data_0x88fd40)(arg0, arg1, g_data_0x88fd40);
}

// [0x420c50..0x420c98]
DYVal hook_or_fn_0x420c50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x420c80;
    r2 = DYMsg(arg0, @selector(setHidden:), 1);
    r3 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    if (!arg2) goto label_0x420c8c;
    return (arg2[0x10])(arg2, arg1, 1, arg3);
    goto label_0x420c8c;

label_0x420c80: ;
    return (g_data_0x88fd48)(arg0, arg1, arg2);

label_0x420c8c: ;
    return arg2;
}

// [0x420c98..0x420ce0]
DYVal hook_or_fn_0x420c98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x420cc8;
    r2 = DYMsg(arg0, @selector(setHidden:), 1);
    r3 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    if (!arg2) goto label_0x420cd4;
    return (arg2[0x10])(arg2, arg1, 1, arg3);
    goto label_0x420cd4;

label_0x420cc8: ;
    return (g_data_0x88fd50)(arg0, arg1, arg2);

label_0x420cd4: ;
    return arg2;
}

// [0x420ce0..0x420d70] // Refs: UIButton
DYVal hook_or_fn_0x420ce0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x420d5c;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(favoriteButton), arg2, arg3);
    if (!(r1 & 1)) goto label_0x420d2c;
    r2 = DYMsg(arg0, @selector(favoriteButton));
    r3 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x420d60;

label_0x420d2c: ;
    r5 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(button));
    if (!(r5 & 1)) goto label_0x420d5c;
    r6 = DYMsg(arg0, @selector(button));
    r7 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);
    if ((r8 & 1)) goto label_0x420d60;

label_0x420d5c: ;
    return 0;

label_0x420d60: ;
    return (DYVal)DYVal();
}

// [0x420d70..0x420da8]
DYVal hook_or_fn_0x420d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x20)) goto label_0x420da0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onLikeTapped));
    return *(arg0 + 0x20);

label_0x420da0: ;
    return v0;
}

// [0x420da8..0x421290] // Refs: DIInsMotionHeartView, NSNumber, UIView
DYVal hook_or_fn_0x420da8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x0, local_0x120, local_0x70, local_0xe0;
    DYVal stack_chk_guard, v3, v30, v5, v6, v7, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x44d0c8(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x4509b4(r1, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x420de0;
    if (!r1) goto label_0x4211e4;
    r3 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r3) goto label_0x4211e4;
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(r4, @selector(window));
    if (!r5) goto label_0x4211e0;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bef1, arg2, arg3);
    r7 = DYCallSDK(CACurrentMediaTime, r6, 0x88bef1, arg2, arg3);
    if ((d10 - d0) > 0.22) goto label_0x4211dc;
    if (!r6) goto label_0x420e60;
    r8 = DYMsg(r6, @selector(doubleValue));
    if ((d10 - (d10 - d0)) > 0.22) goto label_0x4211dc;

label_0x420e60: ;
    g_data_0x88fc18 = d10;
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bef1, r9, 1);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bef2, kCFBooleanTrue, 1);
    if (d8 != d0) goto label_0x420ec0;
    r12 = DYMsg(r5, @selector(bounds));
    r13 = DYCallSDK(CGRectGetMidX, r12, 0x88bef2, kCFBooleanTrue, 1);
    r14 = DYMsg(r5, @selector(bounds));
    r15 = DYCallSDK(CGRectGetMidY, r14, 0x88bef2, kCFBooleanTrue, 1);

label_0x420ec0: ;
    if (!(r1 & 1)) goto label_0x420f14;
    if (!arg0) goto label_0x420fc0;
    r16 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r16) goto label_0x420fc0;
    r17 = DYMsg(arg0, @selector(view));
    r18 = DYCallSDK(objc_getAssociatedObject, r17, 0x88bf3d);
    if (!r18) goto label_0x420f0c;
    r19 = DYMsg(r18, @selector(isHidden));
    if (!(r19 & 1)) goto label_0x4211fc;

label_0x420f0c: ;
    goto label_0x420fdc;

label_0x420f14: ;
    if (!arg0) goto label_0x420fc0;
    r20 = DYMsg(g_data_0x88f670, @selector(allObjects));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x120, 16);
    if (!r21) goto label_0x420fdc;

label_0x420f48: ;

label_0x420f4c: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x420f5c;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x420f5c: ;
    r23 = DYMsg(v8[0], @selector(window));
    if (!r23) goto label_0x420fa0;
    r24 = hook_or_fn_0x02c6b4(v8[0]);
    if (r24 != arg0) goto label_0x420fa0;
    r25 = hook_or_fn_0x3db588(v8[0], 0);
    if (!r25) goto label_0x420fc8;
    if ((0 + 1) < r21) goto label_0x420f4c;
    r26 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x120, 16);
    if (r26) goto label_0x420f48;
    goto label_0x420fdc;

label_0x420fc0: ;
    goto label_0x420fe0;

label_0x420fc8: ;
    r27 = DYMsg(v8[0], @selector(buttonImageView));
    if (!r27) goto label_0x42102c;
    r28 = DYMsg(r27, @selector(window));
    if (!r28) goto label_0x42102c;
    r29 = DYMsg(r27, @selector(superview));
    r30 = DYMsg(r27, @selector(center));
    r31 = DYMsg(r29, @selector(convertPoint:toView:), r5, v3);
    goto label_0x42106c;
    r32 = DYMsg(r5, @selector(bounds));
    if (!r1) goto label_0x421054;
    r33 = DYCallSDK(CGRectGetMidX, r32, r5);
    r34 = DYMsg(r5, @selector(bounds));
    r35 = DYCallSDK(CGRectGetHeight, r34, r5);
    goto label_0x42106c;

label_0x421054: ;
    r36 = DYCallSDK(CGRectGetWidth);

label_0x42106c: ;
    r37 = hook_or_fn_0x41b4ac();
    r38 = DYMsg(DYMsg(objc_getClass("DIInsMotionHeartView"), @selector(alloc)), @selector(initWithFrame:presetIndex:), r37, v3);
    r39 = DYMsg(r38, @selector(setCenter:), r37);
    r40 = DYCallSDK(arc4random_uniform, 2, r37);
    r41 = DYCallSDK(arc4random_uniform, 6, r37);
    r42 = DYCallSDK(CGAffineTransformMakeScale, r41, r37);
    r43 = DYCallSDK(CGAffineTransformMakeRotation, r42, r37);
    r44 = DYCallSDK(CGAffineTransformConcat, &local_0x120, &local_0xe0, r37);
    r45 = DYMsg(r38, @selector(setTransform:), &local_0x120);
    r46 = DYMsg(r5, @selector(addSubview:), r38);
    r47 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x70, &local_0x0, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x42128c;
    return arg0;

label_0x4211fc: ;
    r48 = DYMsg(r38, @selector(likePill));
    r49 = DYMsg(r48, @selector(isHidden));
    if (!(r49 & 1)) goto label_0x42121c;
    goto label_0x421284;

label_0x42121c: ;
    r50 = DYMsg(r38, @selector(likePill));
    r51 = DYMsg(r50, @selector(iconIV));
    r52 = DYMsg(r51, @selector(window));
    if (!r52) goto label_0x420f0c;
    r53 = DYMsg(r38, @selector(likePill));
    r54 = DYMsg(r53, @selector(iconIV));
    goto label_0x420fdc;

label_0x42128c: ;

label_0x420de0: ;
label_0x420fa0: ;
label_0x420fdc: ;
label_0x420fe0: ;
label_0x42102c: ;
label_0x4211dc: ;
label_0x4211e0: ;
label_0x4211e4: ;
label_0x421284: ;
    return (DYVal)DYVal();
}

// [0x421290..0x4212c8]
DYVal hook_or_fn_0x421290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30;
    DYVal v29;
    r1 = DYMsg(arg0[0x20], @selector(setCenter:), arg2);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformMakeRotation, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGAffineTransformConcat, (v29 - 0x40), &local_0x30, arg2, arg3);
    r5 = DYMsg(arg0[0x20], @selector(setTransform:), (v29 - 0x40));
    return r5;
}

// [0x4212c8..0x4214cc] // Refs: CAKeyframeAnimation, CAMediaTimingFunction, UIBezierPath, UIView
DYVal hook_or_fn_0x4212c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal v2, v3, v30, v4, v5, v6;
    if (!arg0[0x20]) goto label_0x42131c;
    r1 = DYMsg(arg0[0x20], @selector(window));
    if (!r1) goto label_0x421324;
    r2 = DYMsg(arg0[0x20], @selector(superview));
    r3 = DYMsg(arg0[0x20], @selector(center));
    r4 = DYMsg(r2, @selector(convertPoint:toView:), arg0[0x28], arg3);
    goto label_0x421328;

label_0x42131c: ;
    goto label_0x42132c;

label_0x421324: ;

label_0x42132c: ;
    r5 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r6 = DYMsg(r5, @selector(moveToPoint:), v2);
    r7 = DYMsg(r5, @selector(addQuadCurveToPoint:controlPoint:), v2, v3);
    r8 = DYMsg(objc_getClass("CAKeyframeAnimation"), @selector(animationWithKeyPath:), @"position");
    r9 = DYMsg(r5, @selector(CGPath));
    r10 = DYMsg(r8, @selector(setPath:), r9);
    r11 = DYMsg(r8, @selector(setDuration:), r9);
    r12 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithControlPoints:), r9 :v3 :v4 :v5);
    r13 = DYMsg(r8, @selector(setTimingFunction:), r12);
    r14 = DYMsg(r8, @selector(setFillMode:), DYVal(kCAFillModeForwards));
    r15 = DYMsg(r8, @selector(setRemovedOnCompletion:), 0);
    r16 = DYMsg(arg0[0x30], @selector(layer));
    r17 = DYMsg(r16, @selector(addAnimation:forKey:), r8, @"di_fly_pos");
    r18 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0, &local_0x48, &local_0x0, v5, v6);
    return v30;

label_0x421328: ;
    return (DYVal)DYVal();
}

// [0x4214cc..0x4214fc]
DYVal hook_or_fn_0x4214cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x4214fc..0x4215bc] // Refs: DIXFeedBottomOverlay
DYVal hook_or_fn_0x4214fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    r2 = DYCallSDK(objc_setAssociatedObject, arg0[0x28], 0x88bef2, 0, 1);
    if (!arg0[0x30]) goto label_0x421580;
    if (arg0[0x40] != 1) goto label_0x421588;
    if (!arg0[0x30]) goto label_0x42159c;

label_0x421550: ;
    r3 = DYMsg(objc_getClass("DIXFeedBottomOverlay"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x30], r3);
    if ((r4 & 1)) goto label_0x421594;
    r5 = DYMsg(arg0[0x30], @selector(superview));
    if (!r5) goto label_0x42159c;
    goto label_0x421550;

label_0x421580: ;
    return v0;
    r6 = hook_or_fn_0x3e5114(arg0[0x30], arg0[0x38]);
    goto label_0x4215a4;
    r7 = DYMsg(r5, @selector(commitLikeHeartPreset:), arg0[0x38]);

label_0x4215a4: ;
    return hook_or_fn_0x4215bc(arg0[0x30]);

label_0x421588: ;
label_0x421594: ;
label_0x42159c: ;
    return (DYVal)DYVal();
}

// [0x4215bc..0x421644] // Refs: UIView
DYVal hook_or_fn_0x4215bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    if (!arg0) goto label_0x421638;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(setTransform:), &local_0x30);
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return arg0;

label_0x421638: ;
    return (DYVal)DYVal();
}

// [0x421644..0x421660]
DYVal hook_or_fn_0x421644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x421660..0x421698]
DYVal hook_or_fn_0x421660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x421690;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onLikeTappedWithExtraInfo:), arg0[0x20]);
    return *(arg0 + 0x28);

label_0x421690: ;
    return v0;
}

// [0x421698..0x421800] // Refs: NSValue, UIGestureRecognizer
DYVal hook_or_fn_0x421698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x421734;
    r3 = DYMsg(arg0, @selector(view));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x421730;
    r5 = DYMsg(arg0, @selector(view));
    r6 = DYMsg(r5, @selector(window));
    r7 = DYMsg(arg0, @selector(locationInView:), r6);
    goto label_0x4217e8;

label_0x421730: ;

label_0x421734: ;
    r8 = DYMsg(objc_getClass("NSValue"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8);
    if (!(r9 & 1)) goto label_0x4217a4;
    r10 = DYMsg(arg0, @selector(CGPointValue));
    if (d8 == d0) goto label_0x4217a4;
    r11 = DYMsg(arg1, @selector(window));
    if (!r11) goto label_0x4217e8;
    r12 = DYMsg(arg1, @selector(window));
    r13 = DYMsg(arg1, @selector(convertPoint:toView:), r12, v3);
    goto label_0x4217e8;

label_0x4217a4: ;
    r14 = DYMsg(arg1, @selector(window));
    r15 = DYCallSDK(objc_getAssociatedObject, r14, 0x88bef3);
    if (!r15) goto label_0x4217e4;
    r16 = DYMsg(r15, @selector(CGPointValue));
    goto label_0x4217e8;

label_0x4217e4: ;
    return arg0;

label_0x4217e8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsMotionHeartView

@implementation DIInsMotionHeartView

// [0x41f424..0x41f7d0]
- (id)initWithFrame:(CGRect)frame presetIndex:(NSInteger)presetIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, tmp11;
    DYVal local_0x10;
    DYVal stack_chk_guard, v23;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMotionHeartView")), @selector(initWithFrame:), CGRectMake(frame, presetIndex, d2, d3));
    if (!r1) goto label_0x41f794;
    ((DIInsMotionHeartView *)(id)DYVal(r1))->_presetIndex = frame;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, presetIndex, d2, d3));
    r7 = DYMsg(r6, @selector(setAutoresizingMask:), 18);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r6, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(r1, @selector(addSubview:), r6);
    tmp11 = (((frame - (9 + (9 << 3))) < 0) ? ((frame - (9 + (9 << 3))) + 9) : (frame - (9 + (9 << 3))));
    r12 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer = r12;
    r13 = DYMsg(r6, @selector(bounds));
    r14 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer, @selector(setFrame:), CGRectMake(frame, presetIndex, d2, d3));
    r15 = hook_or_fn_0x41f910(frame, @selector(initWithFrame:), r6, presetIndex);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = hook_or_fn_0x41f910(v23, @selector(initWithFrame:), r6, presetIndex);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = hook_or_fn_0x41f910(tmp11[0x8], @selector(initWithFrame:), r6, presetIndex);
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 3);
    r22 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer, @selector(setColors:), r21);
    r23 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer, @selector(setLocations:), @[@(0.0), @(0.48), @(1.0)]);
    r24 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer, @selector(setStartPoint:), @[@(0.0), @(0.48), @(1.0)]);
    r25 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer, @selector(setEndPoint:), @[@(0.0), @(0.48), @(1.0)]);
    r26 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"locations");
    r27 = DYMsg(r26, @selector(setFromValue:), @[@(-0.12), @(0.42), @(0.96)]);
    r28 = DYMsg(r26, @selector(setToValue:), @[@(0.04), @(0.58), @(1.12)]);
    r29 = DYMsg(r26, @selector(setDuration:), @[@(0.04), @(0.58), @(1.12)]);
    r30 = DYMsg(r26, @selector(setAutoreverses:), 1);
    r31 = DYMsg(r26, @selector(setRepeatCount:), 1);
    r32 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r33 = DYMsg(r26, @selector(setTimingFunction:), r32);
    r34 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer, @selector(addAnimation:forKey:), r26, @"di_grad_shimmer");
    if (g_data_0x88fd60 != -1) goto label_0x41f7b4;

label_0x41f668: ;
    r35 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    ((DIInsMotionHeartView *)(id)DYVal(r1))->_maskLayer = r35;
    r36 = DYMsg(r6, @selector(bounds));
    r37 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_maskLayer, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r38 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_maskLayer, @selector(setContentsGravity:), DYVal(kCAGravityResizeAspect));
    r39 = DYMsg(g_data_0x88fd58, @selector(CGImage));
    r40 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_maskLayer, @selector(setContents:), r39);
    r41 = DYMsg(((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer, @selector(setMask:), ((DIInsMotionHeartView *)(id)DYVal(r1))->_maskLayer);
    r42 = DYMsg(r6, @selector(layer));
    r43 = DYMsg(r42, @selector(addSublayer:), ((DIInsMotionHeartView *)(id)DYVal(r1))->_gradientLayer);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(r1, @selector(layer));
    r47 = DYMsg(r46, @selector(setShadowColor:), r45);
    r48 = DYMsg(r1, @selector(layer));
    r49 = DYMsg(r48, @selector(setShadowOpacity:), r45);
    r50 = DYMsg(r1, @selector(layer));
    r51 = DYMsg(r50, @selector(setShadowRadius:), r45);
    r52 = DYMsg(r1, @selector(layer));
    r53 = DYMsg(r52, @selector(setShadowOffset:), r45);
    if (stack_chk_guard != stack_chk_guard) goto label_0x41f7cc;
    return r1;

label_0x41f7b4: ;
    r54 = DYCallSDK(dispatch_once, 0x88fd60, __global_block_0x41f92c);
    goto label_0x41f668;

label_0x41f7cc: ;

label_0x41f794: ;
    return (id)DYVal();
}

// [0x41f7d0..0x41f860]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMotionHeartView")), @selector(layoutSubviews));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r3 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self, @selector(gradientLayer));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYMsg(self, @selector(maskLayer));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r10 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;
}

// [0x41f860..0x41f86c]
- (id)gradientLayer {
    return self->_gradientLayer;
}

// [0x41f86c..0x41f898]
- (void)setGradientLayer:(id)gradientLayer {
    self->_gradientLayer = gradientLayer;
    return;
}

// [0x41f898..0x41f8a4]
- (id)maskLayer {
    return self->_maskLayer;
}

// [0x41f8a4..0x41f8d0]
- (void)setMaskLayer:(id)maskLayer {
    self->_maskLayer = maskLayer;
    return;
}

// [0x41f8d0..0x41f8dc]
- (NSInteger)presetIndex {
    return self->_presetIndex;
}

// [0x41f8dc..0x41f8e8]
- (void)setPresetIndex:(NSInteger)presetIndex {
    self->_presetIndex = presetIndex;
    return;
}


@end
