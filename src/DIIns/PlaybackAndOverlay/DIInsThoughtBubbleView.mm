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
    r1 = [arg0[0x20] bubbleView];
    r2 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [arg0[0x20] bubbleView];
    r4 = [(id)r3 layoutIfNeeded];
    r5 = [arg0[0x20] textField];
    r6 = [(id)r5 setFrame:CGRectMake(14, 0.0, d2, 42)];
    return r5;
}

// [0x44884c..0x448868]
DYVal hook_or_fn_0x44884c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x448868..0x448870]
DYVal hook_or_fn_0x448868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutComposerWidgets];
}

// [0x448f4c..0x448f7c]
DYVal hook_or_fn_0x448f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] floatContainer];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x448f7c..0x448fb0] // GlobalBlock struct @ 0x74c988 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x448f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x8903a8 = r1;
    return g_data_0x8903a8;
}

// [0x448fb0..0x448fe4] // GlobalBlock struct @ 0x74c968 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x448fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x890398 = r1;
    return g_data_0x890398;
}

// [0x448fe4..0x449018] // GlobalBlock struct @ 0x74c948 | Refs: NSMutableSet
DYVal __global_block_invoke_0x448fe4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableSet set];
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
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x449134;

label_0x4490c4: ;
    if ((*v8) == (*g_data_0x890350)) goto label_0x4490d4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [UIImageView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r4);
    if (!(r5 & 1)) goto label_0x449110;
    r6 = [(*v8)[0] image];
    if (!r6) goto label_0x44910c;
    r7 = [(id)r6 size];
    if (d0 >= d8) goto label_0x449128;
    if ((0 + 1) < r2) goto label_0x4490c8;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x4490c4;
    goto label_0x449134;

label_0x449128: ;
    r9 = hook_or_fn_0x4467f0(r6);
    if ((*stack_chk_guard) != v8) goto label_0x449148;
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x449254;
    r2 = hook_or_fn_0x444d14(r1, arg1, arg2, arg3);
    r3 = [(id)r2 addObject:arg0];
    r4 = hook_or_fn_0x445dd0(arg0, arg1, arg0, arg3);
    r5 = hook_or_fn_0x445f44(0, arg1, arg0, arg3);
    r6 = [(id)arg1 viewIfLoaded];
    r7 = [(id)r6 window];
    if (!r7) goto label_0x4491d4;
    goto label_0x4491e4;

label_0x4491d4: ;
    r8 = hook_or_fn_0x446aa0();
    if (g_data_0x88bca8) goto label_0x449218;
    r9 = [[DIInsRepostToastView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x88bca8 = r9;
    r10 = [(id)g_data_0x88bca8 showInWindow:r8 itemID:arg0 onUndo:arg2];
    r11 = hook_or_fn_0x3e5f94(arg0, 1, r8, arg0);
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [(id)r12 postNotificationName:@"DIInsRepostStateChangedNotification" object:arg0];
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
    r1 = [(id)arg0 viewIfLoaded];
    if (!r1) goto label_0x4494bc;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bcb8, arg2, v30);
    r3 = hook_or_fn_0x4509b4(r2, 0x88bcb8, arg2, v30);
    if (!r3) goto label_0x4494a8;
    r4 = hook_or_fn_0x45edbc(r3, 0x88bcb8, arg2, v30);
    if (!r4) goto label_0x4494a8;
    r5 = hook_or_fn_0x444e6c(arg1, 0x88bcb8, arg2, v30);
    if (!(r5 & 1)) goto label_0x4494a8;
    if (r2) goto label_0x449308;
    r6 = [[DIInsFloatingRepostBubbleView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bcb8, r6, 1);
    r8 = [(id)r6 isHidden];
    r9 = [(id)r6 superview];
    if (r9 == r1) goto label_0x449334;
    r10 = [(id)r1 addSubview:r6];
    r11 = [(id)r1 bringSubviewToFront:r6];
    r12 = [(id)r6 configureForItemID:arg1 interactionVC:arg0];
    r13 = [(id)r6 bounds];
    r14 = [(id)r1 bounds];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, 0x88bcb8, arg1, arg0);
    if (!arg2) goto label_0x4493fc;
    r16 = [(id)arg2 window];
    if (!r16) goto label_0x4493fc;
    r17 = [(id)r1 window];
    if (!r17) goto label_0x4493fc;
    r18 = [(id)arg2 bounds];
    r19 = [(id)arg2 convertRect:r1 toView:arg0];
    r20 = DY_SDK_CALL(CGRectGetHeight, r19, 0x88bcb8, r1, arg0);
    if ((d0 + -190) <= 10) goto label_0x4493fc;
    r21 = DY_SDK_CALL(CGRectGetMinY, r20, 0x88bcb8, r1, arg0);
    if ((d0 + -190) <= 120) goto label_0x4493fc;
    r22 = DY_SDK_CALL(CGRectGetMinX, r21, 0x88bcb8, r1, arg0);
    r23 = DY_SDK_CALL(CGRectGetMinY, r22, 0x88bcb8, r1, arg0);

label_0x4493fc: ;
    r24 = [(id)r6 setFrame:CGRectMake(d0, d1, d2, d3)];
    r25 = [(id)r6 setHidden:0];
    if (!((r2 != 0) ? r8 : (0 + 1))) goto label_0x4494ec;
    r26 = [(id)r6 setAlpha:0.0];
    r27 = DY_SDK_CALL(CGAffineTransformMakeScale, r26, 0);
    r28 = [(id)r6 setTransform:&local_0x50];
    r29 = [UIView animateWithDuration:2 delay:&local_0x28 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x4494f8;

label_0x4494a8: ;
    if (!UIView) goto label_0x4494bc;
    r30 = [UIView stopFloatingAnimation];
    r31 = [UIView setHidden:1];
    return v30;
    r32 = [(id)r6 setAlpha:1];
    r33 = [(id)r6 startFloatingAnimation];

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
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x449524..0x44952c]
DYVal hook_or_fn_0x449524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] startFloatingAnimation];
}

// [0x44952c..0x4496e8] // Refs: DIInsFloatingRepostBubbleView, UIView
DYVal hook_or_fn_0x44952c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x4496c8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bcb8, arg2, arg3);
    r2 = [(id)arg1 length];
    if (!r2) goto label_0x4496a0;
    r3 = hook_or_fn_0x444e6c(arg1, 0x88bcb8, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4496a0;
    if (r1) goto label_0x449594;
    r4 = [[DIInsFloatingRepostBubbleView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bcb8, r4, 1);
    r6 = [(id)r4 isHidden];
    r7 = [(id)r4 superview];
    if (r7 == arg0) goto label_0x4495c0;
    r8 = [(id)arg0 addSubview:r4];
    r9 = [(id)arg0 bringSubviewToFront:r4];
    r10 = [(id)r4 configureForItemID:arg1 interactionVC:0];
    r11 = [(id)r4 bounds];
    r12 = [(id)arg0 bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, 0x88bcb8, arg1, 0);
    r14 = [(id)r4 setFrame:CGRectMake(12, 12, d2, d3)];
    r15 = [(id)r4 setHidden:0];
    if (!((r1 != 0) ? r6 : (0 + 1))) goto label_0x4496b4;
    r16 = [(id)r4 setAlpha:0.0];
    r17 = DY_SDK_CALL(CGAffineTransformMakeScale, r16, 0x88bcb8, 0, 0);
    r18 = [(id)r4 setTransform:&local_0x50];
    r19 = [UIView animateWithDuration:2 delay:&local_0x28 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x4496c0;

label_0x4496a0: ;
    if (!UIView) goto label_0x4496c8;
    r20 = [UIView stopFloatingAnimation];
    r21 = [UIView setHidden:1];
    goto label_0x4496c4;
    r22 = [(id)r4 setAlpha:1];
    r23 = [(id)r4 startFloatingAnimation];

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
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x44970c..0x449714]
DYVal hook_or_fn_0x44970c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] startFloatingAnimation];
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
    r3 = [NSHashTable weakObjectsHashTable];
    g_data_0x8903d8 = r3;
    r4 = [(id)g_data_0x8903d8 addObject:arg0];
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
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x8903d8 = r2;
    r3 = [(id)g_data_0x8903d8 addObject:arg0];
    return hook_or_fn_0x44add8(arg0, arg1, arg0, arg3);

label_0x449a6c: ;
    return (DYVal)DYVal();
}

// [0x449a80..0x449afc] // Refs: NSArray
DYVal hook_or_fn_0x449a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x45ee4c(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x449ae4;
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x449ae4;
    r4 = [(id)arg2 count];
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
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x449b68;
    r5 = [(id)r2 count];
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
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x8903e0 = r2;
    r3 = [(id)g_data_0x8903e0 addObject:arg0];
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
    r3 = [@[@"markColorLayer", @"markColorLayerForAnimation", @"degradeColorLayer", @"degradeColorLayerForAnimation"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x449dd4;

label_0x449d58: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x449d68;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"markColorLayer", @"markColorLayerForAnimation", @"degradeColorLayer", @"degradeColorLayerForAnimation"]);
    r5 = hook_or_fn_0x449f9c(arg0, (*v8)[0]);
    r6 = [CAGradientLayer class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x449dbc;
    r8 = [(id)r5 setColors:r2];
    r9 = [(id)r5 setLocations:@[@(0.0), @(0.52), @(1.0)]];
    r10 = [(id)r5 setStartPoint:@[@(0.0), @(0.52), @(1.0)]];
    r11 = [(id)r5 setEndPoint:@[@(0.0), @(0.52), @(1.0)]];
    if ((0 + 1) < r3) goto label_0x449d5c;
    r12 = [@[@"markColorLayer", @"markColorLayerForAnimation", @"degradeColorLayer", @"degradeColorLayerForAnimation"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x449d58;

label_0x449dd4: ;
    r13 = hook_or_fn_0x449f9c(arg0, @"liveTag");
    r14 = [UIImageView class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x449e60;
    r16 = [(id)r13 isHidden];
    if ((r16 & 1)) goto label_0x449e60;
    r17 = [(id)r13 bounds];
    r18 = hook_or_fn_0x449ff8(r17, r14);
    r19 = [(id)r13 setImage:r18];
    r20 = [(id)r13 setContentMode:1];
    r21 = [(id)arg0 bounds];
    r22 = [(id)arg0 isHidden];
    if (!(r22 & 1)) goto label_0x449e78;
    goto label_0x449e8c;
    r23 = [(id)arg0 alpha];

label_0x449e8c: ;
    r24 = hook_or_fn_0x44a0d8(arg0);
    if ((*stack_chk_guard) != v8) goto label_0x449eb4;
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
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r2 = [(id)r1 CGColor];
    r3 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r4 = [(id)r3 CGColor];
    r5 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r6 = [(id)r5 CGColor];
    r7 = [NSArray arrayWithObjects:&local_0x0 count:3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x449f98;
    return r7;

label_0x449f98: ;
    return (DYVal)DYVal();
}

// [0x449f9c..0x449ff8]
DYVal hook_or_fn_0x449f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x449fe0;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x449fe0;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x449fe4;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

label_0x449fe0: ;
    return 0;

label_0x449fe4: ;
    return (DYVal)DYVal();
}

// [0x449ff8..0x44a0d8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIScreen
DYVal hook_or_fn_0x449ff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = [UIGraphicsImageRendererFormat preferredFormat];
    r2 = UIScreen.mainScreen;
    r3 = [(id)r2 scale];
    r4 = [(id)r1 setScale:arg2];
    r5 = [(id)r1 setOpaque:0];
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r7 = [(id)r6 imageWithActions:&local_0x0];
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
    r1 = [(id)arg0 layer];
    r2 = [(id)r1 sublayers];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (!r3) goto label_0x44a1c0;

label_0x44a150: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x44a160;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] name];
    r6 = [(id)r5 isEqualToString:@"di_live_pulse_ring"];
    if (!r6) goto label_0x44a190;
    r7 = [CAShapeLayer class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r7, @"di_live_pulse_ring");
    if ((r8 & 1)) goto label_0x44a1b4;
    goto label_0x44a194;
    if ((0 + 1) < r3) goto label_0x44a154;
    r9 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x60 count:16];
    if (r9) goto label_0x44a150;
    goto label_0x44a1b8;

label_0x44a1b8: ;
    goto label_0x44a1c4;

label_0x44a1c0: ;
    if (!arg1) goto label_0x44a1dc;
    r10 = DY_SDK_CALL(CGRectGetWidth, r2);
    if (d0 <= 12) goto label_0x44a1ec;

label_0x44a1dc: ;
    if (!0) goto label_0x44a414;
    r11 = [0 removeAllAnimations];
    r12 = [0 setHidden:1];
    goto label_0x44a414;

label_0x44a1ec: ;
    if (0) goto label_0x44a298;
    r13 = CAShapeLayer.layer;
    r14 = [(id)r13 setName:@"di_live_pulse_ring"];
    r15 = [UIColor clearColor];
    r16 = [(id)r15 CGColor];
    r17 = [(id)r13 setFillColor:r16];
    r18 = [UIColor colorWithRed:r16 green:v3 blue:v4 alpha:v5];
    r19 = [(id)r18 CGColor];
    r20 = [(id)r13 setStrokeColor:r19];
    r21 = [(id)r13 setLineWidth:r19];
    r22 = [(id)arg0 layer];
    r23 = [(id)r22 insertSublayer:r13 atIndex:0];
    r24 = [(id)r13 setHidden:0];
    r25 = [CATransaction begin];
    r26 = [CATransaction setDisableActions:1];
    r27 = [(id)r13 setFrame:CGRectMake(2, 0.0, 0.403922, 0.85)];
    r28 = [(id)r13 bounds];
    r29 = [UIBezierPath bezierPathWithOvalInRect:1];
    r30 = [(id)r29 CGPath];
    r31 = [(id)r13 setPath:r30];
    r32 = [CATransaction commit];
    r33 = [(id)r13 animationForKey:@"di_live_diffuse"];
    if (r33) goto label_0x44a414;
    r34 = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    r35 = [(id)r34 setFromValue:@(1.0)];
    r36 = [(id)r34 setToValue:@(1.24)];
    r37 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r38 = [(id)r37 setFromValue:@(0.72)];
    r39 = [(id)r37 setToValue:@(0.0)];
    r40 = [CAAnimationGroup animation];
    r41 = [NSArray arrayWithObjects:&local_0x50 count:2];
    r42 = [(id)r40 setAnimations:r41];
    r43 = [(id)r40 setDuration:r41];
    r44 = [(id)r40 setRepeatCount:r41];
    r45 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r46 = [(id)r40 setTimingFunction:r45];
    r47 = [(id)r40 setRemovedOnCompletion:0];
    r48 = [(id)r13 addAnimation:r40 forKey:@"di_live_diffuse"];
    if ((*stack_chk_guard) != kCAMediaTimingFunctionEaseOut) goto label_0x44a42c;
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
    r1 = [(id)arg1 CGContext];
    r2 = DY_SDK_CALL(CGRectInset, r1, arg1, v30, arg3);
    r3 = [UIBezierPath bezierPathWithRoundedRect:v30 cornerRadius:arg3];
    r4 = DY_SDK_CALL(CGContextSaveGState, r1, arg1, v30, arg3);
    r5 = [(id)r3 addClip];
    r6 = DY_SDK_CALL(CGColorSpaceCreateDeviceRGB, r5, arg1, v30, arg3);
    r7 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r8 = [(id)r7 CGColor];
    r9 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r10 = [(id)r9 CGColor];
    r11 = [NSArray arrayWithObjects:&local_0x48 count:2];
    r12 = DY_SDK_CALL(CGGradientCreateWithColors, r6, r11, &local_0x30, 2);
    r13 = DY_SDK_CALL(CGContextDrawLinearGradient, r1, r12, 0, 2);
    r14 = DY_SDK_CALL(CGGradientRelease, r12, r12, 0, 2);
    r15 = DY_SDK_CALL(CGColorSpaceRelease, r6, r12, 0, 2);
    r16 = DY_SDK_CALL(CGContextRestoreGState, r1, r12, 0, 2);
    r17 = [UIColor colorWithWhite:0 alpha:2];
    r18 = [(id)r17 setStroke];
    r19 = [(id)r3 setLineWidth:0];
    r20 = [(id)r3 stroke];
    r21 = [UIFont systemFontOfSize:0 weight:2];
    r22 = [UIColor whiteColor];
    r23 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x0 count:3];
    r24 = [@"LIVE" sizeWithAttributes:r23];
    r25 = [@"LIVE" drawAtPoint:r23 withAttributes:&local_0x0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x44a680;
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
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x44a780;
    r5 = [(id)r2 count];
    if (!r5) goto label_0x44a780;
    r6 = hook_or_fn_0x44a7ac(r2, r3, arg2, arg3);
    r7 = hook_or_fn_0x44a9f0(r2, r6, arg2, arg3);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setGradientColors:), arg2, arg3);
    if (!(r8 & 1)) goto label_0x44a714;
    r9 = [(id)arg0 performSelector:@selector(setGradientColors:) withObject:r7];

label_0x44a714: ;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setGradientLocations:));
    if (!(r10 & 1)) goto label_0x44a744;
    if (!(r6 & 1)) goto label_0x44a734;
    goto label_0x44a73c;

label_0x44a734: ;
    r11 = [(id)arg0 performSelector:@selector(setGradientLocations:) withObject:@[@(0.1435), @(0.3779), @(0.6071), @(0.831)]];

label_0x44a744: ;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setStartPoint:));
    if (!(r12 & 1)) goto label_0x44a760;
    r13 = [(id)arg0 setStartPoint:v2];

label_0x44a760: ;
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setEndPoint:));
    if (!(r14 & 1)) goto label_0x44a77c;
    r15 = [(id)arg0 setEndPoint:v2];

label_0x44a784: ;
    return arg0;
    goto label_0x44a794;

label_0x44a794: ;
    if (w1 != 1) goto label_0x44a7a8;
    r16 = DY_SDK_CALL(objc_begin_catch);
    r17 = DY_SDK_CALL(objc_end_catch, r16);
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
    r1 = [super initWithFrame:CGRectMake(largeMode, d1, d2, d3)];
    if (!r1) goto label_0x448c68;
    r1->_largeMode = largeMode;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r6 = [UIView new];
    r1->_pillView = r6;
    r7 = [r1->_pillView setBackgroundColor:r5];
    r8 = [r1->_pillView layer];
    r9 = [(id)r8 setCornerRadius:16];
    r10 = [r1->_pillView layer];
    r11 = [(id)r10 setCornerCurve:(*kCACornerCurveContinuous)];
    r12 = [r1->_pillView layer];
    r13 = [(id)r12 setBorderWidth:0.6];
    r14 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:v3];
    r15 = [(id)r14 CGColor];
    r16 = [r1->_pillView layer];
    r17 = [(id)r16 setBorderColor:r15];
    r18 = [UIColor blackColor];
    r19 = [(id)r18 CGColor];
    r20 = [r1->_pillView layer];
    r21 = [(id)r20 setShadowColor:r19];
    r22 = [r1->_pillView layer];
    r23 = [(id)r22 setShadowOpacity:r19];
    r24 = [r1->_pillView layer];
    r25 = [(id)r24 setShadowRadius:r19];
    r26 = [r1->_pillView layer];
    r27 = [(id)r26 setShadowOffset:r19];
    r28 = [(id)r1 addSubview:r1->_pillView];
    r29 = [UIView new];
    r1->_tailBigDot = r29;
    r30 = [r1->_tailBigDot setBackgroundColor:r5];
    r31 = [r1->_tailBigDot layer];
    r32 = [(id)r31 setCornerRadius:0.0];
    r33 = [UIColor blackColor];
    r34 = [(id)r33 CGColor];
    r35 = [r1->_tailBigDot layer];
    r36 = [(id)r35 setShadowColor:r34];
    r37 = [r1->_tailBigDot layer];
    r38 = [(id)r37 setShadowOpacity:r34];
    r39 = [r1->_tailBigDot layer];
    r40 = [(id)r39 setShadowRadius:r34];
    r41 = [r1->_tailBigDot layer];
    r42 = [(id)r41 setShadowOffset:r34];
    r43 = [(id)r1 addSubview:r1->_tailBigDot];
    r44 = [UIView new];
    r1->_tailSmallDot = r44;
    r45 = [r1->_tailSmallDot setBackgroundColor:r5];
    r46 = [r1->_tailSmallDot layer];
    r47 = [(id)r46 setCornerRadius:0.0];
    r48 = [UIColor blackColor];
    r49 = [(id)r48 CGColor];
    r50 = [r1->_tailSmallDot layer];
    r51 = [(id)r50 setShadowColor:r49];
    r52 = [r1->_tailSmallDot layer];
    r53 = [(id)r52 setShadowOpacity:r49];
    r54 = [r1->_tailSmallDot layer];
    r55 = [(id)r54 setShadowRadius:r49];
    r56 = [r1->_tailSmallDot layer];
    r57 = [(id)r56 setShadowOffset:r49];
    r58 = [(id)r1 addSubview:r1->_tailSmallDot];
    if ((largeMode & 1)) goto label_0x448c64;
    r59 = [UILabel new];
    r1->_textLabel = r59;
    r60 = [r1->_textLabel setTextAlignment:1];
    r61 = [r1->_textLabel setLineBreakMode:4];
    r62 = [r1->_textLabel setNumberOfLines:1];
    r63 = [r1->_pillView addSubview:r1->_textLabel];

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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self largeMode];
    r5 = [self pillView];
    r6 = [(id)r5 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r7 = [self pillView];
    r8 = [(id)r7 layer];
    r9 = [(id)r8 setCornerRadius:0.5];
    r10 = [self largeMode];
    r11 = [self largeMode];
    r12 = [self largeMode];
    r13 = [self tailBigDot];
    r14 = [(id)r13 setFrame:CGRectMake(-0.35, 14, d2, d3)];
    r15 = [self tailSmallDot];
    r16 = [(id)r15 setFrame:CGRectMake(0.45, 14, d2, d3)];
    r17 = [self textLabel];
    if (!r17) goto label_0x448e1c;
    r18 = [self textLabel];
    r19 = [(id)r18 setFrame:CGRectMake(10, 0.0, d2, d3)];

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

// [0x448f1c..0x448f4c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
