// ============================================================================
//  DIInsThoughtBubbleView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsThoughtBubbleView : UIView
//  Layout    : Binary Class @ 0x888838 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 13 methods, 35 helper/hook funcs
//  Class Refs: CAAnimationGroup, CABasicAnimation, CAGradientLayer, CAMediaTimingFunction, CAShapeLayer, CATransaction, DIInsFloatingRepostBubbleView, DIInsRepostToastView (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4487cc..0x44884c]
DYVal hook_or_fn_0x4487cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(bubbleView));
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(arg0[0x20], @selector(bubbleView));
    r4 = DYMsg(r3, @selector(layoutIfNeeded));
    r5 = DYMsg(arg0[0x20], @selector(textField));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(14, 0.0, d2, 42));
    return r5;
}

// [0x44884c..0x448868]
DYVal hook_or_fn_0x44884c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x448868..0x448870]
DYVal hook_or_fn_0x448868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutComposerWidgets));
}

// [0x448f4c..0x448f7c]
DYVal hook_or_fn_0x448f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(floatContainer));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x448f7c..0x448fb0] // GlobalBlock struct @ 0x74c988 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x448f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x8903a8 = r1;
    return g_data_0x8903a8;
}

// [0x448fb0..0x448fe4] // GlobalBlock struct @ 0x74c968 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x448fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x890398 = r1;
    return g_data_0x890398;
}

// [0x448fe4..0x449018] // GlobalBlock struct @ 0x74c948 | Refs: NSMutableSet
DYVal __global_block_invoke_0x448fe4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x890388 = r1;
    return g_data_0x890388;
}

// [0x449074..0x44914c] // Refs: UIImageView
DYVal hook_or_fn_0x449074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    return (g_data_0x890370)(arg0, arg1, v30, arg3);
    if (g_data_0x890350) goto label_0x449138;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x449134;

label_0x4490c4: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x890350))) goto label_0x4490d4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r4);
    if (!(r5 & 1)) goto label_0x449110;
    r6 = DYMsg((*DYVal(v8))[0], @selector(image));
    if (!r6) goto label_0x44910c;
    r7 = DYMsg(r6, @selector(size));
    if (d0 >= d8) goto label_0x449128;
    if ((0 + 1) < r2) goto label_0x4490c8;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x4490c4;
    goto label_0x449134;

label_0x449128: ;
    r9 = hook_or_fn_0x4467f0(r6);
    if (stack_chk_guard != v8) goto label_0x449148;
    return r1;

label_0x449148: ;

label_0x4490c8: ;
label_0x4490d4: ;
label_0x44910c: ;
label_0x449110: ;
label_0x449134: ;
label_0x449138: ;
    return (DYVal)DYVal();
}

// [0x44914c..0x449268] // Refs: DIInsRepostToastView, NSNotificationCenter
DYVal hook_or_fn_0x44914c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x449254;
    r2 = hook_or_fn_0x444d14(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(addObject:), arg0);
    r4 = hook_or_fn_0x445dd0(arg0, arg1, arg0, arg3);
    r5 = hook_or_fn_0x445f44(0, arg1, arg0, arg3);
    r6 = DYMsg(arg1, @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x4491d4;
    goto label_0x4491e4;

label_0x4491d4: ;
    r8 = hook_or_fn_0x446aa0();
    if (g_data_0x88bca8) goto label_0x449218;
    r9 = DYMsg(DYMsg(objc_getClass("DIInsRepostToastView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    g_data_0x88bca8 = r9;
    r10 = DYMsg(g_data_0x88bca8, @selector(showInWindow:itemID:onUndo:), r8, arg0, arg2);
    r11 = hook_or_fn_0x3e5f94(arg0, 1, r8, arg0);
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(r12, @selector(postNotificationName:object:), @"DIInsRepostStateChangedNotification", arg0);
    return arg0;

label_0x4491e4: ;
label_0x449218: ;
label_0x449254: ;
    return (DYVal)DYVal();
}

// [0x449268..0x449500] // Refs: DIInsFloatingRepostBubbleView, UIView
DYVal hook_or_fn_0x449268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v30, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r1) goto label_0x4494bc;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bcb8, arg2, v30);
    r3 = hook_or_fn_0x4509b4(r2, 0x88bcb8, arg2, v30);
    if (!r3) goto label_0x4494a8;
    r4 = hook_or_fn_0x45edbc(r3, 0x88bcb8, arg2, v30);
    if (!r4) goto label_0x4494a8;
    r5 = hook_or_fn_0x444e6c(arg1, 0x88bcb8, arg2, v30);
    if (!(r5 & 1)) goto label_0x4494a8;
    if (r2) goto label_0x449308;
    r6 = DYMsg(DYMsg(objc_getClass("DIInsFloatingRepostBubbleView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r7 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bcb8, r6, 1);
    r8 = DYMsg(r6, @selector(isHidden));
    r9 = DYMsg(r6, @selector(superview));
    if (r9 == r1) goto label_0x449334;
    r10 = DYMsg(r1, @selector(addSubview:), r6);
    r11 = DYMsg(r1, @selector(bringSubviewToFront:), r6);
    r12 = DYMsg(r6, @selector(configureForItemID:interactionVC:), arg1, arg0);
    r13 = DYMsg(r6, @selector(bounds));
    r14 = DYMsg(r1, @selector(bounds));
    r15 = DYCallSDK(CGRectGetHeight, r14, 0x88bcb8, arg1, arg0);
    if (!arg2) goto label_0x4493fc;
    r16 = DYMsg(arg2, @selector(window));
    if (!r16) goto label_0x4493fc;
    r17 = DYMsg(r1, @selector(window));
    if (!r17) goto label_0x4493fc;
    r18 = DYMsg(arg2, @selector(bounds));
    r19 = DYMsg(arg2, @selector(convertRect:toView:), r1, arg0);
    r20 = DYCallSDK(CGRectGetHeight, r19, 0x88bcb8, r1, arg0);
    if ((d0 + -190) <= 10) goto label_0x4493fc;
    r21 = DYCallSDK(CGRectGetMinY, r20, 0x88bcb8, r1, arg0);
    if ((d0 + -190) <= 120) goto label_0x4493fc;
    r22 = DYCallSDK(CGRectGetMinX, r21, 0x88bcb8, r1, arg0);
    r23 = DYCallSDK(CGRectGetMinY, r22, 0x88bcb8, r1, arg0);

label_0x4493fc: ;
    r24 = DYMsg(r6, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r25 = DYMsg(r6, @selector(setHidden:), 0);
    if (!((r2 != 0) ? r8 : (0 + 1))) goto label_0x4494ec;
    r26 = DYMsg(r6, @selector(setAlpha:), 0.0);
    r27 = DYCallSDK(CGAffineTransformMakeScale, r26, 0);
    r28 = DYMsg(r6, @selector(setTransform:), &local_0x50);
    r29 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x28, &local_0x0, v5, v6, v7, 0x5c0000);
    goto label_0x4494f8;

label_0x4494a8: ;
    if (!objc_getClass("UIView")) goto label_0x4494bc;
    r30 = DYMsg(objc_getClass("UIView"), @selector(stopFloatingAnimation));
    r31 = DYMsg(objc_getClass("UIView"), @selector(setHidden:), 1);
    return v30;
    r32 = DYMsg(r6, @selector(setAlpha:), 1);
    r33 = DYMsg(r6, @selector(startFloatingAnimation));

label_0x4494f8: ;
    goto label_0x4494b8;

label_0x449308: ;
label_0x449334: ;
label_0x4494b8: ;
label_0x4494bc: ;
label_0x4494ec: ;
    return (DYVal)DYVal();
}

// [0x449500..0x449524]
DYVal hook_or_fn_0x449500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x449524..0x44952c]
DYVal hook_or_fn_0x449524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(startFloatingAnimation));
}

// [0x44952c..0x4496e8] // Refs: DIInsFloatingRepostBubbleView, UIView
DYVal hook_or_fn_0x44952c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x4496c8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bcb8, arg2, arg3);
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x4496a0;
    r3 = hook_or_fn_0x444e6c(arg1, 0x88bcb8, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4496a0;
    if (r1) goto label_0x449594;
    r4 = DYMsg(DYMsg(objc_getClass("DIInsFloatingRepostBubbleView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bcb8, r4, 1);
    r6 = DYMsg(r4, @selector(isHidden));
    r7 = DYMsg(r4, @selector(superview));
    if (r7 == arg0) goto label_0x4495c0;
    r8 = DYMsg(arg0, @selector(addSubview:), r4);
    r9 = DYMsg(arg0, @selector(bringSubviewToFront:), r4);
    r10 = DYMsg(r4, @selector(configureForItemID:interactionVC:), arg1, 0);
    r11 = DYMsg(r4, @selector(bounds));
    r12 = DYMsg(arg0, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12, 0x88bcb8, arg1, 0);
    r14 = DYMsg(r4, @selector(setFrame:), CGRectMake(12, 12, d2, d3));
    r15 = DYMsg(r4, @selector(setHidden:), 0);
    if (!((r1 != 0) ? r6 : (0 + 1))) goto label_0x4496b4;
    r16 = DYMsg(r4, @selector(setAlpha:), 0.0);
    r17 = DYCallSDK(CGAffineTransformMakeScale, r16, 0x88bcb8, 0, 0);
    r18 = DYMsg(r4, @selector(setTransform:), &local_0x50);
    r19 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x28, &local_0x0, v5, v6, v7, 0x5c0000);
    goto label_0x4496c0;

label_0x4496a0: ;
    if (!objc_getClass("UIView")) goto label_0x4496c8;
    r20 = DYMsg(objc_getClass("UIView"), @selector(stopFloatingAnimation));
    r21 = DYMsg(objc_getClass("UIView"), @selector(setHidden:), 1);
    goto label_0x4496c4;
    r22 = DYMsg(r4, @selector(setAlpha:), 1);
    r23 = DYMsg(r4, @selector(startFloatingAnimation));

label_0x4496c0: ;
    return arg0;

label_0x449594: ;
label_0x4495c0: ;
label_0x4496b4: ;
label_0x4496c4: ;
label_0x4496c8: ;
    return (DYVal)DYVal();
}

// [0x4496e8..0x44970c]
DYVal hook_or_fn_0x4496e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x44970c..0x449714]
DYVal hook_or_fn_0x44970c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(startFloatingAnimation));
}

// [0x4498ec..0x449918]
DYVal hook_or_fn_0x4498ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8903f0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x44b04c(arg0, arg1, arg2, arg3);
}

// [0x449918..0x449944]
DYVal hook_or_fn_0x449918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8903f8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x44b04c(arg0, arg1, arg2, arg3);
}

// [0x449944..0x4499bc] // Refs: NSHashTable
DYVal hook_or_fn_0x449944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x45ee4c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x449964;
    r2 = hook_or_fn_0x44a684(arg2, arg1, arg2, arg3);

label_0x449964: ;
    return (g_data_0x890408)(arg0, arg1, arg2);
    if (g_data_0x8903d8) goto label_0x4499a4;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8903d8 = r3;
    r4 = DYMsg(g_data_0x8903d8, @selector(addObject:), arg0);
    r5 = hook_or_fn_0x44add8(arg0, arg1, arg0);
    return arg2;

label_0x4499a4: ;
    return (DYVal)DYVal();
}

// [0x4499bc..0x449a1c]
DYVal hook_or_fn_0x4499bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45ee4c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4499fc;
    r2 = hook_or_fn_0x449f9c(arg0, @"config", arg2, arg3);
    r3 = hook_or_fn_0x44a684(r2, @"config", arg2, arg3);

label_0x4499fc: ;
    return (g_data_0x890410)(arg0, arg1);
    return hook_or_fn_0x44add8(arg0, arg1);
}

// [0x449a1c..0x449a80] // Refs: NSHashTable
DYVal hook_or_fn_0x449a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890418)(arg0, arg1, arg2, arg3);
    if (g_data_0x8903d8) goto label_0x449a6c;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8903d8 = r2;
    r3 = DYMsg(g_data_0x8903d8, @selector(addObject:), arg0);
    return hook_or_fn_0x44add8(arg0, arg1, arg0, arg3);

label_0x449a6c: ;
    return (DYVal)DYVal();
}

// [0x449a80..0x449afc] // Refs: NSArray
DYVal hook_or_fn_0x449a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x45ee4c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x449ae4;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x449ae4;
    r4 = DYMsg(arg2, @selector(count));
    if (!r4) goto label_0x449ae4;
    r5 = hook_or_fn_0x44a7ac(arg2, r2, arg2, arg3);
    r6 = hook_or_fn_0x44a9f0(arg2, r5, arg2, arg3);
    return (g_data_0x890428)(arg0, arg1, r6, arg3);
    goto label_0x449af0;

label_0x449ae4: ;
    return (g_data_0x890428)(arg0, arg1, arg2);

label_0x449af0: ;
    return arg2;
}

// [0x449afc..0x449b84] // Refs: NSArray
DYVal hook_or_fn_0x449afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x45ee4c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x449b6c;
    r2 = hook_or_fn_0x449f9c(arg0, @"gradientColors", arg2, arg3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x449b68;
    r5 = DYMsg(r2, @selector(count));
    if (r5 != 4) goto label_0x449b68;
    return (g_data_0x890430)(arg0, arg1, @[@(0.1435), @(0.3779), @(0.6071), @(0.831)], arg3);
    goto label_0x449b78;

label_0x449b6c: ;
    return (g_data_0x890430)(arg0, arg1, arg2);

label_0x449b78: ;
    return arg2;

label_0x449b68: ;
    return (DYVal)DYVal();
}

// [0x449b84..0x449bc4]
DYVal hook_or_fn_0x449b84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890440)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ee4c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x449bb8;
    if (!r1) goto label_0x449bb8;
    r3 = hook_or_fn_0x44a684(r1, arg1, arg2, arg3);

label_0x449bb8: ;
    return r1;
}

// [0x449bc4..0x449c04]
DYVal hook_or_fn_0x449bc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890448)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ee4c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x449bf8;
    if (!r1) goto label_0x449bf8;
    r3 = hook_or_fn_0x44a684(r1, arg1, arg2, arg3);

label_0x449bf8: ;
    return r1;
}

// [0x449c04..0x449c48]
DYVal hook_or_fn_0x449c04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((g_data_0x88bf09 & 1)) goto label_0x449c28;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x449c34;

label_0x449c28: ;
    return 0;

label_0x449c34: ;
    return (g_data_0x890458)(arg0, arg1, g_data_0x890458);
}

// [0x449c48..0x449ca8] // Refs: NSHashTable
DYVal hook_or_fn_0x449c48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890468)(arg0, arg1, arg2, arg3);
    if (g_data_0x8903e0) goto label_0x449c98;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x8903e0 = r2;
    r3 = DYMsg(g_data_0x8903e0, @selector(addObject:), arg0);
    return hook_or_fn_0x449cf8(arg0, arg1, arg0, arg3);

label_0x449c98: ;
    return (DYVal)DYVal();
}

// [0x449ca8..0x449cd0]
DYVal hook_or_fn_0x449ca8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890470)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x449cf8(arg0, arg1, arg2, arg3);
}

// [0x449cd0..0x449cf8]
DYVal hook_or_fn_0x449cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890478)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x449cf8(arg0, arg1, arg2, arg3);
}

// [0x449cf8..0x449eb8] // Refs: CAGradientLayer, UIImageView
DYVal hook_or_fn_0x449cf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x449ea0;
    r1 = hook_or_fn_0x45ee4c(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x449ea0;
    r2 = hook_or_fn_0x449eb8(r1, v30, arg2, arg3);
    r3 = DYMsg(@[@"markColorLayer", @"markColorLayerForAnimation", @"degradeColorLayer", @"degradeColorLayerForAnimation"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x449dd4;

label_0x449d58: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x449d68;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"markColorLayer", @"markColorLayerForAnimation", @"degradeColorLayer", @"degradeColorLayerForAnimation"]);
    r5 = hook_or_fn_0x449f9c(arg0, (*DYVal(v8))[0]);
    r6 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x449dbc;
    r8 = DYMsg(r5, @selector(setColors:), r2);
    r9 = DYMsg(r5, @selector(setLocations:), @[@(0.0), @(0.52), @(1.0)]);
    r10 = DYMsg(r5, @selector(setStartPoint:), @[@(0.0), @(0.52), @(1.0)]);
    r11 = DYMsg(r5, @selector(setEndPoint:), @[@(0.0), @(0.52), @(1.0)]);
    if ((0 + 1) < r3) goto label_0x449d5c;
    r12 = DYMsg(@[@"markColorLayer", @"markColorLayerForAnimation", @"degradeColorLayer", @"degradeColorLayerForAnimation"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x449d58;

label_0x449dd4: ;
    r13 = hook_or_fn_0x449f9c(arg0, @"liveTag");
    r14 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x449e60;
    r16 = DYMsg(r13, @selector(isHidden));
    if ((r16 & 1)) goto label_0x449e60;
    r17 = DYMsg(r13, @selector(bounds));
    r18 = hook_or_fn_0x449ff8(r17, r14);
    r19 = DYMsg(r13, @selector(setImage:), r18);
    r20 = DYMsg(r13, @selector(setContentMode:), 1);
    r21 = DYMsg(arg0, @selector(bounds));
    r22 = DYMsg(arg0, @selector(isHidden));
    if (!(r22 & 1)) goto label_0x449e78;
    goto label_0x449e8c;
    r23 = DYMsg(arg0, @selector(alpha));

label_0x449e8c: ;
    r24 = hook_or_fn_0x44a0d8(arg0);
    if (stack_chk_guard != v8) goto label_0x449eb4;
    return arg0;

label_0x449eb4: ;

label_0x449d5c: ;
label_0x449d68: ;
label_0x449dbc: ;
label_0x449e60: ;
label_0x449e78: ;
label_0x449ea0: ;
    return (DYVal)DYVal();
}

// [0x449eb8..0x449f9c] // Refs: NSArray, UIColor
DYVal hook_or_fn_0x449eb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal stack_chk_guard, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r2 = DYMsg(r1, @selector(CGColor));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x449f98;
    return r7;

label_0x449f98: ;
    return (DYVal)DYVal();
}

// [0x449f9c..0x449ff8]
DYVal hook_or_fn_0x449f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x449fe0;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x449fe0;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x449fe4;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x449fe0: ;
    return 0;

label_0x449fe4: ;
    return (DYVal)DYVal();
}

// [0x449ff8..0x44a0d8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIScreen
DYVal hook_or_fn_0x449ff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r2 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r3 = DYMsg(r2, @selector(scale));
    r4 = DYMsg(r1, @selector(setScale:), arg2);
    r5 = DYMsg(r1, @selector(setOpaque:), 0);
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r1, arg3);
    r7 = DYMsg(r6, @selector(imageWithActions:), &local_0x0);
    return r7;
}

// [0x44a0d8..0x44a430] // Refs: CAAnimationGroup, CABasicAnimation, CAMediaTimingFunction, CAShapeLayer
DYVal hook_or_fn_0x44a0d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x10, local_0x50, local_0x60;
    DYVal stack_chk_guard, v3, v4, v5, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x44a418;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(sublayers));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r3) goto label_0x44a1c0;

label_0x44a150: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x44a160;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(name));
    r6 = DYMsg(r5, @selector(isEqualToString:), @"di_live_pulse_ring");
    if (!r6) goto label_0x44a190;
    r7 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r7, @"di_live_pulse_ring");
    if ((r8 & 1)) goto label_0x44a1b4;
    goto label_0x44a194;
    if ((0 + 1) < r3) goto label_0x44a154;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r9) goto label_0x44a150;
    goto label_0x44a1b8;

label_0x44a1b8: ;
    goto label_0x44a1c4;

label_0x44a1c0: ;
    if (!arg1) goto label_0x44a1dc;
    r10 = DYCallSDK(CGRectGetWidth, r2);
    if (d0 <= 12) goto label_0x44a1ec;

label_0x44a1dc: ;
    if (!0) goto label_0x44a414;
    r11 = DYMsg(0, @selector(removeAllAnimations));
    r12 = DYMsg(0, @selector(setHidden:), 1);
    goto label_0x44a414;

label_0x44a1ec: ;
    if (0) goto label_0x44a298;
    r13 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r14 = DYMsg(r13, @selector(setName:), @"di_live_pulse_ring");
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(r13, @selector(setFillColor:), r16);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r16, v3, v4, v5);
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(r13, @selector(setStrokeColor:), r19);
    r21 = DYMsg(r13, @selector(setLineWidth:), r19);
    r22 = DYMsg(arg0, @selector(layer));
    r23 = DYMsg(r22, @selector(insertSublayer:atIndex:), r13, 0);
    r24 = DYMsg(r13, @selector(setHidden:), 0);
    r25 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r26 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r27 = DYMsg(r13, @selector(setFrame:), CGRectMake(2, 0.0, 0.403922, 0.85));
    r28 = DYMsg(r13, @selector(bounds));
    r29 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), 1);
    r30 = DYMsg(r29, @selector(CGPath));
    r31 = DYMsg(r13, @selector(setPath:), r30);
    r32 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r33 = DYMsg(r13, @selector(animationForKey:), @"di_live_diffuse");
    if (r33) goto label_0x44a414;
    r34 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.scale");
    r35 = DYMsg(r34, @selector(setFromValue:), @(1.0));
    r36 = DYMsg(r34, @selector(setToValue:), @(1.24));
    r37 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r38 = DYMsg(r37, @selector(setFromValue:), @(0.72));
    r39 = DYMsg(r37, @selector(setToValue:), @(0.0));
    r40 = DYMsg(objc_getClass("CAAnimationGroup"), @selector(animation));
    r41 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 2);
    r42 = DYMsg(r40, @selector(setAnimations:), r41);
    r43 = DYMsg(r40, @selector(setDuration:), r41);
    r44 = DYMsg(r40, @selector(setRepeatCount:), r41);
    r45 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r46 = DYMsg(r40, @selector(setTimingFunction:), r45);
    r47 = DYMsg(r40, @selector(setRemovedOnCompletion:), 0);
    r48 = DYMsg(r13, @selector(addAnimation:forKey:), r40, @"di_live_diffuse");
    if (stack_chk_guard != kCAMediaTimingFunctionEaseOut) goto label_0x44a42c;
    return arg0;

label_0x44a42c: ;

label_0x44a154: ;
label_0x44a160: ;
label_0x44a190: ;
label_0x44a194: ;
label_0x44a1b4: ;
label_0x44a1c4: ;
label_0x44a298: ;
label_0x44a414: ;
label_0x44a418: ;
    return (DYVal)DYVal();
}

// [0x44a430..0x44a684] // Refs: NSArray, NSDictionary, UIBezierPath, UIColor
DYVal hook_or_fn_0x44a430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x18, local_0x30, local_0x48;
    DYVal stack_chk_guard, v30, v4, v5;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYCallSDK(CGRectInset, r1, arg1, v30, arg3);
    r3 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), v30, arg3);
    r4 = DYCallSDK(CGContextSaveGState, r1, arg1, v30, arg3);
    r5 = DYMsg(r3, @selector(addClip));
    r6 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r5, arg1, v30, arg3);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 2);
    r12 = DYCallSDK(CGGradientCreateWithColors, r6, r11, &local_0x30, 2);
    r13 = DYCallSDK(CGContextDrawLinearGradient, r1, r12, 0, 2);
    r14 = DYCallSDK(CGGradientRelease, r12, r12, 0, 2);
    r15 = DYCallSDK(CGColorSpaceRelease, r6, r12, 0, 2);
    r16 = DYCallSDK(CGContextRestoreGState, r1, r12, 0, 2);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r18 = DYMsg(r17, @selector(setStroke));
    r19 = DYMsg(r3, @selector(setLineWidth:), 0);
    r20 = DYMsg(r3, @selector(stroke));
    r21 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, 2);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x0, 3);
    r24 = DYMsg(@"LIVE", @selector(sizeWithAttributes:), r23);
    r25 = DYMsg(@"LIVE", @selector(drawAtPoint:withAttributes:), r23, &local_0x0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x44a680;
    return r3;

label_0x44a680: ;
    return (DYVal)DYVal();
}

// [0x44a684..0x44a7ac] // Refs: NSArray
DYVal hook_or_fn_0x44a684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2, w1;
    if (!arg0) goto label_0x44a784;
    r1 = hook_or_fn_0x45ee4c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x44a784;
    r2 = hook_or_fn_0x449f9c(arg0, @"gradientColors", arg2, arg3);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x44a780;
    r5 = DYMsg(r2, @selector(count));
    if (!r5) goto label_0x44a780;
    r6 = hook_or_fn_0x44a7ac(r2, r3, arg2, arg3);
    r7 = hook_or_fn_0x44a9f0(r2, r6, arg2, arg3);
    r8 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setGradientColors:), arg2, arg3);
    if (!(r8 & 1)) goto label_0x44a714;
    r9 = DYMsg(arg0, @selector(performSelector:withObject:), @selector(setGradientColors:), r7);

label_0x44a714: ;
    r10 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setGradientLocations:));
    if (!(r10 & 1)) goto label_0x44a744;
    if (!(r6 & 1)) goto label_0x44a734;
    goto label_0x44a73c;

label_0x44a734: ;
    r11 = DYMsg(arg0, @selector(performSelector:withObject:), @selector(setGradientLocations:), @[@(0.1435), @(0.3779), @(0.6071), @(0.831)]);

label_0x44a744: ;
    r12 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setStartPoint:));
    if (!(r12 & 1)) goto label_0x44a760;
    r13 = DYMsg(arg0, @selector(setStartPoint:), v2);

label_0x44a760: ;
    r14 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setEndPoint:));
    if (!(r14 & 1)) goto label_0x44a77c;
    r15 = DYMsg(arg0, @selector(setEndPoint:), v2);

label_0x44a784: ;
    return arg0;
    goto label_0x44a794;

label_0x44a794: ;
    if (w1 != 1) goto label_0x44a7a8;
    r16 = DYCallSDK(objc_begin_catch);
    r17 = DYCallSDK(objc_end_catch, r16);
    goto label_0x44a77c;

label_0x44a7a8: ;
    r18 = __Unwind_Resume();

label_0x44a73c: ;
label_0x44a77c: ;
label_0x44a780: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsThoughtBubbleView

@implementation DIInsThoughtBubbleView

// [0x448870..0x448c80]
- (id)initWithLargeMode:(BOOL)largeMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsThoughtBubbleView")), @selector(initWithFrame:), CGRectMake(largeMode, d1, d2, d3));
    if (!r1) goto label_0x448c68;
    ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_largeMode = largeMode;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r6 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView = r6;
    r7 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 16);
    r10 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r12 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderWidth:), 0.6);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), v3);
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r17 = DYMsg(r16, @selector(setBorderColor:), r15);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r19 = DYMsg(r18, @selector(CGColor));
    r20 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowColor:), r19);
    r22 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r23 = DYMsg(r22, @selector(setShadowOpacity:), r19);
    r24 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r25 = DYMsg(r24, @selector(setShadowRadius:), r19);
    r26 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(layer));
    r27 = DYMsg(r26, @selector(setShadowOffset:), r19);
    r28 = DYMsg(r1, @selector(addSubview:), ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView);
    r29 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot = r29;
    r30 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot, @selector(setBackgroundColor:), r5);
    r31 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot, @selector(layer));
    r32 = DYMsg(r31, @selector(setCornerRadius:), 0.0);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot, @selector(layer));
    r36 = DYMsg(r35, @selector(setShadowColor:), r34);
    r37 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot, @selector(layer));
    r38 = DYMsg(r37, @selector(setShadowOpacity:), r34);
    r39 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot, @selector(layer));
    r40 = DYMsg(r39, @selector(setShadowRadius:), r34);
    r41 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot, @selector(layer));
    r42 = DYMsg(r41, @selector(setShadowOffset:), r34);
    r43 = DYMsg(r1, @selector(addSubview:), ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailBigDot);
    r44 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot = r44;
    r45 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot, @selector(setBackgroundColor:), r5);
    r46 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot, @selector(layer));
    r47 = DYMsg(r46, @selector(setCornerRadius:), 0.0);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r49 = DYMsg(r48, @selector(CGColor));
    r50 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot, @selector(layer));
    r51 = DYMsg(r50, @selector(setShadowColor:), r49);
    r52 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot, @selector(layer));
    r53 = DYMsg(r52, @selector(setShadowOpacity:), r49);
    r54 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot, @selector(layer));
    r55 = DYMsg(r54, @selector(setShadowRadius:), r49);
    r56 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot, @selector(layer));
    r57 = DYMsg(r56, @selector(setShadowOffset:), r49);
    r58 = DYMsg(r1, @selector(addSubview:), ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_tailSmallDot);
    if ((largeMode & 1)) goto label_0x448c64;
    r59 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_textLabel = r59;
    r60 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_textLabel, @selector(setTextAlignment:), 1);
    r61 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_textLabel, @selector(setLineBreakMode:), 4);
    r62 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_textLabel, @selector(setNumberOfLines:), 1);
    r63 = DYMsg(((DIInsThoughtBubbleView *)(id)DYVal(r1))->_pillView, @selector(addSubview:), ((DIInsThoughtBubbleView *)(id)DYVal(r1))->_textLabel);

label_0x448c68: ;
    return r1;

label_0x448c64: ;
    return (id)DYVal();
}

// [0x448c80..0x448e24]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsThoughtBubbleView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(largeMode));
    r5 = DYMsg(self, @selector(pillView));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r7 = DYMsg(self, @selector(pillView));
    r8 = DYMsg(r7, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 0.5);
    r10 = DYMsg(self, @selector(largeMode));
    r11 = DYMsg(self, @selector(largeMode));
    r12 = DYMsg(self, @selector(largeMode));
    r13 = DYMsg(self, @selector(tailBigDot));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(-0.35, 14, d2, d3));
    r15 = DYMsg(self, @selector(tailSmallDot));
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(0.45, 14, d2, d3));
    r17 = DYMsg(self, @selector(textLabel));
    if (!r17) goto label_0x448e1c;
    r18 = DYMsg(self, @selector(textLabel));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(10, 0.0, d2, d3));

label_0x448e1c: ;
    return;
}

// [0x448e24..0x448e30]
- (id)pillView {
    return self->_pillView;
}

// [0x448e30..0x448e5c]
- (void)setPillView:(id)pillView {
    self->_pillView = pillView;
    return;
}

// [0x448e5c..0x448e68]
- (id)tailBigDot {
    return self->_tailBigDot;
}

// [0x448e68..0x448e94]
- (void)setTailBigDot:(id)tailBigDot {
    self->_tailBigDot = tailBigDot;
    return;
}

// [0x448e94..0x448ea0]
- (id)tailSmallDot {
    return self->_tailSmallDot;
}

// [0x448ea0..0x448ecc]
- (void)setTailSmallDot:(id)tailSmallDot {
    self->_tailSmallDot = tailSmallDot;
    return;
}

// [0x448ecc..0x448ed8]
- (id)textLabel {
    return self->_textLabel;
}

// [0x448ed8..0x448f04]
- (void)setTextLabel:(id)textLabel {
    self->_textLabel = textLabel;
    return;
}

// [0x448f04..0x448f10]
- (BOOL)largeMode {
    return self->_largeMode;
}

// [0x448f10..0x448f1c]
- (void)setLargeMode:(BOOL)largeMode {
    self->_largeMode = largeMode;
    return;
}


@end
