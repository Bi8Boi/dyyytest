// ============================================================================
//  TKKSOrbitBubbleNode.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSOrbitBubbleNode : UIControl
//  Layout    : Binary Class @ 0x882f28 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 9 methods, 26 helper/hook funcs
//  Pref Keys : DYInsCommentReplyBottomBarMode
//  Class Refs: AWECommentContainerViewController, AWECommentInputBackgroundView, AWECommentInputViewSwiftImpl.CommentInputContainerView, AWEIMEmoticonPanelContainerView, AWEListKitMagicCollectionView, NSThread, NSValue, UIBezierPath (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x18ca48..0x18cccc] // Refs: NSValue
DYVal hook_or_fn_0x18ca48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0;
    DYVal v2, v30;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x18ccb0;
    r1 = hook_or_fn_0x18cccc(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x18c374(r1, arg1, v30, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdff, v30, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be00, v30, arg3);
    if (!r1) goto label_0x18caec;
    if (r3) goto label_0x18caec;
    r5 = DYMsg(arg0, @selector(contentInset));
    r6 = DYMsg(objc_getClass("NSValue"), @selector(valueWithUIEdgeInsets:), v30);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdff, r6, 1);

label_0x18caec: ;
    if (!r1) goto label_0x18cb1c;
    if (r4) goto label_0x18cb1c;
    r8 = DYMsg(arg0, @selector(scrollIndicatorInsets));
    r9 = DYMsg(objc_getClass("NSValue"), @selector(valueWithUIEdgeInsets:), v2);
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be00, r9, 1);

label_0x18cb1c: ;
    if (!r2) goto label_0x18cb2c;
    if (!r6) goto label_0x18cbd8;
    r11 = DYMsg(r6, @selector(UIEdgeInsetsValue));
    goto label_0x18cbdc;

label_0x18cb2c: ;
    if (!r6) goto label_0x18cb5c;
    r12 = DYMsg(arg0, @selector(contentInset));
    r13 = DYMsg(r6, @selector(UIEdgeInsetsValue));
    if (d9 == d1) goto label_0x18cb5c;
    r14 = DYMsg(r6, @selector(UIEdgeInsetsValue));
    r15 = hook_or_fn_0x18cdc4(arg0);

label_0x18cb5c: ;
    if (!r9) goto label_0x18cb8c;
    r16 = DYMsg(arg0, @selector(scrollIndicatorInsets));
    r17 = DYMsg(r9, @selector(UIEdgeInsetsValue));
    if (d9 == d1) goto label_0x18cb8c;
    r18 = DYMsg(r9, @selector(UIEdgeInsetsValue));
    r19 = hook_or_fn_0x18ce08(arg0);

label_0x18cb8c: ;
    r20 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be01);
    if (!r20) goto label_0x18cc90;
    r21 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be01, 0, 1);
    r22 = DYMsg(arg0, @selector(superview));
    r23 = DYMsg(r22, @selector(setNeedsLayout));
    goto label_0x18cc90;
    r24 = DYMsg(arg0, @selector(contentInset));
    if (!r9) goto label_0x18cbf0;
    r25 = DYMsg(r9, @selector(UIEdgeInsetsValue));
    goto label_0x18cbf4;
    r26 = DYMsg(arg0, @selector(scrollIndicatorInsets));
    r27 = DYMsg(arg0, @selector(contentInset));
    if (d1 != d9) goto label_0x18cc18;
    if (d2 == 0.0) goto label_0x18cc28;

label_0x18cc18: ;
    r28 = hook_or_fn_0x18cdc4(arg0);
    r29 = DYMsg(arg0, @selector(scrollIndicatorInsets));
    if (d1 != d12) goto label_0x18cc44;
    if (0.0 == 0.0) goto label_0x18cc58;

label_0x18cc44: ;
    r30 = hook_or_fn_0x18ce08(arg0);
    r31 = DYMsg(arg0, @selector(frame));
    r32 = hook_or_fn_0x18ce4c(arg0, &local_0x0);
    if (!r32) goto label_0x18cc90;
    r33 = DYMsg(arg0, @selector(frame));
    r34 = DYCallSDK(CGRectEqualToRect, r33, &local_0x0);
    if ((r34 & 1)) goto label_0x18cc90;
    r35 = DYMsg(arg0, @selector(setFrame:), CGRectMake(d0, d1, 0.0, d3));

label_0x18cc90: ;
    if (!arg1) goto label_0x18cca4;
    r36 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdff, 0, 1);
    r37 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be00, 0, 1);

label_0x18ccb0: ;
    return arg0;

label_0x18cbd8: ;
label_0x18cbdc: ;
label_0x18cbf0: ;
label_0x18cbf4: ;
label_0x18cc28: ;
label_0x18cc58: ;
label_0x18cca4: ;
    return (DYVal)DYVal();
}

// [0x18cccc..0x18cdc4] // Refs: AWECommentContainerViewController, UIViewController
DYVal hook_or_fn_0x18cccc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x18cdb0;

label_0x18cd04: ;
    if (!arg0) goto label_0x18cda8;
    if (0 > 39) goto label_0x18cda8;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x18cd88;
    if (!arg0) goto label_0x18cd84;

label_0x18cd34: ;
    if (0 >= 12) goto label_0x18cd84;
    if (g_data_0x88d3a8) goto label_0x18cd50;
    g_data_0x88d3a8 = DYCallSDK(objc_getClass, "AWECommentContainerViewController");
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "AWECommentContainerViewController"));
    if ((r3 & 1)) goto label_0x18cda8;
    r4 = DYMsg(arg0, @selector(parentViewController));
    if (r4) goto label_0x18cd34;

label_0x18cd88: ;
    r5 = DYMsg(arg0, @selector(nextResponder));
    goto label_0x18cd04;
    goto label_0x18cdb4;

label_0x18cdb0: ;
    return 0;

label_0x18cd50: ;
label_0x18cd84: ;
label_0x18cda8: ;
label_0x18cdb4: ;
    return (DYVal)DYVal();
}

// [0x18cdc4..0x18ce08]
DYVal hook_or_fn_0x18cdc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be02, kCFBooleanTrue, 1);
    r2 = DYMsg(arg0, @selector(setContentInset:), kCFBooleanTrue);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be02, 0, 1);
    return arg0;
}

// [0x18ce08..0x18ce4c]
DYVal hook_or_fn_0x18ce08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be03, kCFBooleanTrue, 1);
    r2 = DYMsg(arg0, @selector(setScrollIndicatorInsets:), kCFBooleanTrue);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be03, 0, 1);
    return arg0;
}

// [0x18ce4c..0x18cf18]
DYVal hook_or_fn_0x18ce4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x18cef8;
    r1 = hook_or_fn_0x18cccc(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x18c374(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x18cef8;
    r3 = DYMsg(arg0, @selector(superview));
    if (!r3) goto label_0x18cf00;
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, arg1, arg2, arg3);
    if (d0 <= 0.0) goto label_0x18cf00;
    r6 = DYCallSDK(CGRectGetMinY, r5, arg1, arg2, arg3);
    r7 = DYCallSDK(CGRectGetHeight, r6, arg1, arg2, arg3);
    if ((d8 - d0) ls (d0 + 0.5)) goto label_0x18cf00;
    *(arg1 + 0x18) = (d8 - d0);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be01, kCFBooleanTrue, 1);
    goto label_0x18cf04;

label_0x18cef8: ;
    goto label_0x18cf08;

label_0x18cf00: ;
    return 0;

label_0x18cf04: ;
label_0x18cf08: ;
    return (DYVal)DYVal();
}

// [0x18cf18..0x18cf64]
DYVal hook_or_fn_0x18cf18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88d3a0 != -1) goto label_0x18cf4c;

label_0x18cf34: ;
    return g_data_0x88d398;

label_0x18cf4c: ;
    r1 = DYCallSDK(dispatch_once, 0x88d3a0, __global_block_0x18cf64);
    goto label_0x18cf34;
    return (DYVal)DYVal();
}

// [0x18cf64..0x18cf88] // GlobalBlock struct @ 0x73f340 | Refs: AWECommentInputViewSwiftImpl.CommentInputContainerView
DYVal __global_block_invoke_0x18cf64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88d398 = DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView");
    return DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView");
}

// [0x18cf88..0x18d030]
DYVal hook_or_fn_0x18cf88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x18bbd4(arg0, arg1, arg2, arg3);
    if (r1 != arg1) goto label_0x18cff8;
    r2 = hook_or_fn_0x18bd40(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x18cff8;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf9, arg2, arg3);
    r4 = DYMsg(r3, @selector(boolValue));
    if (!r4) goto label_0x18cff8;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdf7, arg2, arg3);
    r6 = DYMsg(r5, @selector(boolValue));
    if (!(r6 & 1)) goto label_0x18d00c;

label_0x18cff8: ;
    return 0;

label_0x18d00c: ;
    r7 = hook_or_fn_0x18bf20(arg0);
    r8 = hook_or_fn_0x18d030(r7, 0);
    goto label_0x18cffc;

label_0x18cffc: ;
    return (DYVal)DYVal();
}

// [0x18d030..0x18d12c]
DYVal hook_or_fn_0x18d030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x18d110;
    if (arg1 > 5) goto label_0x18d110;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x18d10c;

label_0x18d090: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x18d0a0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r4 & 1)) goto label_0x18d0f0;
    r5 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d8) goto label_0x18d0f0;
    r6 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r7 = DYCallSDK(CGRectIsEmpty, r6);
    if ((r7 & 1)) goto label_0x18d0f0;
    r8 = DYMsg((*DYVal(v8))[0], @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8);
    r10 = DYMsg(r9, @selector(isEqualToString:), @"AWEIMEmoticonPanelContainerView");
    if ((r10 & 1)) goto label_0x18d108;
    r11 = hook_or_fn_0x18d030((*DYVal(v8))[0], (arg1 + 1), @"AWEIMEmoticonPanelContainerView");
    if ((r11 & 1)) goto label_0x18d108;
    if ((0 + 1) < r2) goto label_0x18d094;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x18d090;
    goto label_0x18d10c;

label_0x18d108: ;
    if (stack_chk_guard != v8) goto label_0x18d128;
    return 1;

label_0x18d128: ;

label_0x18d094: ;
label_0x18d0a0: ;
label_0x18d0f0: ;
label_0x18d10c: ;
label_0x18d110: ;
    return (DYVal)DYVal();
}

// [0x18d12c..0x18d164]
DYVal hook_or_fn_0x18d12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x18d150;
    r2 = DYMsg(arg0, arg1, arg2);
    goto label_0x18d154;

label_0x18d150: ;
    return 0;

label_0x18d154: ;
    return (DYVal)DYVal();
}

// [0x18d164..0x18d284] // GlobalBlock struct @ 0x73f300 | Refs: UIView
DYVal __global_block_invoke_0x18d164(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg1, @selector(object));
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x18d278;
    r4 = DYMsg(arg1, @selector(object));
    r5 = hook_or_fn_0x18cccc(r4, r2, arg2, arg3);
    r6 = hook_or_fn_0x18bf20(r5, r2, arg2, arg3);
    if (!r5) goto label_0x18d240;
    if (!r6) goto label_0x18d240;
    if (!r4) goto label_0x18d220;

label_0x18d1fc: ;
    if (r4 == r6) goto label_0x18d22c;
    r7 = DYMsg(r4, @selector(superview));
    if (r7) goto label_0x18d1fc;
    goto label_0x18d240;
    if (!r5) goto label_0x18d270;
    (*DYVal(0x88d388)) = /* weak */ r4;
    (*DYVal(0x88d390)) = /* weak */ r5;
    r8 = hook_or_fn_0x18bcdc(r5, 1);

label_0x18d278: ;
    return arg1;

label_0x18d220: ;
label_0x18d22c: ;
label_0x18d240: ;
label_0x18d270: ;
    return (DYVal)DYVal();
}

// [0x18d284..0x18d2e8] // GlobalBlock struct @ 0x73f2c0 | Keys: DYInsCommentReplyBottomBarMode
DYVal __global_block_invoke_0x18d284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c37e0(@"DYInsCommentReplyBottomBarMode", @"评论区回复底栏", @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x18d2e8, @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x18d2e8, @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x18d2e8..0x18d2ec] // GlobalBlock struct @ 0x73f2e0
DYVal __global_block_invoke_0x18d2e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x18d2ec(arg0, arg1, arg2, arg3);
}

// [0x18d2ec..0x18d32c] // Refs: NSThread
DYVal hook_or_fn_0x18d2ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x18bbd4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x18d300;
    r2 = hook_or_fn_0x18bbe0(r1, arg1, arg2, arg3);

label_0x18d300: ;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x18d318;
    return __global_block_invoke_0x18d32c(r3);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x18d32c);

label_0x18d318: ;
    return (DYVal)DYVal();
}

// [0x18d32c..0x18d3ac] // GlobalBlock struct @ 0x73f2a0
DYVal __global_block_invoke_0x18d32c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88d380, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x18d390;

label_0x18d364: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x18d374;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x18bdb4((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x18d368;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x18d364;
    r6 = hook_or_fn_0x18c424(r1, &local_0x0, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x18d3a8;
    return r6;

label_0x18d3a8: ;

label_0x18d368: ;
label_0x18d374: ;
label_0x18d390: ;
    return (DYVal)DYVal();
}

// [0x18d3ac..0x18d4e8] // GlobalBlock struct @ 0x73f360 | Refs: AWECommentContainerViewController, AWECommentInputBackgroundView, AWEIMEmoticonPanelContainerView, AWEListKitMagicCollectionView
DYVal __global_block_invoke_0x18d3ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentContainerViewController"), arg1, arg2, arg3);
    g_data_0x88d3b8 = r1;
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x18d4e8, 0x88d3c0);
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x18d530, 0x88d3c8);
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x18d568, 0x88d3d0);
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"), DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x18d568);
    g_data_0x88d3d8 = r2;
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"), @selector(setFrame:), &hook_or_fn_0x18d648, 0x88d3e0);
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"), @selector(setContentInset:), &hook_or_fn_0x18d690, 0x88d3e8);
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"), @selector(setScrollIndicatorInsets:), &hook_or_fn_0x18d75c, 0x88d3f0);
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"), @selector(layoutSubviews), &hook_or_fn_0x18d828, 0x88d3f8);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), DYCallSDK(objc_getClass, "AWEListKitMagicCollectionView"), @selector(layoutSubviews), &hook_or_fn_0x18d828);
    g_data_0x88d400 = r3;
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), @selector(didMoveToWindow), &hook_or_fn_0x18d894, 0x88d408);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), DYCallSDK(objc_getClass, "AWEIMEmoticonPanelContainerView"), @selector(didMoveToWindow), &hook_or_fn_0x18d894);
    g_data_0x88d410 = r4;
    DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(didMoveToWindow), &hook_or_fn_0x18d8d4, 0x88d418);
    return DYins_GatedHookMethod("DKCommentBottomBar", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(layoutSubviews), &hook_or_fn_0x18d924);
}

// [0x18d4e8..0x18d530]
DYVal hook_or_fn_0x18d4e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88d3c0)(arg0, arg1, arg2, arg3);
    if (!g_data_0x88d380) goto label_0x18d514;
    r2 = DYMsg(g_data_0x88d380, @selector(addObject:), arg0);

label_0x18d514: ;
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf9, kCFBooleanTrue, 1);
    return hook_or_fn_0x18bdb4(arg0, 0x88bdf9, kCFBooleanTrue, 1);
}

// [0x18d530..0x18d568]
DYVal hook_or_fn_0x18d530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x88d3c8)(arg0, arg1, arg2, arg3);
    if (!g_data_0x88d380) goto label_0x18d558;
    r1 = DYMsg(g_data_0x88d380, @selector(addObject:), arg0);

label_0x18d558: ;
    return hook_or_fn_0x18bdb4(arg0);
}

// [0x18d568..0x18d648]
DYVal hook_or_fn_0x18d568(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = (g_data_0x88d3d0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x18d5bc;
    return r2;

label_0x18d5bc: ;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf9, 0, 1);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdf7, 0, 1);
    if (!arg0) goto label_0x18d634;
    r6 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r6) goto label_0x18d634;
    r7 = hook_or_fn_0x18bf20(arg0, 0x88bdf7, 0, 1);
    r8 = hook_or_fn_0x18c180(r7, 0x88bdf7, 0, 1);
    r9 = hook_or_fn_0x02d0ac(r7, 0x88bdf7, 0, 1);
    r10 = hook_or_fn_0x211754(r7, 0x88bdf7, 0, 1);
    r11 = DYMsg(arg0, @selector(view));
    r12 = hook_or_fn_0x18c2bc(r11, 1, 0, 1);
    r13 = hook_or_fn_0x18c3b4(arg0, 0, 0, 1);
    return hook_or_fn_0x18c424(arg0, 0, 0, 1);

label_0x18d634: ;
    return (DYVal)DYVal();
}

// [0x18d648..0x18d690]
DYVal hook_or_fn_0x18d648(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = hook_or_fn_0x18ce4c(arg0, &local_0x0, arg2, arg3);
    return (g_data_0x88d3e0)(arg0, arg1, g_data_0x88d3e0, arg3);
}

// [0x18d690..0x18d75c] // Refs: NSValue
DYVal hook_or_fn_0x18d690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2, v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be02, v30, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x18d6e4;
    return (g_data_0x88d3e8)(arg0, arg1, g_data_0x88d3e8, arg3);

label_0x18d6e4: ;
    r3 = hook_or_fn_0x18cccc(arg0);
    if (!r3) goto label_0x18d73c;
    r4 = DYMsg(objc_getClass("NSValue"), @selector(valueWithUIEdgeInsets:), v2);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdff, r4, 1);
    r6 = hook_or_fn_0x18c374(r3, 0x88bdff, r4, 1);

label_0x18d73c: ;
    r7 = (g_data_0x88d3e8)(arg0, arg1);
    return r3;
}

// [0x18d75c..0x18d828] // Refs: NSValue
DYVal hook_or_fn_0x18d75c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2, v30;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be03, v30, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x18d7b0;
    return (g_data_0x88d3f0)(arg0, arg1, g_data_0x88d3f0, arg3);

label_0x18d7b0: ;
    r3 = hook_or_fn_0x18cccc(arg0);
    if (!r3) goto label_0x18d808;
    r4 = DYMsg(objc_getClass("NSValue"), @selector(valueWithUIEdgeInsets:), v2);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be00, r4, 1);
    r6 = hook_or_fn_0x18c374(r3, 0x88be00, r4, 1);

label_0x18d808: ;
    r7 = (g_data_0x88d3f0)(arg0, arg1);
    return r3;
}

// [0x18d828..0x18d894]
DYVal hook_or_fn_0x18d828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88d3f8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x18cccc(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x18d874;
    r3 = hook_or_fn_0x18bbd4(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x18d87c;
    r4 = hook_or_fn_0x18bd40(r2, arg1, arg2, arg3);
    goto label_0x18d880;

label_0x18d874: ;
    goto label_0x18d880;

label_0x18d87c: ;

label_0x18d880: ;
    r5 = hook_or_fn_0x18ca48(arg0);
    return r2;
}

// [0x18d894..0x18d8d4]
DYVal hook_or_fn_0x18d894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88d408)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x18cccc(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x18bdb4(r2, arg1, arg2, arg3);
    return r2;
}

// [0x18d8d4..0x18d924]
DYVal hook_or_fn_0x18d8d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88d418)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x18d914;
    r3 = DYMsg(g_data_0x88d378, @selector(addObject:), arg0);

label_0x18d914: ;
    return hook_or_fn_0x18c4a0(arg0);
}

// [0x18d924..0x18d950]
DYVal hook_or_fn_0x18d924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88d420)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x18c4a0(arg0, arg1, arg2, arg3);
}

#pragma mark - @implementation TKKSOrbitBubbleNode

@implementation TKKSOrbitBubbleNode

// [0x18d950..0x18db24]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSOrbitBubbleNode")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x18db18;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView = r4;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r2, v3);
    r6 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(layer));
    r8 = DYMsg(r7, @selector(setBorderWidth:), 1.6);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r5, v3);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(layer));
    r12 = DYMsg(r11, @selector(setBorderColor:), r10);
    r13 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(setUserInteractionEnabled:), 0);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowColor:), r15);
    r18 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowOpacity:), r15);
    r20 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowRadius:), r15);
    r22 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(layer));
    r23 = DYMsg(r22, @selector(setShadowOffset:), r15);
    r24 = DYMsg(r1, @selector(addSubview:), ((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView);
    r25 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    ((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_avatarView = r25;
    r26 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_avatarView, @selector(setContentMode:), 2);
    r27 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_avatarView, @selector(setClipsToBounds:), 1);
    r28 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_avatarView, @selector(setUserInteractionEnabled:), 0);
    r29 = DYMsg(((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_haloView, @selector(addSubview:), ((TKKSOrbitBubbleNode *)(id)DYVal(r1))->_avatarView);

label_0x18db18: ;
    return r1;
}

// [0x18db24..0x18dc30]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSOrbitBubbleNode")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self, @selector(bounds));
    r6 = DYMsg(self->_haloView, @selector(setFrame:), CGRectMake((d3 - d8), ((d3 - d8) * 0.5), d2, d3));
    r7 = DYMsg(self->_haloView, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), (d3 - d8));
    r9 = DYMsg(self->_haloView, @selector(bounds));
    r10 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), v2);
    r11 = DYMsg(r10, @selector(CGPath));
    r12 = DYMsg(self->_haloView, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowPath:), r11);
    r14 = DYMsg(self->_haloView, @selector(bounds));
    r15 = DYCallSDK(CGRectInset, r14, @selector(layoutSubviews), r11);
    r16 = DYMsg(self->_avatarView, @selector(setFrame:), CGRectMake((d3 - d8), ((d3 - d8) * 0.5), d2, d3));
    r17 = DYMsg(self->_avatarView, @selector(bounds));
    r18 = DYMsg(self->_avatarView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), (d3 - d8));
    return;
}

// [0x18dc30..0x18dc3c]
- (id)haloView {
    return self->_haloView;
}

// [0x18dc3c..0x18dc68]
- (void)setHaloView:(id)haloView {
    self->_haloView = haloView;
    return;
}

// [0x18dc68..0x18dc74]
- (id)avatarView {
    return self->_avatarView;
}

// [0x18dc74..0x18dca0]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x18dca0..0x18dcac]
- (id)item {
    return self->_item;
}

// [0x18dcac..0x18dcd8]
- (void)setItem:(id)item {
    self->_item = item;
    return;
}


@end
