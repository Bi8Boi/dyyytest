// ============================================================================
//  TKKSFeatherMistView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSFeatherMistView : UIView
//  Layout    : Binary Class @ 0x8895f8 | Instance Size: 56 bytes
//  Members   : 8 ivars, 8 properties, 21 methods, 20 helper/hook funcs
//  Class Refs: CABackdropLayer, CAFilter, CAGradientLayer, CATransaction, NSArray, NSCache, NSDictionary, NSNumber (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x13d7fc..0x13d948] // Refs: NSArray, NSDictionary, UIColor, UIFont
DYVal hook_or_fn_0x13d7fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x18, local_0x28, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, arg1, arg1, v30, arg3);
    r2 = [arg0[0x20] objectAtIndexedSubscript:0];
    r3 = [(id)r2 CGColor];
    r4 = [arg0[0x20] objectAtIndexedSubscript:1];
    r5 = [(id)r4 CGColor];
    r6 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r7 = DY_SDK_CALL(CGGradientCreateWithColors, r1, r6, 0, 2);
    r8 = [(id)arg1 CGContext];
    r9 = DY_SDK_CALL(CGContextDrawLinearGradient, r8, r7, 0, 2);
    r10 = DY_SDK_CALL(CGGradientRelease, r7, r7, 0, 2);
    r11 = DY_SDK_CALL(CGColorSpaceRelease, r1, r7, 0, 2);
    r12 = [UIFont systemFontOfSize:0 weight:2];
    r13 = [UIColor whiteColor];
    r14 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r15 = [arg0[0x28] sizeWithAttributes:r14];
    r16 = [arg0[0x28] drawInRect:r14 withAttributes:&local_0x8];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x13d944;
    return r6;

label_0x13d944: ;
    return (DYVal)DYVal();
}

// [0x13d948..0x13da58] // Refs: NSArray, UIBezierPath, UIColor
DYVal hook_or_fn_0x13d948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = [UIBezierPath bezierPathWithOvalInRect:v30];
    r2 = [(id)r1 addClip];
    r3 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r1, arg1, v30, arg3);
    r4 = [UIColor colorWithWhite:v30 alpha:arg3];
    r5 = [(id)r4 CGColor];
    r6 = [UIColor colorWithWhite:v30 alpha:arg3];
    r7 = [(id)r6 CGColor];
    r8 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r9 = DY_SDK_CALL(CGGradientCreateWithColors, r3, r8, 0, 2);
    r10 = [(id)arg1 CGContext];
    r11 = DY_SDK_CALL(CGContextDrawLinearGradient, r10, r9, 0, 2);
    r12 = DY_SDK_CALL(CGGradientRelease, r9, r9, 0, 2);
    r13 = DY_SDK_CALL(CGColorSpaceRelease, r3, r9, 0, 2);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x13da54;
    return r8;

label_0x13da54: ;
    return (DYVal)DYVal();
}

// [0x13da58..0x13da7c] // GlobalBlock struct @ 0x73e390 | Refs: NSCache
DYVal __global_block_invoke_0x13da58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[NSCache alloc] init];
    g_data_0x88d290 = r1;
    return g_data_0x88d290;
}

// [0x13da7c..0x13daa8] // GlobalBlock struct @ 0x73e340 | Refs: TKKSImageLoader
DYVal __global_block_invoke_0x13da7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[TKKSImageLoader alloc] init];
    g_data_0x88d280 = r1;
    return g_data_0x88d280;
}

// [0x13e270..0x13e32c] // GlobalBlock struct @ 0x73e3e0 | Refs: UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x13e270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = [UIGraphicsImageRendererFormat defaultFormat];
    r2 = [(id)r1 setScale:arg2];
    r3 = [(id)r1 setOpaque:0];
    r4 = (&local_0x8[0x10])(&local_0x8, 0, 0, arg3);
    g_data_0x88d2a0 = r4;
    r5 = (&local_0x8[0x10])(&local_0x8, 1, 0, arg3);
    g_data_0x88d2a8 = r5;
    return r1;
}

// [0x13e32c..0x13e3a0] // Refs: UIGraphicsImageRenderer
DYVal hook_or_fn_0x13e32c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:arg0[0x20] format:arg3];
    r2 = [(id)r1 imageWithActions:&local_0x8];
    return r2;
}

// [0x13e3a0..0x13e4fc] // Refs: NSArray, UIColor
DYVal hook_or_fn_0x13e3a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard, v30;
    r1 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, arg1, arg1, v30, arg3);
    r2 = [UIColor colorWithWhite:v30 alpha:arg3];
    r3 = [(id)r2 CGColor];
    r4 = [UIColor colorWithWhite:v30 alpha:arg3];
    r5 = [(id)r4 CGColor];
    r6 = [UIColor colorWithWhite:v30 alpha:arg3];
    r7 = [(id)r6 CGColor];
    r8 = [UIColor colorWithWhite:v30 alpha:arg3];
    r9 = [(id)r8 CGColor];
    r10 = [NSArray arrayWithObjects:&local_0x28 count:4];
    r11 = DY_SDK_CALL(CGGradientCreateWithColors, r1, r10, &local_0x0, 4);
    r12 = [(id)arg1 CGContext];
    r13 = DY_SDK_CALL(CGContextDrawLinearGradient, r12, r11, 0, 4);
    r14 = DY_SDK_CALL(CGGradientRelease, r11, r11, 0, 4);
    r15 = DY_SDK_CALL(CGColorSpaceRelease, r1, r11, 0, 4);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x13e4f8;
    return r10;

label_0x13e4f8: ;
    return (DYVal)DYVal();
}

// [0x13e4fc..0x13e5bc] // GlobalBlock struct @ 0x73e230 | Refs: TKKSConfig, UIColor
DYVal __global_block_invoke_0x13e4fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v3, v4, v5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 customTextColor];
    if (!r2) goto label_0x13e554;
    r3 = [(id)r2 colorWithAlphaComponent:arg2];
    goto label_0x13e5a8;
    r4 = [(id)arg1 userInterfaceStyle];
    if (r4 != 2) goto label_0x13e57c;
    r5 = [UIColor colorWithWhite:arg2 alpha:arg3];
    goto label_0x13e5a8;

label_0x13e57c: ;
    r6 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r6;

label_0x13e554: ;
label_0x13e5a8: ;
    return (DYVal)DYVal();
}

// [0x13e5bc..0x13e67c] // GlobalBlock struct @ 0x73e250 | Refs: TKKSConfig, UIColor
DYVal __global_block_invoke_0x13e5bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v3, v4, v5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 customTextColor];
    if (!r2) goto label_0x13e614;
    r3 = [(id)r2 colorWithAlphaComponent:arg2];
    goto label_0x13e668;
    r4 = [(id)arg1 userInterfaceStyle];
    if (r4 != 2) goto label_0x13e63c;
    r5 = [UIColor colorWithWhite:arg2 alpha:arg3];
    goto label_0x13e668;

label_0x13e63c: ;
    r6 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r6;

label_0x13e614: ;
label_0x13e668: ;
    return (DYVal)DYVal();
}

// [0x13e67c..0x13e734] // GlobalBlock struct @ 0x73e270 | Refs: TKKSConfig, UIColor
DYVal __global_block_invoke_0x13e67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v3, v4, v5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 customTextColor];
    if (!r2) goto label_0x13e6d4;
    r3 = [(id)r2 colorWithAlphaComponent:arg2];
    goto label_0x13e720;
    r4 = [(id)arg1 userInterfaceStyle];
    if (r4 != 2) goto label_0x13e6f4;
    r5 = [UIColor colorWithWhite:arg2 alpha:arg3];
    goto label_0x13e720;

label_0x13e6f4: ;
    r6 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r6;

label_0x13e6d4: ;
label_0x13e720: ;
    return (DYVal)DYVal();
}

// [0x13e734..0x13e8a8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x13e734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0, v2, v3;
    if (arg0 hi 5) goto label_0x13e830;
    return ((0x13e770 + (0x5c223a[arg0] << 2)))(arg0, arg1, arg2, arg3);
    r1 = [UIGraphicsImageRendererFormat defaultFormat];
    r2 = [(id)r1 setOpaque:0];
    r3 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    goto label_0x13e7e8;
    goto label_0x13e830;
    r4 = [UIGraphicsImageRendererFormat defaultFormat];
    r5 = [(id)r4 setOpaque:0];
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r4 format:arg3];

label_0x13e7e8: ;
    r7 = [(id)v0 imageWithActions:v2];
    r8 = [(id)r7 imageWithRenderingMode:2];
    goto label_0x13e89c;
    goto label_0x13e830;

label_0x13e830: ;
    r9 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r10 = [UIImage systemImageNamed:@"person.badge.plus" withConfiguration:r9];
    if (!r10) goto label_0x13e884;
    r11 = [(id)r10 imageWithRenderingMode:2];
    goto label_0x13e884;
    if (r10) goto label_0x13e89c;
    r12 = [UIImage new];

label_0x13e89c: ;
    return r12;

label_0x13e884: ;
    return (DYVal)DYVal();
}

// [0x13e8a8..0x13e958] // GlobalBlock struct @ 0x73e2b0 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x13e8a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v2;
    r1 = [UIBezierPath bezierPath];

label_0x13e8f0: ;
    if (0 == 24) goto label_0x13e918;
    r2 = [(id)r1 moveToPoint:v2];
    r3 = [(id)r1 addLineToPoint:v2];
    goto label_0x13e8f0;

label_0x13e918: ;
    r4 = [(id)r1 setLineWidth:v2];
    r5 = [(id)r1 setLineCapStyle:1];
    r6 = [UIColor blackColor];
    r7 = [(id)r6 setStroke];
    r8 = [(id)r1 stroke];
    return arg1;
}

// [0x13e958..0x13ead4] // GlobalBlock struct @ 0x73e290 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x13e958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r4 = [(id)r1 addLineToPoint:arg2];
    r5 = [(id)r1 addLineToPoint:arg2];
    r6 = [(id)r1 addLineToPoint:arg2];
    r7 = [(id)r1 addLineToPoint:arg2];
    r8 = [(id)r1 addLineToPoint:arg2];
    r9 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r10 = [(id)r1 addLineToPoint:arg2];
    r11 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r12 = [(id)r1 addLineToPoint:arg2];
    r13 = [(id)r1 addLineToPoint:arg2];
    r14 = [(id)r1 addLineToPoint:arg2];
    r15 = [(id)r1 addLineToPoint:arg2];
    r16 = [(id)r1 closePath];
    r17 = [(id)r1 setLineWidth:arg2];
    r18 = [(id)r1 setLineCapStyle:1];
    r19 = [(id)r1 setLineJoinStyle:1];
    r20 = [UIColor blackColor];
    r21 = [(id)r20 setStroke];
    r22 = [(id)r1 stroke];
    return r1;
}

// [0x13ead4..0x13eb58] // Refs: TKKSConfig
DYVal hook_or_fn_0x13ead4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 customTextColor];
    if (!r2) goto label_0x13eb3c;
    r3 = [(id)r2 colorWithAlphaComponent:arg2];
    goto label_0x13eb44;
    return arg0;

label_0x13eb3c: ;
label_0x13eb44: ;
    return (DYVal)DYVal();
}

// [0x13eb58..0x13ebe0] // Refs: TKKSConfig
DYVal hook_or_fn_0x13eb58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 textColorForZone:arg1];
    if (!r2) goto label_0x13ebc4;
    r3 = [(id)r2 colorWithAlphaComponent:arg1];
    goto label_0x13ebcc;
    return arg0;

label_0x13ebc4: ;
label_0x13ebcc: ;
    return (DYVal)DYVal();
}

// [0x13ebe0..0x13ec8c] // Refs: TKKSConfig, UIFont
DYVal hook_or_fn_0x13ebe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 globalFontScale];
    r3 = [(id)r1 fontScaleForZone:arg0];
    r4 = [(id)r1 customFontOfSize:arg0 weight:arg3];
    if (!r4) goto label_0x13ec60;
    goto label_0x13ec78;
    r5 = [UIFont systemFontOfSize:arg0 weight:arg3];
    return r5;

label_0x13ec60: ;
label_0x13ec78: ;
    return (DYVal)DYVal();
}

// [0x13ec8c..0x13ed68] // Refs: UIFont
DYVal hook_or_fn_0x13ec8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    double d8 = 0.0;
    if (!arg0) goto label_0x13ed00;
    r1 = [(id)arg0 pointSize];
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x13ed14;
    r3 = [(id)arg1 length];
    if (!r3) goto label_0x13ed08;
    r4 = [UIFont fontWithName:arg1 size:arg3];
    goto label_0x13ed0c;

label_0x13ed00: ;
    goto label_0x13ed54;

label_0x13ed08: ;
    if (0) goto label_0x13ed54;

label_0x13ed14: ;
    if ((d8 + -1) <= 0.01) goto label_0x13ed4c;
    r5 = [(id)arg0 fontWithSize:v2];
    goto label_0x13ed54;

label_0x13ed4c: ;
    return arg0;

label_0x13ed0c: ;
label_0x13ed54: ;
    return (DYVal)DYVal();
}

// [0x13ed68..0x13ee10]
DYVal hook_or_fn_0x13ed68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (arg0 == arg1) goto label_0x13ede0;
    if (!arg0) goto label_0x13ede8;
    r1 = [(id)arg0 fontName];
    r2 = [(id)arg1 fontName];
    r3 = [(id)r1 isEqualToString:r2];
    if (!r3) goto label_0x13edf0;
    r4 = [(id)arg0 pointSize];
    r5 = [(id)arg1 pointSize];
    goto label_0x13edf4;

label_0x13ede0: ;
    goto label_0x13edfc;

label_0x13ede8: ;
    goto label_0x13edfc;

label_0x13edf0: ;
    return 0;

label_0x13edf4: ;
label_0x13edfc: ;
    return (DYVal)DYVal();
}

// [0x13ee10..0x13eec8] // Refs: TKKSConfig
DYVal hook_or_fn_0x13ee10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (!arg0) goto label_0x13ee6c;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 hasCustomFont];
    if (!r2) goto label_0x13ee70;
    r3 = [(id)r1 customFontPostScriptName];
    goto label_0x13ee74;

label_0x13ee6c: ;
    return v0;

label_0x13ee70: ;

label_0x13ee74: ;
    r4 = [(id)r1 globalFontScale];
    r5 = [(id)r1 fontScaleForZone:arg1];
    r6 = [(id)r1 textColorForZone:arg1];
    r7 = hook_or_fn_0x13eec8(arg0, 0, r6, 0);
    return r1;
}

// [0x13eec8..0x13f5e0] // Refs: UIButton, UILabel, WKWebView
DYVal hook_or_fn_0x13eec8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x0, local_0x40, local_0x48, local_0x50, local_0x58, local_0x60;
    DYVal stack_chk_guard, v2, v8;
    double d0 = 0.0, d2 = 0.0;
    if (!arg0) goto label_0x13f440;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = [(id)r2 containsString:@"AWEIMSkylightListView"];
    if (!(r3 & 1)) goto label_0x13ef24;

label_0x13ef1c: ;
    goto label_0x13f43c;

label_0x13ef24: ;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"WKWebView"));
    if ((r4 & 1)) goto label_0x13f440;
    if (!(arg3 & 1)) goto label_0x13ef48;
    goto label_0x13efe0;

label_0x13ef48: ;
    r5 = [(id)arg0 backgroundColor];
    if (!r5) goto label_0x13efd0;
    r6 = [(id)r5 getRed:&local_0x58 green:&local_0x50 blue:&local_0x48 alpha:&local_0x40];
    if (!r6) goto label_0x13efdc;
    if (d0 <= 0.65) goto label_0x13efdc;
    if ((d2 - d0) > 0.28) goto label_0x13efd8;

label_0x13efd0: ;
    goto label_0x13efdc;

label_0x13efd8: ;

label_0x13efe0: ;
    r7 = [UILabel class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x13f020;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf0);
    if (!r9) goto label_0x13f0ec;

label_0x13f014: ;
    goto label_0x13f13c;
    r10 = [UIButton class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r10);
    if (!(r11 & 1)) goto label_0x13f084;
    r12 = [(id)arg0 titleLabel];
    if (!r12) goto label_0x13f2fc;
    r13 = [(id)arg0 titleLabel];
    r14 = DY_SDK_CALL(objc_getAssociatedObject, r13, 0x88bdf0);
    if (!r14) goto label_0x13f248;

label_0x13f078: ;
    goto label_0x13f2a0;
    r15 = [(id)arg0 subviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x60 count:16];
    if (!r16) goto label_0x13ef1c;

label_0x13f0a8: ;
    if ((*v8) == (*v8)) goto label_0x13f0b8;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = hook_or_fn_0x13eec8((*v8)[0], arg1, arg2, 1);
    if ((0 + 1) < r16) goto label_0x13f0ac;
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x60 count:16];
    if (r19) goto label_0x13f0a8;
    goto label_0x13ef1c;

label_0x13f0ec: ;
    r20 = [(id)arg0 font];
    if (!r20) goto label_0x13f124;
    r21 = [(id)arg0 font];
    r22 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf0, r21, 1);
    if (r21) goto label_0x13f014;

label_0x13f124: ;
    r23 = [(id)arg0 font];
    r24 = hook_or_fn_0x13ec8c(r23, arg1);
    if (!1) goto label_0x13f15c;

label_0x13f15c: ;
    if (!r24) goto label_0x13f188;
    r25 = [(id)arg0 font];
    r26 = hook_or_fn_0x13ed68(r25, r24);
    if ((r26 & 1)) goto label_0x13f188;
    r27 = [(id)arg0 setFont:r24];

label_0x13f188: ;
    if ((1 & 1)) goto label_0x13f42c;
    r28 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf1);
    if (!arg2) goto label_0x13f1f0;
    if (!r28) goto label_0x13f394;

label_0x13f1b0: ;
    r29 = [(id)r28 getWhite:0 alpha:&local_0x58];
    if ((r29 & 1)) goto label_0x13f1d8;
    r30 = [(id)r28 getRed:0 green:0 blue:0 alpha:&local_0x58];
    if (!r30) goto label_0x13f3dc;

label_0x13f1d8: ;
    goto label_0x13f3e4;

label_0x13f1f0: ;
    if (!r28) goto label_0x13f42c;
    r31 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf2);
    r32 = [(id)arg0 textColor];
    r33 = [(id)r32 isEqual:r31];
    if (!r33) goto label_0x13f230;
    r34 = [(id)arg0 setTextColor:r28];

label_0x13f230: ;
    r35 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf2, 0, 1);
    r36 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf1, 0, 1);
    goto label_0x13f428;

label_0x13f248: ;
    r37 = [0 font];
    if (!r37) goto label_0x13f284;
    r38 = [0 font];
    r39 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88bdf0, r38, 1);
    if (r38) goto label_0x13f078;

label_0x13f284: ;
    r40 = [0 font];
    r41 = hook_or_fn_0x13ec8c(r40, arg1);
    if (!1) goto label_0x13f2c0;

label_0x13f2c0: ;
    if (!r41) goto label_0x13f2f0;
    r42 = [0 font];
    r43 = hook_or_fn_0x13ed68(r42, r41);
    if ((r43 & 1)) goto label_0x13f2f0;
    r44 = [0 setFont:r41];

label_0x13f2fc: ;
    if ((r28 & 1)) goto label_0x13f438;
    r45 = [(id)arg0 currentImage];
    if (!r45) goto label_0x13f4b8;
    r46 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf3);
    if (!arg2) goto label_0x13f45c;
    if (r46) goto label_0x13f360;
    r47 = [(id)arg0 tintColor];
    r48 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf3, r47, 1);

label_0x13f360: ;
    r49 = [(id)arg0 tintColor];
    r50 = [(id)r49 isEqual:arg2];
    if ((r50 & 1)) goto label_0x13f384;
    r51 = [(id)arg0 setTintColor:arg2];

label_0x13f384: ;
    goto label_0x13f4b0;

label_0x13f394: ;
    r52 = [(id)arg0 textColor];
    if (!r52) goto label_0x13f3e8;
    r53 = [(id)arg0 textColor];
    r54 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf1, r53, 1);
    if (r53) goto label_0x13f1b0;
    goto label_0x13f3e8;

label_0x13f3dc: ;
    r55 = [(id)arg2 colorWithAlphaComponent:v2];
    r56 = [(id)arg0 textColor];
    r57 = [(id)r56 isEqual:r55];
    if ((r57 & 1)) goto label_0x13f41c;
    r58 = [(id)arg0 setTextColor:r55];

label_0x13f41c: ;
    r59 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf2, r55, 1);

label_0x13f434: ;

label_0x13f438: ;

label_0x13f43c: ;
    if ((*stack_chk_guard) != v8) goto label_0x13f5dc;
    return arg0;

label_0x13f45c: ;
    if (!r55) goto label_0x13f4b4;
    r60 = [(id)arg0 tintColor];
    r61 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf4);
    r62 = [(id)r60 isEqual:r61];
    if (!r62) goto label_0x13f4a4;
    r63 = [(id)arg0 setTintColor:r55];

label_0x13f4a4: ;
    r64 = DY_SDK_CALL(objc_setAssociatedObject, arg0, (r49 + 1), 0, 1);
    r65 = DY_SDK_CALL(objc_setAssociatedObject, arg0, r49, 0, 1);

label_0x13f4b8: ;
    r66 = [(id)arg0 currentTitle];
    r67 = [(id)r66 length];
    if (!r67) goto label_0x13f438;
    r68 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf5);
    if (!arg2) goto label_0x13f570;
    if (r68) goto label_0x13f51c;
    r69 = [(id)arg0 titleColorForState:0];
    if (!r69) goto label_0x13f51c;
    r70 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf5, r69, 1);

label_0x13f51c: ;
    r71 = [(id)arg2 colorWithAlphaComponent:v2];
    r72 = [(id)arg0 titleColorForState:0];
    r73 = [(id)r72 isEqual:r71];
    if ((r73 & 1)) goto label_0x13f560;
    r74 = [(id)arg0 setTitleColor:r71 forState:0];

label_0x13f560: ;
    goto label_0x13f5cc;

label_0x13f570: ;
    if (!r69) goto label_0x13f438;
    r75 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdf2);
    r76 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf2, 0, 1);
    r77 = [(id)arg0 titleColorForState:0];
    r78 = [(id)r77 isEqual:r75];
    if (!r78) goto label_0x13f5c0;
    r79 = [(id)arg0 setTitleColor:r69 forState:0];

label_0x13f5c0: ;
    r80 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdf5, 0, 1);
    goto label_0x13f434;

label_0x13f5dc: ;

label_0x13efdc: ;
label_0x13f020: ;
label_0x13f084: ;
label_0x13f0ac: ;
label_0x13f0b8: ;
label_0x13f13c: ;
label_0x13f2a0: ;
label_0x13f2f0: ;
label_0x13f3e4: ;
label_0x13f3e8: ;
label_0x13f428: ;
label_0x13f42c: ;
label_0x13f440: ;
label_0x13f4b0: ;
label_0x13f4b4: ;
label_0x13f5cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSFeatherMistView

@implementation TKKSFeatherMistView

// [0x13daa8..0x13dab0]
- (id)initWithFrame:(CGRect)frame {
    return [self initWithBottom:0];
}

// [0x13dab0..0x13ddbc]
- (id)initWithBottom:(BOOL)bottom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10;
    DYVal stack_chk_guard, w1;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(bottom, d1, d2, d3)];
    if (!r1) goto label_0x13dd64;
    r1->_isBottom = bottom;
    r1->_intensity = 0x3fe0a3d70a3d70a4;
    r1->_hasWallpaper = 1;
    r1->_lightBackdrop = 1;
    r1->_appliedBlurRadius = 0xbff0000000000000;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setAccessibilityIdentifier:((bottom != 0) ? @"DYskin.BottomFeatherMistView" : @"DYskin.TopFeatherMistView")];
    r6 = DY_SDK_CALL(NSSelectorFromString, @"filterWithType:", @selector(initWithFrame:), ((bottom != 0) ? @"DYskin.BottomFeatherMistView" : @"DYskin.TopFeatherMistView"));
    if (!DY_SDK_CALL(NSClassFromString, @"CABackdropLayer")) goto label_0x13dcdc;
    if (!DY_SDK_CALL(NSClassFromString, @"CAFilter")) goto label_0x13dcdc;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"CAFilter"), r6, ((bottom != 0) ? @"DYskin.BottomFeatherMistView" : @"DYskin.TopFeatherMistView"));
    if (!(r7 & 1)) goto label_0x13dcdc;
    r8 = [DY_SDK_CALL(NSClassFromString, @"CABackdropLayer") layer];
    r9 = [(id)r1 bounds];
    r10 = [(id)r8 setFrame:CGRectMake(bottom, d1, d2, d3)];
    r11 = [(id)r8 setValue:kCFBooleanTrue forKey:@"enabled"];
    r12 = [(id)r8 setValue:@(0.5) forKey:@"scale"];
    r13 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"CAFilter"), r6, @"variableBlur");
    if (!r13) goto label_0x13dcd4;
    r14 = [(id)r13 setValue:@(11.0) forKey:@"inputRadius"];
    if (g_data_0x88d2b0 != -1) goto label_0x13dd84;

label_0x13dc14: ;
    r15 = [0x88cd60[((bottom != 0) ? 0x548 : 0x540)] CGImage];
    r16 = [(id)r13 setValue:r15 forKey:@"inputMaskImage"];
    r17 = [(id)r13 setValue:kCFBooleanTrue forKey:@"inputNormalizeEdges"];
    r18 = [NSArray arrayWithObjects:&local_0x10 count:1];
    r19 = [(id)r8 setFilters:r18];
    r20 = [(id)r1 layer];
    r21 = [(id)r20 addSublayer:r8];
    r1->_variableBackdropLayer = r8;
    r1->_variableBlurFilter = r13;

label_0x13dcdc: ;
    r22 = CAGradientLayer.layer;
    r1->_mistFadeLayer = r22;
    r23 = [r1->_mistFadeLayer setLocations:@[@(0.0), @(0.44), @(0.76), @(1.0)]];
    r24 = [r1->_mistFadeLayer setStartPoint:@[@(0.0), @(0.44), @(0.76), @(1.0)]];
    r25 = [r1->_mistFadeLayer setEndPoint:@[@(0.0), @(0.44), @(0.76), @(1.0)]];
    r26 = [(id)r1 layer];
    r27 = [(id)r26 addSublayer:r1->_mistFadeLayer];
    r28 = [(id)r1 refreshAppearance];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x13dd9c;
    return r1;

label_0x13dd84: ;
    r29 = DY_SDK_CALL(dispatch_once, 0x88d2b0, __global_block_0x13e270);
    goto label_0x13dc14;

label_0x13dd9c: ;
    goto label_0x13dda4;

label_0x13dda4: ;
    if (w1 != 1) goto label_0x13ddb8;
    r30 = DY_SDK_CALL(objc_begin_catch);
    r31 = DY_SDK_CALL(objc_end_catch, r30);
    goto label_0x13dcdc;

label_0x13ddb8: ;
    r32 = __Unwind_Resume();

label_0x13dcd4: ;
label_0x13dd64: ;
    return (id)DYVal();
}

// [0x13ddbc..0x13de34]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [CATransaction begin];
    r3 = [CATransaction setDisableActions:1];
    if (!self->_variableBackdropLayer) goto label_0x13de14;
    r4 = [self bounds];
    r5 = [self->_variableBackdropLayer setFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [self bounds];
    r7 = [self->_mistFadeLayer setFrame:CGRectMake(d0, d1, d2, d3)];
    r8 = [CATransaction commit];
    return;

label_0x13de14: ;
    return;
}

// [0x13de34..0x13de78]
- (void)setIntensity:(double)intensity {
    DYVal v0, v8;
    double d0 = 0.0;
    if (self->_intensity <= 0.001) goto label_0x13de70;
    return;

label_0x13de70: ;
    v0[v8] = d0;
    [(id)v0 refreshAppearance];
    return;
}

// [0x13de78..0x13de98]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal v0, v8, w2;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x13de90;
    return;

label_0x13de90: ;
    v0[v8] = w2;
    [(id)v0 refreshAppearance];
    return;
}

// [0x13de98..0x13deb8]
- (void)setHasWallpaper:(BOOL)hasWallpaper {
    DYVal v0, v8, w2;
    if (self->_hasWallpaper != hasWallpaper) goto label_0x13deb0;
    return;

label_0x13deb0: ;
    v0[v8] = w2;
    [(id)v0 refreshAppearance];
    return;
}

// [0x13deb8..0x13e148]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, w1;
    double d9 = 0.0;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    if (!self->_variableBackdropLayer) goto label_0x13dfc8;
    if (!self->_variableBlurFilter) goto label_0x13dfc8;
    if (self->_appliedBlurRadius <= 0.15) goto label_0x13dfc8;
    self->_appliedBlurRadius = (((d9 * 21) * 10) / 10);
    r3 = [NSNumber numberWithDouble:self->_appliedBlurRadius];
    r4 = [self->_variableBlurFilter setValue:r3 forKey:@"inputRadius"];
    r5 = [NSNumber numberWithDouble:self->_appliedBlurRadius];
    r6 = [self->_variableBackdropLayer setValue:r5 forKeyPath:@"filters.variableBlur.inputRadius"];
    if (!self->_lightBackdrop) goto label_0x13dfec;
    goto label_0x13e004;

label_0x13dfec: ;

label_0x13e004: ;
    r7 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = [(id)r7 colorWithAlphaComponent:v2];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r7 colorWithAlphaComponent:v2];
    r11 = [(id)r10 CGColor];
    r12 = [(id)r7 colorWithAlphaComponent:v2];
    r13 = [(id)r12 CGColor];
    r14 = [(id)r7 colorWithAlphaComponent:v2];
    r15 = [(id)r14 CGColor];
    r16 = [NSArray arrayWithObjects:&local_0x8 count:4];
    r17 = [self->_mistFadeLayer setColors:r16];
    r18 = [CATransaction commit];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x13e12c;
    return;

label_0x13e12c: ;
    if (w1 != 1) goto label_0x13e144;
    r19 = DY_SDK_CALL(objc_begin_catch);
    r20 = DY_SDK_CALL(objc_end_catch, r19);
    goto label_0x13dfc8;

label_0x13e144: ;
    r21 = __Unwind_Resume();

label_0x13dfc8: ;
    return;
}

// [0x13e148..0x13e154]
- (BOOL)isBottom {
    return self->_isBottom;
}

// [0x13e154..0x13e160]
- (void)setIsBottom:(BOOL)isBottom {
    self->_isBottom = isBottom;
    return;
}

// [0x13e160..0x13e16c]
- (double)intensity {
    return self->_intensity;
}

// [0x13e16c..0x13e178]
- (BOOL)hasWallpaper {
    return self->_hasWallpaper;
}

// [0x13e178..0x13e184]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}

// [0x13e184..0x13e190]
- (id)variableBackdropLayer {
    return self->_variableBackdropLayer;
}

// [0x13e190..0x13e1bc]
- (void)setVariableBackdropLayer:(id)variableBackdropLayer {
    self->_variableBackdropLayer = variableBackdropLayer;
    return;
}

// [0x13e1bc..0x13e1c8]
- (id)variableBlurFilter {
    return self->_variableBlurFilter;
}

// [0x13e1c8..0x13e1f4]
- (void)setVariableBlurFilter:(id)variableBlurFilter {
    self->_variableBlurFilter = variableBlurFilter;
    return;
}

// [0x13e1f4..0x13e200]
- (id)mistFadeLayer {
    return self->_mistFadeLayer;
}

// [0x13e200..0x13e22c]
- (void)setMistFadeLayer:(id)mistFadeLayer {
    self->_mistFadeLayer = mistFadeLayer;
    return;
}

// [0x13e22c..0x13e238]
- (double)appliedBlurRadius {
    return self->_appliedBlurRadius;
}

// [0x13e238..0x13e244]
- (void)setAppliedBlurRadius:(double)appliedBlurRadius {
    self->_appliedBlurRadius = appliedBlurRadius;
    return;
}

// [0x13e244..0x13e270]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
