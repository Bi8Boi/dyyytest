// ============================================================================
//  DIXFeedBottomOverlay.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXFeedBottomOverlay : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x889170 | Instance Size: 544 bytes
//  Members   : 74 ivars, 78 properties, 181 methods, 21 helper/hook funcs
//  Pref Keys : DYInsConfirmFavorite, DYInsConfirmFollow, DYInsConfirmLike, DYInsDanmakuIconGlass, DYInsDanmakuIconGlassClear, DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar, DYInsLongPressCopyDescription (+13 more)
//  Class Refs: AWECommentInputBackgroundView, AWEOpenURLMessage, AWERouter, CABasicAnimation, CAGradientLayer, CAMediaTimingFunction, CAShapeLayer, DITopDropCustomizeVC (+37 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x493f1c..0x49420c]
DYVal hook_or_fn_0x493f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x0;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(isIdleCollapsed));
    if ((r1 & 1)) goto label_0x493f54;
    r2 = DYMsg(arg0[0x20], @selector(collapsedAvatarIV));
    r3 = DYMsg(r2, @selector(setHidden:), 1);

label_0x493f54: ;
    r4 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x0);
    r6 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x0);
    r8 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r9 = DYMsg(r8, @selector(setTransform:), &local_0x0);
    r10 = DYMsg(arg0[0x20], @selector(window));
    if (!r10) goto label_0x49401c;
    r11 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r12 = DYMsg(r11, @selector(isHidden));
    if ((r12 & 1)) goto label_0x49401c;
    r13 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r14 = hook_or_fn_0x492394(r13, 1, 1);
    r15 = DYMsg(arg0[0x20], @selector(capsuleGlass));
    r16 = hook_or_fn_0x45f5ac(r15, 1, 1);

label_0x49401c: ;
    r17 = DYMsg(arg0[0x20], @selector(window));
    if (!r17) goto label_0x49410c;
    r18 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r19 = DYMsg(r18, @selector(isHidden));
    if (!(r19 & 1)) goto label_0x494050;
    goto label_0x494108;

label_0x494050: ;
    r20 = DYMsg(arg0[0x20], @selector(isIdleCollapsed));
    if ((r20 & 1)) goto label_0x49410c;
    r21 = DYMsg(arg0[0x20], @selector(expandedExtraFrame));
    r22 = DYCallSDK(CGRectGetWidth, r21);
    r23 = DYMsg(arg0[0x20], @selector(expandedExtraFrame));
    r24 = DYCallSDK(CGRectGetHeight, r23);
    r25 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r26 = DYMsg(r25, @selector(setBounds:), v2);
    r27 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r28 = DYMsg(r27, @selector(bounds));
    r29 = DYMsg(arg0[0x20], @selector(extraCircleBtn));
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r31 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r32 = hook_or_fn_0x492394(r31, 1, 1);
    r33 = DYMsg(arg0[0x20], @selector(extraCircleGlass));
    r34 = hook_or_fn_0x45f5ac(r33, 1, 1);

label_0x49410c: ;
    r35 = DYMsg(arg0[0x20], @selector(window));
    if (!r35) goto label_0x4941fc;
    r36 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r37 = DYMsg(r36, @selector(isHidden));
    if (!(r37 & 1)) goto label_0x494140;
    goto label_0x4941f8;

label_0x494140: ;
    r38 = DYMsg(arg0[0x20], @selector(isIdleCollapsed));
    if ((r38 & 1)) goto label_0x4941fc;
    r39 = DYMsg(arg0[0x20], @selector(expandedSearchFrame));
    r40 = DYCallSDK(CGRectGetWidth, r39);
    r41 = DYMsg(arg0[0x20], @selector(expandedSearchFrame));
    r42 = DYCallSDK(CGRectGetHeight, r41);
    r43 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r44 = DYMsg(r43, @selector(setBounds:), v2);
    r45 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r46 = DYMsg(r45, @selector(bounds));
    r47 = DYMsg(arg0[0x20], @selector(extraSearchBtn));
    r48 = DYMsg(r47, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r49 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r50 = hook_or_fn_0x492394(r49, 1, 1);
    r51 = DYMsg(arg0[0x20], @selector(extraSearchGlass));
    r52 = hook_or_fn_0x45f5ac(r51, 1, 1);

label_0x4941fc: ;
    r53 = DYMsg(arg0[0x20], @selector(syncMarqueeRims));
    return r53;

label_0x494108: ;
label_0x4941f8: ;
    return (DYVal)DYVal();
}

// [0x49420c..0x494254]
DYVal hook_or_fn_0x49420c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x494248;
    r1 = DYMsg(*(arg0 + 0x20), @selector(isDraggingSelect));
    if ((r1 & 1)) goto label_0x494248;
    if ((g_data_0x88bf39 & 1)) goto label_0x494248;
    r2 = hook_or_fn_0x45c014(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x494248;
    r3 = DYMsg(*(arg0 + 0x20), @selector(setIdleCollapsed:animated:), 1, 1);

label_0x494248: ;
    return *(arg0 + 0x20);
}

// [0x494254..0x4942d0]
DYVal hook_or_fn_0x494254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x4942b8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x4942b8;
    r2 = DYMsg(arg1, @selector(hasPrefix:), @"_");
    if ((r2 & 1)) goto label_0x494298;
    r3 = DYCallSDK(NSSelectorFromString, arg1, arg1, @"_", arg3);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, r3, @"_", arg3);
    if (!(r4 & 1)) goto label_0x4942b8;
    r5 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x4942bc;
    r6 = DYCallSDK(objc_begin_catch, r5, r3, arg1, arg3);
    r7 = DYCallSDK(objc_end_catch, r6, r3, arg1, arg3);

label_0x4942b8: ;
    return 0;

label_0x494298: ;
label_0x4942bc: ;
    return (DYVal)DYVal();
}

// [0x4942d0..0x494468] // Refs: NSArray, NSString
DYVal hook_or_fn_0x4942d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x494444;
    r1 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r1) goto label_0x494444;

label_0x494320: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x49433c;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x49433c: ;
    r3 = hook_or_fn_0x494254(arg0, v8[0]);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x4943f0;
    r6 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r6) goto label_0x494410;

label_0x494390: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4943a0;
    r7 = DYCallSDK(objc_enumerationMutation, r3);
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r8);
    if (!(r9 & 1)) goto label_0x4943c0;
    r10 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"http");
    if (r10) goto label_0x4943f8;
    if ((0 + 1) < r6) goto label_0x494394;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r11) goto label_0x494390;
    goto label_0x494414;
    goto label_0x494424;
    goto label_0x494414;

label_0x494410: ;
    if (!1) goto label_0x494448;
    if ((0 + 1) < r1) goto label_0x494328;
    r12 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r12) goto label_0x494320;

label_0x494444: ;
    if (stack_chk_guard != v8) goto label_0x494464;
    return 0;

label_0x494464: ;

label_0x494328: ;
label_0x494394: ;
label_0x4943a0: ;
label_0x4943c0: ;
label_0x4943f0: ;
label_0x4943f8: ;
label_0x494414: ;
label_0x494424: ;
label_0x494448: ;
    return (DYVal)DYVal();
}

// [0x494468..0x4944ec] // Refs: UIImage
DYVal hook_or_fn_0x494468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x4944e0;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 64) goto label_0x4944e0;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x4944dc;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x4944dc: ;
label_0x4944e0: ;
    return (DYVal)DYVal();
}

// [0x4944ec..0x494558]
DYVal hook_or_fn_0x4944ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setCachedAvatar:), arg0[0x20]);
    r2 = DYMsg(*(arg0 + 0x28), @selector(meAvatarIV));
    r3 = DYMsg(r2, @selector(setImage:), arg0[0x20]);
    r4 = DYMsg(*(arg0 + 0x28), @selector(collapsedAvatarIV));
    r5 = DYMsg(r4, @selector(setImage:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x494558..0x49462c]
DYVal hook_or_fn_0x494558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x49460c;
    if (arg2 > 10) goto label_0x49460c;
    r1 = hook_or_fn_0x494b7c(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x4945a0;
    goto label_0x49460c;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4945fc;

label_0x4945bc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4945cc;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x494558((*DYVal(v8))[0], arg1, (arg2 + 1));
    if (r5) goto label_0x494608;
    if ((0 + 1) < r3) goto label_0x4945c0;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4945bc;
    goto label_0x49460c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x494628;
    return r2;

label_0x494628: ;

label_0x4945a0: ;
label_0x4945c0: ;
label_0x4945cc: ;
label_0x4945fc: ;
label_0x494608: ;
label_0x49460c: ;
    return (DYVal)DYVal();
}

// [0x49462c..0x4946e4]
DYVal hook_or_fn_0x49462c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x4946c4;
    if (arg2 > 10) goto label_0x4946c4;
    r1 = hook_or_fn_0x494b7c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x494670;
    r2 = DYMsg(arg3, @selector(addObject:), arg0);
    goto label_0x4946c4;
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x4946c0;

label_0x49468c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x49469c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x49462c((*DYVal(v8))[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r4) goto label_0x494690;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x49468c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4946e0;
    return arg0;

label_0x4946e0: ;

label_0x494670: ;
label_0x494690: ;
label_0x49469c: ;
label_0x4946c0: ;
label_0x4946c4: ;
    return (DYVal)DYVal();
}

// [0x4946e4..0x4949c0] // Refs: NSString, UIControl
DYVal hook_or_fn_0x4946e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    if (!arg1) goto label_0x494704;
    *arg1 = 0;

label_0x494704: ;
    if (!arg0) goto label_0x494790;
    r1 = hook_or_fn_0x494254(arg0, @"imageNameString");
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x494758;
    r4 = hook_or_fn_0x494254(arg0, @"imageNameString");
    r5 = DYMsg(arg0, @selector(accessibilityLabel));
    r6 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x494798;
    r8 = DYMsg(arg0, @selector(isSelected));
    goto label_0x49479c;

label_0x494790: ;
    goto label_0x494830;

label_0x494798: ;

label_0x49479c: ;
    r9 = DYMsg(r4, @selector(hasPrefix:), @"icon_home_like_after");
    if ((r9 & 1)) goto label_0x4947bc;
    r10 = DYMsg(r4, @selector(containsString:), @"like_after");
    if (!r10) goto label_0x4947cc;

label_0x4947bc: ;
    if (!arg1) goto label_0x494824;

label_0x4947c0: ;
    *arg1 = 1;
    goto label_0x494828;

label_0x4947cc: ;
    r11 = DYMsg(r4, @selector(hasPrefix:), @"icon_home_like_before");
    if ((r11 & 1)) goto label_0x4947fc;
    r12 = DYMsg(r4, @selector(hasPrefix:), @"img_like_mask");
    if ((r12 & 1)) goto label_0x4947fc;
    r13 = DYMsg(r4, @selector(containsString:), @"home_like");
    if (!r13) goto label_0x494840;

label_0x4947fc: ;
    if (!arg1) goto label_0x494824;
    if ((0 & 1)) goto label_0x4947c0;
    r14 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"已赞");
    if ((r14 & 1)) goto label_0x4947c0;
    r15 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"取消赞");
    if (r15) goto label_0x4947c0;

label_0x494824: ;
    return 0;

label_0x494840: ;
    r16 = DYMsg(r4, @selector(hasPrefix:), @"icon_home_comment");
    if ((r16 & 1)) goto label_0x49485c;
    r17 = DYMsg(r4, @selector(containsString:), @"comment");
    if (!(r17 & 1)) goto label_0x494864;

label_0x49485c: ;
    goto label_0x494828;

label_0x494864: ;
    r18 = DYMsg(r4, @selector(hasPrefix:), @"icon_home_favorite_v2");
    if ((r18 & 1)) goto label_0x4948a4;
    r19 = DYMsg(r4, @selector(hasPrefix:), @"icon_home_favorite_active");
    if ((r19 & 1)) goto label_0x4948a4;
    r20 = DYMsg(r4, @selector(containsString:), @"favorite_after");
    if ((r20 & 1)) goto label_0x4948a4;
    r21 = DYMsg(r4, @selector(containsString:), @"collect_after");
    if (!r21) goto label_0x4948b4;

label_0x4948a4: ;
    if (!arg1) goto label_0x4948ac;
    *arg1 = 1;

label_0x4948ac: ;
    goto label_0x494828;

label_0x4948b4: ;
    r22 = DYMsg(r4, @selector(hasPrefix:), @"icon_home_unfavorite_v2");
    if ((r22 & 1)) goto label_0x4948f4;
    r23 = DYMsg(r4, @selector(hasPrefix:), @"img_collect_mask");
    if ((r23 & 1)) goto label_0x4948f4;
    r24 = DYMsg(r4, @selector(containsString:), @"favorite");
    if ((r24 & 1)) goto label_0x4948f4;
    r25 = DYMsg(r4, @selector(containsString:), @"collect");
    if (!r25) goto label_0x494920;

label_0x4948f4: ;
    if (!arg1) goto label_0x4948ac;
    if ((2 & 1)) goto label_0x4948a8;
    r26 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"已收藏");
    if ((r26 & 1)) goto label_0x4948a8;
    r27 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"取消收藏");
    if (r27) goto label_0x4948a8;
    goto label_0x4948ac;

label_0x494920: ;
    r28 = DYMsg(r4, @selector(hasPrefix:), @"iconHomeShareRight");
    if ((r28 & 1)) goto label_0x494960;
    r29 = DYMsg(r4, @selector(hasPrefix:), @"icon_home_share");
    if ((r29 & 1)) goto label_0x494960;
    r30 = DYMsg(r4, @selector(hasPrefix:), @"img_share_mask");
    if ((r30 & 1)) goto label_0x494960;
    r31 = DYMsg(r4, @selector(containsString:), @"share");
    if (!(r31 & 1)) goto label_0x494968;

label_0x494960: ;
    goto label_0x494828;

label_0x494968: ;
    r32 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"赞");
    if (r32) goto label_0x4947fc;
    r33 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"评论");
    if ((r33 & 1)) goto label_0x49485c;
    r34 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"收藏");
    if (r34) goto label_0x4948f4;
    r35 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"分享");
    if ((r35 & 1)) goto label_0x494960;
    r36 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(containsString:), @"转发");
    goto label_0x494828;

label_0x494758: ;
label_0x494828: ;
label_0x494830: ;
label_0x4948a8: ;
    return (DYVal)DYVal();
}

// [0x4949c0..0x494a6c]
DYVal hook_or_fn_0x4949c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x494a4c;

label_0x4949f4: ;
    r1 = DYMsg(arg0, @selector(window));
    if (arg0 == r1) goto label_0x494a4c;
    r2 = hook_or_fn_0x494b7c(arg0, @"AWEBaseElementView");
    if (!r2) goto label_0x494a30;
    r3 = hook_or_fn_0x494254(arg0, @"element");
    if (r3) goto label_0x494a64;

label_0x494a30: ;
    r4 = DYMsg(arg0, @selector(superview));
    if (r4) goto label_0x4949f4;

label_0x494a4c: ;
    return 0;

label_0x494a64: ;
    goto label_0x494a50;

label_0x494a50: ;
    return (DYVal)DYVal();
}

// [0x494a6c..0x494b7c] // Refs: NSCharacterSet, UILabel
DYVal hook_or_fn_0x494a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x494b60;
    if (arg1 == 7) goto label_0x494b60;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x494af8;
    r3 = DYMsg(arg0, @selector(isHidden));
    if ((r3 & 1)) goto label_0x494af8;
    r4 = DYMsg(arg0, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(r6, @selector(length));
    if (r7) goto label_0x494b60;
    r8 = DYMsg(arg0, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x494b58;

label_0x494b14: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x494b24;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x494a6c((*DYVal(v8))[0], (arg1 + 1));
    r12 = DYMsg(r11, @selector(length));
    if (r12) goto label_0x494b5c;
    if ((0 + 1) < r9) goto label_0x494b18;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x494b14;

label_0x494b58: ;
    if (stack_chk_guard != v8) goto label_0x494b78;
    return 0;

label_0x494b78: ;

label_0x494af8: ;
label_0x494b18: ;
label_0x494b24: ;
label_0x494b5c: ;
label_0x494b60: ;
    return (DYVal)DYVal();
}

// [0x494b7c..0x494bd4]
DYVal hook_or_fn_0x494b7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x494bbc;
    r2 = DYMsg(arg0, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(isEqualToString:), arg1);
    goto label_0x494bc0;

label_0x494bbc: ;
    return 0;

label_0x494bc0: ;
    return (DYVal)DYVal();
}

// [0x4a1434..0x4a1438]
DYVal hook_or_fn_0x4a1434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x4a1438..0x4a143c]
DYVal hook_or_fn_0x4a1438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x4a143c..0x4a1448]
DYVal hook_or_fn_0x4a143c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_moveWeak, (arg0 + 0x28), (arg1 + 0x28), arg2, arg3);
}

// [0x4a1448..0x4a1450]
DYVal hook_or_fn_0x4a1448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_destroyWeak, (arg0 + 0x28), arg1, arg2, arg3);
}

// [0x4a1450..0x4a15dc]
DYVal hook_or_fn_0x4a1450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg1) goto label_0x4a15c4;
    if (arg2 > 4) goto label_0x4a15c4;
    if (arg0[0x30][0x8][0x28]) goto label_0x4a15c4;
    if (arg1 == arg0[0x20]) goto label_0x4a15c4;
    r1 = DYMsg(arg1, @selector(isHidden));
    if ((r1 & 1)) goto label_0x4a15c4;
    r2 = DYMsg(arg1, @selector(alpha));
    if (d0 <= 0.05) goto label_0x4a15c4;
    r3 = DYMsg(arg1, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = DYMsg(r4, @selector(isEqualToString:), @"AWEElementStackView");
    if ((r5 & 1)) goto label_0x4a15c4;
    r6 = DYMsg(arg1, @selector(bounds));
    r7 = DYMsg(arg1, @selector(convertRect:toView:), arg0[0x28], v30);
    r8 = DYCallSDK(CGRectGetMaxY, r7, arg1, arg0[0x28], v30);
    if (d0 < (arg0[0x40] + -360)) goto label_0x4a1550;
    r9 = DYCallSDK(CGRectGetHeight, r8, arg1, arg0[0x28], v30);
    if (d0 < 24) goto label_0x4a1550;
    r10 = DYCallSDK(CGRectGetHeight, r9, arg1, arg0[0x28], v30);
    if (d0 > 90) goto label_0x4a1550;
    r11 = DYCallSDK(CGRectGetWidth, r10, arg1, arg0[0x28], v30);
    if (d0 < 60) goto label_0x4a1550;
    r12 = hook_or_fn_0x4a1f44(arg1, 0, arg0[0x28], v30);
    if (!r12) goto label_0x4a1550;
    *(arg0[0x30][0x8] + 0x28) = arg1;
    goto label_0x4a15c0;
    r13 = DYMsg(arg1, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x4a15bc;

label_0x4a156c: ;
    if ((*DYVal(v8)) == (*arg0[0x30])) goto label_0x4a157c;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    if (!*(arg0[0x38][0x8] + 0x28)) goto label_0x4a15a8;
    r16 = (*(arg0[0x38][0x8] + 0x28)[0x10])(*(arg0[0x38][0x8] + 0x28), (*DYVal(v8))[0], (arg0[0x30][0x8] + 1));
    if ((0 + 1) < r14) goto label_0x4a1570;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x4a156c;

label_0x4a15bc: ;

label_0x4a15c0: ;
    if (stack_chk_guard != v8) goto label_0x4a15d8;
    return arg1;

label_0x4a15d8: ;

label_0x4a1550: ;
label_0x4a1570: ;
label_0x4a157c: ;
label_0x4a15a8: ;
label_0x4a15c4: ;
    return (DYVal)DYVal();
}

// [0x4a15dc..0x4a1618] // Keys: DYInsXStyleHideVerifiedBadge | Refs: NSUserDefaults
DYVal hook_or_fn_0x4a15dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsXStyleHideVerifiedBadge");
    return r2;
}

// [0x4a1618..0x4a1678] // Refs: NSFileManager
DYVal hook_or_fn_0x4a1618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = hook_or_fn_0x487314(arg0, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(fileExistsAtPath:), r2);
    return r3;
}

// [0x4a1678..0x4a170c] // Refs: UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x4a1678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x492c94(@"verified", arg1, arg2, arg3);
    if (!r1) goto label_0x4a16b0;
    goto label_0x4a16fc;
    r2 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, arg3);
    r3 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"checkmark.seal.fill", r2);
    r4 = DYMsg(r3, @selector(imageWithRenderingMode:), 2);
    return r4;

label_0x4a16b0: ;
label_0x4a16fc: ;
    return (DYVal)DYVal();
}

// [0x4a170c..0x4a1798] // Refs: UIImage
DYVal hook_or_fn_0x4a170c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (arg3) goto label_0x4a178c;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 < 64) goto label_0x4a178c;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r2) goto label_0x4a1788;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x4a1788: ;
label_0x4a178c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIXFeedBottomOverlay

@implementation DIXFeedBottomOverlay

// [0x494bd4..0x49650c]
- (id)initWithFrame:(CGRect)frame {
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
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381;
    DYVal local_0x20, local_0x48, local_0x70, local_0x98, local_0xc0;
    DYVal stack_chk_guard, v29, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXFeedBottomOverlay")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x496434;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_likedPresetIdx = -1;
    r5 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer = r5;
    r6 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(setClipsToBounds:), 0);
    r7 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer);
    r8 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn = r8;
    r9 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn, @selector(setFrame:), CGRectMake(0.0, 2, 40, d3));
    r10 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn, @selector(setClipsToBounds:), 0);
    r11 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleAvatarTap), 64);
    r12 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn);
    r13 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(-3, -3, 46, d3));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingView = r13;
    r14 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingView, @selector(setUserInteractionEnabled:), 0);
    r15 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingView, @selector(setHidden:), 1);
    r16 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingGrad = r16;
    r17 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingView, @selector(bounds));
    r18 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingGrad, @selector(setFrame:), CGRectMake(-3, -3, 46, d3));
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleAvatarTap), 64, v5);
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleAvatarTap), 64, v5);
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleAvatarTap), 64, v5);
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleAvatarTap), 64, v5);
    r26 = DYMsg(r25, @selector(CGColor));
    r27 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc0), 4);
    r28 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingGrad, @selector(setColors:), r27);
    r29 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingGrad, @selector(setStartPoint:), r27);
    r30 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingGrad, @selector(setEndPoint:), r27);
    r31 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r32 = DYMsg(r31, @selector(setLineWidth:), r27);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r34 = DYMsg(r33, @selector(CGColor));
    r35 = DYMsg(r31, @selector(setFillColor:), r34);
    r36 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(r31, @selector(setStrokeColor:), r37);
    r39 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingView, @selector(bounds));
    r40 = DYCallSDK(CGRectInset, r39, @selector(initWithFrame:), r37, 4);
    r41 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), r37);
    r42 = DYMsg(r41, @selector(CGPath));
    r43 = DYMsg(r31, @selector(setPath:), r42);
    r44 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingGrad, @selector(setMask:), r31);
    r45 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingView, @selector(layer));
    r46 = DYMsg(r45, @selector(addSublayer:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingGrad);
    r47 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarRingView);
    r48 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn, @selector(bounds));
    r49 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(2.2, 0.0, 0.706, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV = r49;
    r50 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerRadius:), 20);
    r52 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV, @selector(setClipsToBounds:), 1);
    r53 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV, @selector(setContentMode:), 2);
    r54 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, 4);
    r55 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV, @selector(setBackgroundColor:), r54);
    r56 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r57 = DYMsg(r56, @selector(setBorderWidth:), 0.9);
    r58 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r54, 4);
    r59 = DYMsg(r58, @selector(CGColor));
    r60 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV, @selector(layer));
    r61 = DYMsg(r60, @selector(setBorderColor:), r59);
    r62 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV, @selector(setUserInteractionEnabled:), 0);
    r63 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarIV);
    r64 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 32, 28, 12));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge = r64;
    r65 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setText:), @"LIVE");
    r66 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setTextAlignment:), 1);
    r67 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, 4);
    r68 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setFont:), r67);
    r69 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r70 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setTextColor:), r69);
    r71 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r69, 4, 64, v5);
    r72 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setBackgroundColor:), r71);
    r73 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(layer));
    r74 = DYMsg(r73, @selector(setCornerRadius:), 3.5);
    r75 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(layer));
    r76 = DYMsg(r75, @selector(setBorderWidth:), 1);
    r77 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r78 = DYMsg(r77, @selector(CGColor));
    r79 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(layer));
    r80 = DYMsg(r79, @selector(setBorderColor:), r78);
    r81 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setClipsToBounds:), 1);
    r82 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setUserInteractionEnabled:), 0);
    r83 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge, @selector(setHidden:), 1);
    r84 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarBtn, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_avatarLiveBadge);
    r85 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn = r85;
    r86 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(setContentHorizontalAlignment:), 1);
    r87 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, 4);
    r88 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(titleLabel));
    r89 = DYMsg(r88, @selector(setFont:), r87);
    r90 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r91 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(setTitleColor:forState:), r90, 0);
    r92 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(titleLabel));
    r93 = DYMsg(r92, @selector(setLineBreakMode:), 4);
    r94 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r95 = DYMsg(r94, @selector(CGColor));
    r96 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(titleLabel));
    r97 = DYMsg(r96, @selector(layer));
    r98 = DYMsg(r97, @selector(setShadowColor:), r95);
    r99 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(titleLabel));
    r100 = DYMsg(r99, @selector(layer));
    r101 = DYMsg(r100, @selector(setShadowOpacity:), r95);
    r102 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(titleLabel));
    r103 = DYMsg(r102, @selector(layer));
    r104 = DYMsg(r103, @selector(setShadowRadius:), r95);
    r105 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(titleLabel));
    r106 = DYMsg(r105, @selector(layer));
    r107 = DYMsg(r106, @selector(setShadowOffset:), r95);
    r108 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleAuthorTap), 64);
    r109 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleNicknameLongPress:));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameLongPress = r109;
    r110 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameLongPress, @selector(setMinimumPressDuration:), r1);
    r111 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameLongPress, @selector(setCancelsTouchesInView:), 1);
    r112 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameLongPress, @selector(setDelegate:), r1);
    r113 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(addGestureRecognizer:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameLongPress);
    r114 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn);
    r115 = hook_or_fn_0x4a1678(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_nicknameBtn, @selector(handleNicknameLongPress:));
    r116 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r115);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_verifiedBadgeIV = r116;
    r117 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setContentMode:), 1);
    r118 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleNicknameLongPress:), 64, v5);
    r119 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setTintColor:), r118);
    r120 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setHidden:), 1);
    r121 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(setUserInteractionEnabled:), 0);
    r122 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_verifiedBadgeIV);
    r123 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel = r123;
    r124 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_verifiedBadgeIV, @selector(handleNicknameLongPress:));
    r125 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(setFont:), r124);
    r126 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r124, @selector(handleNicknameLongPress:));
    r127 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(setTextColor:), r126);
    r128 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(setTextAlignment:), 1);
    r129 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, @selector(handleNicknameLongPress:));
    r130 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(setBackgroundColor:), r129);
    r131 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(layer));
    r132 = DYMsg(r131, @selector(setCornerRadius:), 7.5);
    r133 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(layer));
    r134 = DYMsg(r133, @selector(setBorderWidth:), 0.5);
    r135 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r129, @selector(handleNicknameLongPress:));
    r136 = DYMsg(r135, @selector(CGColor));
    r137 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(layer));
    r138 = DYMsg(r137, @selector(setBorderColor:), r136);
    r139 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(setClipsToBounds:), 1);
    r140 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(setHidden:), 1);
    r141 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(setUserInteractionEnabled:), 0);
    r142 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel);
    r143 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel = r143;
    r144 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskPillLabel, @selector(handleNicknameLongPress:));
    r145 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(setFont:), r144);
    r146 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r144, @selector(handleNicknameLongPress:));
    r147 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(setTextColor:), r146);
    r148 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(setLineBreakMode:), 4);
    r149 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(setNumberOfLines:), 1);
    r150 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r151 = DYMsg(r150, @selector(CGColor));
    r152 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(layer));
    r153 = DYMsg(r152, @selector(setShadowColor:), r151);
    r154 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(layer));
    r155 = DYMsg(r154, @selector(setShadowOpacity:), r151);
    r156 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(layer));
    r157 = DYMsg(r156, @selector(setShadowRadius:), r151);
    r158 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(layer));
    r159 = DYMsg(r158, @selector(setShadowOffset:), r151);
    r160 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(setHidden:), 1);
    r161 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(setUserInteractionEnabled:), 0);
    r162 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel);
    r163 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel = r163;
    r164 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_riskNoticeLabel, @selector(handleNicknameLongPress:));
    r165 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(setFont:), r164);
    r166 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r164, @selector(handleNicknameLongPress:));
    r167 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(setTextColor:), r166);
    r168 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(setLineBreakMode:), 4);
    r169 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r170 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(setMinimumScaleFactor:), 1);
    r171 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r172 = DYMsg(r171, @selector(CGColor));
    r173 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(layer));
    r174 = DYMsg(r173, @selector(setShadowColor:), r172);
    r175 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(layer));
    r176 = DYMsg(r175, @selector(setShadowOpacity:), r172);
    r177 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(layer));
    r178 = DYMsg(r177, @selector(setShadowRadius:), r172);
    r179 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(layer));
    r180 = DYMsg(r179, @selector(setShadowOffset:), r172);
    r181 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel);
    r182 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel = r182;
    r183 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_handleLabel, @selector(handleNicknameLongPress:));
    r184 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(setFont:), r183);
    r185 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r183, @selector(handleNicknameLongPress:));
    r186 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(setTextColor:), r185);
    r187 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(setLineBreakMode:), 4);
    r188 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(setAdjustsFontSizeToFitWidth:), 0);
    r189 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(setMinimumScaleFactor:), 0);
    r190 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r191 = DYMsg(r190, @selector(CGColor));
    r192 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(layer));
    r193 = DYMsg(r192, @selector(setShadowColor:), r191);
    r194 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(layer));
    r195 = DYMsg(r194, @selector(setShadowOpacity:), r191);
    r196 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(layer));
    r197 = DYMsg(r196, @selector(setShadowRadius:), r191);
    r198 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel, @selector(layer));
    r199 = DYMsg(r198, @selector(setShadowOffset:), r191);
    r200 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateInlineLabel);
    r201 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followGlass = r201;
    r202 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followGlass, @selector(setClipsToBounds:), 1);
    r203 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followGlass, @selector(layer));
    r204 = DYMsg(r203, @selector(setCornerRadius:), 14);
    r205 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followGlass);
    r206 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followPillBtn = r206;
    r207 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followPillBtn, @selector(setTitle:forState:), @"关注", 0);
    r208 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r209 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followPillBtn, @selector(setTitleColor:forState:), r208, 0);
    r210 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r208, 0);
    r211 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followPillBtn, @selector(titleLabel));
    r212 = DYMsg(r211, @selector(setFont:), r210);
    r213 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followPillBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleFollowTap), 64);
    r214 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followGlass, @selector(contentView));
    r215 = DYMsg(r214, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followPillBtn);
    r216 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12.5, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel = r216;
    r217 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_followPillBtn, @selector(handleFollowTap));
    r218 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(setFont:), r217);
    r219 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r217, @selector(handleFollowTap));
    r220 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(setTextColor:), r219);
    r221 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(setLineBreakMode:), 4);
    r222 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r223 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(setMinimumScaleFactor:), 1);
    r224 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(setUserInteractionEnabled:), 0);
    r225 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(setHidden:), 1);
    r226 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r227 = DYMsg(r226, @selector(CGColor));
    r228 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(layer));
    r229 = DYMsg(r228, @selector(setShadowColor:), r227);
    r230 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(layer));
    r231 = DYMsg(r230, @selector(setShadowOpacity:), r227);
    r232 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(layer));
    r233 = DYMsg(r232, @selector(setShadowRadius:), r227);
    r234 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel, @selector(layer));
    r235 = DYMsg(r234, @selector(setShadowOffset:), r227);
    r236 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_authorContainer, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateFollowLabel);
    r237 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel = r237;
    r238 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(setNumberOfLines:), 2);
    r239 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(setLineBreakMode:), 4);
    r240 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(setUserInteractionEnabled:), 1);
    r241 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r242 = DYMsg(r241, @selector(CGColor));
    r243 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(layer));
    r244 = DYMsg(r243, @selector(setShadowColor:), r242);
    r245 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(layer));
    r246 = DYMsg(r245, @selector(setShadowOpacity:), r242);
    r247 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(layer));
    r248 = DYMsg(r247, @selector(setShadowRadius:), r242);
    r249 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(layer));
    r250 = DYMsg(r249, @selector(setShadowOffset:), r242);
    r251 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleCaptionTap:));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionTap = r251;
    r252 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionTap, @selector(setDelegate:), r1);
    r253 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(addGestureRecognizer:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionTap);
    r254 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleCaptionLongPress:));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLongPress = r254;
    r255 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLongPress, @selector(setMinimumPressDuration:), r1);
    r256 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLongPress, @selector(setCancelsTouchesInView:), 1);
    r257 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLongPress, @selector(setDelegate:), r1);
    r258 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(addGestureRecognizer:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLongPress);
    r259 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionTap, @selector(requireGestureRecognizerToFail:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLongPress);
    r260 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel);
    r261 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel = r261;
    r262 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_captionLabel, @selector(handleCaptionLongPress:));
    r263 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(setFont:), r262);
    r264 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r262, @selector(handleCaptionLongPress:));
    r265 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(setTextColor:), r264);
    r266 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(setLineBreakMode:), 4);
    r267 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(setAdjustsFontSizeToFitWidth:), 0);
    r268 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(setMinimumScaleFactor:), 0);
    r269 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(setUserInteractionEnabled:), 0);
    r270 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(setHidden:), 1);
    r271 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r272 = DYMsg(r271, @selector(CGColor));
    r273 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(layer));
    r274 = DYMsg(r273, @selector(setShadowColor:), r272);
    r275 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(layer));
    r276 = DYMsg(r275, @selector(setShadowOpacity:), r272);
    r277 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(layer));
    r278 = DYMsg(r277, @selector(setShadowRadius:), r272);
    r279 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel, @selector(layer));
    r280 = DYMsg(r279, @selector(setShadowOffset:), r272);
    r281 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_dateBottomLabel);
    r282 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar = r282;
    r283 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar, @selector(setClipsToBounds:), 0);
    r284 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar);
    *(v29 - 0xd8) = /* weak */ r1;
    r285 = DYMsg(DYMsg(objc_getClass("DIXActionPillButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_commentPill = r285;
    r286 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_commentPill, @selector(setOnTap:), &local_0xc0);
    r287 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_commentPill);
    r288 = DYMsg(DYMsg(objc_getClass("DIXActionPillButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_repostPill = r288;
    r289 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_repostPill, @selector(setOnTap:), &local_0x98);
    r290 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_repostPill);
    r291 = DYMsg(DYMsg(objc_getClass("DIXActionPillButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_likePill = r291;
    r292 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_likePill, @selector(setOnTap:), &local_0x70);
    r293 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_likePill);
    r294 = DYMsg(DYMsg(objc_getClass("DIXActionPillButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_favPill = r294;
    r295 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_favPill, @selector(setOnTap:), &local_0x48);
    r296 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_favPill);
    r297 = DYMsg(DYMsg(objc_getClass("DIXActionPillButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 1, 0.941, 1));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_sharePill = r297;
    r298 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_sharePill, @selector(setOnTap:), &local_0x20);
    r299 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_actionBar, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_sharePill);
    r300 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscGlass = r300;
    r301 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscGlass, @selector(setFrame:), CGRectMake(0.0, 0.0, 38, 1));
    r302 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscGlass);
    r303 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscBtn = r303;
    r304 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscGlass, @selector(bounds));
    r305 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscBtn, @selector(setFrame:), CGRectMake(0.0, 0.0, 38, 1));
    r306 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r307 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscBtn, @selector(setBackgroundColor:), r306);
    r308 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleMusicDiscTap), 64);
    r309 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscGlass, @selector(contentView));
    r310 = DYMsg(r309, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscBtn);
    r311 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(6, 6, 26, 26));
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV = r311;
    r312 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r313 = DYMsg(r312, @selector(setCornerRadius:), 13);
    r314 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV, @selector(setClipsToBounds:), 1);
    r315 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV, @selector(setContentMode:), 2);
    r316 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, @selector(handleMusicDiscTap));
    r317 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV, @selector(setBackgroundColor:), r316);
    r318 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r319 = DYMsg(r318, @selector(setBorderWidth:), 1);
    r320 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r316, @selector(handleMusicDiscTap));
    r321 = DYMsg(r320, @selector(CGColor));
    r322 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r323 = DYMsg(r322, @selector(setBorderColor:), r321);
    r324 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV, @selector(setUserInteractionEnabled:), 0);
    r325 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicDiscBtn, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_musicCoverIV);
    r326 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuGlass = r326;
    r327 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuGlass, @selector(setFrame:), CGRectMake(0.0, 0.0, 32, 26));
    r328 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuGlass, @selector(setHidden:), 1);
    r329 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuGlass, @selector(setUserInteractionEnabled:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_lastDanmakuGlassMode = -1;
    r330 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuGlass);
    r331 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn = r331;
    r332 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(setFrame:), CGRectMake(0.0, 0.0, 32, 26));
    r333 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @selector(handleMusicDiscTap));
    r334 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(setBackgroundColor:), r333);
    r335 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(layer));
    r336 = DYMsg(r335, @selector(setCornerRadius:), 16);
    r337 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(layer));
    r338 = DYMsg(r337, @selector(setBorderWidth:), 16);
    r339 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r333, @selector(handleMusicDiscTap));
    r340 = DYMsg(r339, @selector(CGColor));
    r341 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(layer));
    r342 = DYMsg(r341, @selector(setBorderColor:), r340);
    r343 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(setClipsToBounds:), 1);
    r344 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(setImageEdgeInsets:), 1);
    r345 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(imageView));
    r346 = DYMsg(r345, @selector(setContentMode:), 1);
    r347 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r348 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(setTintColor:), r347);
    r349 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(setHidden:), 1);
    r350 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleDanmakuTap), 64);
    r351 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_danmakuBtn);
    r352 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn = r352;
    r353 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, @selector(handleDanmakuTap));
    r354 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setBackgroundColor:), r353);
    r355 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(layer));
    r356 = DYMsg(r355, @selector(setCornerRadius:), 12);
    r357 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(layer));
    r358 = DYMsg(r357, @selector(setBorderWidth:), 12);
    r359 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r353, @selector(handleDanmakuTap));
    r360 = DYMsg(r359, @selector(CGColor));
    r361 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(layer));
    r362 = DYMsg(r361, @selector(setBorderColor:), r360);
    r363 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setClipsToBounds:), 1);
    r364 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleDanmakuTap));
    r365 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(titleLabel));
    r366 = DYMsg(r365, @selector(setFont:), r364);
    r367 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(titleLabel));
    r368 = DYMsg(r367, @selector(setLineBreakMode:), 4);
    r369 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 4, @selector(handleDanmakuTap));
    r370 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setTitleColor:forState:), r369, 0);
    r371 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, 0);
    r372 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"mappin.and.ellipse", r371);
    r373 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setImage:forState:), r372, 0);
    r374 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r372, 0, 64, v5);
    r375 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setTintColor:), r374);
    r376 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setContentEdgeInsets:), r374);
    r377 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setTitleEdgeInsets:), r374);
    r378 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(setHidden:), 1);
    r379 = DYMsg(((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handlePoiAnchorTap), 64);
    r380 = DYMsg(r1, @selector(addSubview:), ((DIXFeedBottomOverlay *)(id)DYVal(r1))->_poiAnchorBtn);
    if (stack_chk_guard != &local_0xc0) goto label_0x496464;
    return r1;

label_0x496464: ;
    goto label_0x4964e0;
    goto label_0x4964e4;
    goto label_0x4964e8;
    goto label_0x4964f0;
    goto label_0x4964f8;
    goto label_0x4964f8;
    goto label_0x4964e0;
    goto label_0x4964e4;
    goto label_0x4964e8;
    goto label_0x4964f0;
    goto label_0x4964d8;

label_0x4964d8: ;

label_0x4964e8: ;

label_0x4964f0: ;

label_0x4964f8: ;
    goto label_0x496508;
    r381 = __Unwind_Resume((v29 - 0xd8));

label_0x496434: ;
label_0x4964e0: ;
label_0x4964e4: ;
label_0x496508: ;
    return (id)DYVal();
}

// [0x49650c..0x496618]
- (void)ensureMusicDiscSpinning {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(musicCoverIV));
    if (!r1) goto label_0x496598;
    r2 = DYMsg(self, @selector(musicDiscGlass));
    r3 = DYMsg(r2, @selector(isHidden));
    if ((r3 & 1)) goto label_0x496598;
    r4 = DYMsg(self, @selector(musicCoverIV));
    r5 = DYMsg(r4, @selector(layer));
    r6 = DYMsg(r5, @selector(animationForKey:), @"dix_music_spin");
    if (!r6) goto label_0x4965a0;

label_0x496598: ;
    return;
    r7 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r8 = DYMsg(r7, @selector(setFromValue:), 0x8025c0);
    r9 = DYMsg(r7, @selector(setToValue:), @(6.283185307179586));
    r10 = DYMsg(r7, @selector(setDuration:), @(6.283185307179586));
    r11 = DYMsg(r7, @selector(setRepeatCount:), @(6.283185307179586));
    r12 = DYMsg(r7, @selector(setRemovedOnCompletion:), 0);
    r13 = DYMsg(self, @selector(musicCoverIV));
    r14 = DYMsg(r13, @selector(layer));
    r15 = DYMsg(r14, @selector(addAnimation:forKey:), r7, @"dix_music_spin");
    return;

label_0x4965a0: ;
    return;
}

// [0x496618..0x49739c]
- (void)handleCaptionTap:(id)handleCaptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151;
    DYVal local_0x118, local_0x198, local_0x48, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v1, v2, v30, v8, w1;
    double d10 = 0.0, d12 = 0.0, d15 = 0.0;
    r1 = DYMsg(self, @selector(rawCaptionText));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x4971a8;
    if (!handleCaptionTap) goto label_0x496c48;
    r3 = DYMsg(self, @selector(captionLinks));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x4969c0;
    r5 = DYMsg(self, @selector(captionVisibleLen));
    if (!r5) goto label_0x496c48;
    r6 = DYMsg(self, @selector(captionLabel));
    r7 = DYMsg(handleCaptionTap, @selector(locationInView:), r6);
    r8 = DYMsg(self, @selector(captionLabel));
    r9 = DYMsg(self, @selector(captionLinks));
    r10 = DYMsg(self, @selector(captionVisibleLen));
    r11 = DYMsg(r8, @selector(attributedText));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x4969c8;
    r13 = DYMsg(r9, @selector(count));
    if (!r13) goto label_0x4969c8;
    if (!r10) goto label_0x4969cc;
    r14 = DYMsg(r8, @selector(attributedText));
    r15 = DYMsg(r14, @selector(mutableCopy));
    r16 = DYMsg(r15, @selector(length));
    r17 = DYMsg(r15, @selector(enumerateAttribute:inRange:options:usingBlock:), DYVal(NSParagraphStyleAttributeName), 0, r16, 0);
    r18 = DYMsg(DYMsg(objc_getClass("NSTextStorage"), @selector(alloc)), @selector(initWithAttributedString:), r15);
    r19 = DYMsg(objc_getClass("NSLayoutManager"), @selector(new));
    r20 = DYMsg(r8, @selector(bounds));
    r21 = DYCallSDK(CGRectGetWidth, r20, v30, r15, 0);
    r22 = DYMsg(DYMsg(objc_getClass("NSTextContainer"), @selector(alloc)), @selector(initWithSize:), r15);
    r23 = DYMsg(r22, @selector(setLineFragmentPadding:), r15);
    r24 = DYMsg(r8, @selector(numberOfLines));
    r25 = DYMsg(r22, @selector(setMaximumNumberOfLines:), r24);
    r26 = DYMsg(r19, @selector(addTextContainer:), r22);
    r27 = DYMsg(r18, @selector(addLayoutManager:), r19);
    r28 = DYMsg(r19, @selector(ensureLayoutForTextContainer:), r22);
    r29 = DYMsg(r19, @selector(usedRectForTextContainer:), r22);
    r30 = DYMsg(r8, @selector(bounds));
    r31 = DYCallSDK(CGRectGetHeight, r30, v30, r22, 0);
    r32 = DYCallSDK(CGRectGetHeight, r31, v30, r22, 0);
    r33 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x198, 16);
    if (!r33) goto label_0x4969d4;

label_0x49686c: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x49687c;
    r34 = DYCallSDK(objc_enumerationMutation, r9);

label_0x49687c: ;
    r35 = DYMsg(v8[0], @selector(range));
    if (r35 >= r10) goto label_0x4969a4;
    r36 = DYMsg(v8[0], @selector(range));
    r37 = DYMsg(r15, @selector(length));
    if ((r36 + v1) > r37) goto label_0x4969a4;
    r38 = DYMsg(v8[0], @selector(range));
    r39 = DYMsg(v8[0], @selector(range));
    r40 = DYMsg(v8[0], @selector(range));
    r41 = DYMsg(r19, @selector(glyphRangeForCharacterRange:actualCharacterRange:), r38, ((((r39 + v1) < r10) ? (r39 + v1) : r10) - r40));
    r42 = DYMsg(r19, @selector(enumerateEnclosingRectsForGlyphRange:withinSelectedGlyphRange:inTextContainer:usingBlock:), r41, v1, 9223372036854775807, 0);
    if (!g_data_0x74f778) goto label_0x496980;
    if (2.22507e-308 <= d12) goto label_0x496980;
    goto label_0x496988;

label_0x496980: ;

label_0x496988: ;
    r43 = __Block_object_dispose(&local_0x48, 8);
    r44 = __Block_object_dispose(&local_0x90, 8);
    if ((0 + 1) < r33) goto label_0x496870;
    r45 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x198, 16);
    if (r45) goto label_0x49686c;
    goto label_0x4969d8;
    goto label_0x496c48;

label_0x4969cc: ;
    goto label_0x4969f4;

label_0x4969d4: ;
    if (!0) goto label_0x496c48;
    r46 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r47 = DYMsg(r46, @selector(impactOccurred));
    r48 = DYMsg(self, @selector(interactionVC));
    if (!r48) goto label_0x496cac;
    r49 = DYMsg(0, @selector(text));
    r50 = DYMsg(r49, @selector(length));
    if (((r50 == 0) & 1)) goto label_0x496cac;
    r51 = DYMsg(r48, @selector(viewIfLoaded));
    r52 = hook_or_fn_0x4a39d8(r51, 0, 0);
    if (!r52) goto label_0x496cac;
    r53 = hook_or_fn_0x494254(r52, @"attributedText", 0);
    r54 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54, 0);
    if (!(r55 & 1)) goto label_0x496ca4;
    r56 = DYMsg(r53, @selector(length));
    if (!r56) goto label_0x496ca4;
    r57 = DYMsg(0, @selector(isMention));
    r58 = DYMsg(0, @selector(text));
    r59 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r60 = DYMsg(r58, @selector(stringByTrimmingCharactersInSet:), r59);
    r61 = DYMsg(((r57 != 0) ? DYVal(@"@" ) : DYVal(@"#")), @selector(stringByAppendingString:), r60);
    r62 = DYMsg(r53, @selector(length));
    r63 = DYMsg(r53, @selector(enumerateAttribute:inRange:options:usingBlock:), @"YYTextHighlight", 0, r62, 0);
    if (!g_data_0x4a3b28) goto label_0x4972f0;
    if (d15[0x30] != 9223372036854775807) goto label_0x497260;
    goto label_0x4972f0;

label_0x496c48: ;
    r64 = DYMsg(r48, @selector(captionExpanded));
    r65 = DYMsg(r48, @selector(setCaptionExpanded:), v2);
    r66 = DYMsg(r48, @selector(interactionVC));
    if (((r66 == 0) & 1)) goto label_0x4971a8;
    r67 = DYMsg(r48, @selector(interactionVC));
    r68 = DYMsg(r48, @selector(syncWithInteractionVC:force:), r67, 1);
    goto label_0x4971a0;
    r69 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r70 = DYMsg(r67, @selector(isMention));
    if (!r70) goto label_0x496e04;
    r71 = DYMsg(r67, @selector(uid));
    r72 = DYMsg(r71, @selector(length));
    if (!r72) goto label_0x496cf8;
    goto label_0x496d20;

label_0x496cf8: ;
    r73 = DYMsg(r67, @selector(secUID));
    r74 = DYMsg(r73, @selector(length));
    if (((r74 == 0) & 1)) goto label_0x496e04;

label_0x496d20: ;
    r75 = DYMsg(r67, @selector(uid));
    r76 = DYMsg(r75, @selector(length));
    if (!r76) goto label_0x496e74;
    r77 = DYMsg(r67, @selector(secUID));
    r78 = DYMsg(r77, @selector(length));
    if (((r78 == 0) & 1)) goto label_0x496e78;
    r79 = DYMsg(r67, @selector(uid));
    r80 = DYMsg(r67, @selector(secUID));
    r81 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@?sec_uid=%@");
    r82 = DYMsg(r69, @selector(addObject:), r81);
    r83 = DYMsg(r67, @selector(uid));
    r84 = DYMsg(r67, @selector(secUID));
    r85 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile/%@?sec_uid=%@");
    r86 = DYMsg(r69, @selector(addObject:), r85);
    goto label_0x496fa0;

label_0x496e04: ;
    r87 = DYMsg(r67, @selector(text));
    r88 = DYMsg(r87, @selector(length));
    if (((r88 == 0) & 1)) goto label_0x496fa8;
    r89 = DYMsg((r78 == 0)[0xc58], @selector(characterSetWithCharactersInString:), @"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.~");
    r90 = DYMsg(r67, @selector(text));
    r91 = DYMsg(r90, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r89);
    if (!r91) goto label_0x496f18;
    goto label_0x496f2c;

label_0x496e78: ;
    r92 = DYMsg(r67, @selector(uid));
    r93 = DYMsg(r92, @selector(length));
    if (((r93 == 0) & 1)) goto label_0x4971c0;
    r94 = DYMsg(r67, @selector(uid));
    r95 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@");
    r96 = DYMsg(r69, @selector(addObject:), r95);
    r97 = DYMsg(r67, @selector(uid));
    r98 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://user/profile/%@");
    r99 = DYMsg(r69, @selector(addObject:), r98);
    goto label_0x496fa0;

label_0x496f18: ;
    r100 = DYMsg(r67, @selector(text));
    r101 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag");
    r102 = DYMsg(r69, @selector(addObject:), r101);
    r103 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag");
    r104 = DYMsg(r69, @selector(addObject:), r103);
    r105 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://search?keyword=%@");
    r106 = DYMsg(r69, @selector(addObject:), r105);
    r107 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x118, 16);
    if (!r107) goto label_0x497108;

label_0x496fc4: ;
    if (DYVal(d10) == DYVal(d10)) goto label_0x496fd4;
    r108 = DYCallSDK(objc_enumerationMutation, r69);

label_0x496fd4: ;
    r109 = DYMsg(v8[0], @selector(length));
    if (!r109) goto label_0x4970ec;
    if (DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x497008;
    if (!DYCallSDK(NSClassFromString, @"AWEOpenURLMessage")) goto label_0x4970ec;

label_0x497008: ;
    r110 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x198, 16);
    if (!r110) goto label_0x4970ec;

label_0x49702c: ;
    if ((*1.0227e-312) == (*1.0227e-312)) goto label_0x497044;
    r111 = DYCallSDK(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);
    r112 = DYCallSDK(NSSelectorFromString, (*1.0227e-312)[0]);
    r113 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), r112);
    if (!(r113 & 1)) goto label_0x4970a4;
    r114 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), @selector(methodSignatureForSelector:), r112);
    if (!r114) goto label_0x4970b0;
    r115 = DYMsg(r114, @selector(methodReturnType));
    if (!r115) goto label_0x4970b0;
    if ((*DYVal(r115)) == 0x63) goto label_0x49708c;
    if ((*DYVal(r115)) != 0x42) goto label_0x4970b0;
    r116 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), r112, v8[0]);
    if ((r116 & 1)) goto label_0x497184;
    if ((0 + 1) < r110) goto label_0x497030;
    goto label_0x4970d4;
    r117 = DYMsg(DYCallSDK(NSClassFromString, @"AWEOpenURLMessage"), r116, v8[0]);
    goto label_0x497180;
    goto label_0x4970c0;
    if (r116 != 1) goto label_0x497398;
    r118 = DYCallSDK(objc_begin_catch, r117, r116, v8[0]);
    r119 = DYCallSDK(objc_end_catch, r118, r116, v8[0]);
    goto label_0x4970a4;
    r120 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x198, 16);
    if (r120) goto label_0x49702c;
    if ((0 + 1) < r107) goto label_0x496fc8;
    r121 = DYMsg(r69, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x118, 16);
    if (r121) goto label_0x496fc4;
    r122 = DYMsg(r69, @selector(firstObject));
    if (!r122) goto label_0x497190;
    r123 = DYMsg(r69, @selector(firstObject));
    r124 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r123);
    if (!r124) goto label_0x497190;
    r125 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r126 = DYMsg(r125, @selector(openURL:options:completionHandler:), r124, NSDictionary0__struct, 0);
    goto label_0x49718c;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x497344;
    return;

label_0x4971c0: ;
    r127 = DYMsg(r67, @selector(secUID));
    r128 = DYMsg(r127, @selector(length));
    if (((r128 == 0) & 1)) goto label_0x496fa8;
    r129 = DYMsg(r67, @selector(secUID));
    r130 = DYMsg((0 + 1)[0xb88], @selector(stringWithFormat:), @"snssdk1128://user/profile?sec_uid=%@");
    r131 = DYMsg(r69, @selector(addObject:), r130);
    r132 = DYMsg(r67, @selector(secUID));
    r133 = DYMsg((0 + 1)[0xb88], @selector(stringWithFormat:), @"aweme://user/profile?sec_uid=%@");
    r134 = DYMsg(r69, @selector(addObject:), r133);
    goto label_0x496fa0;
    r135 = DYCallSDK(NSSelectorFromString, @"tapAction", r133);
    r136 = DYCallSDK(objc_opt_respondsToSelector, (0 + 1)[0xb88], r135, r133);
    if (!(r136 & 1)) goto label_0x497298;
    r137 = DYCallSDK(NSSelectorFromString, @"tapAction", r135, r133);
    r138 = DYMsg(v8[0x28], r137, r133);
    if (r138) goto label_0x4972c8;
    r139 = DYCallSDK(NSSelectorFromString, @"highlightTapAction", r137, r133);
    r140 = DYCallSDK(objc_opt_respondsToSelector, (0 + 1), r139, r133);
    if (!(r140 & 1)) goto label_0x4972e4;
    r141 = DYCallSDK(NSSelectorFromString, @"highlightTapAction", r139, r133);
    r142 = DYMsg((0 + 1), r141, r133);
    if (!r142) goto label_0x4972e8;

label_0x4972c8: ;
    r143 = (r142[0x10])(r142, (0 + 1), r132);
    goto label_0x4972ec;

label_0x4972e4: ;

label_0x4972e8: ;

label_0x4972f0: ;
    r144 = __Block_object_dispose(&local_0x118, 8);
    r145 = __Block_object_dispose(&local_0xd0, 8);
    if (!(0 & 1)) goto label_0x496cb4;
    goto label_0x497194;

label_0x497344: ;
    if (w1 == 1) goto label_0x497360;
    goto label_0x497370;
    if (w1 != 1) goto label_0x497370;
    r146 = DYCallSDK(objc_begin_catch, v0);
    r147 = DYCallSDK(objc_end_catch, r146);
    goto label_0x4972e8;
    r148 = __Block_object_dispose(&local_0x118, 8);
    goto label_0x49738c;
    r149 = __Block_object_dispose(&local_0x48, 8);
    r150 = __Block_object_dispose(&local_0x90, 8);
    goto label_0x497398;
    r151 = __Unwind_Resume(r150, 8);

label_0x496870: ;
label_0x4969a4: ;
label_0x4969c0: ;
label_0x4969c8: ;
label_0x4969d8: ;
label_0x4969f4: ;
label_0x496ca4: ;
label_0x496cac: ;
label_0x496cb4: ;
label_0x496e74: ;
label_0x496f2c: ;
label_0x496fa0: ;
label_0x496fa8: ;
label_0x496fc8: ;
label_0x497030: ;
label_0x497044: ;
label_0x49708c: ;
label_0x4970a4: ;
label_0x4970b0: ;
label_0x4970c0: ;
label_0x4970d4: ;
label_0x4970ec: ;
label_0x497108: ;
label_0x497180: ;
label_0x497184: ;
label_0x49718c: ;
label_0x497190: ;
label_0x497194: ;
label_0x4971a0: ;
label_0x4971a8: ;
label_0x497260: ;
label_0x497298: ;
label_0x4972ec: ;
label_0x497360: ;
label_0x497370: ;
label_0x49738c: ;
label_0x497398: ;
    return;
}

// [0x49739c..0x497468] // Keys: DYInsLongPressCopyDescription, DYInsLongPressCopyNickname
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(captionLongPress));
    if (gestureRecognizer == r1) goto label_0x4973f0;
    r2 = DYMsg(self, @selector(nicknameLongPress));
    if (gestureRecognizer == r2) goto label_0x497410;
    goto label_0x497458;
    r3 = DKPrefBool(@"DYInsLongPressCopyDescription", gestureRecognizer, shouldReceiveTouch);
    if (!r3) goto label_0x497448;
    r4 = DYMsg(self, @selector(rawCaptionText));
    goto label_0x49743c;

label_0x497410: ;
    r5 = DYMsg(r4, @selector(nicknameBtn));
    r6 = DYMsg(r5, @selector(titleForState:), 0);
    r7 = DKPrefBool(@"DYInsLongPressCopyNickname", 0);
    if (!r7) goto label_0x497450;
    r8 = DYMsg(r6, @selector(length));
    goto label_0x497454;

label_0x497448: ;
    goto label_0x497458;

label_0x497450: ;
    return 0;

label_0x4973f0: ;
label_0x49743c: ;
label_0x497454: ;
label_0x497458: ;
    return (BOOL)DYVal();
}

// [0x497468..0x4975d4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(id)shouldBeRequiredToFailByGestureRecognizer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!shouldBeRequiredToFailByGestureRecognizer) goto label_0x497588;
    r1 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    if (!r1) goto label_0x497588;
    r2 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    r3 = DYMsg(gestureRecognizer, @selector(view));
    if (r2 == r3) goto label_0x497588;
    r4 = DYMsg(self, @selector(captionTap));
    if (gestureRecognizer == r4) goto label_0x497528;
    r5 = DYMsg(self, @selector(captionLongPress));
    if (gestureRecognizer == r5) goto label_0x497544;
    r6 = DYMsg(self, @selector(nicknameLongPress));
    if (gestureRecognizer == r6) goto label_0x497548;
    goto label_0x497588;
    r7 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r7, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r8 & 1)) goto label_0x497588;
    r9 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(numberOfTapsRequired));
    if (r9 != 1) goto label_0x497588;
    goto label_0x4975a0;

label_0x497548: ;
    r10 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r10);
    if ((r11 & 1)) goto label_0x4975a0;
    r12 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(class));
    r13 = DYCallSDK(NSStringFromClass, r12, r10);
    r14 = DYMsg(r13, @selector(rangeOfString:options:), @"LongPress", 1);
    if (r14 != 9223372036854775807) goto label_0x4975a0;

label_0x497588: ;
    return 0;

label_0x4975a0: ;
    r15 = DYMsg(gestureRecognizer, @selector(view));
    r16 = DYMsg(shouldBeRequiredToFailByGestureRecognizer, @selector(view));
    r17 = DYMsg(r15, @selector(isDescendantOfView:), r16);
    goto label_0x49758c;

label_0x497528: ;
label_0x497544: ;
label_0x49758c: ;
    return (BOOL)DYVal();
}

// [0x4975d4..0x49762c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(captionLongPress));
    if (gestureRecognizer == r1) goto label_0x49761c;
    r2 = DYMsg(self, @selector(nicknameLongPress));
    return 0;

label_0x49761c: ;
    return (BOOL)DYVal();
}

// [0x49762c..0x49775c] // Keys: DYInsLongPressCopyDescription
- (void)handleCaptionLongPress:(id)handleCaptionLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v3;
    r1 = DYMsg(handleCaptionLongPress, @selector(state));
    if (r1 != 1) goto label_0x497754;
    r2 = DKPrefBool(@"DYInsLongPressCopyDescription", handleCaptionLongPress);
    if (!r2) goto label_0x497754;
    r3 = DYMsg(self, @selector(rawCaptionText));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x497754;
    r5 = DYMsg(self, @selector(rawCaptionText));
    r6 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r7 = DYMsg(r6, @selector(setString:), r5);
    r8 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r9 = DYMsg(r8, @selector(impactOccurred));
    r10 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r11 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r12 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"doc.on.doc", r11);
    r13 = DYMsg(r10, @selector(setIcon:), r12);
    r14 = DYMsg(r10, @selector(setTitle:), @"已复制视频文案");
    r15 = DYMsg(r10, @selector(setSubtitle:), 0);
    r16 = DYMsg(r10, @selector(setTone:), 2);
    r17 = hook_or_fn_0x031004(self, 2, r11);
    r18 = hook_or_fn_0x02e578(@"info_long_press_copy", r17, 2, r11);
    r19 = hook_or_fn_0x02e570(r10, r17, @"info_long_press_copy", r11);
    return;

label_0x497754: ;
    return;
}

// [0x49775c..0x4978c4] // Keys: DYInsLongPressCopyNickname
- (void)handleNicknameLongPress:(id)handleNicknameLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3;
    r1 = DYMsg(handleNicknameLongPress, @selector(state));
    if (r1 != 1) goto label_0x4978bc;
    r2 = DKPrefBool(@"DYInsLongPressCopyNickname", handleNicknameLongPress);
    if (!r2) goto label_0x4978bc;
    r3 = DYMsg(self, @selector(nicknameBtn));
    r4 = DYMsg(r3, @selector(titleForState:), 0);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x4978b0;
    r6 = DYMsg(@"@", @selector(stringByAppendingString:), r4);
    r7 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r8 = DYMsg(r7, @selector(setString:), r6);
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r10 = DYMsg(r9, @selector(impactOccurred));
    r11 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r12 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r13 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"doc.on.doc", r12);
    r14 = DYMsg(r11, @selector(setIcon:), r13);
    r15 = DYMsg(r11, @selector(setTitle:), @"已复制用户名");
    r16 = DYMsg(r11, @selector(setSubtitle:), r6);
    r17 = DYMsg(r11, @selector(setTone:), 2);
    r18 = hook_or_fn_0x031004(self, 2, r12);
    r19 = hook_or_fn_0x02e578(@"info_long_press_copy", r18, 2, r12);
    r20 = hook_or_fn_0x02e570(r11, r18, @"info_long_press_copy", r12);

label_0x4978b0: ;
    return;

label_0x4978bc: ;
    return;
}

// [0x4978c4..0x497c2c]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x0, local_0x58, local_0x78;
    DYVal stack_chk_guard, v0, v8;
    double d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIXFeedBottomOverlay")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x497c08;
    r3 = DYMsg(self, @selector(followGlass));
    r4 = DYMsg(r3, @selector(effect));
    if (!r4) goto label_0x497970;
    r5 = DYMsg(self, @selector(followGlassReady));
    if (!r5) goto label_0x497970;
    r6 = DYMsg(self, @selector(musicDiscGlass));
    r7 = DYMsg(r6, @selector(isHidden));
    if (!(r7 & 1)) goto label_0x4979e0;
    goto label_0x497af0;
    r8 = DYMsg(self, @selector(setFollowGlassReady:), 0);
    r9 = DYMsg(self, @selector(setLastMusicGlassMode:), 0);
    r10 = DYMsg(self, @selector(setLastLayoutSig:), 0);
    r11 = DYMsg(self, @selector(interactionVC));
    if (!r11) goto label_0x4979c4;
    r12 = DYMsg(self, @selector(interactionVC));
    r13 = DYMsg(self, @selector(syncWithInteractionVC:force:), r12, 1);
    goto label_0x497af4;

label_0x4979c4: ;
    r14 = DYMsg(v0, @selector(followGlass));
    r15 = DYMsg(r14, @selector(isHidden));
    if (!r15) goto label_0x497a1c;
    goto label_0x497a68;

label_0x4979e0: ;
    r16 = DYMsg(self, @selector(musicDiscGlass));
    r17 = DYMsg(r16, @selector(effect));
    if (!r17) goto label_0x497978;
    goto label_0x497af8;

label_0x497a1c: ;
    r18 = DYMsg(self, @selector(followGlass));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYCallSDK(CGRectGetWidth, r19);
    if (d8 <= 10) goto label_0x497a68;
    r21 = DYMsg(self, @selector(followGlass));
    r22 = hook_or_fn_0x492394(r21, 1, 1);
    r23 = DYMsg(self, @selector(setFollowGlassReady:), 1);

label_0x497a68: ;
    r24 = DYMsg(self, @selector(musicDiscGlass));
    r25 = DYMsg(r24, @selector(isHidden));
    if ((r25 & 1)) goto label_0x497af4;
    r26 = DYMsg(self, @selector(musicDiscGlass));
    r27 = DYMsg(r26, @selector(bounds));
    r28 = DYCallSDK(CGRectGetWidth, r27);
    if (d8 <= 10) goto label_0x497af8;
    r29 = DYMsg(self, @selector(musicDiscGlass));
    r30 = hook_or_fn_0x45bd14(r29);
    r31 = DYMsg(self, @selector(musicDiscGlass));
    r32 = DYMsg(r31, @selector(bounds));
    r33 = DYCallSDK(CGRectGetHeight, r32);
    r34 = hook_or_fn_0x492394(r29, (r30 != 2), 1);

label_0x497af0: ;
    r35 = DYMsg(self, @selector(commentPill));
    r36 = DYMsg(self, @selector(likePill));
    r37 = DYMsg(self, @selector(favPill));
    r38 = DYMsg(self, @selector(sharePill));
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 4);
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r40) goto label_0x497c04;

label_0x497b84: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x497b94;
    r41 = DYCallSDK(objc_enumerationMutation, r39);
    if (!(*DYVal(v8))[0]) goto label_0x497bec;
    r42 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r42 & 1)) goto label_0x497bec;
    r43 = DYMsg((*DYVal(v8))[0], @selector(glassStyleMode));
    if (r43 < 1) goto label_0x497bec;
    r44 = DYMsg((*DYVal(v8))[0], @selector(glassBg));
    r45 = DYMsg(r44, @selector(effect));
    if (r45) goto label_0x497bec;
    r46 = DYMsg((*DYVal(v8))[0], @selector(setGlassInitialized:), 0);
    r47 = DYMsg((*DYVal(v8))[0], @selector(setNeedsLayout));
    if ((0 + 1) < r40) goto label_0x497b88;
    r48 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r48) goto label_0x497b84;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x497c28;
    return;

label_0x497c28: ;

label_0x497970: ;
label_0x497978: ;
label_0x497af4: ;
label_0x497af8: ;
label_0x497b88: ;
label_0x497b94: ;
label_0x497bec: ;
label_0x497c04: ;
label_0x497c08: ;
    return;
}

// [0x497c2c..0x4981cc]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v29, v3, v8;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x4981ac;
    r2 = DYMsg(self, @selector(alpha));
    if (hitTest > 0.01) goto label_0x4981ac;
    r3 = DYMsg(self, @selector(danmakuBtn));
    if (!r3) goto label_0x497d20;
    r4 = DYMsg(self, @selector(danmakuBtn));
    r5 = DYMsg(r4, @selector(isHidden));
    if (!(r5 & 1)) goto label_0x497ca4;
    goto label_0x497d20;

label_0x497ca4: ;
    r6 = DYMsg(self, @selector(danmakuBtn));
    r7 = DYMsg(r6, @selector(alpha));
    if (d10 <= d12) goto label_0x497d20;
    r8 = DYMsg(self, @selector(danmakuBtn));
    r9 = DYMsg(r8, @selector(convertPoint:fromView:), self, v3);
    r10 = DYMsg(self, @selector(danmakuBtn));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectInset, r11, self);
    r13 = DYCallSDK(CGRectContainsPoint, r12, self);
    if (!r13) goto label_0x497d20;
    r14 = DYMsg(self, @selector(danmakuBtn));
    goto label_0x4980c4;

label_0x497d20: ;
    r15 = DYMsg(self, @selector(poiAnchorBtn));
    if (!r15) goto label_0x497dd4;
    r16 = DYMsg(self, @selector(poiAnchorBtn));
    r17 = DYMsg(r16, @selector(isHidden));
    if (!(r17 & 1)) goto label_0x497d58;
    goto label_0x497dd4;

label_0x497d58: ;
    r18 = DYMsg(self, @selector(poiAnchorBtn));
    r19 = DYMsg(r18, @selector(alpha));
    if (d10 <= d12) goto label_0x497dd4;
    r20 = DYMsg(self, @selector(poiAnchorBtn));
    r21 = DYMsg(r20, @selector(convertPoint:fromView:), self, v3);
    r22 = DYMsg(self, @selector(poiAnchorBtn));
    r23 = DYMsg(r22, @selector(bounds));
    r24 = DYCallSDK(CGRectInset, r23, self);
    r25 = DYCallSDK(CGRectContainsPoint, r24, self);
    if (!r25) goto label_0x497dd4;
    r26 = DYMsg(self, @selector(poiAnchorBtn));
    goto label_0x4980c4;

label_0x497dd4: ;
    r27 = DYMsg(self, @selector(musicDiscGlass));
    if (!r27) goto label_0x497e88;
    r28 = DYMsg(self, @selector(musicDiscGlass));
    r29 = DYMsg(r28, @selector(isHidden));
    if (!(r29 & 1)) goto label_0x497e0c;
    goto label_0x497e88;

label_0x497e0c: ;
    r30 = DYMsg(self, @selector(musicDiscGlass));
    r31 = DYMsg(r30, @selector(alpha));
    if (d10 <= d12) goto label_0x497e88;
    r32 = DYMsg(self, @selector(musicDiscGlass));
    r33 = DYMsg(r32, @selector(convertPoint:fromView:), self, v3);
    r34 = DYMsg(self, @selector(musicDiscGlass));
    r35 = DYMsg(r34, @selector(bounds));
    r36 = DYCallSDK(CGRectInset, r35, self);
    r37 = DYCallSDK(CGRectContainsPoint, r36, self);
    if (!r37) goto label_0x497e88;
    r38 = DYMsg(self, @selector(musicDiscBtn));
    goto label_0x4980c4;

label_0x497e88: ;
    r39 = DYMsg(self, @selector(authorContainer));
    r40 = DYMsg(r39, @selector(isHidden));
    if (!r40) goto label_0x497ea8;
    goto label_0x498034;

label_0x497ea8: ;
    r41 = DYMsg(self, @selector(authorContainer));
    r42 = DYMsg(r41, @selector(alpha));
    if (d10 <= d12) goto label_0x498034;
    r43 = DYMsg(self, @selector(followPillBtn));
    r44 = DYMsg(self, @selector(avatarBtn));
    r45 = DYMsg(self, @selector(nicknameBtn));
    r46 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 3);
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r47) goto label_0x498018;

label_0x497f48: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x497f58;
    r48 = DYCallSDK(objc_enumerationMutation, r46);
    r49 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r49 & 1)) goto label_0x498004;
    r50 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 > d12) goto label_0x498004;
    r51 = DYMsg(self, @selector(followPillBtn));
    if ((*DYVal(v8))[0] == r51) goto label_0x497fb0;

label_0x497f90: ;
    r52 = DYMsg((*DYVal(v8))[0], @selector(convertPoint:fromView:), self, v3);
    r53 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r54 = DYCallSDK(CGRectInset, r53, self);
    r55 = DYCallSDK(CGRectContainsPoint, r54, self);
    if (!r55) goto label_0x498004;
    goto label_0x498020;

label_0x497fb0: ;
    r56 = DYMsg(self, @selector(followGlass));
    r57 = DYMsg(r56, @selector(isHidden));
    if (!(r57 & 1)) goto label_0x497fd4;
    goto label_0x498004;

label_0x497fd4: ;
    r58 = DYMsg(self, @selector(followGlass));
    r59 = DYMsg(r58, @selector(alpha));
    if (d10 <= d12) goto label_0x497f90;
    if ((0 + 1) < r47) goto label_0x497f4c;
    r60 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r60) goto label_0x497f48;

label_0x498018: ;
    goto label_0x498028;
    if (!0) goto label_0x4981b0;

label_0x498034: ;
    r61 = DYMsg(self, @selector(captionLabel));
    r62 = DYMsg(r61, @selector(convertPoint:fromView:), self, v3);
    r63 = DYMsg(self, @selector(captionLabel));
    r64 = DYMsg(r63, @selector(isHidden));
    if ((r64 & 1)) goto label_0x4980d0;
    r65 = DYMsg(self, @selector(captionLabel));
    r66 = DYMsg(r65, @selector(alpha));
    if (d0 <= d12) goto label_0x4980cc;
    r67 = DYMsg(self, @selector(captionLabel));
    r68 = DYMsg(r67, @selector(bounds));
    r69 = DYCallSDK(CGRectInset, r68, self);
    r70 = DYCallSDK(CGRectContainsPoint, r69, self);
    if (!r70) goto label_0x4980d4;
    r71 = DYMsg(self, @selector(captionLabel));

label_0x4980c4: ;
    goto label_0x4981b0;

label_0x4980d4: ;
    r72 = DYMsg(self, @selector(actionBar));
    r73 = DYMsg(r72, @selector(convertPoint:fromView:), self, v3);
    r74 = DYMsg(self, @selector(actionBar));
    r75 = DYMsg(r74, @selector(isHidden));
    if (r75) goto label_0x4981a4;
    r76 = DYMsg(self, @selector(actionBar));
    r77 = DYMsg(r76, @selector(alpha));
    if (d0 <= d12) goto label_0x4981a0;
    r78 = DYMsg(self, @selector(actionBar));
    r79 = DYMsg(r78, @selector(bounds));
    r80 = DYCallSDK(CGRectInset, r79, self);
    r81 = DYCallSDK(CGRectContainsPoint, r80, self);
    if (!r81) goto label_0x4981ac;
    r82 = DYMsg(self, @selector(actionBar));
    r83 = DYMsg(r82, @selector(hitTest:withEvent:), hitTest, v3);
    if (!r83) goto label_0x498198;
    r84 = DYMsg(self, @selector(actionBar));
    if (r83 != r84) goto label_0x4981b0;

label_0x498198: ;
    goto label_0x4981a8;

label_0x4981a4: ;

label_0x4981a8: ;

label_0x4981ac: ;
    if (stack_chk_guard != v8) goto label_0x4981c8;
    return 0;

label_0x4981c8: ;

label_0x497f4c: ;
label_0x497f58: ;
label_0x498004: ;
label_0x498020: ;
label_0x498028: ;
label_0x4980cc: ;
label_0x4980d0: ;
label_0x4981a0: ;
label_0x4981b0: ;
    return (id)DYVal();
}

// [0x4981cc..0x498290]
- (id)currentAwemeModel {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(interactionVC));
    if (!r1) goto label_0x49821c;
    r2 = hook_or_fn_0x494254(r1, @"model");
    if (!r2) goto label_0x498224;
    goto label_0x49827c;

label_0x49821c: ;
    goto label_0x498280;

label_0x498224: ;
    r3 = hook_or_fn_0x494254(r1, @"awemeModel");
    if (!r3) goto label_0x498250;
    goto label_0x498278;

label_0x498250: ;
    r4 = DYMsg(r1, @selector(parentViewController));
    r5 = hook_or_fn_0x494254(r4, @"model");
    return r5;

label_0x498278: ;
label_0x49827c: ;
label_0x498280: ;
    return (id)DYVal();
}

// [0x498290..0x498758]
- (void)applyXAvatarRingState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal local_0x0, local_0x20, local_0x30;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5;
    r1 = hook_or_fn_0x45be08(self, v30);
    if (!r1) goto label_0x4982d8;
    r2 = DYMsg(self, @selector(boundIsLive));
    if (!(r2 & 1)) goto label_0x4983b4;
    r3 = DYMsg(self, @selector(avatarRingView));
    r4 = DYMsg(r3, @selector(setHidden:), 0);
    goto label_0x4983d4;

label_0x4982d8: ;
    r5 = DYMsg(self, @selector(avatarRingView));
    r6 = DYMsg(r5, @selector(setHidden:), 1);

label_0x4982f0: ;
    r7 = DYMsg(self, @selector(avatarLiveBadge));
    r8 = DYMsg(r7, @selector(setHidden:), 1);
    r9 = DYMsg(self, @selector(avatarIV));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setBorderWidth:), 0.9);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(self, @selector(avatarIV));
    r15 = DYMsg(r14, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderColor:), r13);
    if (stack_chk_guard != stack_chk_guard) goto label_0x498754;
    return;
    r17 = DYMsg(r14, @selector(boundHasStory));
    r18 = DYMsg(r14, @selector(avatarRingView));
    r19 = DYMsg(r18, @selector(setHidden:), r13);
    if (!(r17 & 1)) goto label_0x4982f0;
    r20 = DYMsg(r14, @selector(boundIsLive));
    r21 = DYMsg(r14, @selector(avatarLiveBadge));
    r22 = DYMsg(r21, @selector(setHidden:), r13);
    r23 = DYMsg(r14, @selector(boundIsLive));
    if (!r23) goto label_0x4984ec;
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r13, v3, v4, v5);
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r13, v3, v4, v5);
    r27 = DYMsg(r26, @selector(CGColor));
    r28 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r13, v3, v4, v5);
    r29 = DYMsg(r28, @selector(CGColor));
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 3);
    r31 = DYMsg(r14, @selector(avatarRingGrad));
    r32 = DYMsg(r31, @selector(setColors:), r30);
    r33 = DYMsg(r14, @selector(avatarRingGrad));
    goto label_0x4986b8;

label_0x4984ec: ;
    r34 = DYMsg(r14, @selector(boundAuthorID));
    r35 = hook_or_fn_0x44b418(r34);
    if (!r35) goto label_0x4985b0;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(r36, @selector(CGColor));
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x20, 2);
    r40 = DYMsg(r14, @selector(avatarRingGrad));
    r41 = DYMsg(r40, @selector(setColors:), r39);
    r42 = DYMsg(r14, @selector(avatarRingGrad));
    r43 = DYMsg(r42, @selector(setLocations:), @[@(0.0), @(1.0)]);
    goto label_0x4986bc;

label_0x4985b0: ;
    r44 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r45 = DYMsg(r44, @selector(CGColor));
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r49 = DYMsg(r48, @selector(CGColor));
    r50 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r51 = DYMsg(r50, @selector(CGColor));
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 4);
    r53 = DYMsg(r14, @selector(avatarRingGrad));
    r54 = DYMsg(r53, @selector(setColors:), r52);
    r55 = DYMsg(r14, @selector(avatarRingGrad));

label_0x4986b8: ;
    r56 = DYMsg(v0, @selector(setLocations:), v2);
    r57 = DYMsg(r14, @selector(avatarIV));
    r58 = DYMsg(r57, @selector(layer));
    r59 = DYMsg(r58, @selector(setBorderWidth:), 1.5);
    r60 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r61 = DYMsg(r60, @selector(CGColor));
    r62 = DYMsg(r14, @selector(avatarIV));
    r63 = DYMsg(r62, @selector(layer));
    r64 = DYMsg(r63, @selector(setBorderColor:), r61);
    if (stack_chk_guard != stack_chk_guard) goto label_0x498754;
    return;

label_0x498754: ;

label_0x4983b4: ;
label_0x4983d4: ;
label_0x4986bc: ;
    return;
}

// [0x498758..0x498bd0]
- (void)handleAvatarTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x10, local_0x38;
    DYVal v2, v30, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = hook_or_fn_0x45be08(r1, v30, 0);
    if (!r3) goto label_0x498bb4;
    r4 = DYMsg(self, @selector(nativeAvatarElement));
    r5 = DYMsg(self, @selector(boundHasStory));
    if (!r5) goto label_0x498a24;
    if (!r4) goto label_0x4987f0;
    r6 = hook_or_fn_0x494254(r4, @"colorRingFacade", 0);
    if (!r6) goto label_0x4987f8;
    r7 = hook_or_fn_0x494254(r6, @"colorRingView", 0);
    goto label_0x498800;
    goto label_0x4987fc;

label_0x4987f8: ;

label_0x4987fc: ;

label_0x498800: ;
    r8 = DYMsg(self, @selector(boundAuthorID));
    r9 = hook_or_fn_0x44b418(r8);
    g_data_0x88bf09 = 1;
    if ((1 & 1)) goto label_0x49882c;
    if (!r9) goto label_0x498890;

label_0x49882c: ;
    r10 = DYMsg(self, @selector(boundAuthorModel));
    r11 = DYMsg(self, @selector(boundAuthorID));
    r12 = DYMsg(self, @selector(avatarBtn));
    r13 = hook_or_fn_0x44ba28(r10, r11, r12);
    if (!(v8 & 1)) goto label_0x498890;
    if ((r13 & 1)) goto label_0x4988e4;
    goto label_0x4989a8;

label_0x498890: ;
    r14 = hook_or_fn_0x4a2350(0, @[@"colorRingViewDidTap:"], 0);
    if ((r14 & 1)) goto label_0x4988e4;
    r15 = hook_or_fn_0x494254(0, @"transitionManager", 0);
    r16 = DYCallSDK(NSSelectorFromString, @"transferToStory25Feed", @"transitionManager", 0);
    if (!r15) goto label_0x4989a4;
    r17 = DYCallSDK(objc_opt_respondsToSelector, r15, r16, 0);
    if (!(r17 & 1)) goto label_0x4989a4;
    r18 = DYMsg(r15, r16, 0);

label_0x4988e4: ;
    g_data_0x88bf09 = 0;

label_0x4988e8: ;
    r19 = DYMsg(self, @selector(boundAuthorID));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x498980;
    r21 = DYMsg(self, @selector(boundAuthorID));
    r22 = hook_or_fn_0x44b5e4(r21);
    r23 = DYMsg(self, @selector(boundAuthorID));
    r24 = hook_or_fn_0x44b4e0(r23);
    *&local_0x38 = /* weak */ self;
    r25 = DYCallSDK(dispatch_time, 0, 0x14dc9380);
    r26 = DYCallSDK(dispatch_after, r25, dispatch_main_q, &local_0x10);
    return;
    if (dispatch_main_q != 1) goto label_0x498bcc;
    r27 = DYCallSDK(objc_begin_catch, r4, dispatch_main_q, &local_0x10);
    r28 = DYCallSDK(objc_end_catch, r27, dispatch_main_q, &local_0x10);

label_0x4989a8: ;
    r29 = DYMsg(r25, @selector(boundAuthorModel));
    r30 = DYMsg(r25, @selector(boundAuthorID));
    r31 = DYMsg(r25, @selector(avatarBtn));
    r32 = hook_or_fn_0x44ba28(r29, r30, r31);
    if ((r32 & 1)) goto label_0x498a14;
    if (!0) goto label_0x498a14;
    r33 = hook_or_fn_0x4a2350(0, @[@"p_handleTap:"], 0);
    g_data_0x88bf09 = 0;
    if ((r33 & 1)) goto label_0x4988e8;
    goto label_0x498a1c;

label_0x498a14: ;
    g_data_0x88bf09 = 0;
    if ((r32 & 1)) goto label_0x4988e8;

label_0x498a24: ;
    r34 = DYMsg(r25, @selector(boundIsLive));
    if (!r34) goto label_0x498bb0;
    if (!r4) goto label_0x498aa8;
    r35 = hook_or_fn_0x494254(r4, @"viewModel");
    r36 = DYCallSDK(NSSelectorFromString, @"onNewLiveMarkViewClicked", @"viewModel");
    if (!r35) goto label_0x498a80;
    r37 = DYCallSDK(objc_opt_respondsToSelector, r35, r36);
    if (!(r37 & 1)) goto label_0x498a80;
    r38 = DYMsg(r35, r36, v2);
    goto label_0x498984;
    if (r36 != 1) goto label_0x498bcc;
    r39 = DYCallSDK(objc_begin_catch, r38, r36);
    r40 = DYCallSDK(objc_end_catch, r39, r36);
    r41 = DYCallSDK(objc_opt_respondsToSelector, r4, r36);
    if (!(r41 & 1)) goto label_0x498aa4;
    r42 = DYMsg(r4, r36, v2);
    goto label_0x498984;
    if (r36 != 1) goto label_0x498bcc;
    r43 = DYCallSDK(objc_begin_catch, r42, r36);
    r44 = DYCallSDK(objc_end_catch, r43, r36);
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x498bb0;
    r45 = DYMsg(r25, @selector(boundLiveRoomID));
    r46 = DYMsg(r45, @selector(length));
    if (!r46) goto label_0x498ad0;
    goto label_0x498af0;

label_0x498ad0: ;
    r47 = DYMsg(r25, @selector(boundAuthorID));
    r48 = DYMsg(r47, @selector(length));
    if (!r48) goto label_0x498bb0;

label_0x498af0: ;
    r49 = DYMsg(r25, @selector(boundLiveRoomID));
    r50 = DYMsg(r49, @selector(length));
    if (!r50) goto label_0x498b60;
    r51 = DYMsg(r25, @selector(boundLiveRoomID));
    r52 = DYMsg(r25, @selector(boundAuthorID));
    r53 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://webcast_room?room_id=%@&anchor_id=%@");
    goto label_0x498b90;

label_0x498b60: ;
    r54 = DYMsg(r25, @selector(boundAuthorID));
    r55 = DYMsg(r53, @selector(stringWithFormat:), @"snssdk1128://webcast_room?anchor_id=%@");
    r56 = hook_or_fn_0x4a2350(DYCallSDK(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r55);
    if ((r56 & 1)) goto label_0x498988;

label_0x498bb4: ;
    DYMsg(r25, @selector(handleAuthorTap));
    return;

label_0x498bcc: ;
    r57 = __Unwind_Resume();

label_0x4987f0: ;
label_0x498980: ;
label_0x498984: ;
label_0x498988: ;
label_0x4989a4: ;
label_0x498a1c: ;
label_0x498a80: ;
label_0x498aa4: ;
label_0x498aa8: ;
label_0x498b90: ;
label_0x498bb0: ;
    return;
}

// [0x498bd0..0x498e10]
- (void)handleAuthorTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(nativeAuthorElement));
    if (!r3) goto label_0x498c80;
    r4 = hook_or_fn_0x494254(r3, @"viewModel", 0);
    r5 = DYMsg(self, @selector(nativeAuthorBtn));
    r6 = hook_or_fn_0x4a2350(r4, @[@"onAuthorLabelClicked:"], r5);
    if ((r6 & 1)) goto label_0x498e00;
    r7 = DYMsg(self, @selector(nativeAuthorBtn));
    r8 = hook_or_fn_0x4a2350(r3, @[@"onAuthorLabelClicked:"], r7);
    if ((r8 & 1)) goto label_0x498e04;

label_0x498c80: ;
    r9 = DYMsg(self, @selector(nativeAvatarElement));
    if (!r9) goto label_0x498cc4;
    r10 = DYMsg(self, @selector(nativeAvatarBtn));
    r11 = hook_or_fn_0x4a2350(r9, @[@"onUserAvatarViewClicked:"], r10);
    if ((r11 & 1)) goto label_0x498e00;

label_0x498cc4: ;
    r12 = DYMsg(self, @selector(nativeAuthorBtn));
    if (!r12) goto label_0x498cfc;
    r13 = DYMsg(self, @selector(nativeAuthorBtn));
    r14 = hook_or_fn_0x4a209c(r13);
    if ((r14 & 1)) goto label_0x498e00;

label_0x498cfc: ;
    r15 = DYMsg(self, @selector(nativeAvatarBtn));
    if (!r15) goto label_0x498d34;
    r16 = DYMsg(self, @selector(nativeAvatarBtn));
    r17 = hook_or_fn_0x4a209c(r16);
    if ((r17 & 1)) goto label_0x498e00;

label_0x498d34: ;
    r18 = DYMsg(self, @selector(boundAuthorID));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x498e00;
    r20 = DYMsg(self, @selector(boundAuthorSecUID));
    r21 = DYMsg(r20, @selector(length));
    r22 = DYMsg(self, @selector(boundAuthorID));
    if (!r21) goto label_0x498dc4;
    r23 = DYMsg(self, @selector(boundAuthorSecUID));
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@?sec_uid=%@");
    goto label_0x498de4;

label_0x498dc4: ;
    r25 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://user/profile/%@");
    r26 = hook_or_fn_0x4a2350(DYCallSDK(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r25);

label_0x498e04: ;
    return;

label_0x498de4: ;
label_0x498e00: ;
    return;
}

// [0x498e10..0x498eb0] // Keys: DYInsConfirmFollow
- (void)handleFollowTap {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v29;
    *(v29 - 0x28) = /* weak */ self;
    r1 = DYMsg(self, @selector(isFollowed));
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r1 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), &local_0x8);
    return;
    goto label_0x498ea8;
    r3 = __Unwind_Resume((&local_0x8 + 0x20), ((r1 != 0) ? DYVal(@"确认取消关注？" ) : DYVal(@"确认关注该作者？")), &local_0x8);

label_0x498ea8: ;
    return;
}

// [0x498eb0..0x499014]
- (void)executeNativeFollowToggle:(BOOL)executeNativeFollowToggle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(nativeAvatarElement));
    if (!r3) goto label_0x498f10;
    r4 = hook_or_fn_0x494254(r3, @"viewModel", 0);
    goto label_0x498f14;

label_0x498f10: ;

label_0x498f14: ;
    r5 = DYMsg(self, @selector(nativeFollowBtn));
    if (!executeNativeFollowToggle) goto label_0x498f4c;
    r6 = hook_or_fn_0x4a2350(r3, @[@"onUnFollowViewClicked:"], r5);
    if ((r6 & 1)) goto label_0x498fe0;
    goto label_0x498f68;

label_0x498f4c: ;
    r7 = hook_or_fn_0x4a2350(r3, @[@"onFollowViewClicked:", @"followUserAction:"], r5);
    if ((r7 & 1)) goto label_0x498fe0;
    r8 = hook_or_fn_0x4a2350(0, @[@"onFollowViewClicked:", @"followUserAction:"], r5);
    if ((r8 & 1)) goto label_0x498fe0;
    if (!r5) goto label_0x498fe0;
    r9 = hook_or_fn_0x4a209c(r5, @[@"onFollowViewClicked:", @"followUserAction:"], r5);
    if ((r9 & 1)) goto label_0x498fe0;
    r10 = DYMsg(r5, @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r11) goto label_0x498fdc;

label_0x498fa8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x498fb8;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x4a209c((*DYVal(v8))[0]);
    if ((r13 & 1)) goto label_0x498fdc;
    if ((0 + 1) < r11) goto label_0x498fac;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x498fa8;

label_0x498fe0: ;
    r15 = DYMsg(self, @selector(setIsFollowed:), v2);
    r16 = DYMsg(self, @selector(updateFollowPillAppearanceAnimated:), 1);
    if (stack_chk_guard != v8) goto label_0x499010;
    return;

label_0x499010: ;

label_0x498f68: ;
label_0x498fac: ;
label_0x498fb8: ;
label_0x498fdc: ;
    return;
}

// [0x499014..0x499070]
- (void)updateFollowPillAppearanceAnimated:(BOOL)updateFollowPillAppearanceAnimated {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    if (!updateFollowPillAppearanceAnimated) goto label_0x499060;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    goto label_0x499064;
    (DYVal(&local_0x8[0x10]))(&local_0x8, _cmd, &local_0x8);
    return;
    return;

label_0x499060: ;
label_0x499064: ;
    return;
}

// [0x499070..0x4992e8]
- (id)freshNativeButtonForSlot:(NSInteger)freshNativeButtonForSlot fallback:(id)fallback targetVC:(id *)targetVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(interactionVC));
    if (!r1) goto label_0x499110;
    r2 = DYMsg(self, @selector(interactionVC));
    r3 = DYMsg(r2, @selector(isViewLoaded));
    if (!r3) goto label_0x499118;
    r4 = DYMsg(self, @selector(interactionVC));
    r5 = DYMsg(r4, @selector(view));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x499284;
    r7 = DYMsg(self, @selector(interactionVC));
    goto label_0x499130;

label_0x499110: ;
    goto label_0x49911c;

label_0x499118: ;

label_0x49911c: ;
    r8 = hook_or_fn_0x4a2440();
    if (!0) goto label_0x499138;

label_0x499138: ;
    if (!r1) goto label_0x499140;
    if (!r8) goto label_0x499150;
    r9 = DYMsg(r8, @selector(isViewLoaded));
    if ((r9 & 1)) goto label_0x499168;

label_0x499150: ;
    r10 = DYMsg(self, @selector(interactionVC));

label_0x499168: ;
    if (!targetVC) goto label_0x499174;
    *targetVC = r10;

label_0x499174: ;
    if (!fallback) goto label_0x4991bc;
    r11 = DYMsg(fallback, @selector(window));
    if (!r11) goto label_0x4991c4;
    r12 = DYMsg(r10, @selector(isViewLoaded));
    if (!(r12 & 1)) goto label_0x4991c4;
    r13 = DYMsg(r10, @selector(view));
    r14 = DYMsg(fallback, @selector(isDescendantOfView:), r13);
    if ((r14 & 1)) goto label_0x4992c0;

label_0x4991bc: ;
    if (r10) goto label_0x4991cc;
    goto label_0x4992c0;
    if (!r10) goto label_0x4992c0;
    r15 = DYMsg(r10, @selector(isViewLoaded));
    if (!r15) goto label_0x4992c0;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYMsg(r10, @selector(view));
    r18 = hook_or_fn_0x49462c(r17, @"AWEFeedVideoButton", 0, r16);
    r19 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r19) goto label_0x499250;

label_0x49921c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x49922c;
    r20 = DYCallSDK(objc_enumerationMutation, r16);
    r21 = hook_or_fn_0x4946e4((*DYVal(v8))[0], 0);
    if (r21 == freshNativeButtonForSlot) goto label_0x499258;
    if ((0 + 1) < r19) goto label_0x499220;
    r22 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r22) goto label_0x49921c;

label_0x499250: ;
    goto label_0x4992b4;

label_0x499258: ;
    if (freshNativeButtonForSlot > 3) goto label_0x4992ac;
    return ((0x499278 + (DYVal(0x5c2406)[freshNativeButtonForSlot] << 2)))();
    r23 = DYMsg(1, @selector(setNativeLikeBtn:), (*DYVal(v8))[0]);
    goto label_0x4992ac;

label_0x499284: ;
    goto label_0x49911c;
    r24 = DYMsg(1, @selector(setNativeFavBtn:), (*DYVal(v8))[0]);
    goto label_0x4992ac;
    r25 = DYMsg(1, @selector(setNativeShareBtn:), (*DYVal(v8))[0]);
    goto label_0x4992ac;
    r26 = DYMsg(1, @selector(setNativeCommentBtn:), (*DYVal(v8))[0]);
    if (!0) goto label_0x4992c8;
    if (stack_chk_guard != v8) goto label_0x4992e4;
    return fallback;

label_0x4992e4: ;

label_0x499130: ;
label_0x499140: ;
label_0x4991c4: ;
label_0x4991cc: ;
label_0x499220: ;
label_0x49922c: ;
label_0x4992ac: ;
label_0x4992b4: ;
label_0x4992c0: ;
label_0x4992c8: ;
    return (id)DYVal();
}

// [0x4992e8..0x499408]
- (void)handleCommentTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(nativeCommentBtn));
    r4 = DYMsg(self, @selector(freshNativeButtonForSlot:fallback:targetVC:), 1, r3, &local_0x8);
    if (!0) goto label_0x49938c;
    r5 = DYMsg(self, @selector(interactionVC));
    if (0 == r5) goto label_0x49938c;
    r6 = hook_or_fn_0x494254(0, @"model", 1, r3);
    if (!r6) goto label_0x4993bc;
    goto label_0x4993d0;

label_0x49938c: ;
    r7 = DYMsg(self, @selector(currentAwemeModel));
    if (0) goto label_0x4993d4;
    r8 = DYMsg(self, @selector(interactionVC));
    goto label_0x4993dc;

label_0x4993bc: ;
    r9 = DYMsg(r8, @selector(currentAwemeModel));

label_0x4993dc: ;
    r10 = hook_or_fn_0x4a295c(r4, 1, 0, r9);
    if (0) goto label_0x4993f4;
    return;

label_0x4993d0: ;
label_0x4993d4: ;
label_0x4993f4: ;
    return;
}

// [0x499408..0x499674]
- (void)handleRepostTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x30, local_0x38, local_0x8;
    DYVal v2;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(isReposted));
    if (!(r3 & 1)) goto label_0x499444;
    goto label_0x499484;

label_0x499444: ;
    r4 = DYMsg(self, @selector(boundAwemeID));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x49947c;
    r6 = DYMsg(self, @selector(boundAwemeID));
    r7 = hook_or_fn_0x444e6c(r6);
    goto label_0x499480;

label_0x49947c: ;
    r8 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r9 = DYMsg(r8, @selector(setFromValue:), 0x8025c0);
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 3.14159);
    r11 = DYMsg(r8, @selector(setToValue:), r10);
    r12 = DYMsg(r8, @selector(setDuration:), r10);
    r13 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseOut));
    r14 = DYMsg(r8, @selector(setTimingFunction:), r13);
    r15 = DYMsg(self, @selector(repostPill));
    r16 = DYMsg(r15, @selector(iconIV));
    r17 = DYMsg(r16, @selector(layer));
    r18 = DYMsg(r17, @selector(addAnimation:forKey:), r8, @"dix_repost_spin");
    *&local_0x38 = /* weak */ self;
    r19 = DYMsg(self, @selector(nativeShareBtn));
    r20 = DYMsg(self, @selector(freshNativeButtonForSlot:fallback:targetVC:), 3, r19, &local_0x30);
    if (0) goto label_0x4995ac;
    r21 = DYMsg(self, @selector(interactionVC));

label_0x4995ac: ;
    r22 = DYMsg(self, @selector(boundAwemeID));
    r23 = hook_or_fn_0x3cd268(r21, r20, r22, 1);
    if (0) goto label_0x499604;

label_0x499604: ;
    r24 = hook_or_fn_0x45edbc();
    if (!r24) goto label_0x499640;
    r25 = DYMsg(self, @selector(boundAwemeID));
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x499640;
    r27 = DYMsg(self, @selector(setIsReposted:), v2);
    r28 = DYMsg(self, @selector(updateRepostPillVisual));
    return;
    goto label_0x499660;
    goto label_0x49966c;
    r29 = __Unwind_Resume((&local_0x8 + 0x20));

label_0x499480: ;
label_0x499484: ;
label_0x499640: ;
label_0x499660: ;
label_0x49966c: ;
    return;
}

// [0x499674..0x49970c] // Keys: DYInsConfirmLike
- (void)handleLikeTap {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(isDigged));
    *(v29 - 0x28) = /* weak */ self;
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r1 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞该作品？")), &local_0x8);
    return;
    r3 = __Unwind_Resume((v29 - 0x28), ((r1 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞该作品？")), &local_0x8);
    return;
}

// [0x49970c..0x499778]
- (void)commitLikeHeartPreset:(NSInteger)commitLikeHeartPreset {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(setIsDigged:), 1);
    r2 = DYMsg(self, @selector(setLikedPresetIdx:), commitLikeHeartPreset);
    r3 = DYMsg(self, @selector(updateLikePillVisualWithPreset:), commitLikeHeartPreset);
    r4 = hook_or_fn_0x45ed8c(r3, commitLikeHeartPreset);
    if (((commitLikeHeartPreset >> 63) & 1)) goto label_0x499770;
    if ((r4 & 1)) goto label_0x499770;
    *(v29 - 0x18) = /* weak */ self;
    r5 = DYCallSDK(dispatch_time, 0, 0xbebc200, commitLikeHeartPreset);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x0);

label_0x499770: ;
    return;
}

// [0x499778..0x49980c] // Keys: DYInsConfirmFavorite
- (void)handleFavTap {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(isCollected));
    *(v29 - 0x28) = /* weak */ self;
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((r1 != 0) ? DYVal(@"确认取消收藏？" ) : DYVal(@"确认收藏该作品？")), &local_0x8);
    return;
    r3 = __Unwind_Resume((v29 - 0x28), ((r1 != 0) ? DYVal(@"确认取消收藏？" ) : DYVal(@"确认收藏该作品？")), &local_0x8);
    return;
}

// [0x49980c..0x4999c8]
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = hook_or_fn_0x4a2440(r1, v30, 0);
    if (!r3) goto label_0x49985c;
    r4 = DYMsg(r3, @selector(isViewLoaded));
    if (!r4) goto label_0x49985c;
    goto label_0x499874;

label_0x49985c: ;
    r5 = DYMsg(self, @selector(interactionVC));
    if (!r5) goto label_0x49990c;
    r6 = DYMsg(r5, @selector(isViewLoaded));
    if (!r6) goto label_0x49990c;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(r5, @selector(view));
    r9 = hook_or_fn_0x49462c(r8, @"AWEFeedVideoButton", 0, r7);
    r10 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x4998f4;

label_0x4998c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4998d0;
    r11 = DYCallSDK(objc_enumerationMutation, r7);
    r12 = hook_or_fn_0x4946e4((*DYVal(v8))[0], 0);
    if (r12 == 3) goto label_0x4998fc;
    if ((0 + 1) < r10) goto label_0x4998c4;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x4998c0;

label_0x4998f4: ;
    goto label_0x499900;
    if (0) goto label_0x499920;

label_0x49990c: ;
    r14 = DYMsg(self, @selector(nativeShareBtn));

label_0x499920: ;
    r15 = DYMsg(self, @selector(interactionVC));
    if (r5 == r15) goto label_0x499960;
    r16 = hook_or_fn_0x494254(r5, @"model");
    if (!r16) goto label_0x499978;
    goto label_0x49998c;

label_0x499960: ;
    r17 = DYMsg(r16, @selector(currentAwemeModel));
    goto label_0x499990;

label_0x499978: ;
    r18 = DYMsg(r17, @selector(currentAwemeModel));
    r19 = hook_or_fn_0x4a295c(r14, 3, r5, r18);
    if (stack_chk_guard != v8) goto label_0x4999c4;
    return;

label_0x4999c4: ;

label_0x499874: ;
label_0x4998c4: ;
label_0x4998d0: ;
label_0x4998fc: ;
label_0x499900: ;
label_0x49998c: ;
label_0x499990: ;
    return;
}

// [0x4999c8..0x499b00]
- (void)handleDanmakuTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(nativeDanmakuView));
    if (!r3) goto label_0x499ae4;
    r4 = DYCallSDK(NSSelectorFromString, @"handleInputButtonClick", v30, 0);
    r5 = DYCallSDK(objc_opt_respondsToSelector, r3, r4, 0);
    if (!(r5 & 1)) goto label_0x499a34;
    r6 = DYMsg(r3, r4, 0);
    goto label_0x499ae4;
    if (r4 != 1) goto label_0x499afc;
    r7 = DYCallSDK(objc_begin_catch, r6, r4, 0);
    r8 = DYCallSDK(objc_end_catch, r7, r4, 0);

label_0x499a34: ;
    r9 = hook_or_fn_0x494254(r3, @"danmakuInputButton");
    r10 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x499a70;
    r12 = DYMsg(r9, @selector(sendActionsForControlEvents:), 64);
    goto label_0x499ae0;
    r13 = DYMsg(r3, @selector(subviews));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x499adc;

label_0x499a94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x499aa4;
    r15 = DYCallSDK(objc_enumerationMutation, r13);
    r16 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r16);
    if ((r17 & 1)) goto label_0x499ad4;
    if ((0 + 1) < r14) goto label_0x499a98;
    r18 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r18) goto label_0x499a94;
    goto label_0x499adc;

label_0x499ad4: ;
    r19 = DYMsg((*DYVal(v8))[0], @selector(sendActionsForControlEvents:), 64);
    if (stack_chk_guard != v8) goto label_0x499af8;
    return;

label_0x499af8: ;

label_0x499afc: ;
    r20 = __Unwind_Resume();

label_0x499a70: ;
label_0x499a98: ;
label_0x499aa4: ;
label_0x499adc: ;
label_0x499ae0: ;
label_0x499ae4: ;
    return;
}

// [0x499b00..0x499c84]
- (void)handlePoiAnchorTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(nativePoiAnchorView));
    if (!r3) goto label_0x499bf0;
    r4 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, 0);
    if (!(r5 & 1)) goto label_0x499b54;
    r6 = DYMsg(r3, @selector(sendActionsForControlEvents:), 64);
    goto label_0x499c6c;

label_0x499b54: ;
    r7 = hook_or_fn_0x4a209c(r3);
    if ((r7 & 1)) goto label_0x499c6c;
    r8 = DYMsg(r3, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r9) goto label_0x499bb4;

label_0x499b80: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x499b90;
    r10 = DYCallSDK(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x4a209c((*DYVal(v8))[0]);
    if ((r11 & 1)) goto label_0x499c64;
    if ((0 + 1) < r9) goto label_0x499b84;
    r12 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r12) goto label_0x499b80;
    r13 = DYMsg(r3, @selector(superview));
    if (!r13) goto label_0x499bf0;
    r14 = DYMsg(r3, @selector(superview));
    r15 = hook_or_fn_0x4a209c(r14, &local_0x10, &local_0x58);
    if ((r15 & 1)) goto label_0x499c6c;

label_0x499bf0: ;
    r16 = DYMsg(self, @selector(boundPoiID));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x499c6c;
    r18 = DYMsg(self, @selector(boundPoiID));
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://poi/detail?id=%@");
    r20 = hook_or_fn_0x4a2350(DYCallSDK(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r19);
    goto label_0x499c68;

label_0x499c64: ;

label_0x499c68: ;
    if (stack_chk_guard != v8) goto label_0x499c80;
    return;

label_0x499c80: ;

label_0x499b84: ;
label_0x499b90: ;
label_0x499bb4: ;
label_0x499c6c: ;
    return;
}

// [0x499c84..0x499e20]
- (void)handleMusicDiscTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = DYMsg(self, @selector(nativeMusicBtn));
    if (!r3) goto label_0x499d90;
    r4 = DYMsg(self, @selector(nativeMusicBtn));
    r5 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, 0);
    r7 = DYMsg(self, @selector(nativeMusicBtn));
    if (!(r6 & 1)) goto label_0x499d20;
    r8 = DYMsg(r7, @selector(sendActionsForControlEvents:), 64);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x499e1c;
    return;

label_0x499d20: ;
    r9 = hook_or_fn_0x4a209c();
    if ((r9 & 1)) goto label_0x499e0c;
    r10 = DYMsg(self, @selector(nativeMusicBtn));
    r11 = DYMsg(r10, @selector(subviews));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r12) goto label_0x499d8c;

label_0x499d5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x499d6c;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x4a209c((*DYVal(v8))[0]);
    if ((r14 & 1)) goto label_0x499e04;
    if ((0 + 1) < r12) goto label_0x499d60;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r15) goto label_0x499d5c;

label_0x499d90: ;
    r16 = DYMsg(self, @selector(boundMusicID));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x499e0c;
    r18 = DYMsg(self, @selector(boundMusicID));
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"snssdk1128://music/detail/%@");
    r20 = hook_or_fn_0x4a2350(DYCallSDK(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r19);
    goto label_0x499e08;

label_0x499e04: ;

label_0x499e08: ;
    if (stack_chk_guard != v8) goto label_0x499e1c;
    return;

label_0x499e1c: ;

label_0x499d60: ;
label_0x499d6c: ;
label_0x499d8c: ;
label_0x499e0c: ;
    return;
}

// [0x499e20..0x49a2b4]
- (void)updateLikePillVisualWithPreset:(NSInteger)preset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = DYMsg(self, @selector(isDigged));
    r2 = hook_or_fn_0x492c94(((r1 != 0) ? DYVal(@"like_active" ) : DYVal(@"like")), v30, preset);
    if (!r2) goto label_0x499ecc;
    r3 = DYMsg(self, @selector(likePill));
    r4 = DYMsg(r3, @selector(iconIV));
    r5 = DYMsg(r4, @selector(setImage:), r2);
    r6 = DYMsg(self, @selector(isDigged));
    if (!r6) goto label_0x499fb0;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r2, v3, v4, v5);
    goto label_0x499fc8;

label_0x499ecc: ;
    r8 = DYMsg(self, @selector(isDigged));
    if (!r8) goto label_0x499ef0;
    r9 = hook_or_fn_0x492c94(@"like");
    if (r9) goto label_0x499e60;

label_0x499ef0: ;
    r10 = hook_or_fn_0x4a1798();
    r11 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r12 = DYMsg(self, @selector(isDigged));
    if (!r12) goto label_0x499ff4;
    if (((r3 >> 63) & 1)) goto label_0x49a13c;
    r13 = hook_or_fn_0x41b500(r3, 5);
    if (!r13) goto label_0x49a13c;
    r14 = DYMsg(r13, @selector(imageWithRenderingMode:), 1);
    r15 = DYMsg(self, @selector(likePill));
    r16 = DYMsg(r15, @selector(iconIV));
    r17 = DYMsg(r16, @selector(setImage:), r14);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r14, v3, v4, v5);
    goto label_0x49a134;

label_0x499fb0: ;
    r19 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r20 = DYMsg(self, @selector(likePill));
    r21 = DYMsg(r20, @selector(countLabel));
    r22 = DYMsg(r21, @selector(setTextColor:), r19);
    goto label_0x49a29c;

label_0x499ff4: ;
    if (r16 != 1) goto label_0x49a06c;
    r23 = hook_or_fn_0x41b9b8(0, 0);
    if (!r23) goto label_0x49a06c;
    r24 = DYMsg(r23, @selector(imageWithRenderingMode:), 1);
    r25 = DYMsg(r21, @selector(likePill));
    r26 = DYMsg(r25, @selector(iconIV));
    r27 = DYMsg(r26, @selector(setImage:), r24);
    goto label_0x49a128;
    r28 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r26 == 2) ? DYVal(@"heart.circle" ) : DYVal(@"heart")), r11);
    r29 = DYMsg(r28, @selector(imageWithRenderingMode:), 2);
    r30 = DYMsg(r21, @selector(likePill));
    r31 = DYMsg(r30, @selector(iconIV));
    r32 = DYMsg(r31, @selector(setImage:), r29);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r29, r11);
    r34 = DYMsg(r21, @selector(likePill));
    r35 = DYMsg(r34, @selector(iconIV));
    r36 = DYMsg(r35, @selector(setTintColor:), r33);

label_0x49a128: ;
    r37 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x49a270;
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    if (r35 != 1) goto label_0x49a1d0;
    r39 = hook_or_fn_0x41b9b8(0, 1);
    if (!r39) goto label_0x49a1d0;
    r40 = DYMsg(r39, @selector(imageWithRenderingMode:), 1);
    r41 = DYMsg(r21, @selector(likePill));
    r42 = DYMsg(r41, @selector(iconIV));
    r43 = DYMsg(r42, @selector(setImage:), r40);
    goto label_0x49a264;

label_0x49a1d0: ;
    r44 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r41 == 2) ? DYVal(@"heart.circle.fill" ) : DYVal(@"heart.fill")), r11);
    r45 = DYMsg(r44, @selector(imageWithRenderingMode:), 2);
    r46 = DYMsg(r21, @selector(likePill));
    r47 = DYMsg(r46, @selector(iconIV));
    r48 = DYMsg(r47, @selector(setImage:), r45);
    r49 = DYMsg(r21, @selector(likePill));
    r50 = DYMsg(r49, @selector(iconIV));
    r51 = DYMsg(r50, @selector(setTintColor:), r38);

label_0x49a270: ;
    r52 = DYMsg(r21, @selector(likePill));
    r53 = DYMsg(r52, @selector(countLabel));
    r54 = DYMsg(r53, @selector(setTextColor:), r38);
    return;

label_0x499e60: ;
label_0x499fc8: ;
label_0x49a06c: ;
label_0x49a134: ;
label_0x49a13c: ;
label_0x49a264: ;
label_0x49a29c: ;
    return;
}

// [0x49a2b4..0x49a408]
- (void)updateRepostPillVisual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r2 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"arrow.2.squarepath", r1);
    r3 = DYMsg(r2, @selector(imageWithRenderingMode:), 2);
    r4 = DYMsg(self, @selector(isReposted));
    if (!(r4 & 1)) goto label_0x49a350;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 2, r1, v4, v5);
    goto label_0x49a368;

label_0x49a350: ;
    r6 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r7 = DYMsg(self, @selector(repostPill));
    r8 = DYMsg(r7, @selector(iconIV));
    r9 = DYMsg(r8, @selector(setImage:), r3);
    r10 = DYMsg(self, @selector(repostPill));
    r11 = DYMsg(r10, @selector(iconIV));
    r12 = DYMsg(r11, @selector(setTintColor:), r6);
    r13 = DYMsg(self, @selector(repostPill));
    r14 = DYMsg(r13, @selector(countLabel));
    r15 = DYMsg(r14, @selector(setTextColor:), r6);
    return;

label_0x49a368: ;
    return;
}

// [0x49a408..0x49a798]
- (void)updateFavPillVisual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, tmp28;
    DYVal v2, v3, v30, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r2 = DYMsg(self, @selector(isCollected));
    r3 = hook_or_fn_0x492c94(((r2 != 0) ? DYVal(@"fav_active" ) : DYVal(@"fav")), v30);
    if (!r3) goto label_0x49a508;
    r4 = DYMsg(self, @selector(favPill));
    r5 = DYMsg(r4, @selector(iconIV));
    r6 = DYMsg(r5, @selector(setImage:), r3);
    r7 = DYMsg(self, @selector(isCollected));
    if ((r7 & 1)) goto label_0x49a4d0;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r3, v3);

label_0x49a4d0: ;
    r9 = DYMsg(self, @selector(favPill));
    r10 = DYMsg(r9, @selector(countLabel));
    r11 = DYMsg(r10, @selector(setTextColor:), r8);
    if (!(r7 & 1)) goto label_0x49a784;
    goto label_0x49a788;
    r12 = DYMsg(r9, @selector(isCollected));
    if (!r12) goto label_0x49a528;
    r13 = hook_or_fn_0x492c94(@"fav", r8);
    if (r13) goto label_0x49a474;

label_0x49a528: ;
    r14 = hook_or_fn_0x4a1798();
    if (r14 != 1) goto label_0x49a604;
    r15 = DYMsg(r9, @selector(isCollected));
    r16 = hook_or_fn_0x41b9b8(2, r15);
    if (!r16) goto label_0x49a604;
    r17 = DYMsg(r16, @selector(imageWithRenderingMode:), 1);
    r18 = DYMsg(r9, @selector(favPill));
    r19 = DYMsg(r18, @selector(iconIV));
    r20 = DYMsg(r19, @selector(setImage:), r17);
    r21 = DYMsg(r9, @selector(isCollected));
    if ((r21 & 1)) goto label_0x49a5cc;
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r17, v3);

label_0x49a5cc: ;
    r23 = DYMsg(r9, @selector(favPill));
    r24 = DYMsg(r23, @selector(countLabel));
    r25 = DYMsg(r24, @selector(setTextColor:), r22);
    if (!(r21 & 1)) goto label_0x49a77c;
    goto label_0x49a780;
    r26 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r27 = DYMsg(r23, @selector(isCollected));
    tmp28 = ((r22 == 2) ? ((r27 != 0) ? DYVal(@"star.fill" ) : DYVal(@"star")) : ((r27 != 0) ? DYVal(@"bookmark.fill" ) : DYVal(@"bookmark")));
    r29 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), tmp28, r26);
    r30 = DYMsg(r29, @selector(imageWithRenderingMode:), 2);
    r31 = DYMsg(r23, @selector(favPill));
    r32 = DYMsg(r31, @selector(iconIV));
    r33 = DYMsg(r32, @selector(setImage:), r30);
    r34 = DYMsg(r23, @selector(isCollected));
    if ((r34 & 1)) goto label_0x49a6e0;
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r30, r26);

label_0x49a6e0: ;
    r36 = DYMsg(r23, @selector(favPill));
    r37 = DYMsg(r36, @selector(iconIV));
    r38 = DYMsg(r37, @selector(setTintColor:), r35);
    if ((r34 & 1)) goto label_0x49a718;
    r39 = DYMsg(r23, @selector(isCollected));
    if ((r39 & 1)) goto label_0x49a748;
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r35, v3);

label_0x49a748: ;
    r41 = DYMsg(r23, @selector(favPill));
    r42 = DYMsg(r41, @selector(countLabel));
    r43 = DYMsg(r42, @selector(setTextColor:), r40);
    if ((r39 & 1)) goto label_0x49a77c;

label_0x49a780: ;
    return;

label_0x49a474: ;
label_0x49a508: ;
label_0x49a604: ;
label_0x49a718: ;
label_0x49a77c: ;
label_0x49a784: ;
label_0x49a788: ;
    return;
}

// [0x49a798..0x49a8c0]
- (id)countTextFromNativeButton:(id)countTextFromNativeButton fallbackCount:(NSInteger)fallbackCount {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2;
    r1 = hook_or_fn_0x494a6c(countTextFromNativeButton, 0, countTextFromNativeButton, fallbackCount);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x49a818;
    r3 = DYMsg(r1, @selector(isEqualToString:), @"赞");
    if ((r3 & 1)) goto label_0x49a818;
    r4 = DYMsg(r1, @selector(isEqualToString:), @"评论");
    if ((r4 & 1)) goto label_0x49a818;
    r5 = DYMsg(r1, @selector(isEqualToString:), @"收藏");
    if ((r5 & 1)) goto label_0x49a818;
    r6 = DYMsg(r1, @selector(isEqualToString:), @"分享");
    if ((r6 & 1)) goto label_0x49a818;
    r7 = DYMsg(r1, @selector(isEqualToString:), @"抢首评");
    if (!(r7 & 1)) goto label_0x49a8b4;

label_0x49a818: ;
    if (fallbackCount < 1) goto label_0x49a850;
    if (fallbackCount < 0x5f5e100) goto label_0x49a85c;
    goto label_0x49a894;

label_0x49a850: ;
    goto label_0x49a8a4;
    if (@selector(iconOnlyMode) < 0x271) goto label_0x49a888;
    goto label_0x49a894;

label_0x49a888: ;

label_0x49a894: ;
    r8 = DYMsg(v0, @selector(stringWithFormat:), v2);
    return r8;
    goto label_0x49a8a4;

label_0x49a85c: ;
label_0x49a8a4: ;
label_0x49a8b4: ;
    return (id)DYVal();
}

// [0x49a8c0..0x4a0634] // Keys: DYInsDanmakuIconGlass, DYInsDanmakuIconGlassClear, DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar
- (void)syncWithInteractionVC:(id)interactionVC force:(BOOL)force {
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
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464;
    DYVal r465, r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, r478, r479, r480;
    DYVal r481, r482, r483, r484, r485, r486, r487, r488, r489, r490, r491, r492, r493, r494, r495, r496;
    DYVal r497, r498, r499, r500, r501, r502, r503, r504, r505, r506, r507, r508, r509, r510, r511, r512;
    DYVal r513, r514, r515, r516, r517, r518, r519, r520, r521, r522, r523, r524, r525, r526, r527, r528;
    DYVal r529, r530, r531, r532, r533, r534, r535, r536, r537, r538, r539, r540, r541, r542, r543, r544;
    DYVal r545, r546, r547, r550, r551, r552, r553, r554, r555, r556, r557, r558, r559, r560, r561, r562;
    DYVal r563, r564, r565, r566, r567, r568, r569, r570, r571, r572, r573, r574, r575, r576, r577, r578;
    DYVal r579, r580, r581, r582, r583, r584, r585, r586, r587, r588, r589, r590, r591, r592, r593, r594;
    DYVal r595, r596, r597, r598, r599, r600, r601, r602, r603, r604, r605, r606, r607, r608, r609, r610;
    DYVal r611, r612, r613, r614, r615, r616, r617, r618, r619, r620, r621, r622, r623, r624, r625, r626;
    DYVal r627, r628, r629, r630, r631, r632, r633, r634, r635, r636, r637, r638, r639, r640, r641, r642;
    DYVal r643, r645, r646, r647, r648, r649, r650, r651, r652, r653, r654, r655, r656, r657, r658, r659;
    DYVal r660, r661, r662, r663, r664, r665, r666, r667, r668, r669, r670, r671, r672, r673, r674, r675;
    DYVal r676, r677, r678, r679, r680, r681, r682, r683, r684, r685, r686, r687, r688, r689, r690, r691;
    DYVal r692, r693, r694, r695, r696, r697, r698, r699, r700, r701, r702, r703, r704, r705, r706, r707;
    DYVal r708, r709, r710, r711, r712, r713, r714, r715, r716, r717, r718, r719, r720, r721, r722, r723;
    DYVal r724, r725, r726, r727, r728, r729, r730, r731, r732, r733, r734, r735, r736, r737, r738, r739;
    DYVal r740, r741, r742, r743, r744, r745, r746, r747, r748, r749, r750, r751, r752, r753, r754, r755;
    DYVal r756, r757, r758, r759, r760, r761, r762, r763, r764, r765, r766, r767, r768, r769, r770, r771;
    DYVal r772, r773, r774, r775, r776, r777, r778, r779, r780, r781, r782, r783, r784, r785, r786, r787;
    DYVal r788, r789, r790, r791, r792, r793, r794, r795, r796, r797, r798, r799, r800, r801, r802, r803;
    DYVal r804, r805, r806, r807, r808, r809, r810, r811, r812, r813, r814, r815, r816, r817, r818, r819;
    DYVal r820, r821, r822, r823, r824, r825, r826, r827, r828, r829, r830, r831, r832, r833, r834, r835;
    DYVal r836, r837, r838, r839, r840, r841, r842, r843, r844, r845, r846, r847, r848, r849, r850, r851;
    DYVal r852, r853, r854, r855, r856, r857, r858, r859, r860, r861, r862, r863, r864, r865, r866, r867;
    DYVal r868, r869, r870, r871, r872, r873, r874, r875, r876, r877, r878, r879, r880, r881, r882, r883;
    DYVal r884, r885, r886, r887, r888, r889, r890, r891, r892, r893, r894, r895, r896, r897, r898, r899;
    DYVal r900, r901, r902, r903, r904, r905, r906, r907, r908, r909, r910, r911, r912, r913, r914, r915;
    DYVal r916, r917, r918, r919, r920, r921, r922, r923, r924, r925, r926, r927, r928, r929, r930, r931;
    DYVal r932, r933, r934, r935, r936, r937, r938, r939, r940, r941, r942, r943, r944, r945, r946, r947;
    DYVal r948, r949, r950, r951, r952, r953, r954, r955, r956, r957, r958, r959, r960, r961, r962, r963;
    DYVal r964, r965, r966, r967, r968, r969, r970, r971, r972, r973, r974, r975, r976, r977, r978, r979;
    DYVal r980, r981, r982, r983, r984, r985, r986, r987, r988, r989, r990, r991, r992, r993, r994, r995;
    DYVal r996, r997, r998, r999, r1000, r1001, r1002, r1003, r1004, r1005, r1006, r1007, r1008, r1009, r1010, r1011;
    DYVal r1012, tmp548, tmp549, tmp644;
    DYVal local_0x3d0, local_0x400, local_0x680, local_0x750, local_0x790, local_0x7d0, local_0x890, local_0x8d0, local_0x8d8, local_0x8e0, local_0x8ee, local_0x8ef;
    DYVal local_0x8f0, local_0x920, local_0x960, local_0x9a0, local_0xa20, local_0xa28, local_0xa30, local_0xa38, local_0xa40, local_0xa50, local_0xa60, local_0xa68;
    DYVal local_0xa70, local_0xa88, local_0xaa0, local_0xab0, local_0xac0, local_0xb40, local_0xb58, local_0xb70, local_0xbf0, local_0xc10, local_0xc30, local_0xcb0;
    DYVal local_0xcc0, local_0xcd0, local_0xd50, local_0xdd0;
    DYVal stack_chk_guard, v0, v1, v10, v2, v3, v30, v4, v5, v8, v9, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(setInteractionVC:), interactionVC);
    if (!interactionVC) goto label_0x4a0398;
    r2 = DYMsg(interactionVC, @selector(isViewLoaded));
    if (!r2) goto label_0x4a0398;
    r3 = DYMsg(interactionVC, @selector(view));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, v30, interactionVC, force);
    r6 = DYMsg(r3, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, v30, interactionVC, force);
    if (d8 > 100) goto label_0x4a0390;
    r8 = DYMsg(self, @selector(isHidden));
    if (r8 == interactionVC) goto label_0x49a960;
    r9 = DYMsg(self, @selector(setHidden:), interactionVC);

label_0x49a960: ;
    if ((self & 1)) goto label_0x4a0390;
    r10 = DYMsg(self, @selector(currentAwemeModel));
    if (!r10) goto label_0x49a990;
    (*DYVal(0x890eb8)) = /* weak */ r10;
    goto label_0x49a994;

label_0x49a990: ;

label_0x49a994: ;
    r11 = hook_or_fn_0x494254(0, @"author");
    r12 = hook_or_fn_0x494254(0, @"statistics");
    r13 = hook_or_fn_0x494254(0, @"itemID");
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x49aa2c;
    r16 = hook_or_fn_0x494254(r10, @"itemID");
    goto label_0x49aa34;
    r17 = DYMsg(self, @selector(nativeLikeBtn));
    if (!r17) goto label_0x49aa7c;
    r18 = DYMsg(self, @selector(nativeLikeBtn));
    r19 = hook_or_fn_0x4946e4(r18, &local_0x8ef);

label_0x49aa7c: ;
    r20 = DYMsg(self, @selector(nativeFavBtn));
    if (((r20 == 0) & 1)) goto label_0x49aabc;
    r21 = DYMsg(self, @selector(nativeFavBtn));
    r22 = hook_or_fn_0x4946e4(r21, &local_0x8ee);

label_0x49aabc: ;
    r23 = hook_or_fn_0x494254(r10, @"userDigged");
    if (!r23) goto label_0x49ab04;
    r24 = DYCallSDK(objc_opt_respondsToSelector, r23, @selector(boolValue));
    if (!(r24 & 1)) goto label_0x49ab04;
    r25 = DYMsg(r23, @selector(boolValue));
    goto label_0x49ab0c;

label_0x49ab04: ;

label_0x49ab0c: ;
    if (!(0 & 1)) goto label_0x49ab20;
    goto label_0x49ab44;

label_0x49ab20: ;
    r26 = hook_or_fn_0x494254(r10, @"userCollected");
    r27 = DYMsg(r26, @selector(boolValue));

label_0x49ab44: ;
    r28 = hook_or_fn_0x494254(r11, @"followStatus");
    r29 = DYMsg(r28, @selector(integerValue));
    r30 = DYMsg(@"", @selector(length));
    if (!r30) goto label_0x49ab84;
    r31 = hook_or_fn_0x444e6c(@"", @"followStatus");
    goto label_0x49ab88;

label_0x49ab84: ;

label_0x49ab88: ;
    r32 = hook_or_fn_0x45bd14();
    r33 = hook_or_fn_0x45c054(r32);
    r34 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r35 = DYMsg(r34, @selector(boolForKey:), @"DYInsXStyleHideHandle");
    r36 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r37 = DYMsg(r36, @selector(boolForKey:), @"DYInsXStyleHideFollow");
    r38 = DYMsg(self, @selector(nativeDanmakuView));
    r39 = hook_or_fn_0x45e5c0(r38, @"DYInsXStyleHideFollow");
    if ((((r38 != 0) ? r39 : (0 + 1)) & 1)) goto label_0x49ac70;
    r40 = DYMsg(r38, @selector(isHidden));
    if ((r40 & 1)) goto label_0x49ac70;
    r41 = DYMsg(r38, @selector(alpha));
    if (d0 <= 0.05) goto label_0x49ac70;
    r42 = DYMsg(r38, @selector(superview));
    if (!r42) goto label_0x49b110;
    r43 = DYMsg(r38, @selector(superview));
    r44 = DYMsg(r43, @selector(isHidden));
    if (!(r44 & 1)) goto label_0x49b110;
    goto label_0x49b154;

label_0x49ac70: ;

label_0x49ac74: ;
    r45 = hook_or_fn_0x45d294();
    r46 = hook_or_fn_0x45d250(r45);
    r47 = DYMsg(self, @selector(window));
    if (!r47) goto label_0x49acb0;
    r48 = DYMsg(r47, @selector(bounds));
    r49 = DYCallSDK(CGRectGetHeight, r48);

label_0x49acb0: ;

label_0x49acf8: ;
    if (0 > 7) goto label_0x49b17c;
    if (!v0) goto label_0x49b17c;
    r50 = DYMsg(v0, @selector(class));
    r51 = DYCallSDK(NSStringFromClass, r50);
    r52 = DYMsg(r51, @selector(containsString:), @"AwemeDetail");
    if ((r52 & 1)) goto label_0x49ad90;
    r53 = DYMsg(r51, @selector(containsString:), @"IMDetail");
    if ((r53 & 1)) goto label_0x49ad90;
    r54 = DYMsg(r51, @selector(containsString:), @"DetailTableViewController");
    if ((r54 & 1)) goto label_0x49ad90;
    r55 = DYMsg(r51, @selector(containsString:), @"SearchDetail");
    if ((r55 & 1)) goto label_0x49ad90;
    r56 = DYMsg(r51, @selector(isEqualToString:), @"AWEFeedTableViewController");
    if ((r56 & 1)) goto label_0x49b108;
    r57 = DYMsg(r51, @selector(isEqualToString:), @"AWENormalModeTabBarController");
    if ((r57 & 1)) goto label_0x49b108;
    r58 = DYMsg(v0, @selector(parentViewController));
    goto label_0x49acf8;

label_0x49ad90: ;
    r59 = DYMsg(interactionVC, @selector(view));
    r60 = DYMsg(r59, @selector(superview));

label_0x49adf0: ;
    if (0 > 11) goto label_0x49aefc;
    if (!v0) goto label_0x49aefc;
    r61 = DYMsg(v0, @selector(subviews));
    r62 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x960, &local_0xdd0, 16);
    if (!r62) goto label_0x49aec8;

label_0x49ae30: ;

label_0x49ae34: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x49ae44;
    r63 = DYCallSDK(objc_enumerationMutation, r61);

label_0x49ae44: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView")) goto label_0x49ae5c;
    r64 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"));
    if ((r64 & 1)) goto label_0x49ae7c;
    r65 = DYMsg(v8[0], @selector(class));
    r66 = DYCallSDK(NSStringFromClass, r65, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"));
    r67 = DYMsg(r66, @selector(containsString:), @"CommentInputBackground");
    if (!r67) goto label_0x49aeb0;
    r68 = DYMsg(v8[0], @selector(isHidden));
    if ((r68 & 1)) goto label_0x49aeb0;
    r69 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d10) goto label_0x49aeb0;
    r70 = DYMsg(v8[0], @selector(bounds));
    r71 = DYCallSDK(CGRectGetHeight, r70, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if (d0 <= d8) goto label_0x49aeb0;
    r72 = DYMsg(v8[0], @selector(bounds));
    r73 = DYCallSDK(CGRectGetHeight, r72, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if ((0 + 1) < r62) goto label_0x49ae34;
    r74 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x960, &local_0xdd0, 16);
    if (r74) goto label_0x49ae30;
    if (d15 > 0.0) goto label_0x49aef8;
    r75 = DYMsg(v0, @selector(superview));
    goto label_0x49adf0;

label_0x49aef8: ;

label_0x49aefc: ;
    if (d15 > 0.0) goto label_0x49b050;

label_0x49af20: ;
    if (w8 > 4) goto label_0x49b048;
    if (!v0) goto label_0x49b048;
    r76 = DYMsg(v0, @selector(isViewLoaded));
    if (!r76) goto label_0x49b01c;
    r77 = DYMsg(v0, @selector(view));
    r78 = DYMsg(r77, @selector(subviews));
    r79 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x920, &local_0xd50, 16);
    if (!r79) goto label_0x49b018;

label_0x49af80: ;

label_0x49af84: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x49af94;
    r80 = DYCallSDK(objc_enumerationMutation, r78);

label_0x49af94: ;
    if (!DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView")) goto label_0x49afac;
    r81 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"));
    if ((r81 & 1)) goto label_0x49afcc;
    r82 = DYMsg(v8[0], @selector(class));
    r83 = DYCallSDK(NSStringFromClass, r82, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"));
    r84 = DYMsg(r83, @selector(containsString:), @"CommentInputBackground");
    if (!r84) goto label_0x49b000;
    r85 = DYMsg(v8[0], @selector(isHidden));
    if ((r85 & 1)) goto label_0x49b000;
    r86 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d10) goto label_0x49b000;
    r87 = DYMsg(v8[0], @selector(bounds));
    r88 = DYCallSDK(CGRectGetHeight, r87, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if (d0 <= d8) goto label_0x49b000;
    r89 = DYMsg(v8[0], @selector(bounds));
    r90 = DYCallSDK(CGRectGetHeight, r89, DYCallSDK(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if ((0 + 1) < r79) goto label_0x49af84;
    r91 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x920, &local_0xd50, 16);
    if (r91) goto label_0x49af80;

label_0x49b01c: ;
    if (d15 > 0.0) goto label_0x49b048;
    r92 = DYMsg(v0, @selector(parentViewController));
    goto label_0x49af20;

label_0x49b048: ;

label_0x49b050: ;
    if (d15 > 0.0) goto label_0x49b170;
    r93 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r94 = DYMsg(r93, @selector(boolForKey:), @"DYInsDetailHideBottomComment");
    if ((r94 & 1)) goto label_0x49b16c;
    r95 = DKPrefBool(@"DYInsHideChatVideoBottomBar", @"DYInsDetailHideBottomComment");
    if ((r95 & 1)) goto label_0x49b170;
    r96 = DYMsg(interactionVC, @selector(view));
    r97 = DYMsg(r96, @selector(window));
    if (!r97) goto label_0x49b160;
    r98 = DYMsg(interactionVC, @selector(view));
    r99 = DYMsg(r98, @selector(window));
    r100 = DYMsg(r99, @selector(safeAreaInsets));
    goto label_0x49b168;

label_0x49b108: ;
    goto label_0x49b174;

label_0x49b110: ;
    r101 = DYMsg(r38, @selector(bounds));
    r102 = DYCallSDK(CGRectGetWidth, r101);
    if (d0 >= 12) goto label_0x49b130;
    if (0) goto label_0x49b154;
    goto label_0x49b158;

label_0x49b130: ;
    r103 = DYMsg(r38, @selector(bounds));
    r104 = DYCallSDK(CGRectGetHeight, r103);
    if (((0 == 0) & 1)) goto label_0x49b158;
    goto label_0x49ac74;

label_0x49b160: ;

label_0x49b170: ;

label_0x49b17c: ;
    if (!r3) goto label_0x49b1b8;
    r105 = DYMsg(r3, @selector(bounds));
    r106 = DYCallSDK(CGRectGetHeight, r105);
    if (d10 <= 300) goto label_0x49b1c0;

label_0x49b1b8: ;
    goto label_0x49b34c;

label_0x49b1c0: ;
    *(&local_0x8f0 + 0x28) = /* weak */ 0;
    (*DYVal(0x4a1478)) = /* weak */ &local_0xd50;
    r107 = DYMsg(r3, @selector(subviews));
    r108 = DYMsg(r107, @selector(countByEnumeratingWithState:objects:count:), &local_0x960, &local_0xdd0, 16);
    if (!r108) goto label_0x49b308;

label_0x49b2c8: ;

label_0x49b2cc: ;
    if ((*DYVal(v8)) == g_data_0x4a1450) goto label_0x49b2dc;
    r109 = DYCallSDK(objc_enumerationMutation, r107);

label_0x49b2dc: ;
    r110 = (DYVal(&local_0xd50[0x10]))(&local_0xd50, v8[0], 0);
    if ((0 + 1) < r108) goto label_0x49b2cc;
    r111 = DYMsg(r107, @selector(countByEnumeratingWithState:objects:count:), &local_0x960, &local_0xdd0, 16);
    if (r111) goto label_0x49b2c8;
    r112 = __Block_object_dispose(&local_0x8f0, 8, &local_0x960, &local_0xdd0);
    r113 = __Block_object_dispose(&local_0x920, 8, &local_0x960, &local_0xdd0);
    r114 = hook_or_fn_0x494254(r12, @"commentCount", &local_0x960, &local_0xdd0);
    r115 = DYMsg(r114, @selector(longLongValue));
    r116 = hook_or_fn_0x494254(r12, @"shareCount", &local_0x960, &local_0xdd0);
    r117 = DYMsg(r116, @selector(longLongValue));
    r118 = hook_or_fn_0x494254(r12, @"diggCount", &local_0x960, &local_0xdd0);
    r119 = DYMsg(r118, @selector(longLongValue));
    r120 = hook_or_fn_0x494254(r12, @"collectCount", &local_0x960, &local_0xdd0);
    r121 = DYMsg(r120, @selector(longLongValue));
    if (r121 > 0) goto label_0x49b410;
    r122 = hook_or_fn_0x494254(r12, @"favoriteCount", &local_0x960, &local_0xdd0);
    r123 = DYMsg(r122, @selector(longLongValue));

label_0x49b410: ;
    r124 = DYMsg(self, @selector(nativeCommentBtn));
    r125 = DYMsg(self, @selector(countTextFromNativeButton:fallbackCount:), r124, r115);
    r126 = DYMsg(self, @selector(nativeShareBtn));
    r127 = DYMsg(self, @selector(countTextFromNativeButton:fallbackCount:), r126, r117);
    r128 = DYMsg(self, @selector(nativeLikeBtn));
    r129 = DYMsg(self, @selector(countTextFromNativeButton:fallbackCount:), r128, r119);
    r130 = DYMsg(self, @selector(nativeFavBtn));
    r131 = DYMsg(self, @selector(countTextFromNativeButton:fallbackCount:), r130, r123);
    r132 = hook_or_fn_0x494254(r10, @"descriptionString", r130, r123);
    r133 = DYMsg(objc_getClass("NSString"), @selector(class));
    r134 = DYCallSDK(objc_opt_isKindOfClass, r132, r133, r130, r123);
    if (!(r134 & 1)) goto label_0x49b524;
    r135 = hook_or_fn_0x494254(r10, @"descriptionString", r130, r123);
    goto label_0x49b528;

label_0x49b524: ;
    r136 = DYMsg(0, @selector(length));
    if (!r136) goto label_0x49b53c;
    goto label_0x49b5ac;

label_0x49b53c: ;
    r137 = hook_or_fn_0x494254(r10, @"desc");
    r138 = DYMsg(objc_getClass("NSString"), @selector(class));
    r139 = DYCallSDK(objc_opt_isKindOfClass, r137, r138);
    if (!(r139 & 1)) goto label_0x49b58c;
    r140 = hook_or_fn_0x494254(r10, @"desc");
    goto label_0x49b594;

label_0x49b58c: ;

label_0x49b594: ;
    if (!(r139 & 1)) goto label_0x49b5a8;
    r141 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r142 = DYMsg(v0, @selector(stringByTrimmingCharactersInSet:), r141);
    r143 = DYMsg(v0, @selector(length));
    if (!r143) goto label_0x49b60c;
    r144 = DYMsg(r142, @selector(length));
    if (!r144) goto label_0x49b60c;
    r145 = DYMsg(v0, @selector(rangeOfString:), r142);
    goto label_0x49b610;

label_0x49b60c: ;

label_0x49b610: ;
    r146 = DYMsg(self, @selector(boundAwemeID));
    r147 = DYMsg(@"", @selector(isEqualToString:), r146);
    if ((r147 & 1)) goto label_0x49b640;
    r148 = DYMsg(self, @selector(setCaptionExpanded:), 0);

label_0x49b640: ;
    r149 = hook_or_fn_0x45c8b4(1);
    if (!r149) goto label_0x49b66c;
    goto label_0x49b69c;

label_0x49b66c: ;
    r150 = DYMsg(v8[0xbb0], @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r151 = DYMsg(r150, @selector(getRed:green:blue:alpha:), &local_0x8f0, &local_0x8e0, &local_0x8d8, &local_0x8d0);
    r152 = DYMsg(self, @selector(nativePoiAnchorView));
    if (!r152) goto label_0x49b75c;
    r153 = DYMsg(r152, @selector(superview));
    if (!r153) goto label_0x49b758;
    r154 = DYMsg(r152, @selector(isHidden));
    if ((r154 & 1)) goto label_0x49b758;
    r155 = DYMsg(r152, @selector(alpha));
    if (0.45 <= 0.05) goto label_0x49b758;
    r156 = DYMsg(r152, @selector(bounds));
    r157 = DYCallSDK(CGRectGetHeight, r156, &local_0x8f0, &local_0x8e0);
    if (0.0 < 12) goto label_0x49b75c;
    r158 = DYMsg(r152, @selector(transform));
    r159 = DYCallSDK(CGAffineTransformIsIdentity, &local_0xdd0, &local_0x8f0, &local_0x8e0);
    goto label_0x49b760;

label_0x49b75c: ;

label_0x49b760: ;
    r160 = DYMsg(self, @selector(nativeRiskText));
    r161 = DYMsg(r160, @selector(length));
    if (!r161) goto label_0x49b79c;
    r162 = DYMsg(self, @selector(nativeRiskText));
    goto label_0x49b7a4;

label_0x49b7a4: ;
    r163 = DYMsg(@"", @selector(length));
    if ((((r163 == 0) ? r10 : (0 + 1)) & 1)) goto label_0x49b918;
    r164 = hook_or_fn_0x494254(r10, @"riskInfos");
    r165 = hook_or_fn_0x494254(r164, @"content");
    r166 = DYMsg(objc_getClass("NSString"), @selector(class));
    r167 = DYCallSDK(objc_opt_isKindOfClass, r165, r166);
    if (!(r167 & 1)) goto label_0x49b830;
    r168 = hook_or_fn_0x494254(r164, @"content");
    goto label_0x49b838;

label_0x49b830: ;
    r169 = DYMsg(@"", @selector(length));
    if (!r169) goto label_0x49b84c;
    goto label_0x49b8d8;

label_0x49b84c: ;
    r170 = hook_or_fn_0x494254(r10, @"aigcInfo");
    r171 = hook_or_fn_0x494254(r170, @"noticeText");
    r172 = DYMsg(objc_getClass("NSString"), @selector(class));
    r173 = DYCallSDK(objc_opt_isKindOfClass, r171, r172);
    if (!(r173 & 1)) goto label_0x49b8b8;
    r174 = hook_or_fn_0x494254(r170, @"noticeText");
    goto label_0x49b8c0;

label_0x49b8b8: ;
    if (!(r173 & 1)) goto label_0x49b8d0;
    r175 = DYMsg(@"", @selector(length));
    if (!r175) goto label_0x49b910;
    r176 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r177 = DYMsg(@"", @selector(stringByTrimmingCharactersInSet:), r176);

label_0x49b918: ;
    r178 = hook_or_fn_0x45cd30();
    r179 = DYMsg(r177, @selector(length));
    if (!r179) goto label_0x49b964;
    r180 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%d:%@");
    goto label_0x49b968;

label_0x49b964: ;
    r181 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r182 = DYMsg(r181, @selector(boolForKey:), @"DYInsDanmakuIconGlassClear");
    if (!(r182 & 1)) goto label_0x49b998;
    goto label_0x49b9ac;

label_0x49b998: ;
    r183 = DYMsg(r181, @selector(boolForKey:), @"DYInsDanmakuIconGlass");

label_0x49b9ac: ;
    r184 = DYMsg(r181, @selector(integerForKey:), @"DYInsStyleFeedDateColorMode");
    r185 = DYMsg(r181, @selector(stringForKey:), @"DYInsStyleFeedDateColor1Hex");
    r186 = DYMsg(r181, @selector(stringForKey:), @"DYInsStyleFeedDateColor2Hex");
    r187 = DYMsg(r181, @selector(stringForKey:), @"DYInsStyleFeedDatePartColors");
    r188 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld|%@|%@|%@|dmg:%ld");
    r189 = DYMsg(self, @selector(captionExpanded));
    r190 = hook_or_fn_0x4a15dc(r189, @"%ld|%@|%@|%@|dmg:%ld");
    r191 = hook_or_fn_0x454bc8(r190, @"%ld|%@|%@|%@|dmg:%ld");
    r192 = hook_or_fn_0x4574a4(r191, @"%ld|%@|%@|%@|dmg:%ld");
    r193 = hook_or_fn_0x45b3a4(r192, @"%ld|%@|%@|%@|dmg:%ld");
    r194 = hook_or_fn_0x45a55c(r193, @"%ld|%@|%@|%@|dmg:%ld");
    r195 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%.0fx%.0.0f|exp%d|%d%d%d%d|g%ld|m%ld|sr%d|dc%.0.0f|art%.0.0f|anc%.0f_%d|hh%d|hf%d|hb%d|dm%d|dp%ld|dnf%d|sc%d|fmt%@|dc:%@|rk:%@|%@/%@/%@/%@|%d%d|%.2.0f,%.2.0f,%.2.0f|%llu_%llu");
    r196 = DYMsg(self, @selector(window));
    if (!r196) goto label_0x49bbbc;
    if (!(r37 & 1)) goto label_0x49bbc4;
    if (r33 != 2) goto label_0x49bc08;

label_0x49bbbc: ;
    goto label_0x49bc58;

label_0x49bbc4: ;
    r197 = DYMsg(self, @selector(followGlassReady));
    if (!r197) goto label_0x49bc44;
    r198 = DYMsg(self, @selector(followGlass));
    r199 = DYMsg(r198, @selector(effect));
    if (!r199) goto label_0x49bc4c;
    if (r33 != 2) goto label_0x49bc08;
    goto label_0x49bc50;

label_0x49bc08: ;
    r200 = DYMsg(self, @selector(musicDiscGlass));
    r201 = DYMsg(r200, @selector(effect));
    if (!(r37 & 1)) goto label_0x49bc50;
    goto label_0x49bc58;

label_0x49bc44: ;
    goto label_0x49bc58;

label_0x49bc4c: ;
    if (!(force & 1)) goto label_0x49bcbc;
    r202 = DYMsg(self, @selector(lastLayoutSig));
    r203 = DYMsg(r195, @selector(isEqualToString:), r202);
    if (!(r203 & 1)) goto label_0x49bcb8;
    r204 = DYMsg(self, @selector(frame));
    r205 = DYMsg(r3, @selector(bounds));
    r206 = DYCallSDK(CGRectEqualToRect, r205, r202);
    if (!(r206 & 1)) goto label_0x49bcbc;
    goto label_0x4a0338;

label_0x49bcbc: ;
    r207 = DYMsg(self, @selector(setLastLayoutSig:), r195);
    r208 = DYMsg(self, @selector(setRawCaptionText:), r142);
    r209 = DYMsg(self, @selector(frame));
    r210 = DYMsg(r3, @selector(bounds));
    r211 = DYCallSDK(CGRectEqualToRect, r210, r142);
    if ((r211 & 1)) goto label_0x49bd00;
    r212 = DYMsg(r3, @selector(bounds));
    r213 = DYMsg(self, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x49bd00: ;
    r214 = DYMsg(self, @selector(setBoundAwemeID:), @"");
    r215 = hook_or_fn_0x494254(r11, @"userID", @"");
    r216 = DYMsg(objc_getClass("NSString"), @selector(class));
    r217 = DYCallSDK(objc_opt_isKindOfClass, r215, r216, @"");
    if (!(r217 & 1)) goto label_0x49bd5c;
    r218 = hook_or_fn_0x494254(r11, @"userID", @"");
    goto label_0x49bd64;

label_0x49bd5c: ;

label_0x49bd64: ;
    r219 = DYMsg(self, @selector(setBoundAuthorID:), @"");
    if (!(r217 & 1)) goto label_0x49bd78;
    r220 = hook_or_fn_0x494254(r11, @"secUid", @"");
    r221 = DYMsg(objc_getClass("NSString"), @selector(class));
    r222 = DYCallSDK(objc_opt_isKindOfClass, r220, r221, @"");
    if (!(r222 & 1)) goto label_0x49bdcc;
    r223 = hook_or_fn_0x494254(r11, @"secUid", @"");
    goto label_0x49bdd4;

label_0x49bdcc: ;

label_0x49bdd4: ;
    r224 = DYMsg(self, @selector(setBoundAuthorSecUID:), @"");
    if (!(r222 & 1)) goto label_0x49bde8;

label_0x49bde8: ;
    r225 = DYMsg(self, @selector(setIsDigged:), v2);
    r226 = DYMsg(self, @selector(setIsCollected:), r27);
    r227 = DYMsg(self, @selector(setIsFollowed:), (r29 > 0));
    r228 = DYMsg(self, @selector(setIsReposted:), 0);
    r229 = hook_or_fn_0x494254(r11, @"nickname", 0);
    r230 = DYMsg(objc_getClass("NSString"), @selector(class));
    r231 = DYCallSDK(objc_opt_isKindOfClass, r229, r230, 0);
    if (!(r231 & 1)) goto label_0x49be7c;
    r232 = hook_or_fn_0x494254(r11, @"nickname", 0);
    goto label_0x49be84;
    r233 = DYMsg(@"", @selector(length));
    if (r233) goto label_0x49bea4;

label_0x49bea4: ;
    r234 = DYMsg(self, @selector(nicknameBtn));
    r235 = DYMsg(r234, @selector(titleForState:), 0);
    r236 = DYMsg(r235, @selector(isEqualToString:), @"抖音用户");
    if ((r236 & 1)) goto label_0x49befc;
    r237 = DYMsg(self, @selector(nicknameBtn));
    r238 = DYMsg(r237, @selector(setTitle:forState:), @"抖音用户", 0);

label_0x49befc: ;
    r239 = DYMsg(self, @selector(nicknameBtn));
    r240 = hook_or_fn_0x394ed4(r239);
    if (!r240) goto label_0x49bf30;
    goto label_0x49bf68;

label_0x49bf30: ;
    r241 = hook_or_fn_0x394ea0();
    if (!r241) goto label_0x49bf50;
    goto label_0x49bf68;
    r242 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));

label_0x49bf68: ;
    r243 = DYMsg(r239, @selector(setTitleColor:forState:), r242, 0);
    if (!1) goto label_0x49bf78;

label_0x49bf78: ;
    if (r240) goto label_0x49bf80;
    r244 = hook_or_fn_0x494254(r11, @"customVerify");
    r245 = DYMsg(objc_getClass("NSString"), @selector(class));
    r246 = DYCallSDK(objc_opt_isKindOfClass, r244, r245);
    if (!(r246 & 1)) goto label_0x49bfe0;
    r247 = hook_or_fn_0x494254(r11, @"customVerify");
    goto label_0x49bfe8;
    r248 = hook_or_fn_0x494254(r11, @"enterpriseVerifyReason");
    r249 = DYMsg(objc_getClass("NSString"), @selector(class));
    r250 = DYCallSDK(objc_opt_isKindOfClass, r248, r249);
    if (!(r250 & 1)) goto label_0x49c044;
    r251 = hook_or_fn_0x494254(r11, @"enterpriseVerifyReason");
    goto label_0x49c04c;
    r252 = hook_or_fn_0x494254(r11, @"verificationType");
    r253 = DYMsg(r252, @selector(integerValue));
    r254 = DYMsg(@"", @selector(length));
    if (!r254) goto label_0x49c084;
    goto label_0x49c094;
    r255 = DYMsg(@"", @selector(length));
    r256 = hook_or_fn_0x4a1618(@"verified", @"verificationType");
    r257 = hook_or_fn_0x4a1678(r256, @"verificationType");
    r258 = DYMsg(self, @selector(verifiedBadgeIV));
    r259 = DYMsg(r258, @selector(setImage:), r257);
    r260 = DYMsg(self, @selector(verifiedBadgeIV));
    r261 = DYMsg(r260, @selector(setContentMode:), ((r256 == 0) ? 1 : (1 + 1)));
    r262 = DYMsg(self, @selector(verifiedBadgeIV));
    r263 = DYMsg(r262, @selector(setClipsToBounds:), r256);
    r264 = DYMsg(self, @selector(verifiedBadgeIV));
    r265 = DYMsg(r264, @selector(layer));
    r266 = DYMsg(r265, @selector(setCornerRadius:), 0.0);
    if (!(r255 > 0)) goto label_0x49c15c;
    r267 = hook_or_fn_0x4a15dc(r264, @"verificationType", r256);
    goto label_0x49c160;

label_0x49c15c: ;

label_0x49c160: ;
    r268 = DYMsg(self, @selector(verifiedBadgeIV));
    r269 = DYMsg(r268, @selector(setHidden:), 1);
    r270 = DYMsg(@[@"uniqueIDForShow", @"customID", @"uniqueID", @"displayID", @"shortID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x890, &local_0xcd0, 16);
    if (!r270) goto label_0x49c288;

label_0x49c1c4: ;

label_0x49c1c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x49c1d8;
    r271 = DYCallSDK(objc_enumerationMutation, @[@"uniqueIDForShow", @"customID", @"uniqueID", @"displayID", @"shortID"]);

label_0x49c1d8: ;
    r272 = hook_or_fn_0x494254(r11, v8[0]);
    r273 = DYMsg(objc_getClass("NSString"), @selector(class));
    r274 = DYCallSDK(objc_opt_isKindOfClass, r272, r273);
    if (!(r274 & 1)) goto label_0x49c24c;
    r275 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r276 = DYMsg(r272, @selector(stringByTrimmingCharactersInSet:), r275);
    r277 = DYMsg(r276, @selector(length));
    if (!r277) goto label_0x49c248;
    r278 = DYMsg(r276, @selector(isEqualToString:), @"0");
    if (!r278) goto label_0x49c274;
    if ((0 + 1) < r270) goto label_0x49c1c8;
    r279 = DYMsg(@[@"uniqueIDForShow", @"customID", @"uniqueID", @"displayID", @"shortID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x890, &local_0xcd0, 16);
    if (r279) goto label_0x49c1c4;
    goto label_0x49c28c;

label_0x49c274: ;
    goto label_0x49c28c;

label_0x49c288: ;

label_0x49c28c: ;
    r280 = hook_or_fn_0x494254(r10, @"createTime");
    r281 = DYMsg(r280, @selector(longLongValue));
    r282 = hook_or_fn_0x494254(r10, @"ipAttribution");
    if (!r282) goto label_0x49c2d8;
    goto label_0x49c300;

label_0x49c2d8: ;
    r283 = hook_or_fn_0x494254(r10, @"ipLocation");
    if (r283) goto label_0x49c36c;
    if (!r11) goto label_0x49c36c;
    r284 = hook_or_fn_0x494254(r11, @"ipLocation");
    if (!r284) goto label_0x49c340;
    goto label_0x49c368;

label_0x49c340: ;
    r285 = hook_or_fn_0x494254(r11, @"ipAttribution");
    r286 = DYMsg(objc_getClass("NSString"), @selector(class));
    r287 = DYCallSDK(objc_opt_isKindOfClass, r285, r286);
    r288 = hook_or_fn_0x494254(r10, @"cityCode");
    if (!r288) goto label_0x49c3c0;
    goto label_0x49c3e8;

label_0x49c3c0: ;
    r289 = hook_or_fn_0x494254(r10, @"city");
    r290 = DYMsg(objc_getClass("NSString"), @selector(class));
    r291 = DYCallSDK(objc_opt_isKindOfClass, r289, r290);
    if (!(r291 & 1)) goto label_0x49c414;
    goto label_0x49c444;

label_0x49c414: ;
    r292 = DYCallSDK(objc_opt_respondsToSelector, r289, @selector(stringValue));
    if (!(r292 & 1)) goto label_0x49c440;
    r293 = DYMsg(r289, @selector(stringValue));
    goto label_0x49c444;

label_0x49c440: ;

label_0x49c444: ;
    r294 = hook_or_fn_0x494254(r10, @"region");
    if (!r294) goto label_0x49c470;
    goto label_0x49c498;

label_0x49c470: ;
    r295 = hook_or_fn_0x494254(r10, @"country");
    r296 = DYMsg(objc_getClass("NSString"), @selector(class));
    r297 = DYCallSDK(objc_opt_isKindOfClass, r295, r296);
    r298 = hook_or_fn_0x45d314(r281, r296, (((0 + 1) != r270) ? r295 : 0));
    if (!r45) goto label_0x49c514;
    r299 = DYMsg(r298, @selector(length));
    goto label_0x49c518;

label_0x49c514: ;

label_0x49c518: ;
    if (!g_data_0x88f108) goto label_0x49c534;
    goto label_0x49c584;

label_0x49c534: ;
    r300 = hook_or_fn_0x394ea0();
    if (!r300) goto label_0x49c554;
    goto label_0x49c580;
    r301 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r302 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r303 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xcc0, &local_0xcb0, 2);
    r304 = DYMsg(((r35 != 0) ? DYVal(@"" ) : DYVal(@"")), @selector(length));
    if (!r304) goto label_0x49c654;
    r305 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"@%@");
    r306 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r305, r303);
    if (!(0 & 1)) goto label_0x49c65c;
    goto label_0x49c694;

label_0x49c654: ;
    if ((0 & 1)) goto label_0x49c694;

label_0x49c65c: ;
    r307 = DYMsg(r298, @selector(length));
    if (!r307) goto label_0x49c694;
    r308 = hook_or_fn_0x45e488(r298, r302, r301);
    goto label_0x49c698;

label_0x49c694: ;

label_0x49c698: ;
    r309 = DYMsg(self, @selector(handleLabel));
    r310 = DYMsg(r309, @selector(setNumberOfLines:), 1);
    r311 = DYMsg(self, @selector(handleLabel));
    r312 = DYMsg(r311, @selector(setMinimumScaleFactor:), 1);
    r313 = DYMsg(self, @selector(handleLabel));
    r314 = DYMsg(r313, @selector(setAllowsDefaultTighteningForTruncation:), 1);
    r315 = DYMsg(self, @selector(handleLabel));
    r316 = DYMsg(r315, @selector(setAttributedText:), 0);
    r317 = DYMsg(0, @selector(length));
    r318 = DYMsg(self, @selector(handleLabel));
    r319 = DYMsg(r318, @selector(setHidden:), (r317 == 0));
    r320 = DYMsg(self, @selector(handleLabel));
    r321 = DYMsg(r320, @selector(setTransform:), &local_0xdd0);
    r322 = DYMsg(self, @selector(handleLabel));
    r323 = DYMsg(r322, @selector(setAlpha:), 1);
    r324 = DYMsg(self, @selector(dateInlineLabel));
    r325 = DYMsg(r324, @selector(setNumberOfLines:), 1);
    r326 = DYMsg(self, @selector(dateInlineLabel));
    r327 = DYMsg(r326, @selector(setAdjustsFontSizeToFitWidth:), 0);
    r328 = DYMsg(self, @selector(dateInlineLabel));
    r329 = DYMsg(r328, @selector(setMinimumScaleFactor:), 0);
    r330 = DYMsg(self, @selector(dateInlineLabel));
    r331 = DYMsg(r330, @selector(setAttributedText:), 0);
    r332 = DYMsg(0, @selector(length));
    r333 = DYMsg(self, @selector(dateInlineLabel));
    r334 = DYMsg(r333, @selector(setHidden:), (r332 == 0));
    r335 = DYMsg(self, @selector(dateInlineLabel));
    r336 = DYMsg(r335, @selector(setTransform:), &local_0xdd0);
    r337 = DYMsg(self, @selector(dateInlineLabel));
    r338 = DYMsg(r337, @selector(setAlpha:), 1);
    if (!0) goto label_0x49c8f0;
    r339 = DYMsg(self, @selector(dateBottomLabel));
    r340 = DYMsg(r339, @selector(font));
    r341 = DYMsg(self, @selector(dateBottomLabel));
    r342 = DYMsg(r341, @selector(textColor));
    r343 = hook_or_fn_0x45e488(r298, r340, r342);
    goto label_0x49c8f4;

label_0x49c8f0: ;

label_0x49c8f4: ;
    r344 = DYMsg(self, @selector(dateBottomLabel));
    r345 = DYMsg(r344, @selector(setAttributedText:), 0);
    if (!0) goto label_0x49c928;
    r346 = DYMsg(self, @selector(dateBottomLabel));
    r347 = DYMsg(r346, @selector(setTransform:), &local_0xdd0);
    r348 = DYMsg(self, @selector(dateBottomLabel));
    r349 = DYMsg(r348, @selector(setAlpha:), 1);
    r350 = DYMsg(self, @selector(dateBottomLabel));
    r351 = DYMsg(r350, @selector(setHidden:), &local_0xdd0);
    r352 = DYMsg(self, @selector(dateFollowLabel));
    r353 = DYMsg(r352, @selector(setText:), @"");
    r354 = DYMsg(self, @selector(dateFollowLabel));
    r355 = DYMsg(r354, @selector(setHidden:), 1);
    r356 = DYMsg(self, @selector(updateFollowPillAppearanceAnimated:), 0);
    r357 = hook_or_fn_0x494254(r11, @"roomID", 0);
    r358 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r359 = DYCallSDK(objc_opt_isKindOfClass, r357, r358, 0);
    if ((r359 & 1)) goto label_0x49ca34;
    r360 = DYMsg(objc_getClass("NSString"), @selector(class));
    r361 = DYCallSDK(objc_opt_isKindOfClass, r357, r360, 0);
    if (!(r361 & 1)) goto label_0x49ca54;

label_0x49ca34: ;
    r362 = DYMsg(r357, @selector(longLongValue));
    if (r362 <= 0) goto label_0x49ca58;

label_0x49ca4c: ;
    goto label_0x49ca8c;

label_0x49ca54: ;

label_0x49ca58: ;
    r363 = hook_or_fn_0x494254(r11, @"userLiveStatus");
    r364 = DYMsg(r363, @selector(integerValue));
    if (r364 <= 0) goto label_0x49cd10;

label_0x49ca8c: ;
    r365 = DYMsg(self, @selector(setBoundAuthorModel:), r11);
    if (!0) goto label_0x49cac4;
    r366 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    goto label_0x49cac8;

label_0x49cac4: ;

label_0x49cac8: ;
    r367 = DYMsg(self, @selector(setBoundLiveRoomID:), v8);
    if (!0) goto label_0x49cadc;

label_0x49cadc: ;
    r368 = DYMsg(self, @selector(setBoundIsLive:), (r364 > 0));
    r369 = DYMsg(self, @selector(setBoundHasStory:), 0);
    r370 = DYMsg(self, @selector(applyXAvatarRingState));
    r371 = hook_or_fn_0x494254(r11, @"avatarThumb", 0);
    r372 = hook_or_fn_0x4942d0(r371, @"avatarThumb", 0);
    if (!r372) goto label_0x49cb38;
    goto label_0x49cb74;

label_0x49cb38: ;
    r373 = hook_or_fn_0x494254(r11, @"avatarMedium");
    r374 = hook_or_fn_0x4942d0(r373, @"avatarMedium");
    r375 = DYMsg(r374, @selector(length));
    if (!r375) goto label_0x49cc6c;
    r376 = DYMsg(self, @selector(loadedAvatarURL));
    r377 = DYMsg(r374, @selector(isEqualToString:), r376);
    if ((r377 & 1)) goto label_0x49cc6c;
    r378 = DYMsg(self, @selector(setLoadedAvatarURL:), r374);
    r379 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r374);
    if (!r379) goto label_0x49cc68;
    *&local_0xdd0 = /* weak */ self;
    r380 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r381 = DYMsg(r380, @selector(dataTaskWithURL:completionHandler:), r379, &local_0x7d0);
    r382 = DYMsg(r381, @selector(resume));

label_0x49cc6c: ;
    r383 = hook_or_fn_0x4a1798();
    r384 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r385 = hook_or_fn_0x492c94(@"comment", 5);
    if (r385) goto label_0x49ce20;
    if (r383 != 1) goto label_0x49cde0;
    r386 = hook_or_fn_0x41b9b8(1, 0, 5);
    if (!r386) goto label_0x49cdd8;
    r387 = DYMsg(r386, @selector(imageWithRenderingMode:), 1);
    if (!r387) goto label_0x49cde0;
    goto label_0x49ce20;

label_0x49cd10: ;
    r388 = hook_or_fn_0x494254(r11, @"isLiving");
    r389 = DYMsg(r388, @selector(boolValue));
    if (!(r389 & 1)) goto label_0x49cd44;
    goto label_0x49ca4c;

label_0x49cd44: ;
    r390 = DYMsg(self, @selector(nativeAvatarElement));
    if (((r390 == 0) & 1)) goto label_0x4a03bc;
    r391 = DYMsg(self, @selector(nativeAvatarElement));
    r392 = hook_or_fn_0x494254(r391, @"colorRingFacade");
    if (!r392) goto label_0x4a03b0;
    r393 = hook_or_fn_0x494254(r392, @"colorRingView");
    if (!r393) goto label_0x4a03b4;
    r394 = DYMsg(r393, @selector(isHidden));
    if ((r394 & 1)) goto label_0x4a03b4;
    r395 = DYMsg(r393, @selector(alpha));
    if (d0 <= 0.05) goto label_0x4a03b4;
    goto label_0x4a0408;
    r396 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r392 == 2) ? DYVal(@"bubble.left.fill" ) : DYVal(@"bubble.left")), r384);
    r397 = DYMsg(r396, @selector(imageWithRenderingMode:), 2);

label_0x49ce20: ;
    r398 = hook_or_fn_0x492c94(@"share");
    if (r398) goto label_0x49cee4;
    if (r392 != 1) goto label_0x49cea4;
    r399 = hook_or_fn_0x41b9b8(3, 0);
    if (!r399) goto label_0x49ce9c;
    r400 = DYMsg(r399, @selector(imageWithRenderingMode:), 1);
    if (!r400) goto label_0x49cea4;
    goto label_0x49cee4;
    r401 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r392 == 2) ? DYVal(@"paperplane.fill" ) : DYVal(@"square.and.arrow.up")), r384);
    r402 = DYMsg(r401, @selector(imageWithRenderingMode:), 2);

label_0x49cee4: ;
    r403 = DYMsg(self, @selector(commentPill));
    r404 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r405 = DYMsg(r403, @selector(configureIcon:tint:countText:iconOnly:glassMode:), r397, r404, r125, 0, r32);
    r406 = DYMsg(self, @selector(likePill));
    r407 = DYMsg(r406, @selector(configureIcon:tint:countText:iconOnly:glassMode:), 0, 0, r129, 0, r32);
    r408 = DYMsg(self, @selector(isDigged));
    if (!r408) goto label_0x49cf80;
    r409 = hook_or_fn_0x45ed8c(r408, 0, 0);
    if (!r409) goto label_0x49cf80;
    r410 = DYMsg(self, @selector(likedPresetIdx));
    goto label_0x49cf84;

label_0x49cf80: ;

label_0x49cf84: ;
    r411 = DYMsg(self, @selector(updateLikePillVisualWithPreset:), v2);
    r412 = DYMsg(self, @selector(favPill));
    r413 = DYMsg(r131, @selector(length));
    r414 = DYMsg(r412, @selector(configureIcon:tint:countText:iconOnly:glassMode:), 0, 0, r131, (r413 == 0), r32);
    r415 = DYMsg(self, @selector(updateFavPillVisual));
    r416 = DYMsg(self, @selector(sharePill));
    r417 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 0);
    r418 = DYMsg(r127, @selector(length));
    r419 = DYMsg(r416, @selector(configureIcon:tint:countText:iconOnly:glassMode:), r402, r417, r127, (r418 == 0), r32);
    r420 = DKPrefBool(@"DYInsXStyleHideActionComment", r402, r417);
    r421 = DYMsg(self, @selector(commentPill));
    r422 = DYMsg(r421, @selector(setHidden:), r420);
    r423 = DYMsg(self, @selector(repostPill));
    r424 = DYMsg(r423, @selector(setHidden:), 1);
    r425 = DKPrefBool(@"DYInsXStyleHideActionLike", 1, r417);
    r426 = DYMsg(self, @selector(likePill));
    r427 = DYMsg(r426, @selector(setHidden:), r425);
    r428 = DKPrefBool(@"DYInsXStyleHideActionFavorite", r425, r417);
    r429 = DYMsg(self, @selector(favPill));
    r430 = DYMsg(r429, @selector(setHidden:), r428);
    r431 = DKPrefBool(@"DYInsXStyleHideActionShare", r428, r417);
    r432 = DYMsg(self, @selector(sharePill));
    r433 = DYMsg(r432, @selector(setHidden:), r431);
    if (((r47 == 0) & 1)) goto label_0x49d0f0;
    r434 = DYMsg(r47, @selector(safeAreaInsets));
    goto label_0x49d0f4;

label_0x49d0f0: ;

label_0x49d0f4: ;
    if (d14 > 40) goto label_0x49d148;
    if (d15 >= 0.0) goto label_0x49d12c;
    r435 = hook_or_fn_0x45b3a4();
    goto label_0x49d148;

label_0x49d12c: ;

label_0x49d148: ;
    r436 = DYMsg(self, @selector(nativeBottomStack));
    if (!r436) goto label_0x49d290;
    r437 = DYMsg(r436, @selector(superview));
    if (!r437) goto label_0x49d28c;
    r438 = DYMsg(r436, @selector(isHidden));
    if ((r438 & 1)) goto label_0x49d28c;
    r439 = DYMsg(r436, @selector(alpha));
    if (d0 <= 0.05) goto label_0x49d28c;
    r440 = DYMsg(r436, @selector(layer));
    r441 = DYMsg(r440, @selector(mask));
    if (!(r441 == 0)) goto label_0x49d290;
    r442 = DYMsg(r436, @selector(subviews));
    r443 = DYMsg(r442, @selector(countByEnumeratingWithState:objects:count:), &local_0x790, &local_0xc30, 16);
    if (!r443) goto label_0x49d284;

label_0x49d220: ;

label_0x49d224: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x49d234;
    r444 = DYCallSDK(objc_enumerationMutation, r442);

label_0x49d234: ;
    r445 = DYMsg(v8[0], @selector(isHidden));
    if ((r445 & 1)) goto label_0x49d268;
    r446 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x49d268;
    r447 = DYMsg(v8[0], @selector(bounds));
    if (d3 < d10) goto label_0x49d268;
    r448 = DYMsg(v8[0], @selector(bounds));
    if (d2 >= d13) goto label_0x4a0410;
    if ((0 + 1) < r443) goto label_0x49d224;
    r449 = DYMsg(r442, @selector(countByEnumeratingWithState:objects:count:), &local_0x790, &local_0xc30, 16);
    if (r449) goto label_0x49d220;
    goto label_0x49d290;

label_0x49d290: ;
    r450 = DYMsg(self, @selector(commentPill));
    r451 = DYMsg(self, @selector(likePill));
    r452 = DYMsg(self, @selector(favPill));
    r453 = DYMsg(self, @selector(sharePill));
    r454 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xc10, &local_0xbf0, 4);
    r455 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r456 = hook_or_fn_0x4a17d4(r455, &local_0xc10, &local_0xbf0);
    r457 = DYMsg(r456, @selector(countByEnumeratingWithState:objects:count:), &local_0x750, &local_0xb70, 16);
    if (!r457) goto label_0x49d404;

label_0x49d3a0: ;

label_0x49d3a4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x49d3b4;
    r458 = DYCallSDK(objc_enumerationMutation, r456);

label_0x49d3b4: ;
    r459 = DYMsg(r454, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r459) goto label_0x49d3e4;
    r460 = DYMsg(r459, @selector(isHidden));
    if ((r460 & 1)) goto label_0x49d3e4;
    r461 = DYMsg(r455, @selector(addObject:), r459);
    if ((0 + 1) < r457) goto label_0x49d3a4;
    r462 = DYMsg(r456, @selector(countByEnumeratingWithState:objects:count:), &local_0x750, &local_0xb70, 16);
    if (r462) goto label_0x49d3a0;
    r463 = DYMsg(r455, @selector(count));
    r464 = DYMsg(self, @selector(actionBar));
    if (((r463 == 0) & 1)) goto label_0x49d528;
    r465 = DYMsg(r464, @selector(setHidden:), 0);
    r466 = DYMsg(self, @selector(actionBar));
    r467 = DYMsg(r466, @selector(setTransform:), &local_0xdd0);
    r468 = DYMsg(self, @selector(actionBar));
    r469 = DYMsg(r468, @selector(setFrame:), CGRectMake(14, d1, d2, 36));
    r470 = hook_or_fn_0x4a17e8((r32 != 0), &local_0xdd0, &local_0xb70);
    if (!(r32 != 0)) goto label_0x49d530;
    r471 = DYMsg(r455, @selector(count));
    goto label_0x49d53c;
    r472 = DYMsg((r32 != 0), @selector(setHidden:), 1);
    goto label_0x49d5f4;

label_0x49d530: ;
    r473 = DYMsg(r455, @selector(count));
    if (r473 < 2) goto label_0x49d558;
    r474 = DYMsg(r455, @selector(count));

label_0x49d558: ;
    r475 = DYMsg(r455, @selector(count));
    if (0 >= r475) goto label_0x49d5bc;
    r476 = DYMsg(r455, @selector(objectAtIndexedSubscript:), 0);
    r477 = DYMsg(r476, @selector(setFrame:), CGRectMake(((d1 - d0) * 0.5), 0.0, d2, 36));
    r478 = DYMsg(r476, @selector(setNeedsLayout));
    goto label_0x49d574;

label_0x49d5bc: ;
    r479 = DYMsg(self, @selector(actionBar));
    r480 = hook_or_fn_0x4a17f4(r479, (((r32 != 0) != 0) ? @"actionsGlass" : @"actions"));
    r481 = DYMsg(self, @selector(actionBar));
    r482 = DYMsg(r481, @selector(isHidden));
    if (!0) goto label_0x49d6a0;
    r483 = DYMsg(self, @selector(dateBottomLabel));
    r484 = DYMsg(r483, @selector(setTransform:), &local_0xdd0);
    r485 = DYMsg(self, @selector(dateBottomLabel));
    r486 = DYMsg(r485, @selector(setFrame:), CGRectMake(14, (d1 + -16), d2, 16));
    goto label_0x49d6c4;

label_0x49d6a0: ;
    r487 = DYMsg(self, @selector(dateBottomLabel));
    r488 = DYMsg(r487, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r489 = DYMsg(self, @selector(captionLabel));
    r490 = DYMsg(r489, @selector(setTransform:), &local_0xdd0);
    r491 = DYMsg(r142, @selector(length));
    if (!r491) goto label_0x49d7b4;
    r492 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), &local_0xdd0, v3);
    r493 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), &local_0xdd0, v3);
    r494 = DYMsg(objc_getClass("NSMutableParagraphStyle"), @selector(new));
    r495 = DYMsg(r494, @selector(setLineSpacing:), &local_0xdd0);
    r496 = DYMsg(r494, @selector(setLineBreakMode:), 4);
    r497 = hook_or_fn_0x394ef8(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), 4);
    if (!r497) goto label_0x49d814;
    goto label_0x49d858;
    r498 = DYMsg(self, @selector(setCaptionLinks:), NSArray0__struct);
    r499 = DYMsg(self, @selector(setCaptionVisibleLen:), 0);
    r500 = DYMsg(self, @selector(captionLabel));
    r501 = DYMsg(r500, @selector(setHidden:), 1);
    r502 = DYMsg(self, @selector(captionLabel));
    r503 = DYMsg(r502, @selector(setFrame:), CGRectMake(2.5, DYVal(UIFontWeightMedium), d2, d3));
    goto label_0x49e718;

label_0x49d814: ;
    r504 = hook_or_fn_0x394ea0();
    if (!r504) goto label_0x49d834;
    goto label_0x49d858;
    r505 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r506 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xb58, &local_0xb40, 3);
    r507 = DYMsg(DYMsg(objc_getClass("NSMutableAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r142, r506);
    if (!1) goto label_0x49d8a8;

label_0x49d8a8: ;
    if (r500) goto label_0x49d8b0;
    r508 = DYMsg(r142, @selector(length));
    if (!r508) goto label_0x49e27c;
    r509 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r510 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r511 = hook_or_fn_0x494254(r10, @"textExtra");
    r512 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r513 = DYCallSDK(objc_opt_isKindOfClass, r511, r512);
    if (!(r513 & 1)) goto label_0x49e110;
    r514 = DYMsg(r511, @selector(countByEnumeratingWithState:objects:count:), &local_0x960, &local_0xdd0, 16);
    if (!r514) goto label_0x49e10c;

label_0x49d964: ;

label_0x49d974: ;
    if ((*DYVal(v8)) == (*DYVal(r514))) goto label_0x49d998;
    r515 = DYCallSDK(objc_enumerationMutation, r511);

label_0x49d998: ;
    r516 = hook_or_fn_0x494254(v8[v10], @"userId");
    if (!r516) goto label_0x49d9d0;
    goto label_0x49da1c;

label_0x49d9d0: ;
    r517 = hook_or_fn_0x494254(v8[v10], @"userID");
    if (!r517) goto label_0x49d9fc;
    goto label_0x49da18;

label_0x49d9fc: ;
    r518 = hook_or_fn_0x494254(v8[v10], @"uid");
    r519 = DYCallSDK(objc_opt_respondsToSelector, r518, @selector(description));
    if (!(r519 & 1)) goto label_0x49da74;
    r520 = DYMsg(r518, @selector(description));
    r521 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r522 = DYMsg(r520, @selector(stringByTrimmingCharactersInSet:), r521);

label_0x49da74: ;
    r523 = DYMsg(v8, @selector(isEqualToString:), @"0");
    if (!r523) goto label_0x49da90;

label_0x49da90: ;
    r524 = hook_or_fn_0x494254(v8[v10], @"secUid");
    if (!r524) goto label_0x49dabc;
    goto label_0x49db08;

label_0x49dabc: ;
    r525 = hook_or_fn_0x494254(v8[v10], @"secUserID");
    if (!r525) goto label_0x49dae8;
    goto label_0x49db04;

label_0x49dae8: ;
    r526 = hook_or_fn_0x494254(v8[v10], @"secUserId");
    r527 = DYMsg(objc_getClass("NSString"), @selector(class));
    r528 = DYCallSDK(objc_opt_isKindOfClass, r526, r527);
    r529 = hook_or_fn_0x494254(v8[v10], @"hashtagName");
    if (!r529) goto label_0x49db68;
    goto label_0x49db84;

label_0x49db68: ;
    r530 = hook_or_fn_0x494254(v8[v10], @"hashTagName");
    r531 = DYMsg(objc_getClass("NSString"), @selector(class));
    r532 = DYCallSDK(objc_opt_isKindOfClass, r530, r531);
    r533 = hook_or_fn_0x494254(v8[v10], @"hashtagId");
    if (!r533) goto label_0x49dbe0;
    goto label_0x49dc2c;

label_0x49dbe0: ;
    r534 = hook_or_fn_0x494254(v8[v10], @"hashTagId");
    if (!r534) goto label_0x49dc0c;
    goto label_0x49dc28;

label_0x49dc0c: ;
    r535 = hook_or_fn_0x494254(v8[v10], @"cid");
    r536 = DYCallSDK(objc_opt_respondsToSelector, r535, @selector(description));
    if (!(r536 & 1)) goto label_0x49dc5c;
    r537 = DYMsg(r535, @selector(description));

label_0x49dc5c: ;
    r538 = DYMsg(r537, @selector(isEqualToString:), @"0");
    if (!r538) goto label_0x49dc74;

label_0x49dc74: ;
    r539 = hook_or_fn_0x494254(v8[v10], @"userName");
    if (!r539) goto label_0x49dca0;
    goto label_0x49dce8;

label_0x49dca0: ;
    r540 = hook_or_fn_0x494254(v8[v10], @"nickname");
    if (!r540) goto label_0x49dcc8;
    goto label_0x49dce4;

label_0x49dcc8: ;
    r541 = hook_or_fn_0x494254(v8[v10], @"awemeName");

label_0x49dce8: ;
    r542 = DYMsg(objc_getClass("NSString"), @selector(class));
    r543 = DYCallSDK(objc_opt_isKindOfClass, r541, r542);
    r544 = hook_or_fn_0x494254(v8[v10], @"start");
    r545 = DYMsg(r544, @selector(integerValue));
    r546 = hook_or_fn_0x494254(v8[v10], @"end");
    r547 = DYMsg(r546, @selector(integerValue));
    tmp548 = (r547 - ((((r547 >= 0) ? ((r545 >= 0) ? (0 == 0) : (0 + 1)) : (0 + 1)) != 0) ? 0 : 0));
    tmp549 = (r545 - ((((r547 >= 0) ? ((r545 >= 0) ? (0 == 0) : (0 + 1)) : (0 + 1)) != 0) ? 0 : 0));
    if (((r547 >= 0) ? ((r545 >= 0) ? (0 == 0) : (0 + 1)) : (0 + 1)) > 0) goto label_0x49dd9c;
    if (r547 <= r545) goto label_0x49dd9c;
    r550 = DYMsg(r142, @selector(length));
    if (tmp548 <= r550) goto label_0x49de80;
    r551 = DYMsg((((*DYVal(v8)) != (*DYVal(r514))) ? r530 : @""), @selector(length));
    if (!r551) goto label_0x49ddc0;
    r552 = DYMsg(@"#", @selector(stringByAppendingString:), (((*DYVal(v8)) != (*DYVal(r514))) ? r530 : @""));
    goto label_0x49dde0;
    r553 = DYMsg(((0 != 0) ? DYVal(r541 ) : DYVal(@"")), @selector(length));
    if (!r553) goto label_0x49dfa4;
    r554 = DYMsg(@"@", @selector(stringByAppendingString:), ((0 != 0) ? DYVal(r541 ) : DYVal(@"")));

label_0x49dde0: ;
    r555 = DYMsg(v0, @selector(length));
    if (!r555) goto label_0x49de38;
    r556 = DYMsg(r142, @selector(length));
    if (0 >= r556) goto label_0x49de38;
    r557 = DYMsg(r142, @selector(length));
    r558 = DYMsg(r142, @selector(rangeOfString:options:range:), v0, 0, 0);
    if (r558 != 9223372036854775807) goto label_0x49de30;
    r559 = DYMsg(r142, @selector(rangeOfString:), v0);

label_0x49de30: ;
    goto label_0x49de40;

label_0x49de38: ;
    if ((((9223372036854775807 == 9223372036854775807) ? w8 : (0 + 1)) & 1)) goto label_0x49dec0;
    if (r547 <= r545) goto label_0x49e088;
    r560 = DYMsg(r142, @selector(length));
    if (tmp549 >= r560) goto label_0x49e088;
    r561 = DYMsg(r142, @selector(length));
    if (tmp548 > r561) goto label_0x49deb8;
    goto label_0x49e088;

label_0x49de80: ;
    r562 = DYMsg(r142, @selector(substringWithRange:), tmp549);
    r563 = DYMsg(r562, @selector(hasPrefix:), @"#");
    if ((r563 & 1)) goto label_0x49deb4;
    r564 = DYMsg(r562, @selector(hasPrefix:), @"@");
    if (!(r564 & 1)) goto label_0x49e028;

label_0x49deb8: ;

label_0x49dec0: ;
    if (tmp549 == v9) goto label_0x49e088;
    if (!(tmp548 - tmp549)) goto label_0x49e088;
    r565 = DYMsg(r142, @selector(length));
    if (((tmp548 - tmp549) + tmp549) > r565) goto label_0x49e088;
    r566 = DYMsg(r142, @selector(substringWithRange:), tmp549);
    r567 = DYMsg(@"", @selector(length));
    if (r567) goto label_0x49df1c;
    r568 = DYMsg((((*DYVal(v8)) != (*DYVal(r514))) ? r526 : @""), @selector(length));
    if (r568) goto label_0x49df1c;
    r569 = DYMsg(r566, @selector(hasPrefix:), @"@");
    if (!(r569 & 1)) goto label_0x49e0c8;

label_0x49df20: ;
    r570 = DYMsg(objc_getClass("DIXCaptionLink"), @selector(new));
    r571 = DYMsg(r570, @selector(setRange:), tmp549);
    r572 = DYMsg(r570, @selector(setIsMention:), 1);
    if (!0) goto label_0x49dfac;
    r573 = DYMsg((((*DYVal(v8)) != (*DYVal(r514))) ? r530 : @""), @selector(length));
    if (r573) goto label_0x49df88;
    r574 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"#");
    r575 = DYMsg(r566, @selector(stringByTrimmingCharactersInSet:), r574);

label_0x49df88: ;
    r576 = DYMsg(r570, @selector(setText:), v2);
    if (!(r573 == 0)) goto label_0x49dff0;
    goto label_0x49dfec;

label_0x49dfa4: ;
    goto label_0x49dde4;
    r577 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"@");
    r578 = DYMsg(r566, @selector(stringByTrimmingCharactersInSet:), r577);
    r579 = DYMsg(r578, @selector(length));
    r580 = DYMsg(r570, @selector(setText:), ((r579 == 0) ? ((0 != 0) ? DYVal(r541 ) : DYVal(@"")) : r578));

label_0x49dff0: ;
    r581 = DYMsg(r570, @selector(setUid:), @"");
    r582 = DYMsg(r570, @selector(setSecUID:), (((*DYVal(v8)) != (*DYVal(r514))) ? r526 : @""));
    r583 = DYMsg(r570, @selector(text));
    r584 = DYMsg(r583, @selector(length));
    if (!r584) goto label_0x49e030;
    goto label_0x49e058;
    goto label_0x49dd9c;

label_0x49e030: ;
    r585 = DYMsg(r570, @selector(uid));
    r586 = DYMsg(r585, @selector(length));
    if (((r586 == 0) & 1)) goto label_0x49e080;

label_0x49e058: ;
    r587 = DYMsg(r509, @selector(addObject:), r570);
    r588 = DYMsg(r510, @selector(addIndexesInRange:), tmp549);
    if ((v10 + 1) < r514) goto label_0x49d974;
    goto label_0x49e0f4;
    r589 = DYMsg((((*DYVal(v8)) != (*DYVal(r514))) ? r530 : @""), @selector(length));
    if (r589) goto label_0x49e0e8;
    r590 = DYMsg(@"", @selector(length));
    if (r590) goto label_0x49e0e8;
    r591 = DYMsg(r566, @selector(hasPrefix:), @"#");
    if (!r591) goto label_0x49e084;

label_0x49e0e8: ;
    goto label_0x49df20;
    r592 = DYMsg(r511, @selector(countByEnumeratingWithState:objects:count:), &local_0x960, &local_0xdd0, 16);
    if (r592) goto label_0x49d964;

label_0x49e110: ;
    if (g_data_0x890fb0 != -1) goto label_0x4a05bc;
    r593 = DYMsg(r142, @selector(length));
    r594 = DYMsg(g_data_0x890fa8, @selector(matchesInString:options:range:), r142, 0, 0);
    r595 = DYMsg(r594, @selector(countByEnumeratingWithState:objects:count:), &local_0x920, &local_0xd50, 16);
    if (!r595) goto label_0x49e25c;

label_0x49e178: ;

label_0x49e17c: ;
    if ((*1.0227e-312) == (*1.0227e-312)) goto label_0x49e18c;
    r596 = DYCallSDK(objc_enumerationMutation, r594);

label_0x49e18c: ;
    r597 = DYMsg(&local_0x920[0], @selector(range));
    if (v1 < 2) goto label_0x49e244;
    r598 = DYMsg(&local_0x920[0], @selector(range));
    r599 = DYMsg(r510, @selector(intersectsIndexesInRange:), r598);
    if ((r599 & 1)) goto label_0x49e244;
    r600 = DYMsg(&local_0x920[0], @selector(range));
    r601 = DYMsg(r142, @selector(substringWithRange:), r600);
    r602 = DYMsg(objc_getClass("DIXCaptionLink"), @selector(new));
    r603 = DYMsg(&local_0x920[0], @selector(range));
    r604 = DYMsg(r602, @selector(setRange:), r603);
    r605 = DYMsg(r601, @selector(hasPrefix:), @"@");
    r606 = DYMsg(r602, @selector(setIsMention:), r605);
    r607 = DYMsg(r601, @selector(substringFromIndex:), 1);
    r608 = DYMsg(r602, @selector(setText:), r607);
    r609 = DYMsg(r602, @selector(setUid:), @"");
    r610 = DYMsg(r602, @selector(setSecUID:), @"");
    r611 = DYMsg(r509, @selector(addObject:), r602);
    if ((0 + 1) < r595) goto label_0x49e17c;
    r612 = DYMsg(r594, @selector(countByEnumeratingWithState:objects:count:), &local_0x920, &local_0xd50, 16);
    if (r612) goto label_0x49e178;
    r613 = DYMsg(r509, @selector(copy));
    goto label_0x49e280;
    r614 = DYMsg(self, @selector(setCaptionLinks:), NSArray0__struct);
    r615 = DYMsg(self, @selector(captionLinks));
    r616 = DYMsg(r615, @selector(countByEnumeratingWithState:objects:count:), &local_0x680, &local_0xac0, 16);
    if (!r616) goto label_0x49e384;

label_0x49e2d0: ;

label_0x49e2d4: ;
    if ((*DYVal(v8)) == objc_getClass("DITopDropCustomizeVC")) goto label_0x49e2e4;
    r617 = DYCallSDK(objc_enumerationMutation, r615);

label_0x49e2e4: ;
    r618 = DYMsg(v8[0], @selector(range));
    r619 = DYMsg(r507, @selector(length));
    if ((r618 + v1) > r619) goto label_0x49e368;
    r620 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xab0, &local_0xaa0, 2);
    r621 = DYMsg(v8[0], @selector(range));
    r622 = DYMsg(r507, @selector(addAttributes:range:), r620, r621);
    if ((0 + 1) < r616) goto label_0x49e2d4;
    r623 = DYMsg(r615, @selector(countByEnumeratingWithState:objects:count:), &local_0x680, &local_0xac0, 16);
    if (r623) goto label_0x49e2d0;
    r624 = DYMsg(r502, @selector(lineHeight));
    r625 = DYMsg(r494, @selector(lineSpacing));
    r626 = DYMsg(r507, @selector(boundingRectWithSize:options:context:), 3, 0, 16);
    r627 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 3, 0);
    r628 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 3, 0);
    r629 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa88, &local_0xa70, 3);
    r630 = DYMsg(r142, @selector(length));
    r631 = DYMsg(self, @selector(setCaptionVisibleLen:), r630);
    r632 = DYMsg(self, @selector(captionExpanded));
    if (@selector(iconOnlyMode) != 1) goto label_0x49e52c;
    r633 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"... 展开", r629);
    r634 = DYMsg(r142, @selector(length));

label_0x49e4b8: ;
    if (1 >= r634) goto label_0x49e584;
    r635 = DYMsg(r142, @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r636 = DYMsg(r507, @selector(attributedSubstringFromRange:), r635);
    r637 = DYMsg(r636, @selector(mutableCopy));
    r638 = DYMsg(r637, @selector(appendAttributedString:), r633);
    r639 = DYMsg(r637, @selector(boundingRectWithSize:options:context:), 3, 0, v4);
    goto label_0x49e4b8;

label_0x49e52c: ;
    r640 = DYMsg(self, @selector(captionExpanded));
    if (w8 != 1) goto label_0x49e5e4;
    r641 = DYMsg(r507, @selector(mutableCopy));
    r642 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"  收起", r629);
    r643 = DYMsg(r641, @selector(appendAttributedString:), r642);
    goto label_0x49e5dc;

label_0x49e584: ;
    tmp644 = ((((d0 > d10) ? 1 : (d10 > (d8 + 2))) > 1) ? ((d0 > d10) ? 1 : (d10 > (d8 + 2))) : (0 + 1));
    r645 = DYMsg(r142, @selector(rangeOfComposedCharacterSequencesForRange:), 0);
    r646 = DYMsg(self, @selector(setCaptionVisibleLen:), (r645 + v1));
    r647 = DYMsg(r507, @selector(attributedSubstringFromRange:), r645);
    r648 = DYMsg(r647, @selector(mutableCopy));
    r649 = DYMsg(r648, @selector(appendAttributedString:), r641);

label_0x49e5e4: ;
    r650 = DYMsg(self, @selector(captionLabel));
    r651 = DYMsg(r650, @selector(setHidden:), 0);
    r652 = DYMsg(self, @selector(captionExpanded));
    r653 = DYMsg(self, @selector(captionLabel));
    r654 = DYMsg(r653, @selector(setNumberOfLines:), ((r652 != 0) ? DYVal(10 ) : DYVal(2)));
    r655 = DYMsg(self, @selector(captionLabel));
    r656 = DYMsg(r655, @selector(setAttributedText:), r648);
    r657 = DYMsg(self, @selector(captionExpanded));
    r658 = DYMsg(self, @selector(captionLabel));
    r659 = DYMsg(r658, @selector(sizeThatFits:), r648);
    r660 = DYMsg(r502, @selector(lineHeight));
    r661 = DYMsg(self, @selector(captionLabel));
    r662 = DYMsg(r661, @selector(setFrame:), CGRectMake(14, (240 - d9), d2, d3));
    r663 = DYMsg(self, @selector(captionLabel));
    r664 = hook_or_fn_0x4a17f4(r663, @"caption", r648);
    r665 = DYMsg(r177, @selector(length));
    if (!((r665 == 0) & 1)) goto label_0x49e778;
    r666 = DYMsg(self, @selector(riskNoticeLabel));
    r667 = DYMsg(r666, @selector(setHidden:), 1);
    r668 = DYMsg(self, @selector(riskNoticeLabel));
    r669 = DYMsg(r668, @selector(setFrame:), CGRectMake((d9 + 10), ((240 - d9) - (d9 + 10)), d2, d3));
    goto label_0x49e9dc;

label_0x49e778: ;
    r670 = DYMsg(objc_getClass("NSMutableAttributedString"), @selector(new));
    r671 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r672 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"exclamationmark.circle", r671);
    r673 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), @"exclamationmark.circle", r671);
    r674 = DYMsg(r672, @selector(imageWithTintColor:renderingMode:), r673, 1);
    if (!r674) goto label_0x49e8d0;
    r675 = DYMsg(objc_getClass("NSTextAttachment"), @selector(new));
    r676 = DYMsg(r675, @selector(setImage:), r674);
    r677 = DYMsg(r675, @selector(setBounds:), r674);
    r678 = DYMsg(objc_getClass("NSAttributedString"), @selector(attributedStringWithAttachment:), r675);
    r679 = DYMsg(r670, @selector(appendAttributedString:), r678);
    r680 = DYMsg(self, @selector(riskNoticeLabel));
    r681 = DYMsg(r680, @selector(font));
    r682 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa68, &local_0xa60, 1);
    r683 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @" ", r682);
    r684 = DYMsg(r670, @selector(appendAttributedString:), r683);
    r685 = DYMsg(self, @selector(riskNoticeLabel));
    r686 = DYMsg(r685, @selector(font));
    r687 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r683, r682);
    r688 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa50, &local_0xa40, 2);
    r689 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), r177, r688);
    r690 = DYMsg(r670, @selector(appendAttributedString:), r689);
    r691 = DYMsg(self, @selector(riskNoticeLabel));
    r692 = DYMsg(r691, @selector(setAttributedText:), r670);
    r693 = DYMsg(self, @selector(riskNoticeLabel));
    r694 = DYMsg(r693, @selector(setHidden:), 0);
    r695 = DYMsg(self, @selector(riskNoticeLabel));
    r696 = DYMsg(r695, @selector(setFrame:), CGRectMake(14, (-1.8 + -16), 12, 16));
    r697 = DYMsg(self, @selector(authorContainer));
    r698 = DYMsg(r697, @selector(setTransform:), &local_0xdd0);
    r699 = DYMsg(self, @selector(authorContainer));
    r700 = DYMsg(r699, @selector(setFrame:), CGRectMake(14, (((-1.8 + -16) + -22) + -44), 12, 44));
    r701 = DYMsg(self, @selector(avatarBtn));
    r702 = DYMsg(r701, @selector(setTransform:), &local_0xdd0);
    r703 = DYMsg(self, @selector(avatarBtn));
    r704 = DYMsg(r703, @selector(setFrame:), CGRectMake(0.0, 2, 40, 44));
    r705 = DYMsg(self, @selector(nicknameBtn));
    r706 = DYMsg(r705, @selector(setTransform:), &local_0xdd0);
    r707 = DYMsg(self, @selector(verifiedBadgeIV));
    r708 = DYMsg(r707, @selector(setTransform:), &local_0xdd0);
    r709 = DYMsg(self, @selector(riskPillLabel));
    r710 = DYMsg(r709, @selector(setTransform:), &local_0xdd0);
    r711 = DYMsg(self, @selector(handleLabel));
    r712 = DYMsg(r711, @selector(setTransform:), &local_0xdd0);
    r713 = DYMsg(self, @selector(dateInlineLabel));
    r714 = DYMsg(r713, @selector(setTransform:), &local_0xdd0);
    r715 = DYMsg(self, @selector(followGlass));
    r716 = DYMsg(r715, @selector(setTransform:), &local_0xdd0);
    if ((r37 & 1)) goto label_0x49ec34;
    r717 = DYMsg(self, @selector(isFollowed));

label_0x49ec34: ;
    r718 = hook_or_fn_0x4a1940(@"musicDisc");
    if (d0 <= 0.5) goto label_0x49ec50;
    goto label_0x49ec64;

label_0x49ec50: ;
    r719 = hook_or_fn_0x4a19e0(@"musicDisc");
    r720 = DYMsg(self, @selector(verifiedBadgeIV));
    r721 = DYMsg(r720, @selector(isHidden));
    if (!r178) goto label_0x49ecd8;
    r722 = hook_or_fn_0x45cd7c(r177);
    goto label_0x49ece0;

label_0x49ecd8: ;

label_0x49ece0: ;
    r723 = DYMsg(v0, @selector(length));
    if (!r723) goto label_0x49ed74;
    r724 = DYMsg(self, @selector(riskPillLabel));
    r725 = DYMsg(r724, @selector(font));
    r726 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa38, &local_0xa30, 1);
    r727 = DYMsg(v0, @selector(sizeWithAttributes:), r726);
    r728 = DYMsg(self, @selector(nicknameBtn));
    r729 = DYMsg(r728, @selector(titleLabel));
    r730 = DYMsg(r729, @selector(font));
    r731 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa28, &local_0xa20, 1);
    r732 = DYMsg(@"抖音用户", @selector(sizeWithAttributes:), r731);
    r733 = DYMsg(0, @selector(length));
    if (!r733) goto label_0x49ee88;
    r734 = DYMsg(0, @selector(size));
    r735 = DYMsg(0, @selector(length));
    if (!r735) goto label_0x49eeac;
    r736 = DYMsg(0, @selector(size));

label_0x49eeac: ;
    if ((d8 > 0.0) != 1) goto label_0x49ef4c;
    if (((d8 + 8) + d10) <= d9) goto label_0x49ef94;
    r737 = DYMsg(self, @selector(authorContainer));
    r738 = DYMsg(r737, @selector(setFrame:), CGRectMake(14, (d1 + -60), d2, 60));
    goto label_0x49ef9c;

label_0x49ef4c: ;
    if (d8 <= 0.0) goto label_0x49ef70;
    goto label_0x49efa0;

label_0x49ef70: ;
    if (d10 <= 0.0) goto label_0x49ef94;
    goto label_0x49efa0;

label_0x49ef94: ;

label_0x49ef9c: ;

label_0x49efa0: ;
    r739 = DYMsg(0, @selector(length));
    if (r739) goto label_0x49efd8;
    r740 = DYMsg(0, @selector(length));

label_0x49efd8: ;
    r741 = DYMsg(self, @selector(nicknameBtn));
    r742 = DYMsg(r741, @selector(setFrame:), CGRectMake(50, d1, d2, 21));
    r743 = DYMsg(self, @selector(verifiedBadgeIV));
    r744 = DYMsg(r743, @selector(setFrame:), CGRectMake(((d12 + 50) + 4), 2.5, 16, 16));
    r745 = DYMsg(self, @selector(riskPillLabel));
    if (!(d11 > 0.0)) goto label_0x49f094;
    r746 = DYMsg(r745, @selector(setText:), v0);
    r747 = DYMsg(self, @selector(riskPillLabel));
    r748 = DYMsg(r747, @selector(setHidden:), 0);
    goto label_0x49f0a8;
    r749 = DYMsg(r747, @selector(setHidden:), 1);

label_0x49f0a8: ;
    r750 = DYMsg(self, @selector(riskPillLabel));
    r751 = DYMsg(r750, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r752 = DYMsg(0, @selector(length));
    if (!r752) goto label_0x49f0e8;
    goto label_0x49f0f4;

label_0x49f0f4: ;
    r753 = DYMsg(self, @selector(handleLabel));
    r754 = DYMsg(r753, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r755 = DYMsg(0, @selector(length));
    if (!r755) goto label_0x49f154;
    if (!0) goto label_0x49f180;
    r756 = DYMsg(self, @selector(dateInlineLabel));
    r757 = DYMsg(r756, @selector(setFrame:), CGRectMake(50, 40, d2, 16));
    goto label_0x49f1cc;
    r758 = DYMsg(self, @selector(dateInlineLabel));
    r759 = DYMsg(r758, @selector(setFrame:), CGRectMake(50, 40, d2, 16));
    goto label_0x49f1cc;
    r760 = DYMsg(0, @selector(length));
    r761 = DYMsg(self, @selector(dateInlineLabel));
    r762 = DYMsg(r761, @selector(setFrame:), CGRectMake((50 - d11), 24, d2, 16));
    r763 = DYMsg(self, @selector(followGlass));
    r764 = DYMsg(r763, @selector(setHidden:), r37);
    if ((r37 & 1)) goto label_0x49f380;
    r765 = DYMsg(self, @selector(followGlass));
    r766 = DYMsg(r765, @selector(frame));
    r767 = DYCallSDK(CGRectEqualToRect, r766, r37);
    r768 = DYMsg(self, @selector(followGlass));
    r769 = DYMsg(r768, @selector(setFrame:), CGRectMake(((((d9 + 50) + 10) + 38) + 8), 8, d2, 28));
    r770 = DYMsg(self, @selector(followGlass));
    r771 = DYMsg(r770, @selector(bounds));
    r772 = DYMsg(self, @selector(followPillBtn));
    r773 = DYMsg(r772, @selector(setFrame:), CGRectMake(((((d9 + 50) + 10) + 38) + 8), 8, d2, 28));
    r774 = DYMsg(self, @selector(window));
    if (!r774) goto label_0x49f380;
    r775 = DYMsg(self, @selector(followGlassReady));
    if (!(0x4043000000000000 & 1)) goto label_0x49f350;
    r776 = DYMsg(self, @selector(followGlass));
    r777 = DYMsg(r776, @selector(effect));
    if ((r777 == 0)) goto label_0x49f354;
    goto label_0x49f380;

label_0x49f354: ;
    r778 = DYMsg(self, @selector(followGlass));
    r779 = hook_or_fn_0x492394(r778, 1, 1);
    r780 = DYMsg(self, @selector(setFollowGlassReady:), 1);
    r781 = DYMsg(self, @selector(dateFollowLabel));
    r782 = DYMsg(r781, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r783 = DYMsg(self, @selector(avatarBtn));
    r784 = hook_or_fn_0x4a17f4(r783, @"avatar", 1);
    r785 = DYMsg(self, @selector(nicknameBtn));
    r786 = hook_or_fn_0x4a17f4(r785, @"nickname", 1);
    r787 = DYMsg(self, @selector(verifiedBadgeIV));
    r788 = hook_or_fn_0x4a17f4(r787, @"badge", 1);
    r789 = DYMsg(self, @selector(handleLabel));
    r790 = hook_or_fn_0x4a17f4(r789, @"handle", 1);
    r791 = DYMsg(self, @selector(dateBottomLabel));
    r792 = DYMsg(r791, @selector(isHidden));
    if (!(r792 & 1)) goto label_0x49f4bc;
    r793 = DYMsg(self, @selector(dateInlineLabel));
    r794 = DYMsg(r793, @selector(isHidden));
    if ((r794 & 1)) goto label_0x49f524;
    r795 = DYMsg(self, @selector(dateInlineLabel));
    r796 = DYMsg(r795, @selector(setTransform:), &local_0xdd0);
    r797 = DYMsg(self, @selector(dateInlineLabel));
    goto label_0x49f510;
    r798 = DYMsg(self, @selector(dateBottomLabel));
    r799 = DYMsg(r798, @selector(setTransform:), &local_0xdd0);
    r800 = DYMsg(self, @selector(dateBottomLabel));

label_0x49f510: ;
    r801 = hook_or_fn_0x4a17f4(@"dateMeta");

label_0x49f524: ;
    r802 = DYMsg(self, @selector(followGlass));
    r803 = DYMsg(self, @selector(isFollowed));
    r804 = hook_or_fn_0x4a17f4(r802, @"follow");
    r805 = DYMsg(self, @selector(authorContainer));
    r806 = hook_or_fn_0x4a17f4(r805, @"authorRow");
    r807 = DYMsg(self, @selector(poiAnchorBtn));
    r808 = DYMsg(r807, @selector(setHidden:), 1);
    r809 = DYMsg(self, @selector(poiAnchorBtn));
    r810 = DYMsg(r809, @selector(setFrame:), CGRectMake(1, 1, d2, d3));
    r811 = DYMsg(self, @selector(authorContainer));
    r812 = DYMsg(r811, @selector(frame));
    r813 = DYCallSDK(CGRectGetMinY, r812, @"authorRow", 1);
    r814 = DYMsg(self, @selector(nativePoiAnchorView));
    if (!r814) goto label_0x49f6cc;
    r815 = DYMsg(r814, @selector(superview));
    if (!r815) goto label_0x49f6c8;
    r816 = DYMsg(r814, @selector(isHidden));
    if ((r816 & 1)) goto label_0x49f6c8;
    r817 = DYMsg(r814, @selector(alpha));
    if (1 <= 0.05) goto label_0x49f6c8;
    r818 = DYMsg(r814, @selector(bounds));
    if (((d3 < 12) & 1)) goto label_0x49f6cc;
    r819 = DYMsg(r814, @selector(setTransform:), &local_0xdd0);
    r820 = DYMsg(r814, @selector(bounds));
    r821 = DYMsg(r814, @selector(convertRect:toView:), r3, v3);
    if (d3 > 12) goto label_0x49f6cc;
    r822 = DYCallSDK(CGRectGetMaxY, r821, @"authorRow", r3);
    r823 = DYCallSDK(CGAffineTransformMakeTranslation, r822, @"authorRow", r3);
    r824 = DYMsg(r814, @selector(setTransform:), &local_0xdd0);
    goto label_0x49f6cc;

label_0x49f6cc: ;
    if (!&local_0x920[0x28]) goto label_0x49f6f8;
    r825 = DYMsg(&local_0x920[0x28], @selector(superview));
    if (!r825) goto label_0x49f6f4;
    r826 = DYMsg(&local_0x920[0x28], @selector(isHidden));
    if (!r826) goto label_0x49f7c8;

label_0x49f6f8: ;
    if (!(d0 >= 12)) goto label_0x49f758;
    r827 = hook_or_fn_0x494254(r38, @"danmakuInputButton");
    r828 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r829 = DYCallSDK(objc_opt_isKindOfClass, r827, r828);
    if (!(r829 & 1)) goto label_0x49f888;
    r830 = DYMsg(r827, @selector(imageForState:), 0);
    if (!r830) goto label_0x49f854;
    goto label_0x49f9b4;

label_0x49f758: ;
    r831 = DYMsg(self, @selector(danmakuBtn));
    r832 = DYMsg(r831, @selector(setHidden:), 1);
    r833 = DYMsg(self, @selector(danmakuBtn));
    r834 = DYMsg(r833, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r835 = DYMsg(self, @selector(danmakuGlass));
    r836 = DYMsg(r835, @selector(setHidden:), 1);
    r837 = DYMsg(self, @selector(danmakuGlass));
    r838 = DYMsg(r837, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x49fc00;

label_0x49f7c8: ;
    r839 = DYMsg(&local_0x920[0x28], @selector(alpha));
    if (!(d0 > 0.05)) goto label_0x49f6f8;
    r840 = DYMsg(&local_0x920[0x28], @selector(setTransform:), &local_0xdd0);
    r841 = DYMsg(&local_0x920[0x28], @selector(bounds));
    r842 = DYMsg(&local_0x920[0x28], @selector(convertRect:toView:), r3, v3);
    r843 = DYCallSDK(CGRectGetMaxY, r842, r3);
    if (CGAffineTransformIdentity[0x20] <= (d9 + -12)) goto label_0x49f6f8;
    r844 = DYCallSDK(CGRectGetMaxY, r843, r3);
    r845 = DYCallSDK(CGAffineTransformMakeTranslation, r844, r3);
    r846 = DYMsg(&local_0x920[0x28], @selector(setTransform:), &local_0xdd0);
    goto label_0x49f6f8;

label_0x49f854: ;
    r847 = DYMsg(r835, @selector(imageView));
    r848 = DYMsg(r847, @selector(image));
    if (r848) goto label_0x49f9b8;

label_0x49f888: ;
    r849 = DYMsg(r38, @selector(subviews));
    r850 = DYMsg(r849, @selector(countByEnumeratingWithState:objects:count:), &local_0x400, &local_0x9a0, 16);
    if (!r850) goto label_0x49f964;

label_0x49f8cc: ;

label_0x49f8d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x49f8e0;
    r851 = DYCallSDK(objc_enumerationMutation, r849);

label_0x49f8e0: ;
    r852 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r853 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r852);
    if (!(r853 & 1)) goto label_0x49f948;
    r854 = DYMsg(v8[0], @selector(imageForState:), 0);
    if (r854) goto label_0x49f9ac;
    r855 = DYMsg(v8[0], @selector(imageView));
    r856 = DYMsg(r855, @selector(image));
    if (r856) goto label_0x49f9b4;
    if ((0 + 1) < r850) goto label_0x49f8d0;
    r857 = DYMsg(r849, @selector(countByEnumeratingWithState:objects:count:), &local_0x400, &local_0x9a0, 16);
    if (r857) goto label_0x49f8cc;
    r858 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, &local_0x9a0);
    r859 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"text.bubble", r858);
    goto label_0x49f9b4;

label_0x49f9b8: ;
    r860 = DYMsg(self, @selector(danmakuBtn));
    r861 = DYMsg(r860, @selector(setImage:forState:), r859, 0);
    r862 = DYMsg(self, @selector(danmakuBtn));
    r863 = DYMsg(r862, @selector(setHidden:), 0);
    r864 = DYMsg(self, @selector(danmakuBtn));
    r865 = DYMsg(r864, @selector(setAlpha:), 1);
    r866 = DYMsg(self, @selector(danmakuBtn));
    r867 = DYMsg(r866, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r868 = DYMsg(self, @selector(danmakuGlass));
    if (((v8 == 0) & 1)) goto label_0x49fb80;
    r869 = DYMsg(r868, @selector(setHidden:), 0);
    r870 = DYMsg(self, @selector(danmakuGlass));
    r871 = DYMsg(r870, @selector(setFrame:), CGRectMake(14, d1, d2, d3));
    r872 = DYMsg(self, @selector(lastDanmakuGlassMode));
    if (r872 != v8) goto label_0x49fac4;
    r873 = DYMsg(self, @selector(danmakuGlass));
    r874 = DYMsg(r873, @selector(effect));
    if (!(r874 == 0)) goto label_0x49fafc;

label_0x49fac4: ;
    r875 = DYMsg(self, @selector(danmakuGlass));
    r876 = hook_or_fn_0x492394(r875, (v8 == 2), 1);
    r877 = DYMsg(self, @selector(setLastDanmakuGlassMode:), v8);
    r878 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r879 = DYMsg(self, @selector(danmakuBtn));
    r880 = DYMsg(r879, @selector(setBackgroundColor:), r878);
    r881 = DYMsg(self, @selector(danmakuBtn));
    r882 = DYMsg(r881, @selector(layer));
    r883 = DYMsg(r882, @selector(setBorderWidth:), 0.0);
    r884 = DYMsg(self, @selector(danmakuBtn));
    r885 = DYMsg(self, @selector(bringSubviewToFront:), r884);
    goto label_0x49fbf8;
    r886 = DYMsg(r884, @selector(setHidden:), 1);
    r887 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r888 = DYMsg(self, @selector(danmakuBtn));
    r889 = DYMsg(r888, @selector(setBackgroundColor:), r887);
    r890 = DYMsg(self, @selector(danmakuBtn));
    r891 = DYMsg(r890, @selector(layer));
    r892 = DYMsg(r891, @selector(setBorderWidth:), 0.6);
    if (!(r33 == 2)) goto label_0x49fc28;
    r893 = DYMsg(self, @selector(musicDiscGlass));
    r894 = DYMsg(r893, @selector(setHidden:), 1);
    goto label_0x4a0050;

label_0x49fc28: ;
    r895 = hook_or_fn_0x494254(r10, @"music");
    r896 = hook_or_fn_0x494254(r895, @"musicID");
    if (!r896) goto label_0x49fc6c;
    goto label_0x49fc8c;

label_0x49fc6c: ;
    r897 = hook_or_fn_0x494254(r895, @"idStr");
    r898 = DYCallSDK(objc_opt_respondsToSelector, r897, @selector(description));
    if (!(r898 & 1)) goto label_0x49fcbc;
    r899 = DYMsg(r897, @selector(description));
    goto label_0x49fcc0;

label_0x49fcc0: ;
    r900 = DYMsg(self, @selector(setBoundMusicID:), @"");
    if (!(r898 & 1)) goto label_0x49fcd4;

label_0x49fcd4: ;
    r901 = DYMsg(self, @selector(nativeMusicBtn));
    r902 = hook_or_fn_0x45c090(r901);
    if (!r902) goto label_0x49fd28;
    r903 = DYMsg(self, @selector(musicCoverIV));
    r904 = DYMsg(r903, @selector(setImage:), r902);
    r905 = DYMsg(self, @selector(setLoadedMusicURL:), @"");
    goto label_0x49fe24;

label_0x49fd28: ;
    r906 = hook_or_fn_0x45c1e4(r10);
    r907 = DYMsg(r906, @selector(length));
    if (!r907) goto label_0x49fe20;
    r908 = DYMsg(self, @selector(loadedMusicURL));
    r909 = DYMsg(r906, @selector(isEqualToString:), r908);
    if ((r909 & 1)) goto label_0x49fe20;
    r910 = DYMsg(self, @selector(setLoadedMusicURL:), r906);
    r911 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r906);
    if (!r911) goto label_0x49fe1c;
    *&local_0xdd0 = /* weak */ self;
    r912 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r913 = DYMsg(r912, @selector(dataTaskWithURL:completionHandler:), r911, &local_0x3d0);
    r914 = DYMsg(r913, @selector(resume));

label_0x49fe24: ;
    r915 = DYMsg(self, @selector(musicDiscGlass));
    r916 = DYMsg(r915, @selector(setHidden:), 0);
    r917 = DYMsg(self, @selector(musicDiscGlass));
    r918 = DYMsg(r917, @selector(setTransform:), &local_0xdd0);
    if (!(d0 > 0.5)) goto label_0x49fea0;
    goto label_0x49fee0;

label_0x49fea0: ;
    r919 = DYMsg(self, @selector(authorContainer));
    r920 = DYMsg(r919, @selector(frame));
    r921 = DYCallSDK(CGRectGetMinY, r920);

label_0x49fee0: ;
    r922 = DYMsg(self, @selector(musicDiscGlass));
    r923 = DYMsg(r922, @selector(frame));
    r924 = DYCallSDK(CGRectEqualToRect, r923);
    r925 = DYMsg(self, @selector(musicDiscGlass));
    r926 = DYMsg(r925, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r927 = DYMsg(self, @selector(musicDiscGlass));
    r928 = DYMsg(r927, @selector(bounds));
    r929 = DYMsg(self, @selector(musicDiscBtn));
    r930 = DYMsg(r929, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r931 = DYMsg(self, @selector(window));
    if (!r931) goto label_0x4a001c;
    if (!r924) goto label_0x49ffdc;
    r932 = DYMsg(self, @selector(lastMusicGlassMode));
    if (r932 != ((r32 != 2) ? 1 : (1 + 1))) goto label_0x49ffdc;
    r933 = DYMsg(self, @selector(musicDiscGlass));
    r934 = DYMsg(r933, @selector(effect));
    if ((r934 == 0)) goto label_0x49ffe0;
    goto label_0x4a001c;

label_0x49ffe0: ;
    r935 = DYMsg(self, @selector(musicDiscGlass));
    r936 = hook_or_fn_0x492394(r935, (r32 != 2), 1);
    r937 = DYMsg(self, @selector(setLastMusicGlassMode:), ((r32 != 2) ? 1 : (1 + 1)));

label_0x4a001c: ;
    r938 = DYMsg(self, @selector(musicDiscGlass));
    r939 = hook_or_fn_0x4a17f4(r938, @"musicDisc");
    r940 = DYMsg(self, @selector(ensureMusicDiscSpinning));
    if (!self) goto label_0x4a00d4;

label_0x4a0064: ;
    if (0 > 23) goto label_0x4a00d4;
    r941 = DYMsg(self, @selector(class));
    r942 = DYCallSDK(NSStringFromClass, r941);
    r943 = DYMsg(r942, @selector(containsString:), @"Story25Feed");
    if ((r943 & 1)) goto label_0x4a0138;
    r944 = DYMsg(r942, @selector(containsString:), @"AWEStoryPlay");
    if ((r944 & 1)) goto label_0x4a0138;
    r945 = DYMsg(r942, @selector(containsString:), @"AFDStory");
    if ((r945 & 1)) goto label_0x4a0138;
    r946 = DYMsg(r942, @selector(containsString:), @"AFDMoment");
    if (r946) goto label_0x4a0138;
    r947 = DYMsg(r942, @selector(containsString:), @"StoryFeed");
    if ((r947 & 1)) goto label_0x4a013c;
    r948 = DYMsg(self, @selector(nextResponder));
    if (r948) goto label_0x4a0064;

label_0x4a00d4: ;
    r949 = DYMsg(self, @selector(avatarBtn));
    r950 = DYMsg(r949, @selector(isHidden));
    if (!r950) goto label_0x4a0108;
    r951 = DYMsg(self, @selector(avatarBtn));
    r952 = DYMsg(r951, @selector(setHidden:), 0);

label_0x4a0108: ;
    if (!r32) goto label_0x4a02c8;
    r953 = DYMsg(self, @selector(actionBar));
    r954 = DYMsg(r953, @selector(isHidden));
    if ((r954 & 1)) goto label_0x4a02c8;
    r955 = hook_or_fn_0x006e90(r3);
    goto label_0x4a02c8;

label_0x4a013c: ;
    r956 = DYMsg(self, @selector(setHidden:), 0);
    r957 = DYMsg(self, @selector(actionBar));
    r958 = DYMsg(r957, @selector(setHidden:), 1);
    r959 = DYMsg(self, @selector(authorContainer));
    r960 = DYMsg(r959, @selector(setHidden:), 0);
    r961 = DYMsg(self, @selector(avatarBtn));
    r962 = DYMsg(r961, @selector(setHidden:), 1);
    r963 = DYMsg(self, @selector(nicknameBtn));
    r964 = DYMsg(r963, @selector(setHidden:), 0);
    r965 = DYMsg(self, @selector(verifiedBadgeIV));
    r966 = DYMsg(r965, @selector(setHidden:), 1);
    r967 = DYMsg(self, @selector(handleLabel));
    r968 = DYMsg(r967, @selector(setHidden:), 1);
    r969 = DYMsg(self, @selector(dateInlineLabel));
    r970 = DYMsg(r969, @selector(setHidden:), 1);
    r971 = DYMsg(self, @selector(followGlass));
    r972 = DYMsg(r971, @selector(setHidden:), 1);
    r973 = DYMsg(self, @selector(dateFollowLabel));
    r974 = DYMsg(r973, @selector(setHidden:), 1);
    r975 = DYMsg(self, @selector(dateBottomLabel));
    r976 = DYMsg(r975, @selector(setHidden:), 1);
    r977 = DYMsg(self, @selector(musicDiscGlass));
    r978 = DYMsg(r977, @selector(setHidden:), 1);
    r979 = DYMsg(self, @selector(poiAnchorBtn));
    r980 = DYMsg(r979, @selector(setHidden:), 1);
    r981 = DYMsg(r142, @selector(length));
    r982 = DYMsg(self, @selector(captionLabel));
    r983 = DYMsg(r982, @selector(setHidden:), (r981 == 0));
    r984 = DYMsg(self, @selector(nicknameBtn));
    r985 = DYMsg(r984, @selector(frame));
    r986 = DYMsg(self, @selector(nicknameBtn));
    r987 = DYMsg(r986, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    if (stack_chk_guard != v8) goto label_0x4a05d4;
    return;

label_0x4a03b0: ;

label_0x4a03bc: ;
    r988 = hook_or_fn_0x494254(r11, @"storyCount");
    r989 = DYMsg(r988, @selector(integerValue));
    if (r989 <= 0) goto label_0x4a03e8;
    goto label_0x49ca84;

label_0x4a03e8: ;
    r990 = hook_or_fn_0x494254(r11, @"hasUnreadStory");
    r991 = DYMsg(r990, @selector(boolValue));
    if (!(r991 & 1)) goto label_0x4a04f0;

label_0x4a0408: ;
    goto label_0x4a05b4;
    r992 = DYMsg(r436, @selector(transform));
    if (d0 <= -10) goto label_0x4a045c;
    r993 = hook_or_fn_0x0283d4(@"DYInsRelatedBarOffset");
    if (d0 > 0.5) goto label_0x4a045c;
    r994 = DYMsg(r436, @selector(setTransform:), &local_0xdd0);

label_0x4a045c: ;
    r995 = DYMsg(r436, @selector(bounds));
    r996 = DYMsg(r436, @selector(convertRect:toView:), r3, v3);
    if (d3 < 16) goto label_0x49d290;
    r997 = DYCallSDK(CGRectGetMinY, r996, r3);
    if ((d1 * 0.5) <= (d9 * 0.5)) goto label_0x49d290;
    r998 = DYCallSDK(CGRectGetMinY, r997, r3);
    if ((d1 * 0.5) <= d9) goto label_0x49d290;
    r999 = DYCallSDK(CGRectGetMinY, r998, r3);
    goto label_0x49d290;

label_0x4a04f0: ;
    r1000 = hook_or_fn_0x494254(r11, @"storyModel");
    r1001 = hook_or_fn_0x494254(r1000, @"storyCount");
    r1002 = DYMsg(r1001, @selector(integerValue));
    if (r1002 <= 0) goto label_0x4a0534;
    goto label_0x4a05ac;

label_0x4a0534: ;
    r1003 = DYMsg(self, @selector(boundAuthorID));
    r1004 = hook_or_fn_0x44b620(r11, r1003);
    if (!(r1004 & 1)) goto label_0x4a0560;
    goto label_0x4a05a8;

label_0x4a0560: ;
    r1005 = DYMsg(self, @selector(boundAuthorID));
    r1006 = DYMsg(r1005, @selector(length));
    if (!r1006) goto label_0x4a05a0;
    r1007 = DYMsg(self, @selector(boundAuthorID));
    r1008 = hook_or_fn_0x44b51c(r1007);
    goto label_0x4a05a4;

label_0x4a05a0: ;
    goto label_0x49ca84;

label_0x4a05bc: ;
    r1009 = DYCallSDK(dispatch_once, 0x890fb0, __global_block_0x4a1b8c);
    goto label_0x49e120;

label_0x4a05d4: ;
    goto label_0x4a05e8;
    goto label_0x4a0630;
    goto label_0x4a0600;
    goto label_0x4a0630;
    goto label_0x4a0610;
    goto label_0x4a0610;

label_0x4a0610: ;
    r1010 = __Block_object_dispose(&local_0x8f0, 8);
    r1011 = __Block_object_dispose(&local_0x920, 8);
    goto label_0x4a0630;
    r1012 = __Unwind_Resume(r1011, 8);

label_0x49aa2c: ;
label_0x49aa34: ;
label_0x49ae5c: ;
label_0x49ae7c: ;
label_0x49aeb0: ;
label_0x49aec8: ;
label_0x49afac: ;
label_0x49afcc: ;
label_0x49b000: ;
label_0x49b018: ;
label_0x49b154: ;
label_0x49b158: ;
label_0x49b168: ;
label_0x49b16c: ;
label_0x49b174: ;
label_0x49b308: ;
label_0x49b34c: ;
label_0x49b528: ;
label_0x49b5a8: ;
label_0x49b5ac: ;
label_0x49b69c: ;
label_0x49b758: ;
label_0x49b79c: ;
label_0x49b838: ;
label_0x49b8c0: ;
label_0x49b8d0: ;
label_0x49b8d8: ;
label_0x49b910: ;
label_0x49b968: ;
label_0x49bc50: ;
label_0x49bc58: ;
label_0x49bcb8: ;
label_0x49bd78: ;
label_0x49be7c: ;
label_0x49be84: ;
label_0x49bf50: ;
label_0x49bf80: ;
label_0x49bfe0: ;
label_0x49bfe8: ;
label_0x49c044: ;
label_0x49c04c: ;
label_0x49c084: ;
label_0x49c094: ;
label_0x49c248: ;
label_0x49c24c: ;
label_0x49c300: ;
label_0x49c368: ;
label_0x49c36c: ;
label_0x49c3e8: ;
label_0x49c498: ;
label_0x49c554: ;
label_0x49c580: ;
label_0x49c584: ;
label_0x49c928: ;
label_0x49ca84: ;
label_0x49cb74: ;
label_0x49cc68: ;
label_0x49cdd8: ;
label_0x49cde0: ;
label_0x49ce9c: ;
label_0x49cea4: ;
label_0x49d268: ;
label_0x49d284: ;
label_0x49d28c: ;
label_0x49d3e4: ;
label_0x49d404: ;
label_0x49d528: ;
label_0x49d53c: ;
label_0x49d574: ;
label_0x49d5f4: ;
label_0x49d6c4: ;
label_0x49d7b4: ;
label_0x49d834: ;
label_0x49d858: ;
label_0x49d8b0: ;
label_0x49da18: ;
label_0x49da1c: ;
label_0x49db04: ;
label_0x49db08: ;
label_0x49db84: ;
label_0x49dc28: ;
label_0x49dc2c: ;
label_0x49dce4: ;
label_0x49dd9c: ;
label_0x49ddc0: ;
label_0x49dde4: ;
label_0x49de40: ;
label_0x49deb4: ;
label_0x49df1c: ;
label_0x49dfac: ;
label_0x49dfec: ;
label_0x49e028: ;
label_0x49e080: ;
label_0x49e084: ;
label_0x49e088: ;
label_0x49e0c8: ;
label_0x49e0f4: ;
label_0x49e10c: ;
label_0x49e120: ;
label_0x49e244: ;
label_0x49e25c: ;
label_0x49e27c: ;
label_0x49e280: ;
label_0x49e368: ;
label_0x49e384: ;
label_0x49e5dc: ;
label_0x49e718: ;
label_0x49e8d0: ;
label_0x49e9dc: ;
label_0x49ec64: ;
label_0x49ed74: ;
label_0x49ee88: ;
label_0x49f094: ;
label_0x49f0e8: ;
label_0x49f154: ;
label_0x49f180: ;
label_0x49f1cc: ;
label_0x49f350: ;
label_0x49f380: ;
label_0x49f4bc: ;
label_0x49f6c8: ;
label_0x49f6f4: ;
label_0x49f948: ;
label_0x49f964: ;
label_0x49f9ac: ;
label_0x49f9b4: ;
label_0x49fafc: ;
label_0x49fb80: ;
label_0x49fbf8: ;
label_0x49fc00: ;
label_0x49fc8c: ;
label_0x49fcbc: ;
label_0x49fe1c: ;
label_0x49fe20: ;
label_0x49ffdc: ;
label_0x4a0050: ;
label_0x4a0138: ;
label_0x4a02c8: ;
label_0x4a0338: ;
label_0x4a0390: ;
label_0x4a0398: ;
label_0x4a03b4: ;
label_0x4a0410: ;
label_0x4a05a4: ;
label_0x4a05a8: ;
label_0x4a05ac: ;
label_0x4a05b4: ;
label_0x4a05e8: ;
label_0x4a0600: ;
label_0x4a0630: ;
    return;
}

// [0x4a0634..0x4a0650]
- (id)interactionVC {
    return self->_interactionVC;
}

// [0x4a0650..0x4a0660]
- (void)setInteractionVC:(id)interactionVC {
    self->_interactionVC = interactionVC;
    return;
}

// [0x4a0660..0x4a067c]
- (id)nativeLikeBtn {
    return self->_nativeLikeBtn;
}

// [0x4a067c..0x4a068c]
- (void)setNativeLikeBtn:(id)nativeLikeBtn {
    self->_nativeLikeBtn = nativeLikeBtn;
    return;
}

// [0x4a068c..0x4a06a8]
- (id)nativeCommentBtn {
    return self->_nativeCommentBtn;
}

// [0x4a06a8..0x4a06b8]
- (void)setNativeCommentBtn:(id)nativeCommentBtn {
    self->_nativeCommentBtn = nativeCommentBtn;
    return;
}

// [0x4a06b8..0x4a06d4]
- (id)nativeFavBtn {
    return self->_nativeFavBtn;
}

// [0x4a06d4..0x4a06e4]
- (void)setNativeFavBtn:(id)nativeFavBtn {
    self->_nativeFavBtn = nativeFavBtn;
    return;
}

// [0x4a06e4..0x4a0700]
- (id)nativeShareBtn {
    return self->_nativeShareBtn;
}

// [0x4a0700..0x4a0710]
- (void)setNativeShareBtn:(id)nativeShareBtn {
    self->_nativeShareBtn = nativeShareBtn;
    return;
}

// [0x4a0710..0x4a072c]
- (id)nativeMusicBtn {
    return self->_nativeMusicBtn;
}

// [0x4a072c..0x4a073c]
- (void)setNativeMusicBtn:(id)nativeMusicBtn {
    self->_nativeMusicBtn = nativeMusicBtn;
    return;
}

// [0x4a073c..0x4a0758]
- (id)nativeAvatarBtn {
    return self->_nativeAvatarBtn;
}

// [0x4a0758..0x4a0768]
- (void)setNativeAvatarBtn:(id)nativeAvatarBtn {
    self->_nativeAvatarBtn = nativeAvatarBtn;
    return;
}

// [0x4a0768..0x4a0784]
- (id)nativeFollowBtn {
    return self->_nativeFollowBtn;
}

// [0x4a0784..0x4a0794]
- (void)setNativeFollowBtn:(id)nativeFollowBtn {
    self->_nativeFollowBtn = nativeFollowBtn;
    return;
}

// [0x4a0794..0x4a07b0]
- (id)nativeAvatarElement {
    return self->_nativeAvatarElement;
}

// [0x4a07b0..0x4a07c0]
- (void)setNativeAvatarElement:(id)nativeAvatarElement {
    self->_nativeAvatarElement = nativeAvatarElement;
    return;
}

// [0x4a07c0..0x4a07dc]
- (id)nativeAuthorElement {
    return self->_nativeAuthorElement;
}

// [0x4a07dc..0x4a07ec]
- (void)setNativeAuthorElement:(id)nativeAuthorElement {
    self->_nativeAuthorElement = nativeAuthorElement;
    return;
}

// [0x4a07ec..0x4a0808]
- (id)nativeAuthorBtn {
    return self->_nativeAuthorBtn;
}

// [0x4a0808..0x4a0818]
- (void)setNativeAuthorBtn:(id)nativeAuthorBtn {
    self->_nativeAuthorBtn = nativeAuthorBtn;
    return;
}

// [0x4a0818..0x4a0834]
- (id)nativeLeftStack {
    return self->_nativeLeftStack;
}

// [0x4a0834..0x4a0844]
- (void)setNativeLeftStack:(id)nativeLeftStack {
    self->_nativeLeftStack = nativeLeftStack;
    return;
}

// [0x4a0844..0x4a0860]
- (id)nativeBottomStack {
    return self->_nativeBottomStack;
}

// [0x4a0860..0x4a0870]
- (void)setNativeBottomStack:(id)nativeBottomStack {
    self->_nativeBottomStack = nativeBottomStack;
    return;
}

// [0x4a0870..0x4a088c]
- (id)nativePoiAnchorView {
    return self->_nativePoiAnchorView;
}

// [0x4a088c..0x4a089c]
- (void)setNativePoiAnchorView:(id)nativePoiAnchorView {
    self->_nativePoiAnchorView = nativePoiAnchorView;
    return;
}

// [0x4a089c..0x4a08a8]
- (id)boundPoiID {
    return self->_boundPoiID;
}

// [0x4a08a8..0x4a08b4]
- (void)setBoundPoiID:(id)boundPoiID {
    self->_boundPoiID = boundPoiID;
    return;
}

// [0x4a08b4..0x4a08c0]
- (id)poiAnchorBtn {
    return self->_poiAnchorBtn;
}

// [0x4a08c0..0x4a08ec]
- (void)setPoiAnchorBtn:(id)poiAnchorBtn {
    self->_poiAnchorBtn = poiAnchorBtn;
    return;
}

// [0x4a08ec..0x4a0908]
- (id)nativeDanmakuView {
    return self->_nativeDanmakuView;
}

// [0x4a0908..0x4a0918]
- (void)setNativeDanmakuView:(id)nativeDanmakuView {
    self->_nativeDanmakuView = nativeDanmakuView;
    return;
}

// [0x4a0918..0x4a0924]
- (id)danmakuGlass {
    return self->_danmakuGlass;
}

// [0x4a0924..0x4a0950]
- (void)setDanmakuGlass:(id)danmakuGlass {
    self->_danmakuGlass = danmakuGlass;
    return;
}

// [0x4a0950..0x4a095c]
- (NSInteger)lastDanmakuGlassMode {
    return self->_lastDanmakuGlassMode;
}

// [0x4a095c..0x4a0968]
- (void)setLastDanmakuGlassMode:(NSInteger)lastDanmakuGlassMode {
    self->_lastDanmakuGlassMode = lastDanmakuGlassMode;
    return;
}

// [0x4a0968..0x4a0974]
- (id)danmakuBtn {
    return self->_danmakuBtn;
}

// [0x4a0974..0x4a09a0]
- (void)setDanmakuBtn:(id)danmakuBtn {
    self->_danmakuBtn = danmakuBtn;
    return;
}

// [0x4a09a0..0x4a09ac]
- (id)musicDiscGlass {
    return self->_musicDiscGlass;
}

// [0x4a09ac..0x4a09d8]
- (void)setMusicDiscGlass:(id)musicDiscGlass {
    self->_musicDiscGlass = musicDiscGlass;
    return;
}

// [0x4a09d8..0x4a09e4]
- (id)musicDiscBtn {
    return self->_musicDiscBtn;
}

// [0x4a09e4..0x4a0a10]
- (void)setMusicDiscBtn:(id)musicDiscBtn {
    self->_musicDiscBtn = musicDiscBtn;
    return;
}

// [0x4a0a10..0x4a0a1c]
- (id)musicCoverIV {
    return self->_musicCoverIV;
}

// [0x4a0a1c..0x4a0a48]
- (void)setMusicCoverIV:(id)musicCoverIV {
    self->_musicCoverIV = musicCoverIV;
    return;
}

// [0x4a0a48..0x4a0a54]
- (NSInteger)lastMusicGlassMode {
    return self->_lastMusicGlassMode;
}

// [0x4a0a54..0x4a0a60]
- (void)setLastMusicGlassMode:(NSInteger)lastMusicGlassMode {
    self->_lastMusicGlassMode = lastMusicGlassMode;
    return;
}

// [0x4a0a60..0x4a0a6c]
- (id)loadedMusicURL {
    return self->_loadedMusicURL;
}

// [0x4a0a6c..0x4a0a78]
- (void)setLoadedMusicURL:(id)loadedMusicURL {
    self->_loadedMusicURL = loadedMusicURL;
    return;
}

// [0x4a0a78..0x4a0a84]
- (id)boundMusicID {
    return self->_boundMusicID;
}

// [0x4a0a84..0x4a0a90]
- (void)setBoundMusicID:(id)boundMusicID {
    self->_boundMusicID = boundMusicID;
    return;
}

// [0x4a0a90..0x4a0aac]
- (id)nativeDescRow {
    return self->_nativeDescRow;
}

// [0x4a0aac..0x4a0abc]
- (void)setNativeDescRow:(id)nativeDescRow {
    self->_nativeDescRow = nativeDescRow;
    return;
}

// [0x4a0abc..0x4a0ad8]
- (id)nativeRiskRow {
    return self->_nativeRiskRow;
}

// [0x4a0ad8..0x4a0ae8]
- (void)setNativeRiskRow:(id)nativeRiskRow {
    self->_nativeRiskRow = nativeRiskRow;
    return;
}

// [0x4a0ae8..0x4a0af4]
- (id)nativeRiskText {
    return self->_nativeRiskText;
}

// [0x4a0af4..0x4a0b00]
- (void)setNativeRiskText:(id)nativeRiskText {
    self->_nativeRiskText = nativeRiskText;
    return;
}

// [0x4a0b00..0x4a0b0c]
- (id)authorContainer {
    return self->_authorContainer;
}

// [0x4a0b0c..0x4a0b38]
- (void)setAuthorContainer:(id)authorContainer {
    self->_authorContainer = authorContainer;
    return;
}

// [0x4a0b38..0x4a0b44]
- (id)avatarBtn {
    return self->_avatarBtn;
}

// [0x4a0b44..0x4a0b70]
- (void)setAvatarBtn:(id)avatarBtn {
    self->_avatarBtn = avatarBtn;
    return;
}

// [0x4a0b70..0x4a0b7c]
- (id)avatarRingView {
    return self->_avatarRingView;
}

// [0x4a0b7c..0x4a0ba8]
- (void)setAvatarRingView:(id)avatarRingView {
    self->_avatarRingView = avatarRingView;
    return;
}

// [0x4a0ba8..0x4a0bb4]
- (id)avatarRingGrad {
    return self->_avatarRingGrad;
}

// [0x4a0bb4..0x4a0be0]
- (void)setAvatarRingGrad:(id)avatarRingGrad {
    self->_avatarRingGrad = avatarRingGrad;
    return;
}

// [0x4a0be0..0x4a0bec]
- (id)avatarLiveBadge {
    return self->_avatarLiveBadge;
}

// [0x4a0bec..0x4a0c18]
- (void)setAvatarLiveBadge:(id)avatarLiveBadge {
    self->_avatarLiveBadge = avatarLiveBadge;
    return;
}

// [0x4a0c18..0x4a0c24]
- (id)avatarIV {
    return self->_avatarIV;
}

// [0x4a0c24..0x4a0c50]
- (void)setAvatarIV:(id)avatarIV {
    self->_avatarIV = avatarIV;
    return;
}

// [0x4a0c50..0x4a0c5c]
- (id)nicknameBtn {
    return self->_nicknameBtn;
}

// [0x4a0c5c..0x4a0c88]
- (void)setNicknameBtn:(id)nicknameBtn {
    self->_nicknameBtn = nicknameBtn;
    return;
}

// [0x4a0c88..0x4a0c94]
- (id)verifiedBadgeIV {
    return self->_verifiedBadgeIV;
}

// [0x4a0c94..0x4a0cc0]
- (void)setVerifiedBadgeIV:(id)verifiedBadgeIV {
    self->_verifiedBadgeIV = verifiedBadgeIV;
    return;
}

// [0x4a0cc0..0x4a0ccc]
- (id)riskPillLabel {
    return self->_riskPillLabel;
}

// [0x4a0ccc..0x4a0cf8]
- (void)setRiskPillLabel:(id)riskPillLabel {
    self->_riskPillLabel = riskPillLabel;
    return;
}

// [0x4a0cf8..0x4a0d04]
- (id)riskNoticeLabel {
    return self->_riskNoticeLabel;
}

// [0x4a0d04..0x4a0d30]
- (void)setRiskNoticeLabel:(id)riskNoticeLabel {
    self->_riskNoticeLabel = riskNoticeLabel;
    return;
}

// [0x4a0d30..0x4a0d3c]
- (id)handleLabel {
    return self->_handleLabel;
}

// [0x4a0d3c..0x4a0d68]
- (void)setHandleLabel:(id)handleLabel {
    self->_handleLabel = handleLabel;
    return;
}

// [0x4a0d68..0x4a0d74]
- (id)dateInlineLabel {
    return self->_dateInlineLabel;
}

// [0x4a0d74..0x4a0da0]
- (void)setDateInlineLabel:(id)dateInlineLabel {
    self->_dateInlineLabel = dateInlineLabel;
    return;
}

// [0x4a0da0..0x4a0dac]
- (id)followGlass {
    return self->_followGlass;
}

// [0x4a0dac..0x4a0dd8]
- (void)setFollowGlass:(id)followGlass {
    self->_followGlass = followGlass;
    return;
}

// [0x4a0dd8..0x4a0de4]
- (id)followPillBtn {
    return self->_followPillBtn;
}

// [0x4a0de4..0x4a0e10]
- (void)setFollowPillBtn:(id)followPillBtn {
    self->_followPillBtn = followPillBtn;
    return;
}

// [0x4a0e10..0x4a0e1c]
- (BOOL)followGlassReady {
    return self->_followGlassReady;
}

// [0x4a0e1c..0x4a0e28]
- (void)setFollowGlassReady:(BOOL)followGlassReady {
    self->_followGlassReady = followGlassReady;
    return;
}

// [0x4a0e28..0x4a0e34]
- (id)captionLabel {
    return self->_captionLabel;
}

// [0x4a0e34..0x4a0e60]
- (void)setCaptionLabel:(id)captionLabel {
    self->_captionLabel = captionLabel;
    return;
}

// [0x4a0e60..0x4a0e6c]
- (id)captionTap {
    return self->_captionTap;
}

// [0x4a0e6c..0x4a0e98]
- (void)setCaptionTap:(id)captionTap {
    self->_captionTap = captionTap;
    return;
}

// [0x4a0e98..0x4a0ea4]
- (id)captionLongPress {
    return self->_captionLongPress;
}

// [0x4a0ea4..0x4a0ed0]
- (void)setCaptionLongPress:(id)captionLongPress {
    self->_captionLongPress = captionLongPress;
    return;
}

// [0x4a0ed0..0x4a0edc]
- (id)nicknameLongPress {
    return self->_nicknameLongPress;
}

// [0x4a0edc..0x4a0f08]
- (void)setNicknameLongPress:(id)nicknameLongPress {
    self->_nicknameLongPress = nicknameLongPress;
    return;
}

// [0x4a0f08..0x4a0f14]
- (id)dateBottomLabel {
    return self->_dateBottomLabel;
}

// [0x4a0f14..0x4a0f40]
- (void)setDateBottomLabel:(id)dateBottomLabel {
    self->_dateBottomLabel = dateBottomLabel;
    return;
}

// [0x4a0f40..0x4a0f4c]
- (id)dateFollowLabel {
    return self->_dateFollowLabel;
}

// [0x4a0f4c..0x4a0f78]
- (void)setDateFollowLabel:(id)dateFollowLabel {
    self->_dateFollowLabel = dateFollowLabel;
    return;
}

// [0x4a0f78..0x4a0f84]
- (BOOL)captionExpanded {
    return self->_captionExpanded;
}

// [0x4a0f84..0x4a0f90]
- (void)setCaptionExpanded:(BOOL)captionExpanded {
    self->_captionExpanded = captionExpanded;
    return;
}

// [0x4a0f90..0x4a0f9c]
- (id)rawCaptionText {
    return self->_rawCaptionText;
}

// [0x4a0f9c..0x4a0fa8]
- (void)setRawCaptionText:(id)rawCaptionText {
    self->_rawCaptionText = rawCaptionText;
    return;
}

// [0x4a0fa8..0x4a0fb4]
- (id)captionLinks {
    return self->_captionLinks;
}

// [0x4a0fb4..0x4a0fc0]
- (void)setCaptionLinks:(id)captionLinks {
    self->_captionLinks = captionLinks;
    return;
}

// [0x4a0fc0..0x4a0fcc]
- (NSUInteger)captionVisibleLen {
    return self->_captionVisibleLen;
}

// [0x4a0fcc..0x4a0fd8]
- (void)setCaptionVisibleLen:(NSUInteger)captionVisibleLen {
    self->_captionVisibleLen = captionVisibleLen;
    return;
}

// [0x4a0fd8..0x4a0fe4]
- (id)actionBar {
    return self->_actionBar;
}

// [0x4a0fe4..0x4a1010]
- (void)setActionBar:(id)actionBar {
    self->_actionBar = actionBar;
    return;
}

// [0x4a1010..0x4a101c]
- (id)commentPill {
    return self->_commentPill;
}

// [0x4a101c..0x4a1048]
- (void)setCommentPill:(id)commentPill {
    self->_commentPill = commentPill;
    return;
}

// [0x4a1048..0x4a1054]
- (id)repostPill {
    return self->_repostPill;
}

// [0x4a1054..0x4a1080]
- (void)setRepostPill:(id)repostPill {
    self->_repostPill = repostPill;
    return;
}

// [0x4a1080..0x4a108c]
- (id)likePill {
    return self->_likePill;
}

// [0x4a108c..0x4a10b8]
- (void)setLikePill:(id)likePill {
    self->_likePill = likePill;
    return;
}

// [0x4a10b8..0x4a10c4]
- (id)favPill {
    return self->_favPill;
}

// [0x4a10c4..0x4a10f0]
- (void)setFavPill:(id)favPill {
    self->_favPill = favPill;
    return;
}

// [0x4a10f0..0x4a10fc]
- (id)sharePill {
    return self->_sharePill;
}

// [0x4a10fc..0x4a1128]
- (void)setSharePill:(id)sharePill {
    self->_sharePill = sharePill;
    return;
}

// [0x4a1128..0x4a1134]
- (id)loadedAvatarURL {
    return self->_loadedAvatarURL;
}

// [0x4a1134..0x4a1140]
- (void)setLoadedAvatarURL:(id)loadedAvatarURL {
    self->_loadedAvatarURL = loadedAvatarURL;
    return;
}

// [0x4a1140..0x4a114c]
- (id)boundAwemeID {
    return self->_boundAwemeID;
}

// [0x4a114c..0x4a1158]
- (void)setBoundAwemeID:(id)boundAwemeID {
    self->_boundAwemeID = boundAwemeID;
    return;
}

// [0x4a1158..0x4a1164]
- (id)boundAuthorID {
    return self->_boundAuthorID;
}

// [0x4a1164..0x4a1170]
- (void)setBoundAuthorID:(id)boundAuthorID {
    self->_boundAuthorID = boundAuthorID;
    return;
}

// [0x4a1170..0x4a117c]
- (id)boundAuthorSecUID {
    return self->_boundAuthorSecUID;
}

// [0x4a117c..0x4a1188]
- (void)setBoundAuthorSecUID:(id)boundAuthorSecUID {
    self->_boundAuthorSecUID = boundAuthorSecUID;
    return;
}

// [0x4a1188..0x4a1194]
- (id)boundAuthorModel {
    return self->_boundAuthorModel;
}

// [0x4a1194..0x4a11c0]
- (void)setBoundAuthorModel:(id)boundAuthorModel {
    self->_boundAuthorModel = boundAuthorModel;
    return;
}

// [0x4a11c0..0x4a11cc]
- (id)boundLiveRoomID {
    return self->_boundLiveRoomID;
}

// [0x4a11cc..0x4a11d8]
- (void)setBoundLiveRoomID:(id)boundLiveRoomID {
    self->_boundLiveRoomID = boundLiveRoomID;
    return;
}

// [0x4a11d8..0x4a11e4]
- (BOOL)boundIsLive {
    return self->_boundIsLive;
}

// [0x4a11e4..0x4a11f0]
- (void)setBoundIsLive:(BOOL)boundIsLive {
    self->_boundIsLive = boundIsLive;
    return;
}

// [0x4a11f0..0x4a11fc]
- (BOOL)boundHasStory {
    return self->_boundHasStory;
}

// [0x4a11fc..0x4a1208]
- (void)setBoundHasStory:(BOOL)boundHasStory {
    self->_boundHasStory = boundHasStory;
    return;
}

// [0x4a1208..0x4a1214]
- (BOOL)isDigged {
    return self->_isDigged;
}

// [0x4a1214..0x4a1220]
- (void)setIsDigged:(BOOL)isDigged {
    self->_isDigged = isDigged;
    return;
}

// [0x4a1220..0x4a122c]
- (BOOL)isCollected {
    return self->_isCollected;
}

// [0x4a122c..0x4a1238]
- (void)setIsCollected:(BOOL)isCollected {
    self->_isCollected = isCollected;
    return;
}

// [0x4a1238..0x4a1244]
- (BOOL)isFollowed {
    return self->_isFollowed;
}

// [0x4a1244..0x4a1250]
- (void)setIsFollowed:(BOOL)isFollowed {
    self->_isFollowed = isFollowed;
    return;
}

// [0x4a1250..0x4a125c]
- (BOOL)isReposted {
    return self->_isReposted;
}

// [0x4a125c..0x4a1268]
- (void)setIsReposted:(BOOL)isReposted {
    self->_isReposted = isReposted;
    return;
}

// [0x4a1268..0x4a1274]
- (NSInteger)likedPresetIdx {
    return self->_likedPresetIdx;
}

// [0x4a1274..0x4a1280]
- (void)setLikedPresetIdx:(NSInteger)likedPresetIdx {
    self->_likedPresetIdx = likedPresetIdx;
    return;
}

// [0x4a1280..0x4a128c]
- (id)lastLayoutSig {
    return self->_lastLayoutSig;
}

// [0x4a128c..0x4a1298]
- (void)setLastLayoutSig:(id)lastLayoutSig {
    self->_lastLayoutSig = lastLayoutSig;
    return;
}


@end
