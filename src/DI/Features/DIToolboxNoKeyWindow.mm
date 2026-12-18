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
    r1 = [arg0[0x20] sheetGlass];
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
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x4923e4;
    r2 = [(id)arg0 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, arg1, arg2, v30);
    if (d0 <= 10) goto label_0x4923f4;

label_0x4923e8: ;
    return arg0;
    r4 = [(id)arg0 bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4);
    if (d9 > d10) goto label_0x4923e8;
    r6 = hook_or_fn_0x49260c(arg0);
    r7 = hook_or_fn_0x45a5f0(r6);
    if (!r7) goto label_0x492490;
    r8 = hook_or_fn_0x038560(r7, 26, 0, 0);
    if (!r8) goto label_0x492490;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x492490;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r9, 0, 0);
    if (!(r10 & 1)) goto label_0x492490;
    r11 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r9, arg1);
    if (!r11) goto label_0x492490;
    if (!arg1) goto label_0x4924f0;
    goto label_0x492534;

label_0x492490: ;
    r12 = [UIBlurEffect effectWithStyle:((arg2 != 0) ? 16 : 11)];
    r13 = [(id)arg0 setEffect:r12];
    r14 = hook_or_fn_0x45a7c4(arg0, r12);
    r15 = hook_or_fn_0x45f3a8(arg0, arg2, arg1, 1);
    r16 = hook_or_fn_0x49260c(arg0, arg2, arg1, 1);
    goto label_0x4923e8;

label_0x4924f0: ;
    if (!arg2) goto label_0x492524;
    r17 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x492540;

label_0x492524: ;

label_0x492534: ;
    r18 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x492540: ;
    r19 = [(id)r12 setValue:v0 forKey:@"tintColor"];
    r20 = [(id)r12 setValue:kCFBooleanTrue forKey:@"interactive"];
    r21 = hook_or_fn_0x45f328(arg0, kCFBooleanTrue, @"interactive");
    r22 = [(id)arg0 setEffect:r12];
    r23 = hook_or_fn_0x49260c(arg0, r12, @"interactive");
    r24 = [(id)arg0 layer];
    r25 = [(id)r24 setBorderWidth:0.65];
    r26 = [UIColor colorWithWhite:r12 alpha:@"interactive"];
    r27 = [(id)r26 CGColor];
    r28 = [(id)arg0 layer];
    r29 = [(id)r28 setBorderColor:r27];
    goto label_0x4923e4;
    if (w1 != 1) goto label_0x492608;
    r30 = DY_SDK_CALL(objc_begin_catch, r26, r27, @"interactive");
    r31 = DY_SDK_CALL(objc_end_catch, r30, r27, @"interactive");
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
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, arg2, arg3);
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30, arg2, arg3);
    r5 = [(id)arg0 setClipsToBounds:1];
    r6 = [(id)arg0 layer];
    r7 = [(id)r6 setCornerRadius:(d9 * 0.5)];
    r8 = [(id)arg0 layer];
    r9 = [(id)r8 setCornerCurve:(*((d8 != (d9 * 0.45)) ? kCACornerCurveCircular : kCACornerCurveContinuous))];
    r10 = hook_or_fn_0x038560(r8, 26, 0, 0);
    if (!r10) goto label_0x4927bc;
    if (!DY_SDK_CALL(NSClassFromString, @"UICornerConfiguration")) goto label_0x4927bc;
    r11 = DY_SDK_CALL(NSSelectorFromString, @"setCornerConfiguration:", 26, 0, 0);
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r11, 0, 0);
    if (!(r12 & 1)) goto label_0x4927bc;
    if (!((d8 >= (d9 * 0.45)) & 1)) goto label_0x49271c;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"capsuleConfiguration", r11, 0, 0);
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UICornerConfiguration"), r13, 0, 0);
    if (!(r14 & 1)) goto label_0x49271c;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"capsuleConfiguration", r13, 0, 0);
    r16 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UICornerConfiguration"), r15, 0);
    if (r16) goto label_0x4927a8;
    goto label_0x4927b8;

label_0x49271c: ;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"fixedRadius:");
    r18 = DY_SDK_CALL(NSSelectorFromString, @"configurationWithRadius:");
    if (!DY_SDK_CALL(NSClassFromString, @"UICornerRadius")) goto label_0x492794;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UICornerRadius"), r17);
    if (!(r19 & 1)) goto label_0x492794;
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, r16, r18);
    if (!(r20 & 1)) goto label_0x492794;
    r21 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UICornerRadius"), r17, v2);
    if (!r21) goto label_0x49279c;
    r22 = objc_msgSend(r16, r18, r21);
    goto label_0x4927a0;

label_0x492794: ;
    goto label_0x4927b8;

label_0x49279c: ;
    if (!0) goto label_0x4927b8;

label_0x4927a8: ;
    r23 = [(id)arg0 setValue:0 forKey:@"cornerConfiguration"];

label_0x4927bc: ;
    return arg0;
    goto label_0x4927d8;
    goto label_0x4927d8;
    goto label_0x4927d8;
    goto label_0x4927d8;

label_0x4927d8: ;
    if (w1 != 1) goto label_0x4927ec;
    r24 = DY_SDK_CALL(objc_begin_catch);
    r25 = DY_SDK_CALL(objc_end_catch, r24);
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
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] restingFrame];
    r4 = [arg0[0x20] sheetGlass];
    r5 = [(id)r4 setFrame:CGRectMake(1, d1, d2, d3)];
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
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x492a80;

label_0x492974: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x492988;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x492988: ;
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x492a54;
    r7 = [v8[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r8) goto label_0x492a38;

label_0x4929c0: ;
    if ((*v8) == (*v8)) goto label_0x4929d0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x492a14;
    r11 = [(*v8)[0] isHidden];
    if ((r11 & 1)) goto label_0x492a14;
    r12 = [(*v8)[0] rootViewController];
    if (!r12) goto label_0x492a14;
    r13 = [(*v8)[0] isKeyWindow];
    if (r13) goto label_0x492a2c;
    if (0) goto label_0x492a14;
    if ((0 + 1) < r8) goto label_0x4929c4;
    r14 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r14) goto label_0x4929c0;
    goto label_0x492a38;
    if (!(*v8)[0]) goto label_0x492a4c;
    r15 = [(*v8)[0] isKeyWindow];
    if (r15) goto label_0x492a78;

label_0x492a4c: ;
    if ((0 + 1) < r3) goto label_0x49297c;
    r16 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r16) goto label_0x492974;
    if (!(*v8)[0]) goto label_0x492a84;
    goto label_0x492a98;
    goto label_0x492a98;
    r17 = [DAIVideoExtractor activeKeyWindow];

label_0x492a98: ;
    r18 = [(id)r17 rootViewController];

label_0x492aac: ;
    r19 = [(id)r18 presentedViewController];
    if (!r19) goto label_0x492afc;
    r20 = [(id)r18 presentedViewController];
    r21 = [(id)r20 isBeingDismissed];
    if ((r21 & 1)) goto label_0x492afc;
    r22 = [(id)r18 presentedViewController];
    goto label_0x492aac;
    if ((*stack_chk_guard) != v8) goto label_0x492b14;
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
    r1 = [arg0[0x20] extraCircleBtn];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x492b48..0x492b78]
DYVal hook_or_fn_0x492b48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] center];
    return [arg0[0x20] setCenter:arg2];
}

// [0x492b78..0x492ba4]
DYVal hook_or_fn_0x492b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x492ba4..0x492c10] // Refs: UIView
DYVal hook_or_fn_0x492ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg0[0x20];
}

// [0x492c10..0x492c2c]
DYVal hook_or_fn_0x492c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x492c2c..0x492c50]
DYVal hook_or_fn_0x492c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) rebuildAndSync];
    return *(arg0 + 0x20);
}

// [0x492c50..0x492c94]
DYVal hook_or_fn_0x492c50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 length];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x492d60;
    if (g_data_0x88bcf0) goto label_0x492cfc;
    r2 = [NSMutableDictionary dictionary];
    g_data_0x88bcf0 = r2;
    r3 = [NSString stringWithFormat:@"%@#%llu"];
    r4 = [(id)g_data_0x88bcf0 objectForKeyedSubscript:r3];
    if (!r4) goto label_0x492d68;
    r5 = [NSNull null];
    goto label_0x4930ec;

label_0x492d60: ;
    goto label_0x4930f8;

label_0x492d68: ;
    r6 = hook_or_fn_0x487314(arg0);
    r7 = [NSData dataWithContentsOfFile:r6];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x4930b8;
    r9 = [(id)r7 length];
    if (r9 >= 16) goto label_0x492db0;
    goto label_0x4930a4;
    r10 = DY_SDK_CALL(CGImageSourceCreateWithData, r7, 0, r6);
    if (!r10) goto label_0x492e8c;
    r11 = DY_SDK_CALL(CGImageSourceGetCount, r10, 0, r6);
    r12 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x50 count:3];
    if (r11 hi 1) goto label_0x492ea8;
    r13 = DY_SDK_CALL(CGImageSourceCreateThumbnailAtIndex, r10, 0, r12, &local_0x50);
    if (r13) goto label_0x492e34;
    r14 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, r10, 0, 0, &local_0x50);
    r15 = DY_SDK_CALL(CFRelease, r10, 0, 0, &local_0x50);
    if (!r14) goto label_0x493050;
    r16 = UIScreen.mainScreen;
    r17 = [(id)r16 scale];
    r18 = [UIImage imageWithCGImage:r14 scale:0 orientation:3];
    r19 = DY_SDK_CALL(CGImageRelease, r14, 0, r14, 0);
    r20 = [(id)r18 imageWithRenderingMode:1];
    goto label_0x493098;
    r21 = [UIImage imageWithData:r7];
    goto label_0x4930a4;

label_0x492ea8: ;
    r22 = [NSMutableArray arrayWithCapacity:((r21 < 0x5a) ? r21 : 90)];

label_0x492f10: ;
    if (((r21 < 0x5a) ? r21 : 90) == 0) goto label_0x493018;
    r23 = DY_SDK_CALL(CGImageSourceCopyPropertiesAtIndex, r10, 0, 0);
    r24 = [(id)r23 objectForKeyedSubscript:0];
    r25 = [(id)r24 objectForKeyedSubscript:0];
    if (r25) goto label_0x492f6c;
    r26 = [(id)r24 objectForKeyedSubscript:(*kCGImagePropertyGIFDelayTime)];
    if (!r26) goto label_0x492f74;
    r27 = [(id)r26 doubleValue];

label_0x492f74: ;
    r28 = DY_SDK_CALL(CGImageSourceCreateThumbnailAtIndex, r10, 0, r18);
    if (r28) goto label_0x492f9c;
    r29 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, r10, 0, 0);
    if (!r29) goto label_0x493008;

label_0x492f9c: ;
    r30 = UIScreen.mainScreen;
    r31 = [(id)r30 scale];
    r32 = [UIImage imageWithCGImage:v0 scale:0 orientation:v4];
    r33 = DY_SDK_CALL(CGImageRelease, v0, v0, 0);
    if (!r32) goto label_0x493000;
    r34 = [(id)r32 imageWithRenderingMode:1];
    r35 = [(id)r22 addObject:r34];
    goto label_0x492f10;
    r36 = DY_SDK_CALL(CFRelease, r10, r34, 0);
    r37 = [(id)r22 count];
    if (!r37) goto label_0x493068;
    r38 = [(id)r22 count];
    if (r38 != 1) goto label_0x493078;
    r39 = [(id)r22 firstObject];
    goto label_0x493098;
    r40 = [(id)r22 imageWithData:(0 + 1)];
    goto label_0x4930a0;

label_0x493068: ;
    goto label_0x49309c;
    r41 = [UIImage animatedImageWithImages:r22 duration:v3];

label_0x493098: ;
    if (!v0) goto label_0x4930b8;
    goto label_0x4930d4;

label_0x4930b8: ;
    r42 = [NSNull null];

label_0x4930d4: ;
    r43 = [(id)g_data_0x88bcf0 setObject:r42 forKeyedSubscript:r3];
    if (!1) goto label_0x4930e4;

label_0x4930ec: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x493134;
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
    r1 = [(id)arg1 count];
    if (!r1) goto label_0x49318c;
    r2 = [(id)arg0 length];
    if (!r2) goto label_0x493194;
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 arrayForKey:arg0];
    goto label_0x493198;
    goto label_0x4932e0;

label_0x493194: ;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x4932d4;
    r7 = [0 count];
    if (!r7) goto label_0x4932d4;
    r8 = [NSSet setWithArray:arg1];
    r9 = [(id)arg1 count];
    r10 = [NSMutableArray arrayWithCapacity:r9];
    r11 = [0 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r11) goto label_0x49325c;

label_0x493208: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x493218;
    r12 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x493218: ;
    r13 = [NSString class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x493244;
    r15 = [(id)r8 containsObject:v8[0]];
    if (!r15) goto label_0x493244;
    r16 = [(id)r10 containsObject:v8[0]];
    if ((r16 & 1)) goto label_0x493244;
    r17 = [(id)r10 addObject:v8[0]];
    if ((0 + 1) < r11) goto label_0x49320c;
    r18 = [0 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r18) goto label_0x493208;
    r19 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r19) goto label_0x4932ac;

label_0x493274: ;
    if ((*v8) == (*v8)) goto label_0x493284;
    r20 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r21 = [(id)r10 containsObject:(*v8)[0]];
    if ((r21 & 1)) goto label_0x493294;
    r22 = [(id)r10 addObject:(*v8)[0]];
    if ((0 + 1) < r19) goto label_0x493278;
    r23 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r23) goto label_0x493274;
    r24 = [(id)r10 count];
    r25 = [(id)arg1 count];
    goto label_0x4932dc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4932fc;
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
    r1 = [UIColor whiteColor];
    r2 = [(id)r1 setStroke];
    r3 = [UIColor whiteColor];
    r4 = [(id)r3 setFill];
    r5 = [UIBezierPath bezierPathWithRoundedRect:3 byRoundingCorners:arg3 cornerRadii:v4];
    r6 = [(id)r5 setLineWidth:3];
    r7 = [(id)r5 stroke];
    r8 = [UIBezierPath bezierPathWithRoundedRect:3 cornerRadius:arg3];
    r9 = [(id)r8 setLineWidth:3];
    r10 = [(id)r8 stroke];
    r11 = [UIBezierPath bezierPath];
    r12 = [(id)r11 moveToPoint:3];
    r13 = [(id)r11 addLineToPoint:3];
    r14 = [(id)r11 setLineWidth:3];
    r15 = [(id)r11 stroke];
    r16 = [UIBezierPath bezierPathWithRoundedRect:3 cornerRadius:arg3];
    r17 = [(id)r16 fill];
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
    r3 = [(id)g_data_0x890ec0 isHidden];
    if ((r3 & 1)) goto label_0x4935c0;
    if ((g_data_0x88bf39 & 1)) goto label_0x4935c0;
    r4 = [(id)arg1 gravity];
    r5 = DY_SDK_CALL(CACurrentMediaTime, r4, arg1, arg2, arg3);
    if ((d0 - d1) > 0.65) goto label_0x4935c0;
    if ((arg2 & 1)) goto label_0x4935a8;
    if (!g_data_0x88bf3a) goto label_0x4935c0;

label_0x4935a8: ;
    g_data_0x890f90 = d0;
    r6 = [(id)g_data_0x890ec0 applyDynamicSideLeft:v2 animated:1];

label_0x4935c0: ;
    return arg1;
}

// [0x4935cc..0x493718]
DYVal hook_or_fn_0x4935cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x70, local_0xa8;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] capsuleGlass];
    r2 = [(id)r1 setTransform:&local_0x70];
    r3 = [arg0[0x20] dragHighlightBubble];
    r4 = [(id)r3 setCenter:&local_0x70];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, arg1, &local_0x70, arg3);
    r6 = [arg0[0x20] dragHighlightBubble];
    r7 = [(id)r6 setTransform:&local_0x70];
    r8 = [arg0[0x20] dragHighlightBubble];
    r9 = [(id)r8 setAlpha:0.0];
    r10 = [arg0[0x20] slotButtons];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0xa8 count:16];
    if (!r11) goto label_0x4936f0;

label_0x4936a8: ;
    if ((*v8) == (*&local_0x40)) goto label_0x4936b8;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = [(*v8)[0] setTransform:&local_0x70];
    if ((0 + 1) < r11) goto label_0x4936ac;
    r14 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0xa8 count:16];
    if (r14) goto label_0x4936a8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x493714;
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
    r1 = [arg0[0x20] isDraggingSelect];
    if ((r1 & 1)) goto label_0x493768;
    r2 = [arg0[0x20] dragHighlightBubble];
    r3 = [(id)r2 setHidden:1];
    r4 = [arg0[0x20] dragHighlightBubble];
    r5 = [(id)r4 setTransform:&local_0x0];

label_0x493768: ;
    return v0;
}

// [0x493770..0x4937fc]
DYVal hook_or_fn_0x493770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30;
    r1 = [arg0[0x20] dragHighlightBubble];
    r2 = [(id)r1 setCenter:arg2];
    r3 = [arg0[0x20] dragHighlightBubble];
    r4 = [(id)r3 setTransform:&local_0x30];
    r5 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r3, arg1, &local_0x30, arg3);
    r6 = [arg0[0x20] capsuleGlass];
    r7 = [(id)r6 setTransform:&local_0x30];
    return r6;
}

// [0x4937fc..0x493890]
DYVal hook_or_fn_0x4937fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30;
    double d0 = 0.0;
    r1 = [arg0[0x20] dragHighlightBubble];
    r2 = [(id)r1 setAlpha:d0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r4 = [arg0[0x20] dragHighlightBubble];
    r5 = [(id)r4 setTransform:&local_0x30];
    r6 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r4, arg1, &local_0x30, arg3);
    r7 = [arg0[0x20] capsuleGlass];
    r8 = [(id)r7 setTransform:&local_0x30];
    return r7;
}

// [0x493890..0x49394c]
DYVal hook_or_fn_0x493890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v0;

label_0x4938b4: ;
    r1 = [arg0[0x20] slotButtons];
    r2 = [(id)r1 count];
    if (0 >= r2) goto label_0x493944;
    if (0 != arg0[0x28]) goto label_0x4938ec;
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r1);
    goto label_0x4938f0;

label_0x4938f0: ;
    r4 = [arg0[0x20] slotButtons];
    r5 = [(id)r4 objectAtIndexedSubscript:0];
    r6 = [(id)r5 setTransform:&local_0x0];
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
    r1 = [arg0[0x20] capsuleGlass];
    r2 = [(id)r1 setBounds:arg2];
    r3 = [arg0[0x20] capsuleGlass];
    r4 = [(id)r3 setCenter:arg2];
    r5 = [arg0[0x20] slotButtons];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (!r6) goto label_0x493a6c;

label_0x4939e8: ;

label_0x4939ec: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4939fc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x4939fc: ;
    r8 = [v8[0] setAlpha:d0];
    if (arg0[0xb8] != 1) goto label_0x493a28;
    r9 = DY_SDK_CALL(CGAffineTransformMakeScale, r8);
    goto label_0x493a38;

label_0x493a28: ;

label_0x493a38: ;
    r10 = [v8[0] setTransform:&local_0x90];
    r11 = [v8[0] setUserInteractionEnabled:&local_0x90];
    if ((0 + 1) < r6) goto label_0x4939ec;
    r12 = [(id)r5 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf8) count:16];
    if (r12) goto label_0x4939e8;
    r13 = [arg0[0x20] collapsedAvatarIV];
    r14 = [(id)r13 setAlpha:0.0];
    if (arg0[0xb8] != 1) goto label_0x493ab4;
    goto label_0x493ac0;

label_0x493ab4: ;
    r15 = DY_SDK_CALL(CGAffineTransformMakeScale);

label_0x493ac0: ;
    r16 = [arg0[0x20] collapsedAvatarIV];
    r17 = [(id)r16 setTransform:&local_0x90];
    r18 = [arg0[0x20] viewWithTag:0x18454];
    if (r18) goto label_0x493b9c;
    r19 = [[UILabel alloc] init];
    r20 = [(id)r19 setTag:0x18454];
    r21 = [UIColor colorWithRed:0x18454 green:v3 blue:v4 alpha:v5];
    r22 = [(id)r19 setBackgroundColor:r21];
    r23 = [UIColor whiteColor];
    r24 = [(id)r19 setTextColor:r23];
    r25 = [UIFont systemFontOfSize:r23 weight:v3];
    r26 = [(id)r19 setFont:r25];
    r27 = [(id)r19 setTextAlignment:1];
    r28 = [(id)r19 setClipsToBounds:1];
    r29 = [(id)r19 setUserInteractionEnabled:0];
    r30 = [arg0[0x20] addSubview:r19];
    r31 = NSUserDefaults.standardUserDefaults;
    r32 = [(id)r31 boolForKey:@"DYInsDYskinDockHideBadges"];
    if ((r32 & 1)) goto label_0x493c4c;
    if (arg0[0xb8] != 1) goto label_0x493c4c;
    r33 = hook_or_fn_0x464340(r31, @"DYInsDYskinDockHideBadges");
    if (arg0[0xb8] != 1) goto label_0x493c50;
    r34 = [(id)r33 length];
    if (!r34) goto label_0x493c50;
    r35 = [(id)r19 setHidden:0];
    r36 = [(id)r19 setAlpha:1];
    r37 = [(id)r33 isEqualToString:@"•"];
    if (!(r37 & 1)) goto label_0x493e5c;
    r38 = [(id)r19 setText:@""];
    r39 = [(id)r19 layer];
    r40 = [(id)r39 setCornerRadius:4.5];
    r41 = DY_SDK_CALL(CGRectGetMaxX, r39, @"");
    goto label_0x493ef4;

label_0x493c4c: ;
    r42 = [(id)r19 setAlpha:0.0];
    r43 = [(id)r19 setHidden:1];

label_0x493c58: ;
    r44 = [arg0[0x20] extraCircleGlass];
    r45 = [(id)r44 isHidden];
    if ((r45 & 1)) goto label_0x493d50;
    r46 = [arg0[0x20] extraCircleGlass];
    r47 = [(id)r46 setAlpha:1];
    r48 = [arg0[0x20] extraCircleGlass];
    r49 = [(id)r48 setCenter:v2];
    if (arg0[0xb8] != 1) goto label_0x493cec;
    r50 = DY_SDK_CALL(CGAffineTransformMakeScale, r48);
    goto label_0x493cfc;

label_0x493cec: ;

label_0x493cfc: ;
    r51 = [arg0[0x20] extraCircleBtn];
    r52 = [(id)r51 setTransform:&local_0x90];
    r53 = [arg0[0x20] extraCircleGlass];
    r54 = [(id)r53 setUserInteractionEnabled:&local_0x90];

label_0x493d50: ;
    r55 = [arg0[0x20] extraSearchGlass];
    r56 = [(id)r55 isHidden];
    if ((r56 & 1)) goto label_0x493e40;
    r57 = [arg0[0x20] extraSearchGlass];
    r58 = [(id)r57 setAlpha:1];
    r59 = [arg0[0x20] extraSearchGlass];
    r60 = [(id)r59 setCenter:v2];
    if (arg0[0xb8] != 1) goto label_0x493de4;
    r61 = DY_SDK_CALL(CGAffineTransformMakeScale, r59);
    goto label_0x493df4;

label_0x493de4: ;

label_0x493df4: ;
    r62 = [arg0[0x20] extraSearchBtn];
    r63 = [(id)r62 setTransform:&local_0x90];
    r64 = [arg0[0x20] extraSearchGlass];
    r65 = [(id)r64 setUserInteractionEnabled:&local_0x90];
    if ((*stack_chk_guard) != 1) goto label_0x493f18;
    return r19;
    r66 = [(id)r19 setText:0];
    r67 = [(id)r19 font];
    r68 = [NSDictionary dictionaryWithObjects:(v29 - 0x100) forKeys:&local_0x138 count:1];
    r69 = [0 sizeWithAttributes:r68];
    r70 = [(id)r19 layer];
    r71 = [(id)r70 setCornerRadius:8.5];
    r72 = DY_SDK_CALL(CGRectGetMaxX, r70, r68, &local_0x138);

label_0x493ef4: ;
    r73 = DY_SDK_CALL(CGRectGetMinY);
    r74 = [(id)r19 setFrame:CGRectMake(d0, (d0 + d11), d2, d3)];
    r75 = [r64[0x20] bringSubviewToFront:r19];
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
    return [self allowKeyInput];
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
