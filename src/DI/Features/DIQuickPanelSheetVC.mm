// ============================================================================
//  DIQuickPanelSheetVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DIQuickPanelSheetVC : UIViewController <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888798 | Instance Size: 80 bytes
//  Members   : 6 ivars, 10 properties, 16 methods, 28 helper/hook funcs
//  Class Refs: AWEDPlayerViewController_Merge, AWEPlayVideoViewController, DAIVideoExtractor, DIQuickPanelHomeVC, DISettingsPage, NSMutableArray, UIApplication, UIBlurEffect (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4414dc..0x4414f4] // GlobalBlock struct @ 0x74c858
DYVal __global_block_invoke_0x4414dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x890310 = @{@"bubble_left": @"bubble.left.and.bubble.right.fill", @"comment": @"bubble.left.and.bubble.right.fill", @"danmaku": @"text.bubble.fill", @"dm": @"paperplane.fill", @"double_tap": @"hand.tap.fill", @"download": @"arrow.down.circle.fill", @"eye_slash": @"eye.slash.fill", @"filter": @"line.3.horizontal.decrease.circle.fill", @"float_tool": @"wrench.and.screwdriver.fill", @"glass": @"sparkles.rectangle.stack", @"grid": @"square.grid.2x2.fill", @"live": @"dot.radiowaves.left.and.right", /* +10 more */};
    return g_data_0x890310;
}

// [0x4414f4..0x441558]
DYVal hook_or_fn_0x4414f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(tabUnderline));
    r2 = DYMsg(r1, @selector(frame));
    r3 = DYCallSDK(CGRectGetMinY, r2, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(tabUnderline));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, 2.5));
    return r1;
}

// [0x441558..0x4415e0] // Refs: UIImage
DYVal hook_or_fn_0x441558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x4415d4;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 64) goto label_0x4415d4;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x4415d0;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x4415d0: ;
label_0x4415d4: ;
    return (DYVal)DYVal();
}

// [0x4415e0..0x441620]
DYVal hook_or_fn_0x4415e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x28), @selector(miniAvatarIV));
    r2 = DYMsg(r1, @selector(setImage:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x4420fc..0x442168]
DYVal hook_or_fn_0x4420fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x0);
    return r6;
}

// [0x442168..0x442250] // GlobalBlock struct @ 0x74c738
DYVal __global_block_invoke_0x442168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    (*DYVal(0x890260)) = /* weak */ 0;
    if (!g_data_0x890258) goto label_0x44223c;
    r1 = hook_or_fn_0x4412bc(0, 0, arg2, arg3);
    r2 = DYMsg(g_data_0x890258, @selector(windowScene));
    r3 = DYMsg(g_data_0x890258, @selector(setHidden:), 1);
    r4 = DYMsg(g_data_0x890258, @selector(setRootViewController:), 0);
    g_data_0x890258 = 0;
    r5 = DYMsg(r2, @selector(windows));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x442234;

label_0x4421f0: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x442200;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x442218;
    r9 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!(r9 & 1)) goto label_0x442230;
    if ((0 + 1) < r6) goto label_0x4421f4;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x4421f0;
    goto label_0x442234;
    r11 = DYMsg((*DYVal(v8))[0], @selector(makeKeyWindow));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x44224c;
    return r2;

label_0x44224c: ;

label_0x4421f4: ;
label_0x442200: ;
label_0x442218: ;
label_0x442230: ;
label_0x442234: ;
label_0x44223c: ;
    return (DYVal)DYVal();
}

// [0x442250..0x442270]
DYVal hook_or_fn_0x442250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(dismissSheet));
    return *(arg0 + 0x20);
}

// [0x442270..0x4422d4]
DYVal hook_or_fn_0x442270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    r5 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x4422d4..0x442304]
DYVal hook_or_fn_0x4422d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(sheetGlass));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x4425b0..0x4425d8]
DYVal hook_or_fn_0x4425b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x443414(arg0, arg1, arg2, arg3);
    return (g_data_0x890280)(arg0, arg1, g_data_0x890280, arg3);
}

// [0x4425d8..0x442608]
DYVal hook_or_fn_0x4425d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x890288)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4432bc(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x442608..0x442630]
DYVal hook_or_fn_0x442608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x443414(arg0, arg1, arg2, arg3);
    return (g_data_0x890298)(arg0, arg1, g_data_0x890298, arg3);
}

// [0x442630..0x442660]
DYVal hook_or_fn_0x442630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x8902a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4432bc(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x442660..0x44268c]
DYVal hook_or_fn_0x442660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8902b0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x442f90(arg0, arg1, arg2, arg3);
}

// [0x44268c..0x4426e8]
DYVal hook_or_fn_0x44268c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v29;
    r1 = (g_data_0x8902b8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x442f90(arg0, arg1, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r3 = DYCallSDK(dispatch_time, 0, 0xaba9500, arg2, arg3);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, &local_0x0, arg3);
    return (v29 - 0x18);
}

// [0x4426e8..0x442730]
DYVal hook_or_fn_0x4426e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg2) goto label_0x44270c;
    r1 = hook_or_fn_0x442f5c(arg0, arg1, arg2, arg3);

label_0x44270c: ;
    return (g_data_0x8902c8)(arg0, arg1, arg2, g_data_0x8902c8);
}

// [0x442730..0x442784]
DYVal hook_or_fn_0x442730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg2) goto label_0x44275c;
    r1 = hook_or_fn_0x442f5c(arg3, arg1, arg2, arg3);

label_0x44275c: ;
    r2 = (g_data_0x8902d0)(arg0, arg1, arg2, arg3);
    return arg3;
}

// [0x442784..0x4427b0]
DYVal hook_or_fn_0x442784(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x442f5c(arg0, arg1, arg2, arg3);
    return (g_data_0x8902e0)(arg0, arg1, arg2, g_data_0x8902e0);
}

// [0x4427b0..0x442810]
DYVal hook_or_fn_0x4427b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x442c1c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4427e4;
    r2 = hook_or_fn_0x442ea8(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x4427fc;

label_0x4427e4: ;
    r3 = (g_data_0x8902e8)(arg0, arg1);
    goto label_0x442800;

label_0x4427fc: ;
    return 0;

label_0x442800: ;
    return (DYVal)DYVal();
}

// [0x442810..0x442850]
DYVal hook_or_fn_0x442810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4428f4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x44283c;
    r2 = hook_or_fn_0x442b30(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x44283c;
    return r2;

label_0x44283c: ;
    return (g_data_0x8902f0)(arg0, arg1, g_data_0x8902f0);
}

// [0x442850..0x4428b0]
DYVal hook_or_fn_0x442850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x442c1c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x442884;
    r2 = hook_or_fn_0x442ea8(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x44289c;

label_0x442884: ;
    r3 = (g_data_0x890300)(arg0, arg1);
    goto label_0x4428a0;

label_0x44289c: ;
    return 0;

label_0x4428a0: ;
    return (DYVal)DYVal();
}

// [0x4428b0..0x4428f4]
DYVal hook_or_fn_0x4428b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4428f4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4428e0;
    r2 = hook_or_fn_0x442b30(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4428e0;
    return 0;

label_0x4428e0: ;
    return (g_data_0x890308)(arg0, arg1, g_data_0x890308);
}

// [0x4428f4..0x442b30] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x4428f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    if ((g_data_0x88bf05 & 1)) goto label_0x442964;
    r1 = DYCallSDK(CACurrentMediaTime, v30, arg1, arg2, arg3);
    if (d0 > d1) goto label_0x442964;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (r3) goto label_0x442964;
    r4 = hook_or_fn_0x442c1c(r2, arg1, arg2, arg3);
    if (!r4) goto label_0x44297c;

label_0x442964: ;
    if (stack_chk_guard != v8) goto label_0x442b2c;
    return 0;

label_0x44297c: ;
    r5 = DYCallSDK(CACurrentMediaTime);
    if (d0 > d1) goto label_0x442b10;
    if (!g_data_0x890258) goto label_0x4429a4;
    r6 = DYMsg(g_data_0x890258, @selector(isHidden));
    if (!r6) goto label_0x442b10;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(connectedScenes));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (!r9) goto label_0x442b24;

label_0x442a00: ;
    if ((*DYVal(v8)) == g_data_0x890000) goto label_0x442a10;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x442a10: ;
    r11 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r11);
    if (!(r12 & 1)) goto label_0x442af4;
    r13 = DYMsg(v8[0], @selector(windows));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r14) goto label_0x442ae8;

label_0x442a50: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x442a60;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x442a60: ;
    r16 = DYMsg(v8[0], @selector(isHidden));
    if ((r16 & 1)) goto label_0x442ad0;
    r17 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x442ad0;
    r18 = DYMsg(v8[0], @selector(class));
    r19 = DYCallSDK(NSStringFromClass, r18);
    r20 = DYMsg(r19, @selector(isEqualToString:), @"DIQPNoKeyWindow");
    if ((r20 & 1)) goto label_0x442b18;
    r21 = DYMsg(r19, @selector(isEqualToString:), @"DITopDropNoKeyWindow");
    if ((r21 & 1)) goto label_0x442b18;
    r22 = DYMsg(r19, @selector(isEqualToString:), @"DIWorkDataWindow");
    if ((r22 & 1)) goto label_0x442b18;
    r23 = DYMsg(r19, @selector(isEqualToString:), @"DIToolboxNoKeyWindow");
    if ((r23 & 1)) goto label_0x442b18;
    if ((0 + 1) < r14) goto label_0x442a54;
    r24 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r24) goto label_0x442a50;
    if ((0 + 1) < r9) goto label_0x442a04;
    r25 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xf0), 16);
    if (r25) goto label_0x442a00;
    goto label_0x442b24;

label_0x442b10: ;
    goto label_0x442968;
    goto label_0x442968;

label_0x442b2c: ;

label_0x442968: ;
label_0x4429a4: ;
label_0x442a04: ;
label_0x442a54: ;
label_0x442ad0: ;
label_0x442ae8: ;
label_0x442af4: ;
label_0x442b18: ;
label_0x442b24: ;
    return (DYVal)DYVal();
}

// [0x442b30..0x442c1c]
DYVal hook_or_fn_0x442b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x442bdc;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x442bdc;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x442bcc;
    r4 = DYMsg(r2, @selector(isHidden));
    if ((r4 & 1)) goto label_0x442bcc;
    r5 = DYMsg(r2, @selector(alpha));
    if (d0 > 0.05) goto label_0x442bcc;
    r6 = DYMsg(r2, @selector(bounds));
    r7 = DYMsg(r2, @selector(convertRect:toView:), r3, arg3);
    r8 = DYMsg(r3, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, v30, r3, arg3);
    if (d8 > 200) goto label_0x442bcc;
    r10 = DYCallSDK(CGRectGetHeight, r9, v30, r3, arg3);
    if (200 <= 100) goto label_0x442bf0;

label_0x442bcc: ;
    goto label_0x442be0;

label_0x442bdc: ;
    return 0;
    r11 = DYCallSDK(CGRectGetMidY, 0);
    r12 = DYMsg(r3, @selector(bounds));
    r13 = DYCallSDK(CGRectGetMidY, r12);
    goto label_0x442bd0;

label_0x442bd0: ;
label_0x442be0: ;
label_0x442bf0: ;
    return (DYVal)DYVal();
}

// [0x442c1c..0x442ea8] // Refs: UIApplication, UINavigationController, UITabBarController, UIWindowScene
DYVal hook_or_fn_0x442c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r3) goto label_0x442e78;

label_0x442c90: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x442ca4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x442ca4: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x442e60;
    r7 = DYMsg(v8[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r8) goto label_0x442e54;

label_0x442ce4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x442cf4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x442cf4: ;
    r10 = DYMsg(v8[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x442d1c;
    r11 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d9) goto label_0x442d1c;
    r12 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 == d8) goto label_0x442d28;
    if ((0 + 1) < r8) goto label_0x442ce8;
    goto label_0x442e44;

label_0x442d28: ;
    r13 = DYMsg(v8[0], @selector(rootViewController));
    if (!r13) goto label_0x442d1c;

label_0x442d40: ;
    r14 = DYMsg(r13, @selector(presentedViewController));
    if (!r14) goto label_0x442d6c;
    r15 = DYMsg(r13, @selector(presentedViewController));
    goto label_0x442db0;

label_0x442d6c: ;
    r16 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r13, r16);
    if (!(r17 & 1)) goto label_0x442d90;
    r18 = DYMsg(r13, @selector(selectedViewController));
    goto label_0x442db0;

label_0x442d90: ;
    r19 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r13, r19);
    if (!(r20 & 1)) goto label_0x442dc0;
    r21 = DYMsg(r13, @selector(topViewController));
    if (!r21) goto label_0x442d1c;
    goto label_0x442d40;
    r22 = DYMsg(r21, @selector(class));
    r23 = DYCallSDK(NSStringFromClass, r22, r19);
    r24 = DYMsg(((r23 == 0) ? DYVal(@"" ) : DYVal(r23)), @selector(containsString:), @"Search");
    if (!r24) goto label_0x442e38;
    r25 = DYMsg(((r23 == 0) ? DYVal(@"" ) : DYVal(r23)), @selector(containsString:), @"AwemeDetail");
    if ((r25 & 1)) goto label_0x442e38;
    r26 = DYMsg(((r23 == 0) ? DYVal(@"" ) : DYVal(r23)), @selector(containsString:), @"SearchDetail");
    if ((r26 & 1)) goto label_0x442e38;
    r27 = DYMsg(((r23 == 0) ? DYVal(@"" ) : DYVal(r23)), @selector(containsString:), @"DetailTableViewController");
    if (!r27) goto label_0x442e80;
    goto label_0x442d1c;
    r28 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r28) goto label_0x442ce4;
    if ((0 + 1) < r23) goto label_0x442c98;
    r29 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r29) goto label_0x442c90;

label_0x442e78: ;
    goto label_0x442e88;
    if (stack_chk_guard != v8) goto label_0x442ea4;
    return 0;

label_0x442ea4: ;

label_0x442c98: ;
label_0x442ce8: ;
label_0x442d1c: ;
label_0x442db0: ;
label_0x442dc0: ;
label_0x442e38: ;
label_0x442e44: ;
label_0x442e54: ;
label_0x442e60: ;
label_0x442e80: ;
label_0x442e88: ;
    return (DYVal)DYVal();
}

// [0x442ea8..0x442f5c]
DYVal hook_or_fn_0x442ea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x442f38;
    if (!arg0) goto label_0x442ef8;

label_0x442ed4: ;
    if (arg0 == arg1) goto label_0x442f40;
    r1 = DYMsg(arg0, @selector(parentViewController));
    if (r1) goto label_0x442ed4;
    r2 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r2) goto label_0x442f38;
    r3 = DYMsg(arg1, @selector(isViewLoaded));
    if (!r3) goto label_0x442f38;
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(arg1, @selector(view));
    r6 = DYMsg(r4, @selector(isDescendantOfView:), r5);
    goto label_0x442f44;

label_0x442f38: ;
    goto label_0x442f48;

label_0x442f40: ;
    return 1;

label_0x442ef8: ;
label_0x442f44: ;
label_0x442f48: ;
    return (DYVal)DYVal();
}

// [0x442f5c..0x442f90]
DYVal hook_or_fn_0x442f5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0;
    g_data_0x890268 = 0;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    g_data_0x890270 = (d0 + 0.8);
    return r1;
}

// [0x442f90..0x44323c] // Refs: AWEDPlayerViewController_Merge, AWEPlayVideoViewController, NSMutableArray, UIApplication
DYVal hook_or_fn_0x442f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x443220;
    g_data_0x890268 = 0;
    if (!0x890000) goto label_0x443220;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(connectedScenes));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (!r4) goto label_0x44312c;

label_0x44303c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x443050;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x443050: ;
    r6 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x443114;
    r8 = DYMsg(v8[0], @selector(windows));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r9) goto label_0x443108;

label_0x443090: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4430a0;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x4430a0: ;
    r11 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x4430f0;
    r12 = DYMsg(v8[0], @selector(isHidden));
    if ((r12 & 1)) goto label_0x4430f0;
    r13 = DYMsg(v8[0], @selector(rootViewController));
    if (!r13) goto label_0x4430f0;
    r14 = DYMsg(v8[0], @selector(rootViewController));
    r15 = DYMsg(r1, @selector(addObject:), r14);
    if ((0 + 1) < r9) goto label_0x443094;
    r16 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r16) goto label_0x443090;
    if ((0 + 1) < r4) goto label_0x443044;
    r17 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (r17) goto label_0x44303c;
    r18 = DYMsg(r1, @selector(count));
    if (!r18) goto label_0x44321c;
    r19 = DYMsg(r1, @selector(lastObject));
    r20 = DYMsg(r1, @selector(removeLastObject));
    if (!r19) goto label_0x443214;
    if (r19 == arg0) goto label_0x443214;
    if (!@selector(naviBarComponent)) goto label_0x443178;
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, &local_0xa0, (v29 - 0xf0));
    if ((r21 & 1)) goto label_0x443190;

label_0x443178: ;
    if (!v8) goto label_0x4431ac;
    r22 = DYCallSDK(objc_opt_isKindOfClass, r19);
    if (!(r22 & 1)) goto label_0x4431ac;
    r23 = hook_or_fn_0x442ea8(r19, arg0);
    if ((r23 & 1)) goto label_0x4431ac;
    r24 = DYCallSDK(objc_opt_respondsToSelector, r19, @selector(pause));
    if (!(r24 & 1)) goto label_0x4431ac;
    r25 = DYMsg(r19, @selector(pause));
    r26 = DYMsg(r19, @selector(childViewControllers));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r27) goto label_0x443210;

label_0x4431d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4431e4;
    r28 = DYCallSDK(objc_enumerationMutation, r26);
    if ((*DYVal(v8))[0] == 0) goto label_0x4431f8;
    r29 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r27) goto label_0x4431d8;
    r30 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r30) goto label_0x4431d4;
    goto label_0x443138;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x443238;
    return arg0;

label_0x443238: ;

label_0x443044: ;
label_0x443094: ;
label_0x4430f0: ;
label_0x443108: ;
label_0x443114: ;
label_0x44312c: ;
label_0x443138: ;
label_0x443190: ;
label_0x4431ac: ;
label_0x4431d8: ;
label_0x4431e4: ;
label_0x4431f8: ;
label_0x443210: ;
label_0x443214: ;
label_0x44321c: ;
label_0x443220: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIQuickPanelSheetVC

@implementation DIQuickPanelSheetVC

// [0x441620..0x441cf0]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x110, local_0x150, local_0x1a8, local_0x228, local_0x30, local_0x58, local_0x80, local_0xe8;
    DYVal stack_chk_guard, v3, v5, v6, v7, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIQuickPanelSheetVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = hook_or_fn_0x457224(0, @selector(viewDidLoad), r2);
    r6 = DYMsg(self, @selector(setDarkMode:), r5);
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_dimView = r9;
    r10 = DYMsg(self->_dimView, @selector(setAutoresizingMask:), 18);
    r11 = DYMsg(self, @selector(darkMode));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r13 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(self->_dimView, @selector(setAlpha:), 0.0);
    r15 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissSheet));
    r16 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r15);
    r17 = DYMsg(self, @selector(view));
    r18 = DYMsg(r17, @selector(addSubview:), self->_dimView);
    r19 = DYMsg(self, @selector(view));
    r20 = DYMsg(r19, @selector(bounds));
    r21 = DYCallSDK(CGRectGetWidth, r20, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r22 = DYMsg(self, @selector(view));
    r23 = DYMsg(r22, @selector(bounds));
    r24 = DYCallSDK(CGRectGetHeight, r23, @selector(viewDidLoad), self->_dimView, @selector(dismissSheet));
    r25 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r25) goto label_0x441804;
    r26 = DYMsg(r25, @selector(safeAreaInsets));
    r27 = DYMsg(r25, @selector(safeAreaInsets));
    goto label_0x44180c;

label_0x441804: ;

label_0x44180c: ;
    self->_restingSheetFrame = ((d10 - d8) * 0.5);
    r28 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    self->_sheetGlass = r28;
    r29 = DYMsg(self->_sheetGlass, @selector(setFrame:), CGRectMake((*&(self->_restingSheetFrame)), (*&(self->_restingSheetFrame)), (*&(self->_restingSheetFrame)), (*&(self->_restingSheetFrame))));
    r30 = DYMsg(self->_sheetGlass, @selector(setClipsToBounds:), 1);
    r31 = DYMsg(self->_sheetGlass, @selector(layer));
    r32 = DYMsg(r31, @selector(setCornerRadius:), 32);
    r33 = DYMsg(self->_sheetGlass, @selector(layer));
    r34 = DYMsg(r33, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r35 = DYMsg(self, @selector(view));
    r36 = DYMsg(r35, @selector(addSubview:), self->_sheetGlass);
    r37 = DYMsg(self, @selector(applySheetGlass));
    r38 = DYMsg(self, @selector(initialPageTitle));
    r39 = DYMsg(r38, @selector(length));
    if (((r39 == 0) & 1)) goto label_0x441ad8;
    r40 = hook_or_fn_0x4c54c4(r38, self->_sheetGlass);
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x228, 16);
    if (!r41) goto label_0x441ab4;

label_0x4419b4: ;

label_0x4419b8: ;
    if ((*DYVal(v8)) == (*DYVal(r41))) goto label_0x4419c8;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x4419c8: ;
    r43 = DYMsg(v8[0], @selector(rows));
    r44 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x1a8, 16);
    if (!r44) goto label_0x441a80;

label_0x441a00: ;

label_0x441a04: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x441a14;
    r45 = DYCallSDK(objc_enumerationMutation, r43);

label_0x441a14: ;
    r46 = DYMsg(objc_getClass("DISettingsPage"), @selector(class));
    r47 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r46);
    if (!(r47 & 1)) goto label_0x441a64;
    r48 = DYMsg(v8[0], @selector(title));
    r49 = DYMsg(self, @selector(initialPageTitle));
    r50 = DYMsg(r48, @selector(isEqualToString:), r49);
    if ((r50 & 1)) goto label_0x441a88;
    if ((0 + 1) < r44) goto label_0x441a04;
    r51 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x1a8, 16);
    if (r51) goto label_0x441a00;
    goto label_0x441a94;
    if (v8[0]) goto label_0x441abc;
    if ((0 + 1) < r41) goto label_0x4419b8;
    r52 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x228, 16);
    if (r52) goto label_0x4419b4;
    goto label_0x441ad8;
    r53 = hook_or_fn_0x4c5404(v8[0], r46, &local_0x150, &local_0x228);
    if (r53) goto label_0x441b34;

label_0x441ad8: ;
    r54 = DYMsg(objc_getClass("DIQuickPanelHomeVC"), @selector(new));
    *&local_0x80 = /* weak */ self;
    r55 = DYMsg(r54, @selector(setOnRequestDismiss:), &local_0xe8);

label_0x441b34: ;
    r56 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r54);
    r57 = DYMsg(r56, @selector(setNavigationBarHidden:), 1);
    r58 = DYMsg(r56, @selector(view));
    r59 = DYMsg(r58, @selector(setTag:), 0x18511);
    r60 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r61 = DYMsg(r56, @selector(view));
    r62 = DYMsg(r61, @selector(setBackgroundColor:), r60);
    r63 = DYMsg(r56, @selector(view));
    r64 = DYMsg(r63, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r65 = DYMsg(self, @selector(addChildViewController:), r56);
    r66 = DYMsg(self->_sheetGlass, @selector(contentView));
    r67 = DYMsg(r56, @selector(view));
    r68 = DYMsg(r66, @selector(addSubview:), r67);
    r69 = DYMsg(r56, @selector(didMoveToParentViewController:), self);
    r70 = DYMsg(self, @selector(setEmbeddedNav:), r56);
    r71 = DYMsg(self->_sheetGlass, @selector(setAlpha:), 0.0);
    r72 = DYCallSDK(CGAffineTransformMakeScale, r71, r56);
    r73 = DYMsg(self->_sheetGlass, @selector(setTransform:), &local_0x80);
    r74 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x58, &local_0x30, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x441cd4;
    return;

label_0x441cd4: ;
    goto label_0x441cec;
    r75 = __Unwind_Resume(&local_0x80);

label_0x441a64: ;
label_0x441a80: ;
label_0x441a88: ;
label_0x441a94: ;
label_0x441ab4: ;
label_0x441abc: ;
label_0x441cec: ;
    return;
}

// [0x441cf0..0x441f60]
- (void)applySheetGlass {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v0, v2, v3, v30, v4, v5, w1;
    r1 = hook_or_fn_0x45a5f0(self, v30);
    if (!r1) goto label_0x441d98;
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x441d98;
    r3 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x441d98;
    r4 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r3, 0, 0);
    if (!(r4 & 1)) goto label_0x441d98;
    r5 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r3, 0);
    if (!r5) goto label_0x441d98;
    r6 = DYMsg(self, @selector(darkMode));
    if (!r6) goto label_0x441e30;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, 0, v4, v5);
    goto label_0x441e4c;

label_0x441d98: ;
    r8 = DYMsg(self, @selector(darkMode));
    r9 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r8 != 0) ? DYVal(16 ) : DYVal(11)));
    r10 = DYMsg(self, @selector(sheetGlass));
    r11 = DYMsg(r10, @selector(setEffect:), r9);
    r12 = DYMsg(self, @selector(sheetGlass));
    r13 = DYMsg(self, @selector(darkMode));
    r14 = hook_or_fn_0x45f55c(r12, r13, 0);
    r15 = DYMsg(self, @selector(sheetGlass));
    r16 = DYMsg(r15, @selector(setClipsToBounds:), 1);

label_0x441e24: ;
    return;

label_0x441e30: ;
    r17 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x441e4c: ;
    r18 = DYMsg(r15, @selector(setValue:forKey:), v0, @"tintColor");
    r19 = DYMsg(r15, @selector(setValue:forKey:), kCFBooleanTrue, @"interactive");

label_0x441e74: ;
    r20 = DYMsg(self, @selector(sheetGlass));
    r21 = DYMsg(r20, @selector(setEffect:), r15);
    r22 = DYMsg(self, @selector(sheetGlass));
    r23 = DYMsg(r22, @selector(layer));
    r24 = DYMsg(r23, @selector(setBorderWidth:), 0.65);
    r25 = DYMsg(self, @selector(darkMode));
    r26 = DYMsg(self, @selector(darkMode));
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r15, v3);
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(self, @selector(sheetGlass));
    r30 = DYMsg(r29, @selector(layer));
    r31 = DYMsg(r30, @selector(setBorderColor:), r28);
    goto label_0x441e24;
    if (w1 != 1) goto label_0x441f5c;
    r32 = DYCallSDK(objc_begin_catch, r27, r28);
    r33 = DYCallSDK(objc_end_catch, r32, r28);
    goto label_0x441e74;

label_0x441f5c: ;
    r34 = __Unwind_Resume();
    return;
}

// [0x441f60..0x441fdc]
- (void)dismissSheet {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = hook_or_fn_0x4412bc(self);
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(endEditing:), 1);
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x8, __global_block_0x442168, v5, v6);
    return;
}

// [0x441fdc..0x441fe8]
- (id)dimView {
    return self->_dimView;
}

// [0x441fe8..0x442014]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x442014..0x442020]
- (id)sheetGlass {
    return self->_sheetGlass;
}

// [0x442020..0x44204c]
- (void)setSheetGlass:(id)sheetGlass {
    self->_sheetGlass = sheetGlass;
    return;
}

// [0x44204c..0x442058]
- (id)embeddedNav {
    return self->_embeddedNav;
}

// [0x442058..0x442084]
- (void)setEmbeddedNav:(id)embeddedNav {
    self->_embeddedNav = embeddedNav;
    return;
}

// [0x442084..0x442090]
- (BOOL)darkMode {
    return self->_darkMode;
}

// [0x442090..0x44209c]
- (void)setDarkMode:(BOOL)darkMode {
    self->_darkMode = darkMode;
    return;
}

// [0x44209c..0x4420a8]
- (CGRect)restingSheetFrame {
    return self->_restingSheetFrame;
}

// [0x4420a8..0x4420b4]
- (void)setRestingSheetFrame:(CGRect)restingSheetFrame {
    self->_restingSheetFrame = restingSheetFrame;
    return;
}

// [0x4420b4..0x4420c0]
- (id)initialPageTitle {
    return self->_initialPageTitle;
}

// [0x4420c0..0x4420cc]
- (void)setInitialPageTitle:(id)initialPageTitle {
    self->_initialPageTitle = initialPageTitle;
    return;
}


@end
