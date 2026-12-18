// ============================================================================
//  DIInsNativeCommentLeftActionProxy.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsNativeCommentLeftActionProxy : NSObject
//  Layout    : Binary Class @ 0x887438 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 4 methods, 44 helper/hook funcs
//  Pref Keys : DYInsCommentGlass
//  Class Refs: AWECommentContainerViewController, AWECommentInputBackgroundView, NSArray, NSAttributedString, NSMutableArray, NSString, UIApplication, UIBezierPath (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3a27fc..0x3a29d4] // Refs: NSArray, NSString
DYVal hook_or_fn_0x3a27fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x28;
    DYVal v1;
    if (!*(arg0 + 0x28)) goto label_0x3a29b8;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comments");
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, @"comments", arg3);
    if (!(r3 & 1)) goto label_0x3a2864;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comments");
    goto label_0x3a2868;

label_0x3a2864: ;
    if (arg0[0x30] != 1) goto label_0x3a28d8;
    r5 = DYMsg(0, @selector(count));
    if ((arg3 & 1)) goto label_0x3a28d8;
    if (r5) goto label_0x3a28d8;
    r6 = hook_or_fn_0x3a1c5c(0, @"/aweme/v1/comment/list/", arg0[0x20], &local_0x28);
    goto label_0x3a29b4;
    r7 = DYMsg(*(arg0 + 0x28), @selector(setIsLoading:), 0);
    r8 = DYMsg(*(arg0 + 0x28), @selector(spinner));
    r9 = DYMsg(r8, @selector(stopAnimating));
    r10 = DYMsg(*(arg0 + 0x28), @selector(awemeID));
    r11 = DYMsg(0, @selector(count));
    r12 = hook_or_fn_0x3a25dc(arg1, @"has_more", 0, &local_0x28);
    r13 = DYMsg(arg2, @selector(localizedDescription));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"item=%@ cnt=%lu hasMore=%lld err=%@");
    r15 = hook_or_fn_0x3748f8(@"ig_comment_list", r14, @"item=%@ cnt=%lu hasMore=%lld err=%@", &local_0x28);
    r16 = DYMsg(*(arg0 + 0x28), @selector(applyLoadedCommentDicts:json:reset:), 0, arg1, arg0[0x30]);
    return arg1;
    r17 = __Unwind_Resume(arg1, r14, 0, arg1);

label_0x3a2868: ;
label_0x3a28d8: ;
label_0x3a29b4: ;
label_0x3a29b8: ;
    return (DYVal)DYVal();
}

// [0x3a29d4..0x3a29d8]
DYVal hook_or_fn_0x3a29d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, 0);
}

// [0x3a29d8..0x3a2a90] // Refs: NSArray
DYVal hook_or_fn_0x3a29d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x3a2a84;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setIsLoading:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(spinner));
    r3 = DYMsg(r2, @selector(stopAnimating));
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comments");
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"comments", arg3);
    if (!(r6 & 1)) goto label_0x3a2a60;
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"comments");
    goto label_0x3a2a64;

label_0x3a2a60: ;
    r8 = DYMsg(*(arg0 + 0x20), @selector(applyLoadedCommentDicts:json:reset:), 0, arg1, 1);

label_0x3a2a84: ;
    return arg1;

label_0x3a2a64: ;
    return (DYVal)DYVal();
}

// [0x3a2a90..0x3a2b34] // Refs: NSString
DYVal hook_or_fn_0x3a2a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!*(arg0 + 0x20)) goto label_0x3a2b28;
    r1 = DYMsg(*(arg0 + 0x20), @selector(voiceSeconds));
    r2 = DYMsg(*(arg0 + 0x20), @selector(setVoiceSeconds:), (r1 + 1));
    r3 = DYMsg(*(arg0 + 0x20), @selector(voiceSeconds));
    r4 = DYMsg(*(arg0 + 0x20), @selector(voiceSeconds));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"录音中 %02ld:%02ld");
    r6 = DYMsg(*(arg0 + 0x20), @selector(voiceTimerLbl));
    r7 = DYMsg(r6, @selector(setText:), r5);
    r8 = DYMsg(*(arg0 + 0x20), @selector(voiceSeconds));
    if (r8 < 60) goto label_0x3a2b28;
    r9 = DYMsg(*(arg0 + 0x20), @selector(finishAndSendVoice));

label_0x3a2b28: ;
    return *(arg0 + 0x20);
}

// [0x3a2b34..0x3a2b94]
DYVal hook_or_fn_0x3a2b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x20);
}

// [0x3a2b94..0x3a2bdc]
DYVal hook_or_fn_0x3a2b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x3a2bd0;
    if (!(arg0[0x28] & 1)) goto label_0x3a2bc0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(startVoiceRecording));
    goto label_0x3a2bd0;

label_0x3a2bc0: ;
    r2 = DYMsg(*(arg0 + 0x20), @selector(showTipToast:), @"请先在系统设置中开启抖音麦克风权限");

label_0x3a2bd0: ;
    return *(arg0 + 0x20);
}

// [0x3a2bdc..0x3a2c44]
DYVal hook_or_fn_0x3a2bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v20;
    if (!arg0[0x20]) goto label_0x3a2c40;
    r1 = DYMsg(arg0[0x28], @selector(setPendingAttachImage:), arg0[0x20]);
    r2 = DYMsg(r1, @selector(imagePreviewIV));
    r3 = DYMsg(r2, @selector(setImage:), v20);
    r4 = DYMsg(arg0[0x28], @selector(setNeedsLayout));
    r5 = DYMsg(arg0[0x28], @selector(layoutIfNeeded));
    return DYMsg(arg0[0x28], @selector(showTipToast:), @"已选择评论图片，点击发送提交");

label_0x3a2c40: ;
    return v0;
}

// [0x3a2c44..0x3a2c9c]
DYVal hook_or_fn_0x3a2c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x28);
}

// [0x3a2c9c..0x3a2cd0] // Refs: UIImage
DYVal hook_or_fn_0x3a2c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a2cc4;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x3a2cc4: ;
    return arg1;
}

// [0x3a2cd0..0x3a2d20] // Refs: UIImage
DYVal hook_or_fn_0x3a2cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3a2d14;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    r3 = (arg0[0x20][0x10])(arg0[0x20], r2, arg1, arg3);

label_0x3a2d14: ;
    return arg1;
}

// [0x3a2d20..0x3a2d8c]
DYVal hook_or_fn_0x3a2d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x3a2d80;
    if (!arg0[0x20]) goto label_0x3a2d80;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setPendingAttachImage:), arg0[0x20]);
    r2 = DYMsg(*(arg0 + 0x28), @selector(imagePreviewIV));
    r3 = DYMsg(r2, @selector(setImage:), arg0[0x20]);
    r4 = DYMsg(*(arg0 + 0x28), @selector(setNeedsLayout));
    r5 = DYMsg(*(arg0 + 0x28), @selector(layoutIfNeeded));
    r6 = DYMsg(*(arg0 + 0x28), @selector(showTipToast:), @"已选择评论图片，点击发送提交");

label_0x3a2d80: ;
    return *(arg0 + 0x28);
}

// [0x3a2d8c..0x3a2edc] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x3a2d8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r3) goto label_0x3a2eb0;

label_0x3a2df0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3a2e00;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x3a2e98;
    r7 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x3a2e90;

label_0x3a2e38: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x3a2e48;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x3a2e78;
    r11 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x3a2e78;
    r12 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));
    if (r12) goto label_0x3a2eb8;
    if ((0 + 1) < r8) goto label_0x3a2e3c;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r13) goto label_0x3a2e38;
    if ((0 + 1) < r3) goto label_0x3a2df4;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r14) goto label_0x3a2df0;

label_0x3a2eb0: ;
    goto label_0x3a2ec0;
    if (stack_chk_guard != v8) goto label_0x3a2ed8;
    return 0;

label_0x3a2ed8: ;

label_0x3a2df4: ;
label_0x3a2e00: ;
label_0x3a2e3c: ;
label_0x3a2e48: ;
label_0x3a2e78: ;
label_0x3a2e90: ;
label_0x3a2e98: ;
label_0x3a2eb8: ;
label_0x3a2ec0: ;
    return (DYVal)DYVal();
}

// [0x3a2edc..0x3a2ef8]
DYVal hook_or_fn_0x3a2edc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x3a2ef8..0x3a2f14]
DYVal hook_or_fn_0x3a2ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x3a2f14..0x3a2f50]
DYVal hook_or_fn_0x3a2f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(sheetView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    r3 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    r4 = DYMsg(arg0[0x20], @selector(layoutIfNeeded));
    return r4;
}

// [0x3a2f50..0x3a2f9c]
DYVal hook_or_fn_0x3a2f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(sheetView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x3a2f9c..0x3a2ff0]
DYVal hook_or_fn_0x3a2f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(sheetView));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x3a2ff0..0x3a302c]
DYVal hook_or_fn_0x3a2ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(removeFromSuperview));
    if ((*DYVal(0x88bc28)) != arg0[0x20]) goto label_0x3a3024;
    (*DYVal(0x88bc28)) = /* weak */ 0;

label_0x3a3024: ;
    return hook_or_fn_0x468d68();
}

// [0x3a302c..0x3a3078]
DYVal hook_or_fn_0x3a302c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(sheetView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x3a3078..0x3a307c]
DYVal hook_or_fn_0x3a3078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x3a307c..0x3a30a8]
DYVal hook_or_fn_0x3a307c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(tipToastLbl));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    return r1;
}

// [0x3a30a8..0x3a30ec]
DYVal hook_or_fn_0x3a30a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_time, 0, 0x77359400, arg2, arg3);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
    return r2;
}

// [0x3a30ec..0x3a3130] // Refs: UIView
DYVal hook_or_fn_0x3a30ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, arg3);
    return r1;
}

// [0x3a3130..0x3a315c]
DYVal hook_or_fn_0x3a3130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(tipToastLbl));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    return r1;
}

// [0x3a315c..0x3a3190]
DYVal hook_or_fn_0x3a315c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x457224(arg0, arg1, arg2, arg3);
    *arg2 = 0;
    *arg1 = r1;
    return arg0;
}

// [0x3a3190..0x3a31e4]
DYVal hook_or_fn_0x3a3190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg1) goto label_0x3a31d8;
    if (!*(arg0 + 0x20)) goto label_0x3a31d8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(myAvatarIV));
    r2 = DYMsg(r1, @selector(setImage:), arg1);

label_0x3a31d8: ;
    return arg1;
}

// [0x3a31e4..0x3a3278] // Refs: UIGraphicsImageRenderer
DYVal hook_or_fn_0x3a31e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), v30);
    r2 = DYMsg(r1, @selector(imageWithActions:), &local_0x0);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 1);
    return r3;
}

// [0x3a3278..0x3a3588] // Refs: UIBezierPath
DYVal hook_or_fn_0x3a3278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal v0, v2, v3, v4, v5, v6;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(arg0[0x20], @selector(CGColor));
    r3 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r2, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(CGColor));
    r5 = DYCallSDK(CGContextSetFillColorWithColor, r1, r4, arg2, arg3);
    r6 = DYCallSDK(CGContextSetLineWidth, r1, r4, arg2, arg3);
    r7 = DYCallSDK(CGContextSetLineCap, r1, 1, arg2, arg3);
    r8 = DYCallSDK(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r9 = DYMsg(arg0[0x28], @selector(isEqualToString:), @"photo");
    if (!r9) goto label_0x3a33c0;
    r10 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), @"photo", arg3);
    r11 = DYMsg(r10, @selector(setLineWidth:), @"photo");
    r12 = DYMsg(r10, @selector(stroke));
    r13 = DYCallSDK(CGContextFillEllipseInRect, r1, 1, @"photo", arg3);
    r14 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r15 = DYMsg(r14, @selector(moveToPoint:), @"photo");
    r16 = DYMsg(r14, @selector(addLineToPoint:), @"photo");
    r17 = DYMsg(r14, @selector(addLineToPoint:), @"photo");
    r18 = DYMsg(r14, @selector(addLineToPoint:), @"photo");
    r19 = DYMsg(r14, @selector(addLineToPoint:), @"photo");
    goto label_0x3a3480;

label_0x3a33c0: ;
    r20 = DYMsg(r10[0x28], @selector(isEqualToString:), @"emoji");
    if (!r20) goto label_0x3a3498;
    r21 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), @"emoji");
    r22 = DYMsg(r21, @selector(setLineWidth:), @"emoji");
    r23 = DYMsg(r21, @selector(stroke));
    r24 = DYCallSDK(CGContextFillEllipseInRect, r14, @"emoji");
    r25 = DYCallSDK(CGContextFillEllipseInRect, r14, @"emoji");
    r26 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);

label_0x3a3480: ;
    r27 = DYMsg(v0, @selector(setLineWidth:), v2);
    r28 = DYMsg(r26, @selector(stroke));
    return r21;

label_0x3a3498: ;
    r29 = DYMsg(r21[0x28], @selector(isEqualToString:), @"mic");
    if (!r29) goto label_0x3a3580;
    r30 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), @"mic", v3);
    r31 = DYMsg(r30, @selector(setLineWidth:), @"mic");
    r32 = DYMsg(r30, @selector(stroke));
    r33 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r34 = DYMsg(r33, @selector(setLineWidth:), 1);
    r35 = DYMsg(r33, @selector(stroke));
    r36 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r37 = DYMsg(r36, @selector(moveToPoint:), 1);
    r38 = DYMsg(r36, @selector(addLineToPoint:), 1);
    r39 = DYMsg(r36, @selector(moveToPoint:), 1);
    r40 = DYMsg(r36, @selector(addLineToPoint:), 1);
    r41 = DYMsg(r36, @selector(setLineWidth:), 1);
    r42 = DYMsg(r36, @selector(stroke));
    goto label_0x3a3488;

label_0x3a3580: ;
    return v0;

label_0x3a3488: ;
    return (DYVal)DYVal();
}

// [0x3a365c..0x3a3684]
DYVal hook_or_fn_0x3a365c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bc38 != -1) goto label_0x3a3670;
    return arg0;

label_0x3a3670: ;
    return DYCallSDK(dispatch_once, 0x88bc38, __global_block_0x3a36b8);
}

// [0x3a3684..0x3a36b8] // GlobalBlock struct @ 0x749858
DYVal __global_block_invoke_0x3a3684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    double d0 = 0.0;
    r1 = hook_or_fn_0x45cbb0(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3a36a8;
    r2 = hook_or_fn_0x45cc34(r1, arg1, arg2, arg3);
    if (d0 > 0.0) goto label_0x3a36a8;
    r3 = hook_or_fn_0x45c7b8(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x3a36b0;

label_0x3a36a8: ;
    return hook_or_fn_0x3a365c();

label_0x3a36b0: ;
    return v0;
}

// [0x3a36b8..0x3a37cc] // GlobalBlock struct @ 0x749968 | Refs: AWECommentContainerViewController, AWECommentInputBackgroundView
DYVal __global_block_invoke_0x3a36b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentContainerViewController"), arg1, arg2, arg3);
    g_data_0x88f2c8 = r1;
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLoad), &hook_or_fn_0x3a37cc, 0x88f2d0);
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x3a37f4, 0x88f2d8);
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidAppear:), &hook_or_fn_0x3a381c, 0x88f2e0);
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x3a3868, 0x88f2e8);
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(traitCollectionDidChange:), &hook_or_fn_0x3a3890, 0x88f2f0);
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x3a38b8, 0x88f2f8);
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(dismissWithAnimated:completion:), &hook_or_fn_0x3a3908, 0x88f300);
    DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(containerScrollViewDidScroll:), &hook_or_fn_0x3a3964, 0x88f308);
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), DYCallSDK(objc_getClass, "AWECommentContainerViewController"), @selector(containerScrollViewDidScroll:), &hook_or_fn_0x3a3964);
    g_data_0x88f310 = r2;
    return DYins_GatedHookMethod("DIInsCommentSheet", DYCallSDK(objc_getClass, "AWECommentInputBackgroundView"), @selector(layoutSubviews), &hook_or_fn_0x3a39a0);
}

// [0x3a37cc..0x3a37f4]
DYVal hook_or_fn_0x3a37cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f2d0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3a4c54(arg0, arg1, arg2, arg3);
}

// [0x3a37f4..0x3a381c]
DYVal hook_or_fn_0x3a37f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f2d8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3a4c54(arg0, arg1, arg2, arg3);
}

// [0x3a381c..0x3a3868]
DYVal hook_or_fn_0x3a381c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88f2e0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3a4c54(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x3a385c;
    r3 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r3) goto label_0x3a385c;
    r4 = hook_or_fn_0x45cbb0(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x3a385c;
    r5 = hook_or_fn_0x3a3a50(arg0, arg1, arg2, arg3);

label_0x3a385c: ;
    return arg0;
}

// [0x3a3868..0x3a3890]
DYVal hook_or_fn_0x3a3868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f2e8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3a4c54(arg0, arg1, arg2, arg3);
}

// [0x3a3890..0x3a38b8]
DYVal hook_or_fn_0x3a3890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f2f0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3a4c54(arg0, arg1, arg2, arg3);
}

// [0x3a38b8..0x3a3908]
DYVal hook_or_fn_0x3a38b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x88f2f8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3a3a50(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x3a38f0;
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bec6, kCFBooleanFalse, 1);
    r4 = hook_or_fn_0x3a6078(arg0, 0x88bec6, kCFBooleanFalse, 1);

label_0x3a38f0: ;
    r5 = hook_or_fn_0x41a3c0();
    if (!r5) goto label_0x3a3900;
    return hook_or_fn_0x468d68(r5);

label_0x3a3900: ;
    return v0;
}

// [0x3a3908..0x3a3964]
DYVal hook_or_fn_0x3a3908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x3a3a50(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3a3938;
    r2 = hook_or_fn_0x3a6078(arg0, arg1, arg2, arg3);

label_0x3a3938: ;
    r3 = (g_data_0x88f300)(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x41a3c0(r3, arg1, arg2, arg3);
    if (!r4) goto label_0x3a3958;
    r5 = hook_or_fn_0x468d68(r4, arg1, arg2, arg3);

label_0x3a3958: ;
    return arg3;
}

// [0x3a3964..0x3a39a0]
DYVal hook_or_fn_0x3a3964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f308)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45cbb0(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3a3998;
    return hook_or_fn_0x3a3a50(arg0, arg1, arg2, arg3);

label_0x3a3998: ;
    return v0;
}

// [0x3a39a0..0x3a3a50] // Refs: UIViewController
DYVal hook_or_fn_0x3a39a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0xe, local_0xf;
    DYVal v0;
    r1 = (g_data_0x88f318)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45cbb0(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3a3a48;
    if (!arg0) goto label_0x3a3a18;

label_0x3a39e0: ;
    r3 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x3a39fc;
    r5 = hook_or_fn_0x3a3a50(arg0, r3);
    if ((r5 & 1)) goto label_0x3a3a24;

label_0x3a39fc: ;
    r6 = DYMsg(arg0, @selector(nextResponder));
    if (r6) goto label_0x3a39e0;

label_0x3a3a18: ;
    return arg0;
    r7 = hook_or_fn_0x3a315c(arg0, &local_0xf, &local_0xe);
    r8 = hook_or_fn_0x3a3a88(arg0, &local_0xf, &local_0xe);

label_0x3a3a48: ;
    return v0;

label_0x3a3a24: ;
    return (DYVal)DYVal();
}

// [0x3a3a50..0x3a3a88]
DYVal hook_or_fn_0x3a3a50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x3a3a84;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bec6, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));

label_0x3a3a84: ;
    return v0;
}

// [0x3a3a88..0x3a4c18] // Refs: DIInsNativeCommentLeftActionProxy, NSMutableArray, UIButton, UIColor
DYVal hook_or_fn_0x3a3a88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194;
    DYVal local_0x188, local_0x1b0, local_0x1f0, local_0x230, local_0x270, local_0x2b8, local_0x338, local_0x3b8, local_0x438;
    DYVal stack_chk_guard, v0, v15, v2, v3, v30, v4, v5, v8, v9;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x3a4bc0;
    if (!(arg1 & 1)) goto label_0x3a3ba4;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v30, arg3, v4, v5);
    goto label_0x3a3c38;

label_0x3a3ba4: ;
    r5 = DYMsg(v0, @selector(whiteColor));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x3a3c38: ;
    r9 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r10 = DYMsg(arg0, @selector(setBackgroundColor:), r5);
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x3a3d94;
    if (0 == 0xfa) goto label_0x3a3d94;
    r13 = DYMsg(r11, @selector(firstObject));
    r14 = DYMsg(r11, @selector(removeObjectAtIndex:), 0);
    r15 = DYMsg(r13, @selector(isHidden));
    if ((r15 & 1)) goto label_0x3a3d10;
    r16 = DYMsg(r13, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3a3d10;
    r17 = DYMsg(r13, @selector(bounds));
    r18 = DYCallSDK(CGRectGetWidth, r17, 0);
    if (d0 <= 40) goto label_0x3a3d10;
    r19 = DYMsg(r13, @selector(class));
    r20 = DYCallSDK(NSStringFromClass, r19, 0);
    r21 = DYMsg(r20, @selector(containsString:), @"AudioInputView");
    if ((r21 & 1)) goto label_0x3a4bd8;
    r22 = DYMsg(r20, @selector(containsString:), @"AudioRecorder");
    if ((r22 & 1)) goto label_0x3a4bd8;

label_0x3a3d10: ;
    r23 = DYMsg(r13, @selector(subviews));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x438, 16);
    if (!r24) goto label_0x3a3d84;

label_0x3a3d48: ;

label_0x3a3d4c: ;
    if ((*DYVal(v8)) == (*&local_0x1f0)) goto label_0x3a3d5c;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x3a3d5c: ;
    r26 = DYMsg(r11, @selector(addObject:), v8[0]);
    if ((0 + 1) < r24) goto label_0x3a3d4c;
    r27 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x270, &local_0x438, 16);
    if (r27) goto label_0x3a3d48;
    goto label_0x3a3c88;

label_0x3a3d94: ;
    r28 = DYMsg(arg0, @selector(subviews));
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x3b8, 16);
    if (!r29) goto label_0x3a4ba8;

label_0x3a3ef0: ;

label_0x3a3efc: ;
    if ((*DYVal(v8)) == (*DYVal(r29))) goto label_0x3a3f14;
    r30 = DYCallSDK(objc_enumerationMutation, r28);

label_0x3a3f14: ;
    r31 = DYMsg(v8[0], @selector(class));
    r32 = DYCallSDK(NSStringFromClass, r31);
    r33 = DYMsg(r32, @selector(containsString:), @"InputViewKeyboardLayoutView");
    if (!r33) goto label_0x3a3f74;
    if (!arg1) goto label_0x3a4448;
    r34 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"InputViewKeyboardLayoutView", v3, v4, v5);
    goto label_0x3a4458;

label_0x3a3f74: ;
    r35 = DYMsg(r32, @selector(containsString:), @"CommentInputViewMiddleContainer");
    if (!r35) goto label_0x3a4470;
    r36 = DYMsg(v8[0], @selector(setBackgroundColor:), r5);
    r37 = DYMsg(v8[0], @selector(bounds));
    r38 = DYCallSDK(CGRectGetWidth, r37, r5);
    r39 = DYMsg(v8[0], @selector(bounds));
    r40 = DYCallSDK(CGRectGetHeight, r39, r5);
    if (d15 > d0) goto label_0x3a4b70;
    r41 = DYMsg(v8[0], @selector(subviews));
    r42 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x338, 16);
    if (!r42) goto label_0x3a44bc;

label_0x3a401c: ;
    if ((*DYVal(v8)) == (*DYVal(r42))) goto label_0x3a4034;
    r43 = DYCallSDK(objc_enumerationMutation, r41);

label_0x3a4034: ;
    r44 = DYMsg(v8[0], @selector(tag));
    if (r44 == 0xf1112) goto label_0x3a4228;
    r45 = DYMsg(v8[0], @selector(tag));
    if (r45 == (0xf1112 + 1)) goto label_0x3a4228;
    r46 = DYMsg(v8[0], @selector(class));
    r47 = DYCallSDK(NSStringFromClass, r46);
    r48 = DYMsg(v8[0], @selector(accessibilityIdentifier));
    r49 = DYMsg(v8[0], @selector(frame));
    r50 = DYCallSDK(CGRectGetWidth, r49);
    r51 = DYMsg(v8[0], @selector(frame));
    r52 = DYCallSDK(CGRectGetHeight, r51);
    r53 = DYMsg(((r48 == 0) ? DYVal(@"" ) : DYVal(r48)), @selector(isEqualToString:), @"CommentInputViewTextView");
    if ((r53 & 1)) goto label_0x3a40f4;
    r54 = DYMsg(r47, @selector(containsString:), @"CommentInputTextView");
    if (!r54) goto label_0x3a4240;
    r55 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r56 = DYMsg(v8[0], @selector(setBackgroundColor:), r55);
    r57 = DYMsg(v8[0], @selector(subviews));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x2b8, 16);
    if (!r58) goto label_0x3a4218;

label_0x3a4150: ;

label_0x3a4154: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x3a4164;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x3a4164: ;
    r60 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r60);
    if ((r61 & 1)) goto label_0x3a41a8;
    r62 = DYMsg(v8[0], @selector(class));
    r63 = DYCallSDK(NSStringFromClass, r62, r60);
    r64 = DYMsg(r63, @selector(containsString:), @"AWETextViewInternal");
    if (!r64) goto label_0x3a41fc;

label_0x3a41a8: ;
    r65 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r66 = DYMsg(v8[0], @selector(setBackgroundColor:), r65);
    r67 = DYMsg(objc_getClass("UITextView"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r67, r65);
    if (!(r68 & 1)) goto label_0x3a41fc;
    r69 = DYMsg(v8[0], @selector(setTextColor:), r8);
    r70 = DYMsg(v8[0], @selector(setTintColor:), r8);
    r71 = DYMsg(v8[0], @selector(setKeyboardAppearance:), ((arg1 != 0) ? 1 : (1 + 1)));
    if ((0 + 1) < r58) goto label_0x3a4154;
    r72 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, &local_0x2b8, 16);
    if (r72) goto label_0x3a4150;

label_0x3a4228: ;
    if ((v9 + 1) < v8) goto label_0x3a4020;
    goto label_0x3a4428;

label_0x3a4240: ;
    r73 = DYMsg(((r48 == 0) ? DYVal(@"" ) : DYVal(r48)), @selector(isEqualToString:), @"CommentInputViewTextViewPlaceHolderLabel");
    if (!r73) goto label_0x3a42a8;
    r74 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r75 = DYMsg(v8[0], @selector(setBackgroundColor:), r74);
    r76 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r76, r74);
    if (!(r77 & 1)) goto label_0x3a429c;
    r78 = DYMsg(v8[0], @selector(setTextColor:), r9);

label_0x3a429c: ;
    goto label_0x3a4220;

label_0x3a42a8: ;
    r79 = DYMsg(((r48 == 0) ? DYVal(@"" ) : DYVal(r48)), @selector(isEqualToString:), @"CommentInputViewTextViewIntentLabel");
    if (!r79) goto label_0x3a42f0;
    r80 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r81 = DYMsg(v8[0], @selector(setBackgroundColor:), r80);
    goto label_0x3a4220;

label_0x3a42f0: ;
    r82 = DYMsg(r47, @selector(containsString:), @"AWEElementStackView");
    if (!r82) goto label_0x3a433c;
    r83 = DYMsg(v8[0], @selector(frame));
    r84 = DYCallSDK(CGRectGetMinX, r83, @"AWEElementStackView");
    if (d0 < d9) goto label_0x3a4220;
    goto label_0x3a4220;

label_0x3a433c: ;
    if (d14 >= 1) goto label_0x3a43a8;
    if (0) goto label_0x3a4220;
    if (d14 < 32) goto label_0x3a4220;
    r85 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r86 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r85);
    if ((r86 & 1)) goto label_0x3a43a0;
    r87 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r88 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r87);
    if (!(r88 & 1)) goto label_0x3a4418;

label_0x3a43a0: ;
    goto label_0x3a4220;
    if (!arg1) goto label_0x3a43cc;
    r89 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x3a43f8;

label_0x3a43cc: ;
    r90 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x3a43f8: ;
    r91 = DYMsg(v8[0], @selector(setBackgroundColor:), v2);
    if (!(arg1 & 1)) goto label_0x3a4410;
    goto label_0x3a4220;
    goto label_0x3a4220;

label_0x3a4418: ;
    goto label_0x3a4220;

label_0x3a4428: ;
    r92 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x1f0, &local_0x338, 16);
    if (r92) goto label_0x3a401c;
    goto label_0x3a44c0;

label_0x3a4448: ;
    r93 = DYMsg(v0, @selector(whiteColor));

label_0x3a4458: ;
    r94 = DYMsg(v8[0], @selector(setBackgroundColor:), v2);
    if (!(arg1 & 1)) goto label_0x3a44b4;
    goto label_0x3a4b70;
    r95 = DYMsg(v8[0], @selector(bounds));
    r96 = DYCallSDK(CGRectGetWidth, r95);
    r97 = DYMsg(arg0, @selector(bounds));
    r98 = DYCallSDK(CGRectGetWidth, r97);
    if (d12 < (d0 + -16)) goto label_0x3a4b70;
    r99 = DYMsg(v8[0], @selector(bounds));
    r100 = DYCallSDK(CGRectGetHeight, r99);
    if ((d0 + -16) < 44) goto label_0x3a4b70;
    r101 = DYMsg(v8[0], @selector(setBackgroundColor:), r5);
    goto label_0x3a4b70;
    goto label_0x3a4b70;
    r102 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bc30, r5);
    if (r102) goto label_0x3a4514;
    r103 = DYMsg(objc_getClass("DIInsNativeCommentLeftActionProxy"), @selector(new));
    r104 = DYMsg(r103, @selector(setInputContainer:), arg0);
    r105 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc30, r103, 1);

label_0x3a4514: ;
    r106 = DYMsg(r103, @selector(setInputContainer:), arg0);
    r107 = DYMsg(v8[0], @selector(viewWithTag:), 0xf1112);
    if (r107) goto label_0x3a4724;
    r108 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r109 = DYMsg(r108, @selector(setTag:), 0xf1112);
    r110 = DYMsg(r108, @selector(addTarget:action:forControlEvents:), r103, v15[0x5d8], 64);
    r111 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 34, d3));
    r112 = DYMsg(r111, @selector(setTag:), 101);
    r113 = DYMsg(r111, @selector(setContentMode:), 2);
    r114 = DYMsg(r111, @selector(setClipsToBounds:), 1);
    r115 = DYMsg(r111, @selector(layer));
    r116 = DYMsg(r115, @selector(setCornerRadius:), 17);
    r117 = DYMsg(r111, @selector(layer));
    r118 = DYMsg(r117, @selector(setBorderWidth:), 0.5);
    r119 = DYMsg(r111, @selector(setUserInteractionEnabled:), 0);
    r120 = hook_or_fn_0x445f08(r119, 0, v15[0x5d8]);
    r121 = DYMsg(r111, @selector(setImage:), r120);
    *&local_0x438 = /* weak */ r111;
    r122 = hook_or_fn_0x445f44(&local_0x188, &local_0x438, r120, v15[0x5d8]);
    r123 = DYMsg(r108, @selector(addSubview:), r111);
    r124 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r125 = hook_or_fn_0x3a31e4(@"mic", r124, r111, v15[0x5d8]);
    r126 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r125);
    r127 = DYMsg(r126, @selector(setTag:), 102);
    r128 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 102, v15[0x5d8], 64, v5);
    r129 = DYMsg(r126, @selector(setBackgroundColor:), r128);
    r130 = DYMsg(r126, @selector(setContentMode:), 1);
    r131 = DYMsg(r126, @selector(layer));
    r132 = DYMsg(r131, @selector(setCornerRadius:), 7.5);
    r133 = DYMsg(r126, @selector(layer));
    r134 = DYMsg(r133, @selector(setBorderWidth:), 7.5);
    r135 = DYMsg(r126, @selector(setClipsToBounds:), 1);
    r136 = DYMsg(r126, @selector(setUserInteractionEnabled:), 0);
    r137 = DYMsg(r108, @selector(addSubview:), r126);
    r138 = DYMsg(v8[0], @selector(addSubview:), r108);

label_0x3a4724: ;
    r139 = DYMsg(v8[0], @selector(viewWithTag:), (0xf1112 + 1));
    if (r139) goto label_0x3a4794;
    r140 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r141 = DYMsg(r140, @selector(setTag:), (0xf1112 + 1));
    r142 = DYMsg(r140, @selector(setAccessibilityLabel:), @"语音评论");
    r143 = DYMsg(r140, @selector(addTarget:action:forControlEvents:), r103, v15[0x5d8], 64);
    r144 = DYMsg(v8[0], @selector(addSubview:), r140);
    r145 = hook_or_fn_0x3a31e4(@"mic", r9, r140, v15[0x5d8]);
    r146 = DYMsg(r140, @selector(setImage:forState:), r145, 0);
    r147 = DYMsg(r108, @selector(viewWithTag:), 101);
    r148 = DYMsg(r108, @selector(viewWithTag:), 102);
    if (!r147) goto label_0x3a48fc;
    if (!arg1) goto label_0x3a4810;
    r149 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 102, 0);
    goto label_0x3a4840;

label_0x3a4810: ;
    r150 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x3a4840: ;
    r151 = DYMsg(v0, @selector(CGColor));
    r152 = DYMsg(r147, @selector(layer));
    r153 = DYMsg(r152, @selector(setBorderColor:), r151);
    if (!(arg1 & 1)) goto label_0x3a4890;
    r154 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r151, v3, v4, v5);
    goto label_0x3a48b0;
    r155 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r151, v3, v4, v5);

label_0x3a48b0: ;
    r156 = DYMsg(r147, @selector(setBackgroundColor:), v0);
    r157 = DYMsg(r147, @selector(image));
    if (!(r157 == 0)) goto label_0x3a48fc;
    r158 = hook_or_fn_0x445f08(r157, v0);
    r159 = DYMsg(r147, @selector(setImage:), r158);

label_0x3a48fc: ;
    if (!r148) goto label_0x3a497c;
    r160 = DYMsg(r148, @selector(setHidden:), 1);
    if (!arg1) goto label_0x3a4930;
    r161 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    goto label_0x3a493c;

label_0x3a4930: ;
    r162 = DYMsg(v0, @selector(whiteColor));

label_0x3a493c: ;
    r163 = DYMsg(v0, @selector(CGColor));
    r164 = DYMsg(r148, @selector(layer));
    r165 = DYMsg(r164, @selector(setBorderColor:), r163);
    r166 = DYMsg(r148, @selector(setFrame:), CGRectMake(20, 20, 15, 15));

label_0x3a497c: ;
    r167 = DYMsg(r108, @selector(setHidden:), ((d12 <= 62) ? 0 : (0 + 1)));
    r168 = DYMsg(r140, @selector(setHidden:), 1);
    if (!0) goto label_0x3a4a94;
    r169 = DYMsg(0, @selector(frame));
    r170 = DYCallSDK(CGRectGetHeight, r169, 1);
    r171 = DYMsg(0, @selector(setBackgroundColor:), r6);
    r172 = DYMsg(0, @selector(layer));
    r173 = DYMsg(r172, @selector(setCornerRadius:), (d14 * 0.5));
    r174 = DYMsg(0, @selector(layer));
    r175 = DYMsg(r174, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r176 = DYMsg(0, @selector(layer));
    r177 = DYMsg(r176, @selector(setBorderWidth:), 1);
    r178 = DYMsg(r7, @selector(CGColor));
    r179 = DYMsg(0, @selector(layer));
    r180 = DYMsg(r179, @selector(setBorderColor:), r178);
    if (((d12 > 62) & 1)) goto label_0x3a4b48;
    r181 = DYMsg(0, @selector(frame));
    r182 = DYMsg(0, @selector(setFrame:), CGRectMake(((d15 - d13) + -12), 12, -12, d3));

label_0x3a4a94: ;
    if ((((d12 <= 62) ? 0 : (0 + 1)) & 1)) goto label_0x3a4ac0;
    r183 = DYMsg(r108, @selector(setFrame:), CGRectMake(12, ((d12 + -34) * 0.5), 34, d3));
    r184 = DYMsg(v8[0], @selector(bringSubviewToFront:), r108);

label_0x3a4ac0: ;
    if (d12 > 62) goto label_0x3a4b48;
    if (!0) goto label_0x3a4ae4;
    r185 = DYMsg(0, @selector(frame));
    r186 = DYCallSDK(CGRectGetMinX, r185);
    goto label_0x3a4aec;

label_0x3a4ae4: ;

label_0x3a4aec: ;
    if (!0) goto label_0x3a4b10;
    r187 = DYMsg(0, @selector(frame));
    r188 = DYMsg(0, @selector(setFrame:), CGRectMake((d0 - d1), 80, d2, d3));

label_0x3a4b10: ;
    if (!0) goto label_0x3a4b2c;
    r189 = DYMsg(0, @selector(frame));
    r190 = DYMsg(0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x3a4b2c: ;
    if (!0) goto label_0x3a4b48;
    r191 = DYMsg(0, @selector(frame));
    r192 = DYMsg(0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if ((0 + 1) < r29) goto label_0x3a3efc;
    r193 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x3b8, 16);
    if (r193) goto label_0x3a3ef0;
    if (stack_chk_guard != r193) goto label_0x3a4bec;
    return arg0;
    goto label_0x3a3d98;

label_0x3a4bec: ;
    goto label_0x3a4bf8;
    goto label_0x3a4bf8;

label_0x3a4bf8: ;
    goto label_0x3a4c14;
    r194 = __Unwind_Resume(&local_0x438);

label_0x3a3c88: ;
label_0x3a3d84: ;
label_0x3a3d98: ;
label_0x3a4020: ;
label_0x3a40f4: ;
label_0x3a41fc: ;
label_0x3a4218: ;
label_0x3a4220: ;
label_0x3a43a8: ;
label_0x3a4410: ;
label_0x3a4470: ;
label_0x3a44b4: ;
label_0x3a44bc: ;
label_0x3a44c0: ;
label_0x3a4794: ;
label_0x3a4890: ;
label_0x3a4b48: ;
label_0x3a4b70: ;
label_0x3a4ba8: ;
label_0x3a4bc0: ;
label_0x3a4bd8: ;
label_0x3a4c14: ;
    return (DYVal)DYVal();
}

// [0x3a4c18..0x3a4c54]
DYVal hook_or_fn_0x3a4c18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg1) goto label_0x3a4c48;
    if (!*(arg0 + 0x20)) goto label_0x3a4c48;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setImage:), arg1);

label_0x3a4c48: ;
    return arg1;
}

// [0x3a4c54..0x3a5e20] // Keys: DYInsCommentGlass | Refs: NSAttributedString, NSMutableArray, UIButton, UICollectionView
DYVal hook_or_fn_0x3a4c54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231;
    DYVal local_0x140, local_0x18e, local_0x18f, local_0x190, local_0x1d0, local_0x280, local_0x2a0, local_0x320, local_0x3a0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, v8, v9, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d13 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x3a5dfc;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x3a5dfc;
    r2 = hook_or_fn_0x45cc34(arg0, v30, arg2, arg3);
    if (d0 <= 0.0) goto label_0x3a4ff4;
    r3 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r3) goto label_0x3a4ff4;
    r4 = DYMsg(arg0, @selector(view));
    if (!r4) goto label_0x3a4fec;
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, v30, arg2, arg3);
    r7 = DYMsg(r4, @selector(subviews));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x3a0, 16);
    if (!r8) goto label_0x3a4fe4;

label_0x3a4d14: ;

label_0x3a4d18: ;
    if ((*DYVal(v8)) == (*DYVal(r8))) goto label_0x3a4d34;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x3a4d34: ;
    r10 = DYMsg(v8[0], @selector(class));
    r11 = DYCallSDK(NSStringFromClass, r10);
    r12 = DYMsg(r11, @selector(containsString:), @"CommentInput");
    if ((r12 & 1)) goto label_0x3a4fb8;
    r13 = DYMsg(r11, @selector(containsString:), @"InputContainer");
    if ((r13 & 1)) goto label_0x3a4fb8;
    r14 = DYMsg(r11, @selector(containsString:), @"InputBackground");
    if ((r14 & 1)) goto label_0x3a4fb8;
    r15 = DYMsg(v8[0], @selector(accessibilityLabel));
    r16 = DYMsg(((r15 == 0) ? DYVal(@"" ) : DYVal(r15)), @selector(isEqualToString:), @"关闭键盘");
    if ((r16 & 1)) goto label_0x3a4fb4;
    r17 = DYMsg(((r15 == 0) ? DYVal(@"" ) : DYVal(r15)), @selector(isEqualToString:), @"关闭");
    if ((r17 & 1)) goto label_0x3a4fb4;
    r18 = DYMsg(v8[0], @selector(nextResponder));
    if (!r18) goto label_0x3a4e0c;
    r19 = DYMsg(r18, @selector(class));
    r20 = DYCallSDK(NSStringFromClass, r19, @"关闭");
    r21 = DYMsg(r20, @selector(containsString:), @"CommentContainerInnerViewController");
    if ((r21 & 1)) goto label_0x3a4e64;
    r22 = DYMsg(v8[0], @selector(frame));
    r23 = DYCallSDK(CGRectGetMinY, r22, @"CommentContainerInnerViewController");
    r24 = DYMsg(v8[0], @selector(frame));
    r25 = DYCallSDK(CGRectGetHeight, r24, @"CommentContainerInnerViewController");
    r26 = DYMsg(v8[0], @selector(frame));
    r27 = DYCallSDK(CGRectGetWidth, r26, @"CommentContainerInnerViewController");
    r28 = DYMsg(r4, @selector(bounds));
    r29 = DYCallSDK(CGRectGetWidth, r28, @"CommentContainerInnerViewController");
    if (d11 <= (d0 + d13)) goto label_0x3a4fb0;

label_0x3a4e64: ;
    r30 = DYMsg(v8[0], @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), d0);
    r32 = DYMsg(v8[0], @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r34 = DYMsg(v8[0], @selector(layer));
    r35 = DYMsg(r34, @selector(setMaskedCorners:), 3);
    r36 = DYMsg(v8[0], @selector(setClipsToBounds:), 1);
    r37 = DYMsg(v8[0], @selector(subviews));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x320, 16);
    if (!r38) goto label_0x3a4fac;

label_0x3a4ee0: ;

label_0x3a4ee4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3a4ef4;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x3a4ef4: ;
    r40 = DYMsg(v8[0], @selector(bounds));
    r41 = DYCallSDK(CGRectGetWidth, r40);
    r42 = DYMsg(v8[0], @selector(bounds));
    r43 = DYCallSDK(CGRectGetWidth, r42);
    if (d9 < (d0 + d13)) goto label_0x3a4f94;
    r44 = DYMsg(v8[0], @selector(frame));
    r45 = DYCallSDK(CGRectGetMinY, r44);
    if ((d0 + d13) > d14) goto label_0x3a4f94;
    r46 = DYMsg(v8[0], @selector(layer));
    r47 = DYMsg(r46, @selector(cornerRadius));
    if (!((d0 + d13) > 0.0)) goto label_0x3a4f94;
    r48 = DYMsg(v8[0], @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerRadius:), (d0 + d13));
    r50 = DYMsg(v8[0], @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r52 = DYMsg(v8[0], @selector(layer));
    r53 = DYMsg(r52, @selector(setMaskedCorners:), 3);
    if ((0 + 1) < r38) goto label_0x3a4ee4;
    r54 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x320, 16);
    if (r54) goto label_0x3a4ee0;
    if ((0 + 1) < r8) goto label_0x3a4d18;
    r55 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x3a0, 16);
    if (r55) goto label_0x3a4d14;
    r56 = hook_or_fn_0x45cbb0(arg0, &local_0x1d0, &local_0x3a0);
    if (!r56) goto label_0x3a5dfc;
    r57 = hook_or_fn_0x3a3a50(arg0, &local_0x1d0, &local_0x3a0);
    if (!r57) goto label_0x3a5dfc;
    r58 = DYMsg(arg0, @selector(view));
    if (!r58) goto label_0x3a5df4;
    r59 = hook_or_fn_0x3a315c(r58, &local_0x18f, &local_0x18e, &local_0x3a0);
    r60 = DYMsg(arg0, @selector(overrideUserInterfaceStyle));
    if (!r60) goto label_0x3a5050;
    r61 = DYMsg(arg0, @selector(setOverrideUserInterfaceStyle:), 0);

label_0x3a5050: ;
    r62 = DYMsg(r58, @selector(overrideUserInterfaceStyle));
    if (!r62) goto label_0x3a5064;
    r63 = DYMsg(r58, @selector(setOverrideUserInterfaceStyle:), 0);
    r64 = DYMsg(r58, @selector(bounds));
    r65 = DYCallSDK(CGRectGetHeight, r64, 0);
    r66 = DYMsg(r58, @selector(subviews));
    r67 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2a0, 16);
    if (!r67) goto label_0x3a5dec;

label_0x3a51cc: ;

label_0x3a51d0: ;
    if ((*DYVal(v8)) == (*DYVal(v9))) goto label_0x3a51e0;
    r68 = DYCallSDK(objc_enumerationMutation, r66);

label_0x3a51e0: ;
    r69 = DYMsg(v8[0], @selector(class));
    r70 = DYCallSDK(NSStringFromClass, r69);
    r71 = DYMsg(v8[0], @selector(accessibilityLabel));
    r72 = DYMsg(((r71 == 0) ? DYVal(@"" ) : DYVal(r71)), @selector(isEqualToString:), @"关闭键盘");
    if ((r72 & 1)) goto label_0x3a523c;
    r73 = DYMsg(((r71 == 0) ? DYVal(@"" ) : DYVal(r71)), @selector(isEqualToString:), @"关闭");
    if (!r73) goto label_0x3a5298;
    r74 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r75 = DYMsg(v8[0], @selector(setBackgroundColor:), r74);
    r76 = DYMsg(v8[0], @selector(viewWithTag:), 0xf10b9);
    r77 = DYMsg(r76, @selector(removeFromSuperview));
    r78 = DYMsg(v8[0], @selector(viewWithTag:), (0xf10b9 + 1));
    r79 = DYMsg(r78, @selector(removeFromSuperview));
    goto label_0x3a5db8;

label_0x3a5298: ;
    r80 = DYMsg(r70, @selector(containsString:), @"CommentInputContainerView");
    if ((r80 & 1)) goto label_0x3a52c0;
    r81 = DYMsg(r70, @selector(containsString:), @"CommentInputBackgroundView");
    if (!r81) goto label_0x3a52d0;

label_0x3a52c0: ;
    r82 = hook_or_fn_0x3a3a88(v8[0]);
    goto label_0x3a5db8;

label_0x3a52d0: ;
    r83 = DYMsg(v8[0], @selector(nextResponder));
    if (!r83) goto label_0x3a5310;
    r84 = DYMsg(r83, @selector(class));
    r85 = DYCallSDK(NSStringFromClass, r84);
    r86 = DYMsg(r85, @selector(containsString:), @"CommentContainerInnerViewController");
    if ((r86 & 1)) goto label_0x3a5360;
    r87 = DYMsg(v8[0], @selector(frame));
    r88 = DYCallSDK(CGRectGetMinY, r87, @"CommentContainerInnerViewController");
    r89 = DYMsg(v8[0], @selector(frame));
    r90 = DYCallSDK(CGRectGetHeight, r89, @"CommentContainerInnerViewController");
    r91 = DYMsg(v8[0], @selector(frame));
    r92 = DYCallSDK(CGRectGetWidth, r91, @"CommentContainerInnerViewController");
    r93 = DYMsg(r58, @selector(bounds));
    r94 = DYCallSDK(CGRectGetWidth, r93, @"CommentContainerInnerViewController");
    if (d13 < (d0 + -8)) goto label_0x3a5db4;
    if (d11 <= d9) goto label_0x3a5db4;

label_0x3a5360: ;
    if (!v8[0]) goto label_0x3a5d50;
    r95 = hook_or_fn_0x02b0e4(v8[0]);
    if (!r95) goto label_0x3a53ac;
    r96 = DKPrefBool(@"DYInsCommentGlass");
    if (!(r96 & 1)) goto label_0x3a53ac;
    r97 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if ((w8 & 1)) goto label_0x3a53e8;
    goto label_0x3a5460;
    if (!(w8 & 1)) goto label_0x3a544c;
    r98 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r99 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r100 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r101 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x3a54cc;

label_0x3a544c: ;
    r102 = DYMsg(v0, @selector(whiteColor));
    r103 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r104 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r105 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r106 = DYMsg(v8[0], @selector(bounds));
    r107 = DYCallSDK(CGRectGetWidth, r106);
    if ((0 & 1)) goto label_0x3a5540;
    r108 = DYMsg(v8[0], @selector(layer));
    r109 = DYMsg(r108, @selector(setCornerRadius:), 32);
    r110 = DYMsg(v8[0], @selector(layer));
    r111 = DYMsg(r110, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r112 = DYMsg(v8[0], @selector(layer));
    r113 = DYMsg(r112, @selector(setMaskedCorners:), 3);
    r114 = DYMsg(v8[0], @selector(setClipsToBounds:), 1);
    r115 = DYMsg(v8[0], @selector(setBackgroundColor:), r102);

label_0x3a5540: ;
    r116 = DYMsg(v8[0], @selector(viewWithTag:), (0xf10b9 + 1));
    if (!r116) goto label_0x3a5568;
    r117 = DYMsg(r116, @selector(removeFromSuperview));

label_0x3a5568: ;
    r118 = DYMsg(v8[0], @selector(viewWithTag:), 0xf10b9);
    if (!r118) goto label_0x3a55a8;
    goto label_0x3a5618;
    r119 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d14 + -36), 8, d2, 3.5));
    r120 = DYMsg(r119, @selector(setTag:), 0xf10b9);
    r121 = DYMsg(r119, @selector(setUserInteractionEnabled:), 0);
    r122 = DYMsg(r119, @selector(layer));
    r123 = DYMsg(r122, @selector(setCornerRadius:), 1.75);
    r124 = DYMsg(v8[0], @selector(addSubview:), r119);

label_0x3a5618: ;
    r125 = DYMsg(r119, @selector(setBackgroundColor:), r105);
    r126 = DYMsg(r119, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r127 = DYMsg(v8[0], @selector(bringSubviewToFront:), r119);
    r128 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r129 = DYMsg(v8[0], @selector(subviews));
    r130 = DYMsg(r129, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x3a0, 16);
    if (!r130) goto label_0x3a56e8;

label_0x3a5680: ;

label_0x3a5684: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3a5694;
    r131 = DYCallSDK(objc_enumerationMutation, r129);

label_0x3a5694: ;
    r132 = DYMsg(v8[0], @selector(tag));
    if (r132 == 0xf10b9) goto label_0x3a56d0;
    r133 = DYMsg(v8[0], @selector(tag));
    if (r133 == (0xf10b9 + 1)) goto label_0x3a56d0;
    r134 = DYMsg(v8[0], @selector(tag));
    if (r134 == (0xf10b9 + 0x5b)) goto label_0x3a56d0;
    r135 = DYMsg(r128, @selector(addObject:), v8[0]);
    if ((0 + 1) < r130) goto label_0x3a5684;
    r136 = DYMsg(r129, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x3a0, 16);
    if (r136) goto label_0x3a5680;
    r137 = DYMsg(r128, @selector(count));
    if (!r137) goto label_0x3a5d34;
    if (0 == 0x2bc) goto label_0x3a5d34;
    r138 = DYMsg(r128, @selector(firstObject));
    r139 = DYMsg(r128, @selector(removeObjectAtIndex:), 0);
    r140 = DYMsg(r138, @selector(class));
    r141 = DYCallSDK(NSStringFromClass, r140, 0, &local_0x3a0);
    r142 = DYMsg(r141, @selector(containsString:), @"ScrollEdgeEffectView");
    if (!r142) goto label_0x3a5764;
    r143 = DYMsg(r138, @selector(setHidden:), 1);
    r144 = DYMsg(r138, @selector(setAlpha:), 0.0);
    goto label_0x3a57ac;

label_0x3a5764: ;
    r145 = DYMsg(r141, @selector(containsString:), @"TemplateAnchorView");
    if ((r145 & 1)) goto label_0x3a57a0;
    r146 = DYMsg(r141, @selector(containsString:), @"CommentSearchAnchorView");
    if ((r146 & 1)) goto label_0x3a57a0;
    r147 = DYMsg(r141, @selector(containsString:), @"SearchAnchorView");
    if (!r147) goto label_0x3a57c4;
    r148 = DYMsg(r138, @selector(setAlpha:), 0.0);
    r149 = DYMsg(r138, @selector(setUserInteractionEnabled:), 0);
    goto label_0x3a56f8;

label_0x3a57c4: ;
    r150 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r151 = DYCallSDK(objc_opt_isKindOfClass, r138, r150);
    if ((r151 & 1)) goto label_0x3a5868;
    r152 = DYMsg(r141, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r152 & 1)) goto label_0x3a5868;
    r153 = DYMsg(r141, @selector(containsString:), @"CommentVCHeaderCloseBar");
    if ((r153 & 1)) goto label_0x3a5868;
    r154 = DYMsg(r141, @selector(containsString:), @"CommentNewCell");
    if ((r154 & 1)) goto label_0x3a5868;
    r155 = DYMsg(r141, @selector(containsString:), @"CommentFooterView");
    if ((r155 & 1)) goto label_0x3a5868;
    r156 = DYMsg(r141, @selector(containsString:), @"CommentBaseFooterView");
    if ((r156 & 1)) goto label_0x3a5868;
    r157 = DYMsg(r141, @selector(containsString:), @"AWETabContainerSectionCell");
    if ((r157 & 1)) goto label_0x3a5868;
    r158 = DYMsg(r141, @selector(containsString:), @"CommentLoadMoreFooter");
    if (!r158) goto label_0x3a5bfc;
    r159 = DYMsg(r138, @selector(setBackgroundColor:), r102);
    r160 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r161 = DYCallSDK(objc_opt_isKindOfClass, r138, r160, r102);
    if (!(r161 & 1)) goto label_0x3a58c0;
    r162 = DYMsg(r138, @selector(contentInset));
    if (d0 <= 0.0) goto label_0x3a58bc;
    r163 = DYMsg(r138, @selector(contentInset));
    if (d0 > 14) goto label_0x3a58bc;
    r164 = DYMsg(r138, @selector(contentInset));
    r165 = DYMsg(r138, @selector(setContentInset:), r102);

label_0x3a58c0: ;
    r166 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r167 = DYCallSDK(objc_opt_isKindOfClass, r138, r166);
    if (!(r167 & 1)) goto label_0x3a591c;
    r168 = DYMsg(r138, @selector(textColor));
    if (!w8) goto label_0x3a5ad4;
    r169 = hook_or_fn_0x3a5ee0(r168, r166);
    if ((r169 & 1)) goto label_0x3a5adc;
    goto label_0x3a5ae8;

label_0x3a591c: ;
    r170 = DYMsg(r138, @selector(class));
    r171 = DYCallSDK(NSStringFromClass, r170);
    r172 = DYMsg(r171, @selector(containsString:), @"BaseCellCommentLabel");
    if ((r172 & 1)) goto label_0x3a5958;
    r173 = DYMsg(r171, @selector(containsString:), @"YYLabel");
    if (!r173) goto label_0x3a5af0;

label_0x3a5958: ;
    r174 = DYCallSDK(NSSelectorFromString, @"attributedText");
    r175 = DYCallSDK(NSSelectorFromString, @"setAttributedText:");
    r176 = DYCallSDK(objc_opt_respondsToSelector, r138, r174);
    if (!(r176 & 1)) goto label_0x3a5af0;
    r177 = DYCallSDK(objc_opt_respondsToSelector, r138, r175);
    if (!(r177 & 1)) goto label_0x3a5af0;
    r178 = DYMsg(r138, r174, v2);
    r179 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r180 = DYCallSDK(objc_opt_isKindOfClass, r178, r179);
    if (!(r180 & 1)) goto label_0x3a5acc;
    r181 = DYMsg(r178, @selector(length));
    if (!r181) goto label_0x3a5acc;
    r182 = DYMsg(r178, @selector(length));
    r183 = DYMsg(r178, @selector(enumerateAttribute:inRange:options:usingBlock:), DYVal(NSForegroundColorAttributeName), 0, r182, 0);
    if (&local_0x280[0x18] != 1) goto label_0x3a5ac4;
    r184 = DYMsg(r178, @selector(mutableCopy));
    r185 = DYMsg(r178, @selector(length));
    r186 = DYMsg(r178, @selector(enumerateAttribute:inRange:options:usingBlock:), DYVal(NSForegroundColorAttributeName), 0, r185, 0);
    r187 = DYMsg(r138, r175, r184);

label_0x3a5ac4: ;
    r188 = __Block_object_dispose(&local_0x280, 8);
    goto label_0x3a5af0;
    r189 = hook_or_fn_0x3a5e20(r171, 8);
    if (!r189) goto label_0x3a5ae8;

label_0x3a5adc: ;
    r190 = DYMsg(r138, @selector(setTextColor:), r103);
    r191 = DYMsg(r141, @selector(containsString:), @"CommentInteractionBaseButton");
    if (!r191) goto label_0x3a5b60;
    if (!w8) goto label_0x3a5b38;
    r192 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"CommentInteractionBaseButton", v3);
    goto label_0x3a5b50;

label_0x3a5b38: ;
    r193 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x3a5b50: ;
    r194 = DYMsg(r138, @selector(setBackgroundColor:), v0);
    r195 = DYMsg(r138, @selector(subviews));
    r196 = DYMsg(r195, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x320, 16);
    if (!r196) goto label_0x3a5bf4;

label_0x3a5b8c: ;

label_0x3a5b90: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3a5ba0;
    r197 = DYCallSDK(objc_enumerationMutation, r195);

label_0x3a5ba0: ;
    r198 = DYMsg(v8[0], @selector(tag));
    if (r198 == 0xf10b9) goto label_0x3a5bdc;
    r199 = DYMsg(v8[0], @selector(tag));
    if (r199 == (0xf10b9 + 1)) goto label_0x3a5bdc;
    r200 = DYMsg(v8[0], @selector(tag));
    if (r200 == (0xf10b9 + 0x5b)) goto label_0x3a5bdc;
    r201 = DYMsg(r128, @selector(addObject:), v8[0]);
    if ((0 + 1) < r196) goto label_0x3a5b90;
    r202 = DYMsg(r195, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x320, 16);
    if (r202) goto label_0x3a5b8c;
    goto label_0x3a57ac;

label_0x3a5bfc: ;
    r203 = DYMsg(r138, @selector(backgroundColor));
    if (!r203) goto label_0x3a5c64;
    r204 = DYMsg(r141, @selector(containsString:), @"Audio");
    if ((r204 & 1)) goto label_0x3a5c64;
    r205 = DYMsg(r141, @selector(containsString:), @"HighLight");
    if ((r205 & 1)) goto label_0x3a5c64;
    r206 = DYMsg(r141, @selector(containsString:), @"ActionView");
    if ((r206 & 1)) goto label_0x3a5c64;
    r207 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r208 = DYCallSDK(objc_opt_isKindOfClass, r138, r207, @"ActionView");
    if (!(r208 & 1)) goto label_0x3a5c6c;
    goto label_0x3a58c0;
    r209 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r210 = DYCallSDK(objc_opt_isKindOfClass, r138, r209, @"ActionView");
    if ((r210 & 1)) goto label_0x3a58c0;
    r211 = DYMsg(r138, @selector(bounds));
    r212 = DYCallSDK(CGRectGetWidth, r211, r209, @"ActionView");
    r213 = DYMsg(r138, @selector(bounds));
    r214 = DYCallSDK(CGRectGetHeight, r213, r209, @"ActionView");
    if (d10 < d11) goto label_0x3a58c0;
    r215 = DYMsg(r138, @selector(backgroundColor));
    r216 = hook_or_fn_0x3a5e20(r215, r209, @"ActionView");
    if (!r216) goto label_0x3a5cd4;
    goto label_0x3a5cf8;

label_0x3a5cd4: ;
    r217 = DYMsg(r138, @selector(backgroundColor));
    r218 = hook_or_fn_0x3a5ee0(r217);
    if (!r218) goto label_0x3a58c0;
    r219 = DYMsg(r138, @selector(setBackgroundColor:), r102);
    goto label_0x3a58c0;
    goto label_0x3a5d04;

label_0x3a5d04: ;
    r220 = __Block_object_dispose(&local_0x280, 8);
    goto label_0x3a5d20;

label_0x3a5d20: ;
    if (8 != 1) goto label_0x3a5e1c;
    r221 = DYCallSDK(objc_begin_catch, r220);
    r222 = DYCallSDK(objc_end_catch, r221);
    goto label_0x3a5af0;
    r223 = hook_or_fn_0x45cc34(v8[0]);
    if (d0 <= 0.0) goto label_0x3a5db4;
    r224 = DYMsg(v8[0], @selector(layer));
    r225 = DYMsg(r224, @selector(setCornerRadius:), d0);
    r226 = DYMsg(v8[0], @selector(layer));
    r227 = DYMsg(r226, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r228 = DYMsg(v8[0], @selector(layer));
    r229 = DYMsg(r228, @selector(setMaskedCorners:), 3);
    if ((0 + 1) < r67) goto label_0x3a51d0;
    r230 = DYMsg(r66, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x2a0, 16);
    if (r230) goto label_0x3a51cc;

label_0x3a5df4: ;
    if (stack_chk_guard != v8) goto label_0x3a5e14;
    return arg0;

label_0x3a5e14: ;
    r231 = __Unwind_Resume(v0);

label_0x3a4e0c: ;
label_0x3a4f94: ;
label_0x3a4fac: ;
label_0x3a4fb0: ;
label_0x3a4fb4: ;
label_0x3a4fb8: ;
label_0x3a4fe4: ;
label_0x3a4fec: ;
label_0x3a4ff4: ;
label_0x3a5064: ;
label_0x3a523c: ;
label_0x3a5310: ;
label_0x3a53ac: ;
label_0x3a53e8: ;
label_0x3a5460: ;
label_0x3a54cc: ;
label_0x3a55a8: ;
label_0x3a56d0: ;
label_0x3a56e8: ;
label_0x3a56f8: ;
label_0x3a57a0: ;
label_0x3a57ac: ;
label_0x3a5868: ;
label_0x3a58bc: ;
label_0x3a5acc: ;
label_0x3a5ad4: ;
label_0x3a5ae8: ;
label_0x3a5af0: ;
label_0x3a5b60: ;
label_0x3a5bdc: ;
label_0x3a5bf4: ;
label_0x3a5c64: ;
label_0x3a5c6c: ;
label_0x3a5cf8: ;
label_0x3a5d34: ;
label_0x3a5d50: ;
label_0x3a5db4: ;
label_0x3a5db8: ;
label_0x3a5dec: ;
label_0x3a5dfc: ;
label_0x3a5e1c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsNativeCommentLeftActionProxy

@implementation DIInsNativeCommentLeftActionProxy

// [0x3a3588..0x3a35a4]
- (void)handleLeftActionTap:(id)handleLeftActionTap {
    return;
}

// [0x3a35a4..0x3a35b8]
- (id)inputContainer {
    return self->_inputContainer;
}

// [0x3a35b8..0x3a35bc]
- (void)setInputContainer:(id)inputContainer {
    self->_inputContainer = inputContainer;
    return;
}


@end
