// ============================================================================
//  DKShareCircleGlassView.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKShareCircleGlassView : DKGlassFlexView
//  Layout    : Binary Class @ 0x87fff8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 102 helper/hook funcs
//  Pref Keys : DYInsSharePanelGlass, DYInsSharePanelGlassClear
//  Class Refs: AWEIMShareImpl.ShareAdditionTextView, AWEIMShareInputEmoticonToolBarView, AWESharePanelContainerViewController, AWESharePanelFunctionCell, AWESharePanelViewController, CAShapeLayer, CATransaction, CommentLongPressPanelNormalBaseCell (+26 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x00d9bc..0x00d9e4] // Keys: DYInsSharePanelGlass
DYVal hook_or_fn_0x00d9bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x00d9dc;
    return DKPrefBool(@"DYInsSharePanelGlass", arg1, arg2, arg3);

label_0x00d9dc: ;
    return v0;
}

// [0x00d9e4..0x00da8c]
DYVal hook_or_fn_0x00d9e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    if (!arg0) goto label_0x00da7c;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = hook_or_fn_0x00da8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x00da7c;
    r3 = DYMsg(arg0, @selector(effect));
    if (r3) goto label_0x00da78;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd80, arg2, arg3);
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x00da7c;
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd80, kCFBooleanTrue, 1);
    r7 = hook_or_fn_0x00db40(arg1, &local_0x8, kCFBooleanTrue, 1);

label_0x00da78: ;
    return arg0;

label_0x00da7c: ;
    return (DYVal)DYVal();
}

// [0x00da8c..0x00dad0]
DYVal hook_or_fn_0x00da8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0;
    r1 = DYCallSDK(CGRectGetWidth, arg0, arg1, arg2, arg3);
    if (d0 >= 8) goto label_0x00dab8;
    goto label_0x00dac8;
    r2 = DYCallSDK(CGRectGetHeight, 0, arg1, arg2, arg3);

label_0x00dac8: ;
    return v0;

label_0x00dab8: ;
    return (DYVal)DYVal();
}

// [0x00dad0..0x00db40]
DYVal hook_or_fn_0x00dad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(superview));
    if (!r1) goto label_0x00db2c;
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x00db2c;
    if (g_data_0x88c320) goto label_0x00db1c;
    r3 = hook_or_fn_0x00dc1c(arg0[0x20], arg1, arg2, arg3);

label_0x00db1c: ;
    r4 = hook_or_fn_0x00dcb4();
    r5 = DYMsg(arg0[0x20], @selector(setOverrideUserInterfaceStyle:), ((r4 != 0) ? DYVal(0 ) : DYVal(r3)));
    r6 = hook_or_fn_0x00dcdc(arg0[0x20], r4, r3);

label_0x00db2c: ;
    return DYCallSDK(objc_setAssociatedObject, arg0[0x20], 0x88bd80, 0, 1);
}

// [0x00db40..0x00dc08] // Refs: UIView
DYVal hook_or_fn_0x00db40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x00db78;
    r2 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), arg1);
    goto label_0x00dbf8;

label_0x00db78: ;
    r3 = DYMsg(arg0, @selector(transitionCoordinator));
    if (!r3) goto label_0x00dbdc;
    r4 = DYMsg(r3, @selector(isAnimated));
    if (!r4) goto label_0x00dbdc;
    r5 = DYMsg(r3, @selector(animateAlongsideTransition:completion:), &local_0x8, 0);
    if ((r5 & 1)) goto label_0x00dbf4;

label_0x00dbdc: ;
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, arg1, 0, v5, v6);
    return arg0;

label_0x00dbf4: ;
label_0x00dbf8: ;
    return (DYVal)DYVal();
}

// [0x00dc08..0x00dc0c]
DYVal hook_or_fn_0x00dc08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x00dc0c..0x00dc1c]
DYVal hook_or_fn_0x00dc0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
}

// [0x00dc1c..0x00dcb4]
DYVal hook_or_fn_0x00dc1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(window));
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(r2, @selector(traitCollection));
    r4 = DYMsg(r3, @selector(userInterfaceStyle));
    if (((r4 == 0) ? DYVal(g_data_0x88c320 ) : DYVal(r4))) goto label_0x00dc9c;
    r5 = DYMsg(arg0, @selector(traitCollection));
    r6 = DYMsg(r5, @selector(userInterfaceStyle));

label_0x00dc9c: ;
    return ((r6 > 1) ? r6 : (0 + 1));
}

// [0x00dcb4..0x00dcdc] // Keys: DYInsSharePanelGlassClear
DYVal hook_or_fn_0x00dcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x00dcd4;
    return DKPrefBool(@"DYInsSharePanelGlassClear", arg1, arg2, arg3);

label_0x00dcd4: ;
    return v0;
}

// [0x00dcdc..0x00dda4] // Refs: NSNumber, UIGlassEffect
DYVal hook_or_fn_0x00dcdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), arg1);
    r2 = hook_or_fn_0x00dda4(arg0, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(setTintColor:), r2);
    r4 = DYMsg(r1, @selector(setInteractive:), 1);
    r5 = DYMsg(arg0, @selector(setEffect:), r1);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd81, r6, 1);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), arg2);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd82, r8, 1);
    return arg0;
}

// [0x00dda4..0x00de14]
DYVal hook_or_fn_0x00dda4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd83, arg2, arg3);
    if (!r1) goto label_0x00dde4;
    goto label_0x00de04;

label_0x00dde4: ;
    if (!arg1) goto label_0x00de00;
    r2 = hook_or_fn_0x02c874(r1);
    goto label_0x00de04;

label_0x00de00: ;
    return 0;

label_0x00de04: ;
    return (DYVal)DYVal();
}

// [0x00e17c..0x00e1b8]
DYVal hook_or_fn_0x00e17c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c330)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x00e1b0;
    return hook_or_fn_0x0122b0(arg0, 26, 0, 0);

label_0x00e1b0: ;
    return v0;
}

// [0x00e1b8..0x00e1f4]
DYVal hook_or_fn_0x00e1b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c338)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x00e1ec;
    return hook_or_fn_0x0122b0(arg0, 26, 0, 0);

label_0x00e1ec: ;
    return v0;
}

// [0x00e1f4..0x00e25c]
DYVal hook_or_fn_0x00e1f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88c340)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x00e248;
    return r2;

label_0x00e248: ;
    return hook_or_fn_0x012a3c(arg0);
}

// [0x00e25c..0x00e314] // Refs: AWESharePanelContainerViewController
DYVal hook_or_fn_0x00e25c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x88c350)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(parentViewController));
    if (!r2) goto label_0x00e2d4;

label_0x00e294: ;
    if (g_data_0x88c440) goto label_0x00e2a8;
    g_data_0x88c440 = DYCallSDK(objc_getClass, "AWESharePanelContainerViewController");
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"));
    if ((r3 & 1)) goto label_0x00e2d4;
    r4 = DYMsg(r2, @selector(parentViewController));
    if (r4) goto label_0x00e294;

label_0x00e2d4: ;
    if (g_data_0x88c440) goto label_0x00e2e8;
    g_data_0x88c440 = DYCallSDK(objc_getClass, "AWESharePanelContainerViewController");
    r5 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"));
    if (!(r5 & 1)) goto label_0x00e308;
    r6 = hook_or_fn_0x038560(r5, 26, 0, 0);
    if (!r6) goto label_0x00e308;
    r7 = hook_or_fn_0x0122b0(r4, 26, 0, 0);

label_0x00e308: ;
    return r4;

label_0x00e2a8: ;
label_0x00e2e8: ;
    return (DYVal)DYVal();
}

// [0x00e314..0x00e3cc] // Refs: AWESharePanelContainerViewController
DYVal hook_or_fn_0x00e314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x88c358)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(parentViewController));
    if (!r2) goto label_0x00e38c;

label_0x00e34c: ;
    if (g_data_0x88c440) goto label_0x00e360;
    g_data_0x88c440 = DYCallSDK(objc_getClass, "AWESharePanelContainerViewController");
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"));
    if ((r3 & 1)) goto label_0x00e38c;
    r4 = DYMsg(r2, @selector(parentViewController));
    if (r4) goto label_0x00e34c;

label_0x00e38c: ;
    if (g_data_0x88c440) goto label_0x00e3a0;
    g_data_0x88c440 = DYCallSDK(objc_getClass, "AWESharePanelContainerViewController");
    r5 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(objc_getClass, "AWESharePanelContainerViewController"));
    if (!(r5 & 1)) goto label_0x00e3c0;
    r6 = hook_or_fn_0x038560(r5, 26, 0, 0);
    if (!r6) goto label_0x00e3c0;
    r7 = hook_or_fn_0x0122b0(r4, 26, 0, 0);

label_0x00e3c0: ;
    return r4;

label_0x00e360: ;
label_0x00e3a0: ;
    return (DYVal)DYVal();
}

// [0x00e3cc..0x00e41c]
DYVal hook_or_fn_0x00e3cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c368)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x00e414;
    r3 = DYMsg(arg0, @selector(imageView));
    r4 = hook_or_fn_0x011eac(r3, arg1, arg2, arg3);
    return r3;

label_0x00e414: ;
    return v0;
}

// [0x00e41c..0x00e4d0]
DYVal hook_or_fn_0x00e41c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x88c370)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00e460;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00e4c8;
    return hook_or_fn_0x012068(arg0, 26, 0, 0);

label_0x00e460: ;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9c);
    if (!r4) goto label_0x00e484;
    goto label_0x00e4b4;

label_0x00e484: ;
    r5 = DYMsg(arg0, @selector(imageView));
    r6 = DYCallSDK(objc_getAssociatedObject, r5, 0x88bd9b);
    if (!r6) goto label_0x00e4c8;

label_0x00e4b4: ;
    return hook_or_fn_0x011d0c(arg0);

label_0x00e4c8: ;
    return v0;
}

// [0x00e4d0..0x00e514]
DYVal hook_or_fn_0x00e4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88c378)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x00e50c;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00e50c;
    return hook_or_fn_0x012068(arg0, 26, 0, 0);

label_0x00e50c: ;
    return v0;
}

// [0x00e514..0x00e57c]
DYVal hook_or_fn_0x00e514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x00d9bc(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x00e54c;
    r2 = DYMsg(arg0, @selector(imageView));
    r3 = hook_or_fn_0x011eac(r2, arg1, arg2, arg3);

label_0x00e54c: ;
    return (g_data_0x88c380)(arg0, arg1, arg2);
    r4 = hook_or_fn_0x00d9bc(arg0, arg1, arg2);
    if (!r4) goto label_0x00e570;
    r5 = hook_or_fn_0x038560(r4, 26, 0, 0);
    if (!r5) goto label_0x00e570;
    r6 = hook_or_fn_0x012068(arg0, 26, 0, 0);

label_0x00e570: ;
    return arg2;
}

// [0x00e57c..0x00e5b8]
DYVal hook_or_fn_0x00e57c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c388)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00e5a8;
    return r2;

label_0x00e5a8: ;
    return hook_or_fn_0x011d0c(arg0);
}

// [0x00e5b8..0x00e638]
DYVal hook_or_fn_0x00e5b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (!r1) goto label_0x00e61c;
    r2 = hook_or_fn_0x00d9bc(r1, 0x88bd9b, arg2, arg3);
    if (!r2) goto label_0x00e61c;
    r3 = DYMsg(r1, @selector(setNativeImage:), arg2);
    r4 = hook_or_fn_0x0117d4(arg2, 0x88bd9b, arg2, arg3);
    r5 = DYMsg(r1, @selector(setInstalledImage:), r4);

label_0x00e61c: ;
    return (g_data_0x88c398)(arg0, arg1, r4);
    return r4;
}

// [0x00e638..0x00e6c0] // Refs: UIColor
DYVal hook_or_fn_0x00e638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (!r1) goto label_0x00e6a4;
    r2 = hook_or_fn_0x00d9bc(r1, 0x88bd9b, arg2, arg3);
    if (!r2) goto label_0x00e6a4;
    r3 = DYMsg(r1, @selector(setNativeColor:), arg2);
    r4 = hook_or_fn_0x00eba0(arg2, 0x88bd9b, arg2, arg3);
    if (!r4) goto label_0x00e69c;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(r1, @selector(setInstalledColor:), r5);

label_0x00e6a4: ;
    return (g_data_0x88c3a0)(arg0, arg1, r5);
    return r5;

label_0x00e69c: ;
    return (DYVal)DYVal();
}

// [0x00e6c0..0x00e748]
DYVal hook_or_fn_0x00e6c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x88c3b0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00e710;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00e740;
    r4 = hook_or_fn_0x00f3d4(arg0, 26, 0, 0);
    r5 = hook_or_fn_0x0107b8(arg0, r4, 0, 0);
    return r4;

label_0x00e710: ;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd89);
    if (!r6) goto label_0x00e740;
    return hook_or_fn_0x011598(arg0, 0x88bd89);

label_0x00e740: ;
    return v0;
}

// [0x00e748..0x00e7f4] // Refs: UIColor
DYVal hook_or_fn_0x00e748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x00d9bc(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x00e7dc;
    r2 = hook_or_fn_0x00f3d4(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x00e7dc;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x00e7dc;
    r5 = hook_or_fn_0x00eba0(arg2, r3, arg2, arg3);
    if (!r5) goto label_0x00e7dc;
    r6 = hook_or_fn_0x00f894(arg0, 0x88bd8a, 0x88bd8b, arg3);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = (g_data_0x88c3b8)(arg0, arg1, r7, arg3);
    goto label_0x00e7e8;

label_0x00e7dc: ;
    return (g_data_0x88c3b8)(arg0, arg1, arg2);

label_0x00e7e8: ;
    return arg2;
}

// [0x00e7f4..0x00e838]
DYVal hook_or_fn_0x00e7f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88c3c8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x011798(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x00e830;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00e830;
    return hook_or_fn_0x00ec54(arg0, 26, 0, 0);

label_0x00e830: ;
    return v0;
}

// [0x00e838..0x00e87c]
DYVal hook_or_fn_0x00e838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88c3d0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x011798(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x00e874;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00e874;
    return hook_or_fn_0x00ec54(arg0, 26, 0, 0);

label_0x00e874: ;
    return v0;
}

// [0x00e87c..0x00e8ec]
DYVal hook_or_fn_0x00e87c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c3d8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x011798(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x00e8d0;
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(window));
    if (!r4) goto label_0x00e8d8;

label_0x00e8d0: ;
    return v0;

label_0x00e8d8: ;
    return hook_or_fn_0x00fb80(arg0);
}

// [0x00e8ec..0x00e97c]
DYVal hook_or_fn_0x00e8ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x88c3e8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00e944;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00e974;
    r4 = hook_or_fn_0x00ebd0(arg0, 26, 0, 0);
    if (!r4) goto label_0x00e938;
    r5 = hook_or_fn_0x00ec54(r4, 26, 0, 0);

label_0x00e938: ;
    return r4;

label_0x00e944: ;
    r6 = DYCallSDK(objc_getAssociatedObject, r4, 0x88bd8e);
    if (!r6) goto label_0x00e974;
    return hook_or_fn_0x0115d0(r4, 0x88bd8e);

label_0x00e974: ;
    return v0;
}

// [0x00e97c..0x00e9b8]
DYVal hook_or_fn_0x00e97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88c3f0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00e9a8;
    return r2;

label_0x00e9a8: ;
    return hook_or_fn_0x0115d0(arg0);
}

// [0x00e9b8..0x00ea1c]
DYVal hook_or_fn_0x00e9b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x00d9bc(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x00ea00;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd96, arg2, arg3);
    if (!arg2) goto label_0x00ea00;
    if (!r2) goto label_0x00ea00;
    goto label_0x00ea04;

label_0x00ea00: ;

label_0x00ea04: ;
    return (g_data_0x88c400)(arg0, arg1);
    return arg2;
}

// [0x00ea1c..0x00eac4]
DYVal hook_or_fn_0x00ea1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = (g_data_0x88c408)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd96, arg2, arg3);
    if (!r2) goto label_0x00ea94;
    r3 = hook_or_fn_0x00d9bc(r2, 0x88bd96, arg2, arg3);
    if (!r3) goto label_0x00ea94;
    r4 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r4) goto label_0x00ea94;
    r5 = hook_or_fn_0x00ebd0(arg0, 26, 0, 0);
    if (!r5) goto label_0x00ea9c;
    r6 = hook_or_fn_0x00ec54(r5, 26, 0, 0);
    goto label_0x00eab8;

label_0x00ea94: ;
    return v0;

label_0x00ea9c: ;
    r7 = hook_or_fn_0x00f3d4(arg0);
    r8 = hook_or_fn_0x00f44c(arg0, r7);

label_0x00eab8: ;
    return r5;
}

// [0x00eac4..0x00eba0] // Refs: UIColor
DYVal hook_or_fn_0x00eac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x00d9bc(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x00eb88;
    r2 = hook_or_fn_0x00eba0(arg2, arg1, arg2, arg3);
    if (!r2) goto label_0x00eb88;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd93, arg2, arg3);
    if (r3) goto label_0x00eb40;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd84, arg2, arg3);
    if (r4) goto label_0x00eb40;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd8a, arg2, arg3);
    if (!r5) goto label_0x00eb68;

label_0x00eb40: ;

label_0x00eb44: ;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    return (g_data_0x88c418)(arg0, arg1, r6);
    goto label_0x00eb94;

label_0x00eb68: ;
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd88);
    if (r7) goto label_0x00eb44;

label_0x00eb88: ;
    return (g_data_0x88c418)(arg0, arg1, arg2);

label_0x00eb94: ;
    return arg2;
}

// [0x00eba0..0x00ebd0]
DYVal hook_or_fn_0x00eba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x00ebcc;
    r1 = DYMsg(arg0, @selector(CGColor));
    r2 = DYCallSDK(CGColorGetAlpha, r1, arg1, arg2, arg3);

label_0x00ebcc: ;
    return v0;
}

// [0x00ebd0..0x00ec54] // Refs: UIViewController
DYVal hook_or_fn_0x00ebd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(nextResponder));
    if (!r1) goto label_0x00ec40;

label_0x00ec00: ;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x00ec1c;
    r4 = hook_or_fn_0x011798(r1, r2);
    if (r4) goto label_0x00ec3c;

label_0x00ec1c: ;
    r5 = DYMsg(r1, @selector(nextResponder));
    if (!r5) goto label_0x00ec40;
    goto label_0x00ec00;
    return r5;

label_0x00ec3c: ;
label_0x00ec40: ;
    return (DYVal)DYVal();
}

// [0x00ec54..0x00f3d4] // Refs: CAShapeLayer, CATransaction, NSMutableArray, UIColor
DYVal hook_or_fn_0x00ec54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal local_0x120, local_0x1a0, local_0x80, local_0xc8, local_0xd0, local_0xd8, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x00f3b8;
    r2 = hook_or_fn_0x00d9bc(r1, v30, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00ed94;
    r3 = DYMsg(g_data_0x88c308, @selector(addObject:), arg0);
    r4 = DYMsg(arg0, @selector(view));
    r5 = hook_or_fn_0x00fdb0(r4, v30, arg0, arg3);
    r6 = DYMsg(arg0, @selector(view));
    r7 = hook_or_fn_0x00dc1c(r6, v30, arg0, arg3);
    r8 = hook_or_fn_0x00fe6c(arg0, v30, arg0, arg3);
    if (r8) goto label_0x00ecf8;
    r9 = DYMsg(arg0, @selector(view));

label_0x00ecf8: ;
    r10 = hook_or_fn_0x00ff34(r9);
    if (r8) goto label_0x00ed14;

label_0x00ed14: ;
    r11 = hook_or_fn_0x010074(arg0);
    r12 = hook_or_fn_0x010080(r11, &local_0xd8, &local_0xd0, &local_0xc8);
    r13 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r14 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    if (!r10) goto label_0x00edb0;
    if (!r8) goto label_0x00edc0;
    r15 = DYMsg(r8, @selector(layer));
    r16 = DYMsg(r15, @selector(cornerRadius));
    goto label_0x00edc4;

label_0x00ed94: ;
    if (g_data_0x88bd87 != 1) goto label_0x00f3b8;
    r17 = hook_or_fn_0x00fb80(arg0);
    goto label_0x00f3b8;

label_0x00edb0: ;
    if (r15) goto label_0x00ee34;
    goto label_0x00ee44;

label_0x00edc0: ;

label_0x00edc4: ;
    r18 = DYMsg(objc_getClass("UICornerRadius"), @selector(containerConcentricRadiusWithMinimum:), v2);
    r19 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformTopRadius:bottomLeftRadius:bottomRightRadius:), r18, 0, 0);
    r20 = hook_or_fn_0x010310(r10, r19, ((r11 == 0) ? DYVal(arg0 ) : DYVal(r11)), 0);
    if (!r9) goto label_0x00ee44;
    r21 = DYMsg(r9, @selector(isHidden));
    if (!(r21 & 1)) goto label_0x00ee5c;
    r22 = hook_or_fn_0x0106a0(r9, r19, ((r11 == 0) ? DYVal(arg0 ) : DYVal(r11)), 0);

label_0x00ee44: ;
    if (!r9) goto label_0x00ee8c;
    r23 = hook_or_fn_0x010778(r9);
    goto label_0x00ee8c;

label_0x00ee5c: ;
    r24 = hook_or_fn_0x010450(r9);
    r25 = hook_or_fn_0x00f44c(r9, ((r11 == 0) ? DYVal(arg0 ) : DYVal(r11)));
    r26 = hook_or_fn_0x010310(r9, 0, ((r11 == 0) ? DYVal(arg0 ) : DYVal(r11)));
    if (r26) goto label_0x00ee94;

label_0x00ee8c: ;

label_0x00ee94: ;
    if (!r9) goto label_0x00eea8;
    r27 = hook_or_fn_0x0107b8(r9, ((r11 == 0) ? DYVal(arg0 ) : DYVal(r11)));
    r28 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r29 = DYMsg(r11, @selector(viewIfLoaded));
    r30 = hook_or_fn_0x010938(r29, r28, 0);
    if (!v0) goto label_0x00ef00;
    r31 = DYMsg(v0, @selector(isHidden));
    goto label_0x00ef04;

label_0x00ef00: ;
    r32 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x120, 16);
    if (!r32) goto label_0x00f378;

label_0x00ef34: ;

label_0x00ef38: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x00ef48;
    r33 = DYCallSDK(objc_enumerationMutation, r28);

label_0x00ef48: ;
    r34 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bd8c);
    if (!r34) goto label_0x00efb4;
    r35 = DYMsg(r34, @selector(superlayer));
    if (!r35) goto label_0x00ef94;
    goto label_0x00efd0;

label_0x00ef94: ;
    r36 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd8c, 0, 1);
    r37 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd8d, 0, 1);
    r38 = hook_or_fn_0x010a00(v8[0], 0, 0, 1);
    if (!r38) goto label_0x00f34c;

label_0x00efd0: ;
    r39 = DYMsg(r38, @selector(superlayer));
    r40 = DYMsg(r39, @selector(delegate));
    r41 = DYMsg(objc_getClass("UIView"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r40, r41);
    if (!(r42 & 1)) goto label_0x00f030;
    r43 = DYMsg(r38, @selector(superlayer));
    r44 = DYMsg(r43, @selector(delegate));
    goto label_0x00f034;

label_0x00f030: ;
    if (!0) goto label_0x00f344;
    r45 = hook_or_fn_0x010bac(r38);
    r46 = DYMsg(0, @selector(convertRect:toView:), v8[0], v3);
    r47 = DYCallSDK(CGRectInset, r46, v8[0]);
    r48 = hook_or_fn_0x00da8c(r47, v8[0]);
    if (!r48) goto label_0x00f344;
    r49 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r38, r49, v8[0]);
    if (!1) goto label_0x00f0e0;
    if (!(r50 & 1)) goto label_0x00f090;
    r51 = DYMsg(r38, @selector(fillColor));
    goto label_0x00f094;

label_0x00f090: ;
    r52 = DYMsg(v0, @selector(backgroundColor));
    r53 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd8c, r38, 1);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r52);
    r55 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd8d, r54, 1);
    r56 = DYMsg(g_data_0x88c310, @selector(addObject:), v8[0]);
    if (!(r50 & 1)) goto label_0x00f0f0;
    r57 = DYMsg(r38, @selector(setFillColor:), 0);
    goto label_0x00f0f4;

label_0x00f0f0: ;
    r58 = DYMsg(v0, @selector(setBackgroundColor:), v2);
    r59 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bd8f);
    if (!r59) goto label_0x00f158;
    r60 = DYMsg(r59, @selector(superlayer));
    if (r60) goto label_0x00f284;
    r61 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd8f, 0, 1);
    r62 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd90, 0, 1);
    r63 = DYMsg(0, @selector(layer));
    r64 = DYMsg(r63, @selector(sublayers));
    r65 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1a0, 16);
    if (!r65) goto label_0x00f248;

label_0x00f19c: ;

label_0x00f1a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x00f1b0;
    r66 = DYCallSDK(objc_enumerationMutation, r64);

label_0x00f1b0: ;
    if (v8[0] == r38) goto label_0x00f214;
    r67 = DYMsg(v8[0], @selector(isHidden));
    if ((r67 & 1)) goto label_0x00f214;
    r68 = DYMsg(v8[0], @selector(delegate));
    r69 = DYMsg(objc_getClass("UIView"), @selector(class));
    r70 = DYCallSDK(objc_opt_isKindOfClass, r68, r69);
    if ((r70 & 1)) goto label_0x00f214;
    r71 = hook_or_fn_0x010bac(v8[0], r69);
    r72 = DYCallSDK(CGRectGetHeight, r71, r69);
    if (d0 <= d8) goto label_0x00f214;
    r73 = DYCallSDK(CGRectGetWidth, r72, r69);
    if (d0 >= 200) goto label_0x00f234;
    if ((0 + 1) < r65) goto label_0x00f1a0;
    r74 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1a0, 16);
    if (r74) goto label_0x00f19c;
    goto label_0x00f238;

label_0x00f238: ;
    goto label_0x00f24c;

label_0x00f248: ;
    if (!0) goto label_0x00f294;
    r75 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd8f, 0, 1);
    r76 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bd90, kCFBooleanFalse, 1);
    r77 = DYMsg(0, @selector(isHidden));
    if ((r77 & 1)) goto label_0x00f298;
    r78 = DYMsg(0, @selector(setHidden:), 1);
    goto label_0x00f298;

label_0x00f294: ;
    r79 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bd8e);
    r80 = hook_or_fn_0x00f9c8(v8[0], 0x88bd8e, v8[0]);
    r81 = DYMsg(r80, @selector(setAutoresizingMask:), 0);
    r82 = DYMsg(r80, @selector(isHidden));
    if (0 == r82) goto label_0x00f300;
    r83 = DYMsg(r80, @selector(setHidden:), 0);

label_0x00f300: ;
    if (r79) goto label_0x00f320;
    r84 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfiguration));
    r85 = DYMsg(r80, @selector(setCornerConfiguration:), r84);
    r86 = hook_or_fn_0x010c58(r80, v8[0], 0);
    r87 = hook_or_fn_0x00d9e4(r80, ((r11 == 0) ? DYVal(arg0 ) : DYVal(r11)), 0);
    if ((0 + 1) < r32) goto label_0x00ef38;
    r88 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x120, 16);
    if (r88) goto label_0x00ef34;
    r89 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (((r20 == 0) & 1)) goto label_0x00f394;
    r90 = hook_or_fn_0x010d44(r89, ((r11 == 0) ? DYVal(arg0 ) : DYVal(r11)), &local_0x80, &local_0x120);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x00f3d0;
    return r84;

label_0x00f3d0: ;

label_0x00ee34: ;
label_0x00eea8: ;
label_0x00ef04: ;
label_0x00efb4: ;
label_0x00f034: ;
label_0x00f094: ;
label_0x00f0e0: ;
label_0x00f0f4: ;
label_0x00f158: ;
label_0x00f214: ;
label_0x00f234: ;
label_0x00f24c: ;
label_0x00f284: ;
label_0x00f298: ;
label_0x00f320: ;
label_0x00f344: ;
label_0x00f34c: ;
label_0x00f378: ;
label_0x00f394: ;
label_0x00f3b8: ;
    return (DYVal)DYVal();
}

// [0x00f3d4..0x00f44c] // Refs: UIViewController
DYVal hook_or_fn_0x00f3d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(nextResponder));
    if (!r1) goto label_0x00f438;

label_0x00f404: ;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x00f434;
    r4 = DYMsg(r1, @selector(nextResponder));
    if (!r4) goto label_0x00f438;
    goto label_0x00f404;
    return r4;

label_0x00f434: ;
label_0x00f438: ;
    return (DYVal)DYVal();
}

// [0x00f44c..0x00f4e4] // Refs: NSMutableArray
DYVal hook_or_fn_0x00f44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x00f4e4(arg0, r1, 0, arg3);
    r3 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x00f4c0;

label_0x00f494: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x00f4a4;
    r4 = DYCallSDK(objc_enumerationMutation, r1);
    r5 = hook_or_fn_0x00f614((*DYVal(v8))[0], arg1);
    if ((0 + 1) < r3) goto label_0x00f498;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x00f494;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x00f4e0;
    return arg0;

label_0x00f4e0: ;

label_0x00f498: ;
label_0x00f4a4: ;
label_0x00f4c0: ;
    return (DYVal)DYVal();
}

// [0x00f4e4..0x00f614] // Refs: UIControl
DYVal hook_or_fn_0x00f4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x00f5b0;
    if (arg2 > 8) goto label_0x00f5b0;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectGetHeight, r1, arg1, arg2, v30);
    if (d0 <= 36) goto label_0x00f580;
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x00f578;

label_0x00f548: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4042000000000000)))) goto label_0x00f558;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x00f4e4((*DYVal(v8))[0], arg1, (arg2 + 1));
    if ((0 + 1) < r4) goto label_0x00f54c;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x00f548;
    goto label_0x00f5b0;
    r8 = DYMsg(arg0, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, arg1, &local_0x0, &local_0x48);
    r10 = DYMsg(r9, @selector(containsString:), @"ShareAdditionTextButton");
    if (!(r10 & 1)) goto label_0x00f5c8;
    r11 = DYMsg(arg1, @selector(addObject:), arg0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x00f610;
    return arg0;
    r12 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12, arg0, &local_0x48);
    if (!(r13 & 1)) goto label_0x00f608;
    r14 = hook_or_fn_0x00fa4c(arg0, r12, arg0, &local_0x48);
    r15 = DYMsg(r14, @selector(containsString:), @"发送");
    if (!(r15 & 1)) goto label_0x00f52c;
    goto label_0x00f5ac;
    goto label_0x00f528;

label_0x00f610: ;

label_0x00f528: ;
label_0x00f52c: ;
label_0x00f54c: ;
label_0x00f558: ;
label_0x00f578: ;
label_0x00f580: ;
label_0x00f5ac: ;
label_0x00f5b0: ;
label_0x00f5c8: ;
label_0x00f608: ;
    return (DYVal)DYVal();
}

// [0x00f614..0x00f894] // Refs: NSNumber, UIColor, UICornerConfiguration, UICornerRadius
DYVal hook_or_fn_0x00f614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v2, v3, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x00f888;
    r1 = hook_or_fn_0x00f894(arg0, 0x88bd84, 0x88bd85, arg3);
    r2 = DYMsg(arg0, @selector(backgroundColor));
    if (!r2) goto label_0x00f698;
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYCallSDK(CGColorGetAlpha, r3, 0x88bd84, 0x88bd85, arg3);
    if (d0 <= 0.01) goto label_0x00f698;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(arg0, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(arg0, @selector(setOpaque:), 0);
    r8 = hook_or_fn_0x00f9c8(arg0, 0x88bd7f, arg0, arg3);
    r9 = DYMsg(arg0, @selector(layer));
    r10 = DYMsg(r9, @selector(cornerRadius));
    r11 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd86, arg0, arg3);
    if (!r11) goto label_0x00f704;
    r12 = DYMsg(r11, @selector(doubleValue));
    if (8 == d8) goto label_0x00f770;

label_0x00f704: ;
    r13 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), v2);
    r14 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformRadius:), r13);
    r15 = DYMsg(r8, @selector(setCornerConfiguration:), r14);
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd86, r16, 1);

label_0x00f770: ;
    r18 = DYMsg(g_data_0x88c318, @selector(addObject:), arg0);
    r19 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd84, arg0);
    r20 = hook_or_fn_0x00fa4c(arg0, 0x88bd84, arg0);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r19, r21, arg0);
    if (!(r22 & 1)) goto label_0x00f7b8;
    r23 = hook_or_fn_0x00eba0(r19, r21, arg0);
    if ((r23 & 1)) goto label_0x00f7d8;

label_0x00f7b8: ;
    r24 = DYMsg(r20, @selector(containsString:), @"发送");
    if (!r24) goto label_0x00f844;
    r25 = DYMsg(r20, @selector(containsString:), @"建群");
    if ((r25 & 1)) goto label_0x00f844;

label_0x00f7d8: ;
    r26 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r19, r26);
    if (!(r27 & 1)) goto label_0x00f800;
    r28 = hook_or_fn_0x00eba0(r19, r26);
    if (!r28) goto label_0x00f800;
    goto label_0x00f830;

label_0x00f800: ;
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x00f830: ;
    r30 = DYCallSDK(objc_setAssociatedObject, r8, 0x88bd83, r29, 1);
    r31 = DYMsg(r8, @selector(frame));
    r32 = DYMsg(arg0, @selector(bounds));
    r33 = DYCallSDK(CGRectEqualToRect, r32, 0x88bd83, r29, 1);
    if ((r33 & 1)) goto label_0x00f860;
    r34 = DYMsg(arg0, @selector(bounds));
    r35 = DYMsg(r8, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r36 = hook_or_fn_0x00faf0(arg0, r8, r29, 1);
    r37 = hook_or_fn_0x00d9e4(r8, arg1, r29, 1);

label_0x00f888: ;
    return arg0;

label_0x00f698: ;
label_0x00f844: ;
label_0x00f860: ;
    return (DYVal)DYVal();
}

// [0x00f894..0x00f9c8] // Refs: NSNull, NSNumber
DYVal hook_or_fn_0x00f894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    double d8 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, arg1, arg2, v30);
    r2 = DYMsg(arg0, @selector(backgroundColor));
    if (!r1) goto label_0x00f8f8;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r1 != r3) goto label_0x00f9b4;

label_0x00f8f8: ;
    r4 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r1 == r4) goto label_0x00f934;
    if (r2) goto label_0x00f958;
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x00f960;

label_0x00f934: ;
    if (!r2) goto label_0x00f9b0;
    r6 = DYMsg(r2, @selector(CGColor));
    r7 = DYCallSDK(CGColorGetAlpha, r6);
    if (d8 <= 0.01) goto label_0x00f9b4;

label_0x00f958: ;
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, arg1, r2, 1);
    if (!0) goto label_0x00f970;
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, arg2, r2, 1);
    if (r9) goto label_0x00f9b4;
    r10 = DYMsg(arg0, @selector(isOpaque));
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r10);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, arg2, r11, 1);
    return arg0;

label_0x00f960: ;
label_0x00f970: ;
label_0x00f9b0: ;
label_0x00f9b4: ;
    return (DYVal)DYVal();
}

// [0x00f9c8..0x00fa4c]
DYVal hook_or_fn_0x00f9c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    if (r1) goto label_0x00fa30;
    r2 = hook_or_fn_0x00fb4c(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(setFlexSourceView:), arg2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, arg1, r2, 1);
    r5 = DYMsg(g_data_0x88c2e0, @selector(addObject:), r2);
    g_data_0x88bd87 = 1;
    return r2;

label_0x00fa30: ;
    return (DYVal)DYVal();
}

// [0x00fa4c..0x00faf0]
DYVal hook_or_fn_0x00fa4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(currentTitle), arg2, arg3);
    if (!(r1 & 1)) goto label_0x00fa8c;
    r2 = DYMsg(arg0, @selector(currentTitle));
    goto label_0x00fa90;

label_0x00fa8c: ;
    r3 = DYMsg(0, @selector(length));
    if (!r3) goto label_0x00faa4;
    goto label_0x00fad8;

label_0x00faa4: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(accessibilityLabel));
    if (!(r4 & 1)) goto label_0x00fad8;
    r5 = DYMsg(arg0, @selector(accessibilityLabel));
    return ((r5 == 0) ? DYVal(@"" ) : DYVal(r5));

label_0x00fa90: ;
label_0x00fad8: ;
    return (DYVal)DYVal();
}

// [0x00faf0..0x00fb4c]
DYVal hook_or_fn_0x00faf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(firstObject));
    if (r2 == arg1) goto label_0x00fb3c;
    r3 = DYMsg(arg0, @selector(insertSubview:atIndex:), arg1, 0);
    return arg0;

label_0x00fb3c: ;
    return (DYVal)DYVal();
}

// [0x00fb4c..0x00fb80] // Refs: DKGlassFlexView
DYVal hook_or_fn_0x00fb4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("DKGlassFlexView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setAlpha:), 1);
    r4 = DYMsg(r1, @selector(setAutoresizingMask:), 18);
    return r1;
}

// [0x00fb80..0x00fdb0] // Refs: NSMutableArray
DYVal hook_or_fn_0x00fb80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x60, local_0xa8, local_0xb0, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v26, v27, v29, v30, v8;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x00fbfc;
    r2 = hook_or_fn_0x00fe6c(arg0, v30, arg2, arg3);
    if (r2) goto label_0x00fbd4;
    r3 = DYMsg(arg0, @selector(view));

label_0x00fbd4: ;
    r4 = hook_or_fn_0x00ff34(r3);
    r5 = hook_or_fn_0x010778(r4);
    if (r2) goto label_0x00fbf8;

label_0x00fbfc: ;
    r6 = hook_or_fn_0x010074(arg0);
    r7 = hook_or_fn_0x010080(r6, &local_0xb8, &local_0xb0, &local_0xa8);
    if (!r3) goto label_0x00fcb4;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = hook_or_fn_0x00f4e4(r3, r8, 0, &local_0xa8);
    r10 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r10) goto label_0x00fca4;

label_0x00fc70: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x00fc80;
    r11 = DYCallSDK(objc_enumerationMutation, r8);

label_0x00fc80: ;
    r12 = hook_or_fn_0x011540(v8[0]);
    if ((0 + 1) < r10) goto label_0x00fc74;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r13) goto label_0x00fc70;
    r14 = hook_or_fn_0x0106a0(r3, &local_0x60, (v29 - 0xe0));

label_0x00fcb4: ;
    if (!v26) goto label_0x00fcc0;
    r15 = hook_or_fn_0x010778(v26);

label_0x00fcc0: ;
    if (!v27) goto label_0x00fcd0;
    r16 = hook_or_fn_0x011598(v27);

label_0x00fcd0: ;
    r17 = DYMsg(g_data_0x88c310, @selector(allObjects));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xc0, 16);
    if (!r18) goto label_0x00fd70;

label_0x00fd04: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x00fd14;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = DYMsg(r6, @selector(viewIfLoaded));
    if (!r20) goto label_0x00fd50;
    r21 = DYMsg(r6, @selector(view));
    r22 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), r21);
    if (!r22) goto label_0x00fd58;

label_0x00fd50: ;
    r23 = hook_or_fn_0x0115d0((*DYVal(v8))[0]);
    if ((0 + 1) < r18) goto label_0x00fd08;
    r24 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xc0, 16);
    if (r24) goto label_0x00fd04;
    r25 = DYMsg(g_data_0x88c308, @selector(removeObject:), (0 + 1));
    if (stack_chk_guard != 0x88c000) goto label_0x00fdac;
    return (0 + 1);

label_0x00fdac: ;

label_0x00fbf8: ;
label_0x00fc74: ;
label_0x00fca4: ;
label_0x00fd08: ;
label_0x00fd14: ;
label_0x00fd58: ;
label_0x00fd70: ;
    return (DYVal)DYVal();
}

// [0x00fdb0..0x00fe6c] // Refs: NSArray, UITraitUserInterfaceStyle
DYVal hook_or_fn_0x00fdb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0, @selector(window));
    r2 = DYMsg(r1, @selector(windowScene));
    if (!r2) goto label_0x00fe54;
    if (r2 == (*DYVal(0x88b8b8))) goto label_0x00fe54;
    (*DYVal(0x88b8b8)) = /* weak */ r2;
    r3 = DYMsg(objc_getClass("UITraitUserInterfaceStyle"), @selector(class));
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r5 = DYMsg(r2, @selector(registerForTraitChanges:withHandler:), r4, __global_block_0x011510);
    if (stack_chk_guard != stack_chk_guard) goto label_0x00fe68;
    return r2;

label_0x00fe68: ;

label_0x00fe54: ;
    return (DYVal)DYVal();
}

// [0x00fe6c..0x00ff34] // Refs: DUXVisualEffectView
DYVal hook_or_fn_0x00fe6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!DYCallSDK(NSClassFromString, @"DUXVisualEffectView")) goto label_0x00ff08;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x00ff08;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x00ff00;

label_0x00fed0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x00fee0;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"DUXVisualEffectView"));
    if ((r6 & 1)) goto label_0x00ff10;
    if ((0 + 1) < r4) goto label_0x00fed4;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x00fed0;

label_0x00ff00: ;
    goto label_0x00ff14;

label_0x00ff08: ;
    goto label_0x00ff18;
    if (stack_chk_guard != v8) goto label_0x00ff30;
    return 0;

label_0x00ff30: ;

label_0x00fed4: ;
label_0x00fee0: ;
label_0x00ff10: ;
label_0x00ff14: ;
label_0x00ff18: ;
    return (DYVal)DYVal();
}

// [0x00ff34..0x010074] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x00ff34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00ff70;
    r3 = DYMsg(arg0, @selector(contentView));
    goto label_0x00ff78;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x010044;

label_0x00ffa4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x00ffb4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bd88);
    if (r7) goto label_0x01004c;
    r8 = hook_or_fn_0x011480((*DYVal(v8))[0], 0x88bd88);
    if (!r8) goto label_0x010030;
    r9 = DYMsg((*DYVal(v8))[0], @selector(backgroundColor));
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = hook_or_fn_0x011124(r10, 0x88bd88);
    if (!r11) goto label_0x010030;
    r12 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r13 = DYCallSDK(CGRectGetWidth, r12, 0x88bd88);
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, 0x88bd88);
    if (d0 > d9) goto label_0x010030;
    r16 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16, 0x88bd88);
    r18 = DYMsg(arg0, @selector(bounds));
    r19 = DYCallSDK(CGRectGetHeight, r18, 0x88bd88);
    if (d0 <= d9) goto label_0x01004c;
    if ((0 + 1) < r5) goto label_0x00ffa8;
    r20 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r20) goto label_0x00ffa4;

label_0x010044: ;
    goto label_0x010050;
    if (stack_chk_guard != v8) goto label_0x010070;
    return 0;

label_0x010070: ;

label_0x00ff70: ;
label_0x00ff78: ;
label_0x00ffa8: ;
label_0x00ffb4: ;
label_0x010030: ;
label_0x01004c: ;
label_0x010050: ;
    return (DYVal)DYVal();
}

// [0x010074..0x010080]
DYVal hook_or_fn_0x010074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02c784(arg0, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelCollectionViewController", arg2, arg3);
}

// [0x010080..0x010310] // Refs: AWEIMShareInputEmoticonToolBarView
DYVal hook_or_fn_0x010080(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    *arg1 = 0;
    *arg2 = 0;
    *arg3 = 0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x0102f4;
    r2 = hook_or_fn_0x011434(r1, arg1, arg2, arg3);
    if (g_data_0x88c438) goto label_0x0100e0;
    g_data_0x88c438 = DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView");
    r3 = DYMsg(arg0, @selector(view));
    r4 = DYMsg(r3, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r5) goto label_0x0101a8;

label_0x01012c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x01013c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x01013c: ;
    if (!r2) goto label_0x010160;
    if (0) goto label_0x010160;
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r2);
    if (!(r7 & 1)) goto label_0x010184;

label_0x010160: ;
    if (!DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView")) goto label_0x01018c;

label_0x010164: ;
    if ((*DYVal(arg3))) goto label_0x01018c;
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView"));
    if (!(r8 & 1)) goto label_0x01018c;
    *arg3 = v8[0];
    goto label_0x01018c;

label_0x010184: ;
    if (DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView")) goto label_0x010164;
    if ((0 + 1) < r5) goto label_0x010130;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r9) goto label_0x01012c;
    goto label_0x0101ac;

label_0x0101a8: ;
    *arg1 = 0;
    r10 = DYMsg(arg0, @selector(view));
    r11 = DYMsg(r10, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r12) goto label_0x0102e8;

label_0x010200: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x010210;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    if ((*DYVal(v8))[0] == 0) goto label_0x0102c4;
    if ((*DYVal(v8))[0] == (*DYVal(arg3))) goto label_0x0102c4;
    r14 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bd88);
    if (r14) goto label_0x0102dc;
    if (!0) goto label_0x0102c4;
    r15 = hook_or_fn_0x011480((*DYVal(v8))[0], 0x88bd88);
    if (!r15) goto label_0x0102c4;
    r16 = DYMsg((*DYVal(v8))[0], @selector(backgroundColor));
    r17 = DYMsg(r16, @selector(CGColor));
    r18 = hook_or_fn_0x011124(r17, 0x88bd88);
    if (!r18) goto label_0x0102c4;
    r19 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r20 = DYCallSDK(CGRectGetMinY, r19, 0x88bd88);
    r21 = DYMsg(0, @selector(frame));
    r22 = DYCallSDK(CGRectGetMinY, r21, 0x88bd88);
    if (d8 > (d0 + d9)) goto label_0x0102c4;
    r23 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r24 = DYCallSDK(CGRectGetMaxY, r23, 0x88bd88);
    r25 = DYMsg(0, @selector(frame));
    r26 = DYCallSDK(CGRectGetMaxY, r25, 0x88bd88);
    if (d8 > ((d0 + d9) + d10)) goto label_0x0102c4;
    r27 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r28 = DYCallSDK(CGRectGetWidth, r27, 0x88bd88);
    r29 = DYMsg(0, @selector(frame));
    r30 = DYCallSDK(CGRectGetWidth, r29, 0x88bd88);
    if (d8 <= (((d0 + d9) + d10) + d10)) goto label_0x0102dc;
    if ((0 + 1) < r12) goto label_0x010204;
    r31 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r31) goto label_0x010200;
    goto label_0x0102e8;
    *arg2 = (*DYVal(v8))[0];
    if (stack_chk_guard != arg2) goto label_0x01030c;
    return arg0;

label_0x01030c: ;

label_0x0100e0: ;
label_0x010130: ;
label_0x01018c: ;
label_0x0101ac: ;
label_0x010204: ;
label_0x010210: ;
label_0x0102c4: ;
label_0x0102dc: ;
label_0x0102e8: ;
label_0x0102f4: ;
    return (DYVal)DYVal();
}

// [0x010310..0x010450] // Refs: UIColor
DYVal hook_or_fn_0x010310(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x010434;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd88, arg2, v30);
    if (r1) goto label_0x010378;
    r2 = DYMsg(arg0, @selector(backgroundColor));
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = hook_or_fn_0x011124(r3, 0x88bd88, arg2, v30);
    if (!r4) goto label_0x010434;

label_0x010378: ;
    r5 = hook_or_fn_0x00f894(arg0, 0x88bd88, 0x88bd91);
    r6 = DYMsg(arg0, @selector(backgroundColor));
    r7 = hook_or_fn_0x00eba0(r6, 0x88bd88, 0x88bd91);
    if (!r7) goto label_0x0103bc;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(arg0, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(arg0, @selector(setOpaque:), 0);
    r11 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd92, 0);
    r12 = hook_or_fn_0x00f9c8(arg0, 0x88bd92, arg0);
    if (!arg1) goto label_0x010404;
    if (r11) goto label_0x010404;
    r13 = DYMsg(r12, @selector(setCornerConfiguration:), arg1);
    r14 = DYMsg(r12, @selector(frame));
    r15 = DYMsg(arg0, @selector(bounds));
    r16 = DYCallSDK(CGRectEqualToRect, r15, 0x88bd92, arg1);
    if ((r16 & 1)) goto label_0x010420;
    r17 = DYMsg(arg0, @selector(bounds));
    r18 = DYMsg(r12, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r19 = hook_or_fn_0x00faf0(arg0, r12, arg1);
    r20 = hook_or_fn_0x00d9e4(r12, arg2, arg1);
    goto label_0x010438;

label_0x010434: ;
    return 0;

label_0x0103bc: ;
label_0x010404: ;
label_0x010420: ;
label_0x010438: ;
    return (DYVal)DYVal();
}

// [0x010450..0x0106a0] // Refs: NSNumber, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x010450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x00f894(arg0, 0x88bd93, 0x88bd94, arg3);
    r2 = DYMsg(arg0, @selector(backgroundColor));
    r3 = hook_or_fn_0x00eba0(r2, 0x88bd93, 0x88bd94, arg3);
    if (!r3) goto label_0x0104b0;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(arg0, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(arg0, @selector(setOpaque:), 0);
    r7 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, 0, arg3);
    if (!(r8 & 1)) goto label_0x010548;
    r9 = DYMsg(arg0, @selector(effect));
    if (!r9) goto label_0x010524;
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd95, 0, arg3);
    if (r10) goto label_0x010524;
    r11 = DYMsg(arg0, @selector(effect));
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd95, r11, 1);

label_0x010524: ;
    r13 = DYMsg(arg0, @selector(effect));
    if (!r13) goto label_0x010544;
    r14 = DYMsg(arg0, @selector(setEffect:), 0);

label_0x010548: ;
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd96, kCFBooleanTrue, 1);
    r16 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd97, kCFBooleanTrue, 1);
    if (r16) goto label_0x010664;
    r17 = hook_or_fn_0x0113e8(arg0, 0x88bd97, kCFBooleanTrue, 1);
    r18 = DYMsg(r17, @selector(subviews));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r19) goto label_0x010610;

label_0x0105b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0105c0;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r22 = DYCallSDK(CGRectGetHeight, r21);
    if (d0 <= d8) goto label_0x0105fc;
    r23 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r24 = DYCallSDK(CGRectGetWidth, r23);
    if (d0 < 200) goto label_0x0105fc;
    r25 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r26 = DYCallSDK(CGRectGetMinY, r25);
    if (d0 > d10) goto label_0x010618;
    if ((0 + 1) < r19) goto label_0x0105b4;
    r27 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r27) goto label_0x0105b0;

label_0x010610: ;
    goto label_0x01061c;
    if (!0) goto label_0x01066c;
    r28 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd97, 0, 1);
    r29 = DYMsg(0, @selector(isHidden));
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r29);
    r31 = DYCallSDK(objc_setAssociatedObject, 0, 0x88bd98, r30, 1);
    r32 = DYMsg(0, @selector(setHidden:), 1);
    r33 = hook_or_fn_0x0113e8(arg0, 0x88bd98, 1, 1);
    r34 = DYMsg(r33, @selector(setOpaque:), 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x01069c;
    return arg0;

label_0x01069c: ;

label_0x0104b0: ;
label_0x010544: ;
label_0x0105b4: ;
label_0x0105c0: ;
label_0x0105fc: ;
label_0x010618: ;
label_0x01061c: ;
label_0x010664: ;
label_0x01066c: ;
    return (DYVal)DYVal();
}

// [0x0106a0..0x010778] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x0106a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd97, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bd98, arg2, arg3);
    if (!r1) goto label_0x0106f4;
    if (!r2) goto label_0x0106f4;
    r3 = DYMsg(r2, @selector(boolValue));
    r4 = DYMsg(r1, @selector(setHidden:), r3);

label_0x0106f4: ;
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd97, 0, 1);
    r6 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bd98, 0, 1);
    r7 = hook_or_fn_0x011300(arg0, 0x88bd99, 0, 1);
    r8 = hook_or_fn_0x01134c(arg0, 0x88bd93, 0x88bd94, 1);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd96, 0, 1);
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd95, 0, 1);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd95, 0, 1);
    if (!r10) goto label_0x010768;
    r12 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, arg0, r12, 0, 1);
    if (!(r13 & 1)) goto label_0x010768;
    r14 = DYMsg(arg0, @selector(setEffect:), r10);
    return arg0;

label_0x010768: ;
    return (DYVal)DYVal();
}

// [0x010778..0x0107b8]
DYVal hook_or_fn_0x010778(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x0107b4;
    r1 = hook_or_fn_0x011300(arg0, 0x88bd92, arg2, arg3);
    r2 = hook_or_fn_0x01134c(arg0, 0x88bd88, 0x88bd91, arg3);
    return arg0;

label_0x0107b4: ;
    return v0;
}

// [0x0107b8..0x010938]
DYVal hook_or_fn_0x0107b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x01090c;
    r1 = hook_or_fn_0x0111fc(arg0, 0, v30, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(inputControlBar), v30, arg3);
    if (!(r2 & 1)) goto label_0x010810;
    r3 = DYMsg(arg0, @selector(inputControlBar));
    if (r3) goto label_0x0108a4;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x010894;

label_0x01083c: ;
    if ((*DYVal(v8)) == @selector(handleSegmentViewLayout:)) goto label_0x01084c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7);
    if (d0 > d9) goto label_0x010880;
    r9 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9);
    r11 = DYMsg(arg0, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11);
    if (d0 > d11) goto label_0x01089c;
    if ((0 + 1) < r5) goto label_0x010840;
    r13 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x01083c;

label_0x010894: ;
    goto label_0x0108a0;
    if (!0) goto label_0x010908;
    r14 = DYMsg(0, @selector(bounds));
    r15 = hook_or_fn_0x00da8c(r14);
    if (!r15) goto label_0x010908;
    r16 = DYMsg(0, @selector(setOpaque:), 0);
    r17 = hook_or_fn_0x00f9c8(arg0, 0x88bd89, 0);
    r18 = DYMsg(r17, @selector(frame));
    r19 = DYMsg(0, @selector(bounds));
    r20 = DYCallSDK(CGRectEqualToRect, r19, 0x88bd89, 0);
    if ((r20 & 1)) goto label_0x0108f4;
    r21 = DYMsg(0, @selector(bounds));
    r22 = DYMsg(r17, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r23 = hook_or_fn_0x00faf0(0, r17, 0);
    r24 = hook_or_fn_0x00d9e4(r17, arg1, 0);
    if (stack_chk_guard != v8) goto label_0x010934;
    return v30;

label_0x010934: ;

label_0x010810: ;
label_0x010840: ;
label_0x01084c: ;
label_0x010880: ;
label_0x01089c: ;
label_0x0108a0: ;
label_0x0108a4: ;
label_0x0108f4: ;
label_0x010908: ;
label_0x01090c: ;
    return (DYVal)DYVal();
}

// [0x010938..0x010a00] // Refs: CommentLongPressPanelNormalBaseCell
DYVal hook_or_fn_0x010938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x0109e4;
    if (arg2 > 8) goto label_0x0109e4;
    if (g_data_0x88b8c0) goto label_0x01097c;
    g_data_0x88b8c0 = DYCallSDK(objc_getClass, "CommentLongPressPanelNormalBaseCell");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "CommentLongPressPanelNormalBaseCell"), arg2, v30);
    if (!(r1 & 1)) goto label_0x010994;
    r2 = DYMsg(arg1, @selector(addObject:), arg0);
    goto label_0x0109e4;
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x0109e0;

label_0x0109b0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0109c0;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x010938((*DYVal(v8))[0], arg1, (arg2 + 1));
    if ((0 + 1) < r4) goto label_0x0109b4;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x0109b0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0109fc;
    return arg0;

label_0x0109fc: ;

label_0x01097c: ;
label_0x010994: ;
label_0x0109b4: ;
label_0x0109c0: ;
label_0x0109e0: ;
label_0x0109e4: ;
    return (DYVal)DYVal();
}

// [0x010a00..0x010bac] // Refs: CAShapeLayer, UIView
DYVal hook_or_fn_0x010a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v29, v8;
    if (!arg0) goto label_0x010b8c;
    if (arg1 > 3) goto label_0x010b8c;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(sublayers));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r3) goto label_0x010b08;

label_0x010a78: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x010a88;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x010a88: ;
    r5 = DYMsg(v8[0], @selector(delegate));
    r6 = DYMsg(objc_getClass("UIView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if ((r7 & 1)) goto label_0x010af0;
    r8 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x010ad0;
    r10 = DYMsg(v8[0], @selector(fillColor));
    goto label_0x010ad8;

label_0x010ad0: ;
    r11 = DYMsg(v8[0], @selector(backgroundColor));

label_0x010ad8: ;
    r12 = hook_or_fn_0x011124();
    if (!r12) goto label_0x010af0;
    r13 = hook_or_fn_0x010bac(v8[0]);
    r14 = hook_or_fn_0x00da8c(r13);
    if ((r14 & 1)) goto label_0x010b78;
    if ((0 + 1) < r3) goto label_0x010a7c;
    r15 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r15) goto label_0x010a78;
    r16 = DYMsg(arg0, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r17) goto label_0x010b70;

label_0x010b30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x010b40;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x010a00((*DYVal(v8))[0], (arg1 + 1));
    if (r19) goto label_0x010b84;
    if ((0 + 1) < r17) goto label_0x010b34;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r20) goto label_0x010b30;

label_0x010b70: ;
    goto label_0x010b88;
    goto label_0x010b88;

label_0x010b84: ;
    if (stack_chk_guard != v8) goto label_0x010ba8;
    return v0;

label_0x010ba8: ;

label_0x010a7c: ;
label_0x010af0: ;
label_0x010b08: ;
label_0x010b34: ;
label_0x010b40: ;
label_0x010b78: ;
label_0x010b88: ;
label_0x010b8c: ;
    return (DYVal)DYVal();
}

// [0x010bac..0x010c58] // Refs: CAShapeLayer
DYVal hook_or_fn_0x010bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x010be8;
    r3 = DYMsg(arg0, @selector(path));
    if (!r3) goto label_0x010be8;
    r4 = DYCallSDK(CGPathIsEmpty, r3, r1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x010c10;
    r5 = DYMsg(arg0, @selector(frame));
    return arg0;

label_0x010c10: ;
    r6 = DYCallSDK(CGPathGetBoundingBox, r3);
    r7 = DYMsg(arg0, @selector(frame));
    r8 = DYCallSDK(CGRectGetMinX, r7);
    r9 = DYMsg(arg0, @selector(bounds));
    r10 = DYCallSDK(CGRectGetMinX, r9);
    r11 = DYMsg(arg0, @selector(frame));
    r12 = DYCallSDK(CGRectGetMinY, r11);
    r13 = DYMsg(arg0, @selector(bounds));
    r14 = DYCallSDK(CGRectGetMinY, r13);
    r15 = DYCallSDK(CGRectOffset, r14);
    goto label_0x010bec;

label_0x010be8: ;
label_0x010bec: ;
    return (DYVal)DYVal();
}

// [0x010c58..0x010d44]
DYVal hook_or_fn_0x010c58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x010d30;
    if (!arg1) goto label_0x010d30;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = hook_or_fn_0x00da8c(r1, arg1, arg2, v30);
    r3 = DYMsg(arg0, @selector(frame));
    r4 = DYCallSDK(CGRectEqualToRect, r3, arg1, arg2, v30);
    if ((r4 & 1)) goto label_0x010ca8;
    r5 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x010ca8: ;
    r6 = DYMsg(arg2, @selector(superview));
    r7 = DYMsg(arg0, @selector(superview));
    if (r6 == arg1) goto label_0x010ce8;
    if (r7 == arg1) goto label_0x010cf8;
    r8 = DYMsg(arg1, @selector(insertSubview:atIndex:), arg0, 0);
    goto label_0x010cf8;

label_0x010ce8: ;
    if (r7 == arg1) goto label_0x010cf8;
    r9 = DYMsg(arg1, @selector(insertSubview:belowSubview:), arg0, arg2);

label_0x010cf8: ;
    if ((r2 & 1)) goto label_0x010d30;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = hook_or_fn_0x00da8c(r10);
    if (!r11) goto label_0x010d30;
    r12 = DYMsg(arg0, @selector(effect));
    if (!r12) goto label_0x010d30;
    r13 = DYMsg(arg0, @selector(setEffect:), 0);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd80, 0, 1);
    return arg0;

label_0x010d30: ;
    return (DYVal)DYVal();
}

// [0x010d44..0x010e94]
DYVal hook_or_fn_0x010d44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x30, local_0x70, local_0xb8;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x010e7c;
    g_data_0x88c320 = arg0;
    r1 = hook_or_fn_0x00dcb4(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88c300, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xc8), 16);
    if (!r3) goto label_0x010de0;

label_0x010da8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x010db8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x010db8: ;
    r5 = hook_or_fn_0x010e94(v8[0], r1, arg0);
    if ((0 + 1) < r3) goto label_0x010dac;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xc8), 16);
    if (r6) goto label_0x010da8;
    r7 = DYMsg(g_data_0x88c2e0, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (!r8) goto label_0x010e48;

label_0x010e10: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x010e20;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x010e20: ;
    r10 = hook_or_fn_0x010f00(v8[0], r1, arg0);
    if ((r10 & 1)) goto label_0x010e50;
    if ((0 + 1) < r8) goto label_0x010e14;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb8, 16);
    if (r11) goto label_0x010e10;
    goto label_0x010e7c;
    r12 = hook_or_fn_0x00db40(0, &local_0x0, &local_0x30, &local_0xb8);
    if (stack_chk_guard != &hook_or_fn_0x011078) goto label_0x010e90;
    return r12;

label_0x010e90: ;

label_0x010dac: ;
label_0x010de0: ;
label_0x010e14: ;
label_0x010e48: ;
label_0x010e50: ;
label_0x010e7c: ;
    return (DYVal)DYVal();
}

// [0x010e94..0x010f00] // Refs: NSNumber
DYVal hook_or_fn_0x010e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(overrideUserInterfaceStyle));
    if (r1 == ((arg1 != 0) ? DYVal(0 ) : DYVal(arg2))) goto label_0x010ec8;
    r2 = DYMsg(arg0, @selector(setOverrideUserInterfaceStyle:), ((arg1 != 0) ? DYVal(0 ) : DYVal(arg2)));

label_0x010ec8: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((arg1 != 0) ? DYVal(0 ) : DYVal(arg2)));
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9a, r3, 1);
    return arg0;
}

// [0x010f00..0x011078] // Refs: UIGlassEffect
DYVal hook_or_fn_0x010f00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(overrideUserInterfaceStyle));
    if (r1 != ((arg1 != 0) ? DYVal(0 ) : DYVal(arg2))) goto label_0x011020;
    r2 = DYMsg(arg0, @selector(effect));
    r3 = DYMsg(objc_getClass("UIGlassEffect"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x011028;
    r5 = DYMsg(arg0, @selector(effect));
    if (!r5) goto label_0x01102c;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd81, arg2, v30);
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd82, arg2, v30);
    if (!r6) goto label_0x011048;
    r8 = DYMsg(r6, @selector(boolValue));
    if (arg1 != r8) goto label_0x01104c;
    if (!r7) goto label_0x01104c;
    r9 = DYMsg(r7, @selector(integerValue));
    if (r9 != arg2) goto label_0x01104c;
    r10 = DYMsg(r5, @selector(isInteractive));
    if (!r10) goto label_0x01104c;
    r11 = hook_or_fn_0x00dda4(arg0, arg1, arg2, v30);
    r12 = DYMsg(r5, @selector(tintColor));
    if (r12 == r11) goto label_0x011068;
    r13 = DYMsg(r5, @selector(tintColor));
    r14 = DYMsg(r13, @selector(isEqual:), r11);
    goto label_0x01106c;

label_0x011020: ;
    goto label_0x011058;

label_0x01102c: ;
    r15 = DYMsg(arg0, @selector(effect));
    goto label_0x011054;

label_0x011048: ;
    return 1;

label_0x011068: ;
    goto label_0x01104c;

label_0x011028: ;
label_0x01104c: ;
label_0x011054: ;
label_0x011058: ;
label_0x01106c: ;
    return (DYVal)DYVal();
}

// [0x011078..0x011124]
DYVal hook_or_fn_0x011078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88c2e0, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x01110c;

label_0x0110b4: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x0110c4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(setOverrideUserInterfaceStyle:), ((arg0[0x28] != 0) ? DYVal(0 ) : DYVal(arg0[0x20])));
    r5 = DYMsg((*DYVal(v8))[0], @selector(effect));
    if (!r5) goto label_0x0110f8;
    r6 = hook_or_fn_0x010f00((*DYVal(v8))[0], arg0[0x28], arg0[0x20]);
    if (!r6) goto label_0x0110f8;
    r7 = hook_or_fn_0x00dcdc((*DYVal(v8))[0], arg0[0x28], arg0[0x20]);
    if ((0 + 1) < r2) goto label_0x0110b8;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x0110b4;
    if (stack_chk_guard != arg0[0x28]) goto label_0x011120;
    return r1;

label_0x011120: ;

label_0x0110b8: ;
label_0x0110c4: ;
label_0x0110f8: ;
label_0x01110c: ;
    return (DYVal)DYVal();
}

// [0x011124..0x0111fc]
DYVal hook_or_fn_0x011124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    double d0 = 0.0;
    if (!arg0) goto label_0x0111f8;
    r1 = DYCallSDK(CGColorGetAlpha, arg0, arg1, arg2, arg3);
    if (d0 <= 0.99) goto label_0x011154;

label_0x01114c: ;
    goto label_0x0111f0;

label_0x011154: ;
    r2 = DYCallSDK(CGColorGetNumberOfComponents, arg0);
    r3 = DYCallSDK(CGColorGetComponents, arg0);
    if (!r3) goto label_0x0111f0;
    if (r2 < 4) goto label_0x01117c;
    goto label_0x011190;

label_0x01117c: ;
    if (r2 < 2) goto label_0x01114c;

label_0x011190: ;
    if (d0 <= 0.001) goto label_0x0111dc;
    goto label_0x0111e0;

label_0x0111dc: ;

label_0x0111e0: ;

label_0x0111f0: ;

label_0x0111f8: ;
    return v0;
}

// [0x0111fc..0x011300] // Refs: UIColor, UIControl, UIImageView, UILabel
DYVal hook_or_fn_0x0111fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x0112e8;
    if (arg1 > 4) goto label_0x0112e8;
    r1 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if ((r2 & 1)) goto label_0x0112e8;
    r3 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if ((r4 & 1)) goto label_0x0112e8;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, v30, arg3);
    if ((r6 & 1)) goto label_0x0112e8;
    r7 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, v30, arg3);
    if ((r8 & 1)) goto label_0x0112e8;
    r9 = DYMsg(arg0, @selector(backgroundColor));
    r10 = hook_or_fn_0x00eba0(r9, r7, v30, arg3);
    if (!r10) goto label_0x011298;
    r11 = hook_or_fn_0x00f894(arg0, 0x88bd8a, 0x88bd8b, arg3);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(arg0, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(arg0, @selector(setOpaque:), 0);
    r15 = DYMsg(arg0, @selector(subviews));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r16) goto label_0x0112e4;

label_0x0112b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0112c4;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = hook_or_fn_0x0111fc((*DYVal(v8))[0], (arg1 + 1));
    if ((0 + 1) < r16) goto label_0x0112b8;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r19) goto label_0x0112b4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0112fc;
    return arg0;

label_0x0112fc: ;

label_0x011298: ;
label_0x0112b8: ;
label_0x0112c4: ;
label_0x0112e4: ;
label_0x0112e8: ;
    return (DYVal)DYVal();
}

// [0x011300..0x01134c]
DYVal hook_or_fn_0x011300(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYMsg(g_data_0x88c2e0, @selector(removeObject:), r1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, arg1, 0, 1);
    return r1;
}

// [0x01134c..0x0113e8] // Refs: NSNull
DYVal hook_or_fn_0x01134c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0113d8;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, arg2, arg2, arg3);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, arg1, 0, 1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, arg2, 0, 1);
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r6 = DYMsg(arg0, @selector(setBackgroundColor:), ((r1 == r5) ? DYVal(0 ) : DYVal(r1)));
    if (!r2) goto label_0x0113d4;
    r7 = DYMsg(r2, @selector(boolValue));
    r8 = DYMsg(arg0, @selector(setOpaque:), r7);
    return arg0;

label_0x0113d4: ;
label_0x0113d8: ;
    return (DYVal)DYVal();
}

// [0x0113e8..0x011434] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x0113e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x01141c;
    r3 = DYMsg(arg0, @selector(contentView));
    goto label_0x011424;
    return arg0;

label_0x01141c: ;
label_0x011424: ;
    return (DYVal)DYVal();
}

// [0x011434..0x011480]
DYVal hook_or_fn_0x011434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88c428 != -1) goto label_0x011468;

label_0x011450: ;
    return g_data_0x88c420;

label_0x011468: ;
    r1 = DYCallSDK(dispatch_once, 0x88c428, __global_block_0x0114ec);
    goto label_0x011450;
    return (DYVal)DYVal();
}

// [0x011480..0x0114ec] // Refs: UIControl, UIImageView, UILabel, UIScrollView
DYVal hook_or_fn_0x011480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0114c8;
    r3 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x0114c8;
    r5 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x0114c8;
    r7 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x0114dc;

label_0x0114c8: ;
    return arg0;
    r9 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9);
    goto label_0x0114cc;

label_0x0114cc: ;
label_0x0114dc: ;
    return (DYVal)DYVal();
}

// [0x0114ec..0x011510] // GlobalBlock struct @ 0x739628 | Refs: AWEIMShareImpl.ShareAdditionTextView
DYVal __global_block_invoke_0x0114ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88c420 = DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareAdditionTextView");
    return DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareAdditionTextView");
}

// [0x011510..0x011540] // GlobalBlock struct @ 0x739648
DYVal __global_block_invoke_0x011510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(userInterfaceStyle));
    r3 = hook_or_fn_0x010d44(r2, arg1, arg2, arg3);
    return r1;
}

// [0x011540..0x011598]
DYVal hook_or_fn_0x011540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!arg0) goto label_0x011594;
    r1 = hook_or_fn_0x011300(arg0, 0x88bd7f, arg2, arg3);
    r2 = hook_or_fn_0x01134c(arg0, 0x88bd84, 0x88bd85, arg3);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd86, 0, 1);
    r4 = DYMsg(g_data_0x88c318, @selector(removeObject:), arg0);
    return arg0;

label_0x011594: ;
    return v0;
}

// [0x011598..0x0115d0]
DYVal hook_or_fn_0x011598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x0115cc;
    r1 = hook_or_fn_0x011300(arg0, 0x88bd89, arg2, arg3);
    r2 = hook_or_fn_0x0116e0(arg0, 0, arg2, arg3);
    return arg0;

label_0x0115cc: ;
    return v0;
}

// [0x0115d0..0x0116e0] // Refs: CAShapeLayer
DYVal hook_or_fn_0x0115d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0, v2;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd8c, arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd8d, arg2, arg3);
    if (!r1) goto label_0x011648;
    if (!r2) goto label_0x011648;
    r3 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, arg2, arg3);
    r5 = DYMsg(r2, @selector(CGColor));
    if (!(r4 & 1)) goto label_0x011644;
    r6 = DYMsg(r1, @selector(setFillColor:), r5);
    goto label_0x011648;

label_0x011644: ;
    r7 = DYMsg(v0, @selector(setBackgroundColor:), v2);
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd8f);
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd90);
    if (!r8) goto label_0x011690;
    if (!r9) goto label_0x011690;
    r10 = DYMsg(r9, @selector(boolValue));
    r11 = DYMsg(r8, @selector(setHidden:), r10);

label_0x011690: ;
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd8f, 0, 1);
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd90, 0, 1);
    r14 = hook_or_fn_0x011300(arg0, 0x88bd8e, 0, 1);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd8c, 0, 1);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd8d, 0, 1);
    r17 = DYMsg(g_data_0x88c310, @selector(removeObject:), arg0);
    return arg0;

label_0x011648: ;
    return (DYVal)DYVal();
}

// [0x0116e0..0x011798]
DYVal hook_or_fn_0x0116e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x011780;
    if (arg1 > 4) goto label_0x011780;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd8a, v30, arg3);
    if (!r1) goto label_0x011730;
    r2 = hook_or_fn_0x01134c(arg0, 0x88bd8a, 0x88bd8b, arg3);
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x01177c;

label_0x01174c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x01175c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x0116e0((*DYVal(v8))[0], (arg1 + 1));
    if ((0 + 1) < r4) goto label_0x011750;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x01174c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x011794;
    return arg0;

label_0x011794: ;

label_0x011730: ;
label_0x011750: ;
label_0x01175c: ;
label_0x01177c: ;
label_0x011780: ;
    return (DYVal)DYVal();
}

// [0x011798..0x0117d4]
DYVal hook_or_fn_0x011798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSheet");
    return r3;
}

// [0x0117d4..0x011d0c] // Refs: UIImage
DYVal hook_or_fn_0x0117d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x44, local_0x48;
    DYVal stack_chk_guard, v0, v1, v10, v11, v15, v16, v25, v4, v5, v7, v8, w1, w2;
    if (!arg0) goto label_0x01181c;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda4, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x011828;
    goto label_0x011b20;

label_0x011828: ;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda5);
    if (!r3) goto label_0x011854;
    goto label_0x011b1c;
    r4 = DYMsg(arg0, @selector(CGImage));
    if (!r4) goto label_0x011b14;
    r5 = DYCallSDK(CGImageGetWidth, r4, 0x88bda5);
    r6 = DYCallSDK(CGImageGetHeight, r4, 0x88bda5);
    if (!r5) goto label_0x011b14;
    if (!r6) goto label_0x011b14;
    r7 = DYCallSDK(calloc, r6, 1);
    if (!r7) goto label_0x011b14;
    r8 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r7, 1);
    r9 = DYCallSDK(CGBitmapContextCreate, r7, r5, r6, 8);
    r10 = DYCallSDK(CGColorSpaceRelease, r8, r5, r6, 8);
    if (!r9) goto label_0x011b10;
    r11 = DYCallSDK(CGContextDrawImage, r9, r4, r6, 8);

label_0x011904: ;
    if (v15 == r6) goto label_0x0119c8;

label_0x011924: ;
    if (v1 == r5) goto label_0x0119bc;
    if ((((v1 >= v11) ? DYVal(0 ) : DYVal(w2)) & 1)) goto label_0x0119b0;

label_0x01194c: ;
    if (v7 == 2) goto label_0x011970;
    goto label_0x01194c;

label_0x011970: ;
    if (v5[0x3] > 5) goto label_0x0119b0;

label_0x0119b0: ;
    goto label_0x011924;

label_0x0119bc: ;
    goto label_0x011904;

label_0x0119c8: ;
    if (!v16) goto label_0x011cd0;

label_0x0119dc: ;
    if (v16 == r6) goto label_0x011a2c;

label_0x0119f4: ;
    if (r5 == v0) goto label_0x011a20;
    if ((((v0 >= v11) ? DYVal(0 ) : DYVal(w1)) & 1)) goto label_0x011a18;

label_0x011a18: ;
    goto label_0x0119f4;

label_0x011a20: ;
    goto label_0x0119dc;

label_0x011a2c: ;
    if (v10 < (v15 << 1)) goto label_0x011cd0;
    r12 = DYCallSDK(malloc);
    r13 = DYCallSDK(calloc, r6, 1);
    if (!r12) goto label_0x011b48;
    if (!r13) goto label_0x011b48;

label_0x011a84: ;
    if (0 == r6) goto label_0x011b5c;

label_0x011aa0: ;

label_0x011aa4: ;
    if (r5 == 0) goto label_0x011b00;
    if (!0) goto label_0x011ac8;
    if (!0) goto label_0x011ac8;
    if ((0 + 1) < r5) goto label_0x011ad8;

label_0x011ac8: ;
    r14 = hook_or_fn_0x00d868((r7 + (0 << 2)), &local_0x44);
    if ((r14 & 1)) goto label_0x011ae0;

label_0x011ad8: ;
    goto label_0x011aa4;

label_0x011ae0: ;
    r13[(0 + r6)] = 1;
    DYVal(1)[0] = (0 + r6);
    goto label_0x011aa0;

label_0x011b00: ;
    goto label_0x011a84;
    r15 = DYCallSDK(free, (r7 + v25));
    if (stack_chk_guard != stack_chk_guard) goto label_0x011d08;
    return arg0;

label_0x011b48: ;
    r16 = DYCallSDK(free, r12);
    r17 = DYCallSDK(free, r13);
    goto label_0x011cd0;

label_0x011b5c: ;

label_0x011b6c: ;
    if (0 >= (0 + 1)) goto label_0x011c48;
    *(v11 + ((v8[0] - v10) << 2)) = 0;

label_0x011bdc: ;
    if (0 == 32) goto label_0x011c28;
    if (r13[&local_0x48[0]]) goto label_0x011c20;
    r13[&local_0x48[0]] = 1;
    r18 = hook_or_fn_0x00d868((r7 + (r13[&local_0x48[0]] << 2)), &local_0x44);
    if (!r18) goto label_0x011c20;
    r12[(0 + 1)] = &local_0x48[0];

label_0x011c20: ;
    goto label_0x011bdc;

label_0x011c28: ;
    goto label_0x011b6c;

label_0x011c48: ;
    r19 = DYCallSDK(free, r12);
    r20 = DYCallSDK(free, r13);
    if (!(0 & 1)) goto label_0x011cd0;
    r21 = DYCallSDK(CGBitmapContextCreateImage, 1);
    if (!r21) goto label_0x011cd0;
    r22 = DYMsg(arg0, @selector(scale));
    r23 = DYMsg(arg0, @selector(imageOrientation));
    r24 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r21, r23, v4);
    r25 = DYCallSDK(CGImageRelease, r21, r21, r23);
    r26 = DYCallSDK(objc_setAssociatedObject, r24, 0x88bda4, kCFBooleanTrue, 1);

label_0x011cd0: ;
    r27 = DYCallSDK(CGContextRelease, objc_getClass("UIImage"));
    r28 = DYCallSDK(free, r7);
    if (r24 == arg0) goto label_0x011cf4;
    goto label_0x011d00;

label_0x011cf4: ;
    r29 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda4, kCFBooleanTrue, 1);
    goto label_0x011b1c;

label_0x011d08: ;

label_0x01181c: ;
label_0x011854: ;
label_0x011b10: ;
label_0x011b14: ;
label_0x011b1c: ;
label_0x011b20: ;
label_0x011d00: ;
    return (DYVal)DYVal();
}

// [0x011d0c..0x011d84]
DYVal hook_or_fn_0x011d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(imageView));
    r2 = hook_or_fn_0x011d84(r1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9c, arg2, arg3);
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = DYMsg(g_data_0x88c2e0, @selector(removeObject:), r3);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9c, 0, 1);
    r7 = DYMsg(g_data_0x88c2f0, @selector(removeObject:), arg0);
    return r3;
}

// [0x011d84..0x011eac]
DYVal hook_or_fn_0x011d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (!r1) goto label_0x011e9c;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9b, 0, 1);
    r3 = DYMsg(g_data_0x88c2f8, @selector(removeObject:), arg0);
    r4 = DYMsg(arg0, @selector(image));
    r5 = DYMsg(r1, @selector(installedImage));
    if (r4 != r5) goto label_0x011e18;
    r6 = DYMsg(r1, @selector(nativeImage));
    r7 = DYMsg(arg0, @selector(setImage:), r6);

label_0x011e18: ;
    r8 = DYMsg(arg0, @selector(backgroundColor));
    r9 = DYMsg(r1, @selector(installedColor));
    if (r8 == r9) goto label_0x011e7c;
    r10 = DYMsg(arg0, @selector(backgroundColor));
    r11 = DYMsg(r1, @selector(installedColor));
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    if ((r12 & 1)) goto label_0x011e84;
    goto label_0x011e9c;

label_0x011e84: ;
    r13 = DYMsg(r1, @selector(nativeColor));
    r14 = DYMsg(arg0, @selector(setBackgroundColor:), r13);
    return arg0;

label_0x011e7c: ;
label_0x011e9c: ;
    return (DYVal)DYVal();
}

// [0x011eac..0x012068] // Refs: DKShareCircleImageState, UIColor
DYVal hook_or_fn_0x011eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    if (!arg0) goto label_0x01205c;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (r1) goto label_0x01205c;
    r2 = DYMsg(objc_getClass("DKShareCircleImageState"), @selector(new));
    r3 = DYMsg(arg0, @selector(image));
    r4 = DYMsg(r2, @selector(setNativeImage:), r3);
    r5 = DYMsg(r2, @selector(nativeImage));
    r6 = hook_or_fn_0x0117d4(r5, 0x88bd9b, r3, arg3);
    r7 = DYMsg(r2, @selector(setInstalledImage:), r6);
    r8 = DYMsg(arg0, @selector(backgroundColor));
    r9 = DYMsg(r2, @selector(setNativeColor:), r8);
    r10 = DYMsg(r2, @selector(nativeColor));
    r11 = hook_or_fn_0x00eba0(r10, 0x88bd9b, r8, arg3);
    if (!r11) goto label_0x011f84;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x011f94;

label_0x011f84: ;
    r13 = DYMsg(r2, @selector(nativeColor));
    r14 = DYMsg(r2, @selector(setInstalledColor:), r13);
    r15 = DYMsg(arg0, @selector(image));
    r16 = DYMsg(r2, @selector(installedImage));
    if (r15 == r16) goto label_0x011ff0;
    r17 = DYMsg(r2, @selector(installedImage));
    r18 = DYMsg(arg0, @selector(setImage:), r17);

label_0x011ff0: ;
    r19 = DYMsg(arg0, @selector(backgroundColor));
    r20 = DYMsg(r2, @selector(installedColor));
    if (r19 == r20) goto label_0x012038;
    r21 = DYMsg(r2, @selector(installedColor));
    r22 = DYMsg(arg0, @selector(setBackgroundColor:), r21);

label_0x012038: ;
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9b, r2, 1);
    r24 = DYMsg(g_data_0x88c2f8, @selector(addObject:), arg0);
    g_data_0x88bd87 = 1;

label_0x01205c: ;
    return arg0;

label_0x011f94: ;
    return (DYVal)DYVal();
}

// [0x012068..0x0122b0] // Refs: DKShareCircleGlassView, NSArray, NSLayoutConstraint, UICornerConfiguration
DYVal hook_or_fn_0x012068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x48;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(arg0, @selector(imageView));
    if (!r1) goto label_0x012294;
    r2 = hook_or_fn_0x011eac(r1, v30, arg2, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9c, arg2, arg3);
    if (r3) goto label_0x012294;
    r4 = DYMsg(r1, @selector(superview));
    if (!r4) goto label_0x012290;
    r5 = DYMsg(DYMsg(objc_getClass("DKShareCircleGlassView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r6 = DYMsg(r5, @selector(setUserInteractionEnabled:), 0);
    r7 = DYMsg(r5, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r8 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfiguration));
    r9 = DYMsg(r5, @selector(setCornerConfiguration:), r8);
    r10 = DYMsg(r5, @selector(setFlexSourceView:), arg0);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9c, r5, 1);
    r12 = DYMsg(g_data_0x88c2e0, @selector(addObject:), r5);
    r13 = DYMsg(g_data_0x88c2f0, @selector(addObject:), arg0);
    r14 = DYMsg(r4, @selector(insertSubview:belowSubview:), r5, r1);
    r15 = DYMsg(r5, @selector(leadingAnchor));
    r16 = DYMsg(r1, @selector(leadingAnchor));
    r17 = DYMsg(r15, @selector(constraintEqualToAnchor:), r16);
    r18 = DYMsg(r5, @selector(topAnchor));
    r19 = DYMsg(r1, @selector(topAnchor));
    r20 = DYMsg(r18, @selector(constraintEqualToAnchor:), r19);
    r21 = DYMsg(r5, @selector(widthAnchor));
    r22 = DYMsg(r1, @selector(widthAnchor));
    r23 = DYMsg(r21, @selector(constraintEqualToAnchor:), r22);
    r24 = DYMsg(r5, @selector(heightAnchor));
    r25 = DYMsg(r1, @selector(heightAnchor));
    r26 = DYMsg(r24, @selector(constraintEqualToAnchor:), r25);
    r27 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 4);
    r28 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r27);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0122ac;
    return arg0;

label_0x0122ac: ;

label_0x012290: ;
label_0x012294: ;
    return (DYVal)DYVal();
}

// [0x0122b0..0x012938] // Refs: CATransaction, NSMutableArray, NSNumber, UIButtonConfiguration
DYVal hook_or_fn_0x0122b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v2, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x012920;
    r2 = hook_or_fn_0x00d9bc(r1, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x0122e8;
    if (!g_data_0x88bd87) goto label_0x012920;

label_0x0122e8: ;
    r3 = hook_or_fn_0x012938(arg0);
    r4 = DYMsg(r3, @selector(isViewLoaded));
    if (!r4) goto label_0x01291c;
    if (!(r2 & 1)) goto label_0x012428;
    r5 = DYMsg(g_data_0x88c2e8, @selector(addObject:), arg0);
    r6 = DYMsg(r3, @selector(view));
    r7 = hook_or_fn_0x00fdb0(r6, arg0);
    r8 = DYMsg(r3, @selector(view));
    r9 = hook_or_fn_0x00dc1c(r8, arg0);
    r10 = hook_or_fn_0x00fe6c(arg0, arg0);
    r11 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r12 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r13 = DYMsg(r3, @selector(view));
    if (r10) goto label_0x0123a4;
    r14 = DYMsg(r3, @selector(view));
    r15 = DYMsg(r13, @selector(backgroundColor));
    r16 = hook_or_fn_0x00eba0(r15, 1);
    r17 = DYCallSDK(objc_getAssociatedObject, r13, 0x88bda2, 1);
    if (!r16) goto label_0x012434;
    if (r17) goto label_0x0123fc;
    r18 = DYCallSDK(objc_setAssociatedObject, r13, 0x88bda2, r15, 1);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(r13, @selector(setBackgroundColor:), r19);
    g_data_0x88bd87 = 1;
    goto label_0x01243c;

label_0x012428: ;
    r21 = hook_or_fn_0x012a3c(arg0);
    goto label_0x01291c;
    if (!r19) goto label_0x012494;

label_0x01243c: ;
    r22 = DYCallSDK(objc_getAssociatedObject, r13, 0x88bda3);
    if (r22) goto label_0x01253c;
    r23 = DYMsg(r13, @selector(subviews));
    r24 = DYMsg(r23, @selector(firstObject));
    r25 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x01249c;

label_0x012494: ;
    goto label_0x012560;

label_0x01249c: ;
    r27 = hook_or_fn_0x00fb4c();
    r28 = DYMsg(r14, @selector(layer));
    r29 = DYMsg(r28, @selector(cornerRadius));
    r30 = DYMsg(objc_getClass("UICornerRadius"), @selector(containerConcentricRadiusWithMinimum:), v2);
    r31 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformTopRadius:bottomLeftRadius:bottomRightRadius:), r30, 0, 0);
    r32 = DYMsg(r27, @selector(setCornerConfiguration:), r31);
    r33 = DYMsg(r27, @selector(setFlexSourceView:), r13);
    r34 = DYCallSDK(objc_setAssociatedObject, r13, 0x88bda3, r27, 1);
    r35 = DYMsg(g_data_0x88c2e0, @selector(addObject:), r27);
    g_data_0x88bd87 = 1;
    r36 = DYMsg(r27, @selector(frame));
    r37 = DYMsg(r13, @selector(bounds));
    r38 = DYCallSDK(CGRectEqualToRect, r37, 0x88bda3, r27, 1);
    if ((r38 & 1)) goto label_0x012558;
    r39 = DYMsg(r13, @selector(bounds));
    r40 = DYMsg(r27, @selector(setFrame:), CGRectMake(20, d1, d2, d3));
    r41 = hook_or_fn_0x00faf0(r13, r27, r27, 1);
    if (r10) goto label_0x012570;
    r42 = hook_or_fn_0x012c0c(r3, r27, r27, 1);
    if (!r42) goto label_0x012794;
    r43 = DYCallSDK(objc_getAssociatedObject, r42, 0x88bda0, r27, 1);
    if (r43) goto label_0x012684;
    r44 = DYMsg(r42, @selector(overrideUserInterfaceStyle));
    r45 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r44);
    r46 = DYCallSDK(objc_setAssociatedObject, r42, 0x88bda0, r45, 1);
    r47 = DYMsg(r42, @selector(configuration));
    if (!r47) goto label_0x01262c;
    r48 = DYMsg(r42, @selector(configuration));
    r49 = DYCallSDK(objc_setAssociatedObject, r42, 0x88bd9d, r48, 1);

label_0x01262c: ;
    r50 = DYMsg(r42, @selector(currentImage));
    if (!r50) goto label_0x012648;
    goto label_0x012670;

label_0x012648: ;
    r51 = DYMsg(r42, @selector(imageView));
    r52 = DYMsg(r51, @selector(image));
    if (!r52) goto label_0x012684;

label_0x012670: ;
    r53 = DYCallSDK(objc_setAssociatedObject, r42, 0x88bd9e, r52, 1);
    r54 = DYMsg(g_data_0x88c300, @selector(addObject:), r42);
    r55 = hook_or_fn_0x00dcb4(r54, 0x88bd9e, r42, 1);
    r56 = DYMsg(r3, @selector(view));
    r57 = hook_or_fn_0x00dc1c(r56, 0x88bd9e, r42, 1);
    r58 = hook_or_fn_0x010e94(r42, r55, r57, 1);
    r59 = hook_or_fn_0x00dcb4(r56, r55, r57, 1);
    if (r59) goto label_0x01278c;
    r60 = DYCallSDK(objc_opt_respondsToSelector, UIButtonConfiguration, @selector(glassButtonConfiguration), r57, 1);
    if (!(r60 & 1)) goto label_0x012788;
    r61 = hook_or_fn_0x012e74(r42, @selector(glassButtonConfiguration), r57, 1);
    r62 = DYCallSDK(objc_getAssociatedObject, r42, 0x88bd9e, r57, 1);
    r63 = DYMsg(objc_getClass("UIButtonConfiguration"), @selector(glassButtonConfiguration));
    r64 = DYMsg(r63, @selector(setCornerStyle:), 4);
    r65 = DYMsg(r63, @selector(setContentInsets:), 4);
    if (!r62) goto label_0x012758;
    r66 = hook_or_fn_0x0117d4(r62, 0x88bd9e, 4, 1);
    r67 = DYMsg(r63, @selector(setImage:), r66);
    r68 = DYMsg(r42, @selector(setConfiguration:), r63);
    r69 = DYCallSDK(objc_setAssociatedObject, r42, 0x88bd9f, @(9007199261271543), 1);
    goto label_0x012794;
    r70 = hook_or_fn_0x012d30(r42, r3, @(9007199261271543), 1);
    r71 = DYMsg(r3, @selector(isViewLoaded));
    if (!r71) goto label_0x012828;
    r72 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r73 = DYMsg(r3, @selector(view));
    r74 = hook_or_fn_0x012ec4(r73, r72, 0, 1);
    r75 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r75) goto label_0x012820;

label_0x0127f4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x012804;
    r76 = DYCallSDK(objc_enumerationMutation, r72);
    r77 = hook_or_fn_0x012068((*DYVal(v8))[0]);
    if ((0 + 1) < r75) goto label_0x0127f8;
    r78 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r78) goto label_0x0127f4;
    r79 = hook_or_fn_0x012f8c(r3, &local_0x50, &local_0x10, &local_0x50);
    if (!r72) goto label_0x0128e0;
    r80 = DYMsg(r72, @selector(isHidden));
    if ((r80 & 1)) goto label_0x0128e0;
    r81 = hook_or_fn_0x010450(r72, &local_0x50, &local_0x10, &local_0x50);
    r82 = hook_or_fn_0x0113e8(r72, &local_0x50, &local_0x10, &local_0x50);
    if (!r82) goto label_0x0128cc;
    r83 = hook_or_fn_0x00f9c8(r72, 0x88bd99, r72, &local_0x50);
    r84 = DYMsg(r83, @selector(frame));
    r85 = DYMsg(r82, @selector(bounds));
    r86 = DYCallSDK(CGRectEqualToRect, r85, 0x88bd99, r72, &local_0x50);
    if ((r86 & 1)) goto label_0x0128b8;
    r87 = DYMsg(r82, @selector(bounds));
    r88 = DYMsg(r83, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r89 = hook_or_fn_0x00faf0(r82, r83, r72, &local_0x50);
    r90 = hook_or_fn_0x00d9e4(r83, r3, r72, &local_0x50);
    r91 = hook_or_fn_0x00f44c(r72, r3, r72, &local_0x50);

label_0x0128e0: ;
    if (!r78) goto label_0x0128ec;
    r92 = hook_or_fn_0x0107b8(r78, r3);
    r93 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (!r27) goto label_0x012914;
    r94 = hook_or_fn_0x010d44(r9, r3);
    r95 = hook_or_fn_0x00d9e4(r27, r3);
    if (stack_chk_guard != v8) goto label_0x012934;
    return arg0;

label_0x012934: ;

label_0x0123a4: ;
label_0x0123fc: ;
label_0x012434: ;
label_0x01253c: ;
label_0x012558: ;
label_0x012560: ;
label_0x012570: ;
label_0x012684: ;
label_0x012758: ;
label_0x012788: ;
label_0x01278c: ;
label_0x012794: ;
label_0x0127f8: ;
label_0x012804: ;
label_0x012820: ;
label_0x012828: ;
label_0x0128b8: ;
label_0x0128cc: ;
label_0x0128ec: ;
label_0x012914: ;
label_0x01291c: ;
label_0x012920: ;
    return (DYVal)DYVal();
}

// [0x012938..0x012a3c] // Refs: AWESharePanelViewController, UINavigationController
DYVal hook_or_fn_0x012938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x012a1c;
    if (g_data_0x88c430) goto label_0x01296c;
    g_data_0x88c430 = DYCallSDK(objc_getClass, "AWESharePanelViewController");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWESharePanelViewController"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x012988;
    goto label_0x012a20;

label_0x012988: ;
    r2 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2);
    if (!(r3 & 1)) goto label_0x0129c4;
    r4 = DYMsg(arg0, @selector(topViewController));
    r5 = hook_or_fn_0x012938(r4, r2);
    goto label_0x012a20;
    r6 = DYMsg(arg0, @selector(childViewControllers));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x012a18;

label_0x0129e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0129f0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x012938((*DYVal(v8))[0]);
    if (r9) goto label_0x0129bc;
    if ((0 + 1) < r7) goto label_0x0129e4;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x0129e0;

label_0x012a1c: ;
    if (stack_chk_guard != v8) goto label_0x012a38;
    return 0;

label_0x012a38: ;

label_0x01296c: ;
label_0x0129bc: ;
label_0x0129c4: ;
label_0x0129e4: ;
label_0x0129f0: ;
label_0x012a18: ;
label_0x012a20: ;
    return (DYVal)DYVal();
}

// [0x012a3c..0x012c0c]
DYVal hook_or_fn_0x012a3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x012938(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x012aac;
    r3 = hook_or_fn_0x013094(r1, v30, arg2, arg3);
    r4 = hook_or_fn_0x012c0c(r1, v30, arg2, arg3);
    r5 = hook_or_fn_0x013154(r4, v30, arg2, arg3);
    r6 = DYMsg(r1, @selector(view));
    r7 = hook_or_fn_0x013298(r6, v30, arg2, arg3);
    r8 = DYMsg(g_data_0x88c2f8, @selector(allObjects));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r9) goto label_0x012b48;

label_0x012ad8: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x012ae8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x012ae8: ;
    r11 = DYMsg(r1, @selector(view));
    if (!r11) goto label_0x012b28;
    r12 = DYMsg(r1, @selector(view));
    r13 = DYMsg(v8[0], @selector(isDescendantOfView:), r12);
    if (!r13) goto label_0x012b30;

label_0x012b28: ;
    r14 = hook_or_fn_0x011d84(v8[0]);
    if ((0 + 1) < r9) goto label_0x012adc;
    r15 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r15) goto label_0x012ad8;
    r16 = DYMsg(g_data_0x88c2f0, @selector(allObjects));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r17) goto label_0x012be0;

label_0x012b74: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x012b84;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = DYMsg(r1, @selector(view));
    if (!r19) goto label_0x012bc0;
    r20 = DYMsg(r1, @selector(view));
    r21 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), r20);
    if (!r21) goto label_0x012bc8;

label_0x012bc0: ;
    r22 = hook_or_fn_0x011d0c((*DYVal(v8))[0]);
    if ((0 + 1) < r17) goto label_0x012b78;
    r23 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r23) goto label_0x012b74;
    r24 = DYMsg(g_data_0x88c2e8, @selector(removeObject:), arg0);
    if (stack_chk_guard != 0x88c000) goto label_0x012c08;
    return arg0;

label_0x012c08: ;

label_0x012aac: ;
label_0x012adc: ;
label_0x012b30: ;
label_0x012b48: ;
label_0x012b78: ;
label_0x012b84: ;
label_0x012bc8: ;
label_0x012be0: ;
    return (DYVal)DYVal();
}

// [0x012c0c..0x012d30] // Refs: NSMutableArray, UIButton
DYVal hook_or_fn_0x012c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x012d04;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r2);
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x012d0c;
    r5 = DYMsg(r3, @selector(lastObject));
    r6 = DYMsg(r3, @selector(removeLastObject));
    r7 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, r2, arg3);
    if (!(r8 & 1)) goto label_0x012cb0;
    r9 = DYMsg(r5, @selector(accessibilityLabel));
    r10 = DYMsg(r9, @selector(isEqualToString:), @"关闭");
    if ((r10 & 1)) goto label_0x012d10;
    r11 = DYMsg(r5, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r12) goto label_0x012cf8;

label_0x012ccc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x012cdc;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg(r3, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r12) goto label_0x012cd0;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r15) goto label_0x012ccc;
    goto label_0x012c64;

label_0x012d04: ;
    goto label_0x012d14;

label_0x012d0c: ;
    if (stack_chk_guard != v8) goto label_0x012d2c;
    return 0;

label_0x012d2c: ;

label_0x012c64: ;
label_0x012cb0: ;
label_0x012cd0: ;
label_0x012cdc: ;
label_0x012cf8: ;
label_0x012d10: ;
label_0x012d14: ;
    return (DYVal)DYVal();
}

// [0x012d30..0x012e74] // Refs: UICornerConfiguration
DYVal hook_or_fn_0x012d30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9e, v30, arg3);
    if (!r1) goto label_0x012da8;
    r2 = hook_or_fn_0x0117d4(r1, 0x88bd9e, v30, arg3);
    r3 = DYMsg(arg0, @selector(configuration));
    if (!r3) goto label_0x012d9c;
    r4 = DYMsg(arg0, @selector(setConfiguration:), 0);

label_0x012d9c: ;
    r5 = DYMsg(arg0, @selector(setImage:forState:), r2, 0);

label_0x012da8: ;
    r6 = DYMsg(arg0, @selector(superview));
    if (!r6) goto label_0x012e5c;
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda1);
    if (r7) goto label_0x012e28;
    r8 = hook_or_fn_0x00fb4c(r7, 0x88bda1);
    r9 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfiguration));
    r10 = DYMsg(r8, @selector(setCornerConfiguration:), r9);
    r11 = DYMsg(r8, @selector(setFlexSourceView:), arg0);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda1, r8, 1);
    r13 = DYMsg(g_data_0x88c2e0, @selector(addObject:), r8);
    r14 = DYMsg(r8, @selector(setAutoresizingMask:), 0);
    r15 = DYMsg(arg0, @selector(frame));
    r16 = hook_or_fn_0x010c58(r8, r6, arg0, 1);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9f, 0x800730, 1);
    r18 = hook_or_fn_0x00d9e4(r8, arg1, 0x800730, 1);
    return arg0;

label_0x012e28: ;
label_0x012e5c: ;
    return (DYVal)DYVal();
}

// [0x012e74..0x012ec4]
DYVal hook_or_fn_0x012e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda1, arg2, arg3);
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYMsg(g_data_0x88c2e0, @selector(removeObject:), r1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda1, 0, 1);
    return r1;
}

// [0x012ec4..0x012f8c] // Refs: AWESharePanelFunctionCell
DYVal hook_or_fn_0x012ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x012f70;
    if (arg2 > 12) goto label_0x012f70;
    if (g_data_0x88b8c8) goto label_0x012f08;
    g_data_0x88b8c8 = DYCallSDK(objc_getClass, "AWESharePanelFunctionCell");
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWESharePanelFunctionCell"), arg2, v30);
    if (!(r1 & 1)) goto label_0x012f20;
    r2 = DYMsg(arg1, @selector(addObject:), arg0);
    goto label_0x012f70;
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x012f6c;

label_0x012f3c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x012f4c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x012ec4((*DYVal(v8))[0], arg1, (arg2 + 1));
    if ((0 + 1) < r4) goto label_0x012f40;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x012f3c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x012f88;
    return arg0;

label_0x012f88: ;

label_0x012f08: ;
label_0x012f20: ;
label_0x012f40: ;
label_0x012f4c: ;
label_0x012f6c: ;
label_0x012f70: ;
    return (DYVal)DYVal();
}

// [0x012f8c..0x013094] // Refs: AWEIMShareInputEmoticonToolBarView
DYVal hook_or_fn_0x012f8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    *arg1 = 0;
    *arg2 = 0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x01307c;
    r2 = hook_or_fn_0x011434(r1, arg1, arg2, v30);
    if (g_data_0x88c438) goto label_0x012fd8;
    g_data_0x88c438 = DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView");
    r3 = DYMsg(arg0, @selector(view));
    r4 = DYMsg(r3, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x013078;

label_0x013010: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x013020;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    if (!r2) goto label_0x013044;
    if ((*DYVal(arg1))) goto label_0x013044;
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r2);
    if (!(r7 & 1)) goto label_0x013044;
    *arg1 = (*DYVal(v8))[0];

label_0x013044: ;
    if (!DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView")) goto label_0x013064;
    if ((*DYVal(arg2))) goto label_0x013064;
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(objc_getClass, "AWEIMShareInputEmoticonToolBarView"));
    if (!(r8 & 1)) goto label_0x013064;
    *arg2 = (*DYVal(v8))[0];
    if ((0 + 1) < r5) goto label_0x013014;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x013010;
    if (stack_chk_guard != (*DYVal(arg2))) goto label_0x013090;
    return arg0;

label_0x013090: ;

label_0x012fd8: ;
label_0x013014: ;
label_0x013020: ;
label_0x013064: ;
label_0x013078: ;
label_0x01307c: ;
    return (DYVal)DYVal();
}

// [0x013094..0x013154] // Refs: NSMutableArray
DYVal hook_or_fn_0x013094(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48, local_0x50, local_0x58;
    DYVal stack_chk_guard, v19, v20, v8;
    r1 = hook_or_fn_0x012f8c(arg0, &local_0x50, &local_0x48, arg3);
    if (!v19) goto label_0x01312c;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = hook_or_fn_0x00f4e4(v19, r2, 0, arg3);
    r4 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r4) goto label_0x01311c;

label_0x0130f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x013100;
    r5 = DYCallSDK(objc_enumerationMutation, r2);
    r6 = hook_or_fn_0x011540((*DYVal(v8))[0]);
    if ((0 + 1) < r4) goto label_0x0130f4;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r7) goto label_0x0130f0;
    r8 = hook_or_fn_0x0106a0(v19, &local_0x0, &local_0x58);

label_0x01312c: ;
    if (!v20) goto label_0x013138;
    r9 = hook_or_fn_0x011598(v20);
    if (stack_chk_guard != v8) goto label_0x013150;
    return v19;

label_0x013150: ;

label_0x0130f4: ;
label_0x013100: ;
label_0x01311c: ;
label_0x013138: ;
    return (DYVal)DYVal();
}

// [0x013154..0x013298]
DYVal hook_or_fn_0x013154(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    if (!arg0) goto label_0x013254;
    r1 = DYMsg(g_data_0x88c300, @selector(removeObject:), arg0);
    r2 = hook_or_fn_0x012e74(arg0, v30, arg0, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9d, arg0, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9e, arg0, arg3);
    if (!r3) goto label_0x013260;
    r5 = DYMsg(arg0, @selector(setConfiguration:), r3);

label_0x0131c0: ;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda0);
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9a);
    if (!r6) goto label_0x01321c;
    if (!r7) goto label_0x01321c;
    r8 = DYMsg(arg0, @selector(overrideUserInterfaceStyle));
    r9 = DYMsg(r7, @selector(integerValue));
    if (r8 != r9) goto label_0x01321c;
    r10 = DYMsg(r6, @selector(integerValue));
    r11 = DYMsg(arg0, @selector(setOverrideUserInterfaceStyle:), r10);

label_0x01321c: ;
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda0, 0, 1);
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9a, 0, 1);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9d, 0, 1);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9e, 0, 1);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd9f, 0, 1);

label_0x013254: ;
    return arg0;

label_0x013260: ;
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd9f);
    if (!r17) goto label_0x0131c0;
    r18 = DYMsg(arg0, @selector(setConfiguration:), 0);
    if (!r4) goto label_0x0131c0;
    r19 = DYMsg(arg0, @selector(setImage:forState:), r4, 0);
    goto label_0x0131c0;
    return (DYVal)DYVal();
}

// [0x013298..0x013304]
DYVal hook_or_fn_0x013298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda2, arg2, arg3);
    if (!r1) goto label_0x0132f4;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bda3, arg2, arg3);
    r3 = DYMsg(r2, @selector(removeFromSuperview));
    r4 = DYMsg(arg0, @selector(setBackgroundColor:), r1);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda2, 0, 1);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bda3, 0, 1);
    return arg0;

label_0x0132f4: ;
    return (DYVal)DYVal();
}

// [0x013304..0x01336c] // GlobalBlock struct @ 0x7395c8 | Keys: DYInsSharePanelGlass, DYInsSharePanelGlassClear
DYVal __global_block_invoke_0x013304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c4244(@"DYInsSharePanelGlass", @"DYInsSharePanelGlassClear", @"分享面板液态玻璃", __global_block_0x01336c);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsSharePanelGlassClear", @"分享面板液态玻璃", __global_block_0x01336c);
    r3 = hook_or_fn_0x4c31b0(r2, @"DYInsSharePanelGlassClear", @"分享面板液态玻璃", __global_block_0x01336c);
    return r1;
}

// [0x01336c..0x013398] // GlobalBlock struct @ 0x7395e8 | Refs: NSThread
DYVal __global_block_invoke_0x01336c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x013384;
    return __global_block_invoke_0x013398(r1, arg1, arg2, arg3);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x013398, arg2, arg3);

label_0x013384: ;
    return (DYVal)DYVal();
}

// [0x013398..0x013890] // GlobalBlock struct @ 0x739608 | Refs: UIScreen
DYVal __global_block_invoke_0x013398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62;
    DYVal local_0x0, local_0x100, local_0x140, local_0x180, local_0x200, local_0x280, local_0x308, local_0x388, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x038560(v30, 26, 0, 0);
    if (!r1) goto label_0x013878;
    if (g_data_0x88c320) goto label_0x0133f8;
    r2 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r3 = DYMsg(r2, @selector(traitCollection));
    r4 = DYMsg(r3, @selector(userInterfaceStyle));

label_0x0133f8: ;
    r5 = hook_or_fn_0x010d44(r4);
    r6 = hook_or_fn_0x00d9bc(r5);
    if ((r6 & 1)) goto label_0x0136f4;
    r7 = DYMsg(g_data_0x88c2f8, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xd8), 16);
    if (!r8) goto label_0x013488;

label_0x01344c: ;

label_0x013450: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x013460;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x013460: ;
    r10 = hook_or_fn_0x011d84(v8[0]);
    if ((0 + 1) < r8) goto label_0x013450;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xd8), 16);
    if (r11) goto label_0x01344c;
    r12 = DYMsg(g_data_0x88c2f0, @selector(allObjects));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x388, 16);
    if (!r13) goto label_0x0134f8;

label_0x0134bc: ;

label_0x0134c0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0134d0;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x0134d0: ;
    r15 = hook_or_fn_0x011d0c(v8[0]);
    if ((0 + 1) < r13) goto label_0x0134c0;
    r16 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x388, 16);
    if (r16) goto label_0x0134bc;
    r17 = DYMsg(g_data_0x88c2e8, @selector(allObjects));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x308, 16);
    if (!r18) goto label_0x0135b8;

label_0x013528: ;

label_0x01352c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x01353c;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x01353c: ;
    r20 = hook_or_fn_0x012938(v8[0]);
    r21 = DYMsg(r20, @selector(isViewLoaded));
    if (!r21) goto label_0x013598;
    r22 = hook_or_fn_0x013094(r20);
    r23 = hook_or_fn_0x012c0c(r20);
    r24 = hook_or_fn_0x013154(r23);
    r25 = DYMsg(r20, @selector(view));
    r26 = hook_or_fn_0x013298(r25);
    if ((0 + 1) < r18) goto label_0x01352c;
    r27 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x308, 16);
    if (r27) goto label_0x013528;
    r28 = DYMsg(g_data_0x88c2e8, @selector(removeAllObjects));
    r29 = DYMsg(g_data_0x88c308, @selector(allObjects));
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x280, 16);
    if (!r30) goto label_0x013628;

label_0x0135f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x013600;
    r31 = DYCallSDK(objc_enumerationMutation, r29);

label_0x013600: ;
    r32 = hook_or_fn_0x00fb80(v8[0]);
    if ((0 + 1) < r30) goto label_0x0135f4;
    r33 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x280, 16);
    if (r33) goto label_0x0135f0;
    r34 = DYMsg(g_data_0x88c310, @selector(allObjects));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x200, 16);
    if (!r35) goto label_0x013688;

label_0x013658: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x013668;
    r36 = DYCallSDK(objc_enumerationMutation, r34);
    r37 = hook_or_fn_0x0115d0((*DYVal(v8))[0]);
    if ((0 + 1) < r35) goto label_0x01365c;
    r38 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x200, 16);
    if (r38) goto label_0x013658;
    r39 = DYMsg(g_data_0x88c308, @selector(removeAllObjects));
    r40 = DYMsg(g_data_0x88c318, @selector(allObjects));
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x180, 16);
    if (!r41) goto label_0x0136f0;

label_0x0136bc: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x0136cc;
    r42 = DYCallSDK(objc_enumerationMutation, r40);
    r43 = hook_or_fn_0x011540((*DYVal(v8))[0]);
    if ((0 + 1) < r41) goto label_0x0136c0;
    r44 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x180, 16);
    if (r44) goto label_0x0136bc;
    r45 = DYMsg(g_data_0x88c2e8, @selector(allObjects));
    r46 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, (v29 - 0xd8), 16);
    if (!r46) goto label_0x013770;

label_0x013724: ;

label_0x013728: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x013738;
    r47 = DYCallSDK(objc_enumerationMutation, r45);

label_0x013738: ;
    r48 = DYMsg(v8[0], @selector(viewIfLoaded));
    r49 = DYMsg(r48, @selector(setNeedsLayout));
    if ((0 + 1) < r46) goto label_0x013728;
    r50 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, (v29 - 0xd8), 16);
    if (r50) goto label_0x013724;
    r51 = DYMsg(g_data_0x88c308, @selector(allObjects));
    r52 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x388, 16);
    if (!r52) goto label_0x0137f0;

label_0x0137a8: ;

label_0x0137ac: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x0137bc;
    r53 = DYCallSDK(objc_enumerationMutation, r51);

label_0x0137bc: ;
    r54 = DYMsg(v8[0], @selector(viewIfLoaded));
    r55 = DYMsg(r54, @selector(setNeedsLayout));
    if ((0 + 1) < r52) goto label_0x0137ac;
    r56 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x388, 16);
    if (r56) goto label_0x0137a8;
    r57 = DYMsg(g_data_0x88c2f0, @selector(allObjects));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x308, 16);
    if (!r58) goto label_0x013874;

label_0x013828: ;

label_0x01382c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x01383c;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x01383c: ;
    if (!r6) goto label_0x013858;
    r60 = hook_or_fn_0x038560(26, 0, 0);
    if (!r60) goto label_0x013858;
    r61 = hook_or_fn_0x012068(v8[0], 26, 0, 0);
    if ((0 + 1) < r58) goto label_0x01382c;
    r62 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x308, 16);
    if (r62) goto label_0x013828;
    if (stack_chk_guard != v8) goto label_0x01388c;
    return r57;

label_0x01388c: ;

label_0x013488: ;
label_0x0134f8: ;
label_0x013598: ;
label_0x0135b8: ;
label_0x0135f4: ;
label_0x013628: ;
label_0x01365c: ;
label_0x013668: ;
label_0x013688: ;
label_0x0136c0: ;
label_0x0136cc: ;
label_0x0136f0: ;
label_0x0136f4: ;
label_0x013770: ;
label_0x0137f0: ;
label_0x013858: ;
label_0x013874: ;
label_0x013878: ;
    return (DYVal)DYVal();
}

// [0x013890..0x013950] // Refs: NSThread
DYVal hook_or_fn_0x013890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x10, local_0x18, local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x013938;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(viewController), arg2, arg3);
    if (!(r2 & 1)) goto label_0x0138e0;
    r3 = DYMsg(arg0, @selector(viewController));
    if (!arg1) goto label_0x0138e8;
    goto label_0x013908;

label_0x0138e0: ;
    if (arg1) goto label_0x013908;

label_0x0138e8: ;
    r4 = hook_or_fn_0x010080(0, &local_0x18, &local_0x10, &local_0x8);
    if (!arg1) goto label_0x013934;

label_0x013908: ;
    r5 = hook_or_fn_0x00ebd0(arg1);
    if (!r5) goto label_0x013930;
    r6 = hook_or_fn_0x038560(r5, 26, 0, 0);
    if (!r6) goto label_0x013930;
    r7 = hook_or_fn_0x00ec54(r5, 26, 0, 0);
    return arg0;

label_0x013930: ;
label_0x013934: ;
label_0x013938: ;
    return (DYVal)DYVal();
}

// [0x013af4..0x013b4c]
DYVal hook_or_fn_0x013af4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88c478)(arg0, arg1, arg2, arg3);
    g_data_0x88c458 = (g_data_0x88c458 + 1);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x013b40;
    r3 = hook_or_fn_0x013890(arg0, r1, 0, 0);

label_0x013b40: ;
    return r1;
}

// [0x013b4c..0x013b90]
DYVal hook_or_fn_0x013b4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c480)(arg0, arg1, arg2, arg3);
    g_data_0x88c458 = (g_data_0x88c458 + 1);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x013b88;
    return hook_or_fn_0x013890(arg0, 0, 0, 0);

label_0x013b88: ;
    return v0;
}

// [0x013b90..0x013d38] // Refs: AWESharePanelViewController, NSThread
DYVal hook_or_fn_0x013b90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0, w8;
    r1 = (g_data_0x88c490)(arg0, arg1, arg2, arg3);
    g_data_0x88c460 = (g_data_0x88c460 + 1);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x013d1c;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x013d2c;
    r4 = hook_or_fn_0x00d9bc(r3, 26, 0, 0);
    if (!(r4 & 1)) goto label_0x013c30;
    r5 = DYMsg(arg0, @selector(superview));
    r6 = hook_or_fn_0x011434(r5, 26, 0, 0);

label_0x013bf4: ;
    if (!r5) goto label_0x013c60;
    if (0 > 7) goto label_0x013c60;
    if (!r6) goto label_0x013c14;
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if ((r7 & 1)) goto label_0x013c5c;
    r8 = DYMsg(r5, @selector(superview));
    goto label_0x013bf4;

label_0x013c30: ;
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd7f);
    if (!r9) goto label_0x013d2c;
    r10 = hook_or_fn_0x011540(arg0, 0x88bd7f);
    goto label_0x013d2c;

label_0x013c5c: ;

label_0x013c60: ;
    if (!w8) goto label_0x013d28;
    if (!r6) goto label_0x013d28;
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r6);
    if (!(r11 & 1)) goto label_0x013d28;
    r12 = hook_or_fn_0x00f3d4(r9, r6);
    r13 = hook_or_fn_0x00ebd0(r9, r6);
    if (!r13) goto label_0x013c9c;
    goto label_0x013cc4;

label_0x013c9c: ;
    if (g_data_0x88c430) goto label_0x013cb4;
    g_data_0x88c430 = DYCallSDK(objc_getClass, "AWESharePanelViewController");
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, DYCallSDK(objc_getClass, "AWESharePanelViewController"));
    if (!(r14 & 1)) goto label_0x013d24;
    r15 = DYMsg(arg0, @selector(bounds));
    r16 = hook_or_fn_0x00da8c(r15, DYCallSDK(objc_getClass, "AWESharePanelViewController"));
    if (!r16) goto label_0x013d24;
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd7f);
    r18 = hook_or_fn_0x038560(r17, 26, 0, 0);
    if (!r18) goto label_0x013cfc;
    r19 = hook_or_fn_0x00f614(arg0, r12, 0, 0);
    if (r17) goto label_0x013d1c;
    g_data_0x88c468 = (g_data_0x88c468 + 1);

label_0x013d1c: ;
    return v0;

label_0x013d2c: ;
    return arg0;

label_0x013c14: ;
label_0x013cb4: ;
label_0x013cc4: ;
label_0x013cfc: ;
label_0x013d24: ;
label_0x013d28: ;
    return (DYVal)DYVal();
}

// [0x013e24..0x013e60]
DYVal hook_or_fn_0x013e24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c4b8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x013e58;
    return hook_or_fn_0x013fb8(arg0, 26, 0, 0);

label_0x013e58: ;
    return v0;
}

#pragma mark - @implementation DKShareCircleGlassView

@implementation DKShareCircleGlassView

// [0x00d970..0x00d9bc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKShareCircleGlassView")), @selector(layoutSubviews));
    r2 = hook_or_fn_0x00d9bc(r1, @selector(layoutSubviews));
    if (!r2) goto label_0x00d9b4;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00d9b4;
    r4 = hook_or_fn_0x00d9e4(self, 0, 0, 0);

label_0x00d9b4: ;
    return;
}

@end
