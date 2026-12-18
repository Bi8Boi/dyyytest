// ============================================================================
//  DIInsVariableBlurView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsVariableBlurView : UIVisualEffectView
//  Layout    : Binary Class @ 0x8872d0 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 19 methods, 9 helper/hook funcs
//  Pref Keys : DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar
//  Class Refs: AWEDPlayerViewController_Merge, AWEGradientView, AWEPlayVideoViewController, CAFilter, CAGradientLayer, CATransaction, NSArray, NSCache (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3990a0..0x3990cc] // GlobalBlock struct @ 0x7495d8 | Refs: NSCache
DYVal __global_block_invoke_0x3990a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSCache"), @selector(new));
    g_data_0x88f278 = r1;
    return g_data_0x88f278;
}

// [0x399174..0x3991a0]
DYVal hook_or_fn_0x399174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f250)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3992d4(arg0, arg1, arg2, arg3);
}

// [0x3991a0..0x3991cc]
DYVal hook_or_fn_0x3991a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f258)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3992d4(arg0, arg1, arg2, arg3);
}

// [0x3991cc..0x399250] // Refs: AWEDPlayerViewController_Merge
DYVal hook_or_fn_0x3991cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x88f268)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45bcb4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x399248;
    r3 = DYMsg(arg0, @selector(parentViewController));
    if (!r3) goto label_0x39923c;
    if (g_data_0x88f288) goto label_0x399224;
    g_data_0x88f288 = DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge");
    r4 = DYCallSDK(objc_opt_isKindOfClass, r3, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);
    if (!(r4 & 1)) goto label_0x39923c;
    r5 = hook_or_fn_0x3992d4(r3, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);

label_0x39923c: ;
    return r3;

label_0x399248: ;
    return v0;

label_0x399224: ;
    return (DYVal)DYVal();
}

// [0x399250..0x3992d4] // Refs: AWEDPlayerViewController_Merge
DYVal hook_or_fn_0x399250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x88f270)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45bcb4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3992cc;
    r3 = DYMsg(arg0, @selector(parentViewController));
    if (!r3) goto label_0x3992c0;
    if (g_data_0x88f288) goto label_0x3992a8;
    g_data_0x88f288 = DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge");
    r4 = DYCallSDK(objc_opt_isKindOfClass, r3, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);
    if (!(r4 & 1)) goto label_0x3992c0;
    r5 = hook_or_fn_0x3992d4(r3, DYCallSDK(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);

label_0x3992c0: ;
    return r3;

label_0x3992cc: ;
    return v0;

label_0x3992a8: ;
    return (DYVal)DYVal();
}

// [0x3992d4..0x39994c] // Keys: DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar | Refs: DIInsVariableBlurView, NSHashTable, UIColor, UIView
DYVal hook_or_fn_0x3992d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106;
    DYVal local_0x0, local_0x30;
    DYVal v2, v30, w1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3994b4;
    if ((g_data_0x88bebf & 1)) goto label_0x3994b4;
    g_data_0x88bebf = 1;
    if (g_data_0x88f240) goto label_0x399340;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f240 = r1;
    r2 = DYMsg(g_data_0x88f240, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x45bcb4(arg0, v30, arg0, arg3);
    if (!r3) goto label_0x3993bc;
    r4 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r4) goto label_0x3993bc;
    r5 = DYMsg(arg0, @selector(view));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x3993b8;
    r7 = DYMsg(r5, @selector(window));
    r8 = DYMsg(r7, @selector(windowLevel));
    if (d8 == DYVal(UIWindowLevelNormal)) goto label_0x3994c0;
    r9 = DYMsg(arg0, @selector(viewIfLoaded));
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bec1, arg0, arg3);
    r11 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bec3, arg0, arg3);
    if (!r10) goto label_0x39940c;
    r12 = DYMsg(r10, @selector(removeFromSuperview));

label_0x39940c: ;
    if (!r11) goto label_0x399414;
    r13 = DYMsg(r11, @selector(removeFromSuperview));

label_0x399414: ;
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec1, 0, 1);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec2, 0, 1);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec3, 0, 1);
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bec0, 0, 1);
    r18 = DYMsg(r17, @selector(boolValue));
    r19 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec0, 0, 1);
    r20 = hook_or_fn_0x399a58(arg0, 0x88bec0, 0, 1);
    if (!r20) goto label_0x39949c;
    r21 = hook_or_fn_0x399b5c(r20, 0, 0, 1);
    if (((r9 == 0) ? DYVal(0 ) : DYVal(r18)) != 1) goto label_0x39949c;
    r22 = DYMsg(r20, @selector(frame));
    r23 = DYMsg(r9, @selector(bounds));
    r24 = DYCallSDK(CGRectEqualToRect, r23, 0, 0, 1);
    if ((r24 & 1)) goto label_0x39949c;
    r25 = DYMsg(r9, @selector(bounds));
    r26 = DYMsg(r20, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x88bebf = 0;
    return arg0;

label_0x3994c0: ;
    r27 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(hasInlandscape));
    if (!(r27 & 1)) goto label_0x3994dc;
    r28 = DYMsg(arg0, @selector(hasInlandscape));
    if ((r28 & 1)) goto label_0x3993b8;

label_0x3994dc: ;
    r29 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isInLandscapeFeedStatus));
    if (!(r29 & 1)) goto label_0x3994f8;
    r30 = DYMsg(arg0, @selector(isInLandscapeFeedStatus));
    if ((r30 & 1)) goto label_0x3993b8;

label_0x3994f8: ;
    r31 = DKPrefBool(@"DYInsDetailHideBottomComment");
    if ((r31 & 1)) goto label_0x399518;
    r32 = DKPrefBool(@"DYInsHideChatVideoBottomBar");
    if (!r32) goto label_0x39957c;
    if (!arg0) goto label_0x399578;

label_0x399530: ;
    if (0 > 7) goto label_0x399578;
    r33 = DYMsg(arg0, @selector(class));
    r34 = DYCallSDK(NSStringFromClass, r33);
    r35 = DYMsg(r34, @selector(containsString:), @"AwemeDetailTableViewController");
    if ((r35 & 1)) goto label_0x399600;
    r36 = DYMsg(arg0, @selector(parentViewController));
    if (r36) goto label_0x399530;

label_0x39957c: ;
    r37 = hook_or_fn_0x39994c(r9);
    if (d8 <= 0.0) goto label_0x3993c0;
    r38 = DYMsg(arg0, @selector(view));
    r39 = hook_or_fn_0x399a58(arg0);
    if (!r39) goto label_0x3995f8;
    r40 = DYMsg(r38, @selector(bounds));
    r41 = DYCallSDK(CGRectGetWidth, r40);
    r42 = DYMsg(r38, @selector(bounds));
    r43 = DYCallSDK(CGRectGetHeight, r42);
    r44 = hook_or_fn_0x39994c(r38);
    if (d8 <= 40) goto label_0x399608;

label_0x3995f8: ;
    g_data_0x88bebf = 0;
    goto label_0x399914;
    goto label_0x3993b8;

label_0x399608: ;
    r45 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec0, kCFBooleanTrue, 1);
    r46 = DYMsg(r38, @selector(setClipsToBounds:), 1);
    r47 = DYMsg(r39, @selector(frame));
    r48 = DYCallSDK(CGRectGetMinX, r47, 0x88bec0, 1, 1);
    if (d0 > 0.5) goto label_0x399668;
    r49 = DYMsg(r39, @selector(frame));
    r50 = DYCallSDK(CGRectGetMinY, r49, 0x88bec0, 1, 1);
    if (d0 > 0.5) goto label_0x399668;
    r51 = DYMsg(r39, @selector(frame));
    r52 = DYCallSDK(CGRectGetWidth, r51, 0x88bec0, 1, 1);
    if (d0 > 0.5) goto label_0x399668;
    r53 = DYMsg(r39, @selector(frame));
    r54 = DYCallSDK(CGRectGetHeight, r53, 0x88bec0, 1, 1);
    if (d0 <= 0.5) goto label_0x39967c;
    r55 = DYMsg(r39, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r56 = DYMsg(r39, @selector(setNeedsLayout));
    r57 = DYMsg(r39, @selector(layoutIfNeeded));
    r58 = DYMsg(r39, @selector(clipsToBounds));
    if ((r58 & 1)) goto label_0x399688;
    r59 = DYMsg(r39, @selector(setClipsToBounds:), 1);
    r60 = hook_or_fn_0x399b5c(r39, 1, 1, 1);
    r61 = DYCallSDK(objc_getAssociatedObject, arg0, r20, 1, 1);
    r62 = DYCallSDK(objc_getAssociatedObject, arg0, (r20 + 1), 1, 1);
    if (r61) goto label_0x399754;
    r63 = DYMsg(objc_getClass("UIView"), @selector(new));
    r64 = DYMsg(r63, @selector(setUserInteractionEnabled:), 0);
    r65 = DYMsg(r63, @selector(setClipsToBounds:), 1);
    r66 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r67 = DYMsg(r63, @selector(setBackgroundColor:), r66);
    r68 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec1, r63, 1);
    if (!DYCallSDK(NSClassFromString, @"_UIPortalView")) goto label_0x399754;
    r69 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"_UIPortalView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r70 = DYMsg(r69, @selector(setUserInteractionEnabled:), 0);
    r71 = DYMsg(r69, @selector(setValue:forKey:), kCFBooleanFalse, @"hidesSourceView");
    r72 = DYMsg(r69, @selector(setValue:forKey:), kCFBooleanTrue, @"matchesAlpha");
    r73 = DYMsg(r69, @selector(setValue:forKey:), kCFBooleanFalse, @"allowsHitTesting");
    r74 = DYMsg(r63, @selector(addSubview:), r69);
    r75 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec2, r69, 1);
    goto label_0x399758;

label_0x399754: ;

label_0x399758: ;
    r76 = DYMsg(r63, @selector(frame));
    r77 = DYCallSDK(CGRectEqualToRect, r76);
    if ((r77 & 1)) goto label_0x39978c;
    r78 = DYMsg(r63, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));

label_0x39978c: ;
    r79 = DYMsg(r63, @selector(superview));
    if (r79 == r38) goto label_0x3997b0;
    r80 = DYMsg(r38, @selector(insertSubview:aboveSubview:), r63, r39);

label_0x3997b0: ;
    if (!r62) goto label_0x399864;
    r81 = DYMsg(r62, @selector(valueForKey:), @"sourceView");
    if (r81 == r39) goto label_0x3997e8;
    r82 = DYMsg(r62, @selector(setValue:forKey:), r39, @"sourceView");

label_0x3997e8: ;
    r83 = DYCallSDK(CGAffineTransformMakeScale);
    r84 = DYMsg(r62, @selector(transform));
    r85 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
    if ((r85 & 1)) goto label_0x399810;
    r86 = DYMsg(r62, @selector(setTransform:), &local_0x30);

label_0x399810: ;
    r87 = DYMsg(r62, @selector(bounds));
    r88 = DYCallSDK(CGRectEqualToRect, r87);
    if ((r88 & 1)) goto label_0x399830;
    r89 = DYMsg(r62, @selector(setBounds:), v2);

label_0x399830: ;
    r90 = DYMsg(r62, @selector(center));
    if (d0 > 0.25) goto label_0x399858;
    r91 = DYMsg(r62, @selector(center));
    if (d0 <= 0.25) goto label_0x399864;

label_0x399858: ;
    r92 = DYMsg(r62, @selector(setCenter:), v2);

label_0x399864: ;
    r93 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bec3);
    if (r93) goto label_0x3998a8;
    r94 = DYMsg(DYMsg(objc_getClass("DIInsVariableBlurView"), @selector(alloc)), @selector(initWithFeatherTop:), 8);
    r95 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec3, r94, 1);

label_0x3998a8: ;
    r96 = DYMsg(r94, @selector(frame));
    r97 = DYCallSDK(CGRectEqualToRect, r96);
    if ((r97 & 1)) goto label_0x3998d4;
    r98 = DYMsg(r94, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));

label_0x3998d4: ;
    r99 = DYMsg(r94, @selector(superview));
    if (r99 == r38) goto label_0x3998fc;
    r100 = DYMsg(r38, @selector(insertSubview:aboveSubview:), r94, r63);

label_0x3998fc: ;
    r101 = DYMsg(r94, @selector(applyVariableBlurIfNeeded));
    g_data_0x88bebf = 0;
    goto label_0x3994b4;
    if (w1 != 1) goto label_0x399948;
    r102 = DYCallSDK(objc_begin_catch, r38);
    r103 = DYCallSDK(objc_end_catch, r102);
    goto label_0x399740;
    if (w1 != 1) goto label_0x399948;
    r104 = DYCallSDK(objc_begin_catch, r103);
    r105 = DYCallSDK(objc_end_catch, r104);
    goto label_0x3997e8;

label_0x399948: ;
    r106 = __Unwind_Resume();

label_0x399340: ;
label_0x3993b8: ;
label_0x3993bc: ;
label_0x3993c0: ;
label_0x39949c: ;
label_0x3994b4: ;
label_0x399518: ;
label_0x399578: ;
label_0x399600: ;
label_0x399668: ;
label_0x39967c: ;
label_0x399688: ;
label_0x399740: ;
label_0x399914: ;
    return (DYVal)DYVal();
}

// [0x39994c..0x399a58]
DYVal hook_or_fn_0x39994c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0, @selector(bounds));
    r2 = DYCallSDK(CGRectGetHeight, r1, v30, arg2, arg3);
    if (d8 > 400) goto label_0x399a48;
    r3 = hook_or_fn_0x020054(arg0, v30, arg2, arg3);
    if (!r3) goto label_0x3999e0;
    r4 = hook_or_fn_0x0200e0(r3, v30, arg2, arg3);
    if (!r4) goto label_0x3999e4;
    r5 = DYMsg(r4, @selector(doubleValue));
    if (400 <= 300) goto label_0x3999e4;
    r6 = DYMsg(r4, @selector(doubleValue));
    if (400 <= (d8 + -20)) goto label_0x3999e4;
    r7 = DYMsg(r4, @selector(doubleValue));
    goto label_0x399a40;

label_0x3999e0: ;

label_0x3999e4: ;
    r8 = DYMsg(arg0, @selector(window));
    if (!r8) goto label_0x399a38;
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9);
    if (d0 <= 2) goto label_0x399a38;
    r11 = DYMsg(r8, @selector(safeAreaInsets));
    if ((d2 + 49) < 49) goto label_0x399a38;
    if ((d8 - (d2 + 49)) > 300) goto label_0x399a3c;

label_0x399a38: ;
    return arg0;

label_0x399a3c: ;
label_0x399a40: ;
label_0x399a48: ;
    return (DYVal)DYVal();
}

// [0x399a58..0x399b5c] // Refs: AWEPlayVideoViewController
DYVal hook_or_fn_0x399a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(childViewControllers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x399b20;

label_0x399aa0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x399ab0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x399ab0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEPlayVideoViewController")) goto label_0x399b0c;
    r4 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEPlayVideoViewController"));
    if (!(r4 & 1)) goto label_0x399b0c;
    r5 = DYMsg(v8[0], @selector(isViewLoaded));
    if (!r5) goto label_0x399b0c;
    r6 = DYMsg(v8[0], @selector(view));
    r7 = DYMsg(r6, @selector(superview));
    r8 = DYMsg(arg0, @selector(viewIfLoaded));
    if (r7 == r8) goto label_0x399b28;
    if ((0 + 1) < r2) goto label_0x399aa4;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x399aa0;

label_0x399b20: ;
    goto label_0x399b3c;

label_0x399b28: ;
    r10 = DYMsg(v8[0], @selector(view));
    if (stack_chk_guard != v8) goto label_0x399b58;
    return r10;

label_0x399b58: ;

label_0x399aa4: ;
label_0x399b0c: ;
label_0x399b3c: ;
    return (DYVal)DYVal();
}

// [0x399b5c..0x399c80] // Refs: AWEGradientView
DYVal hook_or_fn_0x399b5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x399c68;
    if (!DYCallSDK(NSClassFromString, @"AWEGradientView")) goto label_0x399c68;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x399c60;

label_0x399bcc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x399bdc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEGradientView"));
    if (!(r4 & 1)) goto label_0x399bfc;
    r5 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r6 = hook_or_fn_0x02d0ac((*DYVal(v8))[0], DYCallSDK(NSClassFromString, @"AWEGradientView"));
    goto label_0x399c4c;

label_0x399bfc: ;
    r7 = DYMsg((*DYVal(v8))[0], @selector(subviews));
    r8 = DYMsg(r7, @selector(count));
    if (!r8) goto label_0x399c48;
    r9 = DYMsg((*DYVal(v8))[0], @selector(class));
    r10 = DYCallSDK(NSStringFromClass, r9);
    r11 = DYMsg(r10, @selector(hasPrefix:), @"TT");
    if ((r11 & 1)) goto label_0x399c4c;
    r12 = hook_or_fn_0x399b5c((*DYVal(v8))[0], arg1, @"TT");
    goto label_0x399c4c;
    if ((0 + 1) < r2) goto label_0x399bd0;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x399bcc;
    if (stack_chk_guard != v8) goto label_0x399c7c;
    return arg0;

label_0x399c7c: ;

label_0x399bd0: ;
label_0x399bdc: ;
label_0x399c48: ;
label_0x399c4c: ;
label_0x399c60: ;
label_0x399c68: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsVariableBlurView

@implementation DIInsVariableBlurView

// [0x39872c..0x3987d0]
- (id)initWithFeatherTop:(double)featherTop {
    DYVal r1, r2, r3, r4, r5, r6;
    double d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 4);
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsVariableBlurView")), @selector(initWithEffect:), r1);
    if (!r2) goto label_0x3987bc;
    r3 = DYMsg(r2, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r2, @selector(setBackgroundColor:), r4);
    ((DIInsVariableBlurView *)(id)DYVal(r2))->_featherTop = d8;
    r6 = DYMsg(r2, @selector(setupCAFilter));

label_0x3987bc: ;
    return r2;
}

// [0x3987d0..0x3989d4]
- (void)setupCAFilter {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = DYCallSDK(NSSelectorFromString, @"filterWithType:", v30);
    if (!DYCallSDK(NSClassFromString, @"CAFilter")) goto label_0x39887c;
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"CAFilter"), r1);
    if (!(r2 & 1)) goto label_0x39887c;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"CAFilter"), r1, @"variableBlur");
    if (!r3) goto label_0x39887c;
    r4 = DYMsg(r3, @selector(setValue:forKey:), @(24.0), @"inputRadius");
    r5 = DYMsg(r3, @selector(setValue:forKey:), kCFBooleanTrue, @"inputNormalizeEdges");
    r6 = DYMsg(self, @selector(setVariableBlurFilter:), r3);
    r7 = DYMsg(self, @selector(setUsingCAFilter:), 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3989cc;
    return;
    if (r1 != 1) goto label_0x3989d0;
    r8 = DYCallSDK(objc_begin_catch, r3, r1, 1, @"inputNormalizeEdges");
    r9 = DYCallSDK(objc_end_catch, r8, r1, 1, @"inputNormalizeEdges");
    r10 = DYMsg(self, @selector(setUsingCAFilter:), 0);
    r11 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 1);
    r12 = DYMsg(self, @selector(setEffect:), r11);
    r13 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_fallbackMaskHost = r13;
    r14 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_fallbackMaskLayer = r14;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @"inputNormalizeEdges");
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @"inputNormalizeEdges");
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r11, @"inputNormalizeEdges");
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 3);
    r22 = DYMsg(self->_fallbackMaskLayer, @selector(setColors:), r21);
    r23 = DYMsg(self->_fallbackMaskLayer, @selector(setLocations:), @[@(0.0), @(0.12), @(1.0)]);
    r24 = DYMsg(self->_fallbackMaskLayer, @selector(setStartPoint:), @[@(0.0), @(0.12), @(1.0)]);
    r25 = DYMsg(self->_fallbackMaskLayer, @selector(setEndPoint:), @[@(0.0), @(0.12), @(1.0)]);
    r26 = DYMsg(self->_fallbackMaskHost, @selector(layer));
    r27 = DYMsg(r26, @selector(addSublayer:), self->_fallbackMaskLayer);
    r28 = DYMsg(self, @selector(setMaskView:), self->_fallbackMaskHost);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3989cc;
    return;

label_0x3989cc: ;

label_0x3989d0: ;
    r29 = __Unwind_Resume();

label_0x39887c: ;
    return;
}

// [0x3989d4..0x398ae0]
- (id)findBackdropAndHideTintSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x398ac0;

label_0x398a24: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x398a34;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(self, @selector(contentView));
    if ((*DYVal(v8))[0] == r4) goto label_0x398aa8;
    r5 = DYMsg((*DYVal(v8))[0], @selector(class));
    r6 = DYCallSDK(NSStringFromClass, r5);
    r7 = DYMsg(r6, @selector(rangeOfString:options:), @"backdrop", 1);
    if (r7 != 9223372036854775807) goto label_0x398a98;
    r8 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r8 & 1)) goto label_0x398a80;
    r9 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    r10 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d8) goto label_0x398a90;
    r11 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), 0.0);

label_0x398a90: ;
    goto label_0x398aa0;
    if ((0 + 1) < r2) goto label_0x398a28;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x398a24;
    goto label_0x398ac4;

label_0x398ac0: ;
    if (stack_chk_guard != v8) goto label_0x398adc;
    return 0;

label_0x398adc: ;

label_0x398a28: ;
label_0x398a34: ;
label_0x398a80: ;
label_0x398a98: ;
label_0x398aa0: ;
label_0x398aa8: ;
label_0x398ac4: ;
    return (id)DYVal();
}

// [0x398ae0..0x398f0c]
- (void)applyVariableBlurIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x18, local_0x20;
    DYVal stack_chk_guard, v29, v30, v8, w1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(findBackdropAndHideTintSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, r2, v30);
    if (d8 > 2) goto label_0x398c44;
    r4 = DYMsg(self, @selector(usingCAFilter));
    if (!(r4 & 1)) goto label_0x398bec;
    if (!r1) goto label_0x398c44;
    r5 = DYMsg(self, @selector(variableBlurFilter));
    if (!r5) goto label_0x398c44;
    r6 = DYMsg(self, @selector(lastAppliedH));
    if (2 > 0.5) goto label_0x398c60;
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(filters));
    r9 = DYMsg(r8, @selector(count));
    if (r9 != 1) goto label_0x398c58;
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(filters));
    r12 = DYMsg(r11, @selector(firstObject));
    r13 = DYMsg(self, @selector(variableBlurFilter));
    if (r12 == r13) goto label_0x398c44;
    goto label_0x398c60;

label_0x398bec: ;
    r14 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r15 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r16 = DYMsg(self, @selector(bounds));
    r17 = DYMsg(self, @selector(fallbackMaskHost));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r19 = DYMsg(self, @selector(bounds));
    r20 = DYMsg(self, @selector(fallbackMaskLayer));
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r22 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (stack_chk_guard != v8) goto label_0x398ef0;
    return;

label_0x398c60: ;
    r23 = DYMsg(r20, @selector(featherTop));
    if (g_data_0x88f280 != -1) goto label_0x398ed8;

label_0x398c7c: ;
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0f_%.0.0f");
    r25 = DYMsg(g_data_0x88f278, @selector(objectForKey:), r24);
    if (r25) goto label_0x398de0;
    r26 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r25, r24);
    r27 = DYCallSDK(CGBitmapContextCreate, 0, 1, 128, 8);
    if (!r27) goto label_0x398d04;
    if (d8 <= 1) goto label_0x398d0c;
    goto label_0x398d14;
    r28 = DYCallSDK(CGColorSpaceRelease, r26, 1, 128, 8);
    goto label_0x398ddc;

label_0x398d0c: ;

label_0x398d14: ;
    r29 = DYCallSDK(CGGradientCreateWithColorComponents, r26, &local_0x20, (v29 - 0x98), 4);
    r30 = DYCallSDK(CGContextDrawLinearGradient, r27, r29, 0, 4);
    r31 = DYCallSDK(CGBitmapContextCreateImage, r27, r29, 0, 4);
    r32 = DYCallSDK(CGGradientRelease, r29, r29, 0, 4);
    r33 = DYCallSDK(CGContextRelease, r27, r29, 0, 4);
    r34 = DYCallSDK(CGColorSpaceRelease, r26, r29, 0, 4);
    if (!r31) goto label_0x398ddc;
    r35 = DYMsg(g_data_0x88f278, @selector(setObject:forKey:), r31, r24);
    r36 = DYCallSDK(CGImageRelease, r31, r29, r31, r24);
    r37 = DYMsg(g_data_0x88f278, @selector(objectForKey:), r24);
    goto label_0x398de0;

label_0x398ddc: ;
    if (!0) goto label_0x398c44;
    r38 = DYMsg(r20, @selector(variableBlurFilter));
    r39 = DYMsg(r38, @selector(setValue:forKey:), 0, @"inputMaskImage");
    r40 = DYMsg(r20, @selector(variableBlurFilter));
    r41 = DYMsg(r40, @selector(setValue:forKey:), @(24.0), @"inputRadius");
    r42 = DYMsg(r20, @selector(variableBlurFilter));
    r43 = DYMsg(r42, @selector(setValue:forKey:), kCFBooleanTrue, @"inputNormalizeEdges");
    r44 = DYMsg(r1, @selector(layer));
    r45 = DYMsg(r44, @selector(setFilters:), 0);
    r46 = DYMsg(r20, @selector(variableBlurFilter));
    r47 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 1);
    r48 = DYMsg(r1, @selector(layer));
    r49 = DYMsg(r48, @selector(setFilters:), r47);
    r50 = DYMsg(r20, @selector(setLastAppliedH:), r47);
    goto label_0x398c44;

label_0x398ed8: ;
    r51 = DYCallSDK(dispatch_once, 0x88f280, __global_block_0x3990a0);
    goto label_0x398c7c;

label_0x398ef0: ;
    if (w1 != 1) goto label_0x398f08;
    r52 = DYCallSDK(objc_begin_catch);
    r53 = DYCallSDK(objc_end_catch, r52);
    goto label_0x398c44;

label_0x398f08: ;
    r54 = __Unwind_Resume();

label_0x398c44: ;
label_0x398c58: ;
label_0x398d04: ;
label_0x398de0: ;
    return;
}

// [0x398f0c..0x398f3c]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsVariableBlurView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(applyVariableBlurIfNeeded));
    return;
}

// [0x398f3c..0x398f84]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsVariableBlurView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x398f7c;
    r3 = DYMsg(self, @selector(applyVariableBlurIfNeeded));

label_0x398f7c: ;
    return;
}

// [0x398f84..0x398f90]
- (id)variableBlurFilter {
    return self->_variableBlurFilter;
}

// [0x398f90..0x398fbc]
- (void)setVariableBlurFilter:(id)variableBlurFilter {
    self->_variableBlurFilter = variableBlurFilter;
    return;
}

// [0x398fbc..0x398fc8]
- (id)fallbackMaskHost {
    return self->_fallbackMaskHost;
}

// [0x398fc8..0x398ff4]
- (void)setFallbackMaskHost:(id)fallbackMaskHost {
    self->_fallbackMaskHost = fallbackMaskHost;
    return;
}

// [0x398ff4..0x399000]
- (id)fallbackMaskLayer {
    return self->_fallbackMaskLayer;
}

// [0x399000..0x39902c]
- (void)setFallbackMaskLayer:(id)fallbackMaskLayer {
    self->_fallbackMaskLayer = fallbackMaskLayer;
    return;
}

// [0x39902c..0x399038]
- (double)lastAppliedH {
    return self->_lastAppliedH;
}

// [0x399038..0x399044]
- (void)setLastAppliedH:(double)lastAppliedH {
    self->_lastAppliedH = lastAppliedH;
    return;
}

// [0x399044..0x399050]
- (double)featherTop {
    return self->_featherTop;
}

// [0x399050..0x39905c]
- (void)setFeatherTop:(double)featherTop {
    self->_featherTop = featherTop;
    return;
}

// [0x39905c..0x399068]
- (BOOL)usingCAFilter {
    return self->_usingCAFilter;
}

// [0x399068..0x399074]
- (void)setUsingCAFilter:(BOOL)usingCAFilter {
    self->_usingCAFilter = usingCAFilter;
    return;
}


@end
