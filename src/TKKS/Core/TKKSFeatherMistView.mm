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
    r1 = DYCallSDK(CGColorSpaceCreateDeviceRGB, arg1, arg1, v30, arg3);
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 1);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r7 = DYCallSDK(CGGradientCreateWithColors, r1, r6, 0, 2);
    r8 = DYMsg(arg1, @selector(CGContext));
    r9 = DYCallSDK(CGContextDrawLinearGradient, r8, r7, 0, 2);
    r10 = DYCallSDK(CGGradientRelease, r7, r7, 0, 2);
    r11 = DYCallSDK(CGColorSpaceRelease, r1, r7, 0, 2);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, 2);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r15 = DYMsg(arg0[0x28], @selector(sizeWithAttributes:), r14);
    r16 = DYMsg(arg0[0x28], @selector(drawInRect:withAttributes:), r14, &local_0x8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x13d944;
    return r6;

label_0x13d944: ;
    return (DYVal)DYVal();
}

// [0x13d948..0x13da58] // Refs: NSArray, UIBezierPath, UIColor
DYVal hook_or_fn_0x13d948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), v30);
    r2 = DYMsg(r1, @selector(addClip));
    r3 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r1, arg1, v30, arg3);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r9 = DYCallSDK(CGGradientCreateWithColors, r3, r8, 0, 2);
    r10 = DYMsg(arg1, @selector(CGContext));
    r11 = DYCallSDK(CGContextDrawLinearGradient, r10, r9, 0, 2);
    r12 = DYCallSDK(CGGradientRelease, r9, r9, 0, 2);
    r13 = DYCallSDK(CGColorSpaceRelease, r3, r9, 0, 2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x13da54;
    return r8;

label_0x13da54: ;
    return (DYVal)DYVal();
}

// [0x13da58..0x13da7c] // GlobalBlock struct @ 0x73e390 | Refs: NSCache
DYVal __global_block_invoke_0x13da58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("NSCache"), @selector(alloc)), @selector(init));
    g_data_0x88d290 = r1;
    return g_data_0x88d290;
}

// [0x13da7c..0x13daa8] // GlobalBlock struct @ 0x73e340 | Refs: TKKSImageLoader
DYVal __global_block_invoke_0x13da7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSImageLoader"), @selector(alloc)), @selector(init));
    g_data_0x88d280 = r1;
    return g_data_0x88d280;
}

// [0x13e270..0x13e32c] // GlobalBlock struct @ 0x73e3e0 | Refs: UIGraphicsImageRendererFormat
DYVal __global_block_invoke_0x13e270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r2 = DYMsg(r1, @selector(setScale:), arg2);
    r3 = DYMsg(r1, @selector(setOpaque:), 0);
    r4 = (DYVal(&local_0x8[0x10]))(&local_0x8, 0, 0, arg3);
    g_data_0x88d2a0 = r4;
    r5 = (DYVal(&local_0x8[0x10]))(&local_0x8, 1, 0, arg3);
    g_data_0x88d2a8 = r5;
    return r1;
}

// [0x13e32c..0x13e3a0] // Refs: UIGraphicsImageRenderer
DYVal hook_or_fn_0x13e32c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), arg0[0x20], arg3);
    r2 = DYMsg(r1, @selector(imageWithActions:), &local_0x8);
    return r2;
}

// [0x13e3a0..0x13e4fc] // Refs: NSArray, UIColor
DYVal hook_or_fn_0x13e3a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard, v30;
    r1 = DYCallSDK(CGColorSpaceCreateDeviceRGB, arg1, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v30, arg3);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r11 = DYCallSDK(CGGradientCreateWithColors, r1, r10, &local_0x0, 4);
    r12 = DYMsg(arg1, @selector(CGContext));
    r13 = DYCallSDK(CGContextDrawLinearGradient, r12, r11, 0, 4);
    r14 = DYCallSDK(CGGradientRelease, r11, r11, 0, 4);
    r15 = DYCallSDK(CGColorSpaceRelease, r1, r11, 0, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x13e4f8;
    return r10;

label_0x13e4f8: ;
    return (DYVal)DYVal();
}

// [0x13e4fc..0x13e5bc] // GlobalBlock struct @ 0x73e230 | Refs: TKKSConfig, UIColor
DYVal __global_block_invoke_0x13e4fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(customTextColor));
    if (!r2) goto label_0x13e554;
    r3 = DYMsg(r2, @selector(colorWithAlphaComponent:), arg2);
    goto label_0x13e5a8;
    r4 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r4 != 2) goto label_0x13e57c;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    goto label_0x13e5a8;

label_0x13e57c: ;
    r6 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    return r6;

label_0x13e554: ;
label_0x13e5a8: ;
    return (DYVal)DYVal();
}

// [0x13e5bc..0x13e67c] // GlobalBlock struct @ 0x73e250 | Refs: TKKSConfig, UIColor
DYVal __global_block_invoke_0x13e5bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(customTextColor));
    if (!r2) goto label_0x13e614;
    r3 = DYMsg(r2, @selector(colorWithAlphaComponent:), arg2);
    goto label_0x13e668;
    r4 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r4 != 2) goto label_0x13e63c;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    goto label_0x13e668;

label_0x13e63c: ;
    r6 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    return r6;

label_0x13e614: ;
label_0x13e668: ;
    return (DYVal)DYVal();
}

// [0x13e67c..0x13e734] // GlobalBlock struct @ 0x73e270 | Refs: TKKSConfig, UIColor
DYVal __global_block_invoke_0x13e67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(customTextColor));
    if (!r2) goto label_0x13e6d4;
    r3 = DYMsg(r2, @selector(colorWithAlphaComponent:), arg2);
    goto label_0x13e720;
    r4 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r4 != 2) goto label_0x13e6f4;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    goto label_0x13e720;

label_0x13e6f4: ;
    r6 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    return r6;

label_0x13e6d4: ;
label_0x13e720: ;
    return (DYVal)DYVal();
}

// [0x13e734..0x13e8a8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x13e734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0, v2, v3;
    if (arg0 > 5) goto label_0x13e830;
    return ((0x13e770 + (DYVal(0x5c223a)[arg0] << 2)))(arg0, arg1, arg2, arg3);
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r2 = DYMsg(r1, @selector(setOpaque:), 0);
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    goto label_0x13e7e8;
    goto label_0x13e830;
    r4 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r5 = DYMsg(r4, @selector(setOpaque:), 0);
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r4, arg3);

label_0x13e7e8: ;
    r7 = DYMsg(v0, @selector(imageWithActions:), v2);
    r8 = DYMsg(r7, @selector(imageWithRenderingMode:), 2);
    goto label_0x13e89c;
    goto label_0x13e830;

label_0x13e830: ;
    r9 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r10 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"person.badge.plus", r9);
    if (!r10) goto label_0x13e884;
    r11 = DYMsg(r10, @selector(imageWithRenderingMode:), 2);
    goto label_0x13e884;
    if (r10) goto label_0x13e89c;
    r12 = DYMsg(objc_getClass("UIImage"), @selector(new));

label_0x13e89c: ;
    return r12;

label_0x13e884: ;
    return (DYVal)DYVal();
}

// [0x13e8a8..0x13e958] // GlobalBlock struct @ 0x73e2b0 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x13e8a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v2;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));

label_0x13e8f0: ;
    if (0 == 24) goto label_0x13e918;
    r2 = DYMsg(r1, @selector(moveToPoint:), v2);
    r3 = DYMsg(r1, @selector(addLineToPoint:), v2);
    goto label_0x13e8f0;

label_0x13e918: ;
    r4 = DYMsg(r1, @selector(setLineWidth:), v2);
    r5 = DYMsg(r1, @selector(setLineCapStyle:), 1);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r7 = DYMsg(r6, @selector(setStroke));
    r8 = DYMsg(r1, @selector(stroke));
    return arg1;
}

// [0x13e958..0x13ead4] // GlobalBlock struct @ 0x73e290 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x13e958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r2 = DYMsg(r1, @selector(moveToPoint:), arg2);
    r3 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r4 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r5 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r6 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r7 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r8 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r9 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r10 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r11 = DYMsg(r1, @selector(addQuadCurveToPoint:controlPoint:), arg2, arg3);
    r12 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r13 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r14 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r15 = DYMsg(r1, @selector(addLineToPoint:), arg2);
    r16 = DYMsg(r1, @selector(closePath));
    r17 = DYMsg(r1, @selector(setLineWidth:), arg2);
    r18 = DYMsg(r1, @selector(setLineCapStyle:), 1);
    r19 = DYMsg(r1, @selector(setLineJoinStyle:), 1);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r21 = DYMsg(r20, @selector(setStroke));
    r22 = DYMsg(r1, @selector(stroke));
    return r1;
}

// [0x13ead4..0x13eb58] // Refs: TKKSConfig
DYVal hook_or_fn_0x13ead4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(customTextColor));
    if (!r2) goto label_0x13eb3c;
    r3 = DYMsg(r2, @selector(colorWithAlphaComponent:), arg2);
    goto label_0x13eb44;
    return arg0;

label_0x13eb3c: ;
label_0x13eb44: ;
    return (DYVal)DYVal();
}

// [0x13eb58..0x13ebe0] // Refs: TKKSConfig
DYVal hook_or_fn_0x13eb58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(textColorForZone:), arg1);
    if (!r2) goto label_0x13ebc4;
    r3 = DYMsg(r2, @selector(colorWithAlphaComponent:), arg1);
    goto label_0x13ebcc;
    return arg0;

label_0x13ebc4: ;
label_0x13ebcc: ;
    return (DYVal)DYVal();
}

// [0x13ebe0..0x13ec8c] // Refs: TKKSConfig, UIFont
DYVal hook_or_fn_0x13ebe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(globalFontScale));
    r3 = DYMsg(r1, @selector(fontScaleForZone:), arg0);
    r4 = DYMsg(r1, @selector(customFontOfSize:weight:), arg0, arg3);
    if (!r4) goto label_0x13ec60;
    goto label_0x13ec78;
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg0, arg3);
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
    r1 = DYMsg(arg0, @selector(pointSize));
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x13ed14;
    r3 = DYMsg(arg1, @selector(length));
    if (!r3) goto label_0x13ed08;
    r4 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), arg1, arg3);
    goto label_0x13ed0c;

label_0x13ed00: ;
    goto label_0x13ed54;

label_0x13ed08: ;
    if (0) goto label_0x13ed54;

label_0x13ed14: ;
    if ((d8 + -1) <= 0.01) goto label_0x13ed4c;
    r5 = DYMsg(arg0, @selector(fontWithSize:), v2);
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
    r1 = DYMsg(arg0, @selector(fontName));
    r2 = DYMsg(arg1, @selector(fontName));
    r3 = DYMsg(r1, @selector(isEqualToString:), r2);
    if (!r3) goto label_0x13edf0;
    r4 = DYMsg(arg0, @selector(pointSize));
    r5 = DYMsg(arg1, @selector(pointSize));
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomFont));
    if (!r2) goto label_0x13ee70;
    r3 = DYMsg(r1, @selector(customFontPostScriptName));
    goto label_0x13ee74;

label_0x13ee6c: ;
    return v0;

label_0x13ee70: ;

label_0x13ee74: ;
    r4 = DYMsg(r1, @selector(globalFontScale));
    r5 = DYMsg(r1, @selector(fontScaleForZone:), arg1);
    r6 = DYMsg(r1, @selector(textColorForZone:), arg1);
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
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsString:), @"AWEIMSkylightListView");
    if (!(r3 & 1)) goto label_0x13ef24;

label_0x13ef1c: ;
    goto label_0x13f43c;

label_0x13ef24: ;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"WKWebView"));
    if ((r4 & 1)) goto label_0x13f440;
    if (!(arg3 & 1)) goto label_0x13ef48;
    goto label_0x13efe0;

label_0x13ef48: ;
    r5 = DYMsg(arg0, @selector(backgroundColor));
    if (!r5) goto label_0x13efd0;
    r6 = DYMsg(r5, @selector(getRed:green:blue:alpha:), &local_0x58, &local_0x50, &local_0x48, &local_0x40);
    if (!r6) goto label_0x13efdc;
    if (d0 <= 0.65) goto label_0x13efdc;
    if ((d2 - d0) > 0.28) goto label_0x13efd8;

label_0x13efd0: ;
    goto label_0x13efdc;

label_0x13efd8: ;

label_0x13efe0: ;
    r7 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x13f020;
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf0);
    if (!r9) goto label_0x13f0ec;

label_0x13f014: ;
    goto label_0x13f13c;
    r10 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg0, r10);
    if (!(r11 & 1)) goto label_0x13f084;
    r12 = DYMsg(arg0, @selector(titleLabel));
    if (!r12) goto label_0x13f2fc;
    r13 = DYMsg(arg0, @selector(titleLabel));
    r14 = DYCallSDK(objc_getAssociatedObject, r13, 0x88bdf0);
    if (!r14) goto label_0x13f248;

label_0x13f078: ;
    goto label_0x13f2a0;
    r15 = DYMsg(arg0, @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (!r16) goto label_0x13ef1c;

label_0x13f0a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x13f0b8;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = hook_or_fn_0x13eec8((*DYVal(v8))[0], arg1, arg2, 1);
    if ((0 + 1) < r16) goto label_0x13f0ac;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (r19) goto label_0x13f0a8;
    goto label_0x13ef1c;

label_0x13f0ec: ;
    r20 = DYMsg(arg0, @selector(font));
    if (!r20) goto label_0x13f124;
    r21 = DYMsg(arg0, @selector(font));
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf0, r21, 1);
    if (r21) goto label_0x13f014;

label_0x13f124: ;
    r23 = DYMsg(arg0, @selector(font));
    r24 = hook_or_fn_0x13ec8c(r23, arg1);
    if (!1) goto label_0x13f15c;

label_0x13f15c: ;
    if (!r24) goto label_0x13f188;
    r25 = DYMsg(arg0, @selector(font));
    r26 = hook_or_fn_0x13ed68(r25, r24);
    if ((r26 & 1)) goto label_0x13f188;
    r27 = DYMsg(arg0, @selector(setFont:), r24);

label_0x13f188: ;
    if ((1 & 1)) goto label_0x13f42c;
    r28 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf1);
    if (!arg2) goto label_0x13f1f0;
    if (!r28) goto label_0x13f394;

label_0x13f1b0: ;
    r29 = DYMsg(r28, @selector(getWhite:alpha:), 0, &local_0x58);
    if ((r29 & 1)) goto label_0x13f1d8;
    r30 = DYMsg(r28, @selector(getRed:green:blue:alpha:), 0, 0, 0, &local_0x58);
    if (!r30) goto label_0x13f3dc;

label_0x13f1d8: ;
    goto label_0x13f3e4;

label_0x13f1f0: ;
    if (!r28) goto label_0x13f42c;
    r31 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf2);
    r32 = DYMsg(arg0, @selector(textColor));
    r33 = DYMsg(r32, @selector(isEqual:), r31);
    if (!r33) goto label_0x13f230;
    r34 = DYMsg(arg0, @selector(setTextColor:), r28);

label_0x13f230: ;
    r35 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf2, 0, 1);
    r36 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf1, 0, 1);
    goto label_0x13f428;

label_0x13f248: ;
    r37 = DYMsg(0, @selector(font));
    if (!r37) goto label_0x13f284;
    r38 = DYMsg(0, @selector(font));
    r39 = DYCallSDK(objc_setAssociatedObject, 0, 0x88bdf0, r38, 1);
    if (r38) goto label_0x13f078;

label_0x13f284: ;
    r40 = DYMsg(0, @selector(font));
    r41 = hook_or_fn_0x13ec8c(r40, arg1);
    if (!1) goto label_0x13f2c0;

label_0x13f2c0: ;
    if (!r41) goto label_0x13f2f0;
    r42 = DYMsg(0, @selector(font));
    r43 = hook_or_fn_0x13ed68(r42, r41);
    if ((r43 & 1)) goto label_0x13f2f0;
    r44 = DYMsg(0, @selector(setFont:), r41);

label_0x13f2fc: ;
    if ((r28 & 1)) goto label_0x13f438;
    r45 = DYMsg(arg0, @selector(currentImage));
    if (!r45) goto label_0x13f4b8;
    r46 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf3);
    if (!arg2) goto label_0x13f45c;
    if (r46) goto label_0x13f360;
    r47 = DYMsg(arg0, @selector(tintColor));
    r48 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf3, r47, 1);

label_0x13f360: ;
    r49 = DYMsg(arg0, @selector(tintColor));
    r50 = DYMsg(r49, @selector(isEqual:), arg2);
    if ((r50 & 1)) goto label_0x13f384;
    r51 = DYMsg(arg0, @selector(setTintColor:), arg2);

label_0x13f384: ;
    goto label_0x13f4b0;

label_0x13f394: ;
    r52 = DYMsg(arg0, @selector(textColor));
    if (!r52) goto label_0x13f3e8;
    r53 = DYMsg(arg0, @selector(textColor));
    r54 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf1, r53, 1);
    if (r53) goto label_0x13f1b0;
    goto label_0x13f3e8;

label_0x13f3dc: ;
    r55 = DYMsg(arg2, @selector(colorWithAlphaComponent:), v2);
    r56 = DYMsg(arg0, @selector(textColor));
    r57 = DYMsg(r56, @selector(isEqual:), r55);
    if ((r57 & 1)) goto label_0x13f41c;
    r58 = DYMsg(arg0, @selector(setTextColor:), r55);

label_0x13f41c: ;
    r59 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf2, r55, 1);

label_0x13f434: ;

label_0x13f438: ;

label_0x13f43c: ;
    if (stack_chk_guard != v8) goto label_0x13f5dc;
    return arg0;

label_0x13f45c: ;
    if (!r55) goto label_0x13f4b4;
    r60 = DYMsg(arg0, @selector(tintColor));
    r61 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf4);
    r62 = DYMsg(r60, @selector(isEqual:), r61);
    if (!r62) goto label_0x13f4a4;
    r63 = DYMsg(arg0, @selector(setTintColor:), r55);

label_0x13f4a4: ;
    r64 = DYCallSDK(objc_setAssociatedObject, arg0, (r49 + 1), 0, 1);
    r65 = DYCallSDK(objc_setAssociatedObject, arg0, r49, 0, 1);

label_0x13f4b8: ;
    r66 = DYMsg(arg0, @selector(currentTitle));
    r67 = DYMsg(r66, @selector(length));
    if (!r67) goto label_0x13f438;
    r68 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf5);
    if (!arg2) goto label_0x13f570;
    if (r68) goto label_0x13f51c;
    r69 = DYMsg(arg0, @selector(titleColorForState:), 0);
    if (!r69) goto label_0x13f51c;
    r70 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf5, r69, 1);

label_0x13f51c: ;
    r71 = DYMsg(arg2, @selector(colorWithAlphaComponent:), v2);
    r72 = DYMsg(arg0, @selector(titleColorForState:), 0);
    r73 = DYMsg(r72, @selector(isEqual:), r71);
    if ((r73 & 1)) goto label_0x13f560;
    r74 = DYMsg(arg0, @selector(setTitleColor:forState:), r71, 0);

label_0x13f560: ;
    goto label_0x13f5cc;

label_0x13f570: ;
    if (!r69) goto label_0x13f438;
    r75 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf2);
    r76 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf2, 0, 1);
    r77 = DYMsg(arg0, @selector(titleColorForState:), 0);
    r78 = DYMsg(r77, @selector(isEqual:), r75);
    if (!r78) goto label_0x13f5c0;
    r79 = DYMsg(arg0, @selector(setTitleColor:forState:), r69, 0);

label_0x13f5c0: ;
    r80 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf5, 0, 1);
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
    return DYMsg(self, @selector(initWithBottom:), 0);
}

// [0x13dab0..0x13ddbc]
- (id)initWithBottom:(BOOL)bottom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10;
    DYVal stack_chk_guard, w1;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFeatherMistView")), @selector(initWithFrame:), CGRectMake(bottom, d1, d2, d3));
    if (!r1) goto label_0x13dd64;
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_isBottom = bottom;
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_intensity = 0x3fe0a3d70a3d70a4;
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_hasWallpaper = 1;
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_lightBackdrop = 1;
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_appliedBlurRadius = 0xbff0000000000000;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setAccessibilityIdentifier:), ((bottom != 0) ? DYVal(@"DYskin.BottomFeatherMistView" ) : DYVal(@"DYskin.TopFeatherMistView")));
    r6 = DYCallSDK(NSSelectorFromString, @"filterWithType:", @selector(initWithFrame:), ((bottom != 0) ? DYVal(@"DYskin.BottomFeatherMistView" ) : DYVal(@"DYskin.TopFeatherMistView")));
    if (!DYCallSDK(NSClassFromString, @"CABackdropLayer")) goto label_0x13dcdc;
    if (!DYCallSDK(NSClassFromString, @"CAFilter")) goto label_0x13dcdc;
    r7 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"CAFilter"), r6, ((bottom != 0) ? DYVal(@"DYskin.BottomFeatherMistView" ) : DYVal(@"DYskin.TopFeatherMistView")));
    if (!(r7 & 1)) goto label_0x13dcdc;
    r8 = DYMsg(DYCallSDK(NSClassFromString, @"CABackdropLayer"), @selector(layer));
    r9 = DYMsg(r1, @selector(bounds));
    r10 = DYMsg(r8, @selector(setFrame:), CGRectMake(bottom, d1, d2, d3));
    r11 = DYMsg(r8, @selector(setValue:forKey:), kCFBooleanTrue, @"enabled");
    r12 = DYMsg(r8, @selector(setValue:forKey:), @(0.5), @"scale");
    r13 = DYMsg(DYCallSDK(NSClassFromString, @"CAFilter"), r6, @"variableBlur");
    if (!r13) goto label_0x13dcd4;
    r14 = DYMsg(r13, @selector(setValue:forKey:), @(11.0), @"inputRadius");
    if (g_data_0x88d2b0 != -1) goto label_0x13dd84;

label_0x13dc14: ;
    r15 = DYMsg(DYVal(0x88cd60)[((bottom != 0) ? DYVal(0x548 ) : DYVal(0x540))], @selector(CGImage));
    r16 = DYMsg(r13, @selector(setValue:forKey:), r15, @"inputMaskImage");
    r17 = DYMsg(r13, @selector(setValue:forKey:), kCFBooleanTrue, @"inputNormalizeEdges");
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x10, 1);
    r19 = DYMsg(r8, @selector(setFilters:), r18);
    r20 = DYMsg(r1, @selector(layer));
    r21 = DYMsg(r20, @selector(addSublayer:), r8);
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_variableBackdropLayer = r8;
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_variableBlurFilter = r13;

label_0x13dcdc: ;
    r22 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((TKKSFeatherMistView *)(id)DYVal(r1))->_mistFadeLayer = r22;
    r23 = DYMsg(((TKKSFeatherMistView *)(id)DYVal(r1))->_mistFadeLayer, @selector(setLocations:), @[@(0.0), @(0.44), @(0.76), @(1.0)]);
    r24 = DYMsg(((TKKSFeatherMistView *)(id)DYVal(r1))->_mistFadeLayer, @selector(setStartPoint:), @[@(0.0), @(0.44), @(0.76), @(1.0)]);
    r25 = DYMsg(((TKKSFeatherMistView *)(id)DYVal(r1))->_mistFadeLayer, @selector(setEndPoint:), @[@(0.0), @(0.44), @(0.76), @(1.0)]);
    r26 = DYMsg(r1, @selector(layer));
    r27 = DYMsg(r26, @selector(addSublayer:), ((TKKSFeatherMistView *)(id)DYVal(r1))->_mistFadeLayer);
    r28 = DYMsg(r1, @selector(refreshAppearance));
    if (stack_chk_guard != stack_chk_guard) goto label_0x13dd9c;
    return r1;

label_0x13dd84: ;
    r29 = DYCallSDK(dispatch_once, 0x88d2b0, __global_block_0x13e270);
    goto label_0x13dc14;

label_0x13dd9c: ;
    goto label_0x13dda4;

label_0x13dda4: ;
    if (w1 != 1) goto label_0x13ddb8;
    r30 = DYCallSDK(objc_begin_catch);
    r31 = DYCallSDK(objc_end_catch, r30);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSFeatherMistView")), @selector(layoutSubviews));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r3 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    if (!self->_variableBackdropLayer) goto label_0x13de14;
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self->_variableBackdropLayer, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYMsg(self->_mistFadeLayer, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r8 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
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
    DYMsg(v0, @selector(refreshAppearance));
    return;
}

// [0x13de78..0x13de98]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal v0, v8, w2;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x13de90;
    return;

label_0x13de90: ;
    v0[v8] = w2;
    DYMsg(v0, @selector(refreshAppearance));
    return;
}

// [0x13de98..0x13deb8]
- (void)setHasWallpaper:(BOOL)hasWallpaper {
    DYVal v0, v8, w2;
    if (self->_hasWallpaper != hasWallpaper) goto label_0x13deb0;
    return;

label_0x13deb0: ;
    v0[v8] = w2;
    DYMsg(v0, @selector(refreshAppearance));
    return;
}

// [0x13deb8..0x13e148]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, w1;
    double d9 = 0.0;
    r1 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    if (!self->_variableBackdropLayer) goto label_0x13dfc8;
    if (!self->_variableBlurFilter) goto label_0x13dfc8;
    if (self->_appliedBlurRadius <= 0.15) goto label_0x13dfc8;
    self->_appliedBlurRadius = (((d9 * 21) * 10) / 10);
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), self->_appliedBlurRadius);
    r4 = DYMsg(self->_variableBlurFilter, @selector(setValue:forKey:), r3, @"inputRadius");
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), self->_appliedBlurRadius);
    r6 = DYMsg(self->_variableBackdropLayer, @selector(setValue:forKeyPath:), r5, @"filters.variableBlur.inputRadius");
    if (!self->_lightBackdrop) goto label_0x13dfec;
    goto label_0x13e004;

label_0x13dfec: ;

label_0x13e004: ;
    r7 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = DYMsg(r7, @selector(colorWithAlphaComponent:), v2);
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(r7, @selector(colorWithAlphaComponent:), v2);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(r7, @selector(colorWithAlphaComponent:), v2);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(r7, @selector(colorWithAlphaComponent:), v2);
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 4);
    r17 = DYMsg(self->_mistFadeLayer, @selector(setColors:), r16);
    r18 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (stack_chk_guard != stack_chk_guard) goto label_0x13e12c;
    return;

label_0x13e12c: ;
    if (w1 != 1) goto label_0x13e144;
    r19 = DYCallSDK(objc_begin_catch);
    r20 = DYCallSDK(objc_end_catch, r19);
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


@end
