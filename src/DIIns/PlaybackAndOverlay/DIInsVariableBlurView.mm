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
    r1 = [NSCache new];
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
    r3 = [(id)arg0 parentViewController];
    if (!r3) goto label_0x39923c;
    if (g_data_0x88f288) goto label_0x399224;
    g_data_0x88f288 = DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge");
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);
    if (!(r4 & 1)) goto label_0x39923c;
    r5 = hook_or_fn_0x3992d4(r3, DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);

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
    r3 = [(id)arg0 parentViewController];
    if (!r3) goto label_0x3992c0;
    if (g_data_0x88f288) goto label_0x3992a8;
    g_data_0x88f288 = DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge");
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);
    if (!(r4 & 1)) goto label_0x3992c0;
    r5 = hook_or_fn_0x3992d4(r3, DY_SDK_CALL(objc_getClass, "AWEDPlayerViewController_Merge"), arg2, arg3);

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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88f240 = r1;
    r2 = [(id)g_data_0x88f240 addObject:arg0];
    r3 = hook_or_fn_0x45bcb4(arg0, v30, arg0, arg3);
    if (!r3) goto label_0x3993bc;
    r4 = [(id)arg0 isViewLoaded];
    if (!r4) goto label_0x3993bc;
    r5 = [(id)arg0 view];
    r6 = [(id)r5 window];
    if (!r6) goto label_0x3993b8;
    r7 = [(id)r5 window];
    r8 = [(id)r7 windowLevel];
    if (d8 == (*UIWindowLevelNormal)) goto label_0x3994c0;
    r9 = [(id)arg0 viewIfLoaded];
    r10 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bec1, arg0, arg3);
    r11 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bec3, arg0, arg3);
    if (!r10) goto label_0x39940c;
    r12 = [(id)r10 removeFromSuperview];

label_0x39940c: ;
    if (!r11) goto label_0x399414;
    r13 = [(id)r11 removeFromSuperview];

label_0x399414: ;
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec1, 0, 1);
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec2, 0, 1);
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec3, 0, 1);
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bec0, 0, 1);
    r18 = [(id)r17 boolValue];
    r19 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec0, 0, 1);
    r20 = hook_or_fn_0x399a58(arg0, 0x88bec0, 0, 1);
    if (!r20) goto label_0x39949c;
    r21 = hook_or_fn_0x399b5c(r20, 0, 0, 1);
    if (((r9 == 0) ? 0 : r18) != 1) goto label_0x39949c;
    r22 = [(id)r20 frame];
    r23 = [(id)r9 bounds];
    r24 = DY_SDK_CALL(CGRectEqualToRect, r23, 0, 0, 1);
    if ((r24 & 1)) goto label_0x39949c;
    r25 = [(id)r9 bounds];
    r26 = [(id)r20 setFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x88bebf = 0;
    return arg0;

label_0x3994c0: ;
    r27 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(hasInlandscape));
    if (!(r27 & 1)) goto label_0x3994dc;
    r28 = [(id)arg0 hasInlandscape];
    if ((r28 & 1)) goto label_0x3993b8;

label_0x3994dc: ;
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(isInLandscapeFeedStatus));
    if (!(r29 & 1)) goto label_0x3994f8;
    r30 = [(id)arg0 isInLandscapeFeedStatus];
    if ((r30 & 1)) goto label_0x3993b8;

label_0x3994f8: ;
    r31 = DKPrefBool(@"DYInsDetailHideBottomComment");
    if ((r31 & 1)) goto label_0x399518;
    r32 = DKPrefBool(@"DYInsHideChatVideoBottomBar");
    if (!r32) goto label_0x39957c;
    if (!arg0) goto label_0x399578;

label_0x399530: ;
    if (0 hi 7) goto label_0x399578;
    r33 = [(id)arg0 class];
    r34 = DY_SDK_CALL(NSStringFromClass, r33);
    r35 = [(id)r34 containsString:@"AwemeDetailTableViewController"];
    if ((r35 & 1)) goto label_0x399600;
    r36 = [(id)arg0 parentViewController];
    if (r36) goto label_0x399530;

label_0x39957c: ;
    r37 = hook_or_fn_0x39994c(r9);
    if (d8 <= 0.0) goto label_0x3993c0;
    r38 = [(id)arg0 view];
    r39 = hook_or_fn_0x399a58(arg0);
    if (!r39) goto label_0x3995f8;
    r40 = [(id)r38 bounds];
    r41 = DY_SDK_CALL(CGRectGetWidth, r40);
    r42 = [(id)r38 bounds];
    r43 = DY_SDK_CALL(CGRectGetHeight, r42);
    r44 = hook_or_fn_0x39994c(r38);
    if (d8 <= 40) goto label_0x399608;

label_0x3995f8: ;
    g_data_0x88bebf = 0;
    goto label_0x399914;
    goto label_0x3993b8;

label_0x399608: ;
    r45 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec0, kCFBooleanTrue, 1);
    r46 = [(id)r38 setClipsToBounds:1];
    r47 = [(id)r39 frame];
    r48 = DY_SDK_CALL(CGRectGetMinX, r47, 0x88bec0, 1, 1);
    if (d0 > 0.5) goto label_0x399668;
    r49 = [(id)r39 frame];
    r50 = DY_SDK_CALL(CGRectGetMinY, r49, 0x88bec0, 1, 1);
    if (d0 > 0.5) goto label_0x399668;
    r51 = [(id)r39 frame];
    r52 = DY_SDK_CALL(CGRectGetWidth, r51, 0x88bec0, 1, 1);
    if (d0 > 0.5) goto label_0x399668;
    r53 = [(id)r39 frame];
    r54 = DY_SDK_CALL(CGRectGetHeight, r53, 0x88bec0, 1, 1);
    if (d0 <= 0.5) goto label_0x39967c;
    r55 = [(id)r39 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r56 = [(id)r39 setNeedsLayout];
    r57 = [(id)r39 layoutIfNeeded];
    r58 = [(id)r39 clipsToBounds];
    if ((r58 & 1)) goto label_0x399688;
    r59 = [(id)r39 setClipsToBounds:1];
    r60 = hook_or_fn_0x399b5c(r39, 1, 1, 1);
    r61 = DY_SDK_CALL(objc_getAssociatedObject, arg0, r20, 1, 1);
    r62 = DY_SDK_CALL(objc_getAssociatedObject, arg0, (r20 + 1), 1, 1);
    if (r61) goto label_0x399754;
    r63 = [UIView new];
    r64 = [(id)r63 setUserInteractionEnabled:0];
    r65 = [(id)r63 setClipsToBounds:1];
    r66 = [UIColor clearColor];
    r67 = [(id)r63 setBackgroundColor:r66];
    r68 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec1, r63, 1);
    if (!DY_SDK_CALL(NSClassFromString, @"_UIPortalView")) goto label_0x399754;
    r69 = [[DY_SDK_CALL(NSClassFromString, @"_UIPortalView") alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r70 = [(id)r69 setUserInteractionEnabled:0];
    r71 = [(id)r69 setValue:kCFBooleanFalse forKey:@"hidesSourceView"];
    r72 = [(id)r69 setValue:kCFBooleanTrue forKey:@"matchesAlpha"];
    r73 = [(id)r69 setValue:kCFBooleanFalse forKey:@"allowsHitTesting"];
    r74 = [(id)r63 addSubview:r69];
    r75 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec2, r69, 1);
    goto label_0x399758;

label_0x399754: ;

label_0x399758: ;
    r76 = [(id)r63 frame];
    r77 = DY_SDK_CALL(CGRectEqualToRect, r76);
    if ((r77 & 1)) goto label_0x39978c;
    r78 = [(id)r63 setFrame:CGRectMake(0.0, d1, d2, d3)];

label_0x39978c: ;
    r79 = [(id)r63 superview];
    if (r79 == r38) goto label_0x3997b0;
    r80 = [(id)r38 insertSubview:r63 aboveSubview:r39];

label_0x3997b0: ;
    if (!r62) goto label_0x399864;
    r81 = [(id)r62 valueForKey:@"sourceView"];
    if (r81 == r39) goto label_0x3997e8;
    r82 = [(id)r62 setValue:r39 forKey:@"sourceView"];

label_0x3997e8: ;
    r83 = DY_SDK_CALL(CGAffineTransformMakeScale);
    r84 = [(id)r62 transform];
    r85 = DY_SDK_CALL(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0);
    if ((r85 & 1)) goto label_0x399810;
    r86 = [(id)r62 setTransform:&local_0x30];

label_0x399810: ;
    r87 = [(id)r62 bounds];
    r88 = DY_SDK_CALL(CGRectEqualToRect, r87);
    if ((r88 & 1)) goto label_0x399830;
    r89 = [(id)r62 setBounds:v2];

label_0x399830: ;
    r90 = [(id)r62 center];
    if (d0 > 0.25) goto label_0x399858;
    r91 = [(id)r62 center];
    if (d0 <= 0.25) goto label_0x399864;

label_0x399858: ;
    r92 = [(id)r62 setCenter:v2];

label_0x399864: ;
    r93 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bec3);
    if (r93) goto label_0x3998a8;
    r94 = [[DIInsVariableBlurView alloc] initWithFeatherTop:8];
    r95 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec3, r94, 1);

label_0x3998a8: ;
    r96 = [(id)r94 frame];
    r97 = DY_SDK_CALL(CGRectEqualToRect, r96);
    if ((r97 & 1)) goto label_0x3998d4;
    r98 = [(id)r94 setFrame:CGRectMake(0.0, d1, d2, d3)];

label_0x3998d4: ;
    r99 = [(id)r94 superview];
    if (r99 == r38) goto label_0x3998fc;
    r100 = [(id)r38 insertSubview:r94 aboveSubview:r63];

label_0x3998fc: ;
    r101 = [(id)r94 applyVariableBlurIfNeeded];
    g_data_0x88bebf = 0;
    goto label_0x3994b4;
    if (w1 != 1) goto label_0x399948;
    r102 = DY_SDK_CALL(objc_begin_catch, r38);
    r103 = DY_SDK_CALL(objc_end_catch, r102);
    goto label_0x399740;
    if (w1 != 1) goto label_0x399948;
    r104 = DY_SDK_CALL(objc_begin_catch, r103);
    r105 = DY_SDK_CALL(objc_end_catch, r104);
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
    r1 = [(id)arg0 bounds];
    r2 = DY_SDK_CALL(CGRectGetHeight, r1, v30, arg2, arg3);
    if (d8 > 400) goto label_0x399a48;
    r3 = hook_or_fn_0x020054(arg0, v30, arg2, arg3);
    if (!r3) goto label_0x3999e0;
    r4 = hook_or_fn_0x0200e0(r3, v30, arg2, arg3);
    if (!r4) goto label_0x3999e4;
    r5 = [(id)r4 doubleValue];
    if (400 <= 300) goto label_0x3999e4;
    r6 = [(id)r4 doubleValue];
    if (400 <= (d8 + -20)) goto label_0x3999e4;
    r7 = [(id)r4 doubleValue];
    goto label_0x399a40;

label_0x3999e0: ;

label_0x3999e4: ;
    r8 = [(id)arg0 window];
    if (!r8) goto label_0x399a38;
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9);
    if (d0 <= 2) goto label_0x399a38;
    r11 = [(id)r8 safeAreaInsets];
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
    r1 = [(id)arg0 childViewControllers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x399b20;

label_0x399aa0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x399ab0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x399ab0: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPlayVideoViewController")) goto label_0x399b0c;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEPlayVideoViewController"));
    if (!(r4 & 1)) goto label_0x399b0c;
    r5 = [v8[0] isViewLoaded];
    if (!r5) goto label_0x399b0c;
    r6 = [v8[0] view];
    r7 = [(id)r6 superview];
    r8 = [(id)arg0 viewIfLoaded];
    if (r7 == r8) goto label_0x399b28;
    if ((0 + 1) < r2) goto label_0x399aa4;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x399aa0;

label_0x399b20: ;
    goto label_0x399b3c;

label_0x399b28: ;
    r10 = [v8[0] view];
    if ((*stack_chk_guard) != v8) goto label_0x399b58;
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEGradientView")) goto label_0x399c68;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x399c60;

label_0x399bcc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x399bdc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEGradientView"));
    if (!(r4 & 1)) goto label_0x399bfc;
    r5 = [(*v8)[0] bounds];
    r6 = hook_or_fn_0x02d0ac((*v8)[0], DY_SDK_CALL(NSClassFromString, @"AWEGradientView"));
    goto label_0x399c4c;

label_0x399bfc: ;
    r7 = [(*v8)[0] subviews];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x399c48;
    r9 = [(*v8)[0] class];
    r10 = DY_SDK_CALL(NSStringFromClass, r9);
    r11 = [(id)r10 hasPrefix:@"TT"];
    if ((r11 & 1)) goto label_0x399c4c;
    r12 = hook_or_fn_0x399b5c((*v8)[0], arg1, @"TT");
    goto label_0x399c4c;
    if ((0 + 1) < r2) goto label_0x399bd0;
    r13 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r13) goto label_0x399bcc;
    if ((*stack_chk_guard) != v8) goto label_0x399c7c;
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
    r1 = [UIBlurEffect effectWithStyle:4];
    r2 = [super initWithEffect:r1];
    if (!r2) goto label_0x3987bc;
    r3 = [(id)r2 setUserInteractionEnabled:0];
    r4 = [UIColor clearColor];
    r5 = [(id)r2 setBackgroundColor:r4];
    r2->_featherTop = d8;
    r6 = [(id)r2 setupCAFilter];

label_0x3987bc: ;
    return r2;
}

// [0x3987d0..0x3989d4]
- (void)setupCAFilter {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"filterWithType:", v30);
    if (!DY_SDK_CALL(NSClassFromString, @"CAFilter")) goto label_0x39887c;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"CAFilter"), r1);
    if (!(r2 & 1)) goto label_0x39887c;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"CAFilter"), r1, @"variableBlur");
    if (!r3) goto label_0x39887c;
    r4 = [(id)r3 setValue:@(24.0) forKey:@"inputRadius"];
    r5 = [(id)r3 setValue:kCFBooleanTrue forKey:@"inputNormalizeEdges"];
    r6 = [self setVariableBlurFilter:r3];
    r7 = [self setUsingCAFilter:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3989cc;
    return;
    if (r1 != 1) goto label_0x3989d0;
    r8 = DY_SDK_CALL(objc_begin_catch, r3, r1, 1, @"inputNormalizeEdges");
    r9 = DY_SDK_CALL(objc_end_catch, r8, r1, 1, @"inputNormalizeEdges");
    r10 = [self setUsingCAFilter:0];
    r11 = [UIBlurEffect effectWithStyle:1];
    r12 = [self setEffect:r11];
    r13 = [UIView new];
    self->_fallbackMaskHost = r13;
    r14 = CAGradientLayer.layer;
    self->_fallbackMaskLayer = r14;
    r15 = [UIColor colorWithWhite:r11 alpha:@"inputNormalizeEdges"];
    r16 = [(id)r15 CGColor];
    r17 = [UIColor colorWithWhite:r11 alpha:@"inputNormalizeEdges"];
    r18 = [(id)r17 CGColor];
    r19 = [UIColor colorWithWhite:r11 alpha:@"inputNormalizeEdges"];
    r20 = [(id)r19 CGColor];
    r21 = [NSArray arrayWithObjects:&local_0x0 count:3];
    r22 = [self->_fallbackMaskLayer setColors:r21];
    r23 = [self->_fallbackMaskLayer setLocations:@[@(0.0), @(0.12), @(1.0)]];
    r24 = [self->_fallbackMaskLayer setStartPoint:@[@(0.0), @(0.12), @(1.0)]];
    r25 = [self->_fallbackMaskLayer setEndPoint:@[@(0.0), @(0.12), @(1.0)]];
    r26 = [self->_fallbackMaskHost layer];
    r27 = [(id)r26 addSublayer:self->_fallbackMaskLayer];
    r28 = [self setMaskView:self->_fallbackMaskHost];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3989cc;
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
    r1 = [self subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x398ac0;

label_0x398a24: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x398a34;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [self contentView];
    if ((*v8)[0] == r4) goto label_0x398aa8;
    r5 = [(*v8)[0] class];
    r6 = DY_SDK_CALL(NSStringFromClass, r5);
    r7 = [(id)r6 rangeOfString:@"backdrop" options:1];
    if (r7 != 9223372036854775807) goto label_0x398a98;
    r8 = [(*v8)[0] isHidden];
    if ((r8 & 1)) goto label_0x398a80;
    r9 = [(*v8)[0] setHidden:1];
    r10 = [(*v8)[0] alpha];
    if (d0 <= d8) goto label_0x398a90;
    r11 = [(*v8)[0] setAlpha:0.0];

label_0x398a90: ;
    goto label_0x398aa0;
    if ((0 + 1) < r2) goto label_0x398a28;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r12) goto label_0x398a24;
    goto label_0x398ac4;

label_0x398ac0: ;
    if ((*stack_chk_guard) != v8) goto label_0x398adc;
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
    r1 = [self findBackdropAndHideTintSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, v30);
    if (d8 > 2) goto label_0x398c44;
    r4 = [self usingCAFilter];
    if (!(r4 & 1)) goto label_0x398bec;
    if (!r1) goto label_0x398c44;
    r5 = [self variableBlurFilter];
    if (!r5) goto label_0x398c44;
    r6 = [self lastAppliedH];
    if (2 > 0.5) goto label_0x398c60;
    r7 = [(id)r1 layer];
    r8 = [(id)r7 filters];
    r9 = [(id)r8 count];
    if (r9 != 1) goto label_0x398c58;
    r10 = [(id)r1 layer];
    r11 = [(id)r10 filters];
    r12 = [(id)r11 firstObject];
    r13 = [self variableBlurFilter];
    if (r12 == r13) goto label_0x398c44;
    goto label_0x398c60;

label_0x398bec: ;
    r14 = [CATransaction begin];
    r15 = [CATransaction setDisableActions:1];
    r16 = [self bounds];
    r17 = [self fallbackMaskHost];
    r18 = [(id)r17 setFrame:CGRectMake(d0, d1, d2, d3)];
    r19 = [self bounds];
    r20 = [self fallbackMaskLayer];
    r21 = [(id)r20 setFrame:CGRectMake(d0, d1, d2, d3)];
    r22 = [CATransaction commit];
    if ((*stack_chk_guard) != v8) goto label_0x398ef0;
    return;

label_0x398c60: ;
    r23 = [(id)r20 featherTop];
    if (g_data_0x88f280 != -1) goto label_0x398ed8;

label_0x398c7c: ;
    r24 = [NSString stringWithFormat:@"%.0f_%.0f"];
    r25 = [(id)g_data_0x88f278 objectForKey:r24];
    if (r25) goto label_0x398de0;
    r26 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r25, r24);
    r27 = DY_SDK_CALL(CGBitmapContextCreate, 0, 1, 128, 8);
    if (!r27) goto label_0x398d04;
    if (d8 <= 1) goto label_0x398d0c;
    goto label_0x398d14;
    r28 = DY_SDK_CALL(CGColorSpaceRelease, r26, 1, 128, 8);
    goto label_0x398ddc;

label_0x398d0c: ;

label_0x398d14: ;
    r29 = DY_SDK_CALL(CGGradientCreateWithColorComponents, r26, &local_0x20, (v29 - 0x98), 4);
    r30 = DY_SDK_CALL(CGContextDrawLinearGradient, r27, r29, 0, 4);
    r31 = DY_SDK_CALL(CGBitmapContextCreateImage, r27, r29, 0, 4);
    r32 = DY_SDK_CALL(CGGradientRelease, r29, r29, 0, 4);
    r33 = DY_SDK_CALL(CGContextRelease, r27, r29, 0, 4);
    r34 = DY_SDK_CALL(CGColorSpaceRelease, r26, r29, 0, 4);
    if (!r31) goto label_0x398ddc;
    r35 = [(id)g_data_0x88f278 setObject:r31 forKey:r24];
    r36 = DY_SDK_CALL(CGImageRelease, r31, r29, r31, r24);
    r37 = [(id)g_data_0x88f278 objectForKey:r24];
    goto label_0x398de0;

label_0x398ddc: ;
    if (!0) goto label_0x398c44;
    r38 = [(id)r20 variableBlurFilter];
    r39 = [(id)r38 setValue:0 forKey:@"inputMaskImage"];
    r40 = [(id)r20 variableBlurFilter];
    r41 = [(id)r40 setValue:@(24.0) forKey:@"inputRadius"];
    r42 = [(id)r20 variableBlurFilter];
    r43 = [(id)r42 setValue:kCFBooleanTrue forKey:@"inputNormalizeEdges"];
    r44 = [(id)r1 layer];
    r45 = [(id)r44 setFilters:0];
    r46 = [(id)r20 variableBlurFilter];
    r47 = [NSArray arrayWithObjects:&local_0x18 count:1];
    r48 = [(id)r1 layer];
    r49 = [(id)r48 setFilters:r47];
    r50 = [(id)r20 setLastAppliedH:r47];
    goto label_0x398c44;

label_0x398ed8: ;
    r51 = DY_SDK_CALL(dispatch_once, 0x88f280, __global_block_0x3990a0);
    goto label_0x398c7c;

label_0x398ef0: ;
    if (w1 != 1) goto label_0x398f08;
    r52 = DY_SDK_CALL(objc_begin_catch);
    r53 = DY_SDK_CALL(objc_end_catch, r52);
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
    r1 = [super layoutSubviews];
    r2 = [self applyVariableBlurIfNeeded];
    return;
}

// [0x398f3c..0x398f84]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x398f7c;
    r3 = [self applyVariableBlurIfNeeded];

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

// [0x399074..0x3990a0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
