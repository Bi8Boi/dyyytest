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
    r1 = [(id)arg0 bounds];
    r2 = hook_or_fn_0x00da8c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x00da7c;
    r3 = [(id)arg0 effect];
    if (r3) goto label_0x00da78;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd80, arg2, arg3);
    r5 = [(id)r4 boolValue];
    if ((r5 & 1)) goto label_0x00da7c;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd80, kCFBooleanTrue, 1);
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
    r1 = DY_SDK_CALL(CGRectGetWidth, arg0, arg1, arg2, arg3);
    if (d0 >= 8) goto label_0x00dab8;
    goto label_0x00dac8;
    r2 = DY_SDK_CALL(CGRectGetHeight, 0, arg1, arg2, arg3);

label_0x00dac8: ;
    return v0;

label_0x00dab8: ;
    return (DYVal)DYVal();
}

// [0x00dad0..0x00db40]
DYVal hook_or_fn_0x00dad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [arg0[0x20] superview];
    if (!r1) goto label_0x00db2c;
    r2 = hook_or_fn_0x00d9bc(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x00db2c;
    if (g_data_0x88c320) goto label_0x00db1c;
    r3 = hook_or_fn_0x00dc1c(arg0[0x20], arg1, arg2, arg3);

label_0x00db1c: ;
    r4 = hook_or_fn_0x00dcb4();
    r5 = [arg0[0x20] setOverrideUserInterfaceStyle:((r4 != 0) ? 0 : r3)];
    r6 = hook_or_fn_0x00dcdc(arg0[0x20], r4, r3);

label_0x00db2c: ;
    return DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], 0x88bd80, 0, 1);
}

// [0x00db40..0x00dc08] // Refs: UIView
DYVal hook_or_fn_0x00db40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x00db78;
    r2 = [UIView performWithoutAnimation:arg1];
    goto label_0x00dbf8;

label_0x00db78: ;
    r3 = [(id)arg0 transitionCoordinator];
    if (!r3) goto label_0x00dbdc;
    r4 = [(id)r3 isAnimated];
    if (!r4) goto label_0x00dbdc;
    r5 = [(id)r3 animateAlongsideTransition:&local_0x8 completion:0];
    if ((r5 & 1)) goto label_0x00dbf4;

label_0x00dbdc: ;
    r6 = [UIView animateWithDuration:6 delay:arg1 options:0 animations:v5 completion:v6];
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
    r1 = [(id)arg0 window];
    r2 = [(id)r1 windowScene];
    r3 = [(id)r2 traitCollection];
    r4 = [(id)r3 userInterfaceStyle];
    if (((r4 == 0) ? g_data_0x88c320 : r4)) goto label_0x00dc9c;
    r5 = [(id)arg0 traitCollection];
    r6 = [(id)r5 userInterfaceStyle];

label_0x00dc9c: ;
    return ((r6 hi 1) ? r6 : (0 + 1));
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
    r1 = [UIGlassEffect effectWithStyle:arg1];
    r2 = hook_or_fn_0x00dda4(arg0, arg1, arg2, arg3);
    r3 = [(id)r1 setTintColor:r2];
    r4 = [(id)r1 setInteractive:1];
    r5 = [(id)arg0 setEffect:r1];
    r6 = [NSNumber numberWithBool:arg1];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd81, r6, 1);
    r8 = [NSNumber numberWithInteger:arg2];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd82, r8, 1);
    return arg0;
}

// [0x00dda4..0x00de14]
DYVal hook_or_fn_0x00dda4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd83, arg2, arg3);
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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x00e248;
    return r2;

label_0x00e248: ;
    return hook_or_fn_0x012a3c(arg0);
}

// [0x00e25c..0x00e314] // Refs: AWESharePanelContainerViewController
DYVal hook_or_fn_0x00e25c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x88c350)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 parentViewController];
    if (!r2) goto label_0x00e2d4;

label_0x00e294: ;
    if (g_data_0x88c440) goto label_0x00e2a8;
    g_data_0x88c440 = DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController");
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController"));
    if ((r3 & 1)) goto label_0x00e2d4;
    r4 = [(id)r2 parentViewController];
    if (r4) goto label_0x00e294;

label_0x00e2d4: ;
    if (g_data_0x88c440) goto label_0x00e2e8;
    g_data_0x88c440 = DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController");
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController"));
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
    r2 = [(id)arg0 parentViewController];
    if (!r2) goto label_0x00e38c;

label_0x00e34c: ;
    if (g_data_0x88c440) goto label_0x00e360;
    g_data_0x88c440 = DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController");
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController"));
    if ((r3 & 1)) goto label_0x00e38c;
    r4 = [(id)r2 parentViewController];
    if (r4) goto label_0x00e34c;

label_0x00e38c: ;
    if (g_data_0x88c440) goto label_0x00e3a0;
    g_data_0x88c440 = DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController");
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(objc_getClass, "AWESharePanelContainerViewController"));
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
    r3 = [(id)arg0 imageView];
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
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9c);
    if (!r4) goto label_0x00e484;
    goto label_0x00e4b4;

label_0x00e484: ;
    r5 = [(id)arg0 imageView];
    r6 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88bd9b);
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
    r2 = [(id)arg0 imageView];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (!r1) goto label_0x00e61c;
    r2 = hook_or_fn_0x00d9bc(r1, 0x88bd9b, arg2, arg3);
    if (!r2) goto label_0x00e61c;
    r3 = [(id)r1 setNativeImage:arg2];
    r4 = hook_or_fn_0x0117d4(arg2, 0x88bd9b, arg2, arg3);
    r5 = [(id)r1 setInstalledImage:r4];

label_0x00e61c: ;
    return (g_data_0x88c398)(arg0, arg1, r4);
    return r4;
}

// [0x00e638..0x00e6c0] // Refs: UIColor
DYVal hook_or_fn_0x00e638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (!r1) goto label_0x00e6a4;
    r2 = hook_or_fn_0x00d9bc(r1, 0x88bd9b, arg2, arg3);
    if (!r2) goto label_0x00e6a4;
    r3 = [(id)r1 setNativeColor:arg2];
    r4 = hook_or_fn_0x00eba0(arg2, 0x88bd9b, arg2, arg3);
    if (!r4) goto label_0x00e69c;
    r5 = [UIColor clearColor];
    r6 = [(id)r1 setInstalledColor:r5];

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
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd89);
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
    r3 = [UIColor class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x00e7dc;
    r5 = hook_or_fn_0x00eba0(arg2, r3, arg2, arg3);
    if (!r5) goto label_0x00e7dc;
    r6 = hook_or_fn_0x00f894(arg0, 0x88bd8a, 0x88bd8b, arg3);
    r7 = [UIColor clearColor];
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
    r3 = [(id)arg0 viewIfLoaded];
    r4 = [(id)r3 window];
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
    r6 = DY_SDK_CALL(objc_getAssociatedObject, r4, 0x88bd8e);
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
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd96, arg2, arg3);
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
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd96, arg2, arg3);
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
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd93, arg2, arg3);
    if (r3) goto label_0x00eb40;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd84, arg2, arg3);
    if (r4) goto label_0x00eb40;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd8a, arg2, arg3);
    if (!r5) goto label_0x00eb68;

label_0x00eb40: ;

label_0x00eb44: ;
    r6 = [UIColor clearColor];
    return (g_data_0x88c418)(arg0, arg1, r6);
    goto label_0x00eb94;

label_0x00eb68: ;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd88);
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
    r1 = [(id)arg0 CGColor];
    r2 = DY_SDK_CALL(CGColorGetAlpha, r1, arg1, arg2, arg3);

label_0x00ebcc: ;
    return v0;
}

// [0x00ebd0..0x00ec54] // Refs: UIViewController
DYVal hook_or_fn_0x00ebd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 nextResponder];
    if (!r1) goto label_0x00ec40;

label_0x00ec00: ;
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x00ec1c;
    r4 = hook_or_fn_0x011798(r1, r2);
    if (r4) goto label_0x00ec3c;

label_0x00ec1c: ;
    r5 = [(id)r1 nextResponder];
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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x00f3b8;
    r2 = hook_or_fn_0x00d9bc(r1, v30, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00ed94;
    r3 = [(id)g_data_0x88c308 addObject:arg0];
    r4 = [(id)arg0 view];
    r5 = hook_or_fn_0x00fdb0(r4, v30, arg0, arg3);
    r6 = [(id)arg0 view];
    r7 = hook_or_fn_0x00dc1c(r6, v30, arg0, arg3);
    r8 = hook_or_fn_0x00fe6c(arg0, v30, arg0, arg3);
    if (r8) goto label_0x00ecf8;
    r9 = [(id)arg0 view];

label_0x00ecf8: ;
    r10 = hook_or_fn_0x00ff34(r9);
    if (r8) goto label_0x00ed14;

label_0x00ed14: ;
    r11 = hook_or_fn_0x010074(arg0);
    r12 = hook_or_fn_0x010080(r11, &local_0xd8, &local_0xd0, &local_0xc8);
    r13 = [CATransaction begin];
    r14 = [CATransaction setDisableActions:1];
    if (!r10) goto label_0x00edb0;
    if (!r8) goto label_0x00edc0;
    r15 = [(id)r8 layer];
    r16 = [(id)r15 cornerRadius];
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
    r18 = [UICornerRadius containerConcentricRadiusWithMinimum:v2];
    r19 = [UICornerConfiguration configurationWithUniformTopRadius:r18 bottomLeftRadius:0 bottomRightRadius:0];
    r20 = hook_or_fn_0x010310(r10, r19, ((r11 == 0) ? arg0 : r11), 0);
    if (!r9) goto label_0x00ee44;
    r21 = [(id)r9 isHidden];
    if (!(r21 & 1)) goto label_0x00ee5c;
    r22 = hook_or_fn_0x0106a0(r9, r19, ((r11 == 0) ? arg0 : r11), 0);

label_0x00ee44: ;
    if (!r9) goto label_0x00ee8c;
    r23 = hook_or_fn_0x010778(r9);
    goto label_0x00ee8c;

label_0x00ee5c: ;
    r24 = hook_or_fn_0x010450(r9);
    r25 = hook_or_fn_0x00f44c(r9, ((r11 == 0) ? arg0 : r11));
    r26 = hook_or_fn_0x010310(r9, 0, ((r11 == 0) ? arg0 : r11));
    if (r26) goto label_0x00ee94;

label_0x00ee8c: ;

label_0x00ee94: ;
    if (!r9) goto label_0x00eea8;
    r27 = hook_or_fn_0x0107b8(r9, ((r11 == 0) ? arg0 : r11));
    r28 = [NSMutableArray array];
    r29 = [(id)r11 viewIfLoaded];
    r30 = hook_or_fn_0x010938(r29, r28, 0);
    if (!v0) goto label_0x00ef00;
    r31 = [(id)v0 isHidden];
    goto label_0x00ef04;

label_0x00ef00: ;
    r32 = [(id)r28 countByEnumeratingWithState:&local_0x80 objects:&local_0x120 count:16];
    if (!r32) goto label_0x00f378;

label_0x00ef34: ;

label_0x00ef38: ;
    if ((*v8) == (*v8)) goto label_0x00ef48;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x00ef48: ;
    r34 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bd8c);
    if (!r34) goto label_0x00efb4;
    r35 = [(id)r34 superlayer];
    if (!r35) goto label_0x00ef94;
    goto label_0x00efd0;

label_0x00ef94: ;
    r36 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd8c, 0, 1);
    r37 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd8d, 0, 1);
    r38 = hook_or_fn_0x010a00(v8[0], 0, 0, 1);
    if (!r38) goto label_0x00f34c;

label_0x00efd0: ;
    r39 = [(id)r38 superlayer];
    r40 = [(id)r39 delegate];
    r41 = [UIView class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r41);
    if (!(r42 & 1)) goto label_0x00f030;
    r43 = [(id)r38 superlayer];
    r44 = [(id)r43 delegate];
    goto label_0x00f034;

label_0x00f030: ;
    if (!0) goto label_0x00f344;
    r45 = hook_or_fn_0x010bac(r38);
    r46 = [0 convertRect:v8[0] toView:v3];
    r47 = DY_SDK_CALL(CGRectInset, r46, v8[0]);
    r48 = hook_or_fn_0x00da8c(r47, v8[0]);
    if (!r48) goto label_0x00f344;
    r49 = [CAShapeLayer class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, r49, v8[0]);
    if (!1) goto label_0x00f0e0;
    if (!(r50 & 1)) goto label_0x00f090;
    r51 = [(id)r38 fillColor];
    goto label_0x00f094;

label_0x00f090: ;
    r52 = [(id)v0 backgroundColor];
    r53 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd8c, r38, 1);
    r54 = [UIColor colorWithCGColor:r52];
    r55 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd8d, r54, 1);
    r56 = [(id)g_data_0x88c310 addObject:v8[0]];
    if (!(r50 & 1)) goto label_0x00f0f0;
    r57 = [(id)r38 setFillColor:0];
    goto label_0x00f0f4;

label_0x00f0f0: ;
    r58 = [(id)v0 setBackgroundColor:v2];
    r59 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bd8f);
    if (!r59) goto label_0x00f158;
    r60 = [(id)r59 superlayer];
    if (r60) goto label_0x00f284;
    r61 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd8f, 0, 1);
    r62 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd90, 0, 1);
    r63 = [0 layer];
    r64 = [(id)r63 sublayers];
    r65 = [(id)r64 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1a0 count:16];
    if (!r65) goto label_0x00f248;

label_0x00f19c: ;

label_0x00f1a0: ;
    if ((*v8) == (*v8)) goto label_0x00f1b0;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r64);

label_0x00f1b0: ;
    if (v8[0] == r38) goto label_0x00f214;
    r67 = [v8[0] isHidden];
    if ((r67 & 1)) goto label_0x00f214;
    r68 = [v8[0] delegate];
    r69 = [UIView class];
    r70 = DY_SDK_CALL(objc_opt_isKindOfClass, r68, r69);
    if ((r70 & 1)) goto label_0x00f214;
    r71 = hook_or_fn_0x010bac(v8[0], r69);
    r72 = DY_SDK_CALL(CGRectGetHeight, r71, r69);
    if (d0 <= d8) goto label_0x00f214;
    r73 = DY_SDK_CALL(CGRectGetWidth, r72, r69);
    if (d0 >= 200) goto label_0x00f234;
    if ((0 + 1) < r65) goto label_0x00f1a0;
    r74 = [(id)r64 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1a0 count:16];
    if (r74) goto label_0x00f19c;
    goto label_0x00f238;

label_0x00f238: ;
    goto label_0x00f24c;

label_0x00f248: ;
    if (!0) goto label_0x00f294;
    r75 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd8f, 0, 1);
    r76 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bd90, kCFBooleanFalse, 1);
    r77 = [0 isHidden];
    if ((r77 & 1)) goto label_0x00f298;
    r78 = [0 setHidden:1];
    goto label_0x00f298;

label_0x00f294: ;
    r79 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bd8e);
    r80 = hook_or_fn_0x00f9c8(v8[0], 0x88bd8e, v8[0]);
    r81 = [(id)r80 setAutoresizingMask:0];
    r82 = [(id)r80 isHidden];
    if (0 == r82) goto label_0x00f300;
    r83 = [(id)r80 setHidden:0];

label_0x00f300: ;
    if (r79) goto label_0x00f320;
    r84 = [UICornerConfiguration capsuleConfiguration];
    r85 = [(id)r80 setCornerConfiguration:r84];
    r86 = hook_or_fn_0x010c58(r80, v8[0], 0);
    r87 = hook_or_fn_0x00d9e4(r80, ((r11 == 0) ? arg0 : r11), 0);
    if ((0 + 1) < r32) goto label_0x00ef38;
    r88 = [(id)r28 countByEnumeratingWithState:&local_0x80 objects:&local_0x120 count:16];
    if (r88) goto label_0x00ef34;
    r89 = [CATransaction commit];
    if (((r20 == 0) & 1)) goto label_0x00f394;
    r90 = hook_or_fn_0x010d44(r89, ((r11 == 0) ? arg0 : r11), &local_0x80, &local_0x120);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x00f3d0;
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
    r1 = [(id)arg0 nextResponder];
    if (!r1) goto label_0x00f438;

label_0x00f404: ;
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x00f434;
    r4 = [(id)r1 nextResponder];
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
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x00f4e4(arg0, r1, 0, arg3);
    r3 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x00f4c0;

label_0x00f494: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x00f4a4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r5 = hook_or_fn_0x00f614((*v8)[0], arg1);
    if ((0 + 1) < r3) goto label_0x00f498;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x00f494;
    if ((*stack_chk_guard) != (*v8)) goto label_0x00f4e0;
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
    if (arg2 hi 8) goto label_0x00f5b0;
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, arg1, arg2, v30);
    if (d0 <= 36) goto label_0x00f580;
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x00f578;

label_0x00f548: ;
    if ((*v8) == (*0x4042000000000000)) goto label_0x00f558;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x00f4e4((*v8)[0], arg1, (arg2 + 1));
    if ((0 + 1) < r4) goto label_0x00f54c;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x00f548;
    goto label_0x00f5b0;
    r8 = [(id)arg0 class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, arg1, &local_0x0, &local_0x48);
    r10 = [(id)r9 containsString:@"ShareAdditionTextButton"];
    if (!(r10 & 1)) goto label_0x00f5c8;
    r11 = [(id)arg1 addObject:arg0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x00f610;
    return arg0;
    r12 = [UIControl class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r12, arg0, &local_0x48);
    if (!(r13 & 1)) goto label_0x00f608;
    r14 = hook_or_fn_0x00fa4c(arg0, r12, arg0, &local_0x48);
    r15 = [(id)r14 containsString:@"发送"];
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
    r2 = [(id)arg0 backgroundColor];
    if (!r2) goto label_0x00f698;
    r3 = [(id)r2 CGColor];
    r4 = DY_SDK_CALL(CGColorGetAlpha, r3, 0x88bd84, 0x88bd85, arg3);
    if (d0 <= 0.01) goto label_0x00f698;
    r5 = [UIColor clearColor];
    r6 = [(id)arg0 setBackgroundColor:r5];
    r7 = [(id)arg0 setOpaque:0];
    r8 = hook_or_fn_0x00f9c8(arg0, 0x88bd7f, arg0, arg3);
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 cornerRadius];
    r11 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd86, arg0, arg3);
    if (!r11) goto label_0x00f704;
    r12 = [(id)r11 doubleValue];
    if (8 == d8) goto label_0x00f770;

label_0x00f704: ;
    r13 = [UICornerRadius fixedRadius:v2];
    r14 = [UICornerConfiguration configurationWithUniformRadius:r13];
    r15 = [(id)r8 setCornerConfiguration:r14];
    r16 = [NSNumber numberWithDouble:d0];
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd86, r16, 1);

label_0x00f770: ;
    r18 = [(id)g_data_0x88c318 addObject:arg0];
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd84, arg0);
    r20 = hook_or_fn_0x00fa4c(arg0, 0x88bd84, arg0);
    r21 = [UIColor class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r21, arg0);
    if (!(r22 & 1)) goto label_0x00f7b8;
    r23 = hook_or_fn_0x00eba0(r19, r21, arg0);
    if ((r23 & 1)) goto label_0x00f7d8;

label_0x00f7b8: ;
    r24 = [(id)r20 containsString:@"发送"];
    if (!r24) goto label_0x00f844;
    r25 = [(id)r20 containsString:@"建群"];
    if ((r25 & 1)) goto label_0x00f844;

label_0x00f7d8: ;
    r26 = [UIColor class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r26);
    if (!(r27 & 1)) goto label_0x00f800;
    r28 = hook_or_fn_0x00eba0(r19, r26);
    if (!r28) goto label_0x00f800;
    goto label_0x00f830;

label_0x00f800: ;
    r29 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x00f830: ;
    r30 = DY_SDK_CALL(objc_setAssociatedObject, r8, 0x88bd83, r29, 1);
    r31 = [(id)r8 frame];
    r32 = [(id)arg0 bounds];
    r33 = DY_SDK_CALL(CGRectEqualToRect, r32, 0x88bd83, r29, 1);
    if ((r33 & 1)) goto label_0x00f860;
    r34 = [(id)arg0 bounds];
    r35 = [(id)r8 setFrame:CGRectMake(d0, d1, d2, d3)];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg1, arg2, v30);
    r2 = [(id)arg0 backgroundColor];
    if (!r1) goto label_0x00f8f8;
    r3 = [NSNull null];
    if (r1 != r3) goto label_0x00f9b4;

label_0x00f8f8: ;
    r4 = [NSNull null];
    if (r1 == r4) goto label_0x00f934;
    if (r2) goto label_0x00f958;
    r5 = [NSNull null];
    goto label_0x00f960;

label_0x00f934: ;
    if (!r2) goto label_0x00f9b0;
    r6 = [(id)r2 CGColor];
    r7 = DY_SDK_CALL(CGColorGetAlpha, r6);
    if (d8 ls 0.01) goto label_0x00f9b4;

label_0x00f958: ;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg1, r2, 1);
    if (!0) goto label_0x00f970;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg2, r2, 1);
    if (r9) goto label_0x00f9b4;
    r10 = [(id)arg0 isOpaque];
    r11 = [NSNumber numberWithBool:r10];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg2, r11, 1);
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    if (r1) goto label_0x00fa30;
    r2 = hook_or_fn_0x00fb4c(r1, arg1, arg2, arg3);
    r3 = [(id)r2 setFlexSourceView:arg2];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg1, r2, 1);
    r5 = [(id)g_data_0x88c2e0 addObject:r2];
    g_data_0x88bd87 = 1;
    return r2;

label_0x00fa30: ;
    return (DYVal)DYVal();
}

// [0x00fa4c..0x00faf0]
DYVal hook_or_fn_0x00fa4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(currentTitle), arg2, arg3);
    if (!(r1 & 1)) goto label_0x00fa8c;
    r2 = [(id)arg0 currentTitle];
    goto label_0x00fa90;

label_0x00fa8c: ;
    r3 = [0 length];
    if (!r3) goto label_0x00faa4;
    goto label_0x00fad8;

label_0x00faa4: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(accessibilityLabel));
    if (!(r4 & 1)) goto label_0x00fad8;
    r5 = [(id)arg0 accessibilityLabel];
    return ((r5 == 0) ? @"" : r5);

label_0x00fa90: ;
label_0x00fad8: ;
    return (DYVal)DYVal();
}

// [0x00faf0..0x00fb4c]
DYVal hook_or_fn_0x00faf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 firstObject];
    if (r2 == arg1) goto label_0x00fb3c;
    r3 = [(id)arg0 insertSubview:arg1 atIndex:0];
    return arg0;

label_0x00fb3c: ;
    return (DYVal)DYVal();
}

// [0x00fb4c..0x00fb80] // Refs: DKGlassFlexView
DYVal hook_or_fn_0x00fb4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [[DKGlassFlexView alloc] initWithEffect:0];
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setAlpha:1];
    r4 = [(id)r1 setAutoresizingMask:18];
    return r1;
}

// [0x00fb80..0x00fdb0] // Refs: NSMutableArray
DYVal hook_or_fn_0x00fb80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x60, local_0xa8, local_0xb0, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v26, v27, v29, v30, v8;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x00fbfc;
    r2 = hook_or_fn_0x00fe6c(arg0, v30, arg2, arg3);
    if (r2) goto label_0x00fbd4;
    r3 = [(id)arg0 view];

label_0x00fbd4: ;
    r4 = hook_or_fn_0x00ff34(r3);
    r5 = hook_or_fn_0x010778(r4);
    if (r2) goto label_0x00fbf8;

label_0x00fbfc: ;
    r6 = hook_or_fn_0x010074(arg0);
    r7 = hook_or_fn_0x010080(r6, &local_0xb8, &local_0xb0, &local_0xa8);
    if (!r3) goto label_0x00fcb4;
    r8 = [NSMutableArray array];
    r9 = hook_or_fn_0x00f4e4(r3, r8, 0, &local_0xa8);
    r10 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r10) goto label_0x00fca4;

label_0x00fc70: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x00fc80;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x00fc80: ;
    r12 = hook_or_fn_0x011540(v8[0]);
    if ((0 + 1) < r10) goto label_0x00fc74;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r13) goto label_0x00fc70;
    r14 = hook_or_fn_0x0106a0(r3, &local_0x60, (v29 - 0xe0));

label_0x00fcb4: ;
    if (!v26) goto label_0x00fcc0;
    r15 = hook_or_fn_0x010778(v26);

label_0x00fcc0: ;
    if (!v27) goto label_0x00fcd0;
    r16 = hook_or_fn_0x011598(v27);

label_0x00fcd0: ;
    r17 = [(id)g_data_0x88c310 allObjects];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (!r18) goto label_0x00fd70;

label_0x00fd04: ;
    if ((*v8) == g_data_0x88c000) goto label_0x00fd14;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r20 = [(id)r6 viewIfLoaded];
    if (!r20) goto label_0x00fd50;
    r21 = [(id)r6 view];
    r22 = [(*v8)[0] isDescendantOfView:r21];
    if (!r22) goto label_0x00fd58;

label_0x00fd50: ;
    r23 = hook_or_fn_0x0115d0((*v8)[0]);
    if ((0 + 1) < r18) goto label_0x00fd08;
    r24 = [(id)r17 countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (r24) goto label_0x00fd04;
    r25 = [(id)g_data_0x88c308 removeObject:(0 + 1)];
    if ((*stack_chk_guard) != 0x88c000) goto label_0x00fdac;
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
    r1 = [(id)arg0 window];
    r2 = [(id)r1 windowScene];
    if (!r2) goto label_0x00fe54;
    if (r2 == *0x88b8b8) goto label_0x00fe54;
    *0x88b8b8 = /* weak */ r2;
    r3 = [UITraitUserInterfaceStyle class];
    r4 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r5 = [(id)r2 registerForTraitChanges:r4 withHandler:__global_block_0x011510];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x00fe68;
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
    if (!DY_SDK_CALL(NSClassFromString, @"DUXVisualEffectView")) goto label_0x00ff08;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x00ff08;
    r2 = [(id)arg0 view];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x00ff00;

label_0x00fed0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x00fee0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"DUXVisualEffectView"));
    if ((r6 & 1)) goto label_0x00ff10;
    if ((0 + 1) < r4) goto label_0x00fed4;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x00fed0;

label_0x00ff00: ;
    goto label_0x00ff14;

label_0x00ff08: ;
    goto label_0x00ff18;
    if ((*stack_chk_guard) != v8) goto label_0x00ff30;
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
    r1 = [UIVisualEffectView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x00ff70;
    r3 = [(id)arg0 contentView];
    goto label_0x00ff78;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x010044;

label_0x00ffa4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x00ffb4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bd88);
    if (r7) goto label_0x01004c;
    r8 = hook_or_fn_0x011480((*v8)[0], 0x88bd88);
    if (!r8) goto label_0x010030;
    r9 = [(*v8)[0] backgroundColor];
    r10 = [(id)r9 CGColor];
    r11 = hook_or_fn_0x011124(r10, 0x88bd88);
    if (!r11) goto label_0x010030;
    r12 = [(*v8)[0] bounds];
    r13 = DY_SDK_CALL(CGRectGetWidth, r12, 0x88bd88);
    r14 = [(id)arg0 bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, 0x88bd88);
    if (d0 > d9) goto label_0x010030;
    r16 = [(*v8)[0] bounds];
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, 0x88bd88);
    r18 = [(id)arg0 bounds];
    r19 = DY_SDK_CALL(CGRectGetHeight, r18, 0x88bd88);
    if (d0 <= d9) goto label_0x01004c;
    if ((0 + 1) < r5) goto label_0x00ffa8;
    r20 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r20) goto label_0x00ffa4;

label_0x010044: ;
    goto label_0x010050;
    if ((*stack_chk_guard) != v8) goto label_0x010070;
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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x0102f4;
    r2 = hook_or_fn_0x011434(r1, arg1, arg2, arg3);
    if (g_data_0x88c438) goto label_0x0100e0;
    g_data_0x88c438 = DY_SDK_CALL(objc_getClass, "AWEIMShareInputEmoticonToolBarView");
    r3 = [(id)arg0 view];
    r4 = [(id)r3 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r5) goto label_0x0101a8;

label_0x01012c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x01013c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x01013c: ;
    if (!r2) goto label_0x010160;
    if (0) goto label_0x010160;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r2);
    if (!(r7 & 1)) goto label_0x010184;

label_0x010160: ;
    if (!DY_SDK_CALL(objc_getClass, "AWEIMShareInputEmoticonToolBarView")) goto label_0x01018c;

label_0x010164: ;
    if ((*arg3)) goto label_0x01018c;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(objc_getClass, "AWEIMShareInputEmoticonToolBarView"));
    if (!(r8 & 1)) goto label_0x01018c;
    *arg3 = v8[0];
    goto label_0x01018c;

label_0x010184: ;
    if (DY_SDK_CALL(objc_getClass, "AWEIMShareInputEmoticonToolBarView")) goto label_0x010164;
    if ((0 + 1) < r5) goto label_0x010130;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r9) goto label_0x01012c;
    goto label_0x0101ac;

label_0x0101a8: ;
    *arg1 = 0;
    r10 = [(id)arg0 view];
    r11 = [(id)r10 subviews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r12) goto label_0x0102e8;

label_0x010200: ;
    if ((*v8) == (*v8)) goto label_0x010210;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    if ((*v8)[0] == 0) goto label_0x0102c4;
    if ((*v8)[0] == (*arg3)) goto label_0x0102c4;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bd88);
    if (r14) goto label_0x0102dc;
    if (!0) goto label_0x0102c4;
    r15 = hook_or_fn_0x011480((*v8)[0], 0x88bd88);
    if (!r15) goto label_0x0102c4;
    r16 = [(*v8)[0] backgroundColor];
    r17 = [(id)r16 CGColor];
    r18 = hook_or_fn_0x011124(r17, 0x88bd88);
    if (!r18) goto label_0x0102c4;
    r19 = [(*v8)[0] frame];
    r20 = DY_SDK_CALL(CGRectGetMinY, r19, 0x88bd88);
    r21 = [0 frame];
    r22 = DY_SDK_CALL(CGRectGetMinY, r21, 0x88bd88);
    if (d8 > (d0 + d9)) goto label_0x0102c4;
    r23 = [(*v8)[0] frame];
    r24 = DY_SDK_CALL(CGRectGetMaxY, r23, 0x88bd88);
    r25 = [0 frame];
    r26 = DY_SDK_CALL(CGRectGetMaxY, r25, 0x88bd88);
    if (d8 > ((d0 + d9) + d10)) goto label_0x0102c4;
    r27 = [(*v8)[0] frame];
    r28 = DY_SDK_CALL(CGRectGetWidth, r27, 0x88bd88);
    r29 = [0 frame];
    r30 = DY_SDK_CALL(CGRectGetWidth, r29, 0x88bd88);
    if (d8 <= (((d0 + d9) + d10) + d10)) goto label_0x0102dc;
    if ((0 + 1) < r12) goto label_0x010204;
    r31 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r31) goto label_0x010200;
    goto label_0x0102e8;
    *arg2 = (*v8)[0];
    if ((*stack_chk_guard) != arg2) goto label_0x01030c;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd88, arg2, v30);
    if (r1) goto label_0x010378;
    r2 = [(id)arg0 backgroundColor];
    r3 = [(id)r2 CGColor];
    r4 = hook_or_fn_0x011124(r3, 0x88bd88, arg2, v30);
    if (!r4) goto label_0x010434;

label_0x010378: ;
    r5 = hook_or_fn_0x00f894(arg0, 0x88bd88, 0x88bd91);
    r6 = [(id)arg0 backgroundColor];
    r7 = hook_or_fn_0x00eba0(r6, 0x88bd88, 0x88bd91);
    if (!r7) goto label_0x0103bc;
    r8 = [UIColor clearColor];
    r9 = [(id)arg0 setBackgroundColor:r8];
    r10 = [(id)arg0 setOpaque:0];
    r11 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd92, 0);
    r12 = hook_or_fn_0x00f9c8(arg0, 0x88bd92, arg0);
    if (!arg1) goto label_0x010404;
    if (r11) goto label_0x010404;
    r13 = [(id)r12 setCornerConfiguration:arg1];
    r14 = [(id)r12 frame];
    r15 = [(id)arg0 bounds];
    r16 = DY_SDK_CALL(CGRectEqualToRect, r15, 0x88bd92, arg1);
    if ((r16 & 1)) goto label_0x010420;
    r17 = [(id)arg0 bounds];
    r18 = [(id)r12 setFrame:CGRectMake(d0, d1, d2, d3)];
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
    r2 = [(id)arg0 backgroundColor];
    r3 = hook_or_fn_0x00eba0(r2, 0x88bd93, 0x88bd94, arg3);
    if (!r3) goto label_0x0104b0;
    r4 = [UIColor clearColor];
    r5 = [(id)arg0 setBackgroundColor:r4];
    r6 = [(id)arg0 setOpaque:0];
    r7 = [UIVisualEffectView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7, 0, arg3);
    if (!(r8 & 1)) goto label_0x010548;
    r9 = [(id)arg0 effect];
    if (!r9) goto label_0x010524;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd95, 0, arg3);
    if (r10) goto label_0x010524;
    r11 = [(id)arg0 effect];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd95, r11, 1);

label_0x010524: ;
    r13 = [(id)arg0 effect];
    if (!r13) goto label_0x010544;
    r14 = [(id)arg0 setEffect:0];

label_0x010548: ;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd96, kCFBooleanTrue, 1);
    r16 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd97, kCFBooleanTrue, 1);
    if (r16) goto label_0x010664;
    r17 = hook_or_fn_0x0113e8(arg0, 0x88bd97, kCFBooleanTrue, 1);
    r18 = [(id)r17 subviews];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r19) goto label_0x010610;

label_0x0105b0: ;
    if ((*v8) == (*v8)) goto label_0x0105c0;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(*v8)[0] bounds];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21);
    if (d0 <= d8) goto label_0x0105fc;
    r23 = [(*v8)[0] bounds];
    r24 = DY_SDK_CALL(CGRectGetWidth, r23);
    if (d0 < 200) goto label_0x0105fc;
    r25 = [(*v8)[0] frame];
    r26 = DY_SDK_CALL(CGRectGetMinY, r25);
    if (d0 > d10) goto label_0x010618;
    if ((0 + 1) < r19) goto label_0x0105b4;
    r27 = [(id)r18 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r27) goto label_0x0105b0;

label_0x010610: ;
    goto label_0x01061c;
    if (!0) goto label_0x01066c;
    r28 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd97, 0, 1);
    r29 = [0 isHidden];
    r30 = [NSNumber numberWithBool:r29];
    r31 = DY_SDK_CALL(objc_setAssociatedObject, 0, 0x88bd98, r30, 1);
    r32 = [0 setHidden:1];
    r33 = hook_or_fn_0x0113e8(arg0, 0x88bd98, 1, 1);
    r34 = [(id)r33 setOpaque:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x01069c;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd97, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bd98, arg2, arg3);
    if (!r1) goto label_0x0106f4;
    if (!r2) goto label_0x0106f4;
    r3 = [(id)r2 boolValue];
    r4 = [(id)r1 setHidden:r3];

label_0x0106f4: ;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd97, 0, 1);
    r6 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bd98, 0, 1);
    r7 = hook_or_fn_0x011300(arg0, 0x88bd99, 0, 1);
    r8 = hook_or_fn_0x01134c(arg0, 0x88bd93, 0x88bd94, 1);
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd96, 0, 1);
    r10 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd95, 0, 1);
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd95, 0, 1);
    if (!r10) goto label_0x010768;
    r12 = [UIVisualEffectView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r12, 0, 1);
    if (!(r13 & 1)) goto label_0x010768;
    r14 = [(id)arg0 setEffect:r10];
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
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(inputControlBar), v30, arg3);
    if (!(r2 & 1)) goto label_0x010810;
    r3 = [(id)arg0 inputControlBar];
    if (r3) goto label_0x0108a4;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x010894;

label_0x01083c: ;
    if ((*v8) == @selector(handleSegmentViewLayout:)) goto label_0x01084c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7);
    if (d0 hi d9) goto label_0x010880;
    r9 = [(*v8)[0] bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9);
    r11 = [(id)arg0 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11);
    if (d0 > d11) goto label_0x01089c;
    if ((0 + 1) < r5) goto label_0x010840;
    r13 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x01083c;

label_0x010894: ;
    goto label_0x0108a0;
    if (!0) goto label_0x010908;
    r14 = [0 bounds];
    r15 = hook_or_fn_0x00da8c(r14);
    if (!r15) goto label_0x010908;
    r16 = [0 setOpaque:0];
    r17 = hook_or_fn_0x00f9c8(arg0, 0x88bd89, 0);
    r18 = [(id)r17 frame];
    r19 = [0 bounds];
    r20 = DY_SDK_CALL(CGRectEqualToRect, r19, 0x88bd89, 0);
    if ((r20 & 1)) goto label_0x0108f4;
    r21 = [0 bounds];
    r22 = [(id)r17 setFrame:CGRectMake(d0, d1, d2, d3)];
    r23 = hook_or_fn_0x00faf0(0, r17, 0);
    r24 = hook_or_fn_0x00d9e4(r17, arg1, 0);
    if ((*stack_chk_guard) != v8) goto label_0x010934;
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
    if (arg2 hi 8) goto label_0x0109e4;
    if (g_data_0x88b8c0) goto label_0x01097c;
    g_data_0x88b8c0 = DY_SDK_CALL(objc_getClass, "CommentLongPressPanelNormalBaseCell");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "CommentLongPressPanelNormalBaseCell"), arg2, v30);
    if (!(r1 & 1)) goto label_0x010994;
    r2 = [(id)arg1 addObject:arg0];
    goto label_0x0109e4;
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x0109e0;

label_0x0109b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0109c0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x010938((*v8)[0], arg1, (arg2 + 1));
    if ((0 + 1) < r4) goto label_0x0109b4;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0109b0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0109fc;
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
    if (arg1 hi 3) goto label_0x010b8c;
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 sublayers];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x010b08;

label_0x010a78: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x010a88;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x010a88: ;
    r5 = [v8[0] delegate];
    r6 = [UIView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if ((r7 & 1)) goto label_0x010af0;
    r8 = [CAShapeLayer class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x010ad0;
    r10 = [v8[0] fillColor];
    goto label_0x010ad8;

label_0x010ad0: ;
    r11 = [v8[0] backgroundColor];

label_0x010ad8: ;
    r12 = hook_or_fn_0x011124();
    if (!r12) goto label_0x010af0;
    r13 = hook_or_fn_0x010bac(v8[0]);
    r14 = hook_or_fn_0x00da8c(r13);
    if ((r14 & 1)) goto label_0x010b78;
    if ((0 + 1) < r3) goto label_0x010a7c;
    r15 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x010a78;
    r16 = [(id)arg0 subviews];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r17) goto label_0x010b70;

label_0x010b30: ;
    if ((*v8) == (*v8)) goto label_0x010b40;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x010a00((*v8)[0], (arg1 + 1));
    if (r19) goto label_0x010b84;
    if ((0 + 1) < r17) goto label_0x010b34;
    r20 = [(id)r16 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r20) goto label_0x010b30;

label_0x010b70: ;
    goto label_0x010b88;
    goto label_0x010b88;

label_0x010b84: ;
    if ((*stack_chk_guard) != v8) goto label_0x010ba8;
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
    r1 = [CAShapeLayer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x010be8;
    r3 = [(id)arg0 path];
    if (!r3) goto label_0x010be8;
    r4 = DY_SDK_CALL(CGPathIsEmpty, r3, r1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x010c10;
    r5 = [(id)arg0 frame];
    return arg0;

label_0x010c10: ;
    r6 = DY_SDK_CALL(CGPathGetBoundingBox, r3);
    r7 = [(id)arg0 frame];
    r8 = DY_SDK_CALL(CGRectGetMinX, r7);
    r9 = [(id)arg0 bounds];
    r10 = DY_SDK_CALL(CGRectGetMinX, r9);
    r11 = [(id)arg0 frame];
    r12 = DY_SDK_CALL(CGRectGetMinY, r11);
    r13 = [(id)arg0 bounds];
    r14 = DY_SDK_CALL(CGRectGetMinY, r13);
    r15 = DY_SDK_CALL(CGRectOffset, r14);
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
    r1 = [(id)arg0 bounds];
    r2 = hook_or_fn_0x00da8c(r1, arg1, arg2, v30);
    r3 = [(id)arg0 frame];
    r4 = DY_SDK_CALL(CGRectEqualToRect, r3, arg1, arg2, v30);
    if ((r4 & 1)) goto label_0x010ca8;
    r5 = [(id)arg0 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x010ca8: ;
    r6 = [(id)arg2 superview];
    r7 = [(id)arg0 superview];
    if (r6 == arg1) goto label_0x010ce8;
    if (r7 == arg1) goto label_0x010cf8;
    r8 = [(id)arg1 insertSubview:arg0 atIndex:0];
    goto label_0x010cf8;

label_0x010ce8: ;
    if (r7 == arg1) goto label_0x010cf8;
    r9 = [(id)arg1 insertSubview:arg0 belowSubview:arg2];

label_0x010cf8: ;
    if ((r2 & 1)) goto label_0x010d30;
    r10 = [(id)arg0 bounds];
    r11 = hook_or_fn_0x00da8c(r10);
    if (!r11) goto label_0x010d30;
    r12 = [(id)arg0 effect];
    if (!r12) goto label_0x010d30;
    r13 = [(id)arg0 setEffect:0];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd80, 0, 1);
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
    r2 = [(id)g_data_0x88c300 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xc8) count:16];
    if (!r3) goto label_0x010de0;

label_0x010da8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x010db8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x010db8: ;
    r5 = hook_or_fn_0x010e94(v8[0], r1, arg0);
    if ((0 + 1) < r3) goto label_0x010dac;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xc8) count:16];
    if (r6) goto label_0x010da8;
    r7 = [(id)g_data_0x88c2e0 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (!r8) goto label_0x010e48;

label_0x010e10: ;
    if ((*v8) == g_data_0x88c000) goto label_0x010e20;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x010e20: ;
    r10 = hook_or_fn_0x010f00(v8[0], r1, arg0);
    if ((r10 & 1)) goto label_0x010e50;
    if ((0 + 1) < r8) goto label_0x010e14;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0xb8 count:16];
    if (r11) goto label_0x010e10;
    goto label_0x010e7c;
    r12 = hook_or_fn_0x00db40(0, &local_0x0, &local_0x30, &local_0xb8);
    if ((*stack_chk_guard) != &hook_or_fn_0x011078) goto label_0x010e90;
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
    r1 = [(id)arg0 overrideUserInterfaceStyle];
    if (r1 == ((arg1 != 0) ? 0 : arg2)) goto label_0x010ec8;
    r2 = [(id)arg0 setOverrideUserInterfaceStyle:((arg1 != 0) ? 0 : arg2)];

label_0x010ec8: ;
    r3 = [NSNumber numberWithInteger:((arg1 != 0) ? 0 : arg2)];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9a, r3, 1);
    return arg0;
}

// [0x010f00..0x011078] // Refs: UIGlassEffect
DYVal hook_or_fn_0x010f00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = [(id)arg0 overrideUserInterfaceStyle];
    if (r1 != ((arg1 != 0) ? 0 : arg2)) goto label_0x011020;
    r2 = [(id)arg0 effect];
    r3 = [UIGlassEffect class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x011028;
    r5 = [(id)arg0 effect];
    if (!r5) goto label_0x01102c;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd81, arg2, v30);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd82, arg2, v30);
    if (!r6) goto label_0x011048;
    r8 = [(id)r6 boolValue];
    if (arg1 != r8) goto label_0x01104c;
    if (!r7) goto label_0x01104c;
    r9 = [(id)r7 integerValue];
    if (r9 != arg2) goto label_0x01104c;
    r10 = [(id)r5 isInteractive];
    if (!r10) goto label_0x01104c;
    r11 = hook_or_fn_0x00dda4(arg0, arg1, arg2, v30);
    r12 = [(id)r5 tintColor];
    if (r12 == r11) goto label_0x011068;
    r13 = [(id)r5 tintColor];
    r14 = [(id)r13 isEqual:r11];
    goto label_0x01106c;

label_0x011020: ;
    goto label_0x011058;

label_0x01102c: ;
    r15 = [(id)arg0 effect];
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
    r1 = [(id)g_data_0x88c2e0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x01110c;

label_0x0110b4: ;
    if ((*v8) == g_data_0x88c000) goto label_0x0110c4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] setOverrideUserInterfaceStyle:((arg0[0x28] != 0) ? 0 : arg0[0x20])];
    r5 = [(*v8)[0] effect];
    if (!r5) goto label_0x0110f8;
    r6 = hook_or_fn_0x010f00((*v8)[0], arg0[0x28], arg0[0x20]);
    if (!r6) goto label_0x0110f8;
    r7 = hook_or_fn_0x00dcdc((*v8)[0], arg0[0x28], arg0[0x20]);
    if ((0 + 1) < r2) goto label_0x0110b8;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x0110b4;
    if ((*stack_chk_guard) != arg0[0x28]) goto label_0x011120;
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
    r1 = DY_SDK_CALL(CGColorGetAlpha, arg0, arg1, arg2, arg3);
    if (d0 <= 0.99) goto label_0x011154;

label_0x01114c: ;
    goto label_0x0111f0;

label_0x011154: ;
    r2 = DY_SDK_CALL(CGColorGetNumberOfComponents, arg0);
    r3 = DY_SDK_CALL(CGColorGetComponents, arg0);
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
    if (arg1 hi 4) goto label_0x0112e8;
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if ((r2 & 1)) goto label_0x0112e8;
    r3 = [UIImageView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if ((r4 & 1)) goto label_0x0112e8;
    r5 = [UILabel class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, v30, arg3);
    if ((r6 & 1)) goto label_0x0112e8;
    r7 = [UIVisualEffectView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7, v30, arg3);
    if ((r8 & 1)) goto label_0x0112e8;
    r9 = [(id)arg0 backgroundColor];
    r10 = hook_or_fn_0x00eba0(r9, r7, v30, arg3);
    if (!r10) goto label_0x011298;
    r11 = hook_or_fn_0x00f894(arg0, 0x88bd8a, 0x88bd8b, arg3);
    r12 = [UIColor clearColor];
    r13 = [(id)arg0 setBackgroundColor:r12];
    r14 = [(id)arg0 setOpaque:0];
    r15 = [(id)arg0 subviews];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r16) goto label_0x0112e4;

label_0x0112b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0112c4;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = hook_or_fn_0x0111fc((*v8)[0], (arg1 + 1));
    if ((0 + 1) < r16) goto label_0x0112b8;
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r19) goto label_0x0112b4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0112fc;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    r2 = [(id)r1 removeFromSuperview];
    r3 = [(id)g_data_0x88c2e0 removeObject:r1];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg1, 0, 1);
    return r1;
}

// [0x01134c..0x0113e8] // Refs: NSNull
DYVal hook_or_fn_0x01134c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0113d8;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, arg2, arg2, arg3);
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg1, 0, 1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, arg2, 0, 1);
    r5 = [NSNull null];
    r6 = [(id)arg0 setBackgroundColor:((r1 == r5) ? 0 : r1)];
    if (!r2) goto label_0x0113d4;
    r7 = [(id)r2 boolValue];
    r8 = [(id)arg0 setOpaque:r7];
    return arg0;

label_0x0113d4: ;
label_0x0113d8: ;
    return (DYVal)DYVal();
}

// [0x0113e8..0x011434] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x0113e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [UIVisualEffectView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x01141c;
    r3 = [(id)arg0 contentView];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88c428, __global_block_0x0114ec);
    goto label_0x011450;
    return (DYVal)DYVal();
}

// [0x011480..0x0114ec] // Refs: UIControl, UIImageView, UILabel, UIScrollView
DYVal hook_or_fn_0x011480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [UIScrollView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0114c8;
    r3 = [UIVisualEffectView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x0114c8;
    r5 = [UIControl class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x0114c8;
    r7 = [UIImageView class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x0114dc;

label_0x0114c8: ;
    return arg0;
    r9 = [UILabel class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r9);
    goto label_0x0114cc;

label_0x0114cc: ;
label_0x0114dc: ;
    return (DYVal)DYVal();
}

// [0x0114ec..0x011510] // GlobalBlock struct @ 0x739628 | Refs: AWEIMShareImpl.ShareAdditionTextView
DYVal __global_block_invoke_0x0114ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88c420 = DY_SDK_CALL(NSClassFromString, @"AWEIMShareImpl.ShareAdditionTextView");
    return DY_SDK_CALL(NSClassFromString, @"AWEIMShareImpl.ShareAdditionTextView");
}

// [0x011510..0x011540] // GlobalBlock struct @ 0x739648
DYVal __global_block_invoke_0x011510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 traitCollection];
    r2 = [(id)r1 userInterfaceStyle];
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
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd86, 0, 1);
    r4 = [(id)g_data_0x88c318 removeObject:arg0];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd8c, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd8d, arg2, arg3);
    if (!r1) goto label_0x011648;
    if (!r2) goto label_0x011648;
    r3 = [CAShapeLayer class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3, arg2, arg3);
    r5 = [(id)r2 CGColor];
    if (!(r4 & 1)) goto label_0x011644;
    r6 = [(id)r1 setFillColor:r5];
    goto label_0x011648;

label_0x011644: ;
    r7 = [(id)v0 setBackgroundColor:v2];
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd8f);
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd90);
    if (!r8) goto label_0x011690;
    if (!r9) goto label_0x011690;
    r10 = [(id)r9 boolValue];
    r11 = [(id)r8 setHidden:r10];

label_0x011690: ;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd8f, 0, 1);
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd90, 0, 1);
    r14 = hook_or_fn_0x011300(arg0, 0x88bd8e, 0, 1);
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd8c, 0, 1);
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd8d, 0, 1);
    r17 = [(id)g_data_0x88c310 removeObject:arg0];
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
    if (arg1 hi 4) goto label_0x011780;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd8a, v30, arg3);
    if (!r1) goto label_0x011730;
    r2 = hook_or_fn_0x01134c(arg0, 0x88bd8a, 0x88bd8b, arg3);
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x01177c;

label_0x01174c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x01175c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x0116e0((*v8)[0], (arg1 + 1));
    if ((0 + 1) < r4) goto label_0x011750;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x01174c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x011794;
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
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = [(id)r2 isEqualToString:@"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelSheet"];
    return r3;
}

// [0x0117d4..0x011d0c] // Refs: UIImage
DYVal hook_or_fn_0x0117d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x44, local_0x48;
    DYVal stack_chk_guard, v0, v1, v10, v11, v15, v16, v25, v4, v5, v7, v8, w1, w2;
    if (!arg0) goto label_0x01181c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bda4, arg2, arg3);
    r2 = [(id)r1 boolValue];
    if (!r2) goto label_0x011828;
    goto label_0x011b20;

label_0x011828: ;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bda5);
    if (!r3) goto label_0x011854;
    goto label_0x011b1c;
    r4 = [(id)arg0 CGImage];
    if (!r4) goto label_0x011b14;
    r5 = DY_SDK_CALL(CGImageGetWidth, r4, 0x88bda5);
    r6 = DY_SDK_CALL(CGImageGetHeight, r4, 0x88bda5);
    if (!r5) goto label_0x011b14;
    if (!r6) goto label_0x011b14;
    r7 = DY_SDK_CALL(calloc, r6, 1);
    if (!r7) goto label_0x011b14;
    r8 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r7, 1);
    r9 = DY_SDK_CALL(CGBitmapContextCreate, r7, r5, r6, 8);
    r10 = DY_SDK_CALL(CGColorSpaceRelease, r8, r5, r6, 8);
    if (!r9) goto label_0x011b10;
    r11 = DY_SDK_CALL(CGContextDrawImage, r9, r4, r6, 8);

label_0x011904: ;
    if (v15 == r6) goto label_0x0119c8;

label_0x011924: ;
    if (v1 == r5) goto label_0x0119bc;
    if ((((v1 >= v11) ? 0 : w2) & 1)) goto label_0x0119b0;

label_0x01194c: ;
    if (v7 == 2) goto label_0x011970;
    goto label_0x01194c;

label_0x011970: ;
    if (v5[0x3] hi 5) goto label_0x0119b0;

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
    if ((((v0 >= v11) ? 0 : w1) & 1)) goto label_0x011a18;

label_0x011a18: ;
    goto label_0x0119f4;

label_0x011a20: ;
    goto label_0x0119dc;

label_0x011a2c: ;
    if (v10 < (v15 << 1)) goto label_0x011cd0;
    r12 = DY_SDK_CALL(malloc);
    r13 = DY_SDK_CALL(calloc, r6, 1);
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
    1[0] = (0 + r6);
    goto label_0x011aa0;

label_0x011b00: ;
    goto label_0x011a84;
    r15 = DY_SDK_CALL(free, (r7 + v25));
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x011d08;
    return arg0;

label_0x011b48: ;
    r16 = DY_SDK_CALL(free, r12);
    r17 = DY_SDK_CALL(free, r13);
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
    r19 = DY_SDK_CALL(free, r12);
    r20 = DY_SDK_CALL(free, r13);
    if (!(0 & 1)) goto label_0x011cd0;
    r21 = DY_SDK_CALL(CGBitmapContextCreateImage, 1);
    if (!r21) goto label_0x011cd0;
    r22 = [(id)arg0 scale];
    r23 = [(id)arg0 imageOrientation];
    r24 = [UIImage imageWithCGImage:r21 scale:r23 orientation:v4];
    r25 = DY_SDK_CALL(CGImageRelease, r21, r21, r23);
    r26 = DY_SDK_CALL(objc_setAssociatedObject, r24, 0x88bda4, kCFBooleanTrue, 1);

label_0x011cd0: ;
    r27 = DY_SDK_CALL(CGContextRelease, UIImage);
    r28 = DY_SDK_CALL(free, r7);
    if (r24 == arg0) goto label_0x011cf4;
    goto label_0x011d00;

label_0x011cf4: ;
    r29 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bda4, kCFBooleanTrue, 1);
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
    r1 = [(id)arg0 imageView];
    r2 = hook_or_fn_0x011d84(r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9c, arg2, arg3);
    r4 = [(id)r3 removeFromSuperview];
    r5 = [(id)g_data_0x88c2e0 removeObject:r3];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9c, 0, 1);
    r7 = [(id)g_data_0x88c2f0 removeObject:arg0];
    return r3;
}

// [0x011d84..0x011eac]
DYVal hook_or_fn_0x011d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (!r1) goto label_0x011e9c;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9b, 0, 1);
    r3 = [(id)g_data_0x88c2f8 removeObject:arg0];
    r4 = [(id)arg0 image];
    r5 = [(id)r1 installedImage];
    if (r4 != r5) goto label_0x011e18;
    r6 = [(id)r1 nativeImage];
    r7 = [(id)arg0 setImage:r6];

label_0x011e18: ;
    r8 = [(id)arg0 backgroundColor];
    r9 = [(id)r1 installedColor];
    if (r8 == r9) goto label_0x011e7c;
    r10 = [(id)arg0 backgroundColor];
    r11 = [(id)r1 installedColor];
    r12 = [(id)r10 isEqual:r11];
    if ((r12 & 1)) goto label_0x011e84;
    goto label_0x011e9c;

label_0x011e84: ;
    r13 = [(id)r1 nativeColor];
    r14 = [(id)arg0 setBackgroundColor:r13];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9b, arg2, arg3);
    if (r1) goto label_0x01205c;
    r2 = [DKShareCircleImageState new];
    r3 = [(id)arg0 image];
    r4 = [(id)r2 setNativeImage:r3];
    r5 = [(id)r2 nativeImage];
    r6 = hook_or_fn_0x0117d4(r5, 0x88bd9b, r3, arg3);
    r7 = [(id)r2 setInstalledImage:r6];
    r8 = [(id)arg0 backgroundColor];
    r9 = [(id)r2 setNativeColor:r8];
    r10 = [(id)r2 nativeColor];
    r11 = hook_or_fn_0x00eba0(r10, 0x88bd9b, r8, arg3);
    if (!r11) goto label_0x011f84;
    r12 = [UIColor clearColor];
    goto label_0x011f94;

label_0x011f84: ;
    r13 = [(id)r2 nativeColor];
    r14 = [(id)r2 setInstalledColor:r13];
    r15 = [(id)arg0 image];
    r16 = [(id)r2 installedImage];
    if (r15 == r16) goto label_0x011ff0;
    r17 = [(id)r2 installedImage];
    r18 = [(id)arg0 setImage:r17];

label_0x011ff0: ;
    r19 = [(id)arg0 backgroundColor];
    r20 = [(id)r2 installedColor];
    if (r19 == r20) goto label_0x012038;
    r21 = [(id)r2 installedColor];
    r22 = [(id)arg0 setBackgroundColor:r21];

label_0x012038: ;
    r23 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9b, r2, 1);
    r24 = [(id)g_data_0x88c2f8 addObject:arg0];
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
    r1 = [(id)arg0 imageView];
    if (!r1) goto label_0x012294;
    r2 = hook_or_fn_0x011eac(r1, v30, arg2, arg3);
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9c, arg2, arg3);
    if (r3) goto label_0x012294;
    r4 = [(id)r1 superview];
    if (!r4) goto label_0x012290;
    r5 = [[DKShareCircleGlassView alloc] initWithEffect:0];
    r6 = [(id)r5 setUserInteractionEnabled:0];
    r7 = [(id)r5 setTranslatesAutoresizingMaskIntoConstraints:0];
    r8 = [UICornerConfiguration capsuleConfiguration];
    r9 = [(id)r5 setCornerConfiguration:r8];
    r10 = [(id)r5 setFlexSourceView:arg0];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9c, r5, 1);
    r12 = [(id)g_data_0x88c2e0 addObject:r5];
    r13 = [(id)g_data_0x88c2f0 addObject:arg0];
    r14 = [(id)r4 insertSubview:r5 belowSubview:r1];
    r15 = [(id)r5 leadingAnchor];
    r16 = [(id)r1 leadingAnchor];
    r17 = [(id)r15 constraintEqualToAnchor:r16];
    r18 = [(id)r5 topAnchor];
    r19 = [(id)r1 topAnchor];
    r20 = [(id)r18 constraintEqualToAnchor:r19];
    r21 = [(id)r5 widthAnchor];
    r22 = [(id)r1 widthAnchor];
    r23 = [(id)r21 constraintEqualToAnchor:r22];
    r24 = [(id)r5 heightAnchor];
    r25 = [(id)r1 heightAnchor];
    r26 = [(id)r24 constraintEqualToAnchor:r25];
    r27 = [NSArray arrayWithObjects:&local_0x48 count:4];
    r28 = [NSLayoutConstraint activateConstraints:r27];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0122ac;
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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x012920;
    r2 = hook_or_fn_0x00d9bc(r1, v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x0122e8;
    if (!g_data_0x88bd87) goto label_0x012920;

label_0x0122e8: ;
    r3 = hook_or_fn_0x012938(arg0);
    r4 = [(id)r3 isViewLoaded];
    if (!r4) goto label_0x01291c;
    if (!(r2 & 1)) goto label_0x012428;
    r5 = [(id)g_data_0x88c2e8 addObject:arg0];
    r6 = [(id)r3 view];
    r7 = hook_or_fn_0x00fdb0(r6, arg0);
    r8 = [(id)r3 view];
    r9 = hook_or_fn_0x00dc1c(r8, arg0);
    r10 = hook_or_fn_0x00fe6c(arg0, arg0);
    r11 = [CATransaction begin];
    r12 = [CATransaction setDisableActions:1];
    r13 = [(id)r3 view];
    if (r10) goto label_0x0123a4;
    r14 = [(id)r3 view];
    r15 = [(id)r13 backgroundColor];
    r16 = hook_or_fn_0x00eba0(r15, 1);
    r17 = DY_SDK_CALL(objc_getAssociatedObject, r13, 0x88bda2, 1);
    if (!r16) goto label_0x012434;
    if (r17) goto label_0x0123fc;
    r18 = DY_SDK_CALL(objc_setAssociatedObject, r13, 0x88bda2, r15, 1);
    r19 = [UIColor clearColor];
    r20 = [(id)r13 setBackgroundColor:r19];
    g_data_0x88bd87 = 1;
    goto label_0x01243c;

label_0x012428: ;
    r21 = hook_or_fn_0x012a3c(arg0);
    goto label_0x01291c;
    if (!r19) goto label_0x012494;

label_0x01243c: ;
    r22 = DY_SDK_CALL(objc_getAssociatedObject, r13, 0x88bda3);
    if (r22) goto label_0x01253c;
    r23 = [(id)r13 subviews];
    r24 = [(id)r23 firstObject];
    r25 = [UIVisualEffectView class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x01249c;

label_0x012494: ;
    goto label_0x012560;

label_0x01249c: ;
    r27 = hook_or_fn_0x00fb4c();
    r28 = [(id)r14 layer];
    r29 = [(id)r28 cornerRadius];
    r30 = [UICornerRadius containerConcentricRadiusWithMinimum:v2];
    r31 = [UICornerConfiguration configurationWithUniformTopRadius:r30 bottomLeftRadius:0 bottomRightRadius:0];
    r32 = [(id)r27 setCornerConfiguration:r31];
    r33 = [(id)r27 setFlexSourceView:r13];
    r34 = DY_SDK_CALL(objc_setAssociatedObject, r13, 0x88bda3, r27, 1);
    r35 = [(id)g_data_0x88c2e0 addObject:r27];
    g_data_0x88bd87 = 1;
    r36 = [(id)r27 frame];
    r37 = [(id)r13 bounds];
    r38 = DY_SDK_CALL(CGRectEqualToRect, r37, 0x88bda3, r27, 1);
    if ((r38 & 1)) goto label_0x012558;
    r39 = [(id)r13 bounds];
    r40 = [(id)r27 setFrame:CGRectMake(20, d1, d2, d3)];
    r41 = hook_or_fn_0x00faf0(r13, r27, r27, 1);
    if (r10) goto label_0x012570;
    r42 = hook_or_fn_0x012c0c(r3, r27, r27, 1);
    if (!r42) goto label_0x012794;
    r43 = DY_SDK_CALL(objc_getAssociatedObject, r42, 0x88bda0, r27, 1);
    if (r43) goto label_0x012684;
    r44 = [(id)r42 overrideUserInterfaceStyle];
    r45 = [NSNumber numberWithInteger:r44];
    r46 = DY_SDK_CALL(objc_setAssociatedObject, r42, 0x88bda0, r45, 1);
    r47 = [(id)r42 configuration];
    if (!r47) goto label_0x01262c;
    r48 = [(id)r42 configuration];
    r49 = DY_SDK_CALL(objc_setAssociatedObject, r42, 0x88bd9d, r48, 1);

label_0x01262c: ;
    r50 = [(id)r42 currentImage];
    if (!r50) goto label_0x012648;
    goto label_0x012670;

label_0x012648: ;
    r51 = [(id)r42 imageView];
    r52 = [(id)r51 image];
    if (!r52) goto label_0x012684;

label_0x012670: ;
    r53 = DY_SDK_CALL(objc_setAssociatedObject, r42, 0x88bd9e, r52, 1);
    r54 = [(id)g_data_0x88c300 addObject:r42];
    r55 = hook_or_fn_0x00dcb4(r54, 0x88bd9e, r42, 1);
    r56 = [(id)r3 view];
    r57 = hook_or_fn_0x00dc1c(r56, 0x88bd9e, r42, 1);
    r58 = hook_or_fn_0x010e94(r42, r55, r57, 1);
    r59 = hook_or_fn_0x00dcb4(r56, r55, r57, 1);
    if (r59) goto label_0x01278c;
    r60 = DY_SDK_CALL(objc_opt_respondsToSelector, UIButtonConfiguration, @selector(glassButtonConfiguration), r57, 1);
    if (!(r60 & 1)) goto label_0x012788;
    r61 = hook_or_fn_0x012e74(r42, @selector(glassButtonConfiguration), r57, 1);
    r62 = DY_SDK_CALL(objc_getAssociatedObject, r42, 0x88bd9e, r57, 1);
    r63 = [UIButtonConfiguration glassButtonConfiguration];
    r64 = [(id)r63 setCornerStyle:4];
    r65 = [(id)r63 setContentInsets:4];
    if (!r62) goto label_0x012758;
    r66 = hook_or_fn_0x0117d4(r62, 0x88bd9e, 4, 1);
    r67 = [(id)r63 setImage:r66];
    r68 = [(id)r42 setConfiguration:r63];
    r69 = DY_SDK_CALL(objc_setAssociatedObject, r42, 0x88bd9f, @(9007199261271543), 1);
    goto label_0x012794;
    r70 = hook_or_fn_0x012d30(r42, r3, @(9007199261271543), 1);
    r71 = [(id)r3 isViewLoaded];
    if (!r71) goto label_0x012828;
    r72 = [NSMutableArray array];
    r73 = [(id)r3 view];
    r74 = hook_or_fn_0x012ec4(r73, r72, 0, 1);
    r75 = [(id)r72 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r75) goto label_0x012820;

label_0x0127f4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x012804;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r72);
    r77 = hook_or_fn_0x012068((*v8)[0]);
    if ((0 + 1) < r75) goto label_0x0127f8;
    r78 = [(id)r72 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r78) goto label_0x0127f4;
    r79 = hook_or_fn_0x012f8c(r3, &local_0x50, &local_0x10, &local_0x50);
    if (!r72) goto label_0x0128e0;
    r80 = [(id)r72 isHidden];
    if ((r80 & 1)) goto label_0x0128e0;
    r81 = hook_or_fn_0x010450(r72, &local_0x50, &local_0x10, &local_0x50);
    r82 = hook_or_fn_0x0113e8(r72, &local_0x50, &local_0x10, &local_0x50);
    if (!r82) goto label_0x0128cc;
    r83 = hook_or_fn_0x00f9c8(r72, 0x88bd99, r72, &local_0x50);
    r84 = [(id)r83 frame];
    r85 = [(id)r82 bounds];
    r86 = DY_SDK_CALL(CGRectEqualToRect, r85, 0x88bd99, r72, &local_0x50);
    if ((r86 & 1)) goto label_0x0128b8;
    r87 = [(id)r82 bounds];
    r88 = [(id)r83 setFrame:CGRectMake(d0, d1, d2, d3)];
    r89 = hook_or_fn_0x00faf0(r82, r83, r72, &local_0x50);
    r90 = hook_or_fn_0x00d9e4(r83, r3, r72, &local_0x50);
    r91 = hook_or_fn_0x00f44c(r72, r3, r72, &local_0x50);

label_0x0128e0: ;
    if (!r78) goto label_0x0128ec;
    r92 = hook_or_fn_0x0107b8(r78, r3);
    r93 = [CATransaction commit];
    if (!r27) goto label_0x012914;
    r94 = hook_or_fn_0x010d44(r9, r3);
    r95 = hook_or_fn_0x00d9e4(r27, r3);
    if ((*stack_chk_guard) != v8) goto label_0x012934;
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
    g_data_0x88c430 = DY_SDK_CALL(objc_getClass, "AWESharePanelViewController");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWESharePanelViewController"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x012988;
    goto label_0x012a20;

label_0x012988: ;
    r2 = [UINavigationController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2);
    if (!(r3 & 1)) goto label_0x0129c4;
    r4 = [(id)arg0 topViewController];
    r5 = hook_or_fn_0x012938(r4, r2);
    goto label_0x012a20;
    r6 = [(id)arg0 childViewControllers];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x012a18;

label_0x0129e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0129f0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x012938((*v8)[0]);
    if (r9) goto label_0x0129bc;
    if ((0 + 1) < r7) goto label_0x0129e4;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x0129e0;

label_0x012a1c: ;
    if ((*stack_chk_guard) != v8) goto label_0x012a38;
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
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x012aac;
    r3 = hook_or_fn_0x013094(r1, v30, arg2, arg3);
    r4 = hook_or_fn_0x012c0c(r1, v30, arg2, arg3);
    r5 = hook_or_fn_0x013154(r4, v30, arg2, arg3);
    r6 = [(id)r1 view];
    r7 = hook_or_fn_0x013298(r6, v30, arg2, arg3);
    r8 = [(id)g_data_0x88c2f8 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x012b48;

label_0x012ad8: ;
    if ((*v8) == g_data_0x88c000) goto label_0x012ae8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x012ae8: ;
    r11 = [(id)r1 view];
    if (!r11) goto label_0x012b28;
    r12 = [(id)r1 view];
    r13 = [v8[0] isDescendantOfView:r12];
    if (!r13) goto label_0x012b30;

label_0x012b28: ;
    r14 = hook_or_fn_0x011d84(v8[0]);
    if ((0 + 1) < r9) goto label_0x012adc;
    r15 = [(id)r8 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x012ad8;
    r16 = [(id)g_data_0x88c2f0 allObjects];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r17) goto label_0x012be0;

label_0x012b74: ;
    if ((*v8) == g_data_0x88c000) goto label_0x012b84;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r19 = [(id)r1 view];
    if (!r19) goto label_0x012bc0;
    r20 = [(id)r1 view];
    r21 = [(*v8)[0] isDescendantOfView:r20];
    if (!r21) goto label_0x012bc8;

label_0x012bc0: ;
    r22 = hook_or_fn_0x011d0c((*v8)[0]);
    if ((0 + 1) < r17) goto label_0x012b78;
    r23 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r23) goto label_0x012b74;
    r24 = [(id)g_data_0x88c2e8 removeObject:arg0];
    if ((*stack_chk_guard) != 0x88c000) goto label_0x012c08;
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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x012d04;
    r2 = [(id)arg0 view];
    r3 = [NSMutableArray arrayWithObject:r2];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x012d0c;
    r5 = [(id)r3 lastObject];
    r6 = [(id)r3 removeLastObject];
    r7 = [UIButton class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7, r2, arg3);
    if (!(r8 & 1)) goto label_0x012cb0;
    r9 = [(id)r5 accessibilityLabel];
    r10 = [(id)r9 isEqualToString:@"关闭"];
    if ((r10 & 1)) goto label_0x012d10;
    r11 = [(id)r5 subviews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r12) goto label_0x012cf8;

label_0x012ccc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x012cdc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r12) goto label_0x012cd0;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r15) goto label_0x012ccc;
    goto label_0x012c64;

label_0x012d04: ;
    goto label_0x012d14;

label_0x012d0c: ;
    if ((*stack_chk_guard) != v8) goto label_0x012d2c;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9e, v30, arg3);
    if (!r1) goto label_0x012da8;
    r2 = hook_or_fn_0x0117d4(r1, 0x88bd9e, v30, arg3);
    r3 = [(id)arg0 configuration];
    if (!r3) goto label_0x012d9c;
    r4 = [(id)arg0 setConfiguration:0];

label_0x012d9c: ;
    r5 = [(id)arg0 setImage:r2 forState:0];

label_0x012da8: ;
    r6 = [(id)arg0 superview];
    if (!r6) goto label_0x012e5c;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bda1);
    if (r7) goto label_0x012e28;
    r8 = hook_or_fn_0x00fb4c(r7, 0x88bda1);
    r9 = [UICornerConfiguration capsuleConfiguration];
    r10 = [(id)r8 setCornerConfiguration:r9];
    r11 = [(id)r8 setFlexSourceView:arg0];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bda1, r8, 1);
    r13 = [(id)g_data_0x88c2e0 addObject:r8];
    r14 = [(id)r8 setAutoresizingMask:0];
    r15 = [(id)arg0 frame];
    r16 = hook_or_fn_0x010c58(r8, r6, arg0, 1);
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9f, 0x800730, 1);
    r18 = hook_or_fn_0x00d9e4(r8, arg1, 0x800730, 1);
    return arg0;

label_0x012e28: ;
label_0x012e5c: ;
    return (DYVal)DYVal();
}

// [0x012e74..0x012ec4]
DYVal hook_or_fn_0x012e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bda1, arg2, arg3);
    r2 = [(id)r1 removeFromSuperview];
    r3 = [(id)g_data_0x88c2e0 removeObject:r1];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bda1, 0, 1);
    return r1;
}

// [0x012ec4..0x012f8c] // Refs: AWESharePanelFunctionCell
DYVal hook_or_fn_0x012ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x012f70;
    if (arg2 hi 12) goto label_0x012f70;
    if (g_data_0x88b8c8) goto label_0x012f08;
    g_data_0x88b8c8 = DY_SDK_CALL(objc_getClass, "AWESharePanelFunctionCell");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWESharePanelFunctionCell"), arg2, v30);
    if (!(r1 & 1)) goto label_0x012f20;
    r2 = [(id)arg1 addObject:arg0];
    goto label_0x012f70;
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x012f6c;

label_0x012f3c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x012f4c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x012ec4((*v8)[0], arg1, (arg2 + 1));
    if ((0 + 1) < r4) goto label_0x012f40;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x012f3c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x012f88;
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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x01307c;
    r2 = hook_or_fn_0x011434(r1, arg1, arg2, v30);
    if (g_data_0x88c438) goto label_0x012fd8;
    g_data_0x88c438 = DY_SDK_CALL(objc_getClass, "AWEIMShareInputEmoticonToolBarView");
    r3 = [(id)arg0 view];
    r4 = [(id)r3 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x013078;

label_0x013010: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x013020;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    if (!r2) goto label_0x013044;
    if ((*arg1)) goto label_0x013044;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r2);
    if (!(r7 & 1)) goto label_0x013044;
    *arg1 = (*v8)[0];

label_0x013044: ;
    if (!DY_SDK_CALL(objc_getClass, "AWEIMShareInputEmoticonToolBarView")) goto label_0x013064;
    if ((*arg2)) goto label_0x013064;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(objc_getClass, "AWEIMShareInputEmoticonToolBarView"));
    if (!(r8 & 1)) goto label_0x013064;
    *arg2 = (*v8)[0];
    if ((0 + 1) < r5) goto label_0x013014;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x013010;
    if ((*stack_chk_guard) != (*arg2)) goto label_0x013090;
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
    r2 = [NSMutableArray array];
    r3 = hook_or_fn_0x00f4e4(v19, r2, 0, arg3);
    r4 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r4) goto label_0x01311c;

label_0x0130f0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x013100;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r6 = hook_or_fn_0x011540((*v8)[0]);
    if ((0 + 1) < r4) goto label_0x0130f4;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r7) goto label_0x0130f0;
    r8 = hook_or_fn_0x0106a0(v19, &local_0x0, &local_0x58);

label_0x01312c: ;
    if (!v20) goto label_0x013138;
    r9 = hook_or_fn_0x011598(v20);
    if ((*stack_chk_guard) != v8) goto label_0x013150;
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
    r1 = [(id)g_data_0x88c300 removeObject:arg0];
    r2 = hook_or_fn_0x012e74(arg0, v30, arg0, arg3);
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9d, arg0, arg3);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9e, arg0, arg3);
    if (!r3) goto label_0x013260;
    r5 = [(id)arg0 setConfiguration:r3];

label_0x0131c0: ;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bda0);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9a);
    if (!r6) goto label_0x01321c;
    if (!r7) goto label_0x01321c;
    r8 = [(id)arg0 overrideUserInterfaceStyle];
    r9 = [(id)r7 integerValue];
    if (r8 != r9) goto label_0x01321c;
    r10 = [(id)r6 integerValue];
    r11 = [(id)arg0 setOverrideUserInterfaceStyle:r10];

label_0x01321c: ;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bda0, 0, 1);
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9a, 0, 1);
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9d, 0, 1);
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9e, 0, 1);
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd9f, 0, 1);

label_0x013254: ;
    return arg0;

label_0x013260: ;
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd9f);
    if (!r17) goto label_0x0131c0;
    r18 = [(id)arg0 setConfiguration:0];
    if (!r4) goto label_0x0131c0;
    r19 = [(id)arg0 setImage:r4 forState:0];
    goto label_0x0131c0;
    return (DYVal)DYVal();
}

// [0x013298..0x013304]
DYVal hook_or_fn_0x013298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bda2, arg2, arg3);
    if (!r1) goto label_0x0132f4;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bda3, arg2, arg3);
    r3 = [(id)r2 removeFromSuperview];
    r4 = [(id)arg0 setBackgroundColor:r1];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bda2, 0, 1);
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bda3, 0, 1);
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x013384;
    return __global_block_invoke_0x013398(r1, arg1, arg2, arg3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x013398, arg2, arg3);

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
    r2 = UIScreen.mainScreen;
    r3 = [(id)r2 traitCollection];
    r4 = [(id)r3 userInterfaceStyle];

label_0x0133f8: ;
    r5 = hook_or_fn_0x010d44(r4);
    r6 = hook_or_fn_0x00d9bc(r5);
    if ((r6 & 1)) goto label_0x0136f4;
    r7 = [(id)g_data_0x88c2f8 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xd8) count:16];
    if (!r8) goto label_0x013488;

label_0x01344c: ;

label_0x013450: ;
    if ((*v8) == g_data_0x88c000) goto label_0x013460;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x013460: ;
    r10 = hook_or_fn_0x011d84(v8[0]);
    if ((0 + 1) < r8) goto label_0x013450;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xd8) count:16];
    if (r11) goto label_0x01344c;
    r12 = [(id)g_data_0x88c2f0 allObjects];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x100 objects:&local_0x388 count:16];
    if (!r13) goto label_0x0134f8;

label_0x0134bc: ;

label_0x0134c0: ;
    if ((*v8) == (*v8)) goto label_0x0134d0;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x0134d0: ;
    r15 = hook_or_fn_0x011d0c(v8[0]);
    if ((0 + 1) < r13) goto label_0x0134c0;
    r16 = [(id)r12 countByEnumeratingWithState:&local_0x100 objects:&local_0x388 count:16];
    if (r16) goto label_0x0134bc;
    r17 = [(id)g_data_0x88c2e8 allObjects];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0xc0 objects:&local_0x308 count:16];
    if (!r18) goto label_0x0135b8;

label_0x013528: ;

label_0x01352c: ;
    if ((*v8) == (*v8)) goto label_0x01353c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x01353c: ;
    r20 = hook_or_fn_0x012938(v8[0]);
    r21 = [(id)r20 isViewLoaded];
    if (!r21) goto label_0x013598;
    r22 = hook_or_fn_0x013094(r20);
    r23 = hook_or_fn_0x012c0c(r20);
    r24 = hook_or_fn_0x013154(r23);
    r25 = [(id)r20 view];
    r26 = hook_or_fn_0x013298(r25);
    if ((0 + 1) < r18) goto label_0x01352c;
    r27 = [(id)r17 countByEnumeratingWithState:&local_0xc0 objects:&local_0x308 count:16];
    if (r27) goto label_0x013528;
    r28 = [(id)g_data_0x88c2e8 removeAllObjects];
    r29 = [(id)g_data_0x88c308 allObjects];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0x80 objects:&local_0x280 count:16];
    if (!r30) goto label_0x013628;

label_0x0135f0: ;
    if ((*v8) == (*v8)) goto label_0x013600;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x013600: ;
    r32 = hook_or_fn_0x00fb80(v8[0]);
    if ((0 + 1) < r30) goto label_0x0135f4;
    r33 = [(id)r29 countByEnumeratingWithState:&local_0x80 objects:&local_0x280 count:16];
    if (r33) goto label_0x0135f0;
    r34 = [(id)g_data_0x88c310 allObjects];
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x40 objects:&local_0x200 count:16];
    if (!r35) goto label_0x013688;

label_0x013658: ;
    if ((*v8) == g_data_0x88c000) goto label_0x013668;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);
    r37 = hook_or_fn_0x0115d0((*v8)[0]);
    if ((0 + 1) < r35) goto label_0x01365c;
    r38 = [(id)r34 countByEnumeratingWithState:&local_0x40 objects:&local_0x200 count:16];
    if (r38) goto label_0x013658;
    r39 = [(id)g_data_0x88c308 removeAllObjects];
    r40 = [(id)g_data_0x88c318 allObjects];
    r41 = [(id)r40 countByEnumeratingWithState:&local_0x0 objects:&local_0x180 count:16];
    if (!r41) goto label_0x0136f0;

label_0x0136bc: ;
    if ((*v8) == (*(*v8))) goto label_0x0136cc;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);
    r43 = hook_or_fn_0x011540((*v8)[0]);
    if ((0 + 1) < r41) goto label_0x0136c0;
    r44 = [(id)r40 countByEnumeratingWithState:&local_0x0 objects:&local_0x180 count:16];
    if (r44) goto label_0x0136bc;
    r45 = [(id)g_data_0x88c2e8 allObjects];
    r46 = [(id)r45 countByEnumeratingWithState:&local_0x280 objects:(v29 - 0xd8) count:16];
    if (!r46) goto label_0x013770;

label_0x013724: ;

label_0x013728: ;
    if ((*v8) == (*(*v8))) goto label_0x013738;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r45);

label_0x013738: ;
    r48 = [v8[0] viewIfLoaded];
    r49 = [(id)r48 setNeedsLayout];
    if ((0 + 1) < r46) goto label_0x013728;
    r50 = [(id)r45 countByEnumeratingWithState:&local_0x280 objects:(v29 - 0xd8) count:16];
    if (r50) goto label_0x013724;
    r51 = [(id)g_data_0x88c308 allObjects];
    r52 = [(id)r51 countByEnumeratingWithState:&local_0x200 objects:&local_0x388 count:16];
    if (!r52) goto label_0x0137f0;

label_0x0137a8: ;

label_0x0137ac: ;
    if ((*v8) == g_data_0x88c000) goto label_0x0137bc;
    r53 = DY_SDK_CALL(objc_enumerationMutation, r51);

label_0x0137bc: ;
    r54 = [v8[0] viewIfLoaded];
    r55 = [(id)r54 setNeedsLayout];
    if ((0 + 1) < r52) goto label_0x0137ac;
    r56 = [(id)r51 countByEnumeratingWithState:&local_0x200 objects:&local_0x388 count:16];
    if (r56) goto label_0x0137a8;
    r57 = [(id)g_data_0x88c2f0 allObjects];
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x180 objects:&local_0x308 count:16];
    if (!r58) goto label_0x013874;

label_0x013828: ;

label_0x01382c: ;
    if ((*v8) == (*v8)) goto label_0x01383c;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);

label_0x01383c: ;
    if (!r6) goto label_0x013858;
    r60 = hook_or_fn_0x038560(26, 0, 0);
    if (!r60) goto label_0x013858;
    r61 = hook_or_fn_0x012068(v8[0], 26, 0, 0);
    if ((0 + 1) < r58) goto label_0x01382c;
    r62 = [(id)r57 countByEnumeratingWithState:&local_0x180 objects:&local_0x308 count:16];
    if (r62) goto label_0x013828;
    if ((*stack_chk_guard) != v8) goto label_0x01388c;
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
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x013938;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(viewController), arg2, arg3);
    if (!(r2 & 1)) goto label_0x0138e0;
    r3 = [(id)arg0 viewController];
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
    r3 = [NSThread isMainThread];
    if (!r3) goto label_0x013d2c;
    r4 = hook_or_fn_0x00d9bc(r3, 26, 0, 0);
    if (!(r4 & 1)) goto label_0x013c30;
    r5 = [(id)arg0 superview];
    r6 = hook_or_fn_0x011434(r5, 26, 0, 0);

label_0x013bf4: ;
    if (!r5) goto label_0x013c60;
    if (0 hi 7) goto label_0x013c60;
    if (!r6) goto label_0x013c14;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if ((r7 & 1)) goto label_0x013c5c;
    r8 = [(id)r5 superview];
    goto label_0x013bf4;

label_0x013c30: ;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd7f);
    if (!r9) goto label_0x013d2c;
    r10 = hook_or_fn_0x011540(arg0, 0x88bd7f);
    goto label_0x013d2c;

label_0x013c5c: ;

label_0x013c60: ;
    if (!w8) goto label_0x013d28;
    if (!r6) goto label_0x013d28;
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r6);
    if (!(r11 & 1)) goto label_0x013d28;
    r12 = hook_or_fn_0x00f3d4(r9, r6);
    r13 = hook_or_fn_0x00ebd0(r9, r6);
    if (!r13) goto label_0x013c9c;
    goto label_0x013cc4;

label_0x013c9c: ;
    if (g_data_0x88c430) goto label_0x013cb4;
    g_data_0x88c430 = DY_SDK_CALL(objc_getClass, "AWESharePanelViewController");
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, DY_SDK_CALL(objc_getClass, "AWESharePanelViewController"));
    if (!(r14 & 1)) goto label_0x013d24;
    r15 = [(id)arg0 bounds];
    r16 = hook_or_fn_0x00da8c(r15, DY_SDK_CALL(objc_getClass, "AWESharePanelViewController"));
    if (!r16) goto label_0x013d24;
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd7f);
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
    r1 = [super layoutSubviews];
    r2 = hook_or_fn_0x00d9bc(r1, @selector(layoutSubviews));
    if (!r2) goto label_0x00d9b4;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x00d9b4;
    r4 = hook_or_fn_0x00d9e4(self, 0, 0, 0);

label_0x00d9b4: ;
    return;
}

@end
