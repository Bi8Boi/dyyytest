// ============================================================================
//  DIToolboxNoKeyWindow.mm
//  Subsystem : DI / Features
//  Hierarchy : DIToolboxNoKeyWindow : UIWindow
//  Layout    : Binary Class @ 0x888ec8 | Instance Size: 9 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 28 helper/hook funcs
//  Pref Keys : DYInsDYskinDockHideBadges, DYInsDuoHideControlsMaster
//  Class Refs: DAIVideoExtractor, NSArray, NSData, NSDictionary, NSMutableArray, NSMutableDictionary, NSNull, NSSet (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4922cc..0x492310]
DYVal hook_or_fn_0x4922cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r2 = hook_or_fn_0x492394(r1, (arg0[0x28] == 0), arg0[0x30], arg3);
    return r1;
}

// [0x492310..0x49232c]
DYVal hook_or_fn_0x492310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8, v9;
    return hook_or_fn_0x492394(v8, (v9 == 0), arg0[0x38], arg3);
}

// [0x49232c..0x492394]
DYVal hook_or_fn_0x49232c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x492394(arg0[0x20], (arg0[0x30] == 0), arg0[0x40], arg3);
    if (arg0[0x41] != 1) goto label_0x49238c;
    return (r1[0x10])(r1, (arg0[0x30] == 0), r1[0x10], arg3);

label_0x49238c: ;
    return v0;
}

// [0x492394..0x49260c] // Refs: UIBlurEffect, UIColor, UIGlassEffect
DYVal hook_or_fn_0x492394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v0, v2, v3, v30, v4, v5, w1;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4923e8;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x4923e4;
    r2 = DYMsg(arg0, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, arg1, arg2, v30);
    if (d0 <= 10) goto label_0x4923f4;

label_0x4923e8: ;
    return arg0;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4);
    if (d9 > d10) goto label_0x4923e8;
    r6 = hook_or_fn_0x49260c(arg0);
    r7 = hook_or_fn_0x45a5f0(r6);
    if (!r7) goto label_0x492490;
    r8 = hook_or_fn_0x038560(r7, 26, 0, 0);
    if (!r8) goto label_0x492490;
    r9 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x492490;
    r10 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r9, 0, 0);
    if (!(r10 & 1)) goto label_0x492490;
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r9, arg1);
    if (!r11) goto label_0x492490;
    if (!arg1) goto label_0x4924f0;
    goto label_0x492534;

label_0x492490: ;
    r12 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg2 != 0) ? DYVal(16 ) : DYVal(11)));
    r13 = DYMsg(arg0, @selector(setEffect:), r12);
    r14 = hook_or_fn_0x45a7c4(arg0, r12);
    r15 = hook_or_fn_0x45f3a8(arg0, arg2, arg1, 1);
    r16 = hook_or_fn_0x49260c(arg0, arg2, arg1, 1);
    goto label_0x4923e8;

label_0x4924f0: ;
    if (!arg2) goto label_0x492524;
    r17 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x492540;

label_0x492524: ;

label_0x492534: ;
    r18 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x492540: ;
    r19 = DYMsg(r12, @selector(setValue:forKey:), v0, @"tintColor");
    r20 = DYMsg(r12, @selector(setValue:forKey:), kCFBooleanTrue, @"interactive");
    r21 = hook_or_fn_0x45f328(arg0, kCFBooleanTrue, @"interactive");
    r22 = DYMsg(arg0, @selector(setEffect:), r12);
    r23 = hook_or_fn_0x49260c(arg0, r12, @"interactive");
    r24 = DYMsg(arg0, @selector(layer));
    r25 = DYMsg(r24, @selector(setBorderWidth:), 0.65);
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r12, @"interactive");
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(arg0, @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderColor:), r27);
    goto label_0x4923e4;
    if (w1 != 1) goto label_0x492608;
    r30 = DYCallSDK(objc_begin_catch, r26, r27, @"interactive");
    r31 = DYCallSDK(objc_end_catch, r30, r27, @"interactive");
    goto label_0x492568;

label_0x492608: ;
    r32 = __Unwind_Resume();

label_0x4923e4: ;
label_0x4923f4: ;
label_0x492568: ;
    return (DYVal)DYVal();
}

// [0x49260c..0x4927f0] // Refs: UICornerConfiguration, UICornerRadius
DYVal hook_or_fn_0x49260c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v2, v30, w1;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, arg2, arg3);
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30, arg2, arg3);
    r5 = DYMsg(arg0, @selector(setClipsToBounds:), 1);
    r6 = DYMsg(arg0, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), (d9 * 0.5));
    r8 = DYMsg(arg0, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerCurve:), (*((d8 != (d9 * 0.45)) ? kCACornerCurveCircular : kCACornerCurveContinuous)));
    r10 = hook_or_fn_0x038560(r8, 26, 0, 0);
    if (!r10) goto label_0x4927bc;
    if (!DYCallSDK(NSClassFromString, @"UICornerConfiguration")) goto label_0x4927bc;
    r11 = DYCallSDK(NSSelectorFromString, @"setCornerConfiguration:", 26, 0, 0);
    r12 = DYCallSDK(objc_opt_respondsToSelector, arg0, r11, 0, 0);
    if (!(r12 & 1)) goto label_0x4927bc;
    if (!((d8 >= (d9 * 0.45)) & 1)) goto label_0x49271c;
    r13 = DYCallSDK(NSSelectorFromString, @"capsuleConfiguration", r11, 0, 0);
    r14 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UICornerConfiguration"), r13, 0, 0);
    if (!(r14 & 1)) goto label_0x49271c;
    r15 = DYCallSDK(NSSelectorFromString, @"capsuleConfiguration", r13, 0, 0);
    r16 = DYMsg(DYCallSDK(NSClassFromString, @"UICornerConfiguration"), r15, 0);
    if (r16) goto label_0x4927a8;
    goto label_0x4927b8;

label_0x49271c: ;
    r17 = DYCallSDK(NSSelectorFromString, @"fixedRadius:");
    r18 = DYCallSDK(NSSelectorFromString, @"configurationWithRadius:");
    if (!DYCallSDK(NSClassFromString, @"UICornerRadius")) goto label_0x492794;
    r19 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UICornerRadius"), r17);
    if (!(r19 & 1)) goto label_0x492794;
    r20 = DYCallSDK(objc_opt_respondsToSelector, r16, r18);
    if (!(r20 & 1)) goto label_0x492794;
    r21 = DYMsg(DYCallSDK(NSClassFromString, @"UICornerRadius"), r17, v2);
    if (!r21) goto label_0x49279c;
    r22 = DYMsg(r16, r18, r21);
    goto label_0x4927a0;

label_0x492794: ;
    goto label_0x4927b8;

label_0x49279c: ;
    if (!0) goto label_0x4927b8;

label_0x4927a8: ;
    r23 = DYMsg(arg0, @selector(setValue:forKey:), 0, @"cornerConfiguration");

label_0x4927bc: ;
    return arg0;
    goto label_0x4927d8;
    goto label_0x4927d8;
    goto label_0x4927d8;
    goto label_0x4927d8;

label_0x4927d8: ;
    if (w1 != 1) goto label_0x4927ec;
    r24 = DYCallSDK(objc_begin_catch);
    r25 = DYCallSDK(objc_end_catch, r24);
    goto label_0x4927bc;

label_0x4927ec: ;
    r26 = __Unwind_Resume();

label_0x4927a0: ;
label_0x4927b8: ;
    return (DYVal)DYVal();
}

// [0x4927f0..0x492824]
DYVal hook_or_fn_0x4927f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x58), arg1[0x58], 8, arg3);
}

// [0x492824..0x49285c]
DYVal hook_or_fn_0x492824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x58], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x49285c..0x4928b8]
DYVal hook_or_fn_0x49285c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(restingFrame));
    r4 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(1, d1, d2, d3));
    return r4;
}

// [0x4928d4..0x492910] // GlobalBlock struct @ 0x74f690
DYVal __global_block_invoke_0x4928d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x443c6c(arg0, arg1, arg2, arg3);
    g_data_0x890268 = 0;
    r2 = hook_or_fn_0x492910(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x492904;
    r3 = hook_or_fn_0x4c5270(r2, arg1, arg2, arg3);

label_0x492904: ;
    return r2;
}

// [0x492910..0x492b18] // Refs: DAIVideoExtractor, UIApplication, UIWindowScene
DYVal hook_or_fn_0x492910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r3) goto label_0x492a80;

label_0x492974: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x492988;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x492988: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x492a54;
    r7 = DYMsg(v8[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r8) goto label_0x492a38;

label_0x4929c0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4929d0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x492a14;
    r11 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x492a14;
    r12 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));
    if (!r12) goto label_0x492a14;
    r13 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if (r13) goto label_0x492a2c;
    if (0) goto label_0x492a14;
    if ((0 + 1) < r8) goto label_0x4929c4;
    r14 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r14) goto label_0x4929c0;
    goto label_0x492a38;
    if (!(*DYVal(v8))[0]) goto label_0x492a4c;
    r15 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if (r15) goto label_0x492a78;

label_0x492a4c: ;
    if ((0 + 1) < r3) goto label_0x49297c;
    r16 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r16) goto label_0x492974;
    if (!(*DYVal(v8))[0]) goto label_0x492a84;
    goto label_0x492a98;
    goto label_0x492a98;
    r17 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));

label_0x492a98: ;
    r18 = DYMsg(r17, @selector(rootViewController));

label_0x492aac: ;
    r19 = DYMsg(r18, @selector(presentedViewController));
    if (!r19) goto label_0x492afc;
    r20 = DYMsg(r18, @selector(presentedViewController));
    r21 = DYMsg(r20, @selector(isBeingDismissed));
    if ((r21 & 1)) goto label_0x492afc;
    r22 = DYMsg(r18, @selector(presentedViewController));
    goto label_0x492aac;
    if (stack_chk_guard != v8) goto label_0x492b14;
    return r22;

label_0x492b14: ;

label_0x49297c: ;
label_0x4929c4: ;
label_0x4929d0: ;
label_0x492a14: ;
label_0x492a2c: ;
label_0x492a38: ;
label_0x492a54: ;
label_0x492a78: ;
label_0x492a80: ;
label_0x492a84: ;
label_0x492afc: ;
    return (DYVal)DYVal();
}

// [0x492b18..0x492b48]
DYVal hook_or_fn_0x492b18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(extraCircleBtn));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x492b48..0x492b78]
DYVal hook_or_fn_0x492b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(center));
    return DYMsg(arg0[0x20], @selector(setCenter:), arg2);
}

// [0x492b78..0x492ba4]
DYVal hook_or_fn_0x492b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x492ba4..0x492c10] // Refs: UIView
DYVal hook_or_fn_0x492ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return arg0[0x20];
}

// [0x492c10..0x492c2c]
DYVal hook_or_fn_0x492c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x492c2c..0x492c50]
DYVal hook_or_fn_0x492c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(rebuildAndSync));
    return *(arg0 + 0x20);
}

// [0x492c50..0x492c94]
DYVal hook_or_fn_0x492c50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x492c80;
    r2 = hook_or_fn_0x492c94(arg0, arg1, arg2, arg3);
    goto label_0x492c84;

label_0x492c80: ;
    return 0;

label_0x492c84: ;
    return (DYVal)DYVal();
}

// [0x492c94..0x493138] // Refs: NSData, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x492c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x50, local_0x68;
    DYVal stack_chk_guard, v0, v3, v4;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x492d60;
    if (g_data_0x88bcf0) goto label_0x492cfc;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88bcf0 = r2;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@#%llu");
    r4 = DYMsg(g_data_0x88bcf0, @selector(objectForKeyedSubscript:), r3);
    if (!r4) goto label_0x492d68;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x4930ec;

label_0x492d60: ;
    goto label_0x4930f8;

label_0x492d68: ;
    r6 = hook_or_fn_0x487314(arg0);
    r7 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r6);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x4930b8;
    r9 = DYMsg(r7, @selector(length));
    if (r9 >= 16) goto label_0x492db0;
    goto label_0x4930a4;
    r10 = DYCallSDK(CGImageSourceCreateWithData, r7, 0, r6);
    if (!r10) goto label_0x492e8c;
    r11 = DYCallSDK(CGImageSourceGetCount, r10, 0, r6);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x50, 3);
    if (r11 > 1) goto label_0x492ea8;
    r13 = DYCallSDK(CGImageSourceCreateThumbnailAtIndex, r10, 0, r12, &local_0x50);
    if (r13) goto label_0x492e34;
    r14 = DYCallSDK(CGImageSourceCreateImageAtIndex, r10, 0, 0, &local_0x50);
    r15 = DYCallSDK(CFRelease, r10, 0, 0, &local_0x50);
    if (!r14) goto label_0x493050;
    r16 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r17 = DYMsg(r16, @selector(scale));
    r18 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r14, 0, 3);
    r19 = DYCallSDK(CGImageRelease, r14, 0, r14, 0);
    r20 = DYMsg(r18, @selector(imageWithRenderingMode:), 1);
    goto label_0x493098;
    r21 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), r7);
    goto label_0x4930a4;

label_0x492ea8: ;
    r22 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), ((r21 < 0x5a) ? DYVal(r21 ) : DYVal(90)));

label_0x492f10: ;
    if (((r21 < 0x5a) ? DYVal(r21 ) : DYVal(90)) == 0) goto label_0x493018;
    r23 = DYCallSDK(CGImageSourceCopyPropertiesAtIndex, r10, 0, 0);
    r24 = DYMsg(r23, @selector(objectForKeyedSubscript:), 0);
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), 0);
    if (r25) goto label_0x492f6c;
    r26 = DYMsg(r24, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyGIFDelayTime));
    if (!r26) goto label_0x492f74;
    r27 = DYMsg(r26, @selector(doubleValue));

label_0x492f74: ;
    r28 = DYCallSDK(CGImageSourceCreateThumbnailAtIndex, r10, 0, r18);
    if (r28) goto label_0x492f9c;
    r29 = DYCallSDK(CGImageSourceCreateImageAtIndex, r10, 0, 0);
    if (!r29) goto label_0x493008;

label_0x492f9c: ;
    r30 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r31 = DYMsg(r30, @selector(scale));
    r32 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), v0, 0, v4);
    r33 = DYCallSDK(CGImageRelease, v0, v0, 0);
    if (!r32) goto label_0x493000;
    r34 = DYMsg(r32, @selector(imageWithRenderingMode:), 1);
    r35 = DYMsg(r22, @selector(addObject:), r34);
    goto label_0x492f10;
    r36 = DYCallSDK(CFRelease, r10, r34, 0);
    r37 = DYMsg(r22, @selector(count));
    if (!r37) goto label_0x493068;
    r38 = DYMsg(r22, @selector(count));
    if (r38 != 1) goto label_0x493078;
    r39 = DYMsg(r22, @selector(firstObject));
    goto label_0x493098;
    r40 = DYMsg(r22, @selector(imageWithData:), (0 + 1));
    goto label_0x4930a0;

label_0x493068: ;
    goto label_0x49309c;
    r41 = DYMsg(objc_getClass("UIImage"), @selector(animatedImageWithImages:duration:), r22, v3);

label_0x493098: ;
    if (!v0) goto label_0x4930b8;
    goto label_0x4930d4;

label_0x4930b8: ;
    r42 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4930d4: ;
    r43 = DYMsg(g_data_0x88bcf0, @selector(setObject:forKeyedSubscript:), r42, r3);
    if (!1) goto label_0x4930e4;

label_0x4930ec: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x493134;
    return 0;

label_0x493134: ;

label_0x492cfc: ;
label_0x492db0: ;
label_0x492e34: ;
label_0x492e8c: ;
label_0x492f6c: ;
label_0x493000: ;
label_0x493008: ;
label_0x493018: ;
label_0x493050: ;
label_0x493078: ;
label_0x49309c: ;
label_0x4930a0: ;
label_0x4930a4: ;
label_0x4930e4: ;
label_0x4930f8: ;
    return (DYVal)DYVal();
}

// [0x493138..0x493300] // Refs: NSArray, NSMutableArray, NSSet, NSString
DYVal hook_or_fn_0x493138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg1, @selector(count));
    if (!r1) goto label_0x49318c;
    r2 = DYMsg(arg0, @selector(length));
    if (!r2) goto label_0x493194;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(arrayForKey:), arg0);
    goto label_0x493198;
    goto label_0x4932e0;

label_0x493194: ;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x4932d4;
    r7 = DYMsg(0, @selector(count));
    if (!r7) goto label_0x4932d4;
    r8 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), arg1);
    r9 = DYMsg(arg1, @selector(count));
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r9);
    r11 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r11) goto label_0x49325c;

label_0x493208: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x493218;
    r12 = DYCallSDK(objc_enumerationMutation, 0);

label_0x493218: ;
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x493244;
    r15 = DYMsg(r8, @selector(containsObject:), v8[0]);
    if (!r15) goto label_0x493244;
    r16 = DYMsg(r10, @selector(containsObject:), v8[0]);
    if ((r16 & 1)) goto label_0x493244;
    r17 = DYMsg(r10, @selector(addObject:), v8[0]);
    if ((0 + 1) < r11) goto label_0x49320c;
    r18 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r18) goto label_0x493208;
    r19 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r19) goto label_0x4932ac;

label_0x493274: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x493284;
    r20 = DYCallSDK(objc_enumerationMutation, arg1);
    r21 = DYMsg(r10, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r21 & 1)) goto label_0x493294;
    r22 = DYMsg(r10, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r19) goto label_0x493278;
    r23 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r23) goto label_0x493274;
    r24 = DYMsg(r10, @selector(count));
    r25 = DYMsg(arg1, @selector(count));
    goto label_0x4932dc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4932fc;
    return arg1;

label_0x4932fc: ;

label_0x49318c: ;
label_0x493198: ;
label_0x49320c: ;
label_0x493244: ;
label_0x49325c: ;
label_0x493278: ;
label_0x493284: ;
label_0x493294: ;
label_0x4932ac: ;
label_0x4932d4: ;
label_0x4932dc: ;
label_0x4932e0: ;
    return (DYVal)DYVal();
}

// [0x493300..0x49330c] // Keys: DYInsDuoHideControlsMaster
DYVal hook_or_fn_0x493300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsDuoHideControlsMaster", arg1, arg2, arg3);
}

// [0x49330c..0x4934e8] // Refs: UIBezierPath, UIColor
DYVal hook_or_fn_0x49330c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = DYMsg(r1, @selector(setStroke));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r4 = DYMsg(r3, @selector(setFill));
    r5 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:byRoundingCorners:cornerRadii:), 3, arg3, v4);
    r6 = DYMsg(r5, @selector(setLineWidth:), 3);
    r7 = DYMsg(r5, @selector(stroke));
    r8 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), 3, arg3);
    r9 = DYMsg(r8, @selector(setLineWidth:), 3);
    r10 = DYMsg(r8, @selector(stroke));
    r11 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r12 = DYMsg(r11, @selector(moveToPoint:), 3);
    r13 = DYMsg(r11, @selector(addLineToPoint:), 3);
    r14 = DYMsg(r11, @selector(setLineWidth:), 3);
    r15 = DYMsg(r11, @selector(stroke));
    r16 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), 3, arg3);
    r17 = DYMsg(r16, @selector(fill));
    return r5;
}

// [0x4934e8..0x4935cc] // GlobalBlock struct @ 0x74f700
DYVal __global_block_invoke_0x4934e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2, v8;
    double d0 = 0.0, d1 = 0.0;
    if (!arg1) goto label_0x4935c0;
    if (arg2) goto label_0x4935c0;
    r1 = hook_or_fn_0x45bdcc(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4935c0;
    if (v8 != 2) goto label_0x4935c0;
    if (!g_data_0x890ec0) goto label_0x4935c0;
    r3 = DYMsg(g_data_0x890ec0, @selector(isHidden));
    if ((r3 & 1)) goto label_0x4935c0;
    if ((g_data_0x88bf39 & 1)) goto label_0x4935c0;
    r4 = DYMsg(arg1, @selector(gravity));
    r5 = DYCallSDK(CACurrentMediaTime, r4, arg1, arg2, arg3);
    if ((d0 - d1) > 0.65) goto label_0x4935c0;
    if ((arg2 & 1)) goto label_0x4935a8;
    if (!g_data_0x88bf3a) goto label_0x4935c0;

label_0x4935a8: ;
    g_data_0x890f90 = d0;
    r6 = DYMsg(g_data_0x890ec0, @selector(applyDynamicSideLeft:animated:), v2, 1);

label_0x4935c0: ;
    return arg1;
}

// [0x4935cc..0x493718]
DYVal hook_or_fn_0x4935cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x70, local_0xa8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x70);
    r3 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r4 = DYMsg(r3, @selector(setCenter:), &local_0x70);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, &local_0x70, arg3);
    r6 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x70);
    r8 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r9 = DYMsg(r8, @selector(setAlpha:), 0.0);
    r10 = DYMsg(arg0[0x20], @selector(slotButtons));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xa8, 16);
    if (!r11) goto label_0x4936f0;

label_0x4936a8: ;
    if ((*DYVal(v8)) == (*&local_0x40)) goto label_0x4936b8;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg((*DYVal(v8))[0], @selector(setTransform:), &local_0x70);
    if ((0 + 1) < r11) goto label_0x4936ac;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xa8, 16);
    if (r14) goto label_0x4936a8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x493714;
    return r10;

label_0x493714: ;

label_0x4936ac: ;
label_0x4936b8: ;
label_0x4936f0: ;
    return (DYVal)DYVal();
}

// [0x493718..0x493770]
DYVal hook_or_fn_0x493718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(isDraggingSelect));
    if ((r1 & 1)) goto label_0x493768;
    r2 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    r4 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x0);

label_0x493768: ;
    return v0;
}

// [0x493770..0x4937fc]
DYVal hook_or_fn_0x493770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30;
    r1 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r2 = DYMsg(r1, @selector(setCenter:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x30);
    r5 = DYCallSDK(CGAffineTransformMakeTranslation, r3, arg1, &local_0x30, arg3);
    r6 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    return r6;
}

// [0x4937fc..0x493890]
DYVal hook_or_fn_0x4937fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r2 = DYMsg(r1, @selector(setAlpha:), d0);
    r3 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(dragHighlightBubble));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x30);
    r6 = DYCallSDK(CGAffineTransformMakeTranslation, r4, arg1, &local_0x30, arg3);
    r7 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r8 = DYMsg(r7, @selector(setTransform:), &local_0x30);
    return r7;
}

// [0x493890..0x49394c]
DYVal hook_or_fn_0x493890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v0;

label_0x4938b4: ;
    r1 = DYMsg(arg0[0x20], @selector(slotButtons));
    r2 = DYMsg(r1, @selector(count));
    if (0 >= r2) goto label_0x493944;
    if (0 != arg0[0x28]) goto label_0x4938ec;
    r3 = DYCallSDK(CGAffineTransformMakeScale, r1);
    goto label_0x4938f0;

label_0x4938f0: ;
    r4 = DYMsg(arg0[0x20], @selector(slotButtons));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    goto label_0x4938b4;

label_0x493944: ;
    return v0;

label_0x4938ec: ;
    return (DYVal)DYVal();
}

// [0x49394c..0x493f1c] // Keys: DYInsDYskinDockHideBadges | Refs: NSDictionary, NSUserDefaults, UIColor, UIFont
DYVal hook_or_fn_0x49394c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x138, local_0x90, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v3, v4, v5, v8;
    double d0 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r2 = DYMsg(r1, @selector(setBounds:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r4 = DYMsg(r3, @selector(setCenter:), arg2);
    r5 = DYMsg(arg0[0x20], @selector(slotButtons));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (!r6) goto label_0x493a6c;

label_0x4939e8: ;

label_0x4939ec: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4939fc;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x4939fc: ;
    r8 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if (arg0[0xb8] != 1) goto label_0x493a28;
    r9 = DYCallSDK(CGAffineTransformMakeScale, r8);
    goto label_0x493a38;

label_0x493a28: ;

label_0x493a38: ;
    r10 = DYMsg(v8[0], @selector(setTransform:), &local_0x90);
    r11 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), &local_0x90);
    if ((0 + 1) < r6) goto label_0x4939ec;
    r12 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf8), 16);
    if (r12) goto label_0x4939e8;
    r13 = DYMsg(arg0[0x20], @selector(collapsedAvatarIV));
    r14 = DYMsg(r13, @selector(setAlpha:), 0.0);
    if (arg0[0xb8] != 1) goto label_0x493ab4;
    goto label_0x493ac0;

label_0x493ab4: ;
    r15 = DYCallSDK(CGAffineTransformMakeScale);

label_0x493ac0: ;
    r16 = DYMsg(arg0[0x20], @selector(collapsedAvatarIV));
    r17 = DYMsg(r16, @selector(setTransform:), &local_0x90);
    r18 = DYMsg(arg0[0x20], @selector(viewWithTag:), 0x18454);
    if (r18) goto label_0x493b9c;
    r19 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r20 = DYMsg(r19, @selector(setTag:), 0x18454);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0x18454, v3, v4, v5);
    r22 = DYMsg(r19, @selector(setBackgroundColor:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r24 = DYMsg(r19, @selector(setTextColor:), r23);
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r23, v3);
    r26 = DYMsg(r19, @selector(setFont:), r25);
    r27 = DYMsg(r19, @selector(setTextAlignment:), 1);
    r28 = DYMsg(r19, @selector(setClipsToBounds:), 1);
    r29 = DYMsg(r19, @selector(setUserInteractionEnabled:), 0);
    r30 = DYMsg(arg0[0x20], @selector(addSubview:), r19);
    r31 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r32 = DYMsg(r31, @selector(boolForKey:), @"DYInsDYskinDockHideBadges");
    if ((r32 & 1)) goto label_0x493c4c;
    if (arg0[0xb8] != 1) goto label_0x493c4c;
    r33 = hook_or_fn_0x464340(r31, @"DYInsDYskinDockHideBadges");
    if (arg0[0xb8] != 1) goto label_0x493c50;
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x493c50;
    r35 = DYMsg(r19, @selector(setHidden:), 0);
    r36 = DYMsg(r19, @selector(setAlpha:), 1);
    r37 = DYMsg(r33, @selector(isEqualToString:), @"•");
    if (!(r37 & 1)) goto label_0x493e5c;
    r38 = DYMsg(r19, @selector(setText:), @"");
    r39 = DYMsg(r19, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 4.5);
    r41 = DYCallSDK(CGRectGetMaxX, r39, @"");
    goto label_0x493ef4;

label_0x493c4c: ;
    r42 = DYMsg(r19, @selector(setAlpha:), 0.0);
    r43 = DYMsg(r19, @selector(setHidden:), 1);

label_0x493c58: ;
    r44 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r45 = DYMsg(r44, @selector(isHidden));
    if ((r45 & 1)) goto label_0x493d50;
    r46 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r47 = DYMsg(r46, @selector(setAlpha:), 1);
    r48 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r49 = DYMsg(r48, @selector(setCenter:), v2);
    if (arg0[0xb8] != 1) goto label_0x493cec;
    r50 = DYCallSDK(CGAffineTransformMakeScale, r48);
    goto label_0x493cfc;

label_0x493cec: ;

label_0x493cfc: ;
    r51 = DYMsg(arg0[0x20], @selector(extraCircleBtn));
    r52 = DYMsg(r51, @selector(setTransform:), &local_0x90);
    r53 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r54 = DYMsg(r53, @selector(setUserInteractionEnabled:), &local_0x90);

label_0x493d50: ;
    r55 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r56 = DYMsg(r55, @selector(isHidden));
    if ((r56 & 1)) goto label_0x493e40;
    r57 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r58 = DYMsg(r57, @selector(setAlpha:), 1);
    r59 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r60 = DYMsg(r59, @selector(setCenter:), v2);
    if (arg0[0xb8] != 1) goto label_0x493de4;
    r61 = DYCallSDK(CGAffineTransformMakeScale, r59);
    goto label_0x493df4;

label_0x493de4: ;

label_0x493df4: ;
    r62 = DYMsg(arg0[0x20], @selector(extraSearchBtn));
    r63 = DYMsg(r62, @selector(setTransform:), &local_0x90);
    r64 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r65 = DYMsg(r64, @selector(setUserInteractionEnabled:), &local_0x90);
    if (stack_chk_guard != 1) goto label_0x493f18;
    return r19;
    r66 = DYMsg(r19, @selector(setText:), 0);
    r67 = DYMsg(r19, @selector(font));
    r68 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x100), &local_0x138, 1);
    r69 = DYMsg(0, @selector(sizeWithAttributes:), r68);
    r70 = DYMsg(r19, @selector(layer));
    r71 = DYMsg(r70, @selector(setCornerRadius:), 8.5);
    r72 = DYCallSDK(CGRectGetMaxX, r70, r68, &local_0x138);

label_0x493ef4: ;
    r73 = DYCallSDK(CGRectGetMinY);
    r74 = DYMsg(r19, @selector(setFrame:), CGRectMake(d0, (d0 + d11), d2, d3));
    r75 = DYMsg(r64[0x20], @selector(bringSubviewToFront:), r19);
    goto label_0x493c58;

label_0x493f18: ;

label_0x493a6c: ;
label_0x493b9c: ;
label_0x493c50: ;
label_0x493e40: ;
label_0x493e5c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIToolboxNoKeyWindow

@implementation DIToolboxNoKeyWindow

// [0x4928b8..0x4928bc]
- (BOOL)canBecomeKeyWindow {
    return DYMsg(self, @selector(allowKeyInput));
}

// [0x4928bc..0x4928c8]
- (BOOL)allowKeyInput {
    return self->_allowKeyInput;
}

// [0x4928c8..0x4928d4]
- (void)setAllowKeyInput:(BOOL)allowKeyInput {
    self->_allowKeyInput = allowKeyInput;
    return;
}

@end
