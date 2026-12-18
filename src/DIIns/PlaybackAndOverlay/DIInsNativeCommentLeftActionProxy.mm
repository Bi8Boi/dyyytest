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
    r1 = [(id)arg1 objectForKeyedSubscript:@"comments"];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"comments", arg3);
    if (!(r3 & 1)) goto label_0x3a2864;
    r4 = [(id)arg1 objectForKeyedSubscript:@"comments"];
    goto label_0x3a2868;

label_0x3a2864: ;
    if (arg0[0x30] != 1) goto label_0x3a28d8;
    r5 = [0 count];
    if ((arg3 & 1)) goto label_0x3a28d8;
    if (r5) goto label_0x3a28d8;
    r6 = hook_or_fn_0x3a1c5c(0, @"/aweme/v1/comment/list/", arg0[0x20], &local_0x28);
    goto label_0x3a29b4;
    r7 = [(id)*(arg0 + 0x28) setIsLoading:0];
    r8 = [(id)*(arg0 + 0x28) spinner];
    r9 = [(id)r8 stopAnimating];
    r10 = [(id)*(arg0 + 0x28) awemeID];
    r11 = [0 count];
    r12 = hook_or_fn_0x3a25dc(arg1, @"has_more", 0, &local_0x28);
    r13 = [(id)arg2 localizedDescription];
    r14 = [NSString stringWithFormat:@"item=%@ cnt=%lu hasMore=%lld err=%@"];
    r15 = hook_or_fn_0x3748f8(@"ig_comment_list", r14, @"item=%@ cnt=%lu hasMore=%lld err=%@", &local_0x28);
    r16 = [(id)*(arg0 + 0x28) applyLoadedCommentDicts:0 json:arg1 reset:arg0[0x30]];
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
    r1 = [(id)*(arg0 + 0x20) setIsLoading:0];
    r2 = [(id)*(arg0 + 0x20) spinner];
    r3 = [(id)r2 stopAnimating];
    r4 = [(id)arg1 objectForKeyedSubscript:@"comments"];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"comments", arg3);
    if (!(r6 & 1)) goto label_0x3a2a60;
    r7 = [(id)arg1 objectForKeyedSubscript:@"comments"];
    goto label_0x3a2a64;

label_0x3a2a60: ;
    r8 = [(id)*(arg0 + 0x20) applyLoadedCommentDicts:0 json:arg1 reset:1];

label_0x3a2a84: ;
    return arg1;

label_0x3a2a64: ;
    return (DYVal)DYVal();
}

// [0x3a2a90..0x3a2b34] // Refs: NSString
DYVal hook_or_fn_0x3a2a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!*(arg0 + 0x20)) goto label_0x3a2b28;
    r1 = [(id)*(arg0 + 0x20) voiceSeconds];
    r2 = [(id)*(arg0 + 0x20) setVoiceSeconds:(r1 + 1)];
    r3 = [(id)*(arg0 + 0x20) voiceSeconds];
    r4 = [(id)*(arg0 + 0x20) voiceSeconds];
    r5 = [NSString stringWithFormat:@"录音中 %02ld:%02ld"];
    r6 = [(id)*(arg0 + 0x20) voiceTimerLbl];
    r7 = [(id)r6 setText:r5];
    r8 = [(id)*(arg0 + 0x20) voiceSeconds];
    if (r8 < 60) goto label_0x3a2b28;
    r9 = [(id)*(arg0 + 0x20) finishAndSendVoice];

label_0x3a2b28: ;
    return *(arg0 + 0x20);
}

// [0x3a2b34..0x3a2b94]
DYVal hook_or_fn_0x3a2b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x20);
}

// [0x3a2b94..0x3a2bdc]
DYVal hook_or_fn_0x3a2b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x3a2bd0;
    if (!(arg0[0x28] & 1)) goto label_0x3a2bc0;
    r1 = [(id)*(arg0 + 0x20) startVoiceRecording];
    goto label_0x3a2bd0;

label_0x3a2bc0: ;
    r2 = [(id)*(arg0 + 0x20) showTipToast:@"请先在系统设置中开启抖音麦克风权限"];

label_0x3a2bd0: ;
    return *(arg0 + 0x20);
}

// [0x3a2bdc..0x3a2c44]
DYVal hook_or_fn_0x3a2bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v20;
    if (!arg0[0x20]) goto label_0x3a2c40;
    r1 = [arg0[0x28] setPendingAttachImage:arg0[0x20]];
    r2 = [(id)r1 imagePreviewIV];
    r3 = [(id)r2 setImage:v20];
    r4 = [arg0[0x28] setNeedsLayout];
    r5 = [arg0[0x28] layoutIfNeeded];
    return [arg0[0x28] showTipToast:@"已选择评论图片，点击发送提交"];

label_0x3a2c40: ;
    return v0;
}

// [0x3a2c44..0x3a2c9c]
DYVal hook_or_fn_0x3a2c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x28);
}

// [0x3a2c9c..0x3a2cd0] // Refs: UIImage
DYVal hook_or_fn_0x3a2c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [UIImage class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3a2cc4;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x3a2cc4: ;
    return arg1;
}

// [0x3a2cd0..0x3a2d20] // Refs: UIImage
DYVal hook_or_fn_0x3a2cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3a2d14;
    r2 = [UIImage imageWithData:arg1];
    r3 = (arg0[0x20][0x10])(arg0[0x20], r2, arg1, arg3);

label_0x3a2d14: ;
    return arg1;
}

// [0x3a2d20..0x3a2d8c]
DYVal hook_or_fn_0x3a2d20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!*(arg0 + 0x28)) goto label_0x3a2d80;
    if (!arg0[0x20]) goto label_0x3a2d80;
    r1 = [(id)*(arg0 + 0x28) setPendingAttachImage:arg0[0x20]];
    r2 = [(id)*(arg0 + 0x28) imagePreviewIV];
    r3 = [(id)r2 setImage:arg0[0x20]];
    r4 = [(id)*(arg0 + 0x28) setNeedsLayout];
    r5 = [(id)*(arg0 + 0x28) layoutIfNeeded];
    r6 = [(id)*(arg0 + 0x28) showTipToast:@"已选择评论图片，点击发送提交"];

label_0x3a2d80: ;
    return *(arg0 + 0x28);
}

// [0x3a2d8c..0x3a2edc] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x3a2d8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r3) goto label_0x3a2eb0;

label_0x3a2df0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3a2e00;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r5);
    if (!(r6 & 1)) goto label_0x3a2e98;
    r7 = [(*v8)[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r8) goto label_0x3a2e90;

label_0x3a2e38: ;
    if ((*v8) == (*(*v8))) goto label_0x3a2e48;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] isHidden];
    if ((r10 & 1)) goto label_0x3a2e78;
    r11 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x3a2e78;
    r12 = [(*v8)[0] rootViewController];
    if (r12) goto label_0x3a2eb8;
    if ((0 + 1) < r8) goto label_0x3a2e3c;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r13) goto label_0x3a2e38;
    if ((0 + 1) < r3) goto label_0x3a2df4;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r14) goto label_0x3a2df0;

label_0x3a2eb0: ;
    goto label_0x3a2ec0;
    if ((*stack_chk_guard) != v8) goto label_0x3a2ed8;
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
    r1 = [arg0[0x20] setNeedsLayout];
    return [arg0[0x20] layoutIfNeeded];
}

// [0x3a2ef8..0x3a2f14]
DYVal hook_or_fn_0x3a2ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] setNeedsLayout];
    return [arg0[0x20] layoutIfNeeded];
}

// [0x3a2f14..0x3a2f50]
DYVal hook_or_fn_0x3a2f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] sheetView];
    r2 = [(id)r1 setTransform:&local_0x0];
    r3 = [arg0[0x20] setNeedsLayout];
    r4 = [arg0[0x20] layoutIfNeeded];
    return r4;
}

// [0x3a2f50..0x3a2f9c]
DYVal hook_or_fn_0x3a2f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] sheetView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x3a2f9c..0x3a2ff0]
DYVal hook_or_fn_0x3a2f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r4 = [arg0[0x20] sheetView];
    r5 = [(id)r4 setTransform:&local_0x0];
    return r4;
}

// [0x3a2ff0..0x3a302c]
DYVal hook_or_fn_0x3a2ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] removeFromSuperview];
    if (*0x88bc28 != arg0[0x20]) goto label_0x3a3024;
    *0x88bc28 = /* weak */ 0;

label_0x3a3024: ;
    return hook_or_fn_0x468d68();
}

// [0x3a302c..0x3a3078]
DYVal hook_or_fn_0x3a302c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] sheetView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x3a3078..0x3a307c]
DYVal hook_or_fn_0x3a3078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x3a307c..0x3a30a8]
DYVal hook_or_fn_0x3a307c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] tipToastLbl];
    r2 = [(id)r1 setAlpha:1];
    return r1;
}

// [0x3a30a8..0x3a30ec]
DYVal hook_or_fn_0x3a30a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_time, 0, 0x77359400, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
    return r2;
}

// [0x3a30ec..0x3a3130] // Refs: UIView
DYVal hook_or_fn_0x3a30ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = [UIView animateWithDuration:&local_0x8 animations:arg3];
    return r1;
}

// [0x3a3130..0x3a315c]
DYVal hook_or_fn_0x3a3130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] tipToastLbl];
    r2 = [(id)r1 setAlpha:0.0];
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
    r1 = [(id)*(arg0 + 0x20) myAvatarIV];
    r2 = [(id)r1 setImage:arg1];

label_0x3a31d8: ;
    return arg1;
}

// [0x3a31e4..0x3a3278] // Refs: UIGraphicsImageRenderer
DYVal hook_or_fn_0x3a31e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v30;
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:v30];
    r2 = [(id)r1 imageWithActions:&local_0x0];
    r3 = [(id)r2 imageWithRenderingMode:1];
    return r3;
}

// [0x3a3278..0x3a3588] // Refs: UIBezierPath
DYVal hook_or_fn_0x3a3278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal v0, v2, v3, v4, v5, v6;
    r1 = [(id)arg1 CGContext];
    r2 = [arg0[0x20] CGColor];
    r3 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r2, arg2, arg3);
    r4 = [arg0[0x20] CGColor];
    r5 = DY_SDK_CALL(CGContextSetFillColorWithColor, r1, r4, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextSetLineWidth, r1, r4, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextSetLineJoin, r1, 1, arg2, arg3);
    r9 = [arg0[0x28] isEqualToString:@"photo"];
    if (!r9) goto label_0x3a33c0;
    r10 = [UIBezierPath bezierPathWithRoundedRect:@"photo" cornerRadius:arg3];
    r11 = [(id)r10 setLineWidth:@"photo"];
    r12 = [(id)r10 stroke];
    r13 = DY_SDK_CALL(CGContextFillEllipseInRect, r1, 1, @"photo", arg3);
    r14 = [UIBezierPath bezierPath];
    r15 = [(id)r14 moveToPoint:@"photo"];
    r16 = [(id)r14 addLineToPoint:@"photo"];
    r17 = [(id)r14 addLineToPoint:@"photo"];
    r18 = [(id)r14 addLineToPoint:@"photo"];
    r19 = [(id)r14 addLineToPoint:@"photo"];
    goto label_0x3a3480;

label_0x3a33c0: ;
    r20 = [r10[0x28] isEqualToString:@"emoji"];
    if (!r20) goto label_0x3a3498;
    r21 = [UIBezierPath bezierPathWithOvalInRect:@"emoji"];
    r22 = [(id)r21 setLineWidth:@"emoji"];
    r23 = [(id)r21 stroke];
    r24 = DY_SDK_CALL(CGContextFillEllipseInRect, r14, @"emoji");
    r25 = DY_SDK_CALL(CGContextFillEllipseInRect, r14, @"emoji");
    r26 = [UIBezierPath bezierPathWithArcCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];

label_0x3a3480: ;
    r27 = [(id)v0 setLineWidth:v2];
    r28 = [(id)r26 stroke];
    return r21;

label_0x3a3498: ;
    r29 = [r21[0x28] isEqualToString:@"mic"];
    if (!r29) goto label_0x3a3580;
    r30 = [UIBezierPath bezierPathWithRoundedRect:@"mic" cornerRadius:v3];
    r31 = [(id)r30 setLineWidth:@"mic"];
    r32 = [(id)r30 stroke];
    r33 = [UIBezierPath bezierPathWithArcCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r34 = [(id)r33 setLineWidth:1];
    r35 = [(id)r33 stroke];
    r36 = [UIBezierPath bezierPath];
    r37 = [(id)r36 moveToPoint:1];
    r38 = [(id)r36 addLineToPoint:1];
    r39 = [(id)r36 moveToPoint:1];
    r40 = [(id)r36 addLineToPoint:1];
    r41 = [(id)r36 setLineWidth:1];
    r42 = [(id)r36 stroke];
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
    return DY_SDK_CALL(dispatch_once, 0x88bc38, __global_block_0x3a36b8);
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
    r1 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), arg1, arg2, arg3);
    g_data_0x88f2c8 = r1;
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLoad), &hook_or_fn_0x3a37cc, 0x88f2d0);
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(viewWillAppear:), &hook_or_fn_0x3a37f4, 0x88f2d8);
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidAppear:), &hook_or_fn_0x3a381c, 0x88f2e0);
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x3a3868, 0x88f2e8);
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(traitCollectionDidChange:), &hook_or_fn_0x3a3890, 0x88f2f0);
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x3a38b8, 0x88f2f8);
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(dismissWithAnimated:completion:), &hook_or_fn_0x3a3908, 0x88f300);
    DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(containerScrollViewDidScroll:), &hook_or_fn_0x3a3964, 0x88f308);
    r2 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWECommentInputBackgroundView"), DY_SDK_CALL(objc_getClass, "AWECommentContainerViewController"), @selector(containerScrollViewDidScroll:), &hook_or_fn_0x3a3964);
    g_data_0x88f310 = r2;
    return DYins_GatedHookMethod("DIInsCommentSheet", DY_SDK_CALL(objc_getClass, "AWECommentInputBackgroundView"), @selector(layoutSubviews), &hook_or_fn_0x3a39a0);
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
    r3 = [(id)arg0 isViewLoaded];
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
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bec6, kCFBooleanFalse, 1);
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
    r3 = [UIViewController class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x3a39fc;
    r5 = hook_or_fn_0x3a3a50(arg0, r3);
    if ((r5 & 1)) goto label_0x3a3a24;

label_0x3a39fc: ;
    r6 = [(id)arg0 nextResponder];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bec6, arg2, arg3);
    r2 = [(id)r1 boolValue];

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
    r1 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r2 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r3 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    r4 = [UIColor colorWithRed:v30 green:arg3 blue:v4 alpha:v5];
    goto label_0x3a3c38;

label_0x3a3ba4: ;
    r5 = [(id)v0 whiteColor];
    r6 = [UIColor whiteColor];
    r7 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r8 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x3a3c38: ;
    r9 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r10 = [(id)arg0 setBackgroundColor:r5];
    r11 = [NSMutableArray arrayWithObject:arg0];
    r12 = [(id)r11 count];
    if (!r12) goto label_0x3a3d94;
    if (0 == 0xfa) goto label_0x3a3d94;
    r13 = [(id)r11 firstObject];
    r14 = [(id)r11 removeObjectAtIndex:0];
    r15 = [(id)r13 isHidden];
    if ((r15 & 1)) goto label_0x3a3d10;
    r16 = [(id)r13 alpha];
    if (d0 <= 0.05) goto label_0x3a3d10;
    r17 = [(id)r13 bounds];
    r18 = DY_SDK_CALL(CGRectGetWidth, r17, 0);
    if (d0 <= 40) goto label_0x3a3d10;
    r19 = [(id)r13 class];
    r20 = DY_SDK_CALL(NSStringFromClass, r19, 0);
    r21 = [(id)r20 containsString:@"AudioInputView"];
    if ((r21 & 1)) goto label_0x3a4bd8;
    r22 = [(id)r20 containsString:@"AudioRecorder"];
    if ((r22 & 1)) goto label_0x3a4bd8;

label_0x3a3d10: ;
    r23 = [(id)r13 subviews];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x270 objects:&local_0x438 count:16];
    if (!r24) goto label_0x3a3d84;

label_0x3a3d48: ;

label_0x3a3d4c: ;
    if ((*v8) == (*&local_0x1f0)) goto label_0x3a3d5c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x3a3d5c: ;
    r26 = [(id)r11 addObject:v8[0]];
    if ((0 + 1) < r24) goto label_0x3a3d4c;
    r27 = [(id)r23 countByEnumeratingWithState:&local_0x270 objects:&local_0x438 count:16];
    if (r27) goto label_0x3a3d48;
    goto label_0x3a3c88;

label_0x3a3d94: ;
    r28 = [(id)arg0 subviews];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x230 objects:&local_0x3b8 count:16];
    if (!r29) goto label_0x3a4ba8;

label_0x3a3ef0: ;

label_0x3a3efc: ;
    if ((*v8) == (*r29)) goto label_0x3a3f14;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x3a3f14: ;
    r31 = [v8[0] class];
    r32 = DY_SDK_CALL(NSStringFromClass, r31);
    r33 = [(id)r32 containsString:@"InputViewKeyboardLayoutView"];
    if (!r33) goto label_0x3a3f74;
    if (!arg1) goto label_0x3a4448;
    r34 = [UIColor colorWithRed:@"InputViewKeyboardLayoutView" green:v3 blue:v4 alpha:v5];
    goto label_0x3a4458;

label_0x3a3f74: ;
    r35 = [(id)r32 containsString:@"CommentInputViewMiddleContainer"];
    if (!r35) goto label_0x3a4470;
    r36 = [v8[0] setBackgroundColor:r5];
    r37 = [v8[0] bounds];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, r5);
    r39 = [v8[0] bounds];
    r40 = DY_SDK_CALL(CGRectGetHeight, r39, r5);
    if (d15 > d0) goto label_0x3a4b70;
    r41 = [v8[0] subviews];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x338 count:16];
    if (!r42) goto label_0x3a44bc;

label_0x3a401c: ;
    if ((*v8) == (*r42)) goto label_0x3a4034;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x3a4034: ;
    r44 = [v8[0] tag];
    if (r44 == 0xf1112) goto label_0x3a4228;
    r45 = [v8[0] tag];
    if (r45 == (0xf1112 + 1)) goto label_0x3a4228;
    r46 = [v8[0] class];
    r47 = DY_SDK_CALL(NSStringFromClass, r46);
    r48 = [v8[0] accessibilityIdentifier];
    r49 = [v8[0] frame];
    r50 = DY_SDK_CALL(CGRectGetWidth, r49);
    r51 = [v8[0] frame];
    r52 = DY_SDK_CALL(CGRectGetHeight, r51);
    r53 = [((r48 == 0) ? @"" : r48) isEqualToString:@"CommentInputViewTextView"];
    if ((r53 & 1)) goto label_0x3a40f4;
    r54 = [(id)r47 containsString:@"CommentInputTextView"];
    if (!r54) goto label_0x3a4240;
    r55 = [UIColor clearColor];
    r56 = [v8[0] setBackgroundColor:r55];
    r57 = [v8[0] subviews];
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x2b8 count:16];
    if (!r58) goto label_0x3a4218;

label_0x3a4150: ;

label_0x3a4154: ;
    if ((*v8) == g_data_0x752ee8) goto label_0x3a4164;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);

label_0x3a4164: ;
    r60 = [UITextView class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r60);
    if ((r61 & 1)) goto label_0x3a41a8;
    r62 = [v8[0] class];
    r63 = DY_SDK_CALL(NSStringFromClass, r62, r60);
    r64 = [(id)r63 containsString:@"AWETextViewInternal"];
    if (!r64) goto label_0x3a41fc;

label_0x3a41a8: ;
    r65 = [UIColor clearColor];
    r66 = [v8[0] setBackgroundColor:r65];
    r67 = [UITextView class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r67, r65);
    if (!(r68 & 1)) goto label_0x3a41fc;
    r69 = [v8[0] setTextColor:r8];
    r70 = [v8[0] setTintColor:r8];
    r71 = [v8[0] setKeyboardAppearance:((arg1 != 0) ? 1 : (1 + 1))];
    if ((0 + 1) < r58) goto label_0x3a4154;
    r72 = [(id)r57 countByEnumeratingWithState:&local_0x1b0 objects:&local_0x2b8 count:16];
    if (r72) goto label_0x3a4150;

label_0x3a4228: ;
    if ((v9 + 1) < v8) goto label_0x3a4020;
    goto label_0x3a4428;

label_0x3a4240: ;
    r73 = [((r48 == 0) ? @"" : r48) isEqualToString:@"CommentInputViewTextViewPlaceHolderLabel"];
    if (!r73) goto label_0x3a42a8;
    r74 = [UIColor clearColor];
    r75 = [v8[0] setBackgroundColor:r74];
    r76 = [UILabel class];
    r77 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r76, r74);
    if (!(r77 & 1)) goto label_0x3a429c;
    r78 = [v8[0] setTextColor:r9];

label_0x3a429c: ;
    goto label_0x3a4220;

label_0x3a42a8: ;
    r79 = [((r48 == 0) ? @"" : r48) isEqualToString:@"CommentInputViewTextViewIntentLabel"];
    if (!r79) goto label_0x3a42f0;
    r80 = [UIColor clearColor];
    r81 = [v8[0] setBackgroundColor:r80];
    goto label_0x3a4220;

label_0x3a42f0: ;
    r82 = [(id)r47 containsString:@"AWEElementStackView"];
    if (!r82) goto label_0x3a433c;
    r83 = [v8[0] frame];
    r84 = DY_SDK_CALL(CGRectGetMinX, r83, @"AWEElementStackView");
    if (d0 < d9) goto label_0x3a4220;
    goto label_0x3a4220;

label_0x3a433c: ;
    if (d14 >= 1) goto label_0x3a43a8;
    if (0) goto label_0x3a4220;
    if (d14 < 32) goto label_0x3a4220;
    r85 = [UILabel class];
    r86 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r85);
    if ((r86 & 1)) goto label_0x3a43a0;
    r87 = [UIButton class];
    r88 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r87);
    if (!(r88 & 1)) goto label_0x3a4418;

label_0x3a43a0: ;
    goto label_0x3a4220;
    if (!arg1) goto label_0x3a43cc;
    r89 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x3a43f8;

label_0x3a43cc: ;
    r90 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x3a43f8: ;
    r91 = [v8[0] setBackgroundColor:v2];
    if (!(arg1 & 1)) goto label_0x3a4410;
    goto label_0x3a4220;
    goto label_0x3a4220;

label_0x3a4418: ;
    goto label_0x3a4220;

label_0x3a4428: ;
    r92 = [(id)r41 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x338 count:16];
    if (r92) goto label_0x3a401c;
    goto label_0x3a44c0;

label_0x3a4448: ;
    r93 = [(id)v0 whiteColor];

label_0x3a4458: ;
    r94 = [v8[0] setBackgroundColor:v2];
    if (!(arg1 & 1)) goto label_0x3a44b4;
    goto label_0x3a4b70;
    r95 = [v8[0] bounds];
    r96 = DY_SDK_CALL(CGRectGetWidth, r95);
    r97 = [(id)arg0 bounds];
    r98 = DY_SDK_CALL(CGRectGetWidth, r97);
    if (d12 < (d0 + -16)) goto label_0x3a4b70;
    r99 = [v8[0] bounds];
    r100 = DY_SDK_CALL(CGRectGetHeight, r99);
    if ((d0 + -16) < 44) goto label_0x3a4b70;
    r101 = [v8[0] setBackgroundColor:r5];
    goto label_0x3a4b70;
    goto label_0x3a4b70;
    r102 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bc30, r5);
    if (r102) goto label_0x3a4514;
    r103 = [DIInsNativeCommentLeftActionProxy new];
    r104 = [(id)r103 setInputContainer:arg0];
    r105 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bc30, r103, 1);

label_0x3a4514: ;
    r106 = [(id)r103 setInputContainer:arg0];
    r107 = [v8[0] viewWithTag:0xf1112];
    if (r107) goto label_0x3a4724;
    r108 = [UIButton buttonWithType:0];
    r109 = [(id)r108 setTag:0xf1112];
    r110 = [(id)r108 addTarget:r103 action:v15[0x5d8] forControlEvents:64];
    r111 = [[UIImageView alloc] initWithFrame:CGRectMake(0.0, 0.0, 34, d3)];
    r112 = [(id)r111 setTag:101];
    r113 = [(id)r111 setContentMode:2];
    r114 = [(id)r111 setClipsToBounds:1];
    r115 = [(id)r111 layer];
    r116 = [(id)r115 setCornerRadius:17];
    r117 = [(id)r111 layer];
    r118 = [(id)r117 setBorderWidth:0.5];
    r119 = [(id)r111 setUserInteractionEnabled:0];
    r120 = hook_or_fn_0x445f08(r119, 0, v15[0x5d8]);
    r121 = [(id)r111 setImage:r120];
    *&local_0x438 = /* weak */ r111;
    r122 = hook_or_fn_0x445f44(&local_0x188, &local_0x438, r120, v15[0x5d8]);
    r123 = [(id)r108 addSubview:r111];
    r124 = [UIColor whiteColor];
    r125 = hook_or_fn_0x3a31e4(@"mic", r124, r111, v15[0x5d8]);
    r126 = [[UIImageView alloc] initWithImage:r125];
    r127 = [(id)r126 setTag:102];
    r128 = [UIColor colorWithRed:102 green:v15[0x5d8] blue:64 alpha:v5];
    r129 = [(id)r126 setBackgroundColor:r128];
    r130 = [(id)r126 setContentMode:1];
    r131 = [(id)r126 layer];
    r132 = [(id)r131 setCornerRadius:7.5];
    r133 = [(id)r126 layer];
    r134 = [(id)r133 setBorderWidth:7.5];
    r135 = [(id)r126 setClipsToBounds:1];
    r136 = [(id)r126 setUserInteractionEnabled:0];
    r137 = [(id)r108 addSubview:r126];
    r138 = [v8[0] addSubview:r108];

label_0x3a4724: ;
    r139 = [v8[0] viewWithTag:(0xf1112 + 1)];
    if (r139) goto label_0x3a4794;
    r140 = [UIButton buttonWithType:0];
    r141 = [(id)r140 setTag:(0xf1112 + 1)];
    r142 = [(id)r140 setAccessibilityLabel:@"语音评论"];
    r143 = [(id)r140 addTarget:r103 action:v15[0x5d8] forControlEvents:64];
    r144 = [v8[0] addSubview:r140];
    r145 = hook_or_fn_0x3a31e4(@"mic", r9, r140, v15[0x5d8]);
    r146 = [(id)r140 setImage:r145 forState:0];
    r147 = [(id)r108 viewWithTag:101];
    r148 = [(id)r108 viewWithTag:102];
    if (!r147) goto label_0x3a48fc;
    if (!arg1) goto label_0x3a4810;
    r149 = [UIColor colorWithWhite:102 alpha:0];
    goto label_0x3a4840;

label_0x3a4810: ;
    r150 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x3a4840: ;
    r151 = [(id)v0 CGColor];
    r152 = [(id)r147 layer];
    r153 = [(id)r152 setBorderColor:r151];
    if (!(arg1 & 1)) goto label_0x3a4890;
    r154 = [UIColor colorWithRed:r151 green:v3 blue:v4 alpha:v5];
    goto label_0x3a48b0;
    r155 = [UIColor colorWithRed:r151 green:v3 blue:v4 alpha:v5];

label_0x3a48b0: ;
    r156 = [(id)r147 setBackgroundColor:v0];
    r157 = [(id)r147 image];
    if (!(r157 == 0)) goto label_0x3a48fc;
    r158 = hook_or_fn_0x445f08(r157, v0);
    r159 = [(id)r147 setImage:r158];

label_0x3a48fc: ;
    if (!r148) goto label_0x3a497c;
    r160 = [(id)r148 setHidden:1];
    if (!arg1) goto label_0x3a4930;
    r161 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    goto label_0x3a493c;

label_0x3a4930: ;
    r162 = [(id)v0 whiteColor];

label_0x3a493c: ;
    r163 = [(id)v0 CGColor];
    r164 = [(id)r148 layer];
    r165 = [(id)r164 setBorderColor:r163];
    r166 = [(id)r148 setFrame:CGRectMake(20, 20, 15, 15)];

label_0x3a497c: ;
    r167 = [(id)r108 setHidden:((d12 ls 62) ? 0 : (0 + 1))];
    r168 = [(id)r140 setHidden:1];
    if (!0) goto label_0x3a4a94;
    r169 = [0 frame];
    r170 = DY_SDK_CALL(CGRectGetHeight, r169, 1);
    r171 = [0 setBackgroundColor:r6];
    r172 = [0 layer];
    r173 = [(id)r172 setCornerRadius:(d14 * 0.5)];
    r174 = [0 layer];
    r175 = [(id)r174 setCornerCurve:(*kCACornerCurveContinuous)];
    r176 = [0 layer];
    r177 = [(id)r176 setBorderWidth:1];
    r178 = [(id)r7 CGColor];
    r179 = [0 layer];
    r180 = [(id)r179 setBorderColor:r178];
    if (((d12 hi 62) & 1)) goto label_0x3a4b48;
    r181 = [0 frame];
    r182 = [0 setFrame:CGRectMake(((d15 - d13) + -12), 12, -12, d3)];

label_0x3a4a94: ;
    if ((((d12 ls 62) ? 0 : (0 + 1)) & 1)) goto label_0x3a4ac0;
    r183 = [(id)r108 setFrame:CGRectMake(12, ((d12 + -34) * 0.5), 34, d3)];
    r184 = [v8[0] bringSubviewToFront:r108];

label_0x3a4ac0: ;
    if (d12 hi 62) goto label_0x3a4b48;
    if (!0) goto label_0x3a4ae4;
    r185 = [0 frame];
    r186 = DY_SDK_CALL(CGRectGetMinX, r185);
    goto label_0x3a4aec;

label_0x3a4ae4: ;

label_0x3a4aec: ;
    if (!0) goto label_0x3a4b10;
    r187 = [0 frame];
    r188 = [0 setFrame:CGRectMake((d0 - d1), 80, d2, d3)];

label_0x3a4b10: ;
    if (!0) goto label_0x3a4b2c;
    r189 = [0 frame];
    r190 = [0 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x3a4b2c: ;
    if (!0) goto label_0x3a4b48;
    r191 = [0 frame];
    r192 = [0 setFrame:CGRectMake(d0, d1, d2, d3)];
    if ((0 + 1) < r29) goto label_0x3a3efc;
    r193 = [(id)r28 countByEnumeratingWithState:&local_0x230 objects:&local_0x3b8 count:16];
    if (r193) goto label_0x3a3ef0;
    if ((*stack_chk_guard) != r193) goto label_0x3a4bec;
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
    r1 = [(id)*(arg0 + 0x20) setImage:arg1];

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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x3a5dfc;
    r2 = hook_or_fn_0x45cc34(arg0, v30, arg2, arg3);
    if (d0 ls 0.0) goto label_0x3a4ff4;
    r3 = [(id)arg0 isViewLoaded];
    if (!r3) goto label_0x3a4ff4;
    r4 = [(id)arg0 view];
    if (!r4) goto label_0x3a4fec;
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, v30, arg2, arg3);
    r7 = [(id)r4 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x3a0 count:16];
    if (!r8) goto label_0x3a4fe4;

label_0x3a4d14: ;

label_0x3a4d18: ;
    if ((*v8) == (*r8)) goto label_0x3a4d34;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x3a4d34: ;
    r10 = [v8[0] class];
    r11 = DY_SDK_CALL(NSStringFromClass, r10);
    r12 = [(id)r11 containsString:@"CommentInput"];
    if ((r12 & 1)) goto label_0x3a4fb8;
    r13 = [(id)r11 containsString:@"InputContainer"];
    if ((r13 & 1)) goto label_0x3a4fb8;
    r14 = [(id)r11 containsString:@"InputBackground"];
    if ((r14 & 1)) goto label_0x3a4fb8;
    r15 = [v8[0] accessibilityLabel];
    r16 = [((r15 == 0) ? @"" : r15) isEqualToString:@"关闭键盘"];
    if ((r16 & 1)) goto label_0x3a4fb4;
    r17 = [((r15 == 0) ? @"" : r15) isEqualToString:@"关闭"];
    if ((r17 & 1)) goto label_0x3a4fb4;
    r18 = [v8[0] nextResponder];
    if (!r18) goto label_0x3a4e0c;
    r19 = [(id)r18 class];
    r20 = DY_SDK_CALL(NSStringFromClass, r19, @"关闭");
    r21 = [(id)r20 containsString:@"CommentContainerInnerViewController"];
    if ((r21 & 1)) goto label_0x3a4e64;
    r22 = [v8[0] frame];
    r23 = DY_SDK_CALL(CGRectGetMinY, r22, @"CommentContainerInnerViewController");
    r24 = [v8[0] frame];
    r25 = DY_SDK_CALL(CGRectGetHeight, r24, @"CommentContainerInnerViewController");
    r26 = [v8[0] frame];
    r27 = DY_SDK_CALL(CGRectGetWidth, r26, @"CommentContainerInnerViewController");
    r28 = [(id)r4 bounds];
    r29 = DY_SDK_CALL(CGRectGetWidth, r28, @"CommentContainerInnerViewController");
    if (d11 <= (d0 + d13)) goto label_0x3a4fb0;

label_0x3a4e64: ;
    r30 = [v8[0] layer];
    r31 = [(id)r30 setCornerRadius:d0];
    r32 = [v8[0] layer];
    r33 = [(id)r32 setCornerCurve:(*kCACornerCurveContinuous)];
    r34 = [v8[0] layer];
    r35 = [(id)r34 setMaskedCorners:3];
    r36 = [v8[0] setClipsToBounds:1];
    r37 = [v8[0] subviews];
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x190 objects:&local_0x320 count:16];
    if (!r38) goto label_0x3a4fac;

label_0x3a4ee0: ;

label_0x3a4ee4: ;
    if ((*v8) == (*v8)) goto label_0x3a4ef4;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x3a4ef4: ;
    r40 = [v8[0] bounds];
    r41 = DY_SDK_CALL(CGRectGetWidth, r40);
    r42 = [v8[0] bounds];
    r43 = DY_SDK_CALL(CGRectGetWidth, r42);
    if (d9 < (d0 + d13)) goto label_0x3a4f94;
    r44 = [v8[0] frame];
    r45 = DY_SDK_CALL(CGRectGetMinY, r44);
    if ((d0 + d13) hi d14) goto label_0x3a4f94;
    r46 = [v8[0] layer];
    r47 = [(id)r46 cornerRadius];
    if (!((d0 + d13) > 0.0)) goto label_0x3a4f94;
    r48 = [v8[0] layer];
    r49 = [(id)r48 setCornerRadius:(d0 + d13)];
    r50 = [v8[0] layer];
    r51 = [(id)r50 setCornerCurve:(*kCACornerCurveContinuous)];
    r52 = [v8[0] layer];
    r53 = [(id)r52 setMaskedCorners:3];
    if ((0 + 1) < r38) goto label_0x3a4ee4;
    r54 = [(id)r37 countByEnumeratingWithState:&local_0x190 objects:&local_0x320 count:16];
    if (r54) goto label_0x3a4ee0;
    if ((0 + 1) < r8) goto label_0x3a4d18;
    r55 = [(id)r7 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x3a0 count:16];
    if (r55) goto label_0x3a4d14;
    r56 = hook_or_fn_0x45cbb0(arg0, &local_0x1d0, &local_0x3a0);
    if (!r56) goto label_0x3a5dfc;
    r57 = hook_or_fn_0x3a3a50(arg0, &local_0x1d0, &local_0x3a0);
    if (!r57) goto label_0x3a5dfc;
    r58 = [(id)arg0 view];
    if (!r58) goto label_0x3a5df4;
    r59 = hook_or_fn_0x3a315c(r58, &local_0x18f, &local_0x18e, &local_0x3a0);
    r60 = [(id)arg0 overrideUserInterfaceStyle];
    if (!r60) goto label_0x3a5050;
    r61 = [(id)arg0 setOverrideUserInterfaceStyle:0];

label_0x3a5050: ;
    r62 = [(id)r58 overrideUserInterfaceStyle];
    if (!r62) goto label_0x3a5064;
    r63 = [(id)r58 setOverrideUserInterfaceStyle:0];
    r64 = [(id)r58 bounds];
    r65 = DY_SDK_CALL(CGRectGetHeight, r64, 0);
    r66 = [(id)r58 subviews];
    r67 = [(id)r66 countByEnumeratingWithState:&local_0x140 objects:&local_0x2a0 count:16];
    if (!r67) goto label_0x3a5dec;

label_0x3a51cc: ;

label_0x3a51d0: ;
    if ((*v8) == (*v9)) goto label_0x3a51e0;
    r68 = DY_SDK_CALL(objc_enumerationMutation, r66);

label_0x3a51e0: ;
    r69 = [v8[0] class];
    r70 = DY_SDK_CALL(NSStringFromClass, r69);
    r71 = [v8[0] accessibilityLabel];
    r72 = [((r71 == 0) ? @"" : r71) isEqualToString:@"关闭键盘"];
    if ((r72 & 1)) goto label_0x3a523c;
    r73 = [((r71 == 0) ? @"" : r71) isEqualToString:@"关闭"];
    if (!r73) goto label_0x3a5298;
    r74 = [UIColor clearColor];
    r75 = [v8[0] setBackgroundColor:r74];
    r76 = [v8[0] viewWithTag:0xf10b9];
    r77 = [(id)r76 removeFromSuperview];
    r78 = [v8[0] viewWithTag:(0xf10b9 + 1)];
    r79 = [(id)r78 removeFromSuperview];
    goto label_0x3a5db8;

label_0x3a5298: ;
    r80 = [(id)r70 containsString:@"CommentInputContainerView"];
    if ((r80 & 1)) goto label_0x3a52c0;
    r81 = [(id)r70 containsString:@"CommentInputBackgroundView"];
    if (!r81) goto label_0x3a52d0;

label_0x3a52c0: ;
    r82 = hook_or_fn_0x3a3a88(v8[0]);
    goto label_0x3a5db8;

label_0x3a52d0: ;
    r83 = [v8[0] nextResponder];
    if (!r83) goto label_0x3a5310;
    r84 = [(id)r83 class];
    r85 = DY_SDK_CALL(NSStringFromClass, r84);
    r86 = [(id)r85 containsString:@"CommentContainerInnerViewController"];
    if ((r86 & 1)) goto label_0x3a5360;
    r87 = [v8[0] frame];
    r88 = DY_SDK_CALL(CGRectGetMinY, r87, @"CommentContainerInnerViewController");
    r89 = [v8[0] frame];
    r90 = DY_SDK_CALL(CGRectGetHeight, r89, @"CommentContainerInnerViewController");
    r91 = [v8[0] frame];
    r92 = DY_SDK_CALL(CGRectGetWidth, r91, @"CommentContainerInnerViewController");
    r93 = [(id)r58 bounds];
    r94 = DY_SDK_CALL(CGRectGetWidth, r93, @"CommentContainerInnerViewController");
    if (d13 < (d0 + -8)) goto label_0x3a5db4;
    if (d11 <= d9) goto label_0x3a5db4;

label_0x3a5360: ;
    if (!v8[0]) goto label_0x3a5d50;
    r95 = hook_or_fn_0x02b0e4(v8[0]);
    if (!r95) goto label_0x3a53ac;
    r96 = DKPrefBool(@"DYInsCommentGlass");
    if (!(r96 & 1)) goto label_0x3a53ac;
    r97 = [UIColor clearColor];
    if ((w8 & 1)) goto label_0x3a53e8;
    goto label_0x3a5460;
    if (!(w8 & 1)) goto label_0x3a544c;
    r98 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r99 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r100 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r101 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x3a54cc;

label_0x3a544c: ;
    r102 = [(id)v0 whiteColor];
    r103 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r104 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r105 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r106 = [v8[0] bounds];
    r107 = DY_SDK_CALL(CGRectGetWidth, r106);
    if ((0 & 1)) goto label_0x3a5540;
    r108 = [v8[0] layer];
    r109 = [(id)r108 setCornerRadius:32];
    r110 = [v8[0] layer];
    r111 = [(id)r110 setCornerCurve:(*kCACornerCurveContinuous)];
    r112 = [v8[0] layer];
    r113 = [(id)r112 setMaskedCorners:3];
    r114 = [v8[0] setClipsToBounds:1];
    r115 = [v8[0] setBackgroundColor:r102];

label_0x3a5540: ;
    r116 = [v8[0] viewWithTag:(0xf10b9 + 1)];
    if (!r116) goto label_0x3a5568;
    r117 = [(id)r116 removeFromSuperview];

label_0x3a5568: ;
    r118 = [v8[0] viewWithTag:0xf10b9];
    if (!r118) goto label_0x3a55a8;
    goto label_0x3a5618;
    r119 = [[UIView alloc] initWithFrame:CGRectMake((d14 + -36), 8, d2, 3.5)];
    r120 = [(id)r119 setTag:0xf10b9];
    r121 = [(id)r119 setUserInteractionEnabled:0];
    r122 = [(id)r119 layer];
    r123 = [(id)r122 setCornerRadius:1.75];
    r124 = [v8[0] addSubview:r119];

label_0x3a5618: ;
    r125 = [(id)r119 setBackgroundColor:r105];
    r126 = [(id)r119 setFrame:CGRectMake(d0, d1, d2, d3)];
    r127 = [v8[0] bringSubviewToFront:r119];
    r128 = [NSMutableArray array];
    r129 = [v8[0] subviews];
    r130 = [(id)r129 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x3a0 count:16];
    if (!r130) goto label_0x3a56e8;

label_0x3a5680: ;

label_0x3a5684: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3a5694;
    r131 = DY_SDK_CALL(objc_enumerationMutation, r129);

label_0x3a5694: ;
    r132 = [v8[0] tag];
    if (r132 == 0xf10b9) goto label_0x3a56d0;
    r133 = [v8[0] tag];
    if (r133 == (0xf10b9 + 1)) goto label_0x3a56d0;
    r134 = [v8[0] tag];
    if (r134 == (0xf10b9 + 0x5b)) goto label_0x3a56d0;
    r135 = [(id)r128 addObject:v8[0]];
    if ((0 + 1) < r130) goto label_0x3a5684;
    r136 = [(id)r129 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x3a0 count:16];
    if (r136) goto label_0x3a5680;
    r137 = [(id)r128 count];
    if (!r137) goto label_0x3a5d34;
    if (0 == 0x2bc) goto label_0x3a5d34;
    r138 = [(id)r128 firstObject];
    r139 = [(id)r128 removeObjectAtIndex:0];
    r140 = [(id)r138 class];
    r141 = DY_SDK_CALL(NSStringFromClass, r140, 0, &local_0x3a0);
    r142 = [(id)r141 containsString:@"ScrollEdgeEffectView"];
    if (!r142) goto label_0x3a5764;
    r143 = [(id)r138 setHidden:1];
    r144 = [(id)r138 setAlpha:0.0];
    goto label_0x3a57ac;

label_0x3a5764: ;
    r145 = [(id)r141 containsString:@"TemplateAnchorView"];
    if ((r145 & 1)) goto label_0x3a57a0;
    r146 = [(id)r141 containsString:@"CommentSearchAnchorView"];
    if ((r146 & 1)) goto label_0x3a57a0;
    r147 = [(id)r141 containsString:@"SearchAnchorView"];
    if (!r147) goto label_0x3a57c4;
    r148 = [(id)r138 setAlpha:0.0];
    r149 = [(id)r138 setUserInteractionEnabled:0];
    goto label_0x3a56f8;

label_0x3a57c4: ;
    r150 = [UICollectionView class];
    r151 = DY_SDK_CALL(objc_opt_isKindOfClass, r138, r150);
    if ((r151 & 1)) goto label_0x3a5868;
    r152 = [(id)r141 containsString:@"AWEBaseListSectionBackgroundView"];
    if ((r152 & 1)) goto label_0x3a5868;
    r153 = [(id)r141 containsString:@"CommentVCHeaderCloseBar"];
    if ((r153 & 1)) goto label_0x3a5868;
    r154 = [(id)r141 containsString:@"CommentNewCell"];
    if ((r154 & 1)) goto label_0x3a5868;
    r155 = [(id)r141 containsString:@"CommentFooterView"];
    if ((r155 & 1)) goto label_0x3a5868;
    r156 = [(id)r141 containsString:@"CommentBaseFooterView"];
    if ((r156 & 1)) goto label_0x3a5868;
    r157 = [(id)r141 containsString:@"AWETabContainerSectionCell"];
    if ((r157 & 1)) goto label_0x3a5868;
    r158 = [(id)r141 containsString:@"CommentLoadMoreFooter"];
    if (!r158) goto label_0x3a5bfc;
    r159 = [(id)r138 setBackgroundColor:r102];
    r160 = [UICollectionView class];
    r161 = DY_SDK_CALL(objc_opt_isKindOfClass, r138, r160, r102);
    if (!(r161 & 1)) goto label_0x3a58c0;
    r162 = [(id)r138 contentInset];
    if (d0 <= 0.0) goto label_0x3a58bc;
    r163 = [(id)r138 contentInset];
    if (d0 hi 14) goto label_0x3a58bc;
    r164 = [(id)r138 contentInset];
    r165 = [(id)r138 setContentInset:r102];

label_0x3a58c0: ;
    r166 = [UILabel class];
    r167 = DY_SDK_CALL(objc_opt_isKindOfClass, r138, r166);
    if (!(r167 & 1)) goto label_0x3a591c;
    r168 = [(id)r138 textColor];
    if (!w8) goto label_0x3a5ad4;
    r169 = hook_or_fn_0x3a5ee0(r168, r166);
    if ((r169 & 1)) goto label_0x3a5adc;
    goto label_0x3a5ae8;

label_0x3a591c: ;
    r170 = [(id)r138 class];
    r171 = DY_SDK_CALL(NSStringFromClass, r170);
    r172 = [(id)r171 containsString:@"BaseCellCommentLabel"];
    if ((r172 & 1)) goto label_0x3a5958;
    r173 = [(id)r171 containsString:@"YYLabel"];
    if (!r173) goto label_0x3a5af0;

label_0x3a5958: ;
    r174 = DY_SDK_CALL(NSSelectorFromString, @"attributedText");
    r175 = DY_SDK_CALL(NSSelectorFromString, @"setAttributedText:");
    r176 = DY_SDK_CALL(objc_opt_respondsToSelector, r138, r174);
    if (!(r176 & 1)) goto label_0x3a5af0;
    r177 = DY_SDK_CALL(objc_opt_respondsToSelector, r138, r175);
    if (!(r177 & 1)) goto label_0x3a5af0;
    r178 = objc_msgSend(r138, r174, v2);
    r179 = [NSAttributedString class];
    r180 = DY_SDK_CALL(objc_opt_isKindOfClass, r178, r179);
    if (!(r180 & 1)) goto label_0x3a5acc;
    r181 = [(id)r178 length];
    if (!r181) goto label_0x3a5acc;
    r182 = [(id)r178 length];
    r183 = [(id)r178 enumerateAttribute:(*NSForegroundColorAttributeName) inRange:0 options:r182 usingBlock:0];
    if (&local_0x280[0x18] != 1) goto label_0x3a5ac4;
    r184 = [(id)r178 mutableCopy];
    r185 = [(id)r178 length];
    r186 = [(id)r178 enumerateAttribute:(*NSForegroundColorAttributeName) inRange:0 options:r185 usingBlock:0];
    r187 = objc_msgSend(r138, r175, r184);

label_0x3a5ac4: ;
    r188 = __Block_object_dispose(&local_0x280, 8);
    goto label_0x3a5af0;
    r189 = hook_or_fn_0x3a5e20(r171, 8);
    if (!r189) goto label_0x3a5ae8;

label_0x3a5adc: ;
    r190 = [(id)r138 setTextColor:r103];
    r191 = [(id)r141 containsString:@"CommentInteractionBaseButton"];
    if (!r191) goto label_0x3a5b60;
    if (!w8) goto label_0x3a5b38;
    r192 = [UIColor colorWithWhite:@"CommentInteractionBaseButton" alpha:v3];
    goto label_0x3a5b50;

label_0x3a5b38: ;
    r193 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x3a5b50: ;
    r194 = [(id)r138 setBackgroundColor:v0];
    r195 = [(id)r138 subviews];
    r196 = [(id)r195 countByEnumeratingWithState:&local_0x190 objects:&local_0x320 count:16];
    if (!r196) goto label_0x3a5bf4;

label_0x3a5b8c: ;

label_0x3a5b90: ;
    if ((*v8) == (*v8)) goto label_0x3a5ba0;
    r197 = DY_SDK_CALL(objc_enumerationMutation, r195);

label_0x3a5ba0: ;
    r198 = [v8[0] tag];
    if (r198 == 0xf10b9) goto label_0x3a5bdc;
    r199 = [v8[0] tag];
    if (r199 == (0xf10b9 + 1)) goto label_0x3a5bdc;
    r200 = [v8[0] tag];
    if (r200 == (0xf10b9 + 0x5b)) goto label_0x3a5bdc;
    r201 = [(id)r128 addObject:v8[0]];
    if ((0 + 1) < r196) goto label_0x3a5b90;
    r202 = [(id)r195 countByEnumeratingWithState:&local_0x190 objects:&local_0x320 count:16];
    if (r202) goto label_0x3a5b8c;
    goto label_0x3a57ac;

label_0x3a5bfc: ;
    r203 = [(id)r138 backgroundColor];
    if (!r203) goto label_0x3a5c64;
    r204 = [(id)r141 containsString:@"Audio"];
    if ((r204 & 1)) goto label_0x3a5c64;
    r205 = [(id)r141 containsString:@"HighLight"];
    if ((r205 & 1)) goto label_0x3a5c64;
    r206 = [(id)r141 containsString:@"ActionView"];
    if ((r206 & 1)) goto label_0x3a5c64;
    r207 = [UIImageView class];
    r208 = DY_SDK_CALL(objc_opt_isKindOfClass, r138, r207, @"ActionView");
    if (!(r208 & 1)) goto label_0x3a5c6c;
    goto label_0x3a58c0;
    r209 = [UIButton class];
    r210 = DY_SDK_CALL(objc_opt_isKindOfClass, r138, r209, @"ActionView");
    if ((r210 & 1)) goto label_0x3a58c0;
    r211 = [(id)r138 bounds];
    r212 = DY_SDK_CALL(CGRectGetWidth, r211, r209, @"ActionView");
    r213 = [(id)r138 bounds];
    r214 = DY_SDK_CALL(CGRectGetHeight, r213, r209, @"ActionView");
    if (d10 < d11) goto label_0x3a58c0;
    r215 = [(id)r138 backgroundColor];
    r216 = hook_or_fn_0x3a5e20(r215, r209, @"ActionView");
    if (!r216) goto label_0x3a5cd4;
    goto label_0x3a5cf8;

label_0x3a5cd4: ;
    r217 = [(id)r138 backgroundColor];
    r218 = hook_or_fn_0x3a5ee0(r217);
    if (!r218) goto label_0x3a58c0;
    r219 = [(id)r138 setBackgroundColor:r102];
    goto label_0x3a58c0;
    goto label_0x3a5d04;

label_0x3a5d04: ;
    r220 = __Block_object_dispose(&local_0x280, 8);
    goto label_0x3a5d20;

label_0x3a5d20: ;
    if (8 != 1) goto label_0x3a5e1c;
    r221 = DY_SDK_CALL(objc_begin_catch, r220);
    r222 = DY_SDK_CALL(objc_end_catch, r221);
    goto label_0x3a5af0;
    r223 = hook_or_fn_0x45cc34(v8[0]);
    if (d0 <= 0.0) goto label_0x3a5db4;
    r224 = [v8[0] layer];
    r225 = [(id)r224 setCornerRadius:d0];
    r226 = [v8[0] layer];
    r227 = [(id)r226 setCornerCurve:(*kCACornerCurveContinuous)];
    r228 = [v8[0] layer];
    r229 = [(id)r228 setMaskedCorners:3];
    if ((0 + 1) < r67) goto label_0x3a51d0;
    r230 = [(id)r66 countByEnumeratingWithState:&local_0x140 objects:&local_0x2a0 count:16];
    if (r230) goto label_0x3a51cc;

label_0x3a5df4: ;
    if ((*stack_chk_guard) != v8) goto label_0x3a5e14;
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

// [0x3a35bc..0x3a35c0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
