// ============================================================================
//  DIXActionOrderHalfSheet.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXActionOrderHalfSheet : UIViewController
//  Layout    : Binary Class @ 0x889210 | Instance Size: 152 bytes
//  Members   : 16 ivars, 16 properties, 40 methods, 92 helper/hook funcs
//  Pref Keys : DYInsDuoDockAutoCollapse, DYInsDuoHideControlsMaster, DYInsStyleFeedUI, DYInsXStyleActionGlass, DYInsXStyleActionIconPreset, DYInsXStyleActionOrder, DYInsXStyleAvatarStoryRing, DYInsXStyleCustomActionIcons (+6 more)
//  Class Refs: DAIInsDialogAction, DAITheme, DAIVideoExtractor, DIXCustomIconPickerHost, DIXHalfSwitchSheet, DIXPassthroughWindow, DIXStyleLiveAdjustVC, NSArray (+19 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a8b6c..0x4a8be0] // Refs: UIColor
DYVal hook_or_fn_0x4a8b6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x4aa210..0x4aa268]
DYVal hook_or_fn_0x4aa210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(panelHeight));
    r4 = DYMsg(arg0[0x20], @selector(panelView));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r4;
}

// [0x4aa268..0x4aa26c]
DYVal hook_or_fn_0x4aa268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(dismissViewControllerAnimated:completion:), 0, 0);
}

// [0x4aa26c..0x4aa2c4]
DYVal hook_or_fn_0x4aa26c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(panelHeight));
    r4 = DYMsg(arg0[0x20], @selector(panelHeight));
    r5 = DYMsg(arg0[0x20], @selector(panelView));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r5;
}

// [0x4aa2c4..0x4aa380] // Refs: UIColor
DYVal hook_or_fn_0x4aa2c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(setShadowColor:), r4);
    r7 = DYMsg(arg0[0x20], @selector(layer));
    r8 = DYMsg(r7, @selector(setShadowOpacity:), r4);
    r9 = DYMsg(arg0[0x20], @selector(layer));
    r10 = DYMsg(r9, @selector(setShadowRadius:), r4);
    r11 = DYMsg(arg0[0x20], @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowOffset:), r4);
    return r11;
}

// [0x4aa380..0x4aa430]
DYVal hook_or_fn_0x4aa380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;

label_0x4aa398: ;
    r1 = DYMsg(arg0[0x20], @selector(rowCards));
    r2 = DYMsg(r1, @selector(count));
    if (0 >= r2) goto label_0x4aa428;
    r3 = DYMsg(arg0[0x20], @selector(dragIdx));
    if (0 == r3) goto label_0x4aa420;
    r4 = DYMsg(arg0[0x20], @selector(rowCards));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(frame));
    r7 = DYMsg(arg0[0x20], @selector(rowsTopY));
    r8 = DYMsg(arg0[0x20], @selector(rowStep));
    r9 = DYMsg(r5, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x4aa420: ;
    goto label_0x4aa398;

label_0x4aa428: ;
    return v0;
}

// [0x4aa430..0x4aa480]
DYVal hook_or_fn_0x4aa430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r2 = DYMsg(arg0[0x28], @selector(dragStartCenter));
    r3 = DYMsg(arg0[0x20], @selector(setCenter:), &local_0x0);
    r4 = DYMsg(arg0[0x20], @selector(layer));
    r5 = DYMsg(r4, @selector(setShadowOpacity:), &local_0x0);
    return r4;
}

// [0x4aaa94..0x4aab34]
DYVal hook_or_fn_0x4aaa94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4aab18;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf40, arg2, arg3);
    if (!r2) goto label_0x4aab18;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf41, arg2, arg3);
    if (!r3) goto label_0x4aab18;
    r4 = DYMsg(r3, @selector(CGAffineTransformValue));
    r5 = (g_data_0x890ef0)(arg0, arg1, &local_0x0, arg3);
    goto label_0x4aab2c;

label_0x4aab18: ;
    return (g_data_0x890ef0)(arg0, arg1, &local_0x0);

label_0x4aab2c: ;
    return v0;
}

// [0x4aab34..0x4aad94] // Refs: UIViewController
DYVal hook_or_fn_0x4aab34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x30, local_0x60, local_0x8, local_0xa0;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = (g_data_0x890ef8)(arg0, arg1, v30, arg3);
    if ((g_data_0x88bf3f & 1)) goto label_0x4aad80;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, v30, arg3);
    if (!r2) goto label_0x4aad80;
    r3 = DYMsg(arg0, @selector(frame));
    r4 = DYCallSDK(CGRectGetMinX, r3, arg1, v30, arg3);
    if (d0 > 40) goto label_0x4aad80;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, arg1, v30, arg3);
    if (d0 > 100) goto label_0x4aad80;
    r7 = DYMsg(arg0, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, arg1, v30, arg3);
    if (d0 > 360) goto label_0x4aad80;
    r9 = DYMsg(arg0, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r10) goto label_0x4aad7c;

label_0x4aabe4: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x4aabf4;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x4aabf4: ;
    r12 = DYMsg(v8[0], @selector(isHidden));
    if ((r12 & 1)) goto label_0x4aac7c;
    r13 = DYMsg(v8[0], @selector(bounds));
    if (d3 < d8) goto label_0x4aac7c;
    r14 = hook_or_fn_0x494558(v8[0], @"AWEFeedAnchorContainerView", 0);
    if (r14) goto label_0x4aac58;
    r15 = hook_or_fn_0x494558(v8[0], @"AWEFeedTemplateAnchorViewV2", 0);
    if (r15) goto label_0x4aac58;
    r16 = hook_or_fn_0x494558(v8[0], @"AWEFeedAnchor", 0);
    if (!r16) goto label_0x4aac88;

label_0x4aac58: ;

label_0x4aac5c: ;
    if (!v8[0]) goto label_0x4aac70;
    r17 = DYMsg(v8[0], @selector(transform));
    goto label_0x4aac74;
    r18 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x30);
    if ((r18 & 1)) goto label_0x4aacc4;
    if ((0 + 1) < r10) goto label_0x4aabe8;
    goto label_0x4aacb0;

label_0x4aac88: ;
    r19 = hook_or_fn_0x494558(v8[0], @"AWEMultiAnchor", 0);
    if (r19) goto label_0x4aac5c;
    goto label_0x4aac7c;
    r20 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r20) goto label_0x4aabe4;
    goto label_0x4aad7c;
    r21 = DYMsg(arg0, @selector(nextResponder));
    if (!r21) goto label_0x4aad10;

label_0x4aace4: ;
    r22 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if ((r23 & 1)) goto label_0x4aad10;
    r24 = DYMsg(r21, @selector(nextResponder));
    if (r24) goto label_0x4aace4;

label_0x4aad10: ;
    r25 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, r24, r25);
    if (!(((0 + 1) != r10) ? r24 : 0)) goto label_0x4aad78;
    r27 = DYMsg(r24, @selector(class));
    r28 = DYCallSDK(NSStringFromClass, r27, r25);
    r29 = DYMsg(r28, @selector(containsString:), @"Interaction");
    if (!r29) goto label_0x4aad78;
    *&local_0x30 = /* weak */ r24;
    r30 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"Interaction");
    if (stack_chk_guard != &hook_or_fn_0x4accb0) goto label_0x4aad90;
    return r24;

label_0x4aad90: ;

label_0x4aabe8: ;
label_0x4aac70: ;
label_0x4aac74: ;
label_0x4aac7c: ;
label_0x4aacb0: ;
label_0x4aacc4: ;
label_0x4aad78: ;
label_0x4aad7c: ;
label_0x4aad80: ;
    return (DYVal)DYVal();
}

// [0x4aad94..0x4aaed4] // Refs: UIViewController
DYVal hook_or_fn_0x4aad94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x8;
    DYVal cond, v0, v30;
    r1 = (g_data_0x890f08)(arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x4aaebc;
    if ((g_data_0x88bf3f & 1)) goto label_0x4aaebc;
    r3 = hook_or_fn_0x44d0c8(r2, arg1, v30, arg3);
    if (!(r3 & 1)) goto label_0x4aaeb4;
    r4 = DYMsg(arg0, @selector(superview));
    if (!r4) goto label_0x4aaeb0;
    r5 = DYMsg(r4, @selector(transform));
    r6 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x30, arg1, v30, arg3);
    if (!r6) goto label_0x4aaeb0;
    r7 = DYMsg(arg0, @selector(nextResponder));
    if (!r7) goto label_0x4aae4c;
    r8 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, v30, arg3);
    if ((r9 & 1)) goto label_0x4aae4c;
    r10 = DYMsg(r7, @selector(nextResponder));
    if (r10) goto label_0x4aae24;
    r11 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, v30, arg3);
    if (!((cond != 0) ? DYVal(r10 ) : DYVal(0))) goto label_0x4aaea8;
    r13 = DYMsg(r10, @selector(class));
    r14 = DYCallSDK(NSStringFromClass, r13, r11, v30, arg3);
    r15 = DYMsg(r14, @selector(containsString:), @"Interaction");
    if (!r15) goto label_0x4aaea8;
    *&local_0x30 = /* weak */ r10;
    r16 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"Interaction", arg3);

label_0x4aaeb4: ;
    return v0;

label_0x4aaebc: ;
    return r4;

label_0x4aae24: ;
label_0x4aae4c: ;
label_0x4aaea8: ;
label_0x4aaeb0: ;
    return (DYVal)DYVal();
}

// [0x4aaed4..0x4ab024] // Refs: UIViewController
DYVal hook_or_fn_0x4aaed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x8;
    DYVal v0, v30;
    double d3 = 0.0;
    r1 = (g_data_0x890f10)(arg0, arg1, v30, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x4ab00c;
    if ((g_data_0x88bf3f & 1)) goto label_0x4ab00c;
    r3 = hook_or_fn_0x44d0c8(r2, arg1, v30, arg3);
    if (!(r3 & 1)) goto label_0x4ab004;
    r4 = DYMsg(arg0, @selector(bounds));
    if (d3 > 12) goto label_0x4ab004;
    r5 = DYMsg(arg0, @selector(superview));
    if (!r5) goto label_0x4ab000;
    r6 = DYMsg(r5, @selector(transform));
    r7 = DYCallSDK(CGAffineTransformIsIdentity, &local_0x30, arg1, v30, arg3);
    if (!r7) goto label_0x4ab000;
    r8 = DYMsg(arg0, @selector(nextResponder));
    if (!r8) goto label_0x4aaf9c;
    r9 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, v30, arg3);
    if ((r10 & 1)) goto label_0x4aaf9c;
    r11 = DYMsg(r8, @selector(nextResponder));
    if (r11) goto label_0x4aaf74;
    r12 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12, v30, arg3);
    if (!((d3 != 12) ? DYVal(r11 ) : DYVal(0))) goto label_0x4aaff8;
    r14 = DYMsg(r11, @selector(class));
    r15 = DYCallSDK(NSStringFromClass, r14, r12, v30, arg3);
    r16 = DYMsg(r15, @selector(containsString:), @"Interaction");
    if (!r16) goto label_0x4aaff8;
    *&local_0x30 = /* weak */ r11;
    r17 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, @"Interaction", arg3);

label_0x4ab004: ;
    return v0;

label_0x4ab00c: ;
    return r5;

label_0x4aaf74: ;
label_0x4aaf9c: ;
label_0x4aaff8: ;
label_0x4ab000: ;
    return (DYVal)DYVal();
}

// [0x4ab024..0x4ab060]
DYVal hook_or_fn_0x4ab024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890f20)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab058;
    return hook_or_fn_0x4874c0(arg0, 0, arg2, arg3);

label_0x4ab058: ;
    return v0;
}

// [0x4ab060..0x4ab09c]
DYVal hook_or_fn_0x4ab060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890f28)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab094;
    return hook_or_fn_0x4874c0(arg0, 0, arg2, arg3);

label_0x4ab094: ;
    return v0;
}

// [0x4ab09c..0x4ab100]
DYVal hook_or_fn_0x4ab09c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0, v29;
    r1 = (g_data_0x890f30)(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x4ab0f8;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab0f8;
    r3 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r3) goto label_0x4ab0f8;
    *(v29 - 0x18) = /* weak */ arg0;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

label_0x4ab0f8: ;
    return v0;
}

// [0x4ab100..0x4ab130]
DYVal hook_or_fn_0x4ab100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890f40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab128;
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);

label_0x4ab128: ;
    return v0;
}

// [0x4ab130..0x4ab19c]
DYVal hook_or_fn_0x4ab130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = (g_data_0x890f48)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab174;
    r3 = hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
    r4 = DYCallSDK(dispatch_time, 0, 0x9896800, arg2, arg3);
    r5 = DYCallSDK(dispatch_after, r4, dispatch_main_q, __global_block_0x4acbf8, arg3);

label_0x4ab174: ;
    r6 = hook_or_fn_0x44d0c8();
    if (!r6) goto label_0x4ab190;
    r7 = DYCallSDK(dispatch_time, 0, 0xd1cef00);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, __global_block_0x4acbf4);

label_0x4ab190: ;
    return r1;
}

// [0x4ab19c..0x4ab204]
DYVal hook_or_fn_0x4ab19c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x890f50)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab1dc;
    r3 = DYCallSDK(dispatch_time, 0, 0x9896800, arg2, arg3);
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x4acbf0, arg3);

label_0x4ab1dc: ;
    r5 = hook_or_fn_0x44d0c8();
    if (!r5) goto label_0x4ab1f8;
    r6 = DYCallSDK(dispatch_time, 0, 0xd1cef00);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, __global_block_0x4acbec);

label_0x4ab1f8: ;
    return r1;
}

// [0x4ab204..0x4ab234]
DYVal hook_or_fn_0x4ab204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890f58)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab22c;
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);

label_0x4ab22c: ;
    return v0;
}

// [0x4ab234..0x4ab264]
DYVal hook_or_fn_0x4ab234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890f68)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab25c;
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);

label_0x4ab25c: ;
    return v0;
}

// [0x4ab264..0x4ab2a0]
DYVal hook_or_fn_0x4ab264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890f70)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab298;
    r3 = DYCallSDK(dispatch_time, 0, 0xaba9500, arg2, arg3);
    return DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x4acbe8, arg3);

label_0x4ab298: ;
    return v0;
}

// [0x4ab2a0..0x4ab2d0]
DYVal hook_or_fn_0x4ab2a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890f80)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab2c8;
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);

label_0x4ab2c8: ;
    return v0;
}

// [0x4ab2d0..0x4ab30c]
DYVal hook_or_fn_0x4ab2d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890f88)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4ab304;
    r3 = DYCallSDK(dispatch_time, 0, 0x7270e00, arg2, arg3);
    return DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x4acb88, arg3);

label_0x4ab304: ;
    return v0;
}

// [0x4ab30c..0x4ab378]
DYVal hook_or_fn_0x4ab30c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DKMakeSwitchSettingItem(arg0[0x20], arg0[0x28], 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, &local_0x8, 0, arg3);
    return r1;
}

// [0x4ab378..0x4ab3d0] // Keys: DYInsDuoHideControlsMaster | Refs: NSUserDefaults
DYVal hook_or_fn_0x4ab378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKPrefBool(arg0[0x20], arg1, arg2, arg3);
    if (!r1) goto label_0x4ab3c4;
    r2 = DKPrefBool(@"DYInsDuoHideControlsMaster", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4ab3c4;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(setBool:forKey:), 1, @"DYInsDuoHideControlsMaster");

label_0x4ab3c4: ;
    return hook_or_fn_0x487404();
}

// [0x4ab3d0..0x4ab424] // GlobalBlock struct @ 0x74f620 | Keys: DYInsDuoHideControlsMaster
DYVal __global_block_invoke_0x4ab3d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDuoHideControlsMaster", @"开启隐藏侧边栏控件", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ab424, 0, arg3);
    return r1;
}

// [0x4ab424..0x4ab438] // GlobalBlock struct @ 0x74f640
DYVal __global_block_invoke_0x4ab424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x4ab438..0x4ab604] // GlobalBlock struct @ 0x74f600 | Keys: DYInsXStyleHideActionComment | Refs: NSArray, NSDictionary
DYVal __global_block_invoke_0x4ab438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x30, local_0x40, local_0x50, local_0x60, local_0x70, local_0x80, local_0x90, local_0xa0;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x90, 2);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x70, 2);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x50, 2);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x30, 2);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 4);
    r7 = hook_or_fn_0x4ab604(r1, arg1, (v29 - 0xa0), 4);
    r8 = hook_or_fn_0x4c2740(@"DYInsXStyleHideActionComment", @"X样式底部互动隐藏", r7, &local_0x0);
    if (stack_chk_guard != &hook_or_fn_0x4ab6d0) goto label_0x4ab600;
    return r8;

label_0x4ab600: ;
    return (DYVal)DYVal();
}

// [0x4ab604..0x4ab6d0] // Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4ab604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r1) goto label_0x4ab6ac;

label_0x4ab634: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4ab644;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x4ab644: ;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), v8[0]);
    if ((0 + 1) < r1) goto label_0x4ab638;
    r5 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r5) goto label_0x4ab634;
    if (0 < 1) goto label_0x4ab6ac;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已隐藏 %ld 项");
    goto label_0x4ab6b4;

label_0x4ab6ac: ;
    if (stack_chk_guard != v8) goto label_0x4ab6cc;
    return @"全部显示";

label_0x4ab6cc: ;

label_0x4ab638: ;
label_0x4ab6b4: ;
    return (DYVal)DYVal();
}

// [0x4ab6d0..0x4ab73c]
DYVal hook_or_fn_0x4ab6d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v22;
    r1 = hook_or_fn_0x4ab76c(arg2, @"X样式底部互动隐藏", v22, &local_0x0);
    return arg1;
}

// [0x4ab73c..0x4ab76c]
DYVal hook_or_fn_0x4ab73c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4ab604(arg0[0x28], arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setDetail:), r1);
    return hook_or_fn_0x4b5278(r1, arg1, r1, arg3);
}

// [0x4ab76c..0x4ab844] // Refs: DIXHalfSwitchSheet
DYVal hook_or_fn_0x4ab76c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x4ab7a0;
    goto label_0x4ab7b4;

label_0x4ab7a0: ;
    r1 = hook_or_fn_0x492910();
    if (!r1) goto label_0x4ab82c;

label_0x4ab7b4: ;
    r2 = DYMsg(r1, @selector(presentedViewController));
    if (!r2) goto label_0x4ab808;
    r3 = DYMsg(r1, @selector(presentedViewController));
    r4 = DYMsg(r3, @selector(isBeingDismissed));
    if ((r4 & 1)) goto label_0x4ab808;
    r5 = DYMsg(r1, @selector(presentedViewController));
    goto label_0x4ab7b4;

label_0x4ab808: ;
    r6 = DYMsg(DYMsg(objc_getClass("DIXHalfSwitchSheet"), @selector(alloc)), @selector(initWithTitle:items:onChanged:), arg1, arg2, arg3);
    r7 = DYMsg(r5, @selector(presentViewController:animated:completion:), r6, 0, 0);
    return arg0;

label_0x4ab82c: ;
    return (DYVal)DYVal();
}

// [0x4ab844..0x4ab870] // GlobalBlock struct @ 0x74f5c0 | Keys: DYInsDuoDockAutoCollapse
DYVal __global_block_invoke_0x4ab844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDuoDockAutoCollapse", @"Duo 侧边栏无操作自动收缩", @"滑动标尺自定义无操作自动收缩秒数（0 秒 = 关闭，1 ~ 30 秒自由调节）；收缩为圆形头像气泡后，轻点展开或按住直接上下滑动选页。", 0);
}

// [0x4ab870..0x4ab874] // GlobalBlock struct @ 0x74f5e0
DYVal __global_block_invoke_0x4ab870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
}

// [0x4ab874..0x4ab8cc] // GlobalBlock struct @ 0x74f580 | Keys: DYInsXStyleMusicDiscPos
DYVal __global_block_invoke_0x4ab874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsXStyleMusicDiscPos", @"X视频音频液态位置", @[@"关注按钮右侧", @"关注按钮左侧", @"隐藏旋转音频"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ab8cc, @[@"关注按钮右侧", @"关注按钮左侧", @"隐藏旋转音频"], arg3);
    return r1;
}

// [0x4ab8cc..0x4ab8d0] // GlobalBlock struct @ 0x74f5a0
DYVal __global_block_invoke_0x4ab8cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
}

// [0x4ab8d0..0x4ab8f4] // GlobalBlock struct @ 0x74f540 | Keys: DYInsXStyleLiveAdjust
DYVal __global_block_invoke_0x4ab8d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsXStyleLiveAdjust", @"X样式控件实时调节", @"展开微调", __global_block_0x4ab8f4);
}

// [0x4ab8f4..0x4ab934] // GlobalBlock struct @ 0x74f560
DYVal __global_block_invoke_0x4ab8f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg2;
}

// [0x4ab934..0x4aba2c] // Refs: DAIVideoExtractor, DIXPassthroughWindow, DIXStyleLiveAdjustVC, UIColor
DYVal hook_or_fn_0x4ab934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x4412bc(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4aba2c(arg0[0x20], arg1, arg2, arg3);
    if (!g_data_0x88bd00) goto label_0x4ab96c;
    return r2;
    r3 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r4 = DYMsg(r3, @selector(windowScene));
    if (!r4) goto label_0x4ab9a8;
    r5 = DYMsg(DYMsg(objc_getClass("DIXPassthroughWindow"), @selector(alloc)), @selector(initWithWindowScene:), r4);
    goto label_0x4ab9c4;
    r6 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYMsg(r5, @selector(initWithFrame:), CGRectMake(1.5, d1, d2, d3));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r8, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(r8, @selector(setWindowLevel:), r9);
    r12 = DYMsg(objc_getClass("DIXStyleLiveAdjustVC"), @selector(new));
    r13 = DYMsg(r8, @selector(setRootViewController:), r12);
    g_data_0x88bd00 = r8;
    r14 = DYMsg(r8, @selector(setHidden:), 0);
    return r3;

label_0x4ab96c: ;
label_0x4ab9a8: ;
label_0x4ab9c4: ;
    return (DYVal)DYVal();
}

// [0x4aba2c..0x4abb30]
DYVal hook_or_fn_0x4aba2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x443c6c(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x4abb24;
    r2 = DYMsg(arg0, @selector(navigationController));
    r3 = DYMsg(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)), @selector(parentViewController));
    if (!r3) goto label_0x4abac0;
    r4 = DYMsg(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)), @selector(parentViewController));
    r5 = DYMsg(r4, @selector(presentingViewController));
    if (!r5) goto label_0x4abac0;
    r6 = DYMsg(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)), @selector(parentViewController));

label_0x4abac0: ;
    r7 = DYMsg(r6, @selector(presentingViewController));
    if (!r7) goto label_0x4abae4;
    r8 = DYMsg(r6, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    goto label_0x4abb20;

label_0x4abae4: ;
    r9 = DYMsg(arg0, @selector(navigationController));
    if (!r9) goto label_0x4abb20;
    r10 = DYMsg(arg0, @selector(navigationController));
    r11 = DYMsg(r10, @selector(popToRootViewControllerAnimated:), 1);

label_0x4abb24: ;
    return arg0;

label_0x4abb20: ;
    return (DYVal)DYVal();
}

// [0x4abb30..0x4abb54] // GlobalBlock struct @ 0x74f500 | Keys: DYInsXStyleActionOrder
DYVal __global_block_invoke_0x4abb30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsXStyleActionOrder", @"X底部互动排序", @"拖动排序", __global_block_0x4abb54);
}

// [0x4abb54..0x4abb8c] // GlobalBlock struct @ 0x74f520 | Keys: DYInsXStyleActionOrder
DYVal __global_block_invoke_0x4abb54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4abb8c(arg2, @"X底部互动排序", @"DYInsXStyleActionOrder", @[@"comment", @"like", @"fav", @"share"]);
}

// [0x4abb8c..0x4abccc] // Refs: DIXActionOrderHalfSheet
DYVal hook_or_fn_0x4abb8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v4, v5, v6;
    if (!arg0) goto label_0x4abbdc;
    goto label_0x4abbf0;

label_0x4abbdc: ;
    r1 = hook_or_fn_0x492910();
    if (!r1) goto label_0x4abca8;

label_0x4abbf0: ;

label_0x4abbf8: ;
    r2 = DYMsg(r1, @selector(presentedViewController));
    if (!r2) goto label_0x4abc4c;
    r3 = DYMsg(r1, @selector(presentedViewController));
    r4 = DYMsg(r3, @selector(isBeingDismissed));
    if ((r4 & 1)) goto label_0x4abc4c;
    r5 = DYMsg(r1, @selector(presentedViewController));
    goto label_0x4abbf8;

label_0x4abc4c: ;
    r6 = DYMsg(objc_getClass("DIXActionOrderHalfSheet"), @selector(new));
    r7 = DYMsg(r6, @selector(setSheetTitle:), arg1);
    r8 = DYMsg(r6, @selector(setPrefKey:), arg2);
    r9 = DYMsg(r6, @selector(setDefaultOrder:), arg3);
    r10 = DYMsg(r6, @selector(setTitlesMap:), v4);
    r11 = DYMsg(r6, @selector(setIconsMap:), v5);
    r12 = DYMsg(r6, @selector(setOnChanged:), v6);
    r13 = DYMsg(r5, @selector(presentViewController:animated:completion:), r6, 0, 0);
    return arg0;

label_0x4abca8: ;
    return (DYVal)DYVal();
}

// [0x4abccc..0x4abce0] // GlobalBlock struct @ 0x74f910
DYVal __global_block_invoke_0x4abccc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x45686c(r1, arg1, arg2, arg3);
}

// [0x4abce0..0x4abd34] // GlobalBlock struct @ 0x74f4c0 | Keys: DYInsXStyleCustomActionIcons
DYVal __global_block_invoke_0x4abce0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4abd34(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(@"DYInsXStyleCustomActionIcons", @"自定义底部互动图标", r1, __global_block_0x4abe14);
    return r2;
}

// [0x4abd34..0x4abe14] // Refs: NSString
DYVal hook_or_fn_0x4abd34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@[@"comment", @"评论图标"], @[@"like", @"点赞图标（未赞）"], @[@"like_active", @"点赞图标（已赞）"], @[@"fav", @"收藏图标（未藏）"], @[@"fav_active", @"收藏图标（已藏）"], @[@"share", @"分享图标"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r1) goto label_0x4abde8;

label_0x4abd78: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4abd88;
    r2 = DYCallSDK(objc_enumerationMutation, @[@[@"comment", @"评论图标"], @[@"like", @"点赞图标（未赞）"], @[@"like_active", @"点赞图标（已赞）"], @[@"fav", @"收藏图标（未藏）"], @[@"fav_active", @"收藏图标（已藏）"], @[@"share", @"分享图标"]]);
    r3 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r4 = hook_or_fn_0x4a1618(r3, 0);
    if ((0 + 1) < r1) goto label_0x4abd7c;
    r5 = DYMsg(@[@[@"comment", @"评论图标"], @[@"like", @"点赞图标（未赞）"], @[@"like_active", @"点赞图标（已赞）"], @[@"fav", @"收藏图标（未藏）"], @[@"fav_active", @"收藏图标（已藏）"], @[@"share", @"分享图标"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r5) goto label_0x4abd78;
    if (0 < 1) goto label_0x4abde8;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已自定义 %ld 项");
    goto label_0x4abdf0;

label_0x4abde8: ;
    if (stack_chk_guard != v8) goto label_0x4abe10;
    return @"默认";

label_0x4abe10: ;

label_0x4abd7c: ;
label_0x4abd88: ;
label_0x4abdf0: ;
    return (DYVal)DYVal();
}

// [0x4abe14..0x4ac0d8] // GlobalBlock struct @ 0x74f4e0 | Refs: DAIInsDialogAction, DAITheme, NSMutableArray, NSString
DYVal __global_block_invoke_0x4abe14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x40, local_0x70, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v8;
    if (!arg2) goto label_0x4abe7c;
    goto label_0x4abe90;

label_0x4abe7c: ;
    r1 = hook_or_fn_0x492910();
    if (!r1) goto label_0x4ac0a8;

label_0x4abe90: ;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(@[@[@"comment", @"评论图标"], @[@"like", @"点赞图标（未赞）"], @[@"like_active", @"点赞图标（已赞）"], @[@"fav", @"收藏图标（未藏）"], @[@"fav_active", @"收藏图标（已藏）"], @[@"share", @"分享图标"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0xf8, 16);
    if (!r3) goto label_0x4ac064;

label_0x4abed4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4abee8;
    r4 = DYCallSDK(objc_enumerationMutation, @[@[@"comment", @"评论图标"], @[@"like", @"点赞图标（未赞）"], @[@"like_active", @"点赞图标（已赞）"], @[@"fav", @"收藏图标（未藏）"], @[@"fav_active", @"收藏图标（已藏）"], @[@"share", @"分享图标"]]);

label_0x4abee8: ;
    r5 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r7 = hook_or_fn_0x4a1618(r5, 1);
    if (!(r7 & 1)) goto label_0x4abf48;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（已自定义）");
    goto label_0x4abf50;

label_0x4abf50: ;
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r6, 1, &local_0x70);
    r10 = DYMsg(r2, @selector(addObject:), r9);
    if ((0 + 1) < r3) goto label_0x4abed8;
    r11 = DYMsg(@[@[@"comment", @"评论图标"], @[@"like", @"点赞图标（未赞）"], @[@"like_active", @"点赞图标（已赞）"], @[@"fav", @"收藏图标（未藏）"], @[@"fav_active", @"收藏图标（已藏）"], @[@"share", @"分享图标"]], @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0xf8, 16);
    if (r11) goto label_0x4abed4;
    if (!(0 & 1)) goto label_0x4ac064;
    r12 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复全部默认图标", 2, &local_0x40);
    r13 = DYMsg(r2, @selector(addObject:), r12);

label_0x4ac064: ;
    r14 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r15 = DYMsg(r2, @selector(addObject:), r14);
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r1, @"photo.on.rectangle", @"自定义底部互动图标", 0, r2);

label_0x4ac0a8: ;
    if (stack_chk_guard != v8) goto label_0x4ac0d4;
    return (0 + 1);

label_0x4ac0d4: ;

label_0x4abed8: ;
label_0x4abf48: ;
    return (DYVal)DYVal();
}

// [0x4ac0d8..0x4ac108]
DYVal hook_or_fn_0x4ac0d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4abd34(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setDetail:), r1);
    return hook_or_fn_0x4b5278(r1, arg1, r1, arg3);
}

// [0x4ac108..0x4ac118]
DYVal hook_or_fn_0x4ac108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4ac210(v8, arg1, arg2, arg3);
}

// [0x4ac118..0x4ac1ac]
DYVal hook_or_fn_0x4ac118(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4ac188;

label_0x4ac144: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4ac154;
    r2 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r3 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r4 = hook_or_fn_0x4ac1ac(r3, 0);
    if ((0 + 1) < r1) goto label_0x4ac148;
    r5 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x4ac144;
    if (!arg0[0x28]) goto label_0x4ac198;
    return (arg0[0x28][0x10])(arg0[0x28], &local_0x0, &local_0x48);
    if (stack_chk_guard != arg0[0x28][0x10]) goto label_0x4ac1a8;
    return arg0[0x28];

label_0x4ac1a8: ;

label_0x4ac148: ;
label_0x4ac154: ;
label_0x4ac188: ;
label_0x4ac198: ;
    return (DYVal)DYVal();
}

// [0x4ac1ac..0x4ac210] // Refs: NSFileManager
DYVal hook_or_fn_0x4ac1ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x4ac204;
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = hook_or_fn_0x487314(arg0, arg1, arg2, arg3);
    r4 = DYMsg(r2, @selector(removeItemAtPath:error:), r3, 0);
    r5 = DYMsg(g_data_0x88bcf0, @selector(removeAllObjects));
    g_data_0x88b400 = (g_data_0x88b400 + 1);
    r6 = hook_or_fn_0x487404(r5, arg1, r3, 0);

label_0x4ac204: ;
    return arg0;
}

// [0x4ac210..0x4ac3d0] // Refs: DAIInsDialogAction, DAITheme, NSMutableArray
DYVal hook_or_fn_0x4ac210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30, local_0x68;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"从相册选择", 0, &local_0x68);
    r3 = DYMsg(r1, @selector(addObject:), r2);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"从文件选择", 1, &local_0x30);
    r5 = DYMsg(r1, @selector(addObject:), r4);
    r6 = hook_or_fn_0x4a1618(arg1, arg1, r4, 1);
    if (!r6) goto label_0x4ac368;
    r7 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复默认图标", 2, &local_0x0);
    r8 = DYMsg(r1, @selector(addObject:), r7);

label_0x4ac368: ;
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r10 = DYMsg(r1, @selector(addObject:), r9);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg0, @"photo.on.rectangle", arg2, 0, r1);
    return arg0;
}

// [0x4ac3d0..0x4ac448] // Refs: DIXCustomIconPickerHost
DYVal hook_or_fn_0x4ac3d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v21, v22;
    r1 = DYMsg(objc_getClass("DIXCustomIconPickerHost"), @selector(shared));
    r2 = DYMsg(r1, @selector(pickFromPhotosForSlot:presenter:done:), v21, v22, &local_0x8);
    return arg0[0x30];
}

// [0x4ac448..0x4ac4c0] // Refs: DIXCustomIconPickerHost
DYVal hook_or_fn_0x4ac448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v21, v22;
    r1 = DYMsg(objc_getClass("DIXCustomIconPickerHost"), @selector(shared));
    r2 = DYMsg(r1, @selector(pickFromFilesForSlot:presenter:done:), v21, v22, &local_0x8);
    return arg0[0x30];
}

// [0x4ac4c0..0x4ac4f0]
DYVal hook_or_fn_0x4ac4c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4ac1ac(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x4ac4e8;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x4ac4e8: ;
    return v0;
}

// [0x4ac4f0..0x4ac504]
DYVal hook_or_fn_0x4ac4f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg1) goto label_0x4ac500;
    if (!arg0[0x20]) goto label_0x4ac500;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x4ac500: ;
    return v0;
}

// [0x4ac504..0x4ac518]
DYVal hook_or_fn_0x4ac504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg1) goto label_0x4ac514;
    if (!arg0[0x20]) goto label_0x4ac514;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x4ac514: ;
    return v0;
}

// [0x4ac518..0x4ac570] // GlobalBlock struct @ 0x74f480 | Keys: DYInsXStyleActionIconPreset
DYVal __global_block_invoke_0x4ac518(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsXStyleActionIconPreset", @"X底部互动图标", @[@"X 极简线框", @"Ins 经典样式", @"圆润填充风"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ac570, @[@"X 极简线框", @"Ins 经典样式", @"圆润填充风"], arg3);
    return r1;
}

// [0x4ac570..0x4ac574] // GlobalBlock struct @ 0x74f4a0
DYVal __global_block_invoke_0x4ac570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
}

// [0x4ac574..0x4ac5cc] // GlobalBlock struct @ 0x74f440 | Keys: DYInsXStyleActionGlass
DYVal __global_block_invoke_0x4ac574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsXStyleActionGlass", @"X底部互动液态", @[@"关闭", @"清透液态玻璃", @"标准液态玻璃"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ac5cc, @[@"关闭", @"清透液态玻璃", @"标准液态玻璃"], arg3);
    return r1;
}

// [0x4ac5cc..0x4ac5d0] // GlobalBlock struct @ 0x74f460
DYVal __global_block_invoke_0x4ac5cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
}

// [0x4ac5d0..0x4ac778] // GlobalBlock struct @ 0x74f3f0 | Keys: DYInsXStyleHideHandle | Refs: NSArray, NSDictionary
DYVal __global_block_invoke_0x4ac5d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x48, local_0x58, local_0x68, local_0x78, local_0x8, local_0x88;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x70), 3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x78, 2);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x58, 2);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x38, 2);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    r6 = hook_or_fn_0x4ab604(r1, arg1, (v29 - 0x88), 3);
    r7 = hook_or_fn_0x4c2740(@"DYInsXStyleHideHandle", @"X作者信息隐藏", r6, &local_0x8);
    if (stack_chk_guard != &hook_or_fn_0x4ac778) goto label_0x4ac774;
    return r7;

label_0x4ac774: ;
    return (DYVal)DYVal();
}

// [0x4ac778..0x4ac7e4]
DYVal hook_or_fn_0x4ac778(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v22;
    r1 = hook_or_fn_0x4ab76c(arg2, @"X作者信息隐藏", v22, &local_0x0);
    return arg1;
}

// [0x4ac7e4..0x4ac814]
DYVal hook_or_fn_0x4ac7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4ab604(arg0[0x28], arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setDetail:), r1);
    return hook_or_fn_0x4b5278(r1, arg1, r1, arg3);
}

// [0x4ac814..0x4ac854] // GlobalBlock struct @ 0x74f3b0 | Keys: DYInsXStyleCustomVerifiedIcon
DYVal __global_block_invoke_0x4ac814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4a1618(@"verified", arg1, arg2, arg3);
    return hook_or_fn_0x4c2740(@"DYInsXStyleCustomVerifiedIcon", @"自定义认证图标", ((r1 != 0) ? DYVal(@"已自定义" ) : DYVal(@"默认")), __global_block_0x4ac854);
}

// [0x4ac854..0x4ac8f0] // GlobalBlock struct @ 0x74f3d0
DYVal __global_block_invoke_0x4ac854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    if (!arg2) goto label_0x4ac8a4;
    goto label_0x4ac8b8;

label_0x4ac8a4: ;
    r1 = hook_or_fn_0x492910();
    if (!r1) goto label_0x4ac8d4;

label_0x4ac8b8: ;
    r2 = hook_or_fn_0x4ac210(r1, @"verified", @"自定义认证图标", &local_0x8);
    return arg1;

label_0x4ac8d4: ;
    return (DYVal)DYVal();
}

// [0x4ac8f0..0x4ac928]
DYVal hook_or_fn_0x4ac8f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4a1618(@"verified", arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setDetail:), ((r1 != 0) ? DYVal(@"已自定义" ) : DYVal(@"默认")));
    return hook_or_fn_0x4b5278(r2, arg1, ((r1 != 0) ? DYVal(@"已自定义" ) : DYVal(@"默认")), arg3);
}

// [0x4ac928..0x4ac97c] // GlobalBlock struct @ 0x74f370 | Keys: DYInsXStyleAvatarStoryRing
DYVal __global_block_invoke_0x4ac928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsXStyleAvatarStoryRing", @"显示X使用Ins头像光圈", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ac97c, 0, arg3);
    return r1;
}

// [0x4ac97c..0x4ac980] // GlobalBlock struct @ 0x74f390
DYVal __global_block_invoke_0x4ac97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
}

// [0x4ac980..0x4ac9d4] // GlobalBlock struct @ 0x74f330 | Keys: DYInsXStyleEnabled
DYVal __global_block_invoke_0x4ac980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsXStyleEnabled", @"启用 X 样式播放界面", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ac9d4, 0, arg3);
    return r1;
}

// [0x4ac9d4..0x4aca90] // GlobalBlock struct @ 0x74f350 | Keys: DYInsStyleFeedUI, DYInsXStyleEnabled | Refs: NSUserDefaults
DYVal __global_block_invoke_0x4ac9d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsXStyleEnabled");
    if (!r2) goto label_0x4aca70;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsStyleFeedUI");
    if (!r3) goto label_0x4aca70;
    r4 = hook_or_fn_0x4c3bac(@"X 样式播放界面", @"Ins 播放页交互与布局", &local_0x28, &local_0x0);
    goto label_0x4aca84;

label_0x4aca70: ;
    r5 = hook_or_fn_0x487404();
    r6 = hook_or_fn_0x45686c(r5);
    r7 = hook_or_fn_0x4b5278(r6);
    r8 = hook_or_fn_0x37222c(@"X 样式播放界面", NSConcreteStackBlock);
    return r1;

label_0x4aca84: ;
    return (DYVal)DYVal();
}

// [0x4aca90..0x4acacc] // Keys: DYInsStyleFeedUI
DYVal hook_or_fn_0x4aca90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsStyleFeedUI");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = hook_or_fn_0x487404(r2, arg1, 0, @"DYInsStyleFeedUI");
    r4 = hook_or_fn_0x45686c(r3, arg1, 0, @"DYInsStyleFeedUI");
    r5 = hook_or_fn_0x4b5278(r4, arg1, 0, @"DYInsStyleFeedUI");
    return hook_or_fn_0x37222c(@"X 样式播放界面", 1, 0, @"DYInsStyleFeedUI");
}

// [0x4acacc..0x4acaf8] // Keys: DYInsXStyleEnabled
DYVal hook_or_fn_0x4acacc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsXStyleEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = hook_or_fn_0x487404(r2, arg1, 0, @"DYInsXStyleEnabled");
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsXStyleEnabled");
}

// [0x4acaf8..0x4acb20] // GlobalBlock struct @ 0x74f310
DYVal __global_block_invoke_0x4acaf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4acb10;
    r2 = hook_or_fn_0x45a55c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4acb18;

label_0x4acb10: ;
    return hook_or_fn_0x487404();

label_0x4acb18: ;
    return v0;
}

// [0x4acb20..0x4acb40] // GlobalBlock struct @ 0x74f2f0
DYVal __global_block_invoke_0x4acb20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x45a55c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4acb38;
    return hook_or_fn_0x4886a4(r1, arg1, arg2, arg3);

label_0x4acb38: ;
    return v0;
}

// [0x4acb40..0x4acb64] // GlobalBlock struct @ 0x74f2d0
DYVal __global_block_invoke_0x4acb40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x88bf3e != 1) goto label_0x4acb5c;
    r1 = DYMsg(g_data_0x890ed0, @selector(stopDeviceMotionUpdates));
    g_data_0x88bf3e = 0;

label_0x4acb5c: ;
    return v0;
}

// [0x4acb64..0x4acb88] // GlobalBlock struct @ 0x74f2b0
DYVal __global_block_invoke_0x4acb64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x88bf3e != 1) goto label_0x4acb80;
    r1 = DYMsg(g_data_0x890ed0, @selector(stopDeviceMotionUpdates));
    g_data_0x88bf3e = 0;

label_0x4acb80: ;
    return v0;
}

// [0x4acb88..0x4acb8c] // GlobalBlock struct @ 0x74f8f0
DYVal __global_block_invoke_0x4acb88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x4acb8c..0x4acbdc]
DYVal hook_or_fn_0x4acb8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x4acbac;
    (*DYVal(0x890ec8)) = /* weak */ arg0;

label_0x4acbac: ;
    if ((g_data_0x88bf3b & 1)) goto label_0x4acbd0;
    g_data_0x88bf3b = 1;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4acbdc);

label_0x4acbd0: ;
    return arg0;
}

// [0x4acbdc..0x4acbe8] // GlobalBlock struct @ 0x74f200
DYVal __global_block_invoke_0x4acbdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88bf3b = 0;
    return hook_or_fn_0x4886a4(arg0, arg1, arg2, arg3);
}

// [0x4acbe8..0x4acbec] // GlobalBlock struct @ 0x74f8d0
DYVal __global_block_invoke_0x4acbe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x4acbec..0x4acbf0] // GlobalBlock struct @ 0x74f8b0
DYVal __global_block_invoke_0x4acbec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
}

// [0x4acbf0..0x4acbf4] // GlobalBlock struct @ 0x74f890
DYVal __global_block_invoke_0x4acbf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x4acbf4..0x4acbf8] // GlobalBlock struct @ 0x74f870
DYVal __global_block_invoke_0x4acbf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x487404(arg0, arg1, arg2, arg3);
}

// [0x4acbf8..0x4acbfc] // GlobalBlock struct @ 0x74f850
DYVal __global_block_invoke_0x4acbf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
}

// [0x4acbfc..0x4acc38]
DYVal hook_or_fn_0x4acbfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x4acc2c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isViewLoaded));
    if (!r1) goto label_0x4acc2c;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4acc2c;
    r3 = hook_or_fn_0x4874c0(*(arg0 + 0x20), 1, arg2, arg3);

label_0x4acc2c: ;
    return *(arg0 + 0x20);
}

// [0x4acc38..0x4acc74]
DYVal hook_or_fn_0x4acc38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x4acc68;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isViewLoaded));
    if (!r1) goto label_0x4acc68;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4acc68;
    r3 = hook_or_fn_0x4874c0(*(arg0 + 0x20), 0, arg2, arg3);

label_0x4acc68: ;
    return *(arg0 + 0x20);
}

// [0x4acc74..0x4accb0]
DYVal hook_or_fn_0x4acc74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x4acca4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isViewLoaded));
    if (!r1) goto label_0x4acca4;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4acca4;
    r3 = hook_or_fn_0x4874c0(*(arg0 + 0x20), 0, arg2, arg3);

label_0x4acca4: ;
    return *(arg0 + 0x20);
}

// [0x4accb0..0x4accec]
DYVal hook_or_fn_0x4accb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x4acce0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isViewLoaded));
    if (!r1) goto label_0x4acce0;
    r2 = hook_or_fn_0x44d0c8(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4acce0;
    r3 = hook_or_fn_0x4874c0(*(arg0 + 0x20), 0, arg2, arg3);

label_0x4acce0: ;
    return *(arg0 + 0x20);
}

// [0x4accec..0x4acd28]
DYVal hook_or_fn_0x4accec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x4acd14;
    r2 = hook_or_fn_0x4a1618(arg0, arg1, arg2, arg3);
    goto label_0x4acd18;

label_0x4acd14: ;
    return 0;

label_0x4acd18: ;
    return (DYVal)DYVal();
}

// [0x4acd28..0x4acdc0] // Refs: DIXCustomIconPickerHost
DYVal hook_or_fn_0x4acd28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4acd58;
    goto label_0x4acd6c;

label_0x4acd58: ;
    r1 = hook_or_fn_0x492910();
    if (!r1) goto label_0x4acd9c;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x4acd9c;
    r3 = DYMsg(objc_getClass("DIXCustomIconPickerHost"), @selector(shared));
    r4 = DYMsg(r3, @selector(pickFromPhotosForSlot:presenter:done:), arg1, r1, arg2);
    goto label_0x4acda8;

label_0x4acd9c: ;
    if (!arg2) goto label_0x4acda8;
    return (arg2[0x10])(arg2, 0);
    return arg0;

label_0x4acd6c: ;
label_0x4acda8: ;
    return (DYVal)DYVal();
}

// [0x4acdc0..0x4acdec]
DYVal hook_or_fn_0x4acdc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x4acde0;
    r2 = hook_or_fn_0x4ac1ac(arg0, arg1, arg2, arg3);

label_0x4acde0: ;
    return arg0;
}

// [0x4acdec..0x4ad024] // Refs: UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x4acdec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v10, v3, v8, v9;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x4ace34;
    if (!(arg1 & 1)) goto label_0x4ace3c;
    r2 = DYMsg(arg0, @selector(stringByAppendingString:), @"_active");
    goto label_0x4ace44;

label_0x4ace34: ;
    goto label_0x4acff8;

label_0x4ace44: ;
    r3 = hook_or_fn_0x492c94(arg0);
    if (!0) goto label_0x4ace74;
    if (r3) goto label_0x4ace74;
    r4 = hook_or_fn_0x492c94(arg0);

label_0x4ace74: ;
    if (!r4) goto label_0x4ace84;
    goto label_0x4acff0;

label_0x4ace84: ;
    r5 = hook_or_fn_0x4a1798();
    r6 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    if (r5 != 1) goto label_0x4acf24;
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"like");
    if (!(r7 & 1)) goto label_0x4acecc;
    goto label_0x4aceec;
    r8 = DYMsg(arg0, @selector(isEqualToString:), @"fav");
    if (!(r8 & 1)) goto label_0x4acedc;
    goto label_0x4aceec;
    r9 = DYMsg(arg0, @selector(isEqualToString:), @"share");
    r10 = hook_or_fn_0x41b9b8(((r9 != 0) ? 3 : (0 + 1)), r4, @"share");
    if (!r10) goto label_0x4acf24;
    r11 = DYMsg(r10, @selector(imageWithRenderingMode:), 1);
    goto label_0x4acfe8;
    r12 = DYMsg(arg0, @selector(isEqualToString:), @"comment");
    if (!r12) goto label_0x4acf40;

label_0x4acf34: ;
    goto label_0x4acfa8;

label_0x4acf40: ;
    r13 = DYMsg(arg0, @selector(isEqualToString:), @"like");
    if (!r13) goto label_0x4acf6c;
    goto label_0x4acf9c;
    r14 = DYMsg(arg0, @selector(isEqualToString:), @"fav");
    if (!r14) goto label_0x4ad008;

label_0x4acf9c: ;
    r15 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r11 == 0) ? v8 : ((r5 == 2) ? DYVal(v9 ) : DYVal(v10))), r6);
    if (!r15) goto label_0x4acfe0;
    r16 = DYMsg(r15, @selector(imageWithRenderingMode:), 2);
    goto label_0x4acfe4;

label_0x4acfe0: ;
    return 0;
    r17 = DYMsg(arg0, @selector(isEqualToString:), @"share");
    if (!r17) goto label_0x4ad018;
    goto label_0x4acf34;

label_0x4ad018: ;
    goto label_0x4acfac;

label_0x4ace3c: ;
label_0x4acecc: ;
label_0x4acedc: ;
label_0x4aceec: ;
label_0x4acf24: ;
label_0x4acf6c: ;
label_0x4acfa8: ;
label_0x4acfac: ;
label_0x4acfe4: ;
label_0x4acfe8: ;
label_0x4acff0: ;
label_0x4acff8: ;
label_0x4ad008: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIXActionOrderHalfSheet

@implementation DIXActionOrderHalfSheet

// [0x4a8be0..0x4a8c38]
- (id)init {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXActionOrderHalfSheet")), @selector(initWithNibName:bundle:), 0, 0);
    if (!r1) goto label_0x4a8c2c;
    r2 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r3 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    ((DIXActionOrderHalfSheet *)(id)DYVal(r1))->_dragIdx = -1;

label_0x4a8c2c: ;
    return r1;
}

// [0x4a8c38..0x4a93ec] // Keys: DYInsXStyleActionOrder
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117;
    DYVal v3, v4;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXActionOrderHalfSheet")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(defaultOrder));
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x4a8ccc;
    r7 = DYMsg(self, @selector(defaultOrder));
    goto label_0x4a8cd4;

label_0x4a8ccc: ;
    r8 = DYMsg(self, @selector(prefKey));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x4a8d08;
    r10 = DYMsg(self, @selector(prefKey));
    goto label_0x4a8d10;

label_0x4a8d08: ;
    r11 = DYMsg(self, @selector(setDefaultOrder:), @[@"comment", @"like", @"fav", @"share"]);
    r12 = DYMsg(self, @selector(setPrefKey:), @"DYInsXStyleActionOrder");
    r13 = hook_or_fn_0x493138(@"DYInsXStyleActionOrder", @[@"comment", @"like", @"fav", @"share"], @"DYInsXStyleActionOrder");
    r14 = DYMsg(r13, @selector(mutableCopy));
    r15 = DYMsg(self, @selector(setOrder:), r14);
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYMsg(self, @selector(setRowCards:), r16);
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_dimView = r20;
    r21 = DYMsg(self->_dimView, @selector(setAutoresizingMask:), 18);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r23 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r22);
    r24 = DYMsg(self->_dimView, @selector(setAlpha:), 0.0);
    r25 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(dismissSheet));
    r26 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r25);
    r27 = DYMsg(self, @selector(view));
    r28 = DYMsg(r27, @selector(addSubview:), self->_dimView);
    r29 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_panelView = r29;
    r30 = hook_or_fn_0x4a8a34(16777215, 0x161618, self->_dimView, @selector(dismissSheet));
    r31 = DYMsg(self->_panelView, @selector(setBackgroundColor:), r30);
    r32 = DYMsg(self->_panelView, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 26);
    r34 = DYMsg(self->_panelView, @selector(layer));
    r35 = DYMsg(r34, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r36 = DYMsg(self->_panelView, @selector(layer));
    r37 = DYMsg(r36, @selector(setMaskedCorners:), 3);
    r38 = DYMsg(self->_panelView, @selector(layer));
    r39 = DYMsg(r38, @selector(setBorderWidth:), 0.5);
    r40 = hook_or_fn_0x4a8a34(0, 16777215, 3, @selector(dismissSheet));
    r41 = DYMsg(r40, @selector(CGColor));
    r42 = DYMsg(self->_panelView, @selector(layer));
    r43 = DYMsg(r42, @selector(setBorderColor:), r41);
    r44 = DYMsg(self, @selector(view));
    r45 = DYMsg(r44, @selector(addSubview:), self->_panelView);
    r46 = DYMsg(self, @selector(view));
    r47 = DYMsg(r46, @selector(bounds));
    r48 = DYCallSDK(CGRectGetWidth, r47, 16777215, self->_panelView, @selector(dismissSheet));
    r49 = hook_or_fn_0x4a8a78(r46, 16777215, self->_panelView, @selector(dismissSheet));
    r50 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -36) * 0.5), 10, 36, 4));
    r51 = hook_or_fn_0x4a8a34(0x8e8e93, 0x8e8e93, self->_panelView, @selector(dismissSheet));
    r52 = DYMsg(r50, @selector(setBackgroundColor:), r51);
    r53 = DYMsg(r50, @selector(layer));
    r54 = DYMsg(r53, @selector(setCornerRadius:), 2);
    r55 = DYMsg(self->_panelView, @selector(addSubview:), r50);
    r56 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(24, 24, 36, 24));
    r57 = DYMsg(self, @selector(sheetTitle));
    r58 = DYMsg(r57, @selector(length));
    if (!r58) goto label_0x4a9008;
    r59 = DYMsg(self, @selector(sheetTitle));
    goto label_0x4a9010;

label_0x4a9008: ;
    r60 = DYMsg(r56, @selector(setText:), @"X底部互动排序");
    if (!r58) goto label_0x4a9020;
    r61 = DYMsg(r56, @selector(setTextAlignment:), 1);
    r62 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r63 = DYMsg(r56, @selector(setFont:), r62);
    r64 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, r62);
    r65 = DYMsg(r56, @selector(setTextColor:), r64);
    r66 = DYMsg(self->_panelView, @selector(addSubview:), r56);
    r67 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(24, 50, d2, 18));
    r68 = DYMsg(r67, @selector(setText:), @"长按任意项上下拖动即可实时排序");
    r69 = DYMsg(r67, @selector(setTextAlignment:), 1);
    r70 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r71 = DYMsg(r67, @selector(setFont:), r70);
    r72 = hook_or_fn_0x4a8a34(0x6e6e73, 0x9a9aa0, r70);
    r73 = DYMsg(r67, @selector(setTextColor:), r72);
    r74 = DYMsg(self->_panelView, @selector(addSubview:), r67);
    r75 = DYMsg(self, @selector(setRowsTopY:), r67);
    r76 = DYMsg(self, @selector(setRowStep:), r67);
    r77 = DYMsg(self, @selector(rebuildRowCardsWidth:pad:rowH:), r67, v3, v4);
    r78 = DYMsg(self, @selector(rowsTopY));
    r79 = DYMsg(self, @selector(rowStep));
    r80 = DYMsg(self, @selector(order));
    r81 = DYMsg(r80, @selector(count));
    r82 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r83 = DYMsg(r82, @selector(setFrame:), CGRectMake(16, 0.5, 52, 18));
    r84 = hook_or_fn_0x4a8a34(0xf3f4f6, 0x222226, 1);
    r85 = DYMsg(r82, @selector(setBackgroundColor:), r84);
    r86 = DYMsg(r82, @selector(layer));
    r87 = DYMsg(r86, @selector(setCornerRadius:), 14);
    r88 = DYMsg(r82, @selector(layer));
    r89 = DYMsg(r88, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r90 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(kCACornerCurveContinuous), v3);
    r91 = DYMsg(r82, @selector(titleLabel));
    r92 = DYMsg(r91, @selector(setFont:), r90);
    r93 = DYMsg(r82, @selector(setTitle:forState:), @"恢复默认", 0);
    r94 = hook_or_fn_0x4a8a34(0x6e6e73, 0xaeaeb2, @"恢复默认", 0);
    r95 = DYMsg(r82, @selector(setTitleColor:forState:), r94, 0);
    r96 = DYMsg(r82, @selector(addTarget:action:forControlEvents:), self, @selector(resetOrder), 64);
    r97 = DYMsg(self->_panelView, @selector(addSubview:), r82);
    r98 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r99 = DYMsg(r98, @selector(setFrame:), CGRectMake(((d14 + 16) + 10), ((d8 + -32) - d14), (((d8 + -32) - d14) + -10), 18));
    r100 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7, 1, @selector(resetOrder));
    r101 = DYMsg(r98, @selector(setBackgroundColor:), r100);
    r102 = DYMsg(r98, @selector(layer));
    r103 = DYMsg(r102, @selector(setCornerRadius:), 14);
    r104 = DYMsg(r98, @selector(layer));
    r105 = DYMsg(r104, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r106 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(kCACornerCurveContinuous), @selector(resetOrder));
    r107 = DYMsg(r98, @selector(titleLabel));
    r108 = DYMsg(r107, @selector(setFont:), r106);
    r109 = DYMsg(r98, @selector(setTitle:forState:), @"完成", 0);
    r110 = hook_or_fn_0x4a8a34(16777215, 0x111111, @"完成", 0);
    r111 = DYMsg(r98, @selector(setTitleColor:forState:), r110, 0);
    r112 = DYMsg(r98, @selector(addTarget:action:forControlEvents:), self, @selector(dismissSheet), 64);
    r113 = DYMsg(self->_panelView, @selector(addSubview:), r98);
    self->_panelHeight = ((18 + ((-32 + 8) + 46)) + 6);
    r114 = DYMsg(self, @selector(view));
    r115 = DYMsg(r114, @selector(bounds));
    r116 = DYCallSDK(CGRectGetHeight, r115, 0x111111, r98, @selector(dismissSheet));
    r117 = DYMsg(self->_panelView, @selector(setFrame:), CGRectMake(0.0, 6, (((d8 + -32) - d14) + -10), self->_panelHeight));
    return;

label_0x4a8cd4: ;
label_0x4a8d10: ;
label_0x4a9010: ;
label_0x4a9020: ;
    return;
}

// [0x4a93ec..0x4a98a0]
- (void)rebuildRowCardsWidth:(double)rebuildRowCardsWidth pad:(double)pad rowH:(double)rowH {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x60, local_0xa0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(rowCards));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r2) goto label_0x4a9464;

label_0x4a9434: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4a9444;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4a9444: ;
    r4 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r2) goto label_0x4a9438;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r5) goto label_0x4a9434;
    r6 = DYMsg(self, @selector(rowCards));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    r8 = DYMsg(self, @selector(titlesMap));
    r9 = DYMsg(r8, @selector(count));
    if (!r9) goto label_0x4a94b0;
    r10 = DYMsg(self, @selector(titlesMap));
    goto label_0x4a94bc;

label_0x4a94b0: ;
    r11 = DYMsg(self, @selector(iconsMap));
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x4a94f0;
    r13 = DYMsg(self, @selector(iconsMap));
    goto label_0x4a94fc;

label_0x4a94f0: ;
    r14 = hook_or_fn_0x4a8a34(0xf3f4f6, 0x222226);
    r15 = hook_or_fn_0x4a8a34(0x111111, 0xf5f5f7);
    r16 = hook_or_fn_0x4a8a34(0x9a9aa0, 0x8e8e93);

label_0x4a95ac: ;
    r17 = DYMsg(self, @selector(order));
    r18 = DYMsg(r17, @selector(count));
    if (0 >= r18) goto label_0x4a9878;
    r19 = DYMsg(self, @selector(order));
    r20 = DYMsg(r19, @selector(objectAtIndexedSubscript:), 0);
    r21 = DYMsg(self, @selector(rowsTopY));
    r22 = DYMsg(self, @selector(rowStep));
    r23 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r24 = DYMsg(r23, @selector(setBackgroundColor:), r14);
    r25 = DYMsg(r23, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), 14);
    r27 = DYMsg(r23, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r29 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r30 = DYMsg(@{@"comment": @"bubble.left", @"fav": @"bookmark", @"like": @"heart", @"share": @"square.and.arrow.up"}, @selector(objectForKeyedSubscript:), r20);
    r31 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r30 == 0) ? DYVal(@"circle" ) : DYVal(r30)), r29);
    r32 = DYMsg(r31, @selector(imageWithRenderingMode:), 2);
    r33 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r32);
    r34 = DYMsg(r33, @selector(setTintColor:), r15);
    r35 = DYMsg(r33, @selector(setContentMode:), 1);
    r36 = DYMsg(r33, @selector(setFrame:), CGRectMake(16, d1, 22, 22));
    r37 = DYMsg(r23, @selector(addSubview:), r33);
    r38 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, 0.0, 22, 22));
    r39 = DYMsg(@{@"comment": @"评论", @"fav": @"收藏", @"like": @"点赞", @"share": @"分享"}, @selector(objectForKeyedSubscript:), r20);
    r40 = DYMsg(r38, @selector(setText:), ((r39 == 0) ? DYVal(r20 ) : DYVal(r39)));
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r39 == 0) ? DYVal(r20 ) : DYVal(r39)), r29);
    r42 = DYMsg(r38, @selector(setFont:), r41);
    r43 = DYMsg(r38, @selector(setTextColor:), r15);
    r44 = DYMsg(r23, @selector(addSubview:), r38);
    r45 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, r29);
    r46 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"line.3.horizontal", r45);
    r47 = DYMsg(r46, @selector(imageWithRenderingMode:), 2);
    r48 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r47);
    r49 = DYMsg(r48, @selector(setTintColor:), r16);
    r50 = DYMsg(r48, @selector(setContentMode:), 1);
    r51 = DYMsg(r48, @selector(setFrame:), CGRectMake(15, 0.0, 20, 20));
    r52 = DYMsg(r23, @selector(addSubview:), r48);
    r53 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLongPressDrag:));
    r54 = DYMsg(r53, @selector(setMinimumPressDuration:), self);
    r55 = DYMsg(r23, @selector(addGestureRecognizer:), r53);
    r56 = DYMsg(self, @selector(panelView));
    r57 = DYMsg(r56, @selector(addSubview:), r23);
    r58 = DYMsg(self, @selector(rowCards));
    r59 = DYMsg(r58, @selector(addObject:), r23);
    goto label_0x4a95ac;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x4a989c;
    return;

label_0x4a989c: ;

label_0x4a9438: ;
label_0x4a9464: ;
label_0x4a94bc: ;
label_0x4a94fc: ;
label_0x4a9878: ;
    return;
}

// [0x4a98a0..0x4a9d78]
- (void)handleLongPressDrag:(id)handleLongPressDrag {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x40, local_0x68, local_0x8;
    DYVal v0, v2, v3;
    r1 = DYMsg(handleLongPressDrag, @selector(view));
    r2 = DYMsg(self, @selector(panelView));
    r3 = DYMsg(handleLongPressDrag, @selector(locationInView:), r2);
    r4 = DYMsg(handleLongPressDrag, @selector(state));
    if (r4 != 1) goto label_0x4a99b8;
    r5 = DYMsg(self, @selector(rowCards));
    r6 = DYMsg(r5, @selector(indexOfObject:), r1);
    if (r6 == 9223372036854775807) goto label_0x4a9d68;
    r7 = DYMsg(self, @selector(setDragIdx:), r6);
    r8 = DYMsg(r1, @selector(center));
    r9 = DYMsg(self, @selector(setDragStartCenter:), r6);
    r10 = DYMsg(self, @selector(setDragStartTouch:), r6);
    r11 = DYMsg(self, @selector(panelView));
    r12 = DYMsg(r11, @selector(bringSubviewToFront:), r1);
    r13 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r14 = DYMsg(r13, @selector(impactOccurred));
    r15 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x68, v3);

label_0x4a99b0: ;
    goto label_0x4a9d68;
    r16 = DYMsg(handleLongPressDrag, @selector(state));
    r17 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    if (r16 != 2) goto label_0x4a9bf0;
    if (((r17 >> 63) & 1)) goto label_0x4a9d68;
    r18 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r19 = DYMsg(objc_getClass("UIView"), @selector(rowCards));
    r20 = DYMsg(r19, @selector(count));
    if (r18 >= r20) goto label_0x4a9d68;
    r21 = DYMsg(objc_getClass("UIView"), @selector(dragStartTouch));
    r22 = DYMsg(objc_getClass("UIView"), @selector(rowsTopY));
    r23 = DYMsg(objc_getClass("UIView"), @selector(rowsTopY));
    r24 = DYMsg(objc_getClass("UIView"), @selector(rowStep));
    r25 = DYMsg(objc_getClass("UIView"), @selector(order));
    r26 = DYMsg(r25, @selector(count));
    r27 = DYMsg(objc_getClass("UIView"), @selector(dragStartCenter));
    r28 = DYMsg(objc_getClass("UIView"), @selector(dragStartCenter));
    r29 = DYMsg(r1, @selector(setCenter:), v2);
    r30 = DYMsg(objc_getClass("UIView"), @selector(rowsTopY));
    r31 = DYMsg(objc_getClass("UIView"), @selector(rowStep));
    r32 = DYMsg(objc_getClass("UIView"), @selector(order));
    r33 = DYMsg(r32, @selector(count));
    r34 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    if (r19 == r34) goto label_0x4a9d68;
    r35 = DYMsg(objc_getClass("UIView"), @selector(order));
    r36 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r37 = DYMsg(r35, @selector(objectAtIndexedSubscript:), r36);
    r38 = DYMsg(objc_getClass("UIView"), @selector(order));
    r39 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r40 = DYMsg(r38, @selector(removeObjectAtIndex:), r39);
    r41 = DYMsg(objc_getClass("UIView"), @selector(order));
    r42 = DYMsg(r41, @selector(insertObject:atIndex:), r37, r19);
    r43 = DYMsg(objc_getClass("UIView"), @selector(rowCards));
    r44 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r45 = DYMsg(r43, @selector(objectAtIndexedSubscript:), r44);
    r46 = DYMsg(objc_getClass("UIView"), @selector(rowCards));
    r47 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r48 = DYMsg(r46, @selector(removeObjectAtIndex:), r47);
    r49 = DYMsg(objc_getClass("UIView"), @selector(rowCards));
    r50 = DYMsg(r49, @selector(insertObject:atIndex:), r45, r19);
    r51 = DYMsg(objc_getClass("UIView"), @selector(setDragIdx:), r19);
    r52 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r53 = DYMsg(r52, @selector(impactOccurred));
    r54 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x40, r19);
    goto label_0x4a99b0;

label_0x4a9bf0: ;
    if (((v0 >> 63) & 1)) goto label_0x4a9d5c;
    r55 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r56 = DYMsg(objc_getClass("UIView"), @selector(rowCards));
    r57 = DYMsg(r56, @selector(count));
    if (r55 >= r57) goto label_0x4a9d5c;
    r58 = DYMsg(objc_getClass("UIView"), @selector(rowCards));
    r59 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r60 = DYMsg(r58, @selector(objectAtIndexedSubscript:), r59);
    r61 = DYMsg(objc_getClass("UIView"), @selector(rowsTopY));
    r62 = DYMsg(objc_getClass("UIView"), @selector(rowStep));
    r63 = DYMsg(objc_getClass("UIView"), @selector(dragIdx));
    r64 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    r65 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r66 = DYMsg(objc_getClass("UIView"), @selector(order));
    r67 = DYMsg(r66, @selector(copy));
    r68 = DYMsg(objc_getClass("UIView"), @selector(prefKey));
    r69 = DYMsg(r65, @selector(setObject:forKey:), r67, r68);
    r70 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r71 = DYMsg(r70, @selector(synchronize));
    r72 = DYMsg(objc_getClass("UIView"), @selector(onChanged));
    if (!r72) goto label_0x4a9d50;
    r73 = DYMsg(objc_getClass("UIView"), @selector(onChanged));
    (r73[0x10])(r73, r67, r68);
    return;
    goto label_0x4a9d54;
    r74 = hook_or_fn_0x487404(r73, r67, r68);
    r75 = hook_or_fn_0x45686c(r74, r67, r68);

label_0x4a9d5c: ;
    r76 = DYMsg(objc_getClass("UIView"), @selector(setDragIdx:), -1);
    return;

label_0x4a99b8: ;
label_0x4a9d50: ;
label_0x4a9d54: ;
label_0x4a9d68: ;
    return;
}

// [0x4a9d78..0x4a9e90]
- (void)resetOrder {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v3, v4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(self, @selector(prefKey));
    r3 = DYMsg(r1, @selector(removeObjectForKey:), r2);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(synchronize));
    r6 = DYMsg(self, @selector(defaultOrder));
    r7 = DYMsg(r6, @selector(mutableCopy));
    r8 = DYMsg(self, @selector(setOrder:), r7);
    r9 = DYMsg(self, @selector(view));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, r7);
    r12 = DYMsg(self, @selector(rebuildRowCardsWidth:pad:rowH:), r7, v3, v4);
    r13 = DYMsg(self, @selector(onChanged));
    if (!r13) goto label_0x4a9e78;
    r14 = DYMsg(self, @selector(onChanged));
    (r14[0x10])(r14, _cmd, r7);
    return;
    return;

label_0x4a9e78: ;
    r15 = hook_or_fn_0x487404();
    hook_or_fn_0x45686c(r15);
    return;
}

// [0x4a9e90..0x4a9f2c]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXActionOrderHalfSheet")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidAppear:), viewDidAppear);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidAppear:), viewDidAppear);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x4a9f2c..0x4a9fc4]
- (void)dismissSheet {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;
}

// [0x4a9fc4..0x4a9fd0]
- (id)sheetTitle {
    return self->_sheetTitle;
}

// [0x4a9fd0..0x4a9fdc]
- (void)setSheetTitle:(id)sheetTitle {
    self->_sheetTitle = sheetTitle;
    return;
}

// [0x4a9fdc..0x4a9fe8]
- (id)prefKey {
    return self->_prefKey;
}

// [0x4a9fe8..0x4a9ff4]
- (void)setPrefKey:(id)prefKey {
    self->_prefKey = prefKey;
    return;
}

// [0x4a9ff4..0x4aa000]
- (id)defaultOrder {
    return self->_defaultOrder;
}

// [0x4aa000..0x4aa00c]
- (void)setDefaultOrder:(id)defaultOrder {
    self->_defaultOrder = defaultOrder;
    return;
}

// [0x4aa00c..0x4aa018]
- (id)titlesMap {
    return self->_titlesMap;
}

// [0x4aa018..0x4aa024]
- (void)setTitlesMap:(id)titlesMap {
    self->_titlesMap = titlesMap;
    return;
}

// [0x4aa024..0x4aa030]
- (id)iconsMap {
    return self->_iconsMap;
}

// [0x4aa030..0x4aa03c]
- (void)setIconsMap:(id)iconsMap {
    self->_iconsMap = iconsMap;
    return;
}

// [0x4aa03c..0x4aa048]
- (id /* block */)onChanged {
    return self->_onChanged;
}

// [0x4aa048..0x4aa054]
- (void)setOnChanged:(id /* block */)onChanged {
    self->_onChanged = onChanged;
    return;
}

// [0x4aa054..0x4aa060]
- (id)dimView {
    return self->_dimView;
}

// [0x4aa060..0x4aa08c]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x4aa08c..0x4aa098]
- (id)panelView {
    return self->_panelView;
}

// [0x4aa098..0x4aa0c4]
- (void)setPanelView:(id)panelView {
    self->_panelView = panelView;
    return;
}

// [0x4aa0c4..0x4aa0d0]
- (double)panelHeight {
    return self->_panelHeight;
}

// [0x4aa0d0..0x4aa0dc]
- (void)setPanelHeight:(double)panelHeight {
    self->_panelHeight = panelHeight;
    return;
}

// [0x4aa0dc..0x4aa0e8]
- (id)order {
    return self->_order;
}

// [0x4aa0e8..0x4aa114]
- (void)setOrder:(id)order {
    self->_order = order;
    return;
}

// [0x4aa114..0x4aa120]
- (id)rowCards {
    return self->_rowCards;
}

// [0x4aa120..0x4aa14c]
- (void)setRowCards:(id)rowCards {
    self->_rowCards = rowCards;
    return;
}

// [0x4aa14c..0x4aa158]
- (double)rowsTopY {
    return self->_rowsTopY;
}

// [0x4aa158..0x4aa164]
- (void)setRowsTopY:(double)rowsTopY {
    self->_rowsTopY = rowsTopY;
    return;
}

// [0x4aa164..0x4aa170]
- (double)rowStep {
    return self->_rowStep;
}

// [0x4aa170..0x4aa17c]
- (void)setRowStep:(double)rowStep {
    self->_rowStep = rowStep;
    return;
}

// [0x4aa17c..0x4aa188]
- (NSInteger)dragIdx {
    return self->_dragIdx;
}

// [0x4aa188..0x4aa194]
- (void)setDragIdx:(NSInteger)dragIdx {
    self->_dragIdx = dragIdx;
    return;
}

// [0x4aa194..0x4aa1a0]
- (CGPoint)dragStartCenter {
    return self->_dragStartCenter;
}

// [0x4aa1a0..0x4aa1ac]
- (void)setDragStartCenter:(CGPoint)dragStartCenter {
    self->_dragStartCenter = dragStartCenter;
    return;
}

// [0x4aa1ac..0x4aa1b8]
- (CGPoint)dragStartTouch {
    return self->_dragStartTouch;
}

// [0x4aa1b8..0x4aa1c4]
- (void)setDragStartTouch:(CGPoint)dragStartTouch {
    self->_dragStartTouch = dragStartTouch;
    return;
}


@end
