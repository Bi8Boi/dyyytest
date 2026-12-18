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
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r1, arg1, v30, arg3);
    r3 = hook_or_fn_0x41b99c(arg0[0x28], arg1, v30, arg3);
    r4 = [(id)r3 CGColor];
    r5 = hook_or_fn_0x41b99c(arg0[0x2c], arg1, v30, arg3);
    r6 = [(id)r5 CGColor];
    r7 = hook_or_fn_0x41b99c(arg0[0x30], arg1, v30, arg3);
    r8 = [(id)r7 CGColor];
    r9 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r10 = DY_SDK_CALL(CGGradientCreateWithColors, r2, r9, &local_0x0, 3);
    r11 = DY_SDK_CALL(CGRectGetMinX, r10, r9, &local_0x0, 3);
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, r9, &local_0x0, 3);
    r13 = DY_SDK_CALL(CGRectGetMinY, r12, r9, &local_0x0, 3);
    r14 = DY_SDK_CALL(CGRectGetHeight, r13, r9, &local_0x0, 3);
    r15 = DY_SDK_CALL(CGRectGetMinX, r14, r9, &local_0x0, 3);
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, r9, &local_0x0, 3);
    r17 = DY_SDK_CALL(CGRectGetMinY, r16, r9, &local_0x0, 3);
    r18 = DY_SDK_CALL(CGRectGetHeight, r17, r9, &local_0x0, 3);
    r19 = DY_SDK_CALL(CGContextDrawLinearGradient, r1, r10, 3, 3);
    r20 = DY_SDK_CALL(CGGradientRelease, r10, r10, 3, 3);
    r21 = DY_SDK_CALL(CGColorSpaceRelease, r2, r10, 3, 3);
    r22 = [arg0[0x20] drawInRect:22 blendMode:3 alpha:v4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x41b92c;
    return r9;

label_0x41b92c: ;
    return (DYVal)DYVal();
}

// [0x41b930..0x41b99c] // Refs: UIColor
DYVal hook_or_fn_0x41b930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 CGContext];
    r2 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r3 = [(id)r2 CGColor];
    r4 = DY_SDK_CALL(CGContextSetShadowWithColor, r1, r3, arg2, arg3);
    return [arg0[0x20] drawInRect:arg2];
}

// [0x41b99c..0x41b9b8] // Refs: UIColor
DYVal hook_or_fn_0x41b99c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
}

// [0x41b9b8..0x41bc3c] // Refs: NSString, UIColor, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x41b9b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r11, r12, r13, r14, r15, tmp10;
    DYVal local_0x28;
    DYVal v3;
    double d8 = 0.0, d9 = 0.0;
    r1 = [NSString stringWithFormat:@"feed|%ld|%d|%.1fx%.1f"];
    r2 = hook_or_fn_0x41afb8(r1, arg1, @"feed|%ld|%d|%.1fx%.1f", arg3);
    r3 = [(id)r2 objectForKey:r1];
    if (!r3) goto label_0x41ba38;
    goto label_0x41bc1c;

label_0x41ba38: ;
    return ((0x41ba5c + (0x5c23b0[r3] << 2)))();
    if (!arg1) goto label_0x41bbb0;
    r4 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_35_0x610710.png */ &kAsset_0x610710, 1005);
    if (d8 ls 0.0) goto label_0x41bb24;
    if (d9 == 0.0) goto label_0x41bb24;
    r5 = [UIGraphicsImageRendererFormat preferredFormat];
    r6 = [(id)r5 setOpaque:0];
    r7 = [[UIGraphicsImageRenderer alloc] initWithSize:r5 format:v3];
    r8 = [(id)r7 imageWithActions:&local_0x28];
    r9 = [(id)r8 imageWithRenderingMode:1];

label_0x41bb24: ;
    goto label_0x41bbf8;
    tmp10 = ((r4 != 0) ? /* Embedded Asset: Resources/asset_png_27_0x60f243.png */ &kAsset_0x60f243 : /* Embedded Asset: Resources/asset_png_23_0x60e4e7.png */ &kAsset_0x60e4e7);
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
    r12 = [UIColor whiteColor];
    r13 = hook_or_fn_0x41b1a4(r11, r12, 1);

label_0x41bbf8: ;
    if (!r13) goto label_0x41bc1c;
    r14 = hook_or_fn_0x41afb8(r11);
    r15 = [(id)r14 setObject:r13 forKey:r1];
    return r13;

label_0x41bc1c: ;
    return (DYVal)DYVal();
}

// [0x41bc3c..0x41bcc8] // Refs: UIColor
DYVal hook_or_fn_0x41bc3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2, v30;
    r1 = DY_SDK_CALL(CGRectInset, arg1, arg1, v30, arg3);
    if (arg0[0x40] != 1) goto label_0x41bcb0;
    r2 = [(id)arg1 CGContext];
    r3 = [UIColor colorWithWhite:v30 alpha:arg3];
    r4 = [(id)r3 CGColor];
    r5 = DY_SDK_CALL(CGContextSetShadowWithColor, r2, r4, v30, arg3);

label_0x41bcb0: ;
    r6 = [arg0[0x20] drawInRect:v2];
    return arg1;
}

// [0x41bcc8..0x41bddc] // Refs: NSString, UIColor
DYVal hook_or_fn_0x41bcc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!arg0) goto label_0x41bcf0;
    goto label_0x41bd04;
    r1 = [UIColor whiteColor];
    r2 = hook_or_fn_0x41aee8(r1, v30, arg2, arg3);
    r3 = [NSString stringWithFormat:@"pp|%d|%@|%.1f"];
    r4 = hook_or_fn_0x41afb8(r2, v30, @"pp|%d|%@|%.1f", arg3);
    r5 = [(id)r4 objectForKey:r3];
    if (!r5) goto label_0x41bd70;
    goto label_0x41bdc0;

label_0x41bd70: ;
    r6 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_29_0x60fa64.png */ &kAsset_0x60fa64, 381);
    r7 = hook_or_fn_0x41b1a4(r6, r1, 0);
    if (!r7) goto label_0x41bdc0;
    r8 = hook_or_fn_0x41afb8(r6, r1, 0);
    r9 = [(id)r8 setObject:r7 forKey:r3];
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
    r1 = [UIColor whiteColor];
    r2 = hook_or_fn_0x41aee8(r1, arg1, v30, arg3);
    r3 = [NSString stringWithFormat:@"vol|%d|%@|%.1f"];
    r4 = hook_or_fn_0x41afb8(r2, arg1, @"vol|%d|%@|%.1f", arg3);
    r5 = [(id)r4 objectForKey:r3];
    if (!r5) goto label_0x41be8c;
    goto label_0x41bef8;

label_0x41be8c: ;
    tmp6 = ((r5 != 0) ? /* Embedded Asset: Resources/asset_png_31_0x60fdd3.png */ &kAsset_0x60fdd3 : /* Embedded Asset: Resources/asset_png_30_0x60fbe1.png */ &kAsset_0x60fbe1);
    r7 = hook_or_fn_0x41b148(tmp6, ((r5 != 0) ? 483 : 498));
    r8 = hook_or_fn_0x41b1a4(r7, r1, 0);
    if (!r8) goto label_0x41bef8;
    r9 = hook_or_fn_0x41afb8(r7, r1, 0);
    r10 = [(id)r9 setObject:r8 forKey:r3];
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
    r1 = [(id)arg0 length];
    r2 = [NSString stringWithFormat:@"set_ins|%@|%.1f"];
    r3 = hook_or_fn_0x41afb8(r2, v30, @"set_ins|%@|%.1f", arg3);
    r4 = [(id)r3 objectForKey:r2];
    if (!r4) goto label_0x41bfa0;
    goto label_0x41c0a8;

label_0x41bfa0: ;
    r5 = [((r1 == 0) ? @"sliders" : arg0) hasPrefix:@"sf:"];
    if (!r5) goto label_0x41bff0;
    r6 = [((r1 == 0) ? @"sliders" : arg0) length];
    if (r6 < 4) goto label_0x41bff0;
    r7 = [((r1 == 0) ? @"sliders" : arg0) substringFromIndex:3];
    r8 = hook_or_fn_0x41c6e4(r7, @"slider.horizontal.3", 3);
    if (r8) goto label_0x41c08c;

label_0x41bff0: ;
    r9 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"home"];
    if (!r9) goto label_0x41c018;
    goto label_0x41c074;

label_0x41c018: ;
    r10 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"reels"];
    if (!r10) goto label_0x41c040;
    goto label_0x41c074;

label_0x41c040: ;
    r11 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"dm"];
    if ((r11 & 1)) goto label_0x41c060;
    r12 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"share"];
    if (!r12) goto label_0x41c0c4;

label_0x41c060: ;

label_0x41c074: ;
    r13 = hook_or_fn_0x41c884();

label_0x41c084: ;
    if (!v0) goto label_0x41c0a0;

label_0x41c08c: ;
    r14 = hook_or_fn_0x41afb8();
    r15 = [(id)r14 setObject:v0 forKey:r2];
    return v0;

label_0x41c0c4: ;
    r16 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"search"];
    if (!r16) goto label_0x41c0ec;
    goto label_0x41c074;

label_0x41c0ec: ;
    r17 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"profile"];
    if (!r17) goto label_0x41c114;
    goto label_0x41c074;

label_0x41c114: ;
    r18 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"plus"];
    if (!r18) goto label_0x41c138;
    goto label_0x41c074;

label_0x41c138: ;
    r19 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"more"];
    if (!r19) goto label_0x41c15c;
    goto label_0x41c074;

label_0x41c15c: ;
    r20 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"like"];
    if (!r20) goto label_0x41c184;
    goto label_0x41c074;

label_0x41c184: ;
    r21 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"comment"];
    if (!r21) goto label_0x41c1ac;
    goto label_0x41c074;

label_0x41c1ac: ;
    r22 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"repost"];
    if (!r22) goto label_0x41c1d4;
    goto label_0x41c074;

label_0x41c1d4: ;
    r23 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"bookmark"];
    if (!r23) goto label_0x41c1fc;
    goto label_0x41c074;

label_0x41c1fc: ;
    r24 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"audio"];
    if (!r24) goto label_0x41c224;
    goto label_0x41c074;

label_0x41c224: ;
    r25 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"heart_slash"];
    if (!r25) goto label_0x41c240;
    goto label_0x41c5f4;

label_0x41c240: ;
    r26 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"bookmark_slash"];
    if (!r26) goto label_0x41c25c;
    goto label_0x41c5f4;

label_0x41c25c: ;
    r27 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"dock"];
    if (!r27) goto label_0x41c278;
    goto label_0x41c5f4;

label_0x41c278: ;
    r28 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"topbar"];
    if (!r28) goto label_0x41c294;
    goto label_0x41c5f4;

label_0x41c294: ;
    r29 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"blur"];
    if (!r29) goto label_0x41c2b0;
    goto label_0x41c5f4;

label_0x41c2b0: ;
    r30 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"haptic"];
    if (!r30) goto label_0x41c2cc;
    goto label_0x41c5f4;

label_0x41c2cc: ;
    r31 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"fullscreen"];
    if (!r31) goto label_0x41c2e8;
    goto label_0x41c5f4;

label_0x41c2e8: ;
    r32 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"sparkles"];
    if (!r32) goto label_0x41c304;
    goto label_0x41c5f4;

label_0x41c304: ;
    r33 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"eye_slash"];
    if (!r33) goto label_0x41c320;
    goto label_0x41c5f4;

label_0x41c320: ;
    r34 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"bell_slash"];
    if (!r34) goto label_0x41c33c;
    goto label_0x41c5f4;

label_0x41c33c: ;
    r35 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"friends"];
    if (!r35) goto label_0x41c358;
    goto label_0x41c5f4;

label_0x41c358: ;
    r36 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"tag"];
    if (!r36) goto label_0x41c374;
    goto label_0x41c5f4;

label_0x41c374: ;
    r37 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"music"];
    if (!r37) goto label_0x41c390;
    goto label_0x41c5f4;

label_0x41c390: ;
    r38 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"camera"];
    if (!r38) goto label_0x41c3ac;
    goto label_0x41c5f4;

label_0x41c3ac: ;
    r39 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"photo"];
    if (!r39) goto label_0x41c3c8;
    goto label_0x41c5f4;

label_0x41c3c8: ;
    r40 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"clock"];
    if (!r40) goto label_0x41c3e4;
    goto label_0x41c5f4;

label_0x41c3e4: ;
    r41 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"location"];
    if (!r41) goto label_0x41c400;
    goto label_0x41c5f4;

label_0x41c400: ;
    r42 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"menu"];
    if (!r42) goto label_0x41c41c;
    goto label_0x41c5f4;

label_0x41c41c: ;
    r43 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"pen"];
    if (!r43) goto label_0x41c438;
    goto label_0x41c5f4;

label_0x41c438: ;
    r44 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"arrow_back"];
    if (!r44) goto label_0x41c454;
    goto label_0x41c5f4;

label_0x41c454: ;
    r45 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"phone"];
    if (!r45) goto label_0x41c470;
    goto label_0x41c5f4;

label_0x41c470: ;
    r46 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"emoji"];
    if (!r46) goto label_0x41c48c;
    goto label_0x41c5f4;

label_0x41c48c: ;
    r47 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"text"];
    if (!r47) goto label_0x41c4a8;
    goto label_0x41c5f4;

label_0x41c4a8: ;
    r48 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"stack"];
    if (!r48) goto label_0x41c4c4;
    goto label_0x41c5f4;

label_0x41c4c4: ;
    r49 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"filter"];
    if (!r49) goto label_0x41c4e0;
    goto label_0x41c5f4;

label_0x41c4e0: ;
    r50 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"ring"];
    if (!r50) goto label_0x41c4fc;
    goto label_0x41c5f4;

label_0x41c4fc: ;
    r51 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"grid"];
    if (!r51) goto label_0x41c518;
    goto label_0x41c5f4;

label_0x41c518: ;
    r52 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"download"];
    if (!r52) goto label_0x41c534;
    goto label_0x41c5f4;

label_0x41c534: ;
    r53 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"glass"];
    if (!r53) goto label_0x41c550;
    goto label_0x41c5f4;

label_0x41c550: ;
    r54 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"wave"];
    if (!r54) goto label_0x41c56c;
    goto label_0x41c5f4;

label_0x41c56c: ;
    r55 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"danmaku"];
    if (!r55) goto label_0x41c588;
    goto label_0x41c5f4;

label_0x41c588: ;
    r56 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"radius"];
    if (!r56) goto label_0x41c5a4;
    goto label_0x41c5f4;

label_0x41c5a4: ;
    r57 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"speed"];
    if (!r57) goto label_0x41c5c0;
    goto label_0x41c5f4;

label_0x41c5c0: ;
    r58 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"copy"];
    if (!r58) goto label_0x41c5dc;
    goto label_0x41c5f4;

label_0x41c5dc: ;
    r59 = [((r1 == 0) ? @"sliders" : arg0) isEqualToString:@"double_tap"];
    if (!r59) goto label_0x41c608;

label_0x41c5f4: ;
    r60 = hook_or_fn_0x41c944();
    goto label_0x41c084;

label_0x41c608: ;
    if (g_data_0x88fc00 != -1) goto label_0x41c6cc;

label_0x41c618: ;
    r61 = [(id)g_data_0x88fbf8 objectForKeyedSubscript:((r1 == 0) ? @"sliders" : arg0)];
    r62 = [(id)r61 count];
    if (!r62) goto label_0x41c6a4;
    r63 = [(id)r61 objectAtIndexedSubscript:0];
    r64 = [(id)r61 count];
    if (r64 < 2) goto label_0x41c674;
    r65 = [(id)r61 objectAtIndexedSubscript:1];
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
    r68 = DY_SDK_CALL(dispatch_once, 0x88fc00, __global_block_0x41cb00);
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
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:2 scale:v4];
    r2 = [UIImage systemImageNamed:arg0 withConfiguration:r1];
    if (!r2) goto label_0x41c834;
    r3 = [UIGraphicsImageRendererFormat preferredFormat];
    r4 = [(id)r3 setOpaque:0];
    r5 = [(id)r2 size];
    if (d2 <= 0.01) goto label_0x41c7a8;

label_0x41c7a8: ;
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r3 format:v3];
    r7 = [(id)r6 imageWithActions:&local_0x8];
    r8 = [(id)r7 imageWithRenderingMode:2];
    goto label_0x41c860;
    r9 = [(id)arg1 length];
    if (!r9) goto label_0x41c85c;
    r10 = [r8[0xce8] systemImageNamed:arg1 withConfiguration:r1];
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
    r2 = [UIGraphicsImageRendererFormat preferredFormat];
    r3 = [(id)r2 setOpaque:0];
    r4 = [[UIGraphicsImageRenderer alloc] initWithSize:r2 format:arg3];
    r5 = [(id)r4 imageWithActions:&local_0x8];
    r6 = [(id)r5 imageWithRenderingMode:2];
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
    r1 = [UIGraphicsImageRendererFormat preferredFormat];
    r2 = [(id)r1 setOpaque:0];
    r3 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r4 = [(id)r3 imageWithActions:&local_0x0];
    r5 = [(id)r4 imageWithRenderingMode:2];
    return r5;
}

// [0x41c9e8..0x41cb00] // GlobalBlock struct @ 0x74bfb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41c9e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r6 = [(id)r5 setLineWidth:arg2];
    r7 = [(id)r5 stroke];
    r8 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r10 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r12 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r13 = [(id)r12 setLineWidth:arg2];
    r14 = [(id)r12 stroke];
    r15 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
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
    r1 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r5 = [(id)r4 setLineWidth:arg2];
    r6 = [(id)r4 stroke];
    r7 = DY_SDK_CALL(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41cbc0..0x41ccc4] // GlobalBlock struct @ 0x74bf58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cbc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = [UIBezierPath bezierPath];
    r5 = [(id)r4 moveToPoint:arg2];
    r6 = [(id)r4 addLineToPoint:arg2];
    r7 = [(id)r4 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r8 = [(id)r4 addLineToPoint:arg2];
    r9 = [(id)r4 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r10 = [(id)r4 addLineToPoint:arg2];
    r11 = [(id)r4 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r12 = [(id)r4 addLineToPoint:arg2];
    r13 = [(id)r4 setLineWidth:arg2];
    r14 = [(id)r4 setLineCapStyle:1];
    r15 = [(id)r4 stroke];
    return r1;
}

// [0x41ccc4..0x41cd9c] // GlobalBlock struct @ 0x74bf38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41ccc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addLineToPoint:arg2];
    r4 = [(id)r1 addLineToPoint:arg2];
    r5 = [(id)r1 closePath];
    r6 = [UIBezierPath bezierPath];
    r7 = [(id)r6 moveToPoint:arg2];
    r8 = [(id)r6 addLineToPoint:arg2];
    r9 = [(id)r6 addLineToPoint:arg2];
    r10 = [(id)r6 closePath];
    r11 = [(id)r1 setLineWidth:arg2];
    r12 = [(id)r1 setLineJoinStyle:1];
    r13 = [(id)r6 setLineWidth:1];
    r14 = [(id)r6 setLineJoinStyle:1];
    r15 = [(id)r1 stroke];
    r16 = [(id)r6 stroke];
    return r1;
}

// [0x41cd9c..0x41ce54] // GlobalBlock struct @ 0x74bf18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cd9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addLineToPoint:arg2];
    r4 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r5 = [(id)r1 addLineToPoint:arg2];
    r6 = [(id)r1 setLineWidth:arg2];
    r7 = [(id)r1 setLineCapStyle:1];
    r8 = [(id)r1 stroke];
    r9 = [UIBezierPath bezierPathWithOvalInRect:1];
    r10 = [(id)r9 setLineWidth:1];
    r11 = [(id)r9 stroke];
    return r1;
}

// [0x41ce54..0x41cf3c] // GlobalBlock struct @ 0x74bef8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41ce54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r3 = [(id)r1 setLineWidth:arg2];
    r4 = [(id)r2 setLineWidth:arg2];
    r5 = [(id)r1 stroke];
    r6 = [(id)r2 stroke];
    r7 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r10 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41cf3c..0x41cff8] // GlobalBlock struct @ 0x74bed8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cf3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v4;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r4 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r5 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r6 = [(id)r1 setLineWidth:arg2];
    r7 = [(id)r1 setLineCapStyle:1];
    r8 = [(id)r1 stroke];
    return r1;
}

// [0x41cff8..0x41d0c8] // GlobalBlock struct @ 0x74beb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41cff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r5 = [(id)r4 setLineWidth:arg2];
    r6 = [(id)r4 stroke];
    r7 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d0c8..0x41d1b8] // GlobalBlock struct @ 0x74be98
DYVal __global_block_invoke_0x41d0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r10 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d1b8..0x41d29c] // GlobalBlock struct @ 0x74be78 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d1b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r10 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r12 = DY_SDK_CALL(CGContextSetLineWidth, arg1, arg1, arg2, arg3);
    r13 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d29c..0x41d318] // GlobalBlock struct @ 0x74be58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d29c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r5 = [(id)r4 setLineWidth:arg2];
    r6 = [(id)r4 stroke];
    return r1;
}

// [0x41d318..0x41d3c8] // GlobalBlock struct @ 0x74be38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addLineToPoint:arg2];
    r4 = [(id)r1 addLineToPoint:arg2];
    r5 = [(id)r1 addLineToPoint:arg2];
    r6 = [(id)r1 addLineToPoint:arg2];
    r7 = [(id)r1 addLineToPoint:arg2];
    r8 = [(id)r1 closePath];
    r9 = [(id)r1 setLineWidth:arg2];
    r10 = [(id)r1 setLineJoinStyle:1];
    r11 = [(id)r1 stroke];
    return r1;
}

// [0x41d3c8..0x41d4cc] // GlobalBlock struct @ 0x74be18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d3c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r3 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r4 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r5 = [(id)r4 setLineWidth:arg2];
    r6 = [(id)r3 setLineWidth:arg2];
    r7 = [(id)r2 setLineWidth:arg2];
    r8 = [(id)r1 setLineWidth:arg2];
    r9 = [(id)r1 stroke];
    r10 = [(id)r2 stroke];
    r11 = [(id)r3 stroke];
    r12 = [(id)r4 stroke];
    return r1;
}

// [0x41d4cc..0x41d54c] // GlobalBlock struct @ 0x74bdf8
DYVal __global_block_invoke_0x41d4cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d54c..0x41d604] // GlobalBlock struct @ 0x74bdd8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = DY_SDK_CALL(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d604..0x41d718] // GlobalBlock struct @ 0x74bdb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addLineToPoint:arg2];
    r4 = [(id)r1 addLineToPoint:arg2];
    r5 = [(id)r1 addLineToPoint:arg2];
    r6 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r7 = [(id)r1 addLineToPoint:arg2];
    r8 = [(id)r1 addLineToPoint:arg2];
    r9 = [(id)r1 addLineToPoint:arg2];
    r10 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r11 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r12 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r13 = [(id)r1 setLineWidth:arg2];
    r14 = [(id)r1 setLineJoinStyle:1];
    r15 = [(id)r1 stroke];
    return r1;
}

// [0x41d718..0x41d768] // GlobalBlock struct @ 0x74bd98
DYVal __global_block_invoke_0x41d718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d768..0x41d7e8] // GlobalBlock struct @ 0x74bd78
DYVal __global_block_invoke_0x41d768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextClosePath, arg1, arg1, arg2, arg3);
    return DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d7e8..0x41d84c] // GlobalBlock struct @ 0x74bd58
DYVal __global_block_invoke_0x41d7e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41d84c..0x41d93c] // GlobalBlock struct @ 0x74bd38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d84c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v4, v5, v6;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r4 = [(id)r1 addArcWithCenter:1 radius:arg3 startAngle:v4 endAngle:v5 clockwise:v6];
    r5 = [(id)r1 addCurveToPoint:1 controlPoint1:arg3 controlPoint2:v4];
    r6 = [(id)r1 setLineWidth:1];
    r7 = [(id)r1 setLineJoinStyle:1];
    r8 = [(id)r1 stroke];
    r9 = [UIBezierPath bezierPathWithOvalInRect:1];
    r10 = [(id)r9 setLineWidth:1];
    r11 = [(id)r9 stroke];
    return r1;
}

// [0x41d93c..0x41d9c0] // GlobalBlock struct @ 0x74bd18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d93c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41d9c0..0x41da98] // GlobalBlock struct @ 0x74bcf8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41d9c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    r10 = DY_SDK_CALL(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41da98..0x41db38] // GlobalBlock struct @ 0x74bcd8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41da98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r5 = [(id)r4 setLineWidth:arg2];
    r6 = [(id)r4 stroke];
    r7 = DY_SDK_CALL(CGContextFillEllipseInRect, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41db38..0x41dc14] // GlobalBlock struct @ 0x74bcb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41db38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    r6 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r7 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r8 = [(id)r6 setLineWidth:arg2];
    r9 = [(id)r7 setLineWidth:arg2];
    r10 = [(id)r6 stroke];
    r11 = [(id)r7 stroke];
    return r6;
}

// [0x41dc14..0x41dcc8] // GlobalBlock struct @ 0x74bc98 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41dc14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addLineToPoint:arg2];
    r4 = [(id)r1 addLineToPoint:arg2];
    r5 = [(id)r1 addLineToPoint:arg2];
    r6 = [(id)r1 addLineToPoint:arg2];
    r7 = [(id)r1 closePath];
    r8 = [(id)r1 setLineWidth:arg2];
    r9 = [(id)r1 setLineJoinStyle:1];
    r10 = [(id)r1 stroke];
    r11 = DY_SDK_CALL(CGContextFillEllipseInRect, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41dcc8..0x41ddcc] // GlobalBlock struct @ 0x74bc78 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41dcc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r6 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r7 = [(id)r6 setLineWidth:arg2];
    r8 = [(id)r6 stroke];
    r9 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r10 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41ddcc..0x41dec4] // GlobalBlock struct @ 0x74bc58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41ddcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v4, v5, v6;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addLineToPoint:arg2];
    r4 = [(id)r1 addArcWithCenter:0 radius:arg3 startAngle:v4 endAngle:v5 clockwise:v6];
    r5 = [(id)r1 addLineToPoint:0];
    r6 = [(id)r1 addLineToPoint:0];
    r7 = [(id)r1 addLineToPoint:0];
    r8 = [(id)r1 closePath];
    r9 = [(id)r1 setLineWidth:0];
    r10 = [(id)r1 setLineJoinStyle:1];
    r11 = [(id)r1 stroke];
    r12 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r13 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, 1, arg3);
    r14 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r15 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, 1, arg3);
    r16 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41dec4..0x41df88] // GlobalBlock struct @ 0x74bc38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41dec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r4 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r5 = [(id)r1 setLineWidth:arg2];
    r6 = [(id)r1 stroke];
    r7 = [UIBezierPath bezierPathWithOvalInRect:arg2];
    r8 = [(id)r7 setLineWidth:arg2];
    r9 = [(id)r7 stroke];
    r10 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r12 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41df88..0x41e06c] // GlobalBlock struct @ 0x74bc18 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41df88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r4 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r5 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r6 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r7 = [(id)r1 closePath];
    r8 = [(id)r1 setLineWidth:arg2];
    r9 = [(id)r1 setLineJoinStyle:1];
    r10 = [(id)r1 stroke];
    r11 = DY_SDK_CALL(CGContextFillEllipseInRect, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41e06c..0x41e168] // GlobalBlock struct @ 0x74bbf8
DYVal __global_block_invoke_0x41e06c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r10 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r11 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r12 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r13 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r14 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r15 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r16 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    return DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
}

// [0x41e168..0x41e238] // GlobalBlock struct @ 0x74bbd8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, arg1, arg1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41e238..0x41e328] // GlobalBlock struct @ 0x74bbb8 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v4, v5, v6;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r4 = [(id)r1 addArcWithCenter:0 radius:arg3 startAngle:v4 endAngle:v5 clockwise:v6];
    r5 = [(id)r1 addCurveToPoint:0 controlPoint1:arg3 controlPoint2:v4];
    r6 = [(id)r1 closePath];
    r7 = [(id)r1 setLineWidth:0];
    r8 = [(id)r1 setLineJoinStyle:1];
    r9 = [(id)r1 stroke];
    r10 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r11 = DY_SDK_CALL(CGContextAddArc, arg1, 1, 1, arg3);
    r12 = DY_SDK_CALL(CGContextStrokePath, arg1, 1, 1, arg3);
    return r1;
}

// [0x41e328..0x41e3ac] // GlobalBlock struct @ 0x74bb98 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, arg2, arg3);
    return r1;
}

// [0x41e3ac..0x41e450] // GlobalBlock struct @ 0x74bb78 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e3ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r2 = [(id)r1 setLineWidth:arg2];
    r3 = [(id)r1 stroke];
    r4 = [UIBezierPath bezierPathWithRoundedRect:arg2 cornerRadius:arg3];
    r5 = [(id)r4 fill];
    return r1;
}

// [0x41e450..0x41e51c] // GlobalBlock struct @ 0x74bb58 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r4 = [(id)r1 addLineToPoint:arg2];
    r5 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r6 = [(id)r1 addLineToPoint:arg2];
    r7 = [(id)r1 addLineToPoint:arg2];
    r8 = [(id)r1 addLineToPoint:arg2];
    r9 = [(id)r1 closePath];
    r10 = [(id)r1 setLineWidth:arg2];
    r11 = [(id)r1 setLineJoinStyle:1];
    r12 = [(id)r1 stroke];
    r13 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r14 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, 1, arg3);
    r15 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41e51c..0x41e5a4] // Refs: UIColor
DYVal hook_or_fn_0x41e51c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGContextSetLineWidth, r1, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r6 = [UIColor blackColor];
    r7 = [(id)r6 setStroke];
    r8 = [UIColor blackColor];
    r9 = [(id)r8 setFill];
    return (arg0[0x20][0x10])(arg0[0x20], r1, arg0[0x20][0x10], arg3);
}

// [0x41e5a4..0x41e708] // GlobalBlock struct @ 0x74bb38 | Refs: UIBezierPath
DYVal __global_block_invoke_0x41e5a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v4;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r4 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r5 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r6 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r7 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r8 = [(id)r1 addCurveToPoint:arg2 controlPoint1:arg3 controlPoint2:v4];
    r9 = [(id)r1 setLineWidth:arg2];
    r10 = [(id)r1 setLineCapStyle:1];
    r11 = [(id)r1 setLineJoinStyle:1];
    r12 = [(id)r1 stroke];
    r13 = DY_SDK_CALL(CGContextMoveToPoint, arg1, arg1, 1, arg3);
    r14 = DY_SDK_CALL(CGContextAddLineToPoint, arg1, arg1, 1, arg3);
    r15 = DY_SDK_CALL(CGContextStrokePath, arg1, arg1, 1, arg3);
    return r1;
}

// [0x41e708..0x41e760]
DYVal hook_or_fn_0x41e708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(CGRectInset, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] imageWithRenderingMode:2];
    r3 = [(id)r2 drawInRect:2];
    return r2;
}

// [0x41e760..0x41e798]
DYVal hook_or_fn_0x41e760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] imageWithRenderingMode:2];
    r2 = [(id)r1 drawInRect:2];
    return r1;
}

// [0x41e798..0x41e8b4] // Refs: NSString, UIColor
DYVal hook_or_fn_0x41e798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    if (!arg0) goto label_0x41e7c0;
    goto label_0x41e7d4;
    r1 = [UIColor whiteColor];
    r2 = hook_or_fn_0x41aee8(r1, v30, arg2, arg3);
    r3 = [NSString stringWithFormat:@"rpbadge|%@|%.1f"];
    r4 = hook_or_fn_0x41afb8(r2, v30, @"rpbadge|%@|%.1f", arg3);
    r5 = [(id)r4 objectForKey:r3];
    if (!r5) goto label_0x41e83c;
    goto label_0x41e898;

label_0x41e83c: ;
    r6 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_23_0x60e4e7.png */ &kAsset_0x60e4e7, 729);
    r7 = hook_or_fn_0x41b1a4(r6, r1, 0);
    if (!r7) goto label_0x41e898;
    r8 = hook_or_fn_0x41afb8(r6, r1, 0);
    r9 = [(id)r8 setObject:r7 forKey:r3];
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
    r1 = [UIColor labelColor];

label_0x41e904: ;
    r2 = hook_or_fn_0x41aee8(r1);
    r3 = [NSString stringWithFormat:@"ptab|%@|%d|%@|%.1f"];
    r4 = hook_or_fn_0x41afb8(r2, @"ptab|%@|%d|%@|%.1f");
    r5 = [(id)r4 objectForKey:r3];
    if (!r5) goto label_0x41e980;
    goto label_0x41eaa0;

label_0x41e980: ;
    r6 = [((arg0 == 0) ? @"grid" : arg0) isEqualToString:@"reels"];
    if (!r6) goto label_0x41e9c0;
    tmp7 = ((r5 != 0) ? /* Embedded Asset: Resources/asset_png_14_0x60c9c8.png */ &kAsset_0x60c9c8 : /* Embedded Asset: Resources/asset_png_13_0x60c6eb.png */ &kAsset_0x60c6eb);
    r8 = hook_or_fn_0x41b148(tmp7, ((r5 != 0) ? 496 : 733), @"reels");
    goto label_0x41ea64;

label_0x41e9c0: ;
    r9 = [((arg0 == 0) ? @"grid" : arg0) isEqualToString:@"repost"];
    if (!r9) goto label_0x41e9e0;
    goto label_0x41ea48;

label_0x41e9e0: ;
    r10 = [((arg0 == 0) ? @"grid" : arg0) isEqualToString:@"bookmark"];
    if (!r10) goto label_0x41ea14;
    tmp11 = ((r5 != 0) ? /* Embedded Asset: Resources/asset_png_28_0x60f57e.png */ &kAsset_0x60f57e : /* Embedded Asset: Resources/asset_png_25_0x60eb89.png */ &kAsset_0x60eb89);
    goto label_0x41ea44;

label_0x41ea14: ;
    r12 = [((arg0 == 0) ? @"grid" : arg0) isEqualToString:@"like"];
    if (!r12) goto label_0x41eadc;
    tmp13 = ((r5 != 0) ? /* Embedded Asset: Resources/asset_png_35_0x610710.png */ &kAsset_0x610710 : /* Embedded Asset: Resources/asset_png_21_0x60d9ef.png */ &kAsset_0x60d9ef);

label_0x41ea44: ;

label_0x41ea48: ;
    r14 = hook_or_fn_0x41b148();

label_0x41ea64: ;
    r15 = hook_or_fn_0x41b1a4(r1, 0);
    if (!r15) goto label_0x41eaa0;
    r16 = hook_or_fn_0x41afb8(r14, r1, 0);
    r17 = [(id)r16 setObject:r15 forKey:r3];
    return r15;
    r18 = [UIGraphicsImageRendererFormat preferredFormat];
    r19 = UIScreen.mainScreen;
    r20 = [(id)r19 scale];
    r21 = [(id)r18 setScale:r15];
    r22 = [(id)r18 setOpaque:0];
    r23 = [[UIGraphicsImageRenderer alloc] initWithSize:r18 format:r3];
    r24 = [(id)r23 imageWithActions:&local_0x20];
    r25 = [(id)r24 imageWithRenderingMode:1];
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
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextScaleCTM, r1, arg1, v30, arg3);
    r3 = [arg0[0x20] CGColor];
    r4 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r3, v30, arg3);
    r5 = [arg0[0x20] CGColor];
    r6 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r5, v30, arg3);
    r7 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, v30, arg3);
    r8 = DY_SDK_CALL(CGContextSetLineJoin, r1, 1, v30, arg3);
    r9 = [arg0[0x28] isEqualToString:@"clock"];
    if (!r9) goto label_0x41ec94;
    r10 = [UIBezierPath bezierPathWithOvalInRect:@"clock"];
    r11 = [(id)r10 setLineWidth:@"clock"];
    r12 = [(id)r10 stroke];
    r13 = DY_SDK_CALL(CGContextSetLineWidth, r1, 1, @"clock", arg3);
    r14 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1, @"clock", arg3);
    r15 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1, @"clock", arg3);
    goto label_0x41ee18;

label_0x41ec94: ;
    r16 = [arg0[0x28] isEqualToString:@"shop"];
    if (!r16) goto label_0x41ed74;
    r17 = [UIBezierPath bezierPath];
    r18 = [(id)r17 moveToPoint:@"shop"];
    r19 = [(id)r17 addLineToPoint:@"shop"];
    r20 = [(id)r17 addLineToPoint:@"shop"];
    r21 = [(id)r17 addQuadCurveToPoint:@"shop" controlPoint:v3];
    r22 = [(id)r17 addLineToPoint:@"shop"];
    r23 = [(id)r17 addQuadCurveToPoint:@"shop" controlPoint:v3];
    r24 = [(id)r17 closePath];
    r25 = [(id)r17 setLineWidth:@"shop"];
    if (arg0[0x38] != 1) goto label_0x41ee24;
    r26 = [(id)r17 fill];
    goto label_0x41ee28;
    r27 = [(id)r26 bezierPathWithRoundedRect:@"shop" cornerRadius:v3];
    r28 = [(id)r27 setLineWidth:@"shop"];
    r29 = [(id)r27 stroke];
    r30 = DY_SDK_CALL(CGContextSetLineWidth, r1, @"shop");
    r31 = DY_SDK_CALL(CGContextMoveToPoint, r1, @"shop");
    r32 = DY_SDK_CALL(CGContextAddLineToPoint, r1, @"shop");
    r33 = DY_SDK_CALL(CGContextMoveToPoint, r1, @"shop");
    r34 = DY_SDK_CALL(CGContextAddLineToPoint, r1, @"shop");
    r35 = DY_SDK_CALL(CGContextMoveToPoint, r1, @"shop");
    r36 = DY_SDK_CALL(CGContextAddLineToPoint, r1, @"shop");
    r37 = DY_SDK_CALL(CGContextMoveToPoint, r1, @"shop");

label_0x41ee18: ;
    r38 = DY_SDK_CALL(CGContextAddLineToPoint);
    r39 = DY_SDK_CALL(CGContextStrokePath, r1);
    goto label_0x41eee8;

label_0x41ee24: ;
    r40 = [(id)v0 stroke];

label_0x41ee28: ;
    r41 = [UIBezierPath bezierPath];
    r42 = [(id)r41 moveToPoint:v2];
    r43 = [(id)r41 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r44 = [(id)r41 addLineToPoint:1];
    r45 = [(id)r41 setLineWidth:1];
    r46 = [(id)r41 stroke];
    if (arg0[0x38] != 1) goto label_0x41eee4;
    r47 = DY_SDK_CALL(CGContextSetBlendMode, r1, 16, 1);
    r48 = DY_SDK_CALL(CGContextSetLineWidth, r1, 16, 1);
    r49 = DY_SDK_CALL(CGContextMoveToPoint, r1, 16, 1);
    r50 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, r1, 16, 1);
    r51 = DY_SDK_CALL(CGContextStrokePath, r1, 16, 1);
    r52 = DY_SDK_CALL(CGContextSetBlendMode, r1, 0, 1);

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
    r1 = [UIColor labelColor];

label_0x41ef38: ;
    r2 = hook_or_fn_0x41aee8(r1);
    r3 = [NSString stringWithFormat:@"pact|%@|%@|%.1f"];
    r4 = hook_or_fn_0x41afb8(r2, @"pact|%@|%@|%.1f");
    r5 = [(id)r4 objectForKey:r3];
    if (!r5) goto label_0x41efb0;
    goto label_0x41f094;

label_0x41efb0: ;
    r6 = [((arg0 == 0) ? @"menu" : arg0) isEqualToString:@"plus"];
    if (!r6) goto label_0x41efc8;
    goto label_0x41f044;

label_0x41efc8: ;
    r7 = [((arg0 == 0) ? @"menu" : arg0) isEqualToString:@"search"];
    if (!r7) goto label_0x41efe8;
    goto label_0x41f044;

label_0x41efe8: ;
    r8 = [((arg0 == 0) ? @"menu" : arg0) isEqualToString:@"threads"];
    if (!r8) goto label_0x41f008;
    goto label_0x41f044;

label_0x41f008: ;
    r9 = [((arg0 == 0) ? @"menu" : arg0) isEqualToString:@"menu"];
    if (!r9) goto label_0x41f028;
    goto label_0x41f044;

label_0x41f028: ;
    r10 = [((arg0 == 0) ? @"menu" : arg0) isEqualToString:@"more_dots"];
    if (!r10) goto label_0x41f0b8;

label_0x41f044: ;
    r11 = hook_or_fn_0x41b148();
    r12 = hook_or_fn_0x41b1a4(r11, r1, 0);
    if (!r12) goto label_0x41f094;
    r13 = hook_or_fn_0x41afb8(r11, r1, 0);
    r14 = [(id)r13 setObject:r12 forKey:r3];
    return r12;
    r15 = [UIGraphicsImageRendererFormat preferredFormat];
    r16 = UIScreen.mainScreen;
    r17 = [(id)r16 scale];
    r18 = [(id)r15 setScale:r12];
    r19 = [(id)r15 setOpaque:0];
    r20 = [[UIGraphicsImageRenderer alloc] initWithSize:r15 format:r3];
    r21 = [(id)r20 imageWithActions:&local_0x18];
    r22 = [(id)r21 imageWithRenderingMode:1];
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
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGContextScaleCTM, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] CGColor];
    r4 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r3, arg2, arg3);
    r5 = [arg0[0x20] CGColor];
    r6 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r5, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextSetLineWidth, r1, 1, arg2, arg3);
    r10 = [arg0[0x28] isEqualToString:@"chevron_down"];
    if (!r10) goto label_0x41f22c;
    r11 = DY_SDK_CALL(CGContextSetLineWidth, r1, 1, @"chevron_down", arg3);
    r12 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1, @"chevron_down", arg3);
    r13 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1, @"chevron_down", arg3);
    r14 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1, @"chevron_down", arg3);
    return DY_SDK_CALL(CGContextStrokePath, r1, 1, @"chevron_down", arg3);

label_0x41f22c: ;
    r15 = [arg0[0x28] isEqualToString:@"discover_people"];
    if (!r15) goto label_0x41f32c;
    r16 = [UIBezierPath bezierPathWithOvalInRect:@"discover_people"];
    r17 = [(id)r16 setLineWidth:@"discover_people"];
    r18 = [(id)r16 stroke];
    r19 = [UIBezierPath bezierPath];
    r20 = [(id)r19 moveToPoint:@"discover_people"];
    r21 = [(id)r19 addCurveToPoint:@"discover_people" controlPoint1:v3 controlPoint2:v4];
    r22 = [(id)r19 setLineWidth:@"discover_people"];
    r23 = [(id)r19 setLineCapStyle:1];
    r24 = [(id)r19 stroke];
    r25 = DY_SDK_CALL(CGContextSetLineWidth, r1, 1);
    r26 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1);
    r27 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1);
    r28 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1);
    r29 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1);
    goto label_0x41f408;

label_0x41f32c: ;
    r30 = [r16[0x28] isEqualToString:@"at_id"];
    if (!r30) goto label_0x41f41c;
    r31 = [UIBezierPath bezierPathWithOvalInRect:@"at_id"];
    r32 = [(id)r31 setLineWidth:@"at_id"];
    r33 = [(id)r31 stroke];
    r34 = [UIBezierPath bezierPathWithArcCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r35 = [(id)r34 setLineWidth:1];
    r36 = [(id)r34 setLineCapStyle:1];
    r37 = [(id)r34 stroke];
    r38 = DY_SDK_CALL(CGContextSetLineWidth, r1, 1);
    r39 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1);
    r40 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1);
    r41 = DY_SDK_CALL(CGContextAddQuadCurveToPoint, r1, 1);
    r42 = DY_SDK_CALL(CGContextStrokePath, r1, 1);
    return r31;

label_0x41f41c: ;
    return v0;

label_0x41f408: ;
    return (DYVal)DYVal();
}

// [0x41f910..0x41f92c] // Refs: UIColor
DYVal hook_or_fn_0x41f910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
}

// [0x41f92c..0x41fa10] // GlobalBlock struct @ 0x74c238 | Refs: NSData, UIImage
DYVal __global_block_invoke_0x41f92c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSData dataWithBytesNoCopy:/* Embedded Asset: Resources/asset_png_35_0x610710.png */ &kAsset_0x610710 length:1005 freeWhenDone:0];
    r2 = [UIImage imageWithData:r1 scale:1005];
    r3 = [(id)r2 CGImage];
    if (!r3) goto label_0x41f9e8;
    r4 = [(id)r2 CGImage];
    r5 = DY_SDK_CALL(CGImageCreateWithImageInRect, r4, arg1, r1, 1005);
    if (!r5) goto label_0x41f9e8;
    r6 = [UIImage imageWithCGImage:r5 scale:0 orientation:0];
    g_data_0x88fd58 = r6;
    r7 = DY_SDK_CALL(CGImageRelease, r5, arg1, r5, 0);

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
    r3 = [(id)arg2 type];
    if (r3) goto label_0x41fe5c;
    r4 = [(id)arg2 allTouches];
    r5 = [(id)r4 anyObject];
    if (!r5) goto label_0x41fe58;
    r6 = [(id)r5 phase];
    if (r6) goto label_0x41fe58;
    r7 = [(id)r5 locationInView:arg0];
    r8 = [NSValue valueWithCGPoint:arg0];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bef3, r8, 1);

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
    r3 = [(id)arg0 viewIfLoaded];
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
    r3 = [(id)arg0 viewIfLoaded];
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
    r3 = [(id)arg0 viewIfLoaded];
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
    r3 = [(id)arg2 window];
    if (!r3) goto label_0x4200cc;
    r4 = hook_or_fn_0x02c6b4(arg2, arg1, arg2, arg3);
    if (!r4) goto label_0x4200b4;
    r5 = [(id)arg2 window];
    r6 = [(id)arg2 convertPoint:r5 toView:arg3];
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
    r3 = [(id)arg2 window];
    if (!r3) goto label_0x420184;
    r4 = hook_or_fn_0x02c6b4(arg2, arg1, arg2, arg3);
    if (!r4) goto label_0x420164;
    r5 = [(id)arg2 window];
    r6 = [(id)arg2 convertPoint:r5 toView:arg3];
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
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x420208;
    r4 = [(id)arg0 _stopLikeAnimation];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x420234;
    r6 = [(id)arg0 likeButton];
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
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x42026c;
    r4 = [(id)arg0 _stopLikeAnimation];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x420298;
    r6 = [(id)arg0 likeButton];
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
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4202d0;
    r4 = [(id)arg0 _stopLikeAnimation];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x4202fc;
    r6 = [(id)arg0 likeButton];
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
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(_stopLikeAnimation), arg2, arg3);
    if (!(r3 & 1)) goto label_0x420334;
    r4 = [(id)arg0 _stopLikeAnimation];
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r5 & 1)) goto label_0x420360;
    r6 = [(id)arg0 likeButton];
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
    r4 = [(id)arg2 window];
    if (!r4) goto label_0x4203f8;
    r5 = hook_or_fn_0x02c6b4(arg2);
    if (!r5) goto label_0x4203f4;
    r6 = [(id)arg2 window];
    r7 = [(id)arg2 convertPoint:r6 toView:v3];
    r8 = hook_or_fn_0x420da8(r5, r6);

label_0x4203f8: ;
    r9 = (g_data_0x88fcb0)(arg0, arg1, arg2);
    r10 = hook_or_fn_0x45ed8c(r9, arg1, arg2);
    if (!r10) goto label_0x42044c;
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(doubleClickAnimationView), arg2);
    if (!(r11 & 1)) goto label_0x42044c;
    r12 = [(id)arg0 doubleClickAnimationView];
    if (!r12) goto label_0x420448;
    r13 = [(id)r12 setHidden:1];
    r14 = [(id)r12 setAlpha:0.0];
    r15 = [(id)r12 removeFromSuperview];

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
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isScreenDoubleClick), arg2, v30);
    if (!(r2 & 1)) goto label_0x420494;
    r3 = [(id)arg0 isScreenDoubleClick];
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
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isScreenDoubleClick));
    if (!(r8 & 1)) goto label_0x4204e0;
    r9 = [(id)arg0 isScreenDoubleClick];
    if (!(r9 & 1)) goto label_0x4204e0;

label_0x4204d4: ;
    goto label_0x420668;
    r10 = [(id)arg0 valueForKey:@"model"];
    r11 = [(id)r10 valueForKey:@"userDigged"];
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, @selector(boolValue), @"userDigged");
    if (!(r12 & 1)) goto label_0x4205c8;
    r13 = [(id)r11 boolValue];
    goto label_0x4205cc;
    r14 = [(id)arg0 valueForKey:@"model"];
    r15 = [(id)r14 valueForKey:@"userDigged"];
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, r15, @selector(boolValue), @"userDigged");
    if (!(r16 & 1)) goto label_0x420578;
    r17 = [(id)r15 boolValue];
    *&local_0x38 = /* weak */ arg0;
    r18 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"), &local_0x8);
    goto label_0x420688;

label_0x4205c8: ;

label_0x4205cc: ;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, &local_0x8, @selector(viewElement));
    if (!(r19 & 1)) goto label_0x4205f4;
    r20 = [&local_0x8 viewElement];
    goto label_0x4205f8;

label_0x4205f4: ;

label_0x4205f8: ;
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(likeButton));
    if (!(r21 & 1)) goto label_0x420620;
    r22 = [0 likeButton];
    goto label_0x420624;

label_0x420620: ;

label_0x420624: ;
    r23 = [UIButton class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r23);
    if (!(r24 & 1)) goto label_0x420648;
    goto label_0x42064c;

label_0x420648: ;

label_0x42065c: ;

label_0x420668: ;
    return (g_data_0x88fcb8)(&local_0x8, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"), arg2);
    if (!0) goto label_0x420684;
    if (!0) goto label_0x420684;
    r25 = hook_or_fn_0x3e5ef4(0, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"), arg2);
    return arg2;
    r26 = __Unwind_Resume(arg2, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"), arg2);
    goto label_0x4206b0;
    goto label_0x4206cc;
    goto label_0x4206d8;
    if (((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？") != 1) goto label_0x4206a0;
    r27 = DY_SDK_CALL(objc_begin_catch, r26, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"), arg2);
    r28 = DY_SDK_CALL(objc_end_catch, r27, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"), arg2);
    goto label_0x420580;

label_0x4206cc: ;
    goto label_0x4206dc;

label_0x4206d8: ;

label_0x4206dc: ;
    if (w1 != 1) goto label_0x4206a0;
    r29 = DY_SDK_CALL(objc_begin_catch, v0);
    r30 = DY_SDK_CALL(objc_end_catch, r29);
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
    r4 = [(id)arg2 window];
    if (!r4) goto label_0x420780;
    r5 = hook_or_fn_0x02c6b4(arg2);
    if (!r5) goto label_0x42077c;
    r6 = [(id)arg2 window];
    r7 = [(id)arg2 convertPoint:r6 toView:v3];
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
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(likeButton), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4207f8;
    r3 = [(id)arg0 likeButton];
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
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isScreenDoubleClick), v30, arg3);
    if (!(r2 & 1)) goto label_0x42083c;
    r3 = [(id)arg0 isScreenDoubleClick];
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
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(likeButton));
    if (!(r8 & 1)) goto label_0x4208c4;
    r9 = [(id)arg0 likeButton];
    r10 = [(id)arg0 valueForKey:@"model"];
    r11 = [(id)r10 valueForKey:@"userDigged"];
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, @selector(boolValue), @"userDigged");
    if (!(r12 & 1)) goto label_0x420964;
    r13 = [(id)r11 boolValue];
    goto label_0x420968;

label_0x4208c4: ;

label_0x4208c8: ;
    goto label_0x420970;
    r14 = [(id)arg0 valueForKey:@"model"];
    r15 = [(id)r14 valueForKey:@"userDigged"];
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, r15, @selector(boolValue), @"userDigged");
    if (!(r16 & 1)) goto label_0x420924;
    r17 = [(id)r15 boolValue];
    *&local_0x28 = /* weak */ arg0;
    r18 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"), &local_0x0);

label_0x42095c: ;
    return v0;

label_0x420964: ;

label_0x420970: ;
    return (g_data_0x88fcd8)(&local_0x0, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"));
    r19 = hook_or_fn_0x4509b4(&local_0x0, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"));
    if (!r19) goto label_0x420994;
    if (!1) goto label_0x420994;
    if (!r14) goto label_0x420994;
    r20 = hook_or_fn_0x3e5ef4(r14, ((r17 != 0) ? @"确认取消点赞？" : @"确认点赞？"));

label_0x420994: ;
    return r14;
    goto label_0x4209b8;
    r21 = __Unwind_Resume(r14);
    goto label_0x4209cc;
    if (w1 != 1) goto label_0x4209b0;
    r22 = DY_SDK_CALL(objc_begin_catch, r21);
    r23 = DY_SDK_CALL(objc_end_catch, r22);
    goto label_0x4208c8;
    if (w1 != 1) goto label_0x4209b0;
    r24 = DY_SDK_CALL(objc_begin_catch, r23);
    r25 = DY_SDK_CALL(objc_end_catch, r24);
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
    r2 = [(id)arg0 setHidden:1];
    return [(id)arg0 setAlpha:0.0];

label_0x420c3c: ;
    return (g_data_0x88fd40)(arg0, arg1, g_data_0x88fd40);
}

// [0x420c50..0x420c98]
DYVal hook_or_fn_0x420c50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ed8c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x420c80;
    r2 = [(id)arg0 setHidden:1];
    r3 = [(id)arg0 setAlpha:0.0];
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
    r2 = [(id)arg0 setHidden:1];
    r3 = [(id)arg0 setAlpha:0.0];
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
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(favoriteButton), arg2, arg3);
    if (!(r1 & 1)) goto label_0x420d2c;
    r2 = [(id)arg0 favoriteButton];
    r3 = [UIButton class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x420d60;

label_0x420d2c: ;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(button));
    if (!(r5 & 1)) goto label_0x420d5c;
    r6 = [(id)arg0 button];
    r7 = [UIButton class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7);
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
    r1 = [(id)*(arg0 + 0x20) onLikeTapped];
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
    r3 = [(id)arg0 isViewLoaded];
    if (!r3) goto label_0x4211e4;
    r4 = [(id)arg0 view];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x4211e0;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bef1, arg2, arg3);
    r7 = DY_SDK_CALL(CACurrentMediaTime, r6, 0x88bef1, arg2, arg3);
    if ((d10 - d0) > 0.22) goto label_0x4211dc;
    if (!r6) goto label_0x420e60;
    r8 = [(id)r6 doubleValue];
    if ((d10 - (d10 - d0)) > 0.22) goto label_0x4211dc;

label_0x420e60: ;
    g_data_0x88fc18 = d10;
    r9 = [NSNumber numberWithDouble:d0];
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bef1, r9, 1);
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bef2, kCFBooleanTrue, 1);
    if (d8 != d0) goto label_0x420ec0;
    r12 = [(id)r5 bounds];
    r13 = DY_SDK_CALL(CGRectGetMidX, r12, 0x88bef2, kCFBooleanTrue, 1);
    r14 = [(id)r5 bounds];
    r15 = DY_SDK_CALL(CGRectGetMidY, r14, 0x88bef2, kCFBooleanTrue, 1);

label_0x420ec0: ;
    if (!(r1 & 1)) goto label_0x420f14;
    if (!arg0) goto label_0x420fc0;
    r16 = [(id)arg0 isViewLoaded];
    if (!r16) goto label_0x420fc0;
    r17 = [(id)arg0 view];
    r18 = DY_SDK_CALL(objc_getAssociatedObject, r17, 0x88bf3d);
    if (!r18) goto label_0x420f0c;
    r19 = [(id)r18 isHidden];
    if (!(r19 & 1)) goto label_0x4211fc;

label_0x420f0c: ;
    goto label_0x420fdc;

label_0x420f14: ;
    if (!arg0) goto label_0x420fc0;
    r20 = [(id)g_data_0x88f670 allObjects];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0xe0 objects:&local_0x120 count:16];
    if (!r21) goto label_0x420fdc;

label_0x420f48: ;

label_0x420f4c: ;
    if ((*v8) == g_data_0x88f000) goto label_0x420f5c;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x420f5c: ;
    r23 = [v8[0] window];
    if (!r23) goto label_0x420fa0;
    r24 = hook_or_fn_0x02c6b4(v8[0]);
    if (r24 != arg0) goto label_0x420fa0;
    r25 = hook_or_fn_0x3db588(v8[0], 0);
    if (!r25) goto label_0x420fc8;
    if ((0 + 1) < r21) goto label_0x420f4c;
    r26 = [(id)r20 countByEnumeratingWithState:&local_0xe0 objects:&local_0x120 count:16];
    if (r26) goto label_0x420f48;
    goto label_0x420fdc;

label_0x420fc0: ;
    goto label_0x420fe0;

label_0x420fc8: ;
    r27 = [v8[0] buttonImageView];
    if (!r27) goto label_0x42102c;
    r28 = [(id)r27 window];
    if (!r28) goto label_0x42102c;
    r29 = [(id)r27 superview];
    r30 = [(id)r27 center];
    r31 = [(id)r29 convertPoint:r5 toView:v3];
    goto label_0x42106c;
    r32 = [(id)r5 bounds];
    if (!r1) goto label_0x421054;
    r33 = DY_SDK_CALL(CGRectGetMidX, r32, r5);
    r34 = [(id)r5 bounds];
    r35 = DY_SDK_CALL(CGRectGetHeight, r34, r5);
    goto label_0x42106c;

label_0x421054: ;
    r36 = DY_SDK_CALL(CGRectGetWidth);

label_0x42106c: ;
    r37 = hook_or_fn_0x41b4ac();
    r38 = [[DIInsMotionHeartView alloc] initWithFrame:r37 presetIndex:v3];
    r39 = [(id)r38 setCenter:r37];
    r40 = DY_SDK_CALL(arc4random_uniform, 2, r37);
    r41 = DY_SDK_CALL(arc4random_uniform, 6, r37);
    r42 = DY_SDK_CALL(CGAffineTransformMakeScale, r41, r37);
    r43 = DY_SDK_CALL(CGAffineTransformMakeRotation, r42, r37);
    r44 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x120, &local_0xe0, r37);
    r45 = [(id)r38 setTransform:&local_0x120];
    r46 = [(id)r5 addSubview:r38];
    r47 = [UIView animateWithDuration:0x20000 delay:&local_0x70 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x42128c;
    return arg0;

label_0x4211fc: ;
    r48 = [(id)r38 likePill];
    r49 = [(id)r48 isHidden];
    if (!(r49 & 1)) goto label_0x42121c;
    goto label_0x421284;

label_0x42121c: ;
    r50 = [(id)r38 likePill];
    r51 = [(id)r50 iconIV];
    r52 = [(id)r51 window];
    if (!r52) goto label_0x420f0c;
    r53 = [(id)r38 likePill];
    r54 = [(id)r53 iconIV];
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
    r1 = [arg0[0x20] setCenter:arg2];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformMakeRotation, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0x40), &local_0x30, arg2, arg3);
    r5 = [arg0[0x20] setTransform:(v29 - 0x40)];
    return r5;
}

// [0x4212c8..0x4214cc] // Refs: CAKeyframeAnimation, CAMediaTimingFunction, UIBezierPath, UIView
DYVal hook_or_fn_0x4212c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal v2, v3, v30, v4, v5, v6;
    if (!arg0[0x20]) goto label_0x42131c;
    r1 = [arg0[0x20] window];
    if (!r1) goto label_0x421324;
    r2 = [arg0[0x20] superview];
    r3 = [arg0[0x20] center];
    r4 = [(id)r2 convertPoint:arg0[0x28] toView:arg3];
    goto label_0x421328;

label_0x42131c: ;
    goto label_0x42132c;

label_0x421324: ;

label_0x42132c: ;
    r5 = [UIBezierPath bezierPath];
    r6 = [(id)r5 moveToPoint:v2];
    r7 = [(id)r5 addQuadCurveToPoint:v2 controlPoint:v3];
    r8 = [CAKeyframeAnimation animationWithKeyPath:@"position"];
    r9 = [(id)r5 CGPath];
    r10 = [(id)r8 setPath:r9];
    r11 = [(id)r8 setDuration:r9];
    r12 = [CAMediaTimingFunction functionWithControlPoints:r9 :v3 :v4 :v5];
    r13 = [(id)r8 setTimingFunction:r12];
    r14 = [(id)r8 setFillMode:(*kCAFillModeForwards)];
    r15 = [(id)r8 setRemovedOnCompletion:0];
    r16 = [arg0[0x30] layer];
    r17 = [(id)r16 addAnimation:r8 forKey:@"di_fly_pos"];
    r18 = [UIView animateWithDuration:0 delay:&local_0x48 options:&local_0x0 animations:v5 completion:v6];
    return v30;

label_0x421328: ;
    return (DYVal)DYVal();
}

// [0x4214cc..0x4214fc]
DYVal hook_or_fn_0x4214cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x4214fc..0x4215bc] // Refs: DIXFeedBottomOverlay
DYVal hook_or_fn_0x4214fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x28], 0x88bef2, 0, 1);
    if (!arg0[0x30]) goto label_0x421580;
    if (arg0[0x40] != 1) goto label_0x421588;
    if (!arg0[0x30]) goto label_0x42159c;

label_0x421550: ;
    r3 = [DIXFeedBottomOverlay class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x30], r3);
    if ((r4 & 1)) goto label_0x421594;
    r5 = [arg0[0x30] superview];
    if (!r5) goto label_0x42159c;
    goto label_0x421550;

label_0x421580: ;
    return v0;
    r6 = hook_or_fn_0x3e5114(arg0[0x30], arg0[0x38]);
    goto label_0x4215a4;
    r7 = [(id)r5 commitLikeHeartPreset:arg0[0x38]];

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
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 setTransform:&local_0x30];
    r3 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg0;

label_0x421638: ;
    return (DYVal)DYVal();
}

// [0x421644..0x421660]
DYVal hook_or_fn_0x421644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x421660..0x421698]
DYVal hook_or_fn_0x421660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!*(arg0 + 0x28)) goto label_0x421690;
    r1 = [(id)*(arg0 + 0x28) onLikeTappedWithExtraInfo:arg0[0x20]];
    return *(arg0 + 0x28);

label_0x421690: ;
    return v0;
}

// [0x421698..0x421800] // Refs: NSValue, UIGestureRecognizer
DYVal hook_or_fn_0x421698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = [UIGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x421734;
    r3 = [(id)arg0 view];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x421730;
    r5 = [(id)arg0 view];
    r6 = [(id)r5 window];
    r7 = [(id)arg0 locationInView:r6];
    goto label_0x4217e8;

label_0x421730: ;

label_0x421734: ;
    r8 = [NSValue class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r8);
    if (!(r9 & 1)) goto label_0x4217a4;
    r10 = [(id)arg0 CGPointValue];
    if (d8 == d0) goto label_0x4217a4;
    r11 = [(id)arg1 window];
    if (!r11) goto label_0x4217e8;
    r12 = [(id)arg1 window];
    r13 = [(id)arg1 convertPoint:r12 toView:v3];
    goto label_0x4217e8;

label_0x4217a4: ;
    r14 = [(id)arg1 window];
    r15 = DY_SDK_CALL(objc_getAssociatedObject, r14, 0x88bef3);
    if (!r15) goto label_0x4217e4;
    r16 = [(id)r15 CGPointValue];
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
    r1 = [super initWithFrame:CGRectMake(frame, presetIndex, d2, d3)];
    if (!r1) goto label_0x41f794;
    r1->_presetIndex = frame;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 bounds];
    r6 = [[UIView alloc] initWithFrame:CGRectMake(frame, presetIndex, d2, d3)];
    r7 = [(id)r6 setAutoresizingMask:18];
    r8 = [UIColor clearColor];
    r9 = [(id)r6 setBackgroundColor:r8];
    r10 = [(id)r1 addSubview:r6];
    tmp11 = (((frame - (9 + (9 << 3))) < 0) ? ((frame - (9 + (9 << 3))) + 9) : (frame - (9 + (9 << 3))));
    r12 = CAGradientLayer.layer;
    r1->_gradientLayer = r12;
    r13 = [(id)r6 bounds];
    r14 = [r1->_gradientLayer setFrame:CGRectMake(frame, presetIndex, d2, d3)];
    r15 = hook_or_fn_0x41f910(frame, @selector(initWithFrame:), r6, presetIndex);
    r16 = [(id)r15 CGColor];
    r17 = hook_or_fn_0x41f910(v23, @selector(initWithFrame:), r6, presetIndex);
    r18 = [(id)r17 CGColor];
    r19 = hook_or_fn_0x41f910(tmp11[0x8], @selector(initWithFrame:), r6, presetIndex);
    r20 = [(id)r19 CGColor];
    r21 = [NSArray arrayWithObjects:&local_0x10 count:3];
    r22 = [r1->_gradientLayer setColors:r21];
    r23 = [r1->_gradientLayer setLocations:@[@(0.0), @(0.48), @(1.0)]];
    r24 = [r1->_gradientLayer setStartPoint:@[@(0.0), @(0.48), @(1.0)]];
    r25 = [r1->_gradientLayer setEndPoint:@[@(0.0), @(0.48), @(1.0)]];
    r26 = [CABasicAnimation animationWithKeyPath:@"locations"];
    r27 = [(id)r26 setFromValue:@[@(-0.12), @(0.42), @(0.96)]];
    r28 = [(id)r26 setToValue:@[@(0.04), @(0.58), @(1.12)]];
    r29 = [(id)r26 setDuration:@[@(0.04), @(0.58), @(1.12)]];
    r30 = [(id)r26 setAutoreverses:1];
    r31 = [(id)r26 setRepeatCount:1];
    r32 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r33 = [(id)r26 setTimingFunction:r32];
    r34 = [r1->_gradientLayer addAnimation:r26 forKey:@"di_grad_shimmer"];
    if (g_data_0x88fd60 != -1) goto label_0x41f7b4;

label_0x41f668: ;
    r35 = CALayer.layer;
    r1->_maskLayer = r35;
    r36 = [(id)r6 bounds];
    r37 = [r1->_maskLayer setFrame:CGRectMake(d0, d1, d2, d3)];
    r38 = [r1->_maskLayer setContentsGravity:(*kCAGravityResizeAspect)];
    r39 = [(id)g_data_0x88fd58 CGImage];
    r40 = [r1->_maskLayer setContents:r39];
    r41 = [r1->_gradientLayer setMask:r1->_maskLayer];
    r42 = [(id)r6 layer];
    r43 = [(id)r42 addSublayer:r1->_gradientLayer];
    r44 = [UIColor blackColor];
    r45 = [(id)r44 CGColor];
    r46 = [(id)r1 layer];
    r47 = [(id)r46 setShadowColor:r45];
    r48 = [(id)r1 layer];
    r49 = [(id)r48 setShadowOpacity:r45];
    r50 = [(id)r1 layer];
    r51 = [(id)r50 setShadowRadius:r45];
    r52 = [(id)r1 layer];
    r53 = [(id)r52 setShadowOffset:r45];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x41f7cc;
    return r1;

label_0x41f7b4: ;
    r54 = DY_SDK_CALL(dispatch_once, 0x88fd60, __global_block_0x41f92c);
    goto label_0x41f668;

label_0x41f7cc: ;

label_0x41f794: ;
    return (id)DYVal();
}

// [0x41f7d0..0x41f860]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [CATransaction begin];
    r3 = [CATransaction setDisableActions:1];
    r4 = [self bounds];
    r5 = [self gradientLayer];
    r6 = [(id)r5 setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = [self bounds];
    r8 = [self maskLayer];
    r9 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];
    r10 = [CATransaction commit];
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

// [0x41f8e8..0x41f910]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
