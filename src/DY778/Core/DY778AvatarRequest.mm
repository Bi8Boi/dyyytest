// ============================================================================
//  DY778AvatarRequest.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778AvatarRequest : NSObject
//  Layout    : Binary Class @ 0x883c98 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 7 methods, 54 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged, DYInsCommentGlass, DYInsCommentGlassAlpha, DYInsCommentGlassClear, DYInsCommentGlassCustom, DYInsCommentGlassTheme
//  Class Refs: AWEUserService, CATransaction, NSCharacterSet, NSData, NSMutableArray, NSMutableSet, NSNotificationCenter, NSNumber (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x20ff1c..0x20ffc4] // Refs: UIView
DYVal hook_or_fn_0x20ff1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [arg0[0x20] superview];
    if (!r1) goto label_0x20ff94;
    r2 = hook_or_fn_0x20de44(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x20ff94;
    if (g_data_0x88e0b8) goto label_0x20ff68;
    r3 = hook_or_fn_0x20fd64(arg0[0x20], arg1, arg2, arg3);

label_0x20ff68: ;
    r4 = hook_or_fn_0x20fe20();
    r5 = hook_or_fn_0x210088(arg0[0x20], r4, r3);
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], 0x88be32, 0, 1);
    r7 = hook_or_fn_0x20df7c(r6, 0x88be32, 0, 1);
    if (!(r7 & 1)) goto label_0x20ffa8;
    return r7;

label_0x20ff94: ;
    return DY_SDK_CALL(objc_setAssociatedObject, arg0[0x20], 0x88be32, 0, 1);
    return [UIView performWithoutAnimation:__global_block_0x2102d8];

label_0x20ffa8: ;
    return (DYVal)DYVal();
}

// [0x20ffc4..0x210084] // Refs: UIView
DYVal hook_or_fn_0x20ffc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x20fff8;
    r2 = [UIView performWithoutAnimation:arg1];
    goto label_0x210074;

label_0x20fff8: ;
    r3 = [(id)arg0 transitionCoordinator];
    if (!r3) goto label_0x21005c;
    r4 = [(id)r3 isAnimated];
    if (!r4) goto label_0x21005c;
    r5 = [(id)r3 animateAlongsideTransition:&local_0x8 completion:0];
    if ((r5 & 1)) goto label_0x210070;
    r6 = [UIView animateWithDuration:6 delay:arg1 options:0 animations:v5 completion:v6];
    return arg0;

label_0x21005c: ;
label_0x210070: ;
label_0x210074: ;
    return (DYVal)DYVal();
}

// [0x210084..0x210088]
DYVal hook_or_fn_0x210084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x210088..0x2102d8] // Refs: NSNumber, UIColor, UIGlassEffect
DYVal hook_or_fn_0x210088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v2, v3, v30, v4, v5, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x210314(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x210380(r1, arg1, arg2, v30);
    if ((r2 - 1) < 2) goto label_0x2100e0;
    r3 = hook_or_fn_0x45bcdc(r2, arg1, r2, v30);

label_0x2100e0: ;
    r4 = [(id)arg0 setOverrideUserInterfaceStyle:v2];
    if (arg1 != 3) goto label_0x21010c;
    if ((d8 / d9) hi 0.01) goto label_0x21010c;
    goto label_0x210158;

label_0x21010c: ;
    r5 = [UIGlassEffect effectWithStyle:(v8 == 2)];
    r6 = hook_or_fn_0x2103a4(arg1, arg2, (v8 == 2));
    r7 = [(id)r5 setTintColor:r6];
    r8 = [(id)r5 setInteractive:1];
    r9 = [(id)arg0 setEffect:r5];
    if (arg1 != 3) goto label_0x210218;
    if (d8 ls 0.01) goto label_0x210218;
    if (d8 <= 0.35) goto label_0x2101a4;
    r10 = [(id)arg0 setAlpha:(d8 / 0.35)];
    r11 = [UIColor clearColor];
    r12 = [(id)arg0 setBackgroundColor:r11];
    if (arg2 != 2) goto label_0x2102c0;
    r13 = [UIColor colorWithRed:r11 green:v3 blue:v4 alpha:v5];
    goto label_0x210248;
    r14 = [(id)arg0 setAlpha:1];
    r15 = [UIColor clearColor];
    r16 = [(id)arg0 setBackgroundColor:r15];
    r17 = [UIColor clearColor];
    r18 = [(id)arg0 contentView];
    r19 = [(id)r18 setBackgroundColor:r17];
    r20 = [NSNumber numberWithInteger:arg1];
    r21 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be2d, r20, 1);
    r22 = [NSNumber numberWithInteger:r1];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be31, r22, 1);
    return arg0;

label_0x2102c0: ;
    r24 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x210248;

label_0x210158: ;
label_0x2101a4: ;
label_0x210218: ;
label_0x210248: ;
    return (DYVal)DYVal();
}

// [0x2102d8..0x210314] // GlobalBlock struct @ 0x743670
DYVal __global_block_invoke_0x2102d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*0x88e098) goto label_0x210308;
    r1 = hook_or_fn_0x20f4d4(*0x88e098, arg1, arg2, arg3);
    return *0x88e098;

label_0x210308: ;
    return hook_or_fn_0x20d8c8();
}

// [0x210314..0x210380] // Keys: DYInsCommentGlassAlpha | Refs: NSUserDefaults
DYVal hook_or_fn_0x210314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsCommentGlassAlpha"];
    if (!r2) goto label_0x21036c;
    r3 = [(id)r1 integerForKey:@"DYInsCommentGlassAlpha"];
    goto label_0x210370;

label_0x21036c: ;
    return 45;

label_0x210370: ;
    return (DYVal)DYVal();
}

// [0x210380..0x2103a4] // Keys: DYInsCommentGlassTheme
DYVal hook_or_fn_0x210380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c590(@"DYInsCommentGlassTheme", arg1, arg2, arg3);
    return ((r1 < 3) ? r1 : 0);
}

// [0x2103a4..0x21046c] // Refs: UIColor
DYVal hook_or_fn_0x2103a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v3, v4, v5, v8;
    r1 = hook_or_fn_0x210380(arg0, arg1, arg2, arg3);
    if ((r1 - 1) < 2) goto label_0x2103d4;
    r2 = hook_or_fn_0x45bcdc(r1, arg1, arg2, arg3);

label_0x2103d4: ;
    if (arg0 == 3) goto label_0x2103f4;
    if (arg0 != 2) goto label_0x210448;
    r3 = hook_or_fn_0x02c874();
    goto label_0x210464;

label_0x2103f4: ;
    if (v0 != 2) goto label_0x210450;
    r4 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x210464;

label_0x210448: ;
    goto label_0x210464;
    r5 = [(id)v8 colorWithWhite:v2 alpha:v3];

label_0x210464: ;
    return v0;

label_0x210450: ;
    return (DYVal)DYVal();
}

// [0x21046c..0x21052c] // Refs: UIColor
DYVal hook_or_fn_0x21046c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be2f, arg2, arg3);
    r2 = [(id)arg0 backgroundColor];
    r3 = hook_or_fn_0x20dd6c(r2, 0x88be2f, arg2, arg3);
    if (!r1) goto label_0x2104e4;
    if (!r3) goto label_0x210518;
    r4 = [UIColor clearColor];
    r5 = [(id)arg0 setBackgroundColor:r4];
    goto label_0x210510;

label_0x2104e4: ;
    if (!1) goto label_0x210510;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be2f, r4, 1);
    r7 = [UIColor clearColor];
    r8 = [(id)arg0 setBackgroundColor:r7];
    g_data_0x88be30 = 1;
    goto label_0x21051c;

label_0x210518: ;
    return 1;

label_0x210510: ;
label_0x21051c: ;
    return (DYVal)DYVal();
}

// [0x21052c..0x2105cc]
DYVal hook_or_fn_0x21052c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg3) goto label_0x210568;
    r1 = hook_or_fn_0x210380(arg2, arg1, arg2, arg3);
    if (arg0) goto label_0x210570;
    goto label_0x210584;

label_0x210568: ;
    if (!arg0) goto label_0x210584;
    r2 = [(id)arg0 overrideUserInterfaceStyle];
    if (r2 == 0) goto label_0x210584;
    r3 = [(id)arg0 setOverrideUserInterfaceStyle:0];

label_0x210584: ;
    if (!arg1) goto label_0x21059c;
    r4 = [(id)arg1 overrideUserInterfaceStyle];
    if (r4 == 0) goto label_0x21059c;
    r5 = [(id)arg1 setOverrideUserInterfaceStyle:0];

label_0x21059c: ;
    if (!arg2) goto label_0x2105b8;
    r6 = [(id)arg2 overrideUserInterfaceStyle];
    if (r6 == 0) goto label_0x2105b8;
    r7 = [(id)arg2 setOverrideUserInterfaceStyle:0];
    return arg0;

label_0x210570: ;
label_0x2105b8: ;
    return (DYVal)DYVal();
}

// [0x2105cc..0x210648]
DYVal hook_or_fn_0x2105cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be2c, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be2f, arg2, arg3);
    if (!v8) goto label_0x210634;
    r3 = [(id)r1 removeFromSuperview];
    if (!r2) goto label_0x210628;
    r4 = [(id)arg0 setBackgroundColor:r2];

label_0x210628: ;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be2f, 0, 1);
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be2c, 0, 1);
    return arg0;

label_0x210634: ;
    return (DYVal)DYVal();
}

// [0x210648..0x210754] // Refs: NSMutableArray, UIControl
DYVal hook_or_fn_0x210648(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x210718;
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x210da0(arg0, 0, r1, arg3);
    r3 = [(id)arg0 bounds];
    r4 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x210710;

label_0x2106a8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2106b8;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r6 = [(*v8)[0] bounds];
    if (d0 ls d10) goto label_0x2106fc;
    r7 = [UIControl class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r7);
    if ((r8 & 1)) goto label_0x2106fc;
    r9 = [(*v8)[0] layer];
    r10 = [(id)r9 cornerRadius];
    if (d9 > 0.0) goto label_0x210720;
    if ((0 + 1) < r4) goto label_0x2106ac;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x2106a8;

label_0x210710: ;
    goto label_0x210724;

label_0x210718: ;
    goto label_0x21072c;
    if ((*stack_chk_guard) != v8) goto label_0x210750;
    return 0;

label_0x210750: ;

label_0x2106ac: ;
label_0x2106b8: ;
label_0x2106fc: ;
label_0x210720: ;
label_0x210724: ;
label_0x21072c: ;
    return (DYVal)DYVal();
}

// [0x210754..0x2109bc] // Refs: NSNumber, UIImageView, UILabel, UIView
DYVal hook_or_fn_0x210754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    double d11 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x2109a8;
    if (arg1 hi 5) goto label_0x2109a8;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r2) goto label_0x2109a4;

label_0x2107c8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2107d8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2107d8: ;
    r4 = [UIVisualEffectView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r4);
    if ((r5 & 1)) goto label_0x21098c;
    r6 = [UILabel class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if ((r7 & 1)) goto label_0x21098c;
    r8 = [UIImageView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if ((r9 & 1)) goto label_0x21098c;
    r10 = [v8[0] bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, r8);
    r12 = [v8[0] bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, r8);
    r14 = [UIView class];
    r15 = [v8[0] isMemberOfClass:r14];
    if (!r15) goto label_0x210858;
    r16 = [v8[0] subviews];
    r17 = [(id)r16 count];
    if (!r17) goto label_0x210864;
    goto label_0x2108f0;

label_0x210858: ;
    if (0) goto label_0x2108f8;
    goto label_0x21097c;

label_0x210864: ;
    r18 = [v8[0] nextResponder];
    r19 = [UIViewController class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x210894;
    goto label_0x2108e8;

label_0x210894: ;
    r21 = [v8[0] backgroundColor];
    if (!r21) goto label_0x2108e0;
    r22 = [v8[0] backgroundColor];
    r23 = [(id)r22 CGColor];
    r24 = DY_SDK_CALL(CGColorGetAlpha, r23);
    goto label_0x2108e4;

label_0x2108e0: ;

label_0x2108e4: ;
    if (!0) goto label_0x21097c;

label_0x2108f8: ;
    if (d8 < d11) goto label_0x21097c;
    if (d9 hi 0.0) goto label_0x21097c;
    r25 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be34);
    if (r25) goto label_0x210968;
    r26 = [v8[0] isHidden];
    r27 = [NSNumber numberWithBool:r26];
    r28 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88be34, r27, 1);
    r29 = [(id)g_data_0x88e078 addObject:v8[0]];
    r30 = [v8[0] isHidden];
    if ((r30 & 1)) goto label_0x21098c;
    r31 = [v8[0] setHidden:1];
    goto label_0x21098c;

label_0x21097c: ;
    r32 = hook_or_fn_0x210754(v8[0], (arg1 + 1));
    if ((0 + 1) < r2) goto label_0x2107cc;
    r33 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r33) goto label_0x2107c8;
    if ((*stack_chk_guard) != v8) goto label_0x2109b8;
    return r1;

label_0x2109b8: ;

label_0x2107cc: ;
label_0x2108e8: ;
label_0x2108f0: ;
label_0x210968: ;
label_0x21098c: ;
label_0x2109a4: ;
label_0x2109a8: ;
    return (DYVal)DYVal();
}

// [0x2109bc..0x210cb4] // Refs: NSMutableArray, UIGlassEffect, UITraitCollection
DYVal hook_or_fn_0x2109bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x28, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x210380(arg0, v30, arg2, arg3);
    if ((r1 - 1) < 2) goto label_0x210a14;
    if (arg0) goto label_0x210a14;
    r2 = [UITraitCollection currentTraitCollection];
    r3 = [(id)r2 userInterfaceStyle];

label_0x210a14: ;
    g_data_0x88e0b8 = ((r3 == 0) ? 2 : r3);
    r4 = hook_or_fn_0x20fe20();
    if (!r4) goto label_0x210ca0;
    r5 = [(id)g_data_0x88e060 allObjects];
    r6 = [NSMutableArray array];
    r7 = [(id)r5 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r7) goto label_0x210c4c;

label_0x210a80: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x210a90;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x210a90: ;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be2d);
    if (!r9) goto label_0x210be0;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be2d);
    if (!r10) goto label_0x210bd0;
    r11 = [(id)r10 integerValue];
    if (r11 != r4) goto label_0x210bd0;
    if (r4 != 3) goto label_0x210b24;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be31);
    if (!r12) goto label_0x210bc8;
    r13 = [(id)r12 integerValue];
    r14 = hook_or_fn_0x210314(r13, 0x88be31);
    if (r13 != r14) goto label_0x210bc4;
    r15 = hook_or_fn_0x210314(r14, 0x88be31);
    if (!r15) goto label_0x210bec;

label_0x210b24: ;
    r16 = [v8[0] effect];
    r17 = [UIGlassEffect class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17);
    if (!(r18 & 1)) goto label_0x210bc0;
    r19 = [v8[0] effect];
    if (!r19) goto label_0x210bc4;
    r20 = [(id)r19 isInteractive];
    if (!r20) goto label_0x210bc4;
    r21 = [(id)r19 tintColor];
    r22 = hook_or_fn_0x210314(r21, r17);
    r23 = hook_or_fn_0x2103a4(r22, ((r3 == 0) ? 2 : r3));
    if (r21 == r23) goto label_0x210c08;
    r24 = [(id)r21 isEqual:r23];
    goto label_0x210c0c;

label_0x210bc0: ;

label_0x210bc4: ;
    r25 = [(id)r6 addObject:v8[0]];
    if ((0 + 1) < r7) goto label_0x210a84;
    goto label_0x210c3c;

label_0x210bec: ;
    r26 = [v8[0] effect];
    goto label_0x210c18;

label_0x210c08: ;

label_0x210c18: ;
    if ((0 & 1)) goto label_0x210bdc;
    goto label_0x210be0;
    r27 = [(id)r23 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r27) goto label_0x210a80;
    r28 = [(id)r6 count];
    if (!r28) goto label_0x210c98;
    r29 = hook_or_fn_0x20ffc4(0, &local_0x28, &local_0x60, &local_0xa0);
    if ((*stack_chk_guard) != ((r3 == 0) ? 2 : r3)) goto label_0x210cb0;
    return r23;

label_0x210cb0: ;

label_0x210a84: ;
label_0x210bc8: ;
label_0x210bd0: ;
label_0x210bdc: ;
label_0x210be0: ;
label_0x210c0c: ;
label_0x210c3c: ;
label_0x210c4c: ;
label_0x210c98: ;
label_0x210ca0: ;
    return (DYVal)DYVal();
}

// [0x210cb4..0x210cfc]
DYVal hook_or_fn_0x210cb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0) goto label_0x210cf0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be2c, arg2, arg3);
    if (!r1) goto label_0x210cec;
    r2 = hook_or_fn_0x20fe80(r1, arg1, arg2, arg3);

label_0x210cf0: ;
    return arg1;

label_0x210cec: ;
    return (DYVal)DYVal();
}

// [0x210cfc..0x210d70]
DYVal hook_or_fn_0x210cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x210d58;

label_0x210d28: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x210d38;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    r3 = hook_or_fn_0x210088((*v8)[0]);
    if ((0 + 1) < r1) goto label_0x210d2c;
    r4 = [arg0[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x210d28;
    if ((*stack_chk_guard) != (*v8)) goto label_0x210d6c;
    return arg0[0x20];

label_0x210d6c: ;

label_0x210d2c: ;
label_0x210d38: ;
label_0x210d58: ;
    return (DYVal)DYVal();
}

// [0x210d70..0x210da0] // GlobalBlock struct @ 0x7436c0
DYVal __global_block_invoke_0x210d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 traitCollection];
    r2 = [(id)r1 userInterfaceStyle];
    r3 = hook_or_fn_0x2109bc(r2, arg1, arg2, arg3);
    return r1;
}

// [0x210da0..0x210ed8] // Refs: UIVisualEffectView
DYVal hook_or_fn_0x210da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (arg1 hi 4) goto label_0x210ec0;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x210ebc;

label_0x210df0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x210e04;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x210e04: ;
    r4 = [UIVisualEffectView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r4);
    if ((r5 & 1)) goto label_0x210ea8;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be2f);
    if (!r6) goto label_0x210e40;
    goto label_0x210e98;

label_0x210e40: ;
    r7 = [v8[0] backgroundColor];
    r8 = hook_or_fn_0x20dd6c(r7);
    if (!(r8 & 1)) goto label_0x210e9c;
    r9 = [(id)arg2 addObject:v8[0]];

label_0x210e9c: ;
    r10 = hook_or_fn_0x210da0(v8[0], (arg1 + 1), arg2);
    if ((0 + 1) < r2) goto label_0x210df8;
    r11 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r11) goto label_0x210df0;
    if ((*stack_chk_guard) != v8) goto label_0x210ed4;
    return arg2;

label_0x210ed4: ;

label_0x210df8: ;
label_0x210e98: ;
label_0x210ea8: ;
label_0x210ebc: ;
label_0x210ec0: ;
    return (DYVal)DYVal();
}

// [0x210ed8..0x210f44] // GlobalBlock struct @ 0x743650 | Refs: CATransaction
DYVal __global_block_invoke_0x210ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    g_data_0x88be29 = 0;
    r1 = hook_or_fn_0x20de44(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x210f3c;
    if (!*0x88e098) goto label_0x210f3c;
    r2 = hook_or_fn_0x038560(*0x88e098, 26, 0, 0);
    if (!r2) goto label_0x210f3c;
    r3 = [CATransaction begin];
    r4 = [CATransaction setDisableActions:1];
    r5 = hook_or_fn_0x20f4d4(*0x88e098, 26, 1, 0);
    return [CATransaction commit];

label_0x210f3c: ;
    return v0;
}

// [0x210f44..0x210fec] // GlobalBlock struct @ 0x743630
DYVal __global_block_invoke_0x210f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x20de44(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x210fe0;
    r2 = [(id)arg1 userInfo];
    r3 = [(id)r2 objectForKeyedSubscript:(*UIKeyboardAnimationDurationUserInfoKey)];
    r4 = [(id)r3 doubleValue];
    g_data_0x88be29 = 256;
    r5 = DY_SDK_CALL(CACurrentMediaTime, r2, arg1, (*UIKeyboardAnimationDurationUserInfoKey), arg3);
    g_data_0x88e118 = ((d8 + 0.08) + d0);
    r6 = hook_or_fn_0x20d8c8(r5, arg1, (*UIKeyboardAnimationDurationUserInfoKey), arg3);

label_0x210fe0: ;
    return arg1;
}

// [0x210fec..0x2111b0] // GlobalBlock struct @ 0x743610
DYVal __global_block_invoke_0x210fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal w8, w9;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x20de44(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x21118c;
    if (!*0x88e098) goto label_0x21118c;
    r2 = [(id)arg1 userInfo];
    r3 = [(id)r2 objectForKeyedSubscript:(*UIKeyboardFrameBeginUserInfoKey)];
    r4 = [(id)r3 CGRectValue];
    r5 = [(id)r2 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r6 = [(id)r5 CGRectValue];
    r7 = [(id)r2 objectForKeyedSubscript:(*UIKeyboardAnimationDurationUserInfoKey)];
    r8 = [(id)r7 doubleValue];
    r9 = DY_SDK_CALL(CGRectGetMinY, r7, arg1, (*UIKeyboardAnimationDurationUserInfoKey), arg3);
    r10 = DY_SDK_CALL(CGRectGetMinY, r9, arg1, (*UIKeyboardAnimationDurationUserInfoKey), arg3);
    if (d9 <= (d0 + -2)) goto label_0x2110f0;
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, arg1, (*UIKeyboardAnimationDurationUserInfoKey), arg3);
    if ((d0 + -2) <= 60) goto label_0x2110f0;
    goto label_0x211128;
    r12 = DY_SDK_CALL(CGRectGetMinY, r11, arg1, (*UIKeyboardAnimationDurationUserInfoKey), arg3);
    r13 = DY_SDK_CALL(CGRectGetMinY, r12, arg1, (*UIKeyboardAnimationDurationUserInfoKey), arg3);
    if (d8 <= ((d0 + -2) + 2)) goto label_0x211170;

label_0x211128: ;
    g_data_0x88be29 = w9;
    g_data_0x88be2a = w8;
    r14 = DY_SDK_CALL(CACurrentMediaTime);
    g_data_0x88e118 = ((d2 + 0.08) + d0);
    r15 = hook_or_fn_0x038560(r14, 26, 0, 0);
    if (!r15) goto label_0x211188;
    r16 = hook_or_fn_0x20f4d4(*0x88e098, 26, 0, 0);

label_0x21118c: ;
    return arg1;

label_0x2110f0: ;
label_0x211170: ;
label_0x211188: ;
    return (DYVal)DYVal();
}

// [0x2111b0..0x2111d8] // GlobalBlock struct @ 0x7435b0 | Keys: DYInsCommentGlassAlpha
DYVal __global_block_invoke_0x2111b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c420c(@"DYInsCommentGlassAlpha", @"评论区自定义透明度", @"推动标尺调节透明度（仅在评论区液态玻璃选为「自定义透明度」时生效，拖动自动切换至该模式；0% 全透明 ~ 100% 浓郁玻璃，默认 45%）", 45);
}

// [0x2111d8..0x211278] // GlobalBlock struct @ 0x7435d0 | Keys: DYInsCommentGlass, DYInsCommentGlassClear, DYInsCommentGlassCustom | Refs: NSUserDefaults
DYVal __global_block_invoke_0x2111d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsCommentGlass"];
    if (!r2) goto label_0x21122c;
    r3 = [(id)r1 boolForKey:@"DYInsCommentGlassCustom"];
    if (!r3) goto label_0x21122c;
    r4 = [(id)r1 boolForKey:@"DYInsCommentGlassClear"];
    if (!r4) goto label_0x21125c;

label_0x21122c: ;
    r5 = [(id)r1 setBool:1 forKey:@"DYInsCommentGlass"];
    r6 = [(id)r1 setBool:0 forKey:@"DYInsCommentGlassClear"];
    r7 = [(id)r1 setBool:1 forKey:@"DYInsCommentGlassCustom"];
    r8 = [(id)r1 synchronize];
    r9 = hook_or_fn_0x4b5278(r8, 1, @"DYInsCommentGlassCustom");
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x211278, 1, @"DYInsCommentGlassCustom");
    return r1;

label_0x21125c: ;
    return (DYVal)DYVal();
}

// [0x211278..0x2112f8] // GlobalBlock struct @ 0x7435f0
DYVal __global_block_invoke_0x211278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x26085c(arg0, arg1, arg2, arg3);
    r2 = [*0x88e088 window];
    r3 = [(id)r2 windowScene];
    if (r3) goto label_0x2112d0;
    if (!*0x88e088) goto label_0x2112dc;
    if (g_data_0x88e0b8) goto label_0x2112dc;

label_0x2112d0: ;
    r4 = hook_or_fn_0x20fd64(*0x88e088);
    r5 = hook_or_fn_0x038560(r4, 26, 0, 0);
    if (!r5) goto label_0x2112ec;
    r6 = hook_or_fn_0x2109bc(r4, 26, 0, 0);

label_0x2112ec: ;
    return *0x88e088;

label_0x2112dc: ;
    return (DYVal)DYVal();
}

// [0x2112f8..0x211350] // GlobalBlock struct @ 0x743550 | Keys: DYInsCommentGlassTheme
DYVal __global_block_invoke_0x2112f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsCommentGlassTheme", @"评论区外观", @[@"跟随系统", @"浅色模式", @"深色模式"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x211350, @[@"跟随系统", @"浅色模式", @"深色模式"], arg3);
    return r1;
}

// [0x211350..0x211368] // GlobalBlock struct @ 0x743570
DYVal __global_block_invoke_0x211350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x211368, arg2, arg3);
}

// [0x211368..0x2113dc] // GlobalBlock struct @ 0x743590
DYVal __global_block_invoke_0x211368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x20de44(*0x88e098, arg1, arg2, arg3);
    r2 = hook_or_fn_0x21052c(*0x88e0a8, *0x88e088, *0x88e098, r1);
    r3 = hook_or_fn_0x20fd64(*0x88e088, *0x88e088, *0x88e098, r1);
    r4 = hook_or_fn_0x038560(r3, 26, 0, 0);
    if (!r4) goto label_0x2113c4;
    r5 = hook_or_fn_0x2109bc(r3, 26, 0, 0);

label_0x2113c4: ;
    r6 = hook_or_fn_0x26085c();
    return *0x88e0a8;
}

// [0x2113dc..0x211658] // GlobalBlock struct @ 0x7434f0 | Keys: DYInsCommentGlass, DYInsCommentGlassClear, DYInsCommentGlassCustom | Refs: NSUserDefaults
DYVal __global_block_invoke_0x2113dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48, local_0xa0, local_0xa8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = hook_or_fn_0x4c010c(@"DYInsCommentGlass", @"评论区液态玻璃", 26, @"choice");
    r3 = (&local_0xa8[0x10])(&local_0xa8, @"评论区液态玻璃", 26, @"choice");
    r4 = [@[@"关闭", @"标准液态", @"清透液态", @"自定义透明度"] objectAtIndexedSubscript:r3];
    r5 = [(id)r2 setDetail:r4];
    *&local_0xa0 = /* weak */ r2;
    r6 = __global_block_0x211658.copy;
    r7 = [(id)r2 setCellTappedBlock:&local_0x0];
    r8 = hook_or_fn_0x4c31dc(r2, &local_0xa0, &local_0x0, @"choice");
    return r2;
    goto label_0x211650;
    r9 = __Unwind_Resume((&local_0x48 + 0x50), &local_0xa0, &local_0x0, @"choice");

label_0x211650: ;
    return (DYVal)DYVal();
}

// [0x211658..0x2116bc] // GlobalBlock struct @ 0x743510 | Refs: NSThread
DYVal __global_block_invoke_0x211658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x211684;
    r2 = __global_block_invoke_0x2116bc(r1, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r2, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return __global_block_0x2116bc;

label_0x211684: ;
    return (DYVal)DYVal();
}

// [0x2116bc..0x21173c] // GlobalBlock struct @ 0x743530
DYVal __global_block_invoke_0x2116bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x26085c(arg0, arg1, arg2, arg3);
    r2 = [*0x88e088 window];
    r3 = [(id)r2 windowScene];
    if (r3) goto label_0x211714;
    if (!*0x88e088) goto label_0x211720;
    if (g_data_0x88e0b8) goto label_0x211720;

label_0x211714: ;
    r4 = hook_or_fn_0x20fd64(*0x88e088);
    r5 = hook_or_fn_0x038560(r4, 26, 0, 0);
    if (!r5) goto label_0x211730;
    r6 = hook_or_fn_0x2109bc(r4, 26, 0, 0);

label_0x211730: ;
    return *0x88e088;

label_0x211720: ;
    return (DYVal)DYVal();
}

// [0x21173c..0x211754]
DYVal hook_or_fn_0x21173c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(arg0[0x20], arg1, arg2, arg3);
}

// [0x211754..0x21179c]
DYVal hook_or_fn_0x211754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x211790;
    if (arg0 != *0x88e098) goto label_0x211790;
    r1 = hook_or_fn_0x038560(*0x88e098, 26, 0, 0);
    if (!r1) goto label_0x21178c;
    r2 = hook_or_fn_0x20f4d4(arg0, 26, 0, 0);
    goto label_0x211790;

label_0x21178c: ;
    r3 = hook_or_fn_0x20d8c8();

label_0x211790: ;
    return arg0;
}

// [0x21179c..0x211b24] // Refs: AWEUserService, NSCharacterSet, NSNumber, NSString
DYVal hook_or_fn_0x21179c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal v0, v8, w1;
    return (g_data_0x88b690)(0x88b690, arg1, arg2, arg3);
    if (!(g_data_0x88b690 & 1)) goto label_0x2117d0;
    goto label_0x211a7c;

label_0x2117d0: ;
    *v0 = 1;
    r1 = hook_or_fn_0x211b24();
    r2 = DY_SDK_CALL(objc_sync_enter, r1);
    r3 = DY_SDK_CALL(objc_sync_exit, r1);
    if (!g_data_0x88e180) goto label_0x211810;
    goto label_0x211a78;

label_0x211810: ;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"sharedService");
    r5 = hook_or_fn_0x211b70(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r4, "@");
    if (!r5) goto label_0x2119e4;
    r6 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r4, "@");
    r7 = DY_SDK_CALL(NSSelectorFromString, @"userID", r4, "@");
    r8 = hook_or_fn_0x211be4(r6, r4, "@");
    if (!r8) goto label_0x2118c0;
    r9 = hook_or_fn_0x211b70(r6, r7, "@");
    if (!(r9 & 1)) goto label_0x2118c0;
    r10 = objc_msgSend(r6, r7, "@");
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, "@");
    if (!(r12 & 1)) goto label_0x2118c8;
    r13 = [(id)r10 copy];
    goto label_0x2118ec;
    goto label_0x2119e0;

label_0x2118c8: ;
    r14 = [v8[0xba0] class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r14);
    if (!(r15 & 1)) goto label_0x2118f4;
    r16 = [(id)r10 stringValue];

label_0x2118ec: ;
    goto label_0x2118fc;

label_0x2118f4: ;
    r17 = [@"" length];
    if (!r17) goto label_0x2119d4;
    r18 = [@"" length];
    if (r18 hi 0x50) goto label_0x2119d4;
    r19 = [@"" isEqual:@"0"];
    if ((r19 & 1)) goto label_0x2119d4;
    r20 = [NSCharacterSet characterSetWithCharactersInString:@"0123456789"];
    r21 = [(id)r20 invertedSet];
    r22 = [@"" rangeOfCharacterFromSet:r21];
    if (r22 != 9223372036854775807) goto label_0x2119d4;
    r23 = objc_msgSend(r6, @"", r21);
    r24 = [NSString class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, r21);
    if ((r25 & 1)) goto label_0x211a90;
    r26 = [NSNumber class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r26, r21);
    if (!(r27 & 1)) goto label_0x211a88;
    r28 = [(id)r23 stringValue];
    goto label_0x211a94;

label_0x2119e4: ;
    r29 = hook_or_fn_0x211b24();
    r30 = DY_SDK_CALL(objc_sync_enter, r29);
    if (g_data_0x88e180 != 0) goto label_0x211a24;
    r31 = [((g_data_0x88e188 == 0) ? @"" : g_data_0x88e188) isEqual:@""];
    if (!(r31 & 1)) goto label_0x211a2c;

label_0x211a24: ;
    goto label_0x211a4c;
    r32 = [@"" copy];
    *(0 + 0x188) = r32;
    g_data_0x88a6f0 = (g_data_0x88a6f0 + 1);
    r33 = DY_SDK_CALL(objc_sync_exit, r29);
    if (!(g_data_0x88e180 == 0)) goto label_0x211a6c;
    if (!1) goto label_0x211a60;
    r34 = hook_or_fn_0x211ca0(r29);
    goto label_0x211a74;

label_0x211a6c: ;

label_0x211a78: ;
    *v0 = 0;

label_0x211a7c: ;
    return @"";

label_0x211a88: ;
    r35 = [1 isEqual:@""];
    if (!r35) goto label_0x211ab0;
    r36 = hook_or_fn_0x211be4(@"", @"");
    goto label_0x2119d8;
    goto label_0x211ae4;
    goto label_0x211ae4;
    goto label_0x211ae4;
    goto label_0x211ae4;
    goto label_0x211ae4;
    goto label_0x211ae4;
    r37 = DY_SDK_CALL(objc_sync_exit, @"", @"");
    goto label_0x211b04;

label_0x211ae4: ;
    if (w1 != 2) goto label_0x211b04;
    r38 = DY_SDK_CALL(objc_begin_catch, v0);
    r39 = DY_SDK_CALL(objc_end_catch, r38);
    goto label_0x2119e4;
    r40 = DY_SDK_CALL(objc_begin_catch, r39);
    *v0 = 0;
    r41 = DY_SDK_CALL(objc_exception_rethrow, r40);
    r42 = DY_SDK_CALL(objc_end_catch, r41);
    r43 = __Unwind_Resume(r41);
    r44 = DY_SDK_CALL(objc_terminate, r43);

label_0x2118c0: ;
label_0x2118fc: ;
label_0x2119d4: ;
label_0x2119d8: ;
label_0x2119e0: ;
label_0x211a2c: ;
label_0x211a4c: ;
label_0x211a60: ;
label_0x211a74: ;
label_0x211a90: ;
label_0x211a94: ;
label_0x211ab0: ;
label_0x211b04: ;
    return (DYVal)DYVal();
}

// [0x211b24..0x211b70]
DYVal hook_or_fn_0x211b24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e198 != -1) goto label_0x211b58;

label_0x211b40: ;
    return g_data_0x88e190;

label_0x211b58: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e198, __global_block_0x211df0);
    goto label_0x211b40;
    return (DYVal)DYVal();
}

// [0x211b70..0x211be4]
DYVal hook_or_fn_0x211b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal stack_chk_guard, v0, v8;
    r1 = DY_SDK_CALL(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(class_getInstanceMethod, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x211bc8;
    r3 = DY_SDK_CALL(method_getNumberOfArguments, r2, arg1, arg2, arg3);
    if (r3 != 2) goto label_0x211bc4;
    r4 = DY_SDK_CALL(method_getReturnType, r2, &local_0x8, 64, arg3);
    r5 = hook_or_fn_0x211dbc(&local_0x8, &local_0x8, 64, arg3);
    r6 = DY_SDK_CALL(strcmp, r5, arg2, 64, arg3);
    goto label_0x211bc8;

label_0x211bc4: ;

label_0x211bc8: ;
    if ((*stack_chk_guard) != v8) goto label_0x211be0;
    return v0;

label_0x211be0: ;
    return (DYVal)DYVal();
}

// [0x211be4..0x211ca0]
DYVal hook_or_fn_0x211be4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0xc, local_0xd, local_0xe, local_0xf;
    r1 = hook_or_fn_0x211d58(arg0, @"isLogin", &local_0xf, arg3);
    if (!r1) goto label_0x211c90;
    if (!(0 & 1)) goto label_0x211c90;
    r2 = hook_or_fn_0x211d58(arg0, @"isSwitchingAccount", &local_0xe, arg3);
    if (!r2) goto label_0x211c90;
    if ((1 & 1)) goto label_0x211c90;
    r3 = hook_or_fn_0x211d58(arg0, @"inLogoutProcedure", &local_0xd, arg3);
    if (!r3) goto label_0x211c90;
    if ((1 & 1)) goto label_0x211c90;
    r4 = hook_or_fn_0x211d58(arg0, @"inLoginProcedureOpt", &local_0xc, arg3);
    if (!r4) goto label_0x211c8c;
    goto label_0x211c90;

label_0x211c8c: ;
    return arg0;

label_0x211c90: ;
    return (DYVal)DYVal();
}

// [0x211ca0..0x211cfc]
DYVal hook_or_fn_0x211ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = hook_or_fn_0x211b24(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    if (!(g_data_0x88bb18 & 1)) goto label_0x211cd8;
    r3 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    return r1;

label_0x211cd8: ;
    *(v8 + 0xb18) = 1;
    r4 = DY_SDK_CALL(objc_sync_exit, r1);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x211cfc);
}

// [0x211cfc..0x211d58] // GlobalBlock struct @ 0x743780 | Keys: DY778.AccountScopeChanged | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x211cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x211b24(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    g_data_0x88bb18 = 0;
    r3 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [(id)r4 postNotificationName:@"DY778.AccountScopeChanged" object:0];
    return r4;
}

// [0x211d58..0x211dbc]
DYVal hook_or_fn_0x211d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x211b70(arg0, r1, "B", arg3);
    if ((r2 & 1)) goto label_0x211d98;
    r3 = hook_or_fn_0x211b70(arg0, r1, "c", arg3);
    if (!r3) goto label_0x211da8;
    r4 = objc_msgSend(arg0, r1, "c");
    *arg2 = r4;
    goto label_0x211dac;

label_0x211da8: ;
    return 0;

label_0x211d98: ;
label_0x211dac: ;
    return (DYVal)DYVal();
}

// [0x211dbc..0x211df0]
DYVal hook_or_fn_0x211dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;

label_0x211dcc: ;
    if (!(*arg0)) goto label_0x211de4;
    r1 = DY_SDK_CALL(memchr, "rnNoORV", (*arg0), 8);
    if (!r1) goto label_0x211de4;
    goto label_0x211dcc;

label_0x211de4: ;
    return (arg0 + 1);
}

// [0x211df0..0x211e1c] // GlobalBlock struct @ 0x743760 | Refs: NSObject
DYVal __global_block_invoke_0x211df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSObject new];
    g_data_0x88e190 = r1;
    return g_data_0x88e190;
}

// [0x211e1c..0x211e74]
DYVal hook_or_fn_0x211e1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x211b24(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    *arg0 = g_data_0x88a6f0;
    r3 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    return ((g_data_0x88e188 == 0) ? @"" : g_data_0x88e188);
}

// [0x211e74..0x211eb8]
DYVal hook_or_fn_0x211e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x21179c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x211b24(r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_sync_enter, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(objc_sync_exit, r2, arg1, arg2, arg3);
    return g_data_0x88a6f0;
}

// [0x211eb8..0x211f50]
DYVal hook_or_fn_0x211eb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x211f24;
    r2 = hook_or_fn_0x21179c(r1, arg1, arg2, arg3);
    r3 = [(id)arg0 isEqual:r2];
    if (!r3) goto label_0x211f24;
    r4 = hook_or_fn_0x211b24(r2, arg1, r2, arg3);
    r5 = DY_SDK_CALL(objc_sync_enter, r4, arg1, r2, arg3);
    if (arg1 != g_data_0x88a6f0) goto label_0x211f2c;
    r6 = [(id)arg0 isEqual:g_data_0x88e188];
    goto label_0x211f30;

label_0x211f24: ;
    goto label_0x211f38;

label_0x211f2c: ;
    r7 = DY_SDK_CALL(objc_sync_exit, r4);
    return 0;
    r8 = DY_SDK_CALL(objc_sync_exit, r4);
    r9 = __Unwind_Resume(0);

label_0x211f30: ;
label_0x211f38: ;
    return (DYVal)DYVal();
}

// [0x211f50..0x212020] // Refs: NSMutableSet
DYVal hook_or_fn_0x211f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = hook_or_fn_0x211b24(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    if (g_data_0x88bb10) goto label_0x211f90;
    r3 = [NSMutableSet new];
    g_data_0x88bb10 = r3;

label_0x211f90: ;
    r4 = hook_or_fn_0x212020(@"DYUserServiceImp", @"setIsSwitchingAccount:", 1);
    r5 = hook_or_fn_0x212020(@"AWEUserContextManager", @"setInLoginProcedure:", 1);
    r6 = hook_or_fn_0x212020(@"AWEUserContextManager", @"setInLogoutProcedure:", 1);
    r7 = hook_or_fn_0x212020(@"DYUserServiceImp", @"didFinishLoginWithUid:", 0);
    r8 = hook_or_fn_0x212020(@"DYUserServiceImp", @"didFinishLogoutWithUid:", 0);
    r9 = DY_SDK_CALL(objc_sync_exit, r1, @"didFinishLogoutWithUid:", 0);
    r10 = hook_or_fn_0x21179c(r1, @"didFinishLogoutWithUid:", 0);
    return r10;
    r11 = DY_SDK_CALL(objc_sync_exit, r1, @"didFinishLogoutWithUid:", 0);
    r12 = __Unwind_Resume(r10, @"didFinishLogoutWithUid:", 0);
    return (DYVal)DYVal();
}

// [0x212020..0x2121b4] // Refs: arg0
DYVal hook_or_fn_0x212020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x68, local_0x8;
    DYVal stack_chk_guard, v0, v30, w8;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, v30);
    r2 = [(id)arg0 stringByAppendingFormat:@".%@"];
    r3 = [(id)g_data_0x88bb10 containsObject:r2];
    if ((r3 & 1)) goto label_0x2120d0;
    r4 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, arg0), r1, r2, v30);
    if (!r4) goto label_0x2120d0;
    r5 = DY_SDK_CALL(method_getNumberOfArguments, r4, r1, r2, v30);
    if (r5 != 3) goto label_0x2120d0;
    r6 = DY_SDK_CALL(method_getReturnType, r4, &local_0x68, 64, v30);
    r7 = hook_or_fn_0x211dbc(&local_0x68, &local_0x68, 64, v30);
    if ((*r7) != 0x76) goto label_0x2120d0;
    if (!r7[0x1]) goto label_0x2120e4;
    if ((*stack_chk_guard) != r7[0x1]) goto label_0x2121b0;
    return r2;

label_0x2120e4: ;
    r8 = DY_SDK_CALL(method_getArgumentType, r4, 2, &local_0x68, 64);
    r9 = hook_or_fn_0x211dbc(&local_0x68, 2, &local_0x68, 64);
    if (!arg2) goto label_0x212134;
    if ((*r9) == 0x63) goto label_0x212114;
    if ((*r9) != 0x42) goto label_0x2120d0;

label_0x212114: ;
    if (v0[0x1]) goto label_0x2120d0;
    goto label_0x212158;

label_0x212134: ;
    if (w8 != 64) goto label_0x2120d0;
    if (v0[0x1]) goto label_0x2120d0;
    r10 = DY_SDK_CALL(method_getImplementation, r4);
    *&local_0x8 = NSConcreteStackBlock;
    *(&local_0x8 + 0x8) = 1.5915e-314;
    r11 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8);
    r12 = DY_SDK_CALL(method_getTypeEncoding, r4);
    DY_SDK_CALL(class_addMethod, DY_SDK_CALL(NSClassFromString, arg0), r1, r11, r12);
    if ((DY_SDK_CALL(NSClassFromString, arg0) & 1)) goto label_0x2121a4;
    r13 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, arg0), r1, r11, r12);
    DY_SDK_CALL(method_setImplementation, r13, r11, r11, r12);

label_0x2121a4: ;
    r14 = [(id)g_data_0x88bb10 addObject:r2];
    goto label_0x2120d0;

label_0x2121b0: ;

label_0x2120d0: ;
label_0x212158: ;
    return (DYVal)DYVal();
}

// [0x2121b4..0x212224]
DYVal hook_or_fn_0x2121b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v8;
    r1 = hook_or_fn_0x21228c(arg2, arg1, arg2, arg3);
    return (v8)(arg1, arg1, arg2, arg3);

label_0x2121dc: ;
    r2 = hook_or_fn_0x2122ec();
    if (0) goto label_0x2121f4;
    return arg1;

label_0x2121f4: ;
    r3 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x21220c;
    if (!0) goto label_0x212210;

label_0x21220c: ;
    r4 = DY_SDK_CALL(objc_end_catch);
    r5 = __Unwind_Resume(r3);
    r6 = DY_SDK_CALL(objc_terminate, r5);
    r7 = DY_SDK_CALL(objc_begin_catch, r6);
    goto label_0x2121dc;

label_0x212210: ;
    return (DYVal)DYVal();
}

// [0x212224..0x21228c]
DYVal hook_or_fn_0x212224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v8;
    r1 = hook_or_fn_0x21228c(arg1, arg1, arg2, arg3);
    return (v8)(arg1, arg1, arg2, arg3);

label_0x212248: ;
    r2 = hook_or_fn_0x2122ec();
    if (0) goto label_0x21225c;
    return arg1;

label_0x21225c: ;
    r3 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x212274;
    if (!0) goto label_0x212278;

label_0x212274: ;
    r4 = DY_SDK_CALL(objc_end_catch);
    r5 = __Unwind_Resume(r3);
    r6 = DY_SDK_CALL(objc_terminate, r5);
    r7 = DY_SDK_CALL(objc_begin_catch, r6);
    goto label_0x212248;

label_0x212278: ;
    return (DYVal)DYVal();
}

// [0x21228c..0x2122ec]
DYVal hook_or_fn_0x21228c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x211b24(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    g_data_0x88a6f0 = (g_data_0x88a6f0 + 1);
    r3 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    return hook_or_fn_0x211ca0(r1, arg1, arg2, arg3);
}

// [0x2122ec..0x212338]
DYVal hook_or_fn_0x2122ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x211b24(arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_sync_enter, r1, arg1, arg2, arg3);
    if (!g_data_0x88e180) goto label_0x21231c;
    g_data_0x88e180 = (g_data_0x88e180 - 1);
    r3 = DY_SDK_CALL(objc_sync_exit, r1, arg1, arg2, arg3);
    r4 = hook_or_fn_0x21179c(r1, arg1, arg2, arg3);
    return r4;

label_0x21231c: ;
    return (DYVal)DYVal();
}

// [0x212338..0x212380] // GlobalBlock struct @ 0x743700 | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x212338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 addObserverForName:(*NSBundleDidLoadNotification) object:0 queue:0 usingBlock:__global_block_0x212380];
    return r1;
}

// [0x212380..0x212434] // GlobalBlock struct @ 0x743720
DYVal __global_block_invoke_0x212380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*NSLoadedClasses)];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x21241c;

label_0x2123d4: ;
    if ((*v8) == (*NSLoadedClasses)) goto label_0x2123e4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [@[@"AWEUserService", @"DYUserServiceImp", @"AWEUserContextManager"] containsObject:(*v8)[0]];
    if (r5) goto label_0x21240c;
    if ((0 + 1) < r3) goto label_0x2123d8;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2123d4;
    goto label_0x21241c;
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x212434, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x212430;
    return r2;

label_0x212430: ;

label_0x2123d8: ;
label_0x2123e4: ;
label_0x21240c: ;
label_0x21241c: ;
    return (DYVal)DYVal();
}

// [0x212434..0x212438] // GlobalBlock struct @ 0x743740
DYVal __global_block_invoke_0x212434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x211f50(arg0, arg1, arg2, arg3);
}

// [0x212438..0x212554] // Refs: NSData, arg0
DYVal hook_or_fn_0x212438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = [NSData class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2124f4;
    r3 = [(id)arg1 length];
    if (!r3) goto label_0x2124f4;
    r4 = [(id)arg1 length];
    if (r4 hi 0x80000) goto label_0x2124f4;
    r5 = DY_SDK_CALL(class_getClassMethod, DY_SDK_CALL(NSClassFromString, arg0), @selector(parseFromData:error:), v30, arg3);
    if (!r5) goto label_0x2124f8;
    r6 = DY_SDK_CALL(method_getNumberOfArguments, r5, @selector(parseFromData:error:), v30, arg3);
    if (r6 != 4) goto label_0x2124f4;
    r7 = DY_SDK_CALL(method_getReturnType, r5, &local_0x8, 32, arg3);
    if (@selector(naviBarComponent) != 64) goto label_0x2124f4;
    r8 = DY_SDK_CALL(method_getArgumentType, r5, 2, &local_0x8, 32);
    if (@selector(naviBarComponent) != 64) goto label_0x2124f4;
    r9 = DY_SDK_CALL(method_getArgumentType, r5, 3, &local_0x8, 32);
    if (@selector(naviBarComponent) == 0x405e) goto label_0x212514;

label_0x2124f4: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x212550;
    return 0;

label_0x212514: ;
    r10 = [DY_SDK_CALL(NSClassFromString, arg0) parseFromData:arg1 error:&local_0x0];
    if (0) goto label_0x212544;
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, DY_SDK_CALL(NSClassFromString, arg0), arg1, &local_0x0);
    goto label_0x2124f8;

label_0x212550: ;

label_0x2124f8: ;
label_0x212544: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778AvatarRequest

@implementation DY778AvatarRequest

// [0x212554..0x212558]
- (id)data {
    return self->_data;
}

// [0x212558..0x212574]
- (void)setData:(id)data {
    self->_data = data;
    return;
}

// [0x212574..0x212578]
- (id)url {
    return self->_url;
}

// [0x212578..0x21257c]
- (void)setUrl:(id)url {
    self->_url = url;
    return;
}

// [0x21257c..0x212580]
- (id)callbacks {
    return self->_callbacks;
}

// [0x212580..0x21259c]
- (void)setCallbacks:(id)callbacks {
    self->_callbacks = callbacks;
    return;
}

// [0x21259c..0x2125bc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
