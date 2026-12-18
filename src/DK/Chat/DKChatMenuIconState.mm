// ============================================================================
//  DKChatMenuIconState.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatMenuIconState : NSObject
//  Layout    : Binary Class @ 0x880110 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 39 helper/hook funcs
//  Pref Keys : DYInsChatInputGlass, DYInsChatMessageMenuGlass, DYInsChatMessageMenuGlassClear
//  Class Refs: AWEIMEmojiReplyMenuView, AWESearchFeedArticleViewController, AWEUIThemeManager, CAGradientLayer, CATransaction, DKChatGlassStore, DKChatMenuCornerState, HunterBulletContainerView (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x01b2ec..0x01b350]
DYVal hook_or_fn_0x01b2ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x01b6f4(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x01b32c;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg2, @selector(setForceLightStyle:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x01b32c;
    r3 = hook_or_fn_0x01b9a4(arg0, @selector(setForceLightStyle:), arg2, arg3);
    r4 = [(id)arg2 setForceLightStyle:r3];

label_0x01b32c: ;
    return (g_data_0x88c7a0)(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x01bea8(arg0, arg1, arg2, arg3);
    return arg2;
}

// [0x01b350..0x01b3a0]
DYVal hook_or_fn_0x01b350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c7a8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x01b6f4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x01b398;
    r3 = [(id)arg0 emoticonPanelView];
    r4 = hook_or_fn_0x01ba7c(r3, 1, arg2, arg3);
    return r3;

label_0x01b398: ;
    return v0;
}

// [0x01b3a0..0x01b3f0]
DYVal hook_or_fn_0x01b3a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c7b0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x01b6f4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x01b3e8;
    r3 = [(id)arg0 emoticonPanelView];
    r4 = hook_or_fn_0x01ba7c(r3, 1, arg2, arg3);
    return r3;

label_0x01b3e8: ;
    return v0;
}

// [0x01b3f0..0x01b448] // Refs: NSThread
DYVal hook_or_fn_0x01b3f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88c7c0)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x01b440;
    r3 = hook_or_fn_0x01b90c(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x01b440;
    r4 = hook_or_fn_0x01b6f4(r3, arg1, arg2, arg3);
    return hook_or_fn_0x01ba7c(arg0, r4, arg2, arg3);

label_0x01b440: ;
    return v0;
}

// [0x01b448..0x01b484] // Refs: NSThread
DYVal hook_or_fn_0x01b448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88c7d0)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x01b47c;
    return hook_or_fn_0x01b81c(arg0, arg1, arg2, arg3);

label_0x01b47c: ;
    return v0;
}

// [0x01b484..0x01b4d8] // Refs: NSThread
DYVal hook_or_fn_0x01b484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88c7d8)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x01b4d0;
    r3 = [(id)arg0 window];
    if (!r3) goto label_0x01b4d0;
    return hook_or_fn_0x01b81c(arg0, arg1, arg2, arg3);

label_0x01b4d0: ;
    return v0;
}

// [0x01b4d8..0x01b590]
DYVal hook_or_fn_0x01b4d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [(id)arg0 imageView];
    r2 = hook_or_fn_0x01b61c(r1, arg1, arg2, arg3);
    return (g_data_0x88c7e8)(arg0, arg1, arg2, arg3);
    if (!arg3) goto label_0x01b588;
    r3 = hook_or_fn_0x01b6f4(arg2, arg1, arg2, arg3);
    if (!r3) goto label_0x01b588;
    r4 = [(id)arg0 imageView];
    r5 = [(id)arg0 textLabel];
    r6 = [(id)r5 textColor];
    r7 = hook_or_fn_0x01b728(r4, r6, 1, arg3);
    return r4;

label_0x01b588: ;
    return v0;
}

// [0x01b590..0x01b61c]
DYVal hook_or_fn_0x01b590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdbc, arg2, arg3);
    r2 = [(id)r1 forceTemplate];
    if (!r2) goto label_0x01b600;
    r3 = [(id)r1 setNativeImage:arg2];
    r4 = [(id)arg2 renderingMode];
    if (r4 == 2) goto label_0x01b5f8;
    r5 = [(id)arg2 imageWithRenderingMode:2];
    r6 = [(id)r1 setInstalledImage:r5];

label_0x01b600: ;
    return (g_data_0x88c7f8)(arg0, arg1, r5);
    return r5;

label_0x01b5f8: ;
    return (DYVal)DYVal();
}

// [0x01b61c..0x01b6f4]
DYVal hook_or_fn_0x01b61c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x01b6e0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdbc, arg2, arg3);
    if (!r1) goto label_0x01b6e4;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdbc, 0, 1);
    r3 = [(id)r1 tintColor];
    r4 = [(id)arg0 setTintColor:r3];
    r5 = [(id)r1 installedImage];
    if (!r5) goto label_0x01b6e4;
    r6 = [(id)arg0 image];
    r7 = [(id)r1 installedImage];
    if (r6 != r7) goto label_0x01b6e4;
    r8 = [(id)r1 nativeImage];
    r9 = [(id)arg0 setImage:r8];
    goto label_0x01b6e4;

label_0x01b6e0: ;
    return arg0;

label_0x01b6e4: ;
    return (DYVal)DYVal();
}

// [0x01b6f4..0x01b728] // Keys: DYInsChatInputGlass, DYInsChatMessageMenuGlass
DYVal hook_or_fn_0x01b6f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01b710;
    r2 = DKPrefBool(@"DYInsChatMessageMenuGlass", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x01b718;

label_0x01b710: ;
    return v0;

label_0x01b718: ;
    return DKPrefBool(@"DYInsChatInputGlass");
}

// [0x01b728..0x01b81c] // Refs: DKChatMenuIconState
DYVal hook_or_fn_0x01b728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!arg0) goto label_0x01b80c;
    if (!arg1) goto label_0x01b80c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdbc, arg2, arg3);
    if (r1) goto label_0x01b79c;
    r2 = [DKChatMenuIconState new];
    r3 = [(id)arg0 tintColor];
    r4 = [(id)r2 setTintColor:r3];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdbc, r2, 1);
    r6 = [(id)r2 setForceTemplate:arg2];
    r7 = [(id)arg0 image];
    if (!arg2) goto label_0x01b7e0;
    if (!r7) goto label_0x01b7e0;
    r8 = [(id)r2 installedImage];
    if (r7 == r8) goto label_0x01b7e0;
    r9 = [(id)arg0 setImage:r7];

label_0x01b7e0: ;
    r10 = [(id)arg0 tintColor];
    r11 = [(id)r10 isEqual:arg1];
    if ((r11 & 1)) goto label_0x01b804;
    r12 = [(id)arg0 setTintColor:arg1];
    return arg0;

label_0x01b79c: ;
label_0x01b804: ;
label_0x01b80c: ;
    return (DYVal)DYVal();
}

// [0x01b81c..0x01b90c] // Refs: UIColor
DYVal hook_or_fn_0x01b81c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v4, v5;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(iconView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x01b900;
    r2 = [(id)arg0 iconView];
    if (!r2) goto label_0x01b900;
    r3 = hook_or_fn_0x01b90c(arg0, @selector(iconView), arg2, arg3);
    r4 = [(id)r2 image];
    r5 = [(id)r4 renderingMode];
    if (r5 != 2) goto label_0x01b8ec;
    if (!r3) goto label_0x01b8ec;
    r6 = hook_or_fn_0x01b6f4(r5, @selector(iconView), arg2, arg3);
    if (!r6) goto label_0x01b8ec;
    r7 = hook_or_fn_0x01b9a4(r3, @selector(iconView), arg2, arg3);
    if (!r7) goto label_0x01b8f0;
    r8 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r9 = hook_or_fn_0x01b728(r2, r8, 0, arg3);
    goto label_0x01b8f8;

label_0x01b8f0: ;
    r10 = hook_or_fn_0x01b61c(r2);

label_0x01b900: ;
    return arg0;

label_0x01b8ec: ;
label_0x01b8f8: ;
    return (DYVal)DYVal();
}

// [0x01b90c..0x01b9a4] // Refs: AWEIMEmojiReplyMenuView
DYVal hook_or_fn_0x01b90c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88c800) goto label_0x01b938;
    g_data_0x88c800 = DY_SDK_CALL(objc_getClass, "AWEIMEmojiReplyMenuView");
    r1 = [(id)arg0 superview];

label_0x01b954: ;
    if (!DY_SDK_CALL(objc_getClass, "AWEIMEmojiReplyMenuView")) goto label_0x01b990;
    if (!r1) goto label_0x01b990;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, DY_SDK_CALL(objc_getClass, "AWEIMEmojiReplyMenuView"));
    if ((r2 & 1)) goto label_0x01b988;
    r3 = [(id)r1 superview];
    goto label_0x01b954;
    return r3;

label_0x01b938: ;
label_0x01b988: ;
label_0x01b990: ;
    return (DYVal)DYVal();
}

// [0x01b9a4..0x01ba7c] // Refs: AWEUIThemeManager
DYVal hook_or_fn_0x01b9a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (g_data_0x88b900) goto label_0x01b9dc;
    g_data_0x88b900 = DY_SDK_CALL(objc_getClass, "AWEUIThemeManager");
    if (!DY_SDK_CALL(objc_getClass, "AWEUIThemeManager")) goto label_0x01ba08;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(objc_getClass, "AWEUIThemeManager"), @selector(isLightTheme), arg2, arg3);
    if (!(r1 & 1)) goto label_0x01ba08;
    r2 = [DY_SDK_CALL(objc_getClass, "AWEUIThemeManager") isLightTheme];
    goto label_0x01ba6c;

label_0x01ba08: ;
    r3 = [(id)arg0 window];
    r4 = [(id)r3 windowScene];
    r5 = [(id)r4 traitCollection];
    r6 = [(id)r5 userInterfaceStyle];
    if (r6) goto label_0x01ba64;
    r7 = [(id)arg0 traitCollection];
    r8 = [(id)r7 userInterfaceStyle];

label_0x01ba64: ;
    return (r8 != 2);

label_0x01b9dc: ;
label_0x01ba6c: ;
    return (DYVal)DYVal();
}

// [0x01ba7c..0x01bdd8] // Refs: CAGradientLayer, CATransaction, NSArray, NSNumber
DYVal hook_or_fn_0x01ba7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v2, v30;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x01bda8;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(gradientView), v30, arg3);
    if (!(r1 & 1)) goto label_0x01bad4;
    r2 = [(id)arg0 gradientView];
    goto label_0x01bad8;

label_0x01bad4: ;

label_0x01bad8: ;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b908);
    if (!(arg1 & 1)) goto label_0x01bb70;
    r4 = hook_or_fn_0x01be2c(0, 0x88b908);
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectIsEmpty, r5, 0x88b908);
    if ((r6 & 1)) goto label_0x01bda0;
    r7 = [(id)arg0 layer];
    r8 = [(id)r7 mask];
    if (!r8) goto label_0x01bbd8;
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 mask];
    if (r10 == r3) goto label_0x01bbdc;
    goto label_0x01bda0;

label_0x01bb70: ;
    if (!r3) goto label_0x01bbc0;
    r11 = [(id)arg0 layer];
    r12 = [(id)r11 mask];
    if (r12 != r3) goto label_0x01bbc0;
    r13 = [(id)arg0 layer];
    r14 = [(id)r13 setMask:0];

label_0x01bbc0: ;
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b908, 0, 1);
    r16 = hook_or_fn_0x01bdd8(0, 0x88b908, 0, 1);
    goto label_0x01bda0;

label_0x01bbdc: ;
    if (r3) goto label_0x01bc98;
    r17 = CAGradientLayer.layer;
    r18 = [(id)r17 setStartPoint:v2];
    r19 = [(id)r17 setEndPoint:v2];
    r20 = [UIColor blackColor];
    r21 = [(id)r20 CGColor];
    r22 = [UIColor blackColor];
    r23 = [(id)r22 CGColor];
    r24 = [UIColor clearColor];
    r25 = [(id)r24 CGColor];
    r26 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r27 = [(id)r17 setColors:r26];
    r28 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b908, r17, 1);
    r29 = DY_SDK_CALL(CGRectGetHeight, r28, 0x88b908, r17, 1);
    if (!0) goto label_0x01bcc4;
    r30 = [0 frame];
    r31 = DY_SDK_CALL(CGRectGetHeight, r30, 0x88b908, r17, 1);
    if (0.5 <= 1) goto label_0x01bcc4;
    r32 = [0 frame];
    r33 = DY_SDK_CALL(CGRectGetHeight, r32, 0x88b908, r17, 1);

label_0x01bcc4: ;
    if (d12 <= d13) goto label_0x01bcd8;

label_0x01bcd8: ;
    r34 = [CATransaction begin];
    r35 = [CATransaction setDisableActions:1];
    r36 = [(id)r17 setFrame:CGRectMake(d0, d1, d2, d3)];
    r37 = [NSNumber numberWithDouble:d0];
    r38 = [NSArray arrayWithObjects:&local_0x8 count:3];
    r39 = [(id)r17 setLocations:r38];
    r40 = [(id)arg0 layer];
    r41 = [(id)r40 mask];
    if (r41 == r17) goto label_0x01bd98;
    r42 = [(id)arg0 layer];
    r43 = [(id)r42 setMask:r17];

label_0x01bd98: ;
    r44 = [CATransaction commit];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x01bdd4;
    return v30;

label_0x01bdd4: ;

label_0x01bbd8: ;
label_0x01bc98: ;
label_0x01bda0: ;
label_0x01bda8: ;
    return (DYVal)DYVal();
}

// [0x01bdd8..0x01be2c]
DYVal hook_or_fn_0x01bdd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x01be20;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b8f9, arg2, arg3);
    if (!r1) goto label_0x01be20;
    r2 = [(id)r1 boolValue];
    r3 = [(id)arg0 setHidden:r2];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b8f9, 0, 1);

label_0x01be20: ;
    return arg0;
}

// [0x01be2c..0x01bea8] // Refs: NSNumber
DYVal hook_or_fn_0x01be2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x01be9c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b8f9, arg2, arg3);
    if (r1) goto label_0x01be90;
    r2 = [(id)arg0 isHidden];
    r3 = [NSNumber numberWithBool:r2];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b8f9, r3, 1);
    r5 = [(id)arg0 isHidden];
    if ((r5 & 1)) goto label_0x01be9c;
    r6 = [(id)arg0 setHidden:1];

label_0x01be9c: ;
    return arg0;

label_0x01be90: ;
    return (DYVal)DYVal();
}

// [0x01bea8..0x01c12c] // Keys: DYInsChatMessageMenuGlass, DYInsChatMessageMenuGlassClear | Refs: DKChatGlassStore, NSThread, UIView
DYVal hook_or_fn_0x01bea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x0, local_0x28;
    DYVal v7;
    r1 = [NSThread isMainThread];
    if (!arg0) goto label_0x01c120;
    if (!r1) goto label_0x01c120;
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x01c120;
    r3 = [(id)g_data_0x88c790 addObject:arg0];
    r4 = hook_or_fn_0x01b6f4(r3, 26, arg0, 0);
    if (!(r4 & 1)) goto label_0x01bf58;
    r5 = [(id)arg0 bgView];
    r6 = [(id)arg0 bubbleView];
    if (!r5) goto label_0x01bfe0;
    r7 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r8 = [(id)r7 syncing];
    if ((r8 & 1)) goto label_0x01c110;
    r9 = hook_or_fn_0x01b9a4(arg0, 26, arg0, 1);
    r10 = DKPrefBool(@"DYInsChatMessageMenuGlass", 26, arg0, 1);
    if (!r10) goto label_0x01bfe8;
    r11 = DKPrefBool(@"DYInsChatMessageMenuGlassClear", 26, arg0, 1);
    goto label_0x01bfec;

label_0x01bf58: ;
    r12 = [DKChatGlassStore removeStoreForOwner:arg0];
    r13 = [(id)arg0 bgView];
    r14 = hook_or_fn_0x01c12c(r13, arg0);
    r15 = [(id)arg0 bubbleView];
    r16 = hook_or_fn_0x01c12c(r15, arg0);
    r17 = [(id)arg0 triangleView];
    r18 = hook_or_fn_0x01bdd8(r17, arg0);
    r19 = [(id)arg0 emoticonPanelView];
    r20 = hook_or_fn_0x01ba7c(r19, 0, arg0);
    goto label_0x01c118;

label_0x01bfe0: ;
    goto label_0x01c11c;

label_0x01bfe8: ;
    r21 = hook_or_fn_0x4e4c24();
    r22 = [(id)r7 beginWithClear:r21 style:((r9 != 0) ? 1 : (1 + 1))];
    r23 = [(id)r7 clearBackingOfView:r19];
    r24 = [(id)r7 clearShadowOfView:r19];
    if (!r6) goto label_0x01c024;
    r25 = [(id)r7 clearBackingOfView:r6];
    r26 = [(id)r7 pinGlassFor:r19 in:r19 shape:0 radius:1 interactive:&local_0x28 constraints:v7];
    r27 = [(id)r7 end];
    if (!r26) goto label_0x01c0bc;
    r28 = [(id)r26 frame];
    r29 = DY_SDK_CALL(CGRectIsEmpty, r28, r19, r19);
    if (!r29) goto label_0x01c0bc;
    r30 = [(id)r19 bounds];
    r31 = DY_SDK_CALL(CGRectIsEmpty, r30, r19, r19);
    if ((r31 & 1)) goto label_0x01c0bc;
    r32 = [UIView performWithoutAnimation:&local_0x0];

label_0x01c0bc: ;
    r33 = hook_or_fn_0x01c350(r19);
    r34 = hook_or_fn_0x01c350(r6);
    r35 = [(id)arg0 triangleView];
    r36 = hook_or_fn_0x01be2c(r35);
    r37 = [(id)arg0 emoticonPanelView];
    r38 = hook_or_fn_0x01ba7c(r37, 1);

label_0x01c118: ;

label_0x01c11c: ;
    return arg0;

label_0x01bfec: ;
label_0x01c024: ;
label_0x01c110: ;
label_0x01c120: ;
    return (DYVal)DYVal();
}

// [0x01c12c..0x01c1e4]
DYVal hook_or_fn_0x01c12c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0;
    if (!arg0) goto label_0x01c1d8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b8f8, arg2, arg3);
    if (!r1) goto label_0x01c1d8;
    r2 = [(id)r1 radius];
    r3 = [(id)arg0 layer];
    r4 = [(id)r3 setCornerRadius:d0];
    r5 = [(id)r1 curve];
    if (!r5) goto label_0x01c1c8;
    r6 = [(id)r1 curve];
    r7 = [(id)arg0 layer];
    r8 = [(id)r7 setCornerCurve:r6];

label_0x01c1c8: ;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b8f8, 0, 1);

label_0x01c1d8: ;
    return arg0;
}

// [0x01c1e4..0x01c34c] // Refs: NSArray
DYVal hook_or_fn_0x01c1e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = [(id)arg1 topAnchor];
    r2 = [arg0[0x20] topAnchor];
    r3 = [(id)r1 constraintEqualToAnchor:r2];
    r4 = [(id)arg1 bottomAnchor];
    r5 = [arg0[0x20] bottomAnchor];
    r6 = [(id)r4 constraintEqualToAnchor:r5];
    r7 = [(id)arg1 leadingAnchor];
    r8 = [arg0[0x20] leadingAnchor];
    r9 = [(id)r7 constraintEqualToAnchor:r8];
    r10 = [(id)arg1 trailingAnchor];
    r11 = [arg0[0x20] trailingAnchor];
    r12 = [(id)r10 constraintEqualToAnchor:r11];
    r13 = [NSArray arrayWithObjects:&local_0x18 count:4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x01c348;
    return r13;

label_0x01c348: ;
    return (DYVal)DYVal();
}

// [0x01c34c..0x01c350]
DYVal hook_or_fn_0x01c34c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutIfNeeded];
}

// [0x01c350..0x01c48c] // Refs: DKChatMenuCornerState
DYVal hook_or_fn_0x01c350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d8 = 0.0;
    if (!arg0) goto label_0x01c480;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88b8f8, arg2, arg3);
    if (r1) goto label_0x01c3f8;
    r2 = [DKChatMenuCornerState new];
    r3 = [(id)arg0 layer];
    r4 = [(id)r3 cornerRadius];
    r5 = [(id)r2 setRadius:arg2];
    r6 = [(id)arg0 layer];
    r7 = [(id)r6 cornerCurve];
    r8 = [(id)r2 setCurve:r7];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b8f8, r2, 1);

label_0x01c3f8: ;
    r10 = [(id)arg0 layer];
    r11 = [(id)r10 cornerRadius];
    if (d8 == 16) goto label_0x01c430;
    r12 = [(id)arg0 layer];
    r13 = [(id)r12 setCornerRadius:16];

label_0x01c430: ;
    r14 = [(id)arg0 layer];
    r15 = [(id)r14 cornerCurve];
    r16 = [(id)r15 isEqualToString:(*kCACornerCurveContinuous)];
    if ((r16 & 1)) goto label_0x01c480;
    r17 = [(id)arg0 layer];
    r18 = [(id)r17 setCornerCurve:(*kCACornerCurveContinuous)];

label_0x01c480: ;
    return arg0;
}

// [0x01c48c..0x01c4e4] // GlobalBlock struct @ 0x739998 | Keys: DYInsChatMessageMenuGlass, DYInsChatMessageMenuGlassClear
DYVal __global_block_invoke_0x01c48c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsChatMessageMenuGlass", @"DYInsChatMessageMenuGlassClear", @"聊天长按与表情面板", __global_block_0x01c4e4);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsChatMessageMenuGlassClear", @"聊天长按与表情面板", __global_block_0x01c4e4);
    return r1;
}

// [0x01c4e4..0x01c4e8] // GlobalBlock struct @ 0x7399b8
DYVal __global_block_invoke_0x01c4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x01c4e8(arg0, arg1, arg2, arg3);
}

// [0x01c4e8..0x01c58c] // Refs: NSThread
DYVal hook_or_fn_0x01c4e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x01c56c;
    r2 = [(id)g_data_0x88c790 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x01c558;

label_0x01c52c: ;
    if ((*v8) == g_data_0x88c000) goto label_0x01c53c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x01bea8((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x01c530;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x01c52c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01c588;
    return r2;
    if ((*stack_chk_guard) != (*v8)) goto label_0x01c588;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x01c58c, &local_0x0, &local_0x48);

label_0x01c588: ;

label_0x01c530: ;
label_0x01c53c: ;
label_0x01c558: ;
label_0x01c56c: ;
    return (DYVal)DYVal();
}

// [0x01c58c..0x01c590] // GlobalBlock struct @ 0x739978
DYVal __global_block_invoke_0x01c58c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x01c4e8(arg0, arg1, arg2, arg3);
}

// [0x01c798..0x01c800]
DYVal hook_or_fn_0x01c798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x01c7ec;
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 superview];
    r4 = hook_or_fn_0x01a350(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x01a488(r2, 0, arg2, arg3);

label_0x01c7ec: ;
    return (g_data_0x88c810)(arg0, arg1, g_data_0x88c810);
}

// [0x01c800..0x01c828]
DYVal hook_or_fn_0x01c800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c818)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cdd0(arg0, 0, arg2, arg3);
}

// [0x01c828..0x01c850]
DYVal hook_or_fn_0x01c828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c820)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cdd0(arg0, 1, arg2, arg3);
}

// [0x01c850..0x01c8b4]
DYVal hook_or_fn_0x01c850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x88c828)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x020708(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x01c8ac;
    r3 = [(id)arg0 viewIfLoaded];
    r4 = [(id)r3 superview];
    r5 = hook_or_fn_0x01a870(r4, 0, arg2, arg3);
    return r3;

label_0x01c8ac: ;
    return v0;
}

// [0x01c8b4..0x01c8dc]
DYVal hook_or_fn_0x01c8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c838)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cdd0(arg0, 1, arg2, arg3);
}

// [0x01c8dc..0x01c904]
DYVal hook_or_fn_0x01c8dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c848)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cdd0(arg0, 1, arg2, arg3);
}

// [0x01c904..0x01c9ec] // Refs: HunterBulletContainerView
DYVal hook_or_fn_0x01c904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x020708(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x01c9cc;
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x01c9a0;

label_0x01c96c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x01c97c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x01c97c: ;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"HunterBulletContainerView"));
    if ((r6 & 1)) goto label_0x01c9a8;
    if ((0 + 1) < r4) goto label_0x01c970;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x01c96c;

label_0x01c9a0: ;
    goto label_0x01c9ac;
    r8 = hook_or_fn_0x01a350(r2);
    r9 = hook_or_fn_0x01a488(0, 1);

label_0x01c9cc: ;
    return (g_data_0x88c858)(arg0, arg1);
    if ((*stack_chk_guard) != g_data_0x88c858) goto label_0x01c9e8;
    return arg0;

label_0x01c9e8: ;

label_0x01c970: ;
label_0x01c9a8: ;
label_0x01c9ac: ;
    return (DYVal)DYVal();
}

// [0x01c9ec..0x01ca14]
DYVal hook_or_fn_0x01c9ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x01cc50(arg0, arg1, arg2, arg3);
    return (g_data_0x88c868)(arg0, arg1, g_data_0x88c868, arg3);
}

// [0x01ca14..0x01ca40]
DYVal hook_or_fn_0x01ca14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c870)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cc50(arg0, arg1, arg2, arg3);
}

// [0x01ca40..0x01cb2c] // Refs: AWESearchFeedArticleViewController, UIViewController
DYVal hook_or_fn_0x01ca40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if ((g_data_0x88bdbd & 1)) goto label_0x01cb24;
    r1 = [UIViewController class];
    r2 = [DY_SDK_CALL(NSClassFromString, @"AWESearchFeedArticleViewController") isSubclassOfClass:r1];
    if (!r2) goto label_0x01cb24;
    g_data_0x88bdbd = 1;
    r3 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWESearchFeedArticleViewController"), arg1, r1, arg3);
    g_data_0x88c878 = r3;
    DYins_GatedHookMethod("DKFeedCardHooks", DY_SDK_CALL(objc_getClass, "AWESearchFeedArticleViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01cb80, 0x88c880);
    r4 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWESearchFeedArticleViewController"), @selector(lynxEngineDidMount:), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01cb80);
    if (!r4) goto label_0x01caec;
    r5 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWESearchFeedArticleViewController"), @selector(lynxEngineDidMount:), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01cb80);
    DYins_GatedHookMethod("DKFeedCardHooks", DY_SDK_CALL(objc_getClass, "AWESearchFeedArticleViewController"), @selector(lynxEngineDidMount:), &hook_or_fn_0x01cba8, 0x88c888);

label_0x01caec: ;
    r6 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWESearchFeedArticleViewController"), @selector(updateModel:));
    if (!r6) goto label_0x01cb24;
    r7 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWESearchFeedArticleViewController"), @selector(updateModel:));
    return DYins_GatedHookMethod("DKFeedCardHooks", DY_SDK_CALL(objc_getClass, "AWESearchFeedArticleViewController"), @selector(updateModel:), &hook_or_fn_0x01cbd0);

label_0x01cb24: ;
    return v0;
}

// [0x01cb2c..0x01cb7c]
DYVal hook_or_fn_0x01cb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0, v19;
    r1 = DY_SDK_CALL(dladdr, arg0, &local_0x0, arg2, arg3);
    if (!r1) goto label_0x01cb74;
    if (!v19) goto label_0x01cb74;
    r2 = DY_SDK_CALL(strrchr, v19, 47, arg2, arg3);
    r3 = DY_SDK_CALL(strcmp, ((r2 == 0) ? v19 : (r2 + 1)), "AWESearchFramework", arg2, arg3);
    if (r3) goto label_0x01cb74;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x01cb7c, arg2, arg3);

label_0x01cb74: ;
    return v0;
}

// [0x01cb7c..0x01cb80] // GlobalBlock struct @ 0x7399d8
DYVal __global_block_invoke_0x01cb7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x01ca40(arg0, arg1, arg2, arg3);
}

// [0x01cb80..0x01cba8]
DYVal hook_or_fn_0x01cb80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88c880)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x01cbf8(arg0, 0, arg2, arg3);
}

#pragma mark - @implementation DKChatMenuIconState

@implementation DKChatMenuIconState

// [0x01b0b4..0x01b0b8]
- (id)tintColor {
    return self->_tintColor;
}

// [0x01b0b8..0x01b0d4]
- (void)setTintColor:(id)tintColor {
    self->_tintColor = tintColor;
    return;
}

// [0x01b0d4..0x01b0d8]
- (BOOL)forceTemplate {
    return self->_forceTemplate;
}

// [0x01b0d8..0x01b0dc]
- (void)setForceTemplate:(BOOL)forceTemplate {
    self->_forceTemplate = forceTemplate;
    return;
}

// [0x01b0dc..0x01b0e0]
- (id)nativeImage {
    return self->_nativeImage;
}

// [0x01b0e0..0x01b0fc]
- (void)setNativeImage:(id)nativeImage {
    self->_nativeImage = nativeImage;
    return;
}

// [0x01b0fc..0x01b100]
- (id)installedImage {
    return self->_installedImage;
}

// [0x01b100..0x01b11c]
- (void)setInstalledImage:(id)installedImage {
    self->_installedImage = installedImage;
    return;
}

// [0x01b11c..0x01b13c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
