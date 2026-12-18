// ============================================================================
//  DKTipsGlassState.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKTipsGlassState : NSObject
//  Layout    : Binary Class @ 0x889fa8 | Instance Size: 72 bytes
//  Members   : 10 ivars, 10 properties, 21 methods, 42 helper/hook funcs
//  Pref Keys : DYInsInnerNotiCorner, DYInsInnerNotiGlass, DYInsInnerNotiGlassClear, DYInsTipsGlass, DYInsTipsGlassClear
//  Class Refs: AFDSnackBar, AFDSnackBarCustomView, AWEFavoriteNoticeView, AWEInnerPushCommonView, AWEPlayInteractionSnackBar, CATransaction, DKGlassFlexView, NSArray (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4f4ed0..0x4f4f34]
DYVal hook_or_fn_0x4f4ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 configuration];
    if (!r1) goto label_0x4f4f1c;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7b, arg2, arg3);
    goto label_0x4f4f20;

label_0x4f4f1c: ;
    return 0;

label_0x4f4f20: ;
    return (DYVal)DYVal();
}

// [0x4f4f34..0x4f4fb8]
DYVal hook_or_fn_0x4f4f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x4f4fac;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7c, arg2, arg3);
    r2 = [(id)g_data_0x8919d8 removeObject:r1];
    r3 = [(id)r1 removeFromSuperview];
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7d, r1, arg3);
    if (!r4) goto label_0x4f4f90;
    r5 = [(id)arg0 setBackgroundColor:r4];

label_0x4f4f90: ;
    r6 = hook_or_fn_0x4f5440(arg0);
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7d, 0, 1);
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7c, 0, 1);

label_0x4f4fac: ;
    return arg0;
}

// [0x4f4fb8..0x4f4fe8]
DYVal hook_or_fn_0x4f4fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x4f4fe4;
    r1 = [(id)arg0 CGColor];
    r2 = DY_SDK_CALL(CGColorGetAlpha, r1, arg1, arg2, arg3);

label_0x4f4fe4: ;
    return v0;
}

// [0x4f4fe8..0x4f501c] // Refs: DKGlassFlexView
DYVal hook_or_fn_0x4f4fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [[DKGlassFlexView alloc] initWithEffect:0];
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setAlpha:1];
    r4 = [(id)r1 setAutoresizingMask:18];
    return r1;
}

// [0x4f501c..0x4f50d4] // Refs: NSNumber
DYVal hook_or_fn_0x4f501c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7e, arg2, arg3);
    if (r1) goto label_0x4f50c8;
    r2 = [(id)arg0 layer];
    r3 = [(id)r2 cornerRadius];
    r4 = [NSNumber numberWithDouble:d0];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7e, r4, 1);
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(cornerConfiguration), r4, 1);
    if (!(r6 & 1)) goto label_0x4f50c8;
    r7 = [(id)arg0 cornerConfiguration];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7f, r7, 1);

label_0x4f50c8: ;
    return arg0;
}

// [0x4f50d4..0x4f51a8]
DYVal hook_or_fn_0x4f50d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x4f5198;
    r1 = [(id)arg0 bounds];
    r2 = hook_or_fn_0x4f5248(r1, arg1, v30, arg3);
    r3 = [(id)arg0 frame];
    r4 = [(id)arg1 bounds];
    r5 = DY_SDK_CALL(CGRectEqualToRect, r4, arg1, v30, arg3);
    if ((r5 & 1)) goto label_0x4f5118;
    r6 = [(id)arg1 bounds];
    r7 = [(id)arg0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r8 = [(id)arg1 subviews];
    r9 = [(id)r8 firstObject];
    if (r9 == arg0) goto label_0x4f5158;
    r10 = [(id)arg1 insertSubview:arg0 atIndex:0];
    if ((r2 & 1)) goto label_0x4f5198;
    r11 = [(id)arg0 bounds];
    r12 = hook_or_fn_0x4f5248(r11, arg1, arg0, 0);
    if (!r12) goto label_0x4f5198;
    r13 = [(id)arg0 effect];
    if (!r13) goto label_0x4f5198;
    r14 = [(id)arg0 setEffect:0];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf83, 0, 1);
    return arg0;

label_0x4f5118: ;
label_0x4f5158: ;
label_0x4f5198: ;
    return (DYVal)DYVal();
}

// [0x4f51a8..0x4f5248]
DYVal hook_or_fn_0x4f51a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    if (!arg0) goto label_0x4f523c;
    r1 = [(id)arg0 bounds];
    r2 = hook_or_fn_0x4f5248(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f523c;
    r3 = [(id)arg0 effect];
    if (r3) goto label_0x4f5238;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf83, arg2, arg3);
    r5 = [(id)r4 boolValue];
    if ((r5 & 1)) goto label_0x4f523c;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf83, kCFBooleanTrue, 1);
    r7 = hook_or_fn_0x4f52fc(&local_0x8, 0x88bf83, kCFBooleanTrue, 1);

label_0x4f5238: ;
    return arg0;

label_0x4f523c: ;
    return (DYVal)DYVal();
}

// [0x4f5248..0x4f528c]
DYVal hook_or_fn_0x4f5248(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(CGRectGetWidth, arg0, arg1, arg2, arg3);
    if (d0 >= 8) goto label_0x4f5274;
    goto label_0x4f5284;
    r2 = DY_SDK_CALL(CGRectGetHeight, 0, arg1, arg2, arg3);

label_0x4f5284: ;
    return v0;

label_0x4f5274: ;
    return (DYVal)DYVal();
}

// [0x4f528c..0x4f52fc]
DYVal hook_or_fn_0x4f528c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [arg0[0x20] superview];
    if (!r1) goto label_0x4f52e8;
    r2 = hook_or_fn_0x4f4178(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4f52e8;
    if (g_data_0x8919f8) goto label_0x4f52d8;
    r3 = hook_or_fn_0x4f442c(arg0[0x20], arg1, arg2, arg3);

label_0x4f52d8: ;
    r4 = hook_or_fn_0x4f4404();
    r5 = [arg0[0x20] setOverrideUserInterfaceStyle:((r4 != 0) ? 0 : r3)];
    r6 = hook_or_fn_0x4f5348(arg0[0x20], r4, r3);

label_0x4f52e8: ;
    return DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], 0x88bf83, 0, 1);
}

// [0x4f52fc..0x4f5348] // Refs: UIView
DYVal hook_or_fn_0x4f52fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v5, v6;
    r1 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f532c;
    r2 = [UIView performWithoutAnimation:arg0];
    goto label_0x4f533c;

label_0x4f532c: ;
    r3 = [(id)v0 animateWithDuration:6 delay:arg0 options:0 animations:v5 completion:v6];

label_0x4f533c: ;
    return arg0;
}

// [0x4f5348..0x4f5418] // Refs: NSNumber, UIGlassEffect
DYVal hook_or_fn_0x4f5348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [UIGlassEffect effectWithStyle:arg1];
    r2 = hook_or_fn_0x4f5418(arg1, arg2, arg1, arg3);
    r3 = [(id)r1 setTintColor:r2];
    r4 = [(id)r1 setInteractive:1];
    r5 = [(id)arg0 setEffect:r1];
    r6 = [NSNumber numberWithBool:arg1];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf74, r6, 1);
    r8 = [NSNumber numberWithInteger:arg2];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf75, r8, 1);
    return r8;
}

// [0x4f5418..0x4f5440]
DYVal hook_or_fn_0x4f5418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x4f543c;
    r1 = hook_or_fn_0x02c874(arg1, arg1, arg2, arg3);
    return r1;
    return 0;

label_0x4f543c: ;
    return (DYVal)DYVal();
}

// [0x4f5440..0x4f54e8]
DYVal hook_or_fn_0x4f5440(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7e, arg2, arg3);
    if (!arg0) goto label_0x4f54d8;
    if (!r1) goto label_0x4f54d8;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setCornerConfiguration:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4f54b0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7f, arg2, arg3);
    r4 = [(id)arg0 setCornerConfiguration:r3];
    r5 = [(id)r1 doubleValue];
    r6 = [(id)arg0 layer];
    r7 = [(id)r6 setCornerRadius:d0];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7e, 0, 1);
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf7f, 0, 1);
    return arg0;

label_0x4f54b0: ;
label_0x4f54d8: ;
    return (DYVal)DYVal();
}

// [0x4f54e8..0x4f55ac] // GlobalBlock struct @ 0x751850
DYVal __global_block_invoke_0x4f54e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [(id)arg1 text];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4f552c;
    r3 = [(id)arg1 text];
    goto label_0x4f5550;

label_0x4f552c: ;
    r4 = [(id)arg1 attributedText];
    r5 = [(id)r4 string];
    r6 = hook_or_fn_0x4f41a0(r5);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88bf80);
    if (!r6) goto label_0x4f5584;
    r8 = hook_or_fn_0x4f4540(arg1, 0x88bf80);
    goto label_0x4f5598;

label_0x4f5584: ;
    if (!r7) goto label_0x4f5598;
    r9 = [(id)r7 boolValue];
    r10 = [(id)arg1 setHidden:r9];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88bf80, 0, 1);
    return arg1;

label_0x4f5550: ;
label_0x4f5598: ;
    return (DYVal)DYVal();
}

// [0x4f55ac..0x4f55f4] // GlobalBlock struct @ 0x751810
DYVal __global_block_invoke_0x4f55ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, 0x88bf80, arg2, arg3);
    if (!r1) goto label_0x4f55e4;
    r2 = [(id)r1 boolValue];
    r3 = [(id)arg1 setHidden:r2];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88bf80, 0, 1);
    return arg1;

label_0x4f55e4: ;
    return (DYVal)DYVal();
}

// [0x4f55f4..0x4f58f4] // Refs: CATransaction, NSArray, UIColor, UITraitUserInterfaceStyle
DYVal hook_or_fn_0x4f55f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v30;
    if (!arg0) goto label_0x4f58dc;
    r1 = hook_or_fn_0x4f4178(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x4f5628;
    if (!g_data_0x88bf82) goto label_0x4f58dc;

label_0x4f5628: ;
    if (!(v0 & 1)) goto label_0x4f578c;
    r2 = hook_or_fn_0x4f5944(arg0);
    if (!r2) goto label_0x4f58d8;
    r3 = [(id)g_data_0x8919e0 addObject:arg0];
    r4 = [(id)arg0 window];
    r5 = [(id)r4 windowScene];
    if (!r5) goto label_0x4f56e0;
    if (r5 == *0x8919f0) goto label_0x4f56e0;
    *0x8919f0 = /* weak */ r5;
    r6 = [UITraitUserInterfaceStyle class];
    r7 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r8 = [(id)r5 registerForTraitChanges:r7 withHandler:__global_block_0x4f6138];
    r9 = hook_or_fn_0x4f442c(arg0, r5, r7, __global_block_0x4f6138);
    r10 = [CATransaction begin];
    r11 = [CATransaction setDisableActions:1];
    r12 = [(id)r2 backgroundColor];
    r13 = hook_or_fn_0x4f4fb8(r12, r5, 1, __global_block_0x4f6138);
    r14 = DY_SDK_CALL(objc_getAssociatedObject, r2, 0x88bf73, 1, __global_block_0x4f6138);
    if (!r13) goto label_0x4f5798;
    if (r14) goto label_0x4f575c;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, r2, 0x88bf73, r12, 1);

label_0x4f575c: ;
    r16 = [UIColor clearColor];
    r17 = [(id)r2 setBackgroundColor:r16];
    g_data_0x88bf82 = 1;
    goto label_0x4f57a0;

label_0x4f578c: ;
    r18 = hook_or_fn_0x4f58f4(arg0);
    goto label_0x4f58dc;
    if (!r16) goto label_0x4f5820;

label_0x4f57a0: ;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, r2, 0x88bf81);
    if (r19) goto label_0x4f586c;
    r20 = [(id)r2 subviews];
    r21 = [(id)r20 firstObject];
    r22 = [UIVisualEffectView class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x4f5828;
    r24 = DY_SDK_CALL(objc_getAssociatedObject, r2, 0x88bf81);
    if (r21 == r24) goto label_0x4f5828;

label_0x4f5820: ;
    goto label_0x4f5884;

label_0x4f5828: ;
    r25 = hook_or_fn_0x4f4fe8();
    r26 = [(id)r25 setFlexSourceView:arg0];
    r27 = DY_SDK_CALL(objc_setAssociatedObject, r2, 0x88bf81, r25, 1);
    r28 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf72, r2, 0);
    r29 = [(id)g_data_0x8919d8 addObject:r25];
    g_data_0x88bf82 = 1;
    r30 = hook_or_fn_0x4f5af8(arg0, r25, r25, 0);
    r31 = hook_or_fn_0x4f5af8(r2, r25, r25, 0);
    r32 = hook_or_fn_0x4f50d4(r25, r2, r25, 0);
    r33 = hook_or_fn_0x4f5c6c(arg0, 0, r25, 0);
    r34 = hook_or_fn_0x4f45bc(r33, 0, r25, 0);
    r35 = hook_or_fn_0x4f4404(r33, 0, r25, 0);
    r36 = hook_or_fn_0x02c8b0(r2, r35, r9, 0);
    r37 = [CATransaction commit];
    if (!r25) goto label_0x4f58d4;
    r38 = hook_or_fn_0x4f5d48(r9, r35, r9, 0);
    r39 = hook_or_fn_0x4f51a8(r25, r35, r9, 0);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4f58f0;
    return arg0;

label_0x4f58f0: ;

label_0x4f56e0: ;
label_0x4f5798: ;
label_0x4f586c: ;
label_0x4f5884: ;
label_0x4f58d4: ;
label_0x4f58d8: ;
label_0x4f58dc: ;
    return (DYVal)DYVal();
}

// [0x4f58f4..0x4f5944]
DYVal hook_or_fn_0x4f58f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4f5c6c(arg0, 0, arg2, arg3);
    if (!r1) goto label_0x4f5924;
    r2 = hook_or_fn_0x4f4be8(r1, 0, arg2, arg3);

label_0x4f5924: ;
    r3 = hook_or_fn_0x4f6168(arg0);
    r4 = [(id)g_data_0x8919e0 removeObject:arg0];
    return r1;
}

// [0x4f5944..0x4f5af8]
DYVal hook_or_fn_0x4f5944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf72, arg2, arg3);
    r2 = [(id)r1 superview];
    if (r2 == arg0) goto label_0x4f5a70;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(containerView), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4f59d0;
    r4 = [(id)arg0 containerView];
    r5 = [(id)r4 superview];
    if (r5 == arg0) goto label_0x4f5aa4;
    r6 = [(id)arg0 subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r7) goto label_0x4f5a64;

label_0x4f59f8: ;
    if ((*v8) == @selector(cardActionDisabled)) goto label_0x4f5a08;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x4f5a08: ;
    r9 = [v8[0] isHidden];
    if ((r9 & 1)) goto label_0x4f5a50;
    r10 = [v8[0] backgroundColor];
    r11 = hook_or_fn_0x4f4fb8(r10);
    if (r11) goto label_0x4f5a7c;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf73);
    if (r12) goto label_0x4f5a80;
    if ((0 + 1) < r7) goto label_0x4f59fc;
    r13 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r13) goto label_0x4f59f8;
    goto label_0x4f5a88;
    goto label_0x4f5a88;
    if ((*stack_chk_guard) != v8) goto label_0x4f5af4;
    return r1;

label_0x4f5aa4: ;
    r14 = [(id)r1 backgroundColor];
    r15 = hook_or_fn_0x4f4fb8(r14);
    if (!(r15 & 1)) goto label_0x4f5ac8;
    goto label_0x4f5a84;

label_0x4f5ac8: ;
    r16 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bf73);
    if (!r16) goto label_0x4f59cc;
    goto label_0x4f5a88;

label_0x4f5af4: ;

label_0x4f59cc: ;
label_0x4f59d0: ;
label_0x4f59fc: ;
label_0x4f5a50: ;
label_0x4f5a64: ;
label_0x4f5a70: ;
label_0x4f5a7c: ;
label_0x4f5a80: ;
label_0x4f5a84: ;
label_0x4f5a88: ;
    return (DYVal)DYVal();
}

// [0x4f5af8..0x4f5c6c] // Keys: DYInsInnerNotiCorner | Refs: NSUserDefaults, UICornerConfiguration, UICornerRadius
DYVal hook_or_fn_0x4f5af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v2, v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x4f501c(arg0, arg1, v30, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf7e, v30, arg3);
    if (!r2) goto label_0x4f5b54;
    r3 = [(id)r2 doubleValue];
    if (d0 <= 0.0) goto label_0x4f5b54;
    r4 = [(id)r2 doubleValue];
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, 0x88bf7e, v30, arg3);
    r7 = [(id)arg0 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, 0x88bf7e, v30, arg3);
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 objectForKey:@"DYInsInnerNotiCorner"];
    if (!r10) goto label_0x4f5ba4;
    r11 = [(id)r10 integerValue];
    goto label_0x4f5ba8;

label_0x4f5ba4: ;

label_0x4f5ba8: ;
    r12 = [(id)arg0 layer];
    r13 = [(id)r12 setCornerRadius:(d0 * 0.5)];
    r14 = [UICornerRadius fixedRadius:v2];
    r15 = [UICornerConfiguration configurationWithUniformRadius:r14];
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(setCornerConfiguration:), r14);
    if (!(r16 & 1)) goto label_0x4f5c44;
    r17 = [(id)arg0 setCornerConfiguration:r15];

label_0x4f5c44: ;
    if (!arg1) goto label_0x4f5c58;
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, arg1, @selector(setCornerConfiguration:));
    if (!(r18 & 1)) goto label_0x4f5c58;
    r19 = [(id)arg1 setCornerConfiguration:r15];
    return arg0;

label_0x4f5b54: ;
label_0x4f5c58: ;
    return (DYVal)DYVal();
}

// [0x4f5c6c..0x4f5d48] // Refs: AWEInnerPushCommonView
DYVal hook_or_fn_0x4f5c6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4f5d2c;
    if (arg1 == 7) goto label_0x4f5d2c;
    if (g_data_0x88bd50) goto label_0x4f5cac;
    g_data_0x88bd50 = DY_SDK_CALL(objc_getClass, "AWEInnerPushCommonView");
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(objc_getClass, "AWEInnerPushCommonView"), v30, arg3);
    if (!(r1 & 1)) goto label_0x4f5cc8;
    goto label_0x4f5d2c;
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4f5d1c;

label_0x4f5ce4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4f5cf4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4f5c6c((*v8)[0], (arg1 + 1));
    if (r5) goto label_0x4f5d28;
    if ((0 + 1) < r3) goto label_0x4f5ce8;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4f5ce4;
    goto label_0x4f5d2c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4f5d44;
    return r2;

label_0x4f5d44: ;

label_0x4f5cac: ;
label_0x4f5cc8: ;
label_0x4f5ce8: ;
label_0x4f5cf4: ;
label_0x4f5d1c: ;
label_0x4f5d28: ;
label_0x4f5d2c: ;
    return (DYVal)DYVal();
}

// [0x4f5d48..0x4f5f1c]
DYVal hook_or_fn_0x4f5d48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x178, local_0x30, local_0x70, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x4f5f04;
    g_data_0x8919f8 = arg0;
    r1 = hook_or_fn_0x4f4178(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x4f5f04;
    r2 = hook_or_fn_0x4f4404(r1, v30, arg2, arg3);
    r3 = [(id)g_data_0x8919e8 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xc8) count:16];
    if (!r4) goto label_0x4f5df0;

label_0x4f5db4: ;

label_0x4f5db8: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f5dc8;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x4f5dc8: ;
    r6 = hook_or_fn_0x02c8b0(v8[0], r2, arg0);
    if ((0 + 1) < r4) goto label_0x4f5db8;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xc8) count:16];
    if (r7) goto label_0x4f5db4;
    r8 = [(id)g_data_0x8919e0 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x70 objects:&local_0x178 count:16];
    if (!r9) goto label_0x4f5e68;

label_0x4f5e20: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f5e30;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x4f5944((*v8)[0]);
    r12 = hook_or_fn_0x02c8b0(r11, r2, arg0);
    if ((0 + 1) < r9) goto label_0x4f5e24;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x70 objects:&local_0x178 count:16];
    if (r13) goto label_0x4f5e20;
    r14 = [(id)g_data_0x8919d8 allObjects];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x30 objects:&local_0xf8 count:16];
    if (!r15) goto label_0x4f5ed4;

label_0x4f5e98: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f5ea8;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x4f5ea8: ;
    r17 = hook_or_fn_0x4f5f1c(v8[0], r2, arg0);
    if ((r17 & 1)) goto label_0x4f5edc;
    if ((0 + 1) < r15) goto label_0x4f5e9c;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x30 objects:&local_0xf8 count:16];
    if (r18) goto label_0x4f5e98;
    goto label_0x4f5f04;
    r19 = hook_or_fn_0x4f52fc(&local_0x0, r2, &local_0x30, &local_0xf8);
    if ((*stack_chk_guard) != &hook_or_fn_0x4f6090) goto label_0x4f5f18;
    return r19;

label_0x4f5f18: ;

label_0x4f5df0: ;
label_0x4f5e24: ;
label_0x4f5e30: ;
label_0x4f5e68: ;
label_0x4f5e9c: ;
label_0x4f5ed4: ;
label_0x4f5edc: ;
label_0x4f5f04: ;
    return (DYVal)DYVal();
}

// [0x4f5f1c..0x4f6090] // Refs: UIGlassEffect
DYVal hook_or_fn_0x4f5f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = [(id)arg0 overrideUserInterfaceStyle];
    if (r1 != ((arg1 != 0) ? 0 : arg2)) goto label_0x4f6038;
    r2 = [(id)arg0 effect];
    r3 = [UIGlassEffect class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x4f6040;
    r5 = [(id)arg0 effect];
    if (!r5) goto label_0x4f6044;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf74, arg2, v30);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf75, arg2, v30);
    if (!r6) goto label_0x4f6060;
    r8 = [(id)r6 boolValue];
    if (arg1 != r8) goto label_0x4f6064;
    if (!r7) goto label_0x4f6064;
    r9 = [(id)r7 integerValue];
    if (r9 != arg2) goto label_0x4f6064;
    r10 = [(id)r5 isInteractive];
    if (!r10) goto label_0x4f6064;
    r11 = hook_or_fn_0x4f5418(arg1, arg2, arg2, v30);
    r12 = [(id)r5 tintColor];
    if (r12 == r11) goto label_0x4f6080;
    r13 = [(id)r5 tintColor];
    r14 = [(id)r13 isEqual:r11];
    goto label_0x4f6084;

label_0x4f6038: ;
    goto label_0x4f6070;

label_0x4f6044: ;
    r15 = [(id)arg0 effect];
    goto label_0x4f606c;

label_0x4f6060: ;
    return 1;

label_0x4f6080: ;
    goto label_0x4f6064;

label_0x4f6040: ;
label_0x4f6064: ;
label_0x4f606c: ;
label_0x4f6070: ;
label_0x4f6084: ;
    return (DYVal)DYVal();
}

// [0x4f6090..0x4f6138]
DYVal hook_or_fn_0x4f6090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x8919d8 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4f6120;

label_0x4f60c8: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f60d8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] setOverrideUserInterfaceStyle:((arg0[0x28] != 0) ? 0 : arg0[0x20])];
    r5 = [(*v8)[0] effect];
    if (!r5) goto label_0x4f610c;
    r6 = hook_or_fn_0x4f5f1c((*v8)[0], arg0[0x28], arg0[0x20]);
    if (!r6) goto label_0x4f610c;
    r7 = hook_or_fn_0x4f5348((*v8)[0], arg0[0x28], arg0[0x20]);
    if ((0 + 1) < r2) goto label_0x4f60cc;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x4f60c8;
    if ((*stack_chk_guard) != arg0[0x28]) goto label_0x4f6134;
    return r1;

label_0x4f6134: ;

label_0x4f60cc: ;
label_0x4f60d8: ;
label_0x4f610c: ;
label_0x4f6120: ;
    return (DYVal)DYVal();
}

// [0x4f6138..0x4f6168] // GlobalBlock struct @ 0x751830
DYVal __global_block_invoke_0x4f6138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 traitCollection];
    r2 = [(id)r1 userInterfaceStyle];
    r3 = hook_or_fn_0x4f5d48(r2, arg1, arg2, arg3);
    return r1;
}

// [0x4f6168..0x4f6230]
DYVal hook_or_fn_0x4f6168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = hook_or_fn_0x4f5944(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4f6220;
    r2 = hook_or_fn_0x02cba4(r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bf81, arg2, arg3);
    r4 = [(id)g_data_0x8919d8 removeObject:r3];
    r5 = [(id)r3 removeFromSuperview];
    r6 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88bf73, r3, arg3);
    if (!r6) goto label_0x4f61e8;
    r7 = [(id)r1 setBackgroundColor:r6];

label_0x4f61e8: ;
    r8 = hook_or_fn_0x4f5440(r1);
    r9 = hook_or_fn_0x4f5440(arg0);
    r10 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bf73, 0, 1);
    r11 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bf81, 0, 1);
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf72, 0, 0);
    return arg0;

label_0x4f6220: ;
    return (DYVal)DYVal();
}

// [0x4f6230..0x4f628c] // GlobalBlock struct @ 0x751770 | Keys: DYInsInnerNotiCorner
DYVal __global_block_invoke_0x4f6230(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c420c(@"DYInsInnerNotiCorner", @"通知圆角", @"左侧为抖音默认圆角，右侧为胶囊圆角", 100);
    r2 = hook_or_fn_0x4c30b8(r1, @"通知圆角", @"左侧为抖音默认圆角，右侧为胶囊圆角", 100);
    return r1;
}

// [0x4f628c..0x4f62ac] // GlobalBlock struct @ 0x7517b0
DYVal __global_block_invoke_0x4f628c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4f62a4;
    return hook_or_fn_0x4f62ac(r1, 26, 0, 0);

label_0x4f62a4: ;
    return v0;
}

// [0x4f62ac..0x4f6468]
DYVal hook_or_fn_0x4f62ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x108, local_0x188, local_0x208, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x4f4178(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4f638c;
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f6450;
    r3 = [(id)g_data_0x8919e0 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:&local_0x188 count:16];
    if (!r4) goto label_0x4f632c;

label_0x4f62fc: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f630c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x4f55f4((*v8)[0]);
    if ((0 + 1) < r4) goto label_0x4f6300;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:&local_0x188 count:16];
    if (r7) goto label_0x4f62fc;
    r8 = [(id)g_data_0x8919e8 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x108 count:16];
    if (!r9) goto label_0x4f6384;

label_0x4f6354: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f6364;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x4f45bc((*v8)[0]);
    if ((0 + 1) < r9) goto label_0x4f6358;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x108 count:16];
    if (r12) goto label_0x4f6354;
    goto label_0x4f6450;
    r13 = [(id)g_data_0x8919e8 allObjects];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xb8) count:16];
    if (!r14) goto label_0x4f63e4;

label_0x4f63b4: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f63c4;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = hook_or_fn_0x4f4be8((*v8)[0]);
    if ((0 + 1) < r14) goto label_0x4f63b8;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xb8) count:16];
    if (r17) goto label_0x4f63b4;
    r18 = [(id)g_data_0x8919e0 allObjects];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x80 objects:&local_0x208 count:16];
    if (!r19) goto label_0x4f6444;

label_0x4f6410: ;
    if ((*v8) == (*(*v8))) goto label_0x4f6420;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x4f6420: ;
    r21 = hook_or_fn_0x4f6168(v8[0]);
    if ((0 + 1) < r19) goto label_0x4f6414;
    r22 = [(id)r18 countByEnumeratingWithState:&local_0x80 objects:&local_0x208 count:16];
    if (r22) goto label_0x4f6410;
    r23 = [(id)g_data_0x8919e0 removeAllObjects];
    if ((*stack_chk_guard) != v8) goto label_0x4f6464;
    return r23;

label_0x4f6464: ;

label_0x4f6300: ;
label_0x4f630c: ;
label_0x4f632c: ;
label_0x4f6358: ;
label_0x4f6364: ;
label_0x4f6384: ;
label_0x4f638c: ;
label_0x4f63b8: ;
label_0x4f63c4: ;
label_0x4f63e4: ;
label_0x4f6414: ;
label_0x4f6444: ;
label_0x4f6450: ;
    return (DYVal)DYVal();
}

// [0x4f6468..0x4f64c0] // GlobalBlock struct @ 0x751710 | Keys: DYInsInnerNotiGlass, DYInsInnerNotiGlassClear
DYVal __global_block_invoke_0x4f6468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsInnerNotiGlass", @"DYInsInnerNotiGlassClear", @"消息通知液态玻璃", __global_block_0x4f64c0);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsInnerNotiGlassClear", @"消息通知液态玻璃", __global_block_0x4f64c0);
    return r1;
}

// [0x4f64c0..0x4f64f4] // GlobalBlock struct @ 0x751730 | Refs: NSThread
DYVal __global_block_invoke_0x4f64c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x4f64e0;
    return __global_block_invoke_0x4f64f4(r1, arg1, arg2, arg3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4f64f4, arg2, arg3);

label_0x4f64e0: ;
    return (DYVal)DYVal();
}

// [0x4f64f4..0x4f655c] // GlobalBlock struct @ 0x751750 | Refs: UIScreen
DYVal __global_block_invoke_0x4f64f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4f6554;
    if (g_data_0x8919f8) goto label_0x4f6548;
    r2 = UIScreen.mainScreen;
    r3 = [(id)r2 traitCollection];
    r4 = [(id)r3 userInterfaceStyle];

label_0x4f6548: ;
    r5 = hook_or_fn_0x4f5d48(r4);
    r6 = hook_or_fn_0x4f62ac(r5);

label_0x4f6554: ;
    return hook_or_fn_0x4b5278();
}

// [0x4f675c..0x4f6794]
DYVal hook_or_fn_0x4f675c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891a98)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f678c;
    return hook_or_fn_0x4f68e4(arg0, 26, 0, 0);

label_0x4f678c: ;
    return v0;
}

// [0x4f6794..0x4f67cc]
DYVal hook_or_fn_0x4f6794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891aa0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f67c4;
    return hook_or_fn_0x4f68e4(arg0, 26, 0, 0);

label_0x4f67c4: ;
    return v0;
}

// [0x4f67cc..0x4f6824] // Refs: AFDSnackBar
DYVal hook_or_fn_0x4f67cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x891ab0)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 superview];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(NSClassFromString, @"AFDSnackBar"), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4f6818;
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x4f6818;
    r5 = hook_or_fn_0x4f68e4(r2, 26, 0, 0);

label_0x4f6818: ;
    return r2;
}

// [0x4f6824..0x4f685c]
DYVal hook_or_fn_0x4f6824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891ac0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f6854;
    return hook_or_fn_0x4f68e4(arg0, 26, 0, 0);

label_0x4f6854: ;
    return v0;
}

// [0x4f685c..0x4f68ac]
DYVal hook_or_fn_0x4f685c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x891ac8)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x4f68a4;
    r3 = hook_or_fn_0x038560(r2, 26, 0, 0);
    if (!r3) goto label_0x4f68a4;
    return hook_or_fn_0x4f68e4(arg0, 26, 0, 0);

label_0x4f68a4: ;
    return v0;
}

// [0x4f68ac..0x4f68e4]
DYVal hook_or_fn_0x4f68ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891ad0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f68dc;
    return hook_or_fn_0x4f68e4(arg0, 26, 0, 0);

label_0x4f68dc: ;
    return v0;
}

// [0x4f68e4..0x4f7090] // Keys: DYInsTipsGlass, DYInsTipsGlassClear | Refs: AFDSnackBar, AFDSnackBarCustomView, AWEFavoriteNoticeView, AWEPlayInteractionSnackBar
DYVal hook_or_fn_0x4f68e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118;
    DYVal local_0x10;
    DYVal stack_chk_guard, v0, v2, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x4f6b20;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AFDSnackBar"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4f6988;
    r2 = [(id)arg0 delegate];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(NSClassFromString, @"AWEFavoriteNoticeView"), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4f69ec;
    r4 = [(id)arg0 bodyView];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AFDSnackBarCustomView"), arg2, arg3);
    if (!(r5 & 1)) goto label_0x4f6a70;
    r6 = [(id)arg0 bodyView];
    goto label_0x4f6a74;

label_0x4f6988: ;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionSnackBar"));
    if (!(r7 & 1)) goto label_0x4f69f4;
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(snakeBarConfig));
    if (!(r8 & 1)) goto label_0x4f69fc;
    r9 = [(id)arg0 snakeBarConfig];
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, @selector(identifier));
    if (!(r10 & 1)) goto label_0x4f6a04;
    r11 = [(id)r9 identifier];
    goto label_0x4f6a08;

label_0x4f69ec: ;
    goto label_0x4f6a6c;

label_0x4f69f4: ;
    goto label_0x4f6a7c;

label_0x4f69fc: ;
    goto label_0x4f6a0c;

label_0x4f6a04: ;

label_0x4f6a0c: ;
    r12 = [NSString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x4f6a54;
    r14 = [0 rangeOfString:@"favorite" options:1];
    if (r14 != 9223372036854775807) goto label_0x4f6a60;
    r15 = [0 rangeOfString:@"collect" options:1];
    if (r15 != 9223372036854775807) goto label_0x4f6a60;
    r16 = hook_or_fn_0x4f7090(arg0, 0, @"collect", 1);
    if (!(r16 & 1)) goto label_0x4f6a68;

label_0x4f6a60: ;
    goto label_0x4f6a78;

label_0x4f6a68: ;

label_0x4f6a6c: ;

label_0x4f6a70: ;

label_0x4f6a74: ;
    if (!0) goto label_0x4f6a98;
    r17 = [(id)g_data_0x891a80 addObject:arg0];
    goto label_0x4f6a9c;

label_0x4f6a98: ;
    r18 = [(id)v0 removeObject:v2];

label_0x4f6a9c: ;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf85);
    if (!r19) goto label_0x4f6ae8;
    r20 = [(id)r19 plate];
    if (r20 == 0) goto label_0x4f6ae8;
    r21 = hook_or_fn_0x4f7178(arg0, 0x88bf85);

label_0x4f6ae8: ;
    r22 = hook_or_fn_0x02b0e4();
    if (!r22) goto label_0x4f6b10;
    r23 = DKPrefBool(@"DYInsTipsGlass");
    if (!0) goto label_0x4f6b10;
    if (!r23) goto label_0x4f6b10;
    r24 = [0 bounds];
    r25 = DY_SDK_CALL(CGRectIsEmpty, r24);
    if (!r25) goto label_0x4f6b40;

label_0x4f6b10: ;
    r26 = hook_or_fn_0x4f7178(arg0);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4f708c;
    return v30;

label_0x4f6b40: ;
    r27 = [(id)arg0 window];
    r28 = [(id)r27 windowScene];
    if (!r28) goto label_0x4f6bc8;
    r29 = [(id)g_data_0x891a88 containsObject:r28];
    if ((r29 & 1)) goto label_0x4f6bc8;
    r30 = [(id)g_data_0x891a88 addObject:r28];
    r31 = [UITraitUserInterfaceStyle class];
    r32 = [NSArray arrayWithObjects:&local_0x10 count:1];
    r33 = [(id)r28 registerForTraitChanges:r32 withHandler:__global_block_0x4f7314];

label_0x4f6bc8: ;
    r34 = [(id)r28 traitCollection];
    r35 = [(id)r34 userInterfaceStyle];
    if (r35) goto label_0x4f6bfc;
    r36 = [(id)arg0 traitCollection];
    r37 = [(id)r36 userInterfaceStyle];

label_0x4f6bfc: ;
    r38 = DKPrefBool(@"DYInsTipsGlassClear");
    if (0) goto label_0x4f6d10;
    r39 = [DKTipsGlassState new];
    r40 = [(id)r39 setPlate:0];
    r41 = [(id)arg0 backgroundColor];
    r42 = [(id)r39 setHostColor:r41];
    r43 = [0 backgroundColor];
    r44 = [(id)r39 setPlateColor:r43];
    r45 = [(id)arg0 isOpaque];
    r46 = [(id)r39 setHostOpaque:r45];
    r47 = [0 isOpaque];
    r48 = [(id)r39 setPlateOpaque:r47];
    r49 = [0 layer];
    r50 = [(id)r49 borderWidth];
    r51 = [(id)r39 setBorderWidth:d0];
    r52 = [0 bounds];
    r53 = [[DKGlassFlexView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r54 = [(id)r39 setGlass:r53];
    r55 = [(id)r39 glass];
    r56 = [(id)r55 setUserInteractionEnabled:0];
    r57 = [(id)r39 glass];
    r58 = [(id)r57 setFlexSourceView:arg0];
    r59 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf85, r39, 1);

label_0x4f6d10: ;
    r60 = [CATransaction begin];
    r61 = [CATransaction setDisableActions:1];
    r62 = [(id)arg0 backgroundColor];
    r63 = [UIColor clearColor];
    r64 = [(id)r62 isEqual:r63];
    if ((r64 & 1)) goto label_0x4f6d7c;
    r65 = [(id)arg0 backgroundColor];
    r66 = [(id)r39 setHostColor:r65];

label_0x4f6d7c: ;
    r67 = [0 backgroundColor];
    r68 = [UIColor clearColor];
    r69 = [(id)r67 isEqual:r68];
    if ((r69 & 1)) goto label_0x4f6dd0;
    r70 = [0 backgroundColor];
    r71 = [(id)r39 setPlateColor:r70];

label_0x4f6dd0: ;
    r72 = [0 layer];
    r73 = [(id)r72 borderWidth];
    if (d8 == 0.0) goto label_0x4f6e10;
    r74 = [0 layer];
    r75 = [(id)r74 borderWidth];
    r76 = [(id)r39 setBorderWidth:d0];

label_0x4f6e10: ;
    r77 = [UIColor clearColor];
    r78 = [(id)arg0 setBackgroundColor:r77];
    r79 = [UIColor clearColor];
    r80 = [0 setBackgroundColor:r79];
    r81 = [(id)arg0 setOpaque:0];
    r82 = [0 setOpaque:0];
    r83 = [0 layer];
    r84 = [(id)r83 setBorderWidth:0.0];
    r85 = [0 subviews];
    r86 = [(id)r85 firstObject];
    r87 = [(id)r39 glass];
    if (r86 == r87) goto label_0x4f6ed0;
    r88 = [(id)r39 glass];
    r89 = [0 insertSubview:r88 atIndex:0];

label_0x4f6ed0: ;
    r90 = [(id)r39 glass];
    r91 = [(id)r90 frame];
    r92 = [0 bounds];
    r93 = DY_SDK_CALL(CGRectEqualToRect, r92);
    if ((r93 & 1)) goto label_0x4f6f1c;
    r94 = [0 bounds];
    r95 = [(id)r39 glass];
    r96 = [(id)r95 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x4f6f1c: ;
    r97 = [0 layer];
    r98 = [(id)r97 cornerRadius];
    if (!0) goto label_0x4f6f48;
    r99 = [(id)r39 radius];
    if (d0 == d8) goto label_0x4f6fa8;
    r100 = [(id)r39 setRadius:v2];
    r101 = [UICornerRadius fixedRadius:v2];
    r102 = [UICornerConfiguration configurationWithUniformRadius:r101];
    r103 = [(id)r39 glass];
    r104 = [(id)r103 setCornerConfiguration:r102];
    if (!0) goto label_0x4f6fc8;

label_0x4f6fa8: ;
    r105 = [(id)r39 clear];
    if (r38 != r105) goto label_0x4f6fc8;
    r106 = [(id)r39 style];
    if (r106 == ((r37 hi 1) ? r37 : (0 + 1))) goto label_0x4f7064;

label_0x4f6fc8: ;
    r107 = [(id)r39 setClear:r38];
    r108 = [(id)r39 setStyle:((r37 hi 1) ? r37 : (0 + 1))];
    r109 = [(id)r39 glass];
    r110 = [(id)r109 setOverrideUserInterfaceStyle:((r38 != 0) ? 0 : ((r37 hi 1) ? r37 : (0 + 1)))];
    r111 = [UIGlassEffect effectWithStyle:r38];
    if (!r38) goto label_0x4f703c;
    r112 = hook_or_fn_0x02c874(((r37 hi 1) ? r37 : (0 + 1)), r38);
    r113 = [(id)r111 setTintColor:r112];
    r114 = [(id)r111 setInteractive:1];
    r115 = [(id)r39 glass];
    r116 = [(id)r115 setEffect:r111];

label_0x4f7064: ;
    r117 = hook_or_fn_0x02c8b0(0, r38, ((r37 hi 1) ? r37 : (0 + 1)));
    r118 = [CATransaction commit];
    goto label_0x4f6b18;

label_0x4f708c: ;

label_0x4f6a08: ;
label_0x4f6a54: ;
label_0x4f6a78: ;
label_0x4f6a7c: ;
label_0x4f6b18: ;
label_0x4f6b20: ;
label_0x4f6f48: ;
label_0x4f703c: ;
    return (DYVal)DYVal();
}

// [0x4f7090..0x4f7178] // Refs: UILabel
DYVal hook_or_fn_0x4f7090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4f715c;
    if (arg1 hi 5) goto label_0x4f715c;
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x4f7104;
    r3 = [(id)arg0 text];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x4f7100;
    r5 = [(id)r3 containsString:@"收藏"];
    if (!(r5 & 1)) goto label_0x4f7100;
    goto label_0x4f715c;
    r6 = [(id)arg0 subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x4f7154;

label_0x4f7120: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4f7130;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x4f7090((*v8)[0], (arg1 + 1));
    if ((r9 & 1)) goto label_0x4f70f4;
    if ((0 + 1) < r7) goto label_0x4f7124;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x4f7120;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4f7174;
    return 0;

label_0x4f7174: ;

label_0x4f70f4: ;
label_0x4f7100: ;
label_0x4f7104: ;
label_0x4f7124: ;
label_0x4f7130: ;
label_0x4f7154: ;
label_0x4f715c: ;
    return (DYVal)DYVal();
}

// [0x4f7178..0x4f7314] // Refs: UIColor
DYVal hook_or_fn_0x4f7178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    double d0 = 0.0, d8 = 0.0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf85, arg2, arg3);
    if (!r1) goto label_0x4f7304;
    r2 = [(id)r1 plate];
    r3 = [(id)r1 glass];
    r4 = [(id)r3 removeFromSuperview];
    r5 = hook_or_fn_0x02cba4(r2, 0x88bf85, arg2, arg3);
    r6 = [(id)arg0 backgroundColor];
    r7 = [UIColor clearColor];
    r8 = [(id)r6 isEqual:r7];
    if (!r8) goto label_0x4f7230;
    r9 = [(id)r1 hostColor];
    r10 = [(id)arg0 setBackgroundColor:r9];

label_0x4f7230: ;
    r11 = [(id)r2 backgroundColor];
    r12 = [UIColor clearColor];
    r13 = [(id)r11 isEqual:r12];
    if (!r13) goto label_0x4f727c;
    r14 = [(id)r1 plateColor];
    r15 = [(id)r2 setBackgroundColor:r14];
    r16 = [(id)arg0 isOpaque];
    if ((r16 & 1)) goto label_0x4f7294;
    r17 = [(id)r1 hostOpaque];
    r18 = [(id)arg0 setOpaque:r17];

label_0x4f7294: ;
    r19 = [(id)r2 isOpaque];
    if ((r19 & 1)) goto label_0x4f72b0;
    r20 = [(id)r1 plateOpaque];
    r21 = [(id)r2 setOpaque:r20];

label_0x4f72b0: ;
    r22 = [(id)r2 layer];
    r23 = [(id)r22 borderWidth];
    if (d8 != 0.0) goto label_0x4f72f4;
    r24 = [(id)r1 borderWidth];
    r25 = [(id)r2 layer];
    r26 = [(id)r25 setBorderWidth:d0];

label_0x4f72f4: ;
    r27 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf85, 0, 1);
    return arg0;

label_0x4f727c: ;
label_0x4f7304: ;
    return (DYVal)DYVal();
}

// [0x4f7314..0x4f7318] // GlobalBlock struct @ 0x7518f0
DYVal __global_block_invoke_0x4f7314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4f7318(arg0, arg1, arg2, arg3);
}

// [0x4f7318..0x4f73cc] // Refs: NSThread
DYVal hook_or_fn_0x4f7318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4f73ac;
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4f739c;
    r3 = [(id)g_data_0x891a80 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x4f7398;

label_0x4f736c: ;
    if ((*v8) == g_data_0x891000) goto label_0x4f737c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x4f68e4((*v8)[0]);
    if ((0 + 1) < r4) goto label_0x4f7370;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x4f736c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4f73c8;
    return r3;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4f73c8;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4f73cc, &local_0x0, &local_0x48);

label_0x4f73c8: ;

label_0x4f7370: ;
label_0x4f737c: ;
label_0x4f7398: ;
label_0x4f739c: ;
label_0x4f73ac: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKTipsGlassState

@implementation DKTipsGlassState

// [0x4f655c..0x4f6570]
- (id)plate {
    return self->_plate;
}

// [0x4f6570..0x4f6574]
- (void)setPlate:(id)plate {
    self->_plate = plate;
    return;
}

// [0x4f6574..0x4f6578]
- (id)glass {
    return self->_glass;
}

// [0x4f6578..0x4f6594]
- (void)setGlass:(id)glass {
    self->_glass = glass;
    return;
}

// [0x4f6594..0x4f6598]
- (id)hostColor {
    return self->_hostColor;
}

// [0x4f6598..0x4f65b4]
- (void)setHostColor:(id)hostColor {
    self->_hostColor = hostColor;
    return;
}

// [0x4f65b4..0x4f65b8]
- (id)plateColor {
    return self->_plateColor;
}

// [0x4f65b8..0x4f65d4]
- (void)setPlateColor:(id)plateColor {
    self->_plateColor = plateColor;
    return;
}

// [0x4f65d4..0x4f65d8]
- (BOOL)hostOpaque {
    return self->_hostOpaque;
}

// [0x4f65d8..0x4f65dc]
- (void)setHostOpaque:(BOOL)hostOpaque {
    self->_hostOpaque = hostOpaque;
    return;
}

// [0x4f65dc..0x4f65e0]
- (BOOL)plateOpaque {
    return self->_plateOpaque;
}

// [0x4f65e0..0x4f65e4]
- (void)setPlateOpaque:(BOOL)plateOpaque {
    self->_plateOpaque = plateOpaque;
    return;
}

// [0x4f65e4..0x4f65e8]
- (double)borderWidth {
    return self->_borderWidth;
}

// [0x4f65e8..0x4f65ec]
- (void)setBorderWidth:(double)borderWidth {
    self->_borderWidth = borderWidth;
    return;
}

// [0x4f65ec..0x4f65f0]
- (double)radius {
    return self->_radius;
}

// [0x4f65f0..0x4f65f4]
- (void)setRadius:(double)radius {
    self->_radius = radius;
    return;
}

// [0x4f65f4..0x4f65f8]
- (BOOL)clear {
    return self->_clear;
}

// [0x4f65f8..0x4f65fc]
- (void)setClear:(BOOL)clear {
    self->_clear = clear;
    return;
}

// [0x4f65fc..0x4f6600]
- (NSInteger)style {
    return self->_style;
}

// [0x4f6600..0x4f6604]
- (void)setStyle:(NSInteger)style {
    self->_style = style;
    return;
}

// [0x4f6604..0x4f6628]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
