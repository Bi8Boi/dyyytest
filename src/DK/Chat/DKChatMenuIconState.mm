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
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(setForceLightStyle:), arg2, arg3);
    if (!(r2 & 1)) goto label_0x01b32c;
    r3 = hook_or_fn_0x01b9a4(arg0, @selector(setForceLightStyle:), arg2, arg3);
    r4 = DYMsg(arg2, @selector(setForceLightStyle:), r3);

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
    r3 = DYMsg(arg0, @selector(emoticonPanelView));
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
    r3 = DYMsg(arg0, @selector(emoticonPanelView));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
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
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x01b4d0;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x01b4d0;
    return hook_or_fn_0x01b81c(arg0, arg1, arg2, arg3);

label_0x01b4d0: ;
    return v0;
}

// [0x01b4d8..0x01b590]
DYVal hook_or_fn_0x01b4d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(arg0, @selector(imageView));
    r2 = hook_or_fn_0x01b61c(r1, arg1, arg2, arg3);
    return (g_data_0x88c7e8)(arg0, arg1, arg2, arg3);
    if (!arg3) goto label_0x01b588;
    r3 = hook_or_fn_0x01b6f4(arg2, arg1, arg2, arg3);
    if (!r3) goto label_0x01b588;
    r4 = DYMsg(arg0, @selector(imageView));
    r5 = DYMsg(arg0, @selector(textLabel));
    r6 = DYMsg(r5, @selector(textColor));
    r7 = hook_or_fn_0x01b728(r4, r6, 1, arg3);
    return r4;

label_0x01b588: ;
    return v0;
}

// [0x01b590..0x01b61c]
DYVal hook_or_fn_0x01b590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdbc, arg2, arg3);
    r2 = DYMsg(r1, @selector(forceTemplate));
    if (!r2) goto label_0x01b600;
    r3 = DYMsg(r1, @selector(setNativeImage:), arg2);
    r4 = DYMsg(arg2, @selector(renderingMode));
    if (r4 == 2) goto label_0x01b5f8;
    r5 = DYMsg(arg2, @selector(imageWithRenderingMode:), 2);
    r6 = DYMsg(r1, @selector(setInstalledImage:), r5);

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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdbc, arg2, arg3);
    if (!r1) goto label_0x01b6e4;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdbc, 0, 1);
    r3 = DYMsg(r1, @selector(tintColor));
    r4 = DYMsg(arg0, @selector(setTintColor:), r3);
    r5 = DYMsg(r1, @selector(installedImage));
    if (!r5) goto label_0x01b6e4;
    r6 = DYMsg(arg0, @selector(image));
    r7 = DYMsg(r1, @selector(installedImage));
    if (r6 != r7) goto label_0x01b6e4;
    r8 = DYMsg(r1, @selector(nativeImage));
    r9 = DYMsg(arg0, @selector(setImage:), r8);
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdbc, arg2, arg3);
    if (r1) goto label_0x01b79c;
    r2 = DYMsg(objc_getClass("DKChatMenuIconState"), @selector(new));
    r3 = DYMsg(arg0, @selector(tintColor));
    r4 = DYMsg(r2, @selector(setTintColor:), r3);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdbc, r2, 1);
    r6 = DYMsg(r2, @selector(setForceTemplate:), arg2);
    r7 = DYMsg(arg0, @selector(image));
    if (!arg2) goto label_0x01b7e0;
    if (!r7) goto label_0x01b7e0;
    r8 = DYMsg(r2, @selector(installedImage));
    if (r7 == r8) goto label_0x01b7e0;
    r9 = DYMsg(arg0, @selector(setImage:), r7);

label_0x01b7e0: ;
    r10 = DYMsg(arg0, @selector(tintColor));
    r11 = DYMsg(r10, @selector(isEqual:), arg1);
    if ((r11 & 1)) goto label_0x01b804;
    r12 = DYMsg(arg0, @selector(setTintColor:), arg1);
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
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(iconView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x01b900;
    r2 = DYMsg(arg0, @selector(iconView));
    if (!r2) goto label_0x01b900;
    r3 = hook_or_fn_0x01b90c(arg0, @selector(iconView), arg2, arg3);
    r4 = DYMsg(r2, @selector(image));
    r5 = DYMsg(r4, @selector(renderingMode));
    if (r5 != 2) goto label_0x01b8ec;
    if (!r3) goto label_0x01b8ec;
    r6 = hook_or_fn_0x01b6f4(r5, @selector(iconView), arg2, arg3);
    if (!r6) goto label_0x01b8ec;
    r7 = hook_or_fn_0x01b9a4(r3, @selector(iconView), arg2, arg3);
    if (!r7) goto label_0x01b8f0;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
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
    g_data_0x88c800 = DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView");
    r1 = DYMsg(arg0, @selector(superview));

label_0x01b954: ;
    if (!DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView")) goto label_0x01b990;
    if (!r1) goto label_0x01b990;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(objc_getClass, "AWEIMEmojiReplyMenuView"));
    if ((r2 & 1)) goto label_0x01b988;
    r3 = DYMsg(r1, @selector(superview));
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
    g_data_0x88b900 = DYCallSDK(objc_getClass, "AWEUIThemeManager");
    if (!DYCallSDK(objc_getClass, "AWEUIThemeManager")) goto label_0x01ba08;
    r1 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(objc_getClass, "AWEUIThemeManager"), @selector(isLightTheme), arg2, arg3);
    if (!(r1 & 1)) goto label_0x01ba08;
    r2 = DYMsg(DYCallSDK(objc_getClass, "AWEUIThemeManager"), @selector(isLightTheme));
    goto label_0x01ba6c;

label_0x01ba08: ;
    r3 = DYMsg(arg0, @selector(window));
    r4 = DYMsg(r3, @selector(windowScene));
    r5 = DYMsg(r4, @selector(traitCollection));
    r6 = DYMsg(r5, @selector(userInterfaceStyle));
    if (r6) goto label_0x01ba64;
    r7 = DYMsg(arg0, @selector(traitCollection));
    r8 = DYMsg(r7, @selector(userInterfaceStyle));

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
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(gradientView), v30, arg3);
    if (!(r1 & 1)) goto label_0x01bad4;
    r2 = DYMsg(arg0, @selector(gradientView));
    goto label_0x01bad8;

label_0x01bad4: ;

label_0x01bad8: ;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b908);
    if (!(arg1 & 1)) goto label_0x01bb70;
    r4 = hook_or_fn_0x01be2c(0, 0x88b908);
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectIsEmpty, r5, 0x88b908);
    if ((r6 & 1)) goto label_0x01bda0;
    r7 = DYMsg(arg0, @selector(layer));
    r8 = DYMsg(r7, @selector(mask));
    if (!r8) goto label_0x01bbd8;
    r9 = DYMsg(arg0, @selector(layer));
    r10 = DYMsg(r9, @selector(mask));
    if (r10 == r3) goto label_0x01bbdc;
    goto label_0x01bda0;

label_0x01bb70: ;
    if (!r3) goto label_0x01bbc0;
    r11 = DYMsg(arg0, @selector(layer));
    r12 = DYMsg(r11, @selector(mask));
    if (r12 != r3) goto label_0x01bbc0;
    r13 = DYMsg(arg0, @selector(layer));
    r14 = DYMsg(r13, @selector(setMask:), 0);

label_0x01bbc0: ;
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b908, 0, 1);
    r16 = hook_or_fn_0x01bdd8(0, 0x88b908, 0, 1);
    goto label_0x01bda0;

label_0x01bbdc: ;
    if (r3) goto label_0x01bc98;
    r17 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r18 = DYMsg(r17, @selector(setStartPoint:), v2);
    r19 = DYMsg(r17, @selector(setEndPoint:), v2);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r21 = DYMsg(r20, @selector(CGColor));
    r22 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r23 = DYMsg(r22, @selector(CGColor));
    r24 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 3);
    r27 = DYMsg(r17, @selector(setColors:), r26);
    r28 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b908, r17, 1);
    r29 = DYCallSDK(CGRectGetHeight, r28, 0x88b908, r17, 1);
    if (!0) goto label_0x01bcc4;
    r30 = DYMsg(0, @selector(frame));
    r31 = DYCallSDK(CGRectGetHeight, r30, 0x88b908, r17, 1);
    if (0.5 <= 1) goto label_0x01bcc4;
    r32 = DYMsg(0, @selector(frame));
    r33 = DYCallSDK(CGRectGetHeight, r32, 0x88b908, r17, 1);

label_0x01bcc4: ;
    if (d12 <= d13) goto label_0x01bcd8;

label_0x01bcd8: ;
    r34 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r35 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r36 = DYMsg(r17, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r37 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 3);
    r39 = DYMsg(r17, @selector(setLocations:), r38);
    r40 = DYMsg(arg0, @selector(layer));
    r41 = DYMsg(r40, @selector(mask));
    if (r41 == r17) goto label_0x01bd98;
    r42 = DYMsg(arg0, @selector(layer));
    r43 = DYMsg(r42, @selector(setMask:), r17);

label_0x01bd98: ;
    r44 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if (stack_chk_guard != stack_chk_guard) goto label_0x01bdd4;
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b8f9, arg2, arg3);
    if (!r1) goto label_0x01be20;
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = DYMsg(arg0, @selector(setHidden:), r2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b8f9, 0, 1);

label_0x01be20: ;
    return arg0;
}

// [0x01be2c..0x01bea8] // Refs: NSNumber
DYVal hook_or_fn_0x01be2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x01be9c;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b8f9, arg2, arg3);
    if (r1) goto label_0x01be90;
    r2 = DYMsg(arg0, @selector(isHidden));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b8f9, r3, 1);
    r5 = DYMsg(arg0, @selector(isHidden));
    if ((r5 & 1)) goto label_0x01be9c;
    r6 = DYMsg(arg0, @selector(setHidden:), 1);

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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x01c120;
    if (!r1) goto label_0x01c120;
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x01c120;
    r3 = DYMsg(g_data_0x88c790, @selector(addObject:), arg0);
    r4 = hook_or_fn_0x01b6f4(r3, 26, arg0, 0);
    if (!(r4 & 1)) goto label_0x01bf58;
    r5 = DYMsg(arg0, @selector(bgView));
    r6 = DYMsg(arg0, @selector(bubbleView));
    if (!r5) goto label_0x01bfe0;
    r7 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r8 = DYMsg(r7, @selector(syncing));
    if ((r8 & 1)) goto label_0x01c110;
    r9 = hook_or_fn_0x01b9a4(arg0, 26, arg0, 1);
    r10 = DKPrefBool(@"DYInsChatMessageMenuGlass", 26, arg0, 1);
    if (!r10) goto label_0x01bfe8;
    r11 = DKPrefBool(@"DYInsChatMessageMenuGlassClear", 26, arg0, 1);
    goto label_0x01bfec;

label_0x01bf58: ;
    r12 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(removeStoreForOwner:), arg0);
    r13 = DYMsg(arg0, @selector(bgView));
    r14 = hook_or_fn_0x01c12c(r13, arg0);
    r15 = DYMsg(arg0, @selector(bubbleView));
    r16 = hook_or_fn_0x01c12c(r15, arg0);
    r17 = DYMsg(arg0, @selector(triangleView));
    r18 = hook_or_fn_0x01bdd8(r17, arg0);
    r19 = DYMsg(arg0, @selector(emoticonPanelView));
    r20 = hook_or_fn_0x01ba7c(r19, 0, arg0);
    goto label_0x01c118;

label_0x01bfe0: ;
    goto label_0x01c11c;

label_0x01bfe8: ;
    r21 = hook_or_fn_0x4e4c24();
    r22 = DYMsg(r7, @selector(beginWithClear:style:), r21, ((r9 != 0) ? 1 : (1 + 1)));
    r23 = DYMsg(r7, @selector(clearBackingOfView:), r19);
    r24 = DYMsg(r7, @selector(clearShadowOfView:), r19);
    if (!r6) goto label_0x01c024;
    r25 = DYMsg(r7, @selector(clearBackingOfView:), r6);
    r26 = DYMsg(r7, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), r19, r19, 0, 1, &local_0x28, v7);
    r27 = DYMsg(r7, @selector(end));
    if (!r26) goto label_0x01c0bc;
    r28 = DYMsg(r26, @selector(frame));
    r29 = DYCallSDK(CGRectIsEmpty, r28, r19, r19);
    if (!r29) goto label_0x01c0bc;
    r30 = DYMsg(r19, @selector(bounds));
    r31 = DYCallSDK(CGRectIsEmpty, r30, r19, r19);
    if ((r31 & 1)) goto label_0x01c0bc;
    r32 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);

label_0x01c0bc: ;
    r33 = hook_or_fn_0x01c350(r19);
    r34 = hook_or_fn_0x01c350(r6);
    r35 = DYMsg(arg0, @selector(triangleView));
    r36 = hook_or_fn_0x01be2c(r35);
    r37 = DYMsg(arg0, @selector(emoticonPanelView));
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b8f8, arg2, arg3);
    if (!r1) goto label_0x01c1d8;
    r2 = DYMsg(r1, @selector(radius));
    r3 = DYMsg(arg0, @selector(layer));
    r4 = DYMsg(r3, @selector(setCornerRadius:), d0);
    r5 = DYMsg(r1, @selector(curve));
    if (!r5) goto label_0x01c1c8;
    r6 = DYMsg(r1, @selector(curve));
    r7 = DYMsg(arg0, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerCurve:), r6);

label_0x01c1c8: ;
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b8f8, 0, 1);

label_0x01c1d8: ;
    return arg0;
}

// [0x01c1e4..0x01c34c] // Refs: NSArray
DYVal hook_or_fn_0x01c1e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(topAnchor));
    r2 = DYMsg(arg0[0x20], @selector(topAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:), r2);
    r4 = DYMsg(arg1, @selector(bottomAnchor));
    r5 = DYMsg(arg0[0x20], @selector(bottomAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:), r5);
    r7 = DYMsg(arg1, @selector(leadingAnchor));
    r8 = DYMsg(arg0[0x20], @selector(leadingAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:), r8);
    r10 = DYMsg(arg1, @selector(trailingAnchor));
    r11 = DYMsg(arg0[0x20], @selector(trailingAnchor));
    r12 = DYMsg(r10, @selector(constraintEqualToAnchor:), r11);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x01c348;
    return r13;

label_0x01c348: ;
    return (DYVal)DYVal();
}

// [0x01c34c..0x01c350]
DYVal hook_or_fn_0x01c34c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x01c350..0x01c48c] // Refs: DKChatMenuCornerState
DYVal hook_or_fn_0x01c350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d8 = 0.0;
    if (!arg0) goto label_0x01c480;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b8f8, arg2, arg3);
    if (r1) goto label_0x01c3f8;
    r2 = DYMsg(objc_getClass("DKChatMenuCornerState"), @selector(new));
    r3 = DYMsg(arg0, @selector(layer));
    r4 = DYMsg(r3, @selector(cornerRadius));
    r5 = DYMsg(r2, @selector(setRadius:), arg2);
    r6 = DYMsg(arg0, @selector(layer));
    r7 = DYMsg(r6, @selector(cornerCurve));
    r8 = DYMsg(r2, @selector(setCurve:), r7);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b8f8, r2, 1);

label_0x01c3f8: ;
    r10 = DYMsg(arg0, @selector(layer));
    r11 = DYMsg(r10, @selector(cornerRadius));
    if (d8 == 16) goto label_0x01c430;
    r12 = DYMsg(arg0, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerRadius:), 16);

label_0x01c430: ;
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(r14, @selector(cornerCurve));
    r16 = DYMsg(r15, @selector(isEqualToString:), DYVal(kCACornerCurveContinuous));
    if ((r16 & 1)) goto label_0x01c480;
    r17 = DYMsg(arg0, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));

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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x01c56c;
    r2 = DYMsg(g_data_0x88c790, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x01c558;

label_0x01c52c: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x01c53c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x01bea8((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x01c530;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x01c52c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01c588;
    return r2;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x01c588;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x01c58c, &local_0x0, &local_0x48);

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
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(superview));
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
    r3 = DYMsg(arg0, @selector(viewIfLoaded));
    r4 = DYMsg(r3, @selector(superview));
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
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x01c9a0;

label_0x01c96c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x01c97c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x01c97c: ;
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"HunterBulletContainerView"));
    if ((r6 & 1)) goto label_0x01c9a8;
    if ((0 + 1) < r4) goto label_0x01c970;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x01c96c;

label_0x01c9a0: ;
    goto label_0x01c9ac;
    r8 = hook_or_fn_0x01a350(r2);
    r9 = hook_or_fn_0x01a488(0, 1);

label_0x01c9cc: ;
    return (g_data_0x88c858)(arg0, arg1);
    if (stack_chk_guard != g_data_0x88c858) goto label_0x01c9e8;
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
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWESearchFeedArticleViewController"), @selector(isSubclassOfClass:), r1);
    if (!r2) goto label_0x01cb24;
    g_data_0x88bdbd = 1;
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchFeedArticleViewController"), arg1, r1, arg3);
    g_data_0x88c878 = r3;
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESearchFeedArticleViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01cb80, 0x88c880);
    r4 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESearchFeedArticleViewController"), @selector(lynxEngineDidMount:), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01cb80);
    if (!r4) goto label_0x01caec;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchFeedArticleViewController"), @selector(lynxEngineDidMount:), @selector(viewDidLayoutSubviews), &hook_or_fn_0x01cb80);
    DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESearchFeedArticleViewController"), @selector(lynxEngineDidMount:), &hook_or_fn_0x01cba8, 0x88c888);

label_0x01caec: ;
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWESearchFeedArticleViewController"), @selector(updateModel:));
    if (!r6) goto label_0x01cb24;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWESearchFeedArticleViewController"), @selector(updateModel:));
    return DYins_GatedHookMethod("DKFeedCardHooks", DYCallSDK(objc_getClass, "AWESearchFeedArticleViewController"), @selector(updateModel:), &hook_or_fn_0x01cbd0);

label_0x01cb24: ;
    return v0;
}

// [0x01cb2c..0x01cb7c]
DYVal hook_or_fn_0x01cb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0, v19;
    r1 = DYCallSDK(dladdr, arg0, &local_0x0, arg2, arg3);
    if (!r1) goto label_0x01cb74;
    if (!v19) goto label_0x01cb74;
    r2 = DYCallSDK(strrchr, v19, 47, arg2, arg3);
    r3 = DYCallSDK(strcmp, ((r2 == 0) ? v19 : (r2 + 1)), "AWESearchFramework", arg2, arg3);
    if (r3) goto label_0x01cb74;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x01cb7c, arg2, arg3);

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


@end
