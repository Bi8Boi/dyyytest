// ============================================================================
//  DIFeedbackAttachment.mm
//  Subsystem : DI / Features
//  Hierarchy : DIFeedbackAttachment : NSObject
//  Layout    : Binary Class @ 0x8871b8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 13 methods, 40 helper/hook funcs
//  Pref Keys : DYInsBottomInputGlass, DYInsBottomInputGlassClear, DYInsDanmakuInputGlass
//  Class Refs: AWECommentInputBackgroundView, AWECommentInputViewController, AWECommentInputViewSwiftImpl.CommentInputContainerView, AWECommentInputViewSwiftImpl.CommentInputViewMiddleContainer, AWECommentMiniEmoticonPanelView, AWEIMEmoticonPanelBoxView, AWEIMFeedBottomQuickEmojiInputBar, NSHashTable (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x384108..0x384390] // Refs: NSMutableArray, UILabel, UIVisualEffectView
DYVal hook_or_fn_0x384108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x3841f0;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x3841bc;
    r2 = DYMsg(r1, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, v30, arg2, arg3);
    r4 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(isEqualToString:), @"AWECommentInputBackgroundView");
    if ((r4 & 1)) goto label_0x3841e8;
    r5 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(containsString:), @"CommentContainer");
    if ((r5 & 1)) goto label_0x3841e8;
    r6 = DYMsg(((r3 == 0) ? DYVal(@"" ) : DYVal(r3)), @selector(containsString:), @"CommentPanel");
    if ((r6 & 1)) goto label_0x3841e8;
    r7 = DYMsg(r1, @selector(superview));
    if (r7) goto label_0x38415c;

label_0x3841bc: ;
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bc10);
    if (!r8) goto label_0x38420c;
    r9 = DYMsg(r8, @selector(boolValue));
    goto label_0x384384;

label_0x3841f0: ;
    if (stack_chk_guard != v8) goto label_0x38438c;
    return arg0;

label_0x38420c: ;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x384368;
    if (0 > 0x4f) goto label_0x384368;
    r12 = DYMsg(r10, @selector(firstObject));
    r13 = DYMsg(r10, @selector(removeObjectAtIndex:), 0);
    r14 = DYMsg(r12, @selector(accessibilityLabel));
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x384290;
    r16 = DYMsg(r14, @selector(containsString:), @"弹幕");
    if (!(r16 & 1)) goto label_0x384290;
    goto label_0x384358;

label_0x384290: ;
    r17 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r12, r17);
    if (!(r18 & 1)) goto label_0x3842d4;
    r19 = DYMsg(r12, @selector(text));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x3842d0;
    r21 = DYMsg(r19, @selector(containsString:), @"弹幕");
    if (!(r21 & 1)) goto label_0x3842d0;
    goto label_0x384354;
    r22 = DYMsg(r12, @selector(subviews));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r23) goto label_0x384350;

label_0x3842fc: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x38430c;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x38430c: ;
    r25 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r25);
    if ((r26 & 1)) goto label_0x384328;
    r27 = DYMsg(r10, @selector(addObject:), v8[0]);
    if ((0 + 1) < r23) goto label_0x384300;
    r28 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r28) goto label_0x3842fc;
    goto label_0x384354;

label_0x384350: ;

label_0x384358: ;
    if ((1 & 1)) goto label_0x384238;

label_0x384368: ;
    if (!(1 & 1)) goto label_0x38437c;
    r29 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc10, kCFBooleanTrue, 1);
    goto label_0x3841f4;

label_0x38438c: ;

label_0x38415c: ;
label_0x3841e8: ;
label_0x3841f4: ;
label_0x384238: ;
label_0x3842d0: ;
label_0x3842d4: ;
label_0x384300: ;
label_0x384328: ;
label_0x384354: ;
label_0x38437c: ;
label_0x384384: ;
    return (DYVal)DYVal();
}

// [0x384390..0x38439c] // Keys: DYInsDanmakuInputGlass
DYVal hook_or_fn_0x384390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsDanmakuInputGlass", arg1, arg2, arg3);
}

// [0x38439c..0x38444c]
DYVal hook_or_fn_0x38439c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    double d3 = 0.0;
    if (!arg0) goto label_0x384434;
    r1 = DYMsg(arg0, @selector(getRed:green:blue:alpha:), &local_0x28, &local_0x20, &local_0x18, &local_0x10);
    if (!r1) goto label_0x3843d0;
    goto label_0x3843e4;
    r2 = DYMsg(arg0, @selector(getWhite:alpha:), &local_0x8, &local_0x10);
    if (!r2) goto label_0x384434;

label_0x3843e4: ;
    *arg1 = (d3 > 0.12);
    goto label_0x38443c;

label_0x384434: ;
    *arg1 = 0;
    return 0;

label_0x3843d0: ;
label_0x38443c: ;
    return (DYVal)DYVal();
}

// [0x38444c..0x3846b0] // Refs: NSMutableArray, UIColor, UILabel, UITextView
DYVal hook_or_fn_0x38444c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10, local_0x5f, local_0x60;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x384544;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beab, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3844b8;
    goto label_0x3844cc;

label_0x3844b8: ;
    r4 = DYMsg(arg0, @selector(backgroundColor));

label_0x3844cc: ;
    r5 = hook_or_fn_0x38439c(r4, &local_0x5f);
    if (!(v8 & 1)) goto label_0x3844f0;
    goto label_0x384510;
    r6 = DYMsg(arg0, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6, &local_0x5f);
    r8 = DYMsg(r7, @selector(isEqualToString:), @"AWECommentInputBackgroundView");
    if (!0) goto label_0x38453c;
    r9 = DYMsg(arg0, @selector(superview));
    if (!r9) goto label_0x384544;
    goto label_0x384488;
    if (!r8) goto label_0x384694;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x384678;
    if (0 > 39) goto label_0x384678;
    r12 = DYMsg(r10, @selector(firstObject));
    r13 = DYMsg(r10, @selector(removeObjectAtIndex:), 0);
    r14 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r12, r14, 0);
    if (!(r15 & 1)) goto label_0x3845d0;

label_0x3845a0: ;
    r16 = DYMsg(r12, @selector(textColor));
    r17 = hook_or_fn_0x38439c(r16, &local_0x5f);
    if ((0 & 1)) goto label_0x384688;
    goto label_0x384608;

label_0x3845d0: ;
    r18 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r12, r18);
    if (!(r19 & 1)) goto label_0x384608;
    r20 = DYMsg(r12, @selector(isHidden));
    if ((r20 & 1)) goto label_0x384608;
    r21 = DYMsg(r12, @selector(text));
    r22 = DYMsg(r21, @selector(length));
    if (r22) goto label_0x3845a0;
    r23 = DYMsg(r12, @selector(subviews));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (!r24) goto label_0x384668;

label_0x384628: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x384638;
    r25 = DYCallSDK(objc_enumerationMutation, r23);
    r26 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r26);
    if ((r27 & 1)) goto label_0x384650;
    r28 = DYMsg(r10, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r24) goto label_0x38462c;
    r29 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x60, 16);
    if (r29) goto label_0x384628;

label_0x384668: ;
    goto label_0x384568;

label_0x384678: ;
    r30 = hook_or_fn_0x457224(arg0);
    goto label_0x384690;

label_0x384688: ;
    if (stack_chk_guard != v8) goto label_0x3846ac;
    return arg0;

label_0x3846ac: ;

label_0x384488: ;
label_0x3844f0: ;
label_0x384510: ;
label_0x38453c: ;
label_0x384544: ;
label_0x384568: ;
label_0x384608: ;
label_0x38462c: ;
label_0x384638: ;
label_0x384650: ;
label_0x384690: ;
label_0x384694: ;
    return (DYVal)DYVal();
}

// [0x3846b0..0x38474c] // Refs: NSNull
DYVal hook_or_fn_0x3846b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x38473c;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beaa, arg2, arg3);
    if (r1) goto label_0x384738;
    r2 = DYMsg(arg0, @selector(backgroundColor));
    if (r2) goto label_0x384718;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x384718: ;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beab, r3, 1);
    if (r2) goto label_0x38472c;
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beaa, kCFBooleanTrue, 1);
    r6 = DYMsg(arg0, @selector(setBackgroundColor:), arg1);
    return arg0;

label_0x38472c: ;
label_0x384738: ;
label_0x38473c: ;
    return (DYVal)DYVal();
}

// [0x38474c..0x3847cc] // Refs: UIColor
DYVal hook_or_fn_0x38474c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal cond;
    if (!arg0) goto label_0x3847c0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beaa, arg2, arg3);
    if (!r1) goto label_0x3847c0;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beab, arg2, arg3);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    r5 = DYMsg(arg0, @selector(setBackgroundColor:), ((cond != 0) ? DYVal(r2 ) : DYVal(0)));
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beaa, 0, 1);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beab, 0, 1);

label_0x3847c0: ;
    return arg0;
}

// [0x3847cc..0x384c28] // Refs: NSString, UIBlurEffect, UIColor, UIGlassEffect
DYVal hook_or_fn_0x3847cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal v0, v2, v3, v30, v4, v5, w1;
    double d0 = 0.0, d1 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x384b94;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x384b90;
    r2 = DYCallSDK(CGRectGetWidth, r1, arg1, arg2, v30);
    if (d0 > 24) goto label_0x384b90;
    r3 = DYCallSDK(CGRectGetHeight, r2, arg1, arg2, v30);
    if (d13 > 20) goto label_0x384b94;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beac, arg2, v30);
    r5 = hook_or_fn_0x45a5f0(r4, 0x88beac, arg2, v30);
    if ((r5 & 1)) goto label_0x38486c;
    r6 = hook_or_fn_0x45aa1c(r5, 0x88beac, arg2, v30);

label_0x38486c: ;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%d_%d_%d_%.1f_%lu_%.2.0f");
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bead, @"%d_%d_%d_%.1f_%lu_%.2.0f");
    if (!r4) goto label_0x38490c;
    r9 = DYMsg(r4, @selector(frame));
    r10 = DYCallSDK(CGRectEqualToRect, r9, 0x88bead, @"%d_%d_%d_%.1f_%lu_%.2.0f");
    if ((r10 & 1)) goto label_0x3848e4;
    r11 = DYMsg(r4, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x3848e4: ;
    r12 = DYMsg(r4, @selector(superview));
    if (r12 == arg0) goto label_0x384964;
    r13 = DYMsg(r4, @selector(removeFromSuperview));
    r14 = DYMsg(arg0, @selector(insertSubview:atIndex:), r4, 0);
    goto label_0x38499c;
    r15 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r17 = DYMsg(r15, @selector(setUserInteractionEnabled:), 0);
    r18 = DYMsg(r15, @selector(setClipsToBounds:), 1);
    r19 = DYMsg(r15, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r21 = DYMsg(arg0, @selector(insertSubview:atIndex:), r15, 0);
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beac, r15, 1);
    goto label_0x38499c;

label_0x384964: ;
    r23 = DYMsg(arg0, @selector(subviews));
    r24 = DYMsg(r23, @selector(firstObject));
    if (r24 == r15) goto label_0x38499c;
    r25 = DYMsg(arg0, @selector(sendSubviewToBack:), r15);

label_0x38499c: ;
    r26 = DYMsg(r15, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), d0);
    r28 = DYMsg(r15, @selector(layer));
    r29 = DYMsg(r28, @selector(setMaskedCorners:), 15);
    r30 = DYMsg(r15, @selector(setClipsToBounds:), 1);
    r31 = DYMsg(0, @selector(isEqualToString:), r7);
    if ((r31 & 1)) goto label_0x384b88;
    if (!r5) goto label_0x384a94;
    r32 = hook_or_fn_0x45f328(r15, r7);
    r33 = hook_or_fn_0x45a5f0(r32, r7);
    if (!r33) goto label_0x384aec;
    r34 = hook_or_fn_0x038560(r33, 26, 0, 0);
    if (!r34) goto label_0x384aec;
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x384aec;
    r35 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:", 26, 0, 0);
    r36 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r35, 0, 0);
    if (!(r36 & 1)) goto label_0x384aec;
    r37 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r35, arg2);
    if (!r37) goto label_0x384aec;
    if (!arg1) goto label_0x384bb0;
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, 0, v4, v5);
    goto label_0x384be0;
    r39 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((arg1 != 0) ? DYVal(16 ) : DYVal(11)));
    r40 = DYMsg(r15, @selector(setEffect:), r39);
    r41 = hook_or_fn_0x45f55c(r15, arg1, arg2, 0);
    r42 = DYMsg(r15, @selector(layer));
    r43 = DYMsg(r42, @selector(setMaskedCorners:), 15);
    r44 = DYMsg(r15, @selector(setClipsToBounds:), 1);
    goto label_0x384b7c;
    r45 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r42 != 0) ? DYVal(16 ) : DYVal(11)));
    r46 = DYMsg(r15, @selector(setEffect:), r45);
    r47 = DYMsg(r15, @selector(layer));
    r48 = DYMsg(r47, @selector(setBorderWidth:), 0.0);
    r49 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r45, 0);
    r50 = DYMsg(r49, @selector(CGColor));
    r51 = DYMsg(r15, @selector(layer));
    r52 = DYMsg(r51, @selector(setBorderColor:), r50);

label_0x384b7c: ;
    r53 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bead, r7, 1);

label_0x384b94: ;
    return arg0;

label_0x384bb0: ;
    r54 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x384be0: ;
    r55 = DYMsg(r51, @selector(setValue:forKey:), v0, @"tintColor");
    r56 = DYMsg(r51, @selector(setValue:forKey:), kCFBooleanTrue, @"interactive");
    goto label_0x384b08;
    if (w1 != 1) goto label_0x384c24;
    r57 = DYCallSDK(objc_begin_catch, v0, kCFBooleanTrue, @"interactive");
    r58 = DYCallSDK(objc_end_catch, r57, kCFBooleanTrue, @"interactive");
    goto label_0x384b08;

label_0x384c24: ;
    r59 = __Unwind_Resume();

label_0x38490c: ;
label_0x384a94: ;
label_0x384aec: ;
label_0x384b08: ;
label_0x384b88: ;
label_0x384b90: ;
    return (DYVal)DYVal();
}

// [0x384c28..0x384c8c]
DYVal hook_or_fn_0x384c28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x45a5f0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x384c80;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beac, arg2, arg3);
    if (!r2) goto label_0x384c7c;
    r3 = DYMsg(r2, @selector(setOverrideUserInterfaceStyle:), ((arg2 != 0) ? 0 : ((arg1 == 0) ? 1 : (1 + 1))));

label_0x384c80: ;
    return arg0;

label_0x384c7c: ;
    return (DYVal)DYVal();
}

// [0x384c8c..0x384ce8]
DYVal hook_or_fn_0x384c8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x384cdc;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beac, arg2, arg3);
    if (!r1) goto label_0x384cd8;
    r2 = hook_or_fn_0x45f328(r1, 0x88beac, arg2, arg3);
    r3 = DYMsg(r1, @selector(removeFromSuperview));
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beac, 0, 1);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bead, 0, 1);

label_0x384cdc: ;
    return arg0;

label_0x384cd8: ;
    return (DYVal)DYVal();
}

// [0x384ce8..0x384d40] // GlobalBlock struct @ 0x748e98 | Keys: DYInsBottomInputGlass, DYInsBottomInputGlassClear
DYVal __global_block_invoke_0x384ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsBottomInputGlass", @"DYInsBottomInputGlassClear", @"评论输入框与表情栏液态", __global_block_0x384d40);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsBottomInputGlassClear", @"评论输入框与表情栏液态", __global_block_0x384d40);
    return r1;
}

// [0x384d40..0x384d5c] // GlobalBlock struct @ 0x748eb8
DYVal __global_block_invoke_0x384d40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x382a60(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x384d54;
    r2 = hook_or_fn_0x382a90(r1, arg1, arg2, arg3);

label_0x384d54: ;
    return hook_or_fn_0x384d5c();
}

// [0x384d5c..0x384d74]
DYVal hook_or_fn_0x384d5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x384d74, arg2, arg3);
}

// [0x384d74..0x385050] // GlobalBlock struct @ 0x748f78 | Refs: AWECommentInputBackgroundView, AWECommentMiniEmoticonPanelView, UIApplication, UIWindowScene
DYVal __global_block_invoke_0x384d74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10, local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x2d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(g_data_0x88efe0, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xf0), 16);
    if (!r2) goto label_0x384e30;

label_0x384dc0: ;

label_0x384dc4: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x384dd4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x384dd4: ;
    r4 = DYMsg(v8[0], @selector(isViewLoaded));
    if (!r4) goto label_0x384e18;
    r5 = DYMsg(v8[0], @selector(view));
    if (!r5) goto label_0x384e18;
    r6 = DYMsg(v8[0], @selector(view));
    r7 = hook_or_fn_0x385050(r6);
    if ((0 + 1) < r2) goto label_0x384dc4;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xf0), 16);
    if (r8) goto label_0x384dc0;
    r9 = DYMsg(g_data_0x88efe8, @selector(allObjects));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (!r10) goto label_0x384e94;

label_0x384e64: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x384e74;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x385050((*DYVal(v8))[0]);
    if ((0 + 1) < r10) goto label_0x384e68;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x2d0, 16);
    if (r13) goto label_0x384e64;
    r14 = DYMsg(g_data_0x88eff0, @selector(allObjects));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (!r15) goto label_0x384ef8;

label_0x384ec4: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x384ed4;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x384ed4: ;
    r17 = hook_or_fn_0x385748(v8[0]);
    if ((0 + 1) < r15) goto label_0x384ec8;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x250, 16);
    if (r18) goto label_0x384ec4;
    r19 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r20 = DYMsg(r19, @selector(connectedScenes));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (!r21) goto label_0x385034;

label_0x384f6c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x384f80;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x384f80: ;
    r23 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r23);
    if (!(r24 & 1)) goto label_0x38501c;
    r25 = DYMsg(v8[0], @selector(windows));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (!r26) goto label_0x385014;

label_0x384fc4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x384fd4;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x384fd4: ;
    r28 = DYMsg(v8[0], @selector(isHidden));
    if ((r28 & 1)) goto label_0x384ffc;
    r29 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x384ffc;
    r30 = hook_or_fn_0x3859c8(v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"), DYCallSDK(NSClassFromString, @"AWECommentMiniEmoticonPanelView"), 0);
    if ((0 + 1) < r26) goto label_0x384fc8;
    r31 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x150, 16);
    if (r31) goto label_0x384fc4;
    if ((0 + 1) < r21) goto label_0x384f74;
    r32 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x1d0, 16);
    if (r32) goto label_0x384f6c;
    if (stack_chk_guard != v8) goto label_0x38504c;
    return r20;

label_0x38504c: ;

label_0x384e18: ;
label_0x384e30: ;
label_0x384e68: ;
label_0x384e74: ;
label_0x384e94: ;
label_0x384ec8: ;
label_0x384ef8: ;
label_0x384f74: ;
label_0x384fc8: ;
label_0x384ffc: ;
label_0x385014: ;
label_0x38501c: ;
label_0x385034: ;
    return (DYVal)DYVal();
}

// [0x385050..0x385748] // Refs: NSMutableArray, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x385050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x220, local_0x2a0, local_0x320, local_0x3a0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d15 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x38572c;
    r1 = hook_or_fn_0x385aec(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x385af8(r1, v30, arg2, arg3);
    r3 = hook_or_fn_0x38444c(arg0, v30, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x385724;
    r6 = DYMsg(r4, @selector(firstObject));
    r7 = DYMsg(r4, @selector(removeObjectAtIndex:), 0);
    r8 = DYMsg(r6, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, v30, 0, arg3);
    r10 = DYMsg(r9, @selector(containsString:), @"CommentInputContainerView");
    if (!r10) goto label_0x385270;
    if (!r1) goto label_0x38556c;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = hook_or_fn_0x3846b0(r6, r11, @"CommentInputContainerView", arg3);
    r13 = DYMsg(r6, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3a0, 16);
    if (!r14) goto label_0x3855dc;

label_0x3851b0: ;

label_0x3851b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3851c4;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x3851c4: ;
    r16 = DYMsg(v8[0], @selector(class));
    r17 = DYCallSDK(NSStringFromClass, r16);
    r18 = DYMsg(r17, @selector(isEqualToString:), @"UIView");
    if (!r18) goto label_0x385240;
    r19 = DYMsg(v8[0], @selector(subviews));
    r20 = DYMsg(r19, @selector(count));
    if (r20) goto label_0x38523c;
    r21 = DYMsg(v8[0], @selector(bounds));
    r22 = DYCallSDK(CGRectGetWidth, r21, @"UIView");
    r23 = DYMsg(r6, @selector(bounds));
    r24 = DYCallSDK(CGRectGetWidth, r23, @"UIView");
    if (d10 < (d0 * d15)) goto label_0x385240;
    r25 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r26 = hook_or_fn_0x3846b0(v8[0], r25, @"UIView");
    if ((0 + 1) < r14) goto label_0x3851b4;
    r27 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x3a0, 16);
    if (r27) goto label_0x3851b0;
    goto label_0x3855dc;

label_0x385270: ;
    r28 = DYMsg(r9, @selector(containsString:), @"CommentInputViewMiddleContainer");
    if (!r28) goto label_0x3855e0;
    if (!r1) goto label_0x385660;
    r29 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r30 = hook_or_fn_0x3846b0(r6, r29, @"CommentInputViewMiddleContainer");
    r31 = DYMsg(r6, @selector(bounds));
    r32 = DYCallSDK(CGRectGetWidth, r31, r29, @"CommentInputViewMiddleContainer");
    r33 = DYCallSDK(CGRectGetHeight, r32, r29, @"CommentInputViewMiddleContainer");
    if (d11 < 40) goto label_0x385380;
    r34 = hook_or_fn_0x3847cc(r6, r3, r2);
    r35 = DYMsg(r6, @selector(subviews));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a0, 16);
    if (!r36) goto label_0x385714;

label_0x3853c4: ;

label_0x3853c8: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4041000000000000)))) goto label_0x3853d8;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x3853d8: ;
    r38 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r38);
    if ((r39 & 1)) goto label_0x385544;
    r40 = DYMsg(v8[0], @selector(class));
    r41 = DYCallSDK(NSStringFromClass, r40, r38);
    r42 = DYMsg(r41, @selector(isEqualToString:), @"UIView");
    if (!r42) goto label_0x385540;
    r43 = DYMsg(v8[0], @selector(subviews));
    r44 = DYMsg(r43, @selector(count));
    if (r44) goto label_0x385540;
    r45 = DYMsg(v8[0], @selector(bounds));
    r46 = DYCallSDK(CGRectGetWidth, r45, r38, @"UIView");
    r47 = DYMsg(v8[0], @selector(bounds));
    r48 = DYCallSDK(CGRectGetHeight, r47, r38, @"UIView");
    if (d11 < d12) goto label_0x385478;
    if (d0 > d8) goto label_0x385478;
    if (d10 <= 68) goto label_0x3854a0;
    if (!(r3 & 1)) goto label_0x3854d4;
    goto label_0x3854dc;

label_0x385478: ;
    if (d0 < d9) goto label_0x385540;
    r49 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r50 = hook_or_fn_0x3846b0(v8[0], r49);
    goto label_0x38553c;

label_0x3854a0: ;
    r51 = DYMsg(v0, @selector(clearColor));
    r52 = hook_or_fn_0x3846b0(v8[0], r51);
    r53 = DYMsg(v8[0], @selector(layer));
    r54 = DYMsg(r53, @selector(setBorderWidth:), 0.0);
    goto label_0x38553c;

label_0x3854d4: ;

label_0x3854dc: ;
    r55 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r56 = hook_or_fn_0x3846b0(v8[0], r55);
    r57 = DYMsg(v8[0], @selector(layer));
    r58 = DYMsg(r57, @selector(setCornerRadius:), 14);
    r59 = DYMsg(v8[0], @selector(layer));
    r60 = DYMsg(r59, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r61 = DYMsg(v8[0], @selector(layer));
    r62 = DYMsg(r61, @selector(setBorderWidth:), 0.0);
    if ((0 + 1) < r36) goto label_0x3853c8;
    r63 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2a0, 16);
    if (r63) goto label_0x3853c4;
    goto label_0x385710;

label_0x38556c: ;
    r64 = hook_or_fn_0x38474c(r6);
    r65 = DYMsg(r6, @selector(subviews));
    r66 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x320, 16);
    if (!r66) goto label_0x3855dc;

label_0x3855a0: ;

label_0x3855a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3855b4;
    r67 = DYCallSDK(objc_enumerationMutation, r65);

label_0x3855b4: ;
    r68 = hook_or_fn_0x38474c(v8[0]);
    if ((0 + 1) < r66) goto label_0x3855a4;
    r69 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x320, 16);
    if (r69) goto label_0x3855a0;
    r70 = DYMsg(r4, @selector(count));
    if (r70 > 0x9f) goto label_0x385718;
    r71 = DYMsg(r6, @selector(subviews));
    r72 = DYMsg(r71, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (!r72) goto label_0x385714;

label_0x385614: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x385624;
    r73 = DYCallSDK(objc_enumerationMutation, r71);

label_0x385624: ;
    r74 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r75 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r74);
    if ((r75 & 1)) goto label_0x385644;
    r76 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r72) goto label_0x385618;
    r77 = DYMsg(r71, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (r77) goto label_0x385614;
    goto label_0x385714;

label_0x385660: ;
    r78 = hook_or_fn_0x384c8c(r6);
    r79 = hook_or_fn_0x38474c(r6);
    r80 = DYMsg(r6, @selector(subviews));
    r81 = DYMsg(r80, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (!r81) goto label_0x385714;

label_0x3856a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3856b0;
    r82 = DYCallSDK(objc_enumerationMutation, r80);

label_0x3856b0: ;
    r83 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88beaa);
    if (!r83) goto label_0x3856f4;
    r84 = hook_or_fn_0x38474c(v8[0], 0x88beaa);
    r85 = DYMsg(v8[0], @selector(layer));
    r86 = DYMsg(r85, @selector(setBorderWidth:), 0.0);
    if ((0 + 1) < r81) goto label_0x3856a4;
    r87 = DYMsg(r80, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x220, 16);
    if (r87) goto label_0x3856a0;

label_0x385710: ;
    goto label_0x38511c;
    if (stack_chk_guard != v8) goto label_0x385744;
    return arg0;

label_0x385744: ;

label_0x38511c: ;
label_0x38523c: ;
label_0x385240: ;
label_0x385380: ;
label_0x38553c: ;
label_0x385540: ;
label_0x385544: ;
label_0x3855dc: ;
label_0x3855e0: ;
label_0x385618: ;
label_0x385644: ;
label_0x3856a4: ;
label_0x3856f4: ;
label_0x385714: ;
label_0x385718: ;
label_0x385724: ;
label_0x38572c: ;
    return (DYVal)DYVal();
}

// [0x385748..0x3859c8] // Refs: UICollectionView, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x385748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x10, local_0x110, local_0x50, local_0x90;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x3859ac;
    r1 = hook_or_fn_0x385aec(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x385af8(r1, v30, arg2, arg3);
    r3 = hook_or_fn_0x38444c(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x385900;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = hook_or_fn_0x3846b0(arg0, r4, arg2, arg3);
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r7) goto label_0x385884;

label_0x3857e8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3857f8;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r9);
    if ((r10 & 1)) goto label_0x385870;
    r11 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r11);
    if (!(r12 & 1)) goto label_0x385838;

label_0x38581c: ;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = hook_or_fn_0x3846b0((*DYVal(v8))[0], r13);
    goto label_0x38586c;
    r15 = DYMsg((*DYVal(v8))[0], @selector(class));
    r16 = DYCallSDK(NSStringFromClass, r15, r13);
    r17 = DYMsg(r16, @selector(isEqualToString:), @"UIView");
    if (!r17) goto label_0x38586c;
    r18 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r19 = DYCallSDK(CGRectGetHeight, r18, r13, @"UIView");
    if (d8 <= d9) goto label_0x38581c;
    goto label_0x385870;
    if ((0 + 1) < r7) goto label_0x3857ec;
    r20 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r20) goto label_0x3857e8;
    r21 = DYMsg(arg0, @selector(bounds));
    r22 = DYCallSDK(CGRectGetWidth, r21, r13, &local_0x10, &local_0x90);
    if (d0 < 40) goto label_0x3859ac;
    r23 = DYCallSDK(CGRectGetHeight, r22, r13, &local_0x10, &local_0x90);
    if (d0 < 20) goto label_0x3859ac;
    r24 = DYCallSDK(CGRectGetHeight, r23, r13, &local_0x10, &local_0x90);
    r25 = DYCallSDK(CGRectGetHeight, r24, r13, &local_0x10, &local_0x90);
    r26 = DYCallSDK(CGRectGetWidth, r25, r13, &local_0x10, &local_0x90);
    r27 = hook_or_fn_0x3847cc(arg0, r13, &local_0x10, &local_0x90);
    goto label_0x3859ac;

label_0x385900: ;
    r28 = hook_or_fn_0x384c8c(arg0);
    r29 = hook_or_fn_0x38474c(arg0);
    r30 = DYMsg(arg0, @selector(subviews));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r31) goto label_0x3859a8;

label_0x385944: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x385954;
    r32 = DYCallSDK(objc_enumerationMutation, r30);
    r33 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r33);
    if ((r34 & 1)) goto label_0x385988;
    r35 = DYMsg((*DYVal(v8))[0], @selector(class));
    r36 = DYCallSDK(NSStringFromClass, r35, r33);
    r37 = DYMsg(r36, @selector(isEqualToString:), @"UIView");
    if (!r37) goto label_0x385990;

label_0x385988: ;
    r38 = hook_or_fn_0x38474c((*DYVal(v8))[0]);
    if ((0 + 1) < r31) goto label_0x385948;
    r39 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r39) goto label_0x385944;
    if (stack_chk_guard != v8) goto label_0x3859c4;
    return arg0;

label_0x3859c4: ;

label_0x3857ec: ;
label_0x3857f8: ;
label_0x385838: ;
label_0x38586c: ;
label_0x385870: ;
label_0x385884: ;
label_0x385948: ;
label_0x385954: ;
label_0x385990: ;
label_0x3859a8: ;
label_0x3859ac: ;
    return (DYVal)DYVal();
}

// [0x3859c8..0x385aec] // Refs: NSHashTable
DYVal hook_or_fn_0x3859c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x385ad4;
    if (arg3 > 14) goto label_0x385ad4;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x385ad4;
    if (!arg1) goto label_0x385a3c;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x385a3c;
    if (g_data_0x88efe8) goto label_0x385a30;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88efe8 = r3;
    r4 = DYMsg(g_data_0x88efe8, @selector(addObject:), arg0);
    r5 = hook_or_fn_0x385050(arg0, arg1, arg0, arg3);
    goto label_0x385ad4;

label_0x385a3c: ;
    if (!arg2) goto label_0x385a80;
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg2);
    if (!(r6 & 1)) goto label_0x385a80;
    if (g_data_0x88eff0) goto label_0x385a74;
    r7 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eff0 = r7;
    r8 = DYMsg(g_data_0x88eff0, @selector(addObject:), arg0);
    r9 = hook_or_fn_0x385748(arg0, arg2, arg0);
    goto label_0x385ad4;
    r10 = DYMsg(arg0, @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r11) goto label_0x385ad0;

label_0x385a9c: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88eff0))) goto label_0x385aac;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x3859c8((*DYVal(v8))[0], arg1, arg2, 0x88e001);
    if ((0 + 1) < r11) goto label_0x385aa0;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x385a9c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x385ae8;
    return arg0;

label_0x385ae8: ;

label_0x385a30: ;
label_0x385a74: ;
label_0x385a80: ;
label_0x385aa0: ;
label_0x385aac: ;
label_0x385ad0: ;
label_0x385ad4: ;
    return (DYVal)DYVal();
}

// [0x385aec..0x385af8] // Keys: DYInsBottomInputGlass
DYVal hook_or_fn_0x385aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsBottomInputGlass", arg1, arg2, arg3);
}

// [0x385af8..0x385b04] // Keys: DYInsBottomInputGlassClear
DYVal hook_or_fn_0x385af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsBottomInputGlassClear", arg1, arg2, arg3);
}

// [0x385b04..0x385b2c] // GlobalBlock struct @ 0x748e78
DYVal __global_block_invoke_0x385b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x382a60(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x385b24;
    r2 = hook_or_fn_0x384d5c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x38303c(r2, arg1, arg2, arg3);
    return hook_or_fn_0x382b28(r3, arg1, arg2, arg3);

label_0x385b24: ;
    return v0;
}

// [0x385b2c..0x385d48] // GlobalBlock struct @ 0x748f58 | Refs: AWECommentInputBackgroundView, AWECommentInputViewController, AWECommentInputViewSwiftImpl.CommentInputContainerView, AWECommentInputViewSwiftImpl.CommentInputViewMiddleContainer
DYVal __global_block_invoke_0x385b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), arg1, arg2, arg3);
    g_data_0x88f000 = r1;
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(didMoveToWindow), &hook_or_fn_0x385d48, 0x88f008);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(layoutSubviews), &hook_or_fn_0x385de4, 0x88f010);
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputViewController"), DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(layoutSubviews), &hook_or_fn_0x385de4);
    g_data_0x88f018 = r2;
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputViewController"), @selector(viewWillAppear:), &hook_or_fn_0x385e64, 0x88f020);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputViewController"), @selector(viewDidAppear:), &hook_or_fn_0x385f24, 0x88f028);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x385fe4, 0x88f030);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), DYCallSDK(objc_getClass, "AWECommentInputViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x385fe4);
    g_data_0x88f038 = r3;
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), @selector(didMoveToWindow), &hook_or_fn_0x3860a0, 0x88f040);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), @selector(layoutSubviews), &hook_or_fn_0x38613c, 0x88f048);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), @selector(setBackgroundColor:), &hook_or_fn_0x3861bc, 0x88f050);
    r4 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), DYCallSDK(objc_getClass, "AWECommentMiniEmoticonPanelView"), @selector(setBackgroundColor:), &hook_or_fn_0x3861bc);
    g_data_0x88f058 = r4;
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), @selector(didMoveToWindow), &hook_or_fn_0x386270, 0x88f060);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), @selector(layoutSubviews), &hook_or_fn_0x386304, 0x88f068);
    if (!DYCallSDK(objc_getClass, "AWEIMFeedBottomQuickEmojiInputBar")) goto label_0x385cb8;
    r5 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEIMFeedBottomQuickEmojiInputBar"), DYCallSDK(objc_getClass, "AWEIMEmoticonPanelBoxView"), @selector(layoutSubviews), &hook_or_fn_0x386304);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWEIMFeedBottomQuickEmojiInputBar"), @selector(layoutSubviews), &hook_or_fn_0x386368, 0x88f078);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWEIMFeedBottomQuickEmojiInputBar"), @selector(didMoveToWindow), &hook_or_fn_0x386394, 0x88f070);

label_0x385cb8: ;
    if (!DYCallSDK(objc_getClass, "AWECommentInputViewSwiftImpl.CommentInputContainerView")) goto label_0x385d04;
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputViewSwiftImpl.CommentInputContainerView"));
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputViewSwiftImpl.CommentInputContainerView"), @selector(didMoveToWindow), &hook_or_fn_0x3863e0, 0x88f090);
    DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputViewSwiftImpl.CommentInputContainerView"), @selector(layoutSubviews), &hook_or_fn_0x386494, 0x88f088);

label_0x385d04: ;
    if (!DYCallSDK(objc_getClass, "AWECommentInputViewSwiftImpl.CommentInputViewMiddleContainer")) goto label_0x385d40;
    r7 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputViewSwiftImpl.CommentInputViewMiddleContainer"));
    return DYins_GatedHookMethod("DIBottomInputGlass", DYCallSDK(objc_getClass, "AWECommentInputViewSwiftImpl.CommentInputViewMiddleContainer"), @selector(layoutSubviews), &hook_or_fn_0x38651c);

label_0x385d40: ;
    return v0;
}

// [0x385d48..0x385de4] // Refs: NSHashTable
DYVal hook_or_fn_0x385d48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0, v29;
    return (g_data_0x88f008)(arg0, arg1, arg2, arg3);
    if (g_data_0x88efe8) goto label_0x385d94;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88efe8 = r1;
    r2 = DYMsg(g_data_0x88efe8, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x385ddc;
    r4 = hook_or_fn_0x385050(arg0, arg1, arg0, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg0, arg3);

label_0x385ddc: ;
    return v0;

label_0x385d94: ;
    return (DYVal)DYVal();
}

// [0x385de4..0x385e64] // Refs: NSHashTable
DYVal hook_or_fn_0x385de4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f010)(arg0, arg1, arg2, arg3);
    if (g_data_0x88efe8) goto label_0x385e30;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88efe8 = r2;
    r3 = DYMsg(g_data_0x88efe8, @selector(addObject:), arg0);
    r4 = DYMsg(arg0, @selector(window));
    if (!r4) goto label_0x385e5c;
    return hook_or_fn_0x385050(arg0, arg1, arg0, arg3);

label_0x385e5c: ;
    return v0;

label_0x385e30: ;
    return (DYVal)DYVal();
}

// [0x385e64..0x385f24] // Refs: NSHashTable
DYVal hook_or_fn_0x385e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = (g_data_0x88f020)(arg0, arg1, arg2, arg3);
    if (g_data_0x88efe0) goto label_0x385eac;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88efe0 = r2;
    r3 = DYMsg(g_data_0x88efe0, @selector(addObject:), arg0);
    r4 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r4) goto label_0x385f1c;
    r5 = DYMsg(arg0, @selector(view));
    if (!r5) goto label_0x385f1c;
    r6 = DYMsg(arg0, @selector(view));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x385f1c;
    r8 = DYMsg(arg0, @selector(view));
    r9 = hook_or_fn_0x385050(r8, arg1, arg0, arg3);
    return r8;

label_0x385f1c: ;
    return v0;

label_0x385eac: ;
    return (DYVal)DYVal();
}

// [0x385f24..0x385fe4] // Refs: NSHashTable
DYVal hook_or_fn_0x385f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = (g_data_0x88f028)(arg0, arg1, arg2, arg3);
    if (g_data_0x88efe0) goto label_0x385f6c;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88efe0 = r2;
    r3 = DYMsg(g_data_0x88efe0, @selector(addObject:), arg0);
    r4 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r4) goto label_0x385fdc;
    r5 = DYMsg(arg0, @selector(view));
    if (!r5) goto label_0x385fdc;
    r6 = DYMsg(arg0, @selector(view));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x385fdc;
    r8 = DYMsg(arg0, @selector(view));
    r9 = hook_or_fn_0x385050(r8, arg1, arg0, arg3);
    return r8;

label_0x385fdc: ;
    return v0;

label_0x385f6c: ;
    return (DYVal)DYVal();
}

// [0x385fe4..0x3860a0] // Refs: NSHashTable
DYVal hook_or_fn_0x385fe4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    return (g_data_0x88f030)(arg0, arg1, arg2, arg3);
    if (g_data_0x88efe0) goto label_0x386028;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88efe0 = r1;
    r2 = DYMsg(g_data_0x88efe0, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r3) goto label_0x386098;
    r4 = DYMsg(arg0, @selector(view));
    if (!r4) goto label_0x386098;
    r5 = DYMsg(arg0, @selector(view));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x386098;
    r7 = DYMsg(arg0, @selector(view));
    r8 = hook_or_fn_0x385050(r7, arg1, arg0, arg3);
    return r7;

label_0x386098: ;
    return v0;

label_0x386028: ;
    return (DYVal)DYVal();
}

// [0x3860a0..0x38613c] // Refs: NSHashTable
DYVal hook_or_fn_0x3860a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v0, v29;
    return (g_data_0x88f040)(arg0, arg1, arg2, arg3);
    if (g_data_0x88eff0) goto label_0x3860ec;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eff0 = r1;
    r2 = DYMsg(g_data_0x88eff0, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x386134;
    r4 = hook_or_fn_0x385748(arg0, arg1, arg0, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg0, arg3);

label_0x386134: ;
    return v0;

label_0x3860ec: ;
    return (DYVal)DYVal();
}

// [0x38613c..0x3861bc] // Refs: NSHashTable
DYVal hook_or_fn_0x38613c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f048)(arg0, arg1, arg2, arg3);
    if (g_data_0x88eff0) goto label_0x386188;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eff0 = r2;
    r3 = DYMsg(g_data_0x88eff0, @selector(addObject:), arg0);
    r4 = DYMsg(arg0, @selector(window));
    if (!r4) goto label_0x3861b4;
    return hook_or_fn_0x385748(arg0, arg1, arg0, arg3);

label_0x3861b4: ;
    return v0;

label_0x386188: ;
    return (DYVal)DYVal();
}

// [0x3861bc..0x386270] // Refs: UIColor
DYVal hook_or_fn_0x3861bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x385aec(arg2, arg1, arg2, arg3);
    if (!arg2) goto label_0x386258;
    if (!r1) goto label_0x386258;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (arg2 == r2) goto label_0x386258;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beaa, arg2, arg3);
    if (r3) goto label_0x386234;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beab, arg2, 1);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beaa, kCFBooleanTrue, 1);

label_0x386234: ;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    return (g_data_0x88f050)(arg0, arg1, r6);
    goto label_0x386264;

label_0x386258: ;
    return (g_data_0x88f050)(arg0, arg1, arg2);

label_0x386264: ;
    return arg2;
}

// [0x386270..0x386304]
DYVal hook_or_fn_0x386270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x88f060)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x3862f8;
    r3 = hook_or_fn_0x3865b4(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x3862f4;
    r4 = hook_or_fn_0x3832f8(r3, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r3;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;

label_0x3862f4: ;
label_0x3862f8: ;
    return (DYVal)DYVal();
}

// [0x386304..0x386368]
DYVal hook_or_fn_0x386304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88f068)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38635c;
    r3 = hook_or_fn_0x3865b4(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x386358;
    r4 = hook_or_fn_0x3832f8(r3, arg1, arg2, arg3);

label_0x38635c: ;
    return arg0;

label_0x386358: ;
    return (DYVal)DYVal();
}

// [0x386368..0x386394]
DYVal hook_or_fn_0x386368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f078)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x382ba4(arg0, arg1, arg2, arg3);
}

// [0x386394..0x3863e0]
DYVal hook_or_fn_0x386394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f080)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x3863d8;
    return hook_or_fn_0x382ba4(arg0, arg1, arg2, arg3);

label_0x3863d8: ;
    return v0;
}

// [0x3863e0..0x386494] // Refs: NSHashTable
DYVal hook_or_fn_0x3863e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x88f090)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x386488;
    r3 = hook_or_fn_0x384108(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x386488;
    if (g_data_0x88eff8) goto label_0x386458;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eff8 = r4;
    r5 = DYMsg(g_data_0x88eff8, @selector(addObject:), arg0);
    r6 = hook_or_fn_0x3832f8(arg0, arg1, arg0, arg3);
    *&local_0x28 = /* weak */ arg0;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg0, arg3);
    return arg0;

label_0x386458: ;
label_0x386488: ;
    return (DYVal)DYVal();
}

// [0x386494..0x38651c] // Refs: NSHashTable
DYVal hook_or_fn_0x386494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x88f098)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x386510;
    r3 = hook_or_fn_0x384108(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x386510;
    if (g_data_0x88eff8) goto label_0x386508;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eff8 = r4;
    r5 = DYMsg(g_data_0x88eff8, @selector(addObject:), arg0);
    r6 = hook_or_fn_0x3832f8(arg0, arg1, arg0, arg3);

label_0x386510: ;
    return arg0;

label_0x386508: ;
    return (DYVal)DYVal();
}

// [0x38651c..0x3865b4] // Refs: NSHashTable
DYVal hook_or_fn_0x38651c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x88f0a8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x3865a8;
    r3 = hook_or_fn_0x3865b4(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x3865a4;
    if (g_data_0x88eff8) goto label_0x38659c;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eff8 = r4;
    r5 = DYMsg(g_data_0x88eff8, @selector(addObject:), r3);
    r6 = hook_or_fn_0x3832f8(r3, arg1, r3, arg3);

label_0x3865a8: ;
    return arg0;

label_0x38659c: ;
label_0x3865a4: ;
    return (DYVal)DYVal();
}

// [0x3865b4..0x386644]
DYVal hook_or_fn_0x3865b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x38661c;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(containsString:), @"CommentInputContainerView");
    if (r3) goto label_0x386624;
    r4 = DYMsg(arg0, @selector(superview));
    if (r4) goto label_0x3865e0;

label_0x38661c: ;
    goto label_0x386630;

label_0x386624: ;
    r5 = hook_or_fn_0x384108();
    return ((r5 != 0) ? DYVal(r4 ) : DYVal(0));

label_0x3865e0: ;
label_0x386630: ;
    return (DYVal)DYVal();
}

// [0x386644..0x386684]
DYVal hook_or_fn_0x386644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x386678;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x386678;
    r2 = hook_or_fn_0x3832f8(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x386678: ;
    return *(arg0 + 0x20);
}

// [0x386684..0x3866c4]
DYVal hook_or_fn_0x386684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x3866b8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x3866b8;
    r2 = hook_or_fn_0x3832f8(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x3866b8: ;
    return *(arg0 + 0x20);
}

// [0x3866c4..0x386704]
DYVal hook_or_fn_0x3866c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x3866f8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x3866f8;
    r2 = hook_or_fn_0x385748(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x3866f8: ;
    return *(arg0 + 0x20);
}

// [0x386704..0x386744]
DYVal hook_or_fn_0x386704(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x386738;
    r1 = DYMsg(*(arg0 + 0x20), @selector(window));
    if (!r1) goto label_0x386738;
    r2 = hook_or_fn_0x385050(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x386738: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation DIFeedbackAttachment

@implementation DIFeedbackAttachment

// [0x386744..0x386748]
- (id)kind {
    return self->_kind;
}

// [0x386748..0x38674c]
- (void)setKind:(id)kind {
    self->_kind = kind;
    return;
}

// [0x38674c..0x386750]
- (id)filePath {
    return self->_filePath;
}

// [0x386750..0x386754]
- (void)setFilePath:(id)filePath {
    self->_filePath = filePath;
    return;
}

// [0x386754..0x386758]
- (id)origName {
    return self->_origName;
}

// [0x386758..0x38675c]
- (void)setOrigName:(id)origName {
    self->_origName = origName;
    return;
}

// [0x38675c..0x386760]
- (NSUInteger)fileSize {
    return self->_fileSize;
}

// [0x386760..0x386764]
- (void)setFileSize:(NSUInteger)fileSize {
    self->_fileSize = fileSize;
    return;
}

// [0x386764..0x386768]
- (id)thumb {
    return self->_thumb;
}

// [0x386768..0x386784]
- (void)setThumb:(id)thumb {
    self->_thumb = thumb;
    return;
}

// [0x386784..0x386788]
- (id)uploadedMeta {
    return self->_uploadedMeta;
}

// [0x386788..0x38678c]
- (void)setUploadedMeta:(id)uploadedMeta {
    self->_uploadedMeta = uploadedMeta;
    return;
}


@end
