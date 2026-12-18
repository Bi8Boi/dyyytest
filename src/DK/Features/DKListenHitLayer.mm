// ============================================================================
//  DKListenHitLayer.mm
//  Subsystem : DK / Features
//  Hierarchy : DKListenHitLayer : UIView
//  Layout    : Binary Class @ 0x8898a0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 0 properties, 7 methods, 25 helper/hook funcs
//  Pref Keys : DYInsFeedMenuGlass, DYInsFeedMenuGlassClear
//  Class Refs: AWELongPressPanelSettingCell, AWEModernLongPressPanelUIConfig, CAShapeLayer, CATransaction, DKGlassFlexView, DKListenHitRegion, DUXVisualEffectView, NSHashTable (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4d744c..0x4d74e4]
DYVal hook_or_fn_0x4d744c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;

label_0x4d747c: ;
    if (arg0 == 0) goto label_0x4d74cc;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x4d74cc;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 > d8) goto label_0x4d74cc;
    if (!arg2) goto label_0x4d74b0;
    r3 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r3) goto label_0x4d74cc;

label_0x4d74b0: ;
    r4 = DYMsg(arg0, @selector(superview));
    goto label_0x4d747c;
    return r4;

label_0x4d74cc: ;
    return (DYVal)DYVal();
}

// [0x4d77f4..0x4d781c]
DYVal hook_or_fn_0x4d77f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891528)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d781c..0x4d7844]
DYVal hook_or_fn_0x4d781c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891530)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d7844..0x4d786c]
DYVal hook_or_fn_0x4d7844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891538)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d786c..0x4d7894]
DYVal hook_or_fn_0x4d786c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891548)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d7894..0x4d78bc]
DYVal hook_or_fn_0x4d7894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891550)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d78bc..0x4d78e4]
DYVal hook_or_fn_0x4d78bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891558)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d78e4..0x4d790c]
DYVal hook_or_fn_0x4d78e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891568)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d790c..0x4d7934]
DYVal hook_or_fn_0x4d790c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x891570)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4d8148(arg0, arg1, arg2, arg3);
}

// [0x4d7934..0x4d799c]
DYVal hook_or_fn_0x4d7934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v4;
    r1 = hook_or_fn_0x4d7c30(v4, arg1, arg2, arg3);
    if (!r1) goto label_0x4d7970;
    r2 = DYCallSDK(objc_setAssociatedObject, arg3, 0x88bf6a, kCFBooleanTrue, 1);

label_0x4d7970: ;
    r3 = (g_data_0x891580)(arg0, arg1, arg2, arg3);
    return r3;
}

// [0x4d799c..0x4d7a08]
DYVal hook_or_fn_0x4d799c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    return (g_data_0x891588)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x4d7c30(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d79fc;
    r2 = DYMsg(arg2, @selector(backgroundView));
    r3 = hook_or_fn_0x4d7c3c(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x4d7f30(r2, r3, arg2, arg3);

label_0x4d79fc: ;
    return arg2;
}

// [0x4d7a08..0x4d7a70]
DYVal hook_or_fn_0x4d7a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4d7c30(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d7a5c;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf6a, arg2, arg3);
    if (!r2) goto label_0x4d7a5c;
    r3 = hook_or_fn_0x4d7dfc(0, 0x88bf6a, arg2, arg3);
    return (r3 == 2);

label_0x4d7a5c: ;
    return (g_data_0x891598)(arg0, arg1, g_data_0x891598);
}

// [0x4d7a70..0x4d7b10] // Refs: UIColor
DYVal hook_or_fn_0x4d7a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x8915a8)(arg0, arg1, arg2, arg3);
    if ((arg2 & 1)) goto label_0x4d7af8;
    r2 = hook_or_fn_0x4d7c30(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4d7af8;
    r3 = hook_or_fn_0x4d7c3c(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4d7af8;
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf63, arg2, arg3);
    if (!r4) goto label_0x4d7af8;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x4d7b00;
    return r1;

label_0x4d7af8: ;
label_0x4d7b00: ;
    return (DYVal)DYVal();
}

// [0x4d7b10..0x4d7bc0]
DYVal hook_or_fn_0x4d7b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4d7c30(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x4d7ba8;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf69, arg2, arg3);
    if (!r2) goto label_0x4d7b5c;
    if (arg2 != r2) goto label_0x4d7b90;

label_0x4d7b5c: ;
    if (!arg2) goto label_0x4d7ba4;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf62);
    if (!r3) goto label_0x4d7ba4;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf62, arg2, 1);

label_0x4d7b90: ;
    return (g_data_0x8915b8)(arg0, arg1);
    goto label_0x4d7bb4;

label_0x4d7ba8: ;
    return (g_data_0x8915b8)(arg0, arg1, arg2);

label_0x4d7bb4: ;
    return arg2;

label_0x4d7ba4: ;
    return (DYVal)DYVal();
}

// [0x4d7bc0..0x4d7c30]
DYVal hook_or_fn_0x4d7bc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf67, arg2, arg3);
    if (!r1) goto label_0x4d7c14;
    r2 = hook_or_fn_0x4d7c30(r1, 0x88bf67, arg2, arg3);
    if (!r2) goto label_0x4d7c14;
    r3 = DYMsg(arg0, @selector(awe_hasPreferredTheme));
    if (!r3) goto label_0x4d7c28;
    return DYMsg(arg0, @selector(awe_cancelPreferredTheme));

label_0x4d7c14: ;
    return (g_data_0x8915c8)(arg0, arg1, g_data_0x8915c8);

label_0x4d7c28: ;
    return v0;
}

// [0x4d7c30..0x4d7c3c] // Keys: DYInsFeedMenuGlass
DYVal hook_or_fn_0x4d7c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsFeedMenuGlass", arg1, arg2, arg3);
}

// [0x4d7c3c..0x4d7dfc] // Refs: DUXVisualEffectView, UIVisualEffectView
DYVal hook_or_fn_0x4d7c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x4d7ce4;

label_0x4d7c80: ;
    if (!DYCallSDK(NSClassFromString, @"DUXVisualEffectView")) goto label_0x4d7c90;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"DUXVisualEffectView"));
    if ((r2 & 1)) goto label_0x4d7dd0;

label_0x4d7c90: ;
    if (0) goto label_0x4d7cc8;
    r3 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3);
    if (!(r4 & 1)) goto label_0x4d7cb8;
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, r3);
    if (d0 >= 240) goto label_0x4d7cc0;

label_0x4d7cb8: ;
    goto label_0x4d7cc8;

label_0x4d7cc8: ;
    r7 = DYMsg(r1, @selector(superview));
    if (r7) goto label_0x4d7c80;

label_0x4d7ce4: ;
    if (r1) goto label_0x4d7dd8;
    r8 = DYMsg(arg0, @selector(superview));

label_0x4d7d08: ;
    if (0 > 2) goto label_0x4d7df0;
    if (!r8) goto label_0x4d7df0;
    r9 = DYMsg(r8, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r10) goto label_0x4d7d9c;

label_0x4d7d40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d7d50;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x4d7d50: ;
    if (!DYCallSDK(NSClassFromString, @"DUXVisualEffectView")) goto label_0x4d7d68;
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"DUXVisualEffectView"));
    if ((r12 & 1)) goto label_0x4d7dc8;

label_0x4d7d68: ;
    r13 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x4d7d88;
    r15 = DYMsg(v8[0], @selector(bounds));
    r16 = DYCallSDK(CGRectGetWidth, r15, r13);
    if (d0 >= 240) goto label_0x4d7dc8;
    if ((0 + 1) < r10) goto label_0x4d7d44;
    r17 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x4d7d40;
    r18 = DYMsg(r8, @selector(superview));
    goto label_0x4d7d08;
    if (stack_chk_guard != v8) goto label_0x4d7df8;
    return r18;

label_0x4d7df0: ;
    goto label_0x4d7dd0;

label_0x4d7df8: ;

label_0x4d7cc0: ;
label_0x4d7d44: ;
label_0x4d7d88: ;
label_0x4d7d9c: ;
label_0x4d7dc8: ;
label_0x4d7dd0: ;
label_0x4d7dd8: ;
    return (DYVal)DYVal();
}

// [0x4d7dfc..0x4d7f30] // Refs: AWEModernLongPressPanelUIConfig, UIColor, UITraitCollection
DYVal hook_or_fn_0x4d7dfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    r1 = DYMsg(arg0, @selector(traitCollection));
    if (!r1) goto label_0x4d7e30;
    goto label_0x4d7e48;

label_0x4d7e30: ;
    r2 = DYMsg(objc_getClass("UITraitCollection"), @selector(currentTraitCollection));
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEModernLongPressPanelUIConfig"), @selector(itemTitleColor));
    if (!(r3 & 1)) goto label_0x4d7e84;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"AWEModernLongPressPanelUIConfig"), @selector(itemTitleColor));
    goto label_0x4d7e88;

label_0x4d7e84: ;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x4d7f04;
    r7 = DYMsg(0, @selector(resolvedColorWithTraitCollection:), r2);
    r8 = DYMsg(r7, @selector(getRed:green:blue:alpha:), &local_0x18, &local_0x10, &local_0x8, &local_0x0);
    if (!r8) goto label_0x4d7f00;
    goto label_0x4d7f14;
    r9 = DYMsg(r2, @selector(userInterfaceStyle));
    return ((r9 == 0) ? DYVal(2 ) : DYVal(r9));

label_0x4d7e48: ;
label_0x4d7e88: ;
label_0x4d7f00: ;
label_0x4d7f04: ;
label_0x4d7f14: ;
    return (DYVal)DYVal();
}

// [0x4d7f30..0x4d8148] // Refs: CAShapeLayer, CATransaction, NSHashTable, UIColor
DYVal hook_or_fn_0x4d7f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4d812c;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectIsEmpty, r1, arg1, v30, arg3);
    if (!arg1) goto label_0x4d812c;
    if ((r2 & 1)) goto label_0x4d812c;
    r3 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bf63, v30, arg3);
    if (!r3) goto label_0x4d812c;
    r4 = DYMsg(arg0, @selector(layer));
    r5 = DYMsg(r4, @selector(sublayers));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r6) goto label_0x4d8128;

label_0x4d7fbc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4d7fcc;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x4d7fcc: ;
    r8 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x4d8114;
    r10 = DYMsg(v8[0], @selector(path));
    if (!r10) goto label_0x4d8110;
    r11 = DYMsg(v8[0], @selector(fillColor));
    if (!r11) goto label_0x4d8110;
    r12 = DYMsg(v8[0], @selector(fillColor));
    r13 = DYCallSDK(CGColorGetAlpha, r12, r8);
    if (d0 == 0.0) goto label_0x4d8110;
    r14 = DYMsg(v8[0], @selector(path));
    r15 = DYCallSDK(CGPathGetPathBoundingBox, r14, r8);
    r16 = DYMsg(arg0, @selector(bounds));
    if (d9 > (d2 * d10)) goto label_0x4d8110;
    r17 = DYMsg(arg0, @selector(bounds));
    if (d8 > (d3 * d10)) goto label_0x4d8110;
    r18 = DYMsg(v8[0], @selector(fillColor));
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r18);
    r20 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bf65, r19, 1);
    r21 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88bf64, r19, 1);
    if (r21) goto label_0x4d80ac;
    r22 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r23 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88bf64, r22, 1);

label_0x4d80ac: ;
    r24 = DYMsg(r22, @selector(addObject:), v8[0]);
    r25 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r26 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(v8[0], @selector(setFillColor:), r28);
    r30 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if ((0 + 1) < r6) goto label_0x4d7fc0;
    r31 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r31) goto label_0x4d7fbc;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4d8144;
    return arg0;

label_0x4d8144: ;

label_0x4d7fc0: ;
label_0x4d8110: ;
label_0x4d8114: ;
label_0x4d8128: ;
label_0x4d812c: ;
    return (DYVal)DYVal();
}

// [0x4d8148..0x4d8df8] // Keys: DYInsFeedMenuGlassClear | Refs: DKGlassFlexView, NSNull, NSString, UIBlurEffect
DYVal hook_or_fn_0x4d8148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r193, r194, r195, r196, r197, r198;
    DYVal local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v10, v29, v30, v8, w9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x4d8dcc;
    r2 = DYMsg(arg0, @selector(view));
    r3 = hook_or_fn_0x4d7c3c(r2, v30, arg2, arg3);
    if (!r3) goto label_0x4d8dc8;
    r4 = hook_or_fn_0x4d7c30(r2, v30, arg2, arg3);
    if (!(r4 & 1)) goto label_0x4d81d0;
    r5 = DYMsg(arg0, @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5, v30, arg2, arg3);
    r7 = DYMsg(r6, @selector(isEqualToString:), @"AWEVideoLongPressPanelViewController");
    if (!(r7 & 1)) goto label_0x4d8408;
    goto label_0x4d8418;

label_0x4d81d0: ;
    r8 = DYMsg(arg0, @selector(view));
    r9 = hook_or_fn_0x4d8df8(r8, 0);
    r10 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf62);
    if (!r10) goto label_0x4d83fc;
    r11 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf63);
    r12 = DYMsg(r11, @selector(removeFromSuperview));
    r13 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf63, 0, 1);
    r14 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf62, 0, 1);
    r15 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf64, 0, 1);
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0x100), 16);
    if (!r16) goto label_0x4d82f4;

label_0x4d8274: ;

label_0x4d8278: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d8288;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x4d8288: ;
    r18 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf65);
    r19 = DYMsg(v8[0], @selector(fillColor));
    if (!r19) goto label_0x4d82cc;
    r20 = DYMsg(v8[0], @selector(fillColor));
    r21 = DYCallSDK(CGColorGetAlpha, r20, 0x88bf65);
    if (d0 != 0.0) goto label_0x4d82cc;
    r22 = DYMsg(r18, @selector(CGColor));
    r23 = DYMsg(v8[0], @selector(setFillColor:), r22);
    r24 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bf65, 0, 1);
    if ((0 + 1) < r16) goto label_0x4d8278;
    r25 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0x100), 16);
    if (r25) goto label_0x4d8274;

label_0x4d82f4: ;
    r26 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf64, 0, 1);
    r27 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf66, 0, 1);
    r28 = DYMsg(r27, @selector(setHidden:), 0);
    r29 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf66, 0, 1);
    r30 = DYMsg(r3, @selector(contentView));
    r31 = hook_or_fn_0x4d8f18(r30, 0x88bf66, 0, 1);
    r32 = DYMsg(r3, @selector(superview));
    r33 = hook_or_fn_0x4d8f18(r32, 0x88bf66, 0, 1);
    r34 = hook_or_fn_0x4d8df8(r3, 0, 0, 1);
    r35 = DYMsg(r3, @selector(superview));
    r36 = hook_or_fn_0x4d8df8(r35, 0, 0, 1);
    r37 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r38 = DYMsg(r3, @selector(setEffect:), ((r10 == r37) ? DYVal(0 ) : DYVal(r10)));
    r39 = DYMsg(r3, @selector(contentView));
    r40 = hook_or_fn_0x4d8f70(r39, 0, ((r10 == r37) ? DYVal(0 ) : DYVal(r10)), 1);
    r41 = DYMsg(g_data_0x891518, @selector(removeObject:), r3);
    g_data_0x88b178 = @"已还原";
    goto label_0x4d8dc4;

label_0x4d8408: ;
    r42 = DYMsg((0 + 1), @selector(containsString:), @"ModernLongPressPanel");
    r43 = hook_or_fn_0x038560(r42, 26, 0, 0);
    r44 = DYMsg(arg0, @selector(view));
    if (!r43) goto label_0x4d8924;
    r45 = DYMsg(r3, @selector(contentView));
    r46 = DYMsg(r45, @selector(bounds));
    r47 = DYCallSDK(CGRectGetWidth, r46, 26, 0, 0);
    if (d0 > 8) goto label_0x4d8db0;
    r48 = DYMsg(r45, @selector(bounds));
    r49 = DYCallSDK(CGRectGetHeight, r48, 26, 0, 0);
    if (d0 > 8) goto label_0x4d8db0;
    r50 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf62, 0, 0);
    if (r50) goto label_0x4d84e0;
    r51 = DYMsg(r3, @selector(effect));
    if (r51) goto label_0x4d84c4;
    r52 = DYMsg(r39[0xc70], @selector(null));
    r53 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf62, r52, 1);
    if (r51) goto label_0x4d84d4;
    r54 = DYMsg(v8[0][0x518], @selector(addObject:), r3);

label_0x4d84e0: ;
    r55 = DYMsg(r3, @selector(effect));
    if (!r55) goto label_0x4d8500;
    r56 = DYMsg(r3, @selector(setEffect:), 0);
    r57 = DKPrefBool(@"DYInsFeedMenuGlassClear", 0);
    r58 = hook_or_fn_0x4d7dfc(r44, 0);
    r59 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf63, 0);
    if (r59) goto label_0x4d85b8;
    r60 = DYMsg(DYMsg(objc_getClass("DKGlassFlexView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r61 = DYMsg(r60, @selector(setUserInteractionEnabled:), 0);
    r62 = DYMsg(r60, @selector(setAutoresizingMask:), 18);
    r63 = DYMsg(r3, @selector(layer));
    r64 = DYMsg(r63, @selector(cornerRadius));
    r65 = DYMsg(objc_getClass("UICornerRadius"), @selector(containerConcentricRadiusWithMinimum:), 18);
    r66 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformTopRadius:bottomLeftRadius:bottomRightRadius:), r65, 0, 0);
    r67 = DYMsg(r60, @selector(setCornerConfiguration:), r66);
    r68 = DYMsg(r60, @selector(setFlexSourceView:), r45);
    r69 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf63, r60, 1);
    r70 = DYMsg(r60, @selector(frame));
    r71 = DYMsg(r45, @selector(bounds));
    r72 = DYCallSDK(CGRectEqualToRect, r71, 0x88bf63, r60, 1);
    if ((r72 & 1)) goto label_0x4d85d4;
    r73 = DYMsg(r45, @selector(bounds));
    r74 = DYMsg(r60, @selector(setFrame:), CGRectMake(20, d1, d2, d3));

label_0x4d85d4: ;
    r75 = DYMsg(r45, @selector(subviews));
    r76 = DYMsg(r75, @selector(firstObject));
    if (r76 == r60) goto label_0x4d860c;
    r77 = DYMsg(r45, @selector(insertSubview:atIndex:), r60, 0);
    r78 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf66, r60, 0);
    if (r78) goto label_0x4d8638;
    r79 = hook_or_fn_0x4d9764(r45, r60, r60, 0);
    if (!r79) goto label_0x4d8de4;

label_0x4d8638: ;
    r80 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf66, v0, 1);
    r81 = DYMsg(v0, @selector(isHidden));
    if ((r81 & 1)) goto label_0x4d8658;
    r82 = DYMsg(v0, @selector(setHidden:), 1);

label_0x4d8658: ;

label_0x4d8660: ;
    r83 = DYMsg(r45, @selector(subviews));
    r84 = DYMsg(r83, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (!r84) goto label_0x4d8718;

label_0x4d8694: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d86a4;
    r85 = DYCallSDK(objc_enumerationMutation, r83);

label_0x4d86a4: ;
    if (v8[0] == r60) goto label_0x4d86fc;
    r86 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r87 = DYMsg(v8[0], @selector(isMemberOfClass:), r86);
    if (!r87) goto label_0x4d86fc;
    r88 = DYMsg(v8[0], @selector(bounds));
    r89 = DYCallSDK(CGRectGetWidth, r88, r86);
    r90 = DYMsg(r45, @selector(bounds));
    r91 = DYCallSDK(CGRectGetWidth, r90, r86);
    if (d8 < (d0 + d9)) goto label_0x4d86fc;
    r92 = DYMsg(v8[0], @selector(bounds));
    r93 = DYCallSDK(CGRectGetHeight, r92, r86);
    r94 = DYMsg(r45, @selector(bounds));
    r95 = DYCallSDK(CGRectGetHeight, r94, r86);
    if (d8 < ((d0 + d9) + d9)) goto label_0x4d86fc;
    r96 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r84) goto label_0x4d8698;
    r97 = DYMsg(r83, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (r97) goto label_0x4d8694;
    r98 = hook_or_fn_0x4d8df8(r3, 1, &local_0xb0, (v29 - 0x100));
    r99 = DYMsg(r3, @selector(superview));
    if (!r99) goto label_0x4d8878;
    r100 = DYMsg(r3, @selector(superview));
    r101 = hook_or_fn_0x4d8df8(r100, 1, &local_0xb0, (v29 - 0x100));
    r102 = DYMsg(r3, @selector(superview));
    r103 = DYMsg(r102, @selector(subviews));
    r104 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (!r104) goto label_0x4d8874;

label_0x4d87a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d87b4;
    r105 = DYCallSDK(objc_enumerationMutation, r103);

label_0x4d87b4: ;
    if (v8[0] == r3) goto label_0x4d8874;
    r106 = DYMsg(objc_getClass("UIView"), @selector(class));
    r107 = DYMsg(v8[0], @selector(isMemberOfClass:), r106);
    if (!r107) goto label_0x4d885c;
    r108 = DYMsg(v8[0], @selector(bounds));
    r109 = DYCallSDK(CGRectGetWidth, r108, r106);
    r110 = DYMsg(r3, @selector(bounds));
    r111 = DYCallSDK(CGRectGetWidth, r110, r106);
    if (d8 < (d0 + d9)) goto label_0x4d885c;
    r112 = DYMsg(v8[0], @selector(bounds));
    r113 = DYCallSDK(CGRectGetHeight, r112, r106);
    r114 = DYMsg(r3, @selector(bounds));
    r115 = DYCallSDK(CGRectGetHeight, r114, r106);
    if (d8 < ((d0 + d9) + d9)) goto label_0x4d885c;
    r116 = DYMsg(v8[0], @selector(backgroundColor));
    if (!r116) goto label_0x4d885c;
    r117 = DYMsg(v8[0], @selector(backgroundColor));
    r118 = DYMsg(r117, @selector(CGColor));
    r119 = DYCallSDK(CGColorGetAlpha, r118, r106);
    if (d8 <= d10) goto label_0x4d885c;
    r120 = hook_or_fn_0x4d8df8(v8[0], 1, r106);
    if ((0 + 1) < r104) goto label_0x4d87a8;
    r121 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf0, 16);
    if (r121) goto label_0x4d87a4;

label_0x4d8878: ;
    if (!r42) goto label_0x4d88a4;
    r122 = DYMsg(r3, @selector(superview));
    r123 = hook_or_fn_0x4d9858(r122);
    r124 = hook_or_fn_0x4d9858(r45);

label_0x4d88a4: ;
    r125 = hook_or_fn_0x4d8df8(r122, 1);
    r126 = hook_or_fn_0x4d8f70(r122, 1);
    r127 = DYMsg(r60, @selector(overrideUserInterfaceStyle));
    if (r127 == ((w9 != 0) ? DYVal(0 ) : DYVal(v8))) goto label_0x4d88dc;
    r128 = DYMsg(r60, @selector(setOverrideUserInterfaceStyle:), ((w9 != 0) ? DYVal(0 ) : DYVal(v8)));

label_0x4d88dc: ;
    r129 = DYMsg(r60, @selector(effect));
    r130 = DYMsg(objc_getClass("UIGlassEffect"), @selector(class));
    r131 = DYCallSDK(objc_opt_isKindOfClass, r129, r130);
    if (!(r131 & 1)) goto label_0x4d8b18;
    r132 = DYMsg(r60, @selector(effect));
    goto label_0x4d8b1c;

label_0x4d8924: ;
    r133 = DYMsg(r3, @selector(contentView));
    r134 = DYMsg(r133, @selector(bounds));
    r135 = DYCallSDK(CGRectGetWidth, r134);
    if (d0 > 8) goto label_0x4d8db0;
    r136 = DYMsg(r133, @selector(bounds));
    r137 = DYCallSDK(CGRectGetHeight, r136);
    if (d0 > 8) goto label_0x4d8db0;
    r138 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf62);
    if (r138) goto label_0x4d89c4;
    r139 = DYMsg(r3, @selector(effect));
    if (r139) goto label_0x4d89a8;
    r140 = DYMsg(r129[0xc70], @selector(null));
    r141 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf62, r140, 1);
    if (r139) goto label_0x4d89b8;
    r142 = DYMsg((0 + 1)[0x518], @selector(addObject:), r3);

label_0x4d89c4: ;
    r143 = DYMsg(r3, @selector(effect));
    if (!r143) goto label_0x4d89e4;
    r144 = DYMsg(r3, @selector(setEffect:), 0);
    r145 = DKPrefBool(@"DYInsFeedMenuGlassClear", 0);
    r146 = hook_or_fn_0x4d7dfc(v8[0], 0);
    r147 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf63, 0);
    if (r147) goto label_0x4d8aa8;
    r148 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r149 = DYMsg(r148, @selector(setUserInteractionEnabled:), 0);
    r150 = DYMsg(r148, @selector(setAutoresizingMask:), 18);
    r151 = DYMsg(r3, @selector(layer));
    r152 = DYMsg(r151, @selector(cornerRadius));
    r153 = DYMsg(r148, @selector(layer));
    r154 = DYMsg(r153, @selector(setCornerRadius:), 20);
    r155 = DYMsg(r148, @selector(layer));
    r156 = DYMsg(r155, @selector(setMaskedCorners:), 3);
    r157 = DYMsg(r148, @selector(layer));
    r158 = DYMsg(r157, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r159 = DYMsg(r148, @selector(setClipsToBounds:), 1);
    r160 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf63, r148, 1);
    r161 = DYMsg(r148, @selector(frame));
    r162 = DYMsg(r133, @selector(bounds));
    r163 = DYCallSDK(CGRectEqualToRect, r162, 0x88bf63, r148, 1);
    if ((r163 & 1)) goto label_0x4d8ac4;
    r164 = DYMsg(r133, @selector(bounds));
    r165 = DYMsg(r148, @selector(setFrame:), CGRectMake(20, d1, d2, d3));

label_0x4d8ac4: ;
    r166 = DYMsg(r133, @selector(subviews));
    r167 = DYMsg(r166, @selector(firstObject));
    if (r167 == r148) goto label_0x4d8afc;
    r168 = DYMsg(r133, @selector(insertSubview:atIndex:), r148, 0);
    r169 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bf66, r148, 0);
    if (!r169) goto label_0x4d8cc0;
    goto label_0x4d8cd8;

label_0x4d8b18: ;
    r170 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%d|%ld");
    if ((1 & 1)) goto label_0x4d8b74;
    r171 = DYCallSDK(objc_getAssociatedObject, r148, 0x88bf68, @"%d|%ld");
    r172 = DYMsg(r171, @selector(isEqualToString:), r170);
    if ((r172 & 1)) goto label_0x4d8bf8;

label_0x4d8b74: ;
    r173 = DYMsg(r169[0xc68], @selector(effectWithStyle:), r57);
    if (!r57) goto label_0x4d8bac;
    r174 = hook_or_fn_0x02c874(r58, r57);
    goto label_0x4d8bb0;

label_0x4d8bac: ;

label_0x4d8bb0: ;
    r175 = DYMsg(r173, @selector(setTintColor:), 0);
    if (!r57) goto label_0x4d8bcc;
    r176 = DYMsg(r173, @selector(setInteractive:), 1);
    r177 = DYCallSDK(objc_setAssociatedObject, r148, 0x88bf69, r173, 1);
    r178 = DYMsg(r148, @selector(setEffect:), r173);
    r179 = DYCallSDK(objc_setAssociatedObject, r148, 0x88bf68, r170, 3);

label_0x4d8bf8: ;
    r180 = hook_or_fn_0x4d98d8(r133);
    if (!r180) goto label_0x4d8c24;
    r181 = DYMsg(r133, @selector(awe_hasPreferredTheme));

label_0x4d8c24: ;
    r182 = DYMsg(r3, @selector(frame));
    r183 = DYCallSDK(NSStringFromCGRect, r182);
    r184 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已接管  %@  %@  外壳 %@  底色%@  主题%@");
    g_data_0x88b178 = r184;
    goto label_0x4d8db0;
    r185 = hook_or_fn_0x4d9764(r133, r148, @"已接管  %@  %@  外壳 %@  底色%@  主题%@");
    if (!r185) goto label_0x4d8cf0;
    r186 = DYCallSDK(objc_setAssociatedObject, r3, 0x88bf66, r185, 1);
    r187 = DYMsg(r185, @selector(isHidden));
    if ((r187 & 1)) goto label_0x4d8cf0;
    r188 = DYMsg(r185, @selector(setHidden:), 1);
    r189 = hook_or_fn_0x4d8df8(r3, 1, 1, 1);
    r190 = DYMsg(r3, @selector(superview));
    if (!r190) goto label_0x4d8d2c;
    r191 = DYMsg(r3, @selector(superview));
    r192 = hook_or_fn_0x4d8df8(r191, 1, 1, 1);

label_0x4d8d2c: ;
    r193 = hook_or_fn_0x4d8df8(((v10 == 2) ? DYVal(@"深色" ) : DYVal(@"浅色")), 1);
    r194 = hook_or_fn_0x4d8f70(((v10 == 2) ? DYVal(@"深色" ) : DYVal(@"浅色")), 1);
    r195 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r170 == 2) ? ((r183 != 0) ? 16 : (16 + 1)) : ((r183 != 0) ? 11 : (11 + 1))));
    r196 = DYCallSDK(objc_setAssociatedObject, r148, 0x88bf69, r195, 1);
    r197 = DYMsg(r148, @selector(setEffect:), r195);
    r198 = DYMsg(r148, @selector(setAlpha:), 0.96);

label_0x4d8dc4: ;
    if (stack_chk_guard != v8) goto label_0x4d8df4;
    return arg0;

label_0x4d8de4: ;
    goto label_0x4d8660;

label_0x4d8df4: ;

label_0x4d82cc: ;
label_0x4d83fc: ;
label_0x4d8418: ;
label_0x4d84c4: ;
label_0x4d84d4: ;
label_0x4d8500: ;
label_0x4d85b8: ;
label_0x4d860c: ;
label_0x4d8698: ;
label_0x4d86fc: ;
label_0x4d8718: ;
label_0x4d87a8: ;
label_0x4d885c: ;
label_0x4d8874: ;
label_0x4d89a8: ;
label_0x4d89b8: ;
label_0x4d89e4: ;
label_0x4d8aa8: ;
label_0x4d8afc: ;
label_0x4d8b1c: ;
label_0x4d8bcc: ;
label_0x4d8cc0: ;
label_0x4d8cd8: ;
label_0x4d8cf0: ;
label_0x4d8db0: ;
label_0x4d8dc8: ;
label_0x4d8dcc: ;
    return (DYVal)DYVal();
}

// [0x4d8df8..0x4d8f18] // Refs: NSNull, UIColor
DYVal hook_or_fn_0x4d8df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d8 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd33, arg2, arg3);
    if (!arg1) goto label_0x4d8e98;
    if (r1) goto label_0x4d8e7c;
    r2 = DYMsg(arg0, @selector(backgroundColor));
    if (r2) goto label_0x4d8e64;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4d8e64: ;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd33, r3, 1);
    if (r2) goto label_0x4d8e78;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(arg0, @selector(setBackgroundColor:), r5);
    goto label_0x4d8f08;

label_0x4d8e98: ;
    if (!r1) goto label_0x4d8f08;
    r7 = DYMsg(arg0, @selector(backgroundColor));
    if (!r7) goto label_0x4d8efc;
    r8 = DYMsg(arg0, @selector(backgroundColor));
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYCallSDK(CGColorGetAlpha, r9);
    if (d8 != 0.0) goto label_0x4d8efc;
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));
    r12 = DYMsg(arg0, @selector(setBackgroundColor:), ((r1 == r11) ? DYVal(0 ) : DYVal(r1)));

label_0x4d8efc: ;
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd33, 0, 1);
    return arg0;

label_0x4d8e78: ;
label_0x4d8e7c: ;
label_0x4d8f08: ;
    return (DYVal)DYVal();
}

// [0x4d8f18..0x4d8f70]
DYVal hook_or_fn_0x4d8f18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf67, arg2, arg3);
    if (!arg0) goto label_0x4d8f60;
    if (!r1) goto label_0x4d8f60;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf67, 0, 1);
    r3 = DYMsg(r1, @selector(boolValue));
    if (!r3) goto label_0x4d8f60;
    r4 = DYMsg(arg0, @selector(awe_preferDarkTheme));
    return arg0;

label_0x4d8f60: ;
    return (DYVal)DYVal();
}

// [0x4d8f70..0x4d9764] // Keys: DYInsFeedMenuGlassClear | Refs: AWELongPressPanelSettingCell, CAShapeLayer, CATransaction, NSHashTable
DYVal hook_or_fn_0x4d8f70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121;
    DYVal local_0x120, local_0x1a0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v3, v30, v8, w1;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4d9744;
    r1 = hook_or_fn_0x4d7c3c(arg0, v30, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x4d9738;
    r4 = DYMsg(r2, @selector(firstObject));
    r5 = DYMsg(r2, @selector(removeObjectAtIndex:), 0);
    r6 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r4, r6, 0, arg3);
    if (!(r7 & 1)) goto label_0x4d9710;
    r8 = DYMsg(r4, @selector(visibleCells));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (!r9) goto label_0x4d972c;

label_0x4d9060: ;

label_0x4d9064: ;
    if ((*DYVal(v8)) == (*DYVal(r9))) goto label_0x4d907c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x4d907c: ;
    r11 = DYMsg(v8[v10], @selector(backgroundView));
    r12 = hook_or_fn_0x4d7f30(r11, r1);
    r13 = DKPrefBool(@"DYInsFeedMenuGlassClear", r1);
    if (!(r13 & 1)) goto label_0x4d90c8;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x4d90dc;
    r15 = DYMsg(r14, @selector(colorWithWhite:alpha:), v2, v3);

label_0x4d90dc: ;
    r16 = DYCallSDK(objc_opt_isKindOfClass, DYCallSDK(NSClassFromString, @"AWELongPressPanelSettingCell"));
    if (!(r16 & 1)) goto label_0x4d9218;
    r17 = DYMsg(r11, @selector(sectionBackgroundView));
    r18 = DYMsg(objc_getClass("UIView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18);
    if (!(r19 & 1)) goto label_0x4d912c;
    r20 = DYMsg(r19, @selector(isHighlighted));
    if ((r20 & 1)) goto label_0x4d912c;
    r21 = DYMsg(r17, @selector(setBackgroundColor:), r15);
    r22 = DYMsg(r21, @selector(contentView));
    r23 = DYMsg(r22, @selector(subviews));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1a0, 16);
    if (!r24) goto label_0x4d9210;

label_0x4d9168: ;

label_0x4d916c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4d917c;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x4d917c: ;
    r26 = DYMsg(v8[0], @selector(bounds));
    r27 = DYCallSDK(CGRectGetWidth, r26);
    if (d0 < 240) goto label_0x4d91f8;
    r28 = DYMsg(v8[0], @selector(bounds));
    r29 = DYCallSDK(CGRectGetHeight, r28);
    if (d0 < 40) goto label_0x4d91f8;
    r30 = DYMsg(v8[0], @selector(backgroundColor));
    if (!r30) goto label_0x4d91f8;
    r31 = DYMsg(v8[0], @selector(backgroundColor));
    r32 = DYMsg(r31, @selector(CGColor));
    r33 = DYCallSDK(CGColorGetAlpha, r32);
    if (!(d0 > d9)) goto label_0x4d91f8;
    r34 = DYMsg(v8[0], @selector(setBackgroundColor:), r15);
    if ((0 + 1) < r24) goto label_0x4d916c;
    r35 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1a0, 16);
    if (r35) goto label_0x4d9168;
    goto label_0x4d96ac;

label_0x4d9218: ;
    r36 = DYMsg(v0, @selector(class));
    r37 = DYCallSDK(NSStringFromClass, r36);
    r38 = DYMsg(r37, @selector(containsString:), @"ModernLongPress");
    if (!r38) goto label_0x4d96a0;
    r39 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r40 = DYMsg(r39, @selector(setBackgroundColor:), r39);
    r41 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r42 = DYMsg(r41, @selector(contentView));
    r43 = DYMsg(r42, @selector(setBackgroundColor:), r41);
    r44 = hook_or_fn_0x4d7f30(r41, r1, r41);
    r45 = DYMsg(r44, @selector(contentView));
    r46 = hook_or_fn_0x4d7f30(r45, r1, r41);
    r47 = DYCallSDK(NSSelectorFromString, @"contentShapeLayer", r1, r41);
    r48 = DYCallSDK(objc_opt_respondsToSelector, r47, r47, r41);
    if (!(r48 & 1)) goto label_0x4d93d0;
    r49 = DYMsg(r48, @selector(valueForKey:), @"contentShapeLayer");
    r50 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r49, r50, @"contentShapeLayer");
    if (!(r51 & 1)) goto label_0x4d93cc;
    r52 = DYMsg(r49, @selector(fillColor));
    if (!r52) goto label_0x4d93c8;
    r53 = DYMsg(r49, @selector(fillColor));
    r54 = DYCallSDK(CGColorGetAlpha, r53, r50, @"contentShapeLayer");
    if (d0 <= d9) goto label_0x4d93c8;
    r55 = DYMsg(r49, @selector(fillColor));
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r55);
    r57 = DYCallSDK(objc_setAssociatedObject, r49, 0x88bf65, r56, 1);
    r58 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bf64, r56, 1);
    if (r58) goto label_0x4d9390;
    r59 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r60 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bf64, r59, 1);
    r61 = DYMsg(r59, @selector(addObject:), r49);
    r62 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r63 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r64 = DYMsg(r15, @selector(CGColor));
    r65 = DYMsg(r49, @selector(setFillColor:), r64);
    r66 = DYMsg(objc_getClass("CATransaction"), @selector(commit));

label_0x4d93d0: ;
    r67 = DYCallSDK(NSSelectorFromString, @"settingContentView");
    r68 = DYCallSDK(objc_opt_respondsToSelector, r67, r67);
    if (!(r68 & 1)) goto label_0x4d9434;
    r69 = DYMsg(r68, @selector(valueForKey:), @"settingContentView");
    r70 = DYMsg(objc_getClass("UIView"), @selector(class));
    r71 = DYCallSDK(objc_opt_isKindOfClass, r69, r70, @"settingContentView");
    if (!(r71 & 1)) goto label_0x4d9430;
    r72 = DYMsg(r69, @selector(setBackgroundColor:), r15);
    r73 = hook_or_fn_0x4d7f30(r69, r1, r15);

label_0x4d9434: ;
    r74 = DYMsg(v0, @selector(contentView));
    r75 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r74);
    r76 = DYMsg(r75, @selector(count));
    if (!r76) goto label_0x4d96a8;
    r77 = DYMsg(r75, @selector(firstObject));
    r78 = DYMsg(r75, @selector(removeObjectAtIndex:), 0);
    r79 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, r77, r79, 0);
    if (!(r80 & 1)) goto label_0x4d94bc;
    r81 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r82 = DYMsg(r77, @selector(setBackgroundColor:), r81);
    goto label_0x4d9578;

label_0x4d94bc: ;
    r83 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r84 = DYCallSDK(objc_opt_isKindOfClass, r77, r83);
    if (!(r84 & 1)) goto label_0x4d9510;
    r85 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r86 = DYMsg(r77, @selector(setBackgroundColor:), r85);
    r87 = DYMsg(r77, @selector(contentView));
    r88 = DYMsg(r87, @selector(setBackgroundColor:), r15);
    goto label_0x4d9578;

label_0x4d9510: ;
    r89 = DYMsg(v0, @selector(contentView));
    if (r77 == r89) goto label_0x4d9574;
    r90 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r91 = DYCallSDK(objc_opt_isKindOfClass, r77, r90);
    if ((r91 & 1)) goto label_0x4d9574;
    r92 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, r77, r92);
    if ((r93 & 1)) goto label_0x4d9574;
    r94 = DYMsg(objc_getClass("UISwitch"), @selector(class));
    r95 = DYCallSDK(objc_opt_isKindOfClass, r77, r94);
    if (!(r95 & 1)) goto label_0x4d95e0;
    r96 = DYMsg(r77, @selector(subviews));
    r97 = DYMsg(r96, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (!r97) goto label_0x4d95d8;

label_0x4d95a4: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x4d95b4;
    r98 = DYCallSDK(objc_enumerationMutation, r96);

label_0x4d95b4: ;
    r99 = DYMsg(r75, @selector(addObject:), v8[0]);
    if ((0 + 1) < r97) goto label_0x4d95a8;
    r100 = DYMsg(r96, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (r100) goto label_0x4d95a4;
    goto label_0x4d9460;
    r101 = DYMsg(r77, @selector(class));
    r102 = DYCallSDK(NSStringFromClass, r101, &local_0x60, &local_0x120);
    r103 = DYMsg(r102, @selector(containsString:), @"Switch");
    if ((r103 & 1)) goto label_0x4d9618;
    r104 = DYMsg(r77, @selector(bounds));
    r105 = DYCallSDK(CGRectGetWidth, r104, @"Switch", &local_0x120);
    if (d0 >= 44) goto label_0x4d9624;
    goto label_0x4d9578;
    r106 = DYMsg(r77, @selector(bounds));
    r107 = DYCallSDK(CGRectGetHeight, r106, @"Switch", &local_0x120);
    if (((d0 < 36) & 1)) goto label_0x4d9578;
    r108 = hook_or_fn_0x4d7f30(r77, r1, @"Switch", &local_0x120);
    r109 = DYMsg(r77, @selector(backgroundColor));
    if (!r109) goto label_0x4d9578;
    r110 = DYMsg(r77, @selector(backgroundColor));
    r111 = DYMsg(r110, @selector(CGColor));
    r112 = DYCallSDK(CGColorGetAlpha, r111, r1, @"Switch", &local_0x120);
    if (!(d0 > d10)) goto label_0x4d9578;
    r113 = DYMsg(r77, @selector(setBackgroundColor:), r15);
    goto label_0x4d9578;

label_0x4d96a0: ;
    goto label_0x4d96b0;

label_0x4d96a8: ;
    if ((v10 + 1) < r9) goto label_0x4d9064;
    goto label_0x4d96f8;
    goto label_0x4d96d0;
    goto label_0x4d96d0;

label_0x4d96d0: ;
    if (w1 != 1) goto label_0x4d9760;
    r114 = DYCallSDK(objc_begin_catch);
    r115 = DYCallSDK(objc_end_catch, r114);
    goto label_0x4d93d0;
    if (w1 != 1) goto label_0x4d9760;
    r116 = DYCallSDK(objc_begin_catch, r115);
    r117 = DYCallSDK(objc_end_catch, r116);
    goto label_0x4d9434;
    r118 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0x100), 16);
    if (!r118) goto label_0x4d972c;
    goto label_0x4d9060;

label_0x4d9710: ;
    r119 = DYMsg(r4, @selector(subviews));
    r120 = DYMsg(r119, @selector(addObjectsFromArray:), v2);
    goto label_0x4d8fec;
    if (stack_chk_guard != v8) goto label_0x4d975c;
    return arg0;

label_0x4d975c: ;

label_0x4d9760: ;
    r121 = __Unwind_Resume();

label_0x4d8fec: ;
label_0x4d90c8: ;
label_0x4d912c: ;
label_0x4d91f8: ;
label_0x4d9210: ;
label_0x4d9390: ;
label_0x4d93c8: ;
label_0x4d93cc: ;
label_0x4d9430: ;
label_0x4d9460: ;
label_0x4d9574: ;
label_0x4d9578: ;
label_0x4d95a8: ;
label_0x4d95d8: ;
label_0x4d95e0: ;
label_0x4d9618: ;
label_0x4d9624: ;
label_0x4d96ac: ;
label_0x4d96b0: ;
label_0x4d96f8: ;
label_0x4d972c: ;
label_0x4d9738: ;
label_0x4d9744: ;
    return (DYVal)DYVal();
}

// [0x4d9764..0x4d9858] // Refs: UIView
DYVal hook_or_fn_0x4d9764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x4d9828;

label_0x4d97a8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4d97b8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    if ((*DYVal(v8))[0] == arg1) goto label_0x4d9814;
    r4 = DYMsg((*DYVal(v8))[0], @selector(subviews));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x4d97e4;
    goto label_0x4d9814;

label_0x4d97e4: ;
    r6 = DYMsg(objc_getClass("UIView"), @selector(class));
    r7 = DYMsg((*DYVal(v8))[0], @selector(isMemberOfClass:), r6);
    if (!r7) goto label_0x4d9814;
    r8 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r9 = DYMsg(arg0, @selector(bounds));
    if (d8 == d2) goto label_0x4d9830;
    if ((0 + 1) < r2) goto label_0x4d97ac;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r10) goto label_0x4d97a8;

label_0x4d9828: ;
    goto label_0x4d9834;
    if (stack_chk_guard != v8) goto label_0x4d9854;
    return 0;

label_0x4d9854: ;

label_0x4d97ac: ;
label_0x4d97b8: ;
label_0x4d9814: ;
label_0x4d9830: ;
label_0x4d9834: ;
    return (DYVal)DYVal();
}

// [0x4d9858..0x4d98d8] // Refs: NSNumber
DYVal hook_or_fn_0x4d9858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x4d98d8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d98cc;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf67, arg2, arg3);
    if (r2) goto label_0x4d98bc;
    r3 = DYMsg(arg0, @selector(awe_hasPreferredTheme));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r3);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf67, r4, 1);
    r6 = DYMsg(arg0, @selector(awe_hasPreferredTheme));
    if (!r6) goto label_0x4d98cc;
    r7 = DYMsg(arg0, @selector(awe_cancelPreferredTheme));

label_0x4d98cc: ;
    return arg0;

label_0x4d98bc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKListenHitLayer

@implementation DKListenHitLayer

// [0x4d7194..0x4d720c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKListenHitLayer")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x4d7200;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DKListenHitLayer *)(id)DYVal(r1))->_regions = r2;
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);

label_0x4d7200: ;
    return r1;
}

// [0x4d720c..0x4d721c]
- (void)removeAllRegions {
    DYMsg(self->_regions, @selector(removeAllObjects));
    return;
}

// [0x4d721c..0x4d7280]
- (void)addRegionForGlass:(id)addRegionForGlass targets:(id)targets {
    DYVal r1, r2, r3, r4, r5;
    if (!addRegionForGlass) goto label_0x4d7270;
    r1 = DYMsg(targets, @selector(count));
    if (!r1) goto label_0x4d7270;
    r2 = DYMsg(objc_getClass("DKListenHitRegion"), @selector(new));
    r3 = DYMsg(r2, @selector(setGlass:), addRegionForGlass);
    r4 = DYMsg(r2, @selector(setTargets:), targets);
    r5 = DYMsg(self->_regions, @selector(addObject:), r2);
    return;

label_0x4d7270: ;
    return;
}

// [0x4d7280..0x4d7440]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v3, v8;
    double d10 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(superview));
    r2 = DYMsg(self->_regions, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (!r2) goto label_0x4d7418;

label_0x4d72e8: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x4d72f8;
    r3 = DYCallSDK(objc_enumerationMutation, self->_regions);

label_0x4d72f8: ;
    r4 = DYMsg(v8[0], @selector(glass));
    r5 = hook_or_fn_0x4d744c(r4, r1, 0);
    if (!r5) goto label_0x4d735c;
    r6 = DYMsg(v8[0], @selector(glass));
    r7 = DYMsg(v8[0], @selector(glass));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(r6, @selector(convertRect:toView:), self, v3);
    r10 = DYCallSDK(CGRectContainsPoint, r9, r1, self);
    if (r10) goto label_0x4d7378;
    if ((0 + 1) < r2) goto label_0x4d72ec;
    r11 = DYMsg(self->_regions, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0x100), 16);
    if (r11) goto label_0x4d72e8;
    goto label_0x4d7414;
    r12 = DYMsg(v8[0], @selector(targets));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r13) goto label_0x4d740c;

label_0x4d73a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d73b0;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = hook_or_fn_0x4d744c((*DYVal(v8))[0], r1, 1);
    if (!r15) goto label_0x4d73f0;
    r16 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r17 = DYMsg((*DYVal(v8))[0], @selector(convertRect:toView:), self, v3);
    r18 = DYCallSDK(CGRectGetMidX, r17, r1, self);
    if (d10 <= d9) goto label_0x4d73f0;
    if ((0 + 1) < r13) goto label_0x4d73a4;
    r19 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r19) goto label_0x4d73a0;
    goto label_0x4d7410;

label_0x4d740c: ;

label_0x4d7414: ;
    if (stack_chk_guard != v8) goto label_0x4d743c;
    return 0;

label_0x4d743c: ;

label_0x4d72ec: ;
label_0x4d735c: ;
label_0x4d7378: ;
label_0x4d73a4: ;
label_0x4d73b0: ;
label_0x4d73f0: ;
label_0x4d7410: ;
label_0x4d7418: ;
    return (id)DYVal();
}


// [0x4d74e4..0x4d7560]
+ (id)layerInHost:(id)layerInHost create:(BOOL)create {
    DYVal r1, r2, r3, r4, r5;
    double d2 = 0.0, d3 = 0.0;
    if (!layerInHost) goto label_0x4d754c;
    r1 = DYCallSDK(objc_getAssociatedObject, layerInHost, 0x88bd32, layerInHost, create);
    if (!create) goto label_0x4d7550;
    if (r1) goto label_0x4d7550;
    r2 = DYMsg(layerInHost, @selector(bounds));
    r3 = DYMsg(DYMsg(objc_getClass("DKListenHitLayer"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(layerInHost, create, d2, d3));
    r4 = DYMsg(r3, @selector(setAutoresizingMask:), 18);
    r5 = DYCallSDK(objc_setAssociatedObject, layerInHost, 0x88bd32, r3, 1);
    goto label_0x4d7550;

label_0x4d754c: ;
    return 0;

label_0x4d7550: ;
    return (id)DYVal();
}

// [0x4d7560..0x4d75a0]
+ (void)removeFromHost:(id)removeFromHost {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(layerInHost:create:), removeFromHost, 0);
    r2 = DYMsg(r1, @selector(removeFromSuperview));
    r3 = DYCallSDK(objc_setAssociatedObject, removeFromHost, 0x88bd32, 0, 1);
    return;
}

@end
