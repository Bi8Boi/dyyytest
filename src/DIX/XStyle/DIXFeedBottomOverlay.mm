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
    r1 = [arg0[0x20] isIdleCollapsed];
    if ((r1 & 1)) goto label_0x493f54;
    r2 = [arg0[0x20] collapsedAvatarIV];
    r3 = [(id)r2 setHidden:1];

label_0x493f54: ;
    r4 = [arg0[0x20] capsuleGlass];
    r5 = [(id)r4 setTransform:&local_0x0];
    r6 = [arg0[0x20] extraCircleGlass];
    r7 = [(id)r6 setTransform:&local_0x0];
    r8 = [arg0[0x20] extraSearchGlass];
    r9 = [(id)r8 setTransform:&local_0x0];
    r10 = [arg0[0x20] window];
    if (!r10) goto label_0x49401c;
    r11 = [arg0[0x20] capsuleGlass];
    r12 = [(id)r11 isHidden];
    if ((r12 & 1)) goto label_0x49401c;
    r13 = [arg0[0x20] capsuleGlass];
    r14 = hook_or_fn_0x492394(r13, 1, 1);
    r15 = [arg0[0x20] capsuleGlass];
    r16 = hook_or_fn_0x45f5ac(r15, 1, 1);

label_0x49401c: ;
    r17 = [arg0[0x20] window];
    if (!r17) goto label_0x49410c;
    r18 = [arg0[0x20] extraCircleGlass];
    r19 = [(id)r18 isHidden];
    if (!(r19 & 1)) goto label_0x494050;
    goto label_0x494108;

label_0x494050: ;
    r20 = [arg0[0x20] isIdleCollapsed];
    if ((r20 & 1)) goto label_0x49410c;
    r21 = [arg0[0x20] expandedExtraFrame];
    r22 = DY_SDK_CALL(CGRectGetWidth, r21);
    r23 = [arg0[0x20] expandedExtraFrame];
    r24 = DY_SDK_CALL(CGRectGetHeight, r23);
    r25 = [arg0[0x20] extraCircleGlass];
    r26 = [(id)r25 setBounds:v2];
    r27 = [arg0[0x20] extraCircleGlass];
    r28 = [(id)r27 bounds];
    r29 = [arg0[0x20] extraCircleBtn];
    r30 = [(id)r29 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r31 = [arg0[0x20] extraCircleGlass];
    r32 = hook_or_fn_0x492394(r31, 1, 1);
    r33 = [arg0[0x20] extraCircleGlass];
    r34 = hook_or_fn_0x45f5ac(r33, 1, 1);

label_0x49410c: ;
    r35 = [arg0[0x20] window];
    if (!r35) goto label_0x4941fc;
    r36 = [arg0[0x20] extraSearchGlass];
    r37 = [(id)r36 isHidden];
    if (!(r37 & 1)) goto label_0x494140;
    goto label_0x4941f8;

label_0x494140: ;
    r38 = [arg0[0x20] isIdleCollapsed];
    if ((r38 & 1)) goto label_0x4941fc;
    r39 = [arg0[0x20] expandedSearchFrame];
    r40 = DY_SDK_CALL(CGRectGetWidth, r39);
    r41 = [arg0[0x20] expandedSearchFrame];
    r42 = DY_SDK_CALL(CGRectGetHeight, r41);
    r43 = [arg0[0x20] extraSearchGlass];
    r44 = [(id)r43 setBounds:v2];
    r45 = [arg0[0x20] extraSearchGlass];
    r46 = [(id)r45 bounds];
    r47 = [arg0[0x20] extraSearchBtn];
    r48 = [(id)r47 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r49 = [arg0[0x20] extraSearchGlass];
    r50 = hook_or_fn_0x492394(r49, 1, 1);
    r51 = [arg0[0x20] extraSearchGlass];
    r52 = hook_or_fn_0x45f5ac(r51, 1, 1);

label_0x4941fc: ;
    r53 = [arg0[0x20] syncMarqueeRims];
    return r53;

label_0x494108: ;
label_0x4941f8: ;
    return (DYVal)DYVal();
}

// [0x49420c..0x494254]
DYVal hook_or_fn_0x49420c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x494248;
    r1 = [(id)*(arg0 + 0x20) isDraggingSelect];
    if ((r1 & 1)) goto label_0x494248;
    if ((g_data_0x88bf39 & 1)) goto label_0x494248;
    r2 = hook_or_fn_0x45c014(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x494248;
    r3 = [(id)*(arg0 + 0x20) setIdleCollapsed:1 animated:1];

label_0x494248: ;
    return *(arg0 + 0x20);
}

// [0x494254..0x4942d0]
DYVal hook_or_fn_0x494254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x4942b8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x4942b8;
    r2 = [(id)arg1 hasPrefix:@"_"];
    if ((r2 & 1)) goto label_0x494298;
    r3 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, @"_", arg3);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3, @"_", arg3);
    if (!(r4 & 1)) goto label_0x4942b8;
    r5 = [(id)arg0 valueForKey:arg1];
    goto label_0x4942bc;
    r6 = DY_SDK_CALL(objc_begin_catch, r5, r3, arg1, arg3);
    r7 = DY_SDK_CALL(objc_end_catch, r6, r3, arg1, arg3);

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
    r1 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x494444;

label_0x494320: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x49433c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x49433c: ;
    r3 = hook_or_fn_0x494254(arg0, v8[0]);
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x4943f0;
    r6 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r6) goto label_0x494410;

label_0x494390: ;
    if ((*v8) == (*v8)) goto label_0x4943a0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if (!(r9 & 1)) goto label_0x4943c0;
    r10 = [(*v8)[0] hasPrefix:@"http"];
    if (r10) goto label_0x4943f8;
    if ((0 + 1) < r6) goto label_0x494394;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r11) goto label_0x494390;
    goto label_0x494414;
    goto label_0x494424;
    goto label_0x494414;

label_0x494410: ;
    if (!1) goto label_0x494448;
    if ((0 + 1) < r1) goto label_0x494328;
    r12 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x494320;

label_0x494444: ;
    if ((*stack_chk_guard) != v8) goto label_0x494464;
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
    r1 = [(id)arg1 length];
    if (r1 < 64) goto label_0x4944e0;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x4944dc;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg1, arg3);
    return arg1;

label_0x4944dc: ;
label_0x4944e0: ;
    return (DYVal)DYVal();
}

// [0x4944ec..0x494558]
DYVal hook_or_fn_0x4944ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)*(arg0 + 0x28) setCachedAvatar:arg0[0x20]];
    r2 = [(id)*(arg0 + 0x28) meAvatarIV];
    r3 = [(id)r2 setImage:arg0[0x20]];
    r4 = [(id)*(arg0 + 0x28) collapsedAvatarIV];
    r5 = [(id)r4 setImage:arg0[0x20]];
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
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4945fc;

label_0x4945bc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4945cc;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x494558((*v8)[0], arg1, (arg2 + 1));
    if (r5) goto label_0x494608;
    if ((0 + 1) < r3) goto label_0x4945c0;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4945bc;
    goto label_0x49460c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x494628;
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
    r2 = [(id)arg3 addObject:arg0];
    goto label_0x4946c4;
    r3 = [(id)arg0 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x4946c0;

label_0x49468c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x49469c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x49462c((*v8)[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r4) goto label_0x494690;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x49468c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4946e0;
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
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x494758;
    r4 = hook_or_fn_0x494254(arg0, @"imageNameString");
    r5 = [(id)arg0 accessibilityLabel];
    r6 = [UIControl class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x494798;
    r8 = [(id)arg0 isSelected];
    goto label_0x49479c;

label_0x494790: ;
    goto label_0x494830;

label_0x494798: ;

label_0x49479c: ;
    r9 = [(id)r4 hasPrefix:@"icon_home_like_after"];
    if ((r9 & 1)) goto label_0x4947bc;
    r10 = [(id)r4 containsString:@"like_after"];
    if (!r10) goto label_0x4947cc;

label_0x4947bc: ;
    if (!arg1) goto label_0x494824;

label_0x4947c0: ;
    *arg1 = 1;
    goto label_0x494828;

label_0x4947cc: ;
    r11 = [(id)r4 hasPrefix:@"icon_home_like_before"];
    if ((r11 & 1)) goto label_0x4947fc;
    r12 = [(id)r4 hasPrefix:@"img_like_mask"];
    if ((r12 & 1)) goto label_0x4947fc;
    r13 = [(id)r4 containsString:@"home_like"];
    if (!r13) goto label_0x494840;

label_0x4947fc: ;
    if (!arg1) goto label_0x494824;
    if ((0 & 1)) goto label_0x4947c0;
    r14 = [((r5 == 0) ? @"" : r5) containsString:@"已赞"];
    if ((r14 & 1)) goto label_0x4947c0;
    r15 = [((r5 == 0) ? @"" : r5) containsString:@"取消赞"];
    if (r15) goto label_0x4947c0;

label_0x494824: ;
    return 0;

label_0x494840: ;
    r16 = [(id)r4 hasPrefix:@"icon_home_comment"];
    if ((r16 & 1)) goto label_0x49485c;
    r17 = [(id)r4 containsString:@"comment"];
    if (!(r17 & 1)) goto label_0x494864;

label_0x49485c: ;
    goto label_0x494828;

label_0x494864: ;
    r18 = [(id)r4 hasPrefix:@"icon_home_favorite_v2"];
    if ((r18 & 1)) goto label_0x4948a4;
    r19 = [(id)r4 hasPrefix:@"icon_home_favorite_active"];
    if ((r19 & 1)) goto label_0x4948a4;
    r20 = [(id)r4 containsString:@"favorite_after"];
    if ((r20 & 1)) goto label_0x4948a4;
    r21 = [(id)r4 containsString:@"collect_after"];
    if (!r21) goto label_0x4948b4;

label_0x4948a4: ;
    if (!arg1) goto label_0x4948ac;
    *arg1 = 1;

label_0x4948ac: ;
    goto label_0x494828;

label_0x4948b4: ;
    r22 = [(id)r4 hasPrefix:@"icon_home_unfavorite_v2"];
    if ((r22 & 1)) goto label_0x4948f4;
    r23 = [(id)r4 hasPrefix:@"img_collect_mask"];
    if ((r23 & 1)) goto label_0x4948f4;
    r24 = [(id)r4 containsString:@"favorite"];
    if ((r24 & 1)) goto label_0x4948f4;
    r25 = [(id)r4 containsString:@"collect"];
    if (!r25) goto label_0x494920;

label_0x4948f4: ;
    if (!arg1) goto label_0x4948ac;
    if ((2 & 1)) goto label_0x4948a8;
    r26 = [((r5 == 0) ? @"" : r5) containsString:@"已收藏"];
    if ((r26 & 1)) goto label_0x4948a8;
    r27 = [((r5 == 0) ? @"" : r5) containsString:@"取消收藏"];
    if (r27) goto label_0x4948a8;
    goto label_0x4948ac;

label_0x494920: ;
    r28 = [(id)r4 hasPrefix:@"iconHomeShareRight"];
    if ((r28 & 1)) goto label_0x494960;
    r29 = [(id)r4 hasPrefix:@"icon_home_share"];
    if ((r29 & 1)) goto label_0x494960;
    r30 = [(id)r4 hasPrefix:@"img_share_mask"];
    if ((r30 & 1)) goto label_0x494960;
    r31 = [(id)r4 containsString:@"share"];
    if (!(r31 & 1)) goto label_0x494968;

label_0x494960: ;
    goto label_0x494828;

label_0x494968: ;
    r32 = [((r5 == 0) ? @"" : r5) containsString:@"赞"];
    if (r32) goto label_0x4947fc;
    r33 = [((r5 == 0) ? @"" : r5) containsString:@"评论"];
    if ((r33 & 1)) goto label_0x49485c;
    r34 = [((r5 == 0) ? @"" : r5) containsString:@"收藏"];
    if (r34) goto label_0x4948f4;
    r35 = [((r5 == 0) ? @"" : r5) containsString:@"分享"];
    if ((r35 & 1)) goto label_0x494960;
    r36 = [((r5 == 0) ? @"" : r5) containsString:@"转发"];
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
    r1 = [(id)arg0 window];
    if (arg0 == r1) goto label_0x494a4c;
    r2 = hook_or_fn_0x494b7c(arg0, @"AWEBaseElementView");
    if (!r2) goto label_0x494a30;
    r3 = hook_or_fn_0x494254(arg0, @"element");
    if (r3) goto label_0x494a64;

label_0x494a30: ;
    r4 = [(id)arg0 superview];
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
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x494af8;
    r3 = [(id)arg0 isHidden];
    if ((r3 & 1)) goto label_0x494af8;
    r4 = [(id)arg0 text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [(id)r6 length];
    if (r7) goto label_0x494b60;
    r8 = [(id)arg0 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x494b58;

label_0x494b14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x494b24;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x494a6c((*v8)[0], (arg1 + 1));
    r12 = [(id)r11 length];
    if (r12) goto label_0x494b5c;
    if ((0 + 1) < r9) goto label_0x494b18;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x494b14;

label_0x494b58: ;
    if ((*stack_chk_guard) != v8) goto label_0x494b78;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x494bbc;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, arg1, arg2, arg3);
    r4 = [(id)r3 isEqualToString:arg1];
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
    return DY_SDK_CALL(objc_moveWeak, (arg0 + 0x28), (arg1 + 0x28), arg2, arg3);
}

// [0x4a1448..0x4a1450]
DYVal hook_or_fn_0x4a1448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(objc_destroyWeak, (arg0 + 0x28), arg1, arg2, arg3);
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
    r1 = [(id)arg1 isHidden];
    if ((r1 & 1)) goto label_0x4a15c4;
    r2 = [(id)arg1 alpha];
    if (d0 ls 0.05) goto label_0x4a15c4;
    r3 = [(id)arg1 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, arg1, arg2, v30);
    r5 = [(id)r4 isEqualToString:@"AWEElementStackView"];
    if ((r5 & 1)) goto label_0x4a15c4;
    r6 = [(id)arg1 bounds];
    r7 = [(id)arg1 convertRect:arg0[0x28] toView:v30];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, arg1, arg0[0x28], v30);
    if (d0 < (arg0[0x40] + -360)) goto label_0x4a1550;
    r9 = DY_SDK_CALL(CGRectGetHeight, r8, arg1, arg0[0x28], v30);
    if (d0 < 24) goto label_0x4a1550;
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, arg1, arg0[0x28], v30);
    if (d0 hi 90) goto label_0x4a1550;
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, arg1, arg0[0x28], v30);
    if (d0 < 60) goto label_0x4a1550;
    r12 = hook_or_fn_0x4a1f44(arg1, 0, arg0[0x28], v30);
    if (!r12) goto label_0x4a1550;
    *(arg0[0x30][0x8] + 0x28) = arg1;
    goto label_0x4a15c0;
    r13 = [(id)arg1 subviews];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x4a15bc;

label_0x4a156c: ;
    if ((*v8) == (*arg0[0x30])) goto label_0x4a157c;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    if (!*(arg0[0x38][0x8] + 0x28)) goto label_0x4a15a8;
    r16 = (*(arg0[0x38][0x8] + 0x28)[0x10])(*(arg0[0x38][0x8] + 0x28), (*v8)[0], (arg0[0x30][0x8] + 1));
    if ((0 + 1) < r14) goto label_0x4a1570;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r17) goto label_0x4a156c;

label_0x4a15bc: ;

label_0x4a15c0: ;
    if ((*stack_chk_guard) != v8) goto label_0x4a15d8;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsXStyleHideVerifiedBadge"];
    return r2;
}

// [0x4a1618..0x4a1678] // Refs: NSFileManager
DYVal hook_or_fn_0x4a1618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSFileManager defaultManager];
    r2 = hook_or_fn_0x487314(arg0, arg1, arg2, arg3);
    r3 = [(id)r1 fileExistsAtPath:r2];
    return r3;
}

// [0x4a1678..0x4a170c] // Refs: UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x4a1678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x492c94(@"verified", arg1, arg2, arg3);
    if (!r1) goto label_0x4a16b0;
    goto label_0x4a16fc;
    r2 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:arg3];
    r3 = [UIImage systemImageNamed:@"checkmark.seal.fill" withConfiguration:r2];
    r4 = [(id)r3 imageWithRenderingMode:2];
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
    r1 = [(id)arg1 length];
    if (r1 < 64) goto label_0x4a178c;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x4a1788;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x496434;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r1->_likedPresetIdx = -1;
    r5 = [[UIView alloc] initWithFrame:CGRectMake(frame, d1, d2, d3)];
    r1->_authorContainer = r5;
    r6 = [r1->_authorContainer setClipsToBounds:0];
    r7 = [(id)r1 addSubview:r1->_authorContainer];
    r8 = [UIButton buttonWithType:0];
    r1->_avatarBtn = r8;
    r9 = [r1->_avatarBtn setFrame:CGRectMake(0.0, 2, 40, d3)];
    r10 = [r1->_avatarBtn setClipsToBounds:0];
    r11 = [r1->_avatarBtn addTarget:r1 action:@selector(handleAvatarTap) forControlEvents:64];
    r12 = [r1->_authorContainer addSubview:r1->_avatarBtn];
    r13 = [[UIView alloc] initWithFrame:CGRectMake(-3, -3, 46, d3)];
    r1->_avatarRingView = r13;
    r14 = [r1->_avatarRingView setUserInteractionEnabled:0];
    r15 = [r1->_avatarRingView setHidden:1];
    r16 = CAGradientLayer.layer;
    r1->_avatarRingGrad = r16;
    r17 = [r1->_avatarRingView bounds];
    r18 = [r1->_avatarRingGrad setFrame:CGRectMake(-3, -3, 46, d3)];
    r19 = [UIColor colorWithRed:1 green:@selector(handleAvatarTap) blue:64 alpha:v5];
    r20 = [(id)r19 CGColor];
    r21 = [UIColor colorWithRed:1 green:@selector(handleAvatarTap) blue:64 alpha:v5];
    r22 = [(id)r21 CGColor];
    r23 = [UIColor colorWithRed:1 green:@selector(handleAvatarTap) blue:64 alpha:v5];
    r24 = [(id)r23 CGColor];
    r25 = [UIColor colorWithRed:1 green:@selector(handleAvatarTap) blue:64 alpha:v5];
    r26 = [(id)r25 CGColor];
    r27 = [NSArray arrayWithObjects:(v29 - 0xc0) count:4];
    r28 = [r1->_avatarRingGrad setColors:r27];
    r29 = [r1->_avatarRingGrad setStartPoint:r27];
    r30 = [r1->_avatarRingGrad setEndPoint:r27];
    r31 = CAShapeLayer.layer;
    r32 = [(id)r31 setLineWidth:r27];
    r33 = [UIColor clearColor];
    r34 = [(id)r33 CGColor];
    r35 = [(id)r31 setFillColor:r34];
    r36 = [UIColor blackColor];
    r37 = [(id)r36 CGColor];
    r38 = [(id)r31 setStrokeColor:r37];
    r39 = [r1->_avatarRingView bounds];
    r40 = DY_SDK_CALL(CGRectInset, r39, @selector(initWithFrame:), r37, 4);
    r41 = [UIBezierPath bezierPathWithOvalInRect:r37];
    r42 = [(id)r41 CGPath];
    r43 = [(id)r31 setPath:r42];
    r44 = [r1->_avatarRingGrad setMask:r31];
    r45 = [r1->_avatarRingView layer];
    r46 = [(id)r45 addSublayer:r1->_avatarRingGrad];
    r47 = [r1->_avatarBtn addSubview:r1->_avatarRingView];
    r48 = [r1->_avatarBtn bounds];
    r49 = [[UIImageView alloc] initWithFrame:CGRectMake(2.2, 0.0, 0.706, 1)];
    r1->_avatarIV = r49;
    r50 = [r1->_avatarIV layer];
    r51 = [(id)r50 setCornerRadius:20];
    r52 = [r1->_avatarIV setClipsToBounds:1];
    r53 = [r1->_avatarIV setContentMode:2];
    r54 = [UIColor colorWithWhite:2 alpha:4];
    r55 = [r1->_avatarIV setBackgroundColor:r54];
    r56 = [r1->_avatarIV layer];
    r57 = [(id)r56 setBorderWidth:0.9];
    r58 = [UIColor colorWithWhite:r54 alpha:4];
    r59 = [(id)r58 CGColor];
    r60 = [r1->_avatarIV layer];
    r61 = [(id)r60 setBorderColor:r59];
    r62 = [r1->_avatarIV setUserInteractionEnabled:0];
    r63 = [r1->_avatarBtn addSubview:r1->_avatarIV];
    r64 = [[UILabel alloc] initWithFrame:CGRectMake(6, 32, 28, 12)];
    r1->_avatarLiveBadge = r64;
    r65 = [r1->_avatarLiveBadge setText:@"LIVE"];
    r66 = [r1->_avatarLiveBadge setTextAlignment:1];
    r67 = [UIFont systemFontOfSize:1 weight:4];
    r68 = [r1->_avatarLiveBadge setFont:r67];
    r69 = [UIColor whiteColor];
    r70 = [r1->_avatarLiveBadge setTextColor:r69];
    r71 = [UIColor colorWithRed:r69 green:4 blue:64 alpha:v5];
    r72 = [r1->_avatarLiveBadge setBackgroundColor:r71];
    r73 = [r1->_avatarLiveBadge layer];
    r74 = [(id)r73 setCornerRadius:3.5];
    r75 = [r1->_avatarLiveBadge layer];
    r76 = [(id)r75 setBorderWidth:1];
    r77 = [UIColor blackColor];
    r78 = [(id)r77 CGColor];
    r79 = [r1->_avatarLiveBadge layer];
    r80 = [(id)r79 setBorderColor:r78];
    r81 = [r1->_avatarLiveBadge setClipsToBounds:1];
    r82 = [r1->_avatarLiveBadge setUserInteractionEnabled:0];
    r83 = [r1->_avatarLiveBadge setHidden:1];
    r84 = [r1->_avatarBtn addSubview:r1->_avatarLiveBadge];
    r85 = [UIButton buttonWithType:0];
    r1->_nicknameBtn = r85;
    r86 = [r1->_nicknameBtn setContentHorizontalAlignment:1];
    r87 = [UIFont systemFontOfSize:1 weight:4];
    r88 = [r1->_nicknameBtn titleLabel];
    r89 = [(id)r88 setFont:r87];
    r90 = [UIColor whiteColor];
    r91 = [r1->_nicknameBtn setTitleColor:r90 forState:0];
    r92 = [r1->_nicknameBtn titleLabel];
    r93 = [(id)r92 setLineBreakMode:4];
    r94 = [UIColor blackColor];
    r95 = [(id)r94 CGColor];
    r96 = [r1->_nicknameBtn titleLabel];
    r97 = [(id)r96 layer];
    r98 = [(id)r97 setShadowColor:r95];
    r99 = [r1->_nicknameBtn titleLabel];
    r100 = [(id)r99 layer];
    r101 = [(id)r100 setShadowOpacity:r95];
    r102 = [r1->_nicknameBtn titleLabel];
    r103 = [(id)r102 layer];
    r104 = [(id)r103 setShadowRadius:r95];
    r105 = [r1->_nicknameBtn titleLabel];
    r106 = [(id)r105 layer];
    r107 = [(id)r106 setShadowOffset:r95];
    r108 = [r1->_nicknameBtn addTarget:r1 action:@selector(handleAuthorTap) forControlEvents:64];
    r109 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleNicknameLongPress:)];
    r1->_nicknameLongPress = r109;
    r110 = [r1->_nicknameLongPress setMinimumPressDuration:r1];
    r111 = [r1->_nicknameLongPress setCancelsTouchesInView:1];
    r112 = [r1->_nicknameLongPress setDelegate:r1];
    r113 = [r1->_nicknameBtn addGestureRecognizer:r1->_nicknameLongPress];
    r114 = [r1->_authorContainer addSubview:r1->_nicknameBtn];
    r115 = hook_or_fn_0x4a1678([UIImageView alloc], @selector(initWithFrame:), r1->_nicknameBtn, @selector(handleNicknameLongPress:));
    r116 = [[UIImageView alloc] initWithImage:r115];
    r1->_verifiedBadgeIV = r116;
    r117 = [r1->_verifiedBadgeIV setContentMode:1];
    r118 = [UIColor colorWithRed:1 green:@selector(handleNicknameLongPress:) blue:64 alpha:v5];
    r119 = [r1->_verifiedBadgeIV setTintColor:r118];
    r120 = [r1->_verifiedBadgeIV setHidden:1];
    r121 = [r1->_verifiedBadgeIV setUserInteractionEnabled:0];
    r122 = [r1->_authorContainer addSubview:r1->_verifiedBadgeIV];
    r123 = [[UILabel alloc] init];
    r1->_riskPillLabel = r123;
    r124 = [UIFont systemFontOfSize:r1->_verifiedBadgeIV weight:@selector(handleNicknameLongPress:)];
    r125 = [r1->_riskPillLabel setFont:r124];
    r126 = [UIColor colorWithWhite:r124 alpha:@selector(handleNicknameLongPress:)];
    r127 = [r1->_riskPillLabel setTextColor:r126];
    r128 = [r1->_riskPillLabel setTextAlignment:1];
    r129 = [UIColor colorWithWhite:1 alpha:@selector(handleNicknameLongPress:)];
    r130 = [r1->_riskPillLabel setBackgroundColor:r129];
    r131 = [r1->_riskPillLabel layer];
    r132 = [(id)r131 setCornerRadius:7.5];
    r133 = [r1->_riskPillLabel layer];
    r134 = [(id)r133 setBorderWidth:0.5];
    r135 = [UIColor colorWithWhite:r129 alpha:@selector(handleNicknameLongPress:)];
    r136 = [(id)r135 CGColor];
    r137 = [r1->_riskPillLabel layer];
    r138 = [(id)r137 setBorderColor:r136];
    r139 = [r1->_riskPillLabel setClipsToBounds:1];
    r140 = [r1->_riskPillLabel setHidden:1];
    r141 = [r1->_riskPillLabel setUserInteractionEnabled:0];
    r142 = [r1->_authorContainer addSubview:r1->_riskPillLabel];
    r143 = [[UILabel alloc] init];
    r1->_riskNoticeLabel = r143;
    r144 = [UIFont systemFontOfSize:r1->_riskPillLabel weight:@selector(handleNicknameLongPress:)];
    r145 = [r1->_riskNoticeLabel setFont:r144];
    r146 = [UIColor colorWithWhite:r144 alpha:@selector(handleNicknameLongPress:)];
    r147 = [r1->_riskNoticeLabel setTextColor:r146];
    r148 = [r1->_riskNoticeLabel setLineBreakMode:4];
    r149 = [r1->_riskNoticeLabel setNumberOfLines:1];
    r150 = [UIColor blackColor];
    r151 = [(id)r150 CGColor];
    r152 = [r1->_riskNoticeLabel layer];
    r153 = [(id)r152 setShadowColor:r151];
    r154 = [r1->_riskNoticeLabel layer];
    r155 = [(id)r154 setShadowOpacity:r151];
    r156 = [r1->_riskNoticeLabel layer];
    r157 = [(id)r156 setShadowRadius:r151];
    r158 = [r1->_riskNoticeLabel layer];
    r159 = [(id)r158 setShadowOffset:r151];
    r160 = [r1->_riskNoticeLabel setHidden:1];
    r161 = [r1->_riskNoticeLabel setUserInteractionEnabled:0];
    r162 = [(id)r1 addSubview:r1->_riskNoticeLabel];
    r163 = [[UILabel alloc] init];
    r1->_handleLabel = r163;
    r164 = [UIFont systemFontOfSize:r1->_riskNoticeLabel weight:@selector(handleNicknameLongPress:)];
    r165 = [r1->_handleLabel setFont:r164];
    r166 = [UIColor colorWithWhite:r164 alpha:@selector(handleNicknameLongPress:)];
    r167 = [r1->_handleLabel setTextColor:r166];
    r168 = [r1->_handleLabel setLineBreakMode:4];
    r169 = [r1->_handleLabel setAdjustsFontSizeToFitWidth:1];
    r170 = [r1->_handleLabel setMinimumScaleFactor:1];
    r171 = [UIColor blackColor];
    r172 = [(id)r171 CGColor];
    r173 = [r1->_handleLabel layer];
    r174 = [(id)r173 setShadowColor:r172];
    r175 = [r1->_handleLabel layer];
    r176 = [(id)r175 setShadowOpacity:r172];
    r177 = [r1->_handleLabel layer];
    r178 = [(id)r177 setShadowRadius:r172];
    r179 = [r1->_handleLabel layer];
    r180 = [(id)r179 setShadowOffset:r172];
    r181 = [r1->_authorContainer addSubview:r1->_handleLabel];
    r182 = [[UILabel alloc] init];
    r1->_dateInlineLabel = r182;
    r183 = [UIFont systemFontOfSize:r1->_handleLabel weight:@selector(handleNicknameLongPress:)];
    r184 = [r1->_dateInlineLabel setFont:r183];
    r185 = [UIColor colorWithWhite:r183 alpha:@selector(handleNicknameLongPress:)];
    r186 = [r1->_dateInlineLabel setTextColor:r185];
    r187 = [r1->_dateInlineLabel setLineBreakMode:4];
    r188 = [r1->_dateInlineLabel setAdjustsFontSizeToFitWidth:0];
    r189 = [r1->_dateInlineLabel setMinimumScaleFactor:0];
    r190 = [UIColor blackColor];
    r191 = [(id)r190 CGColor];
    r192 = [r1->_dateInlineLabel layer];
    r193 = [(id)r192 setShadowColor:r191];
    r194 = [r1->_dateInlineLabel layer];
    r195 = [(id)r194 setShadowOpacity:r191];
    r196 = [r1->_dateInlineLabel layer];
    r197 = [(id)r196 setShadowRadius:r191];
    r198 = [r1->_dateInlineLabel layer];
    r199 = [(id)r198 setShadowOffset:r191];
    r200 = [r1->_authorContainer addSubview:r1->_dateInlineLabel];
    r201 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_followGlass = r201;
    r202 = [r1->_followGlass setClipsToBounds:1];
    r203 = [r1->_followGlass layer];
    r204 = [(id)r203 setCornerRadius:14];
    r205 = [r1->_authorContainer addSubview:r1->_followGlass];
    r206 = [UIButton buttonWithType:0];
    r1->_followPillBtn = r206;
    r207 = [r1->_followPillBtn setTitle:@"关注" forState:0];
    r208 = [UIColor whiteColor];
    r209 = [r1->_followPillBtn setTitleColor:r208 forState:0];
    r210 = [UIFont systemFontOfSize:r208 weight:0];
    r211 = [r1->_followPillBtn titleLabel];
    r212 = [(id)r211 setFont:r210];
    r213 = [r1->_followPillBtn addTarget:r1 action:@selector(handleFollowTap) forControlEvents:64];
    r214 = [r1->_followGlass contentView];
    r215 = [(id)r214 addSubview:r1->_followPillBtn];
    r216 = [[UILabel alloc] initWithFrame:CGRectMake(12.5, 1, 0.941, 1)];
    r1->_dateFollowLabel = r216;
    r217 = [UIFont systemFontOfSize:r1->_followPillBtn weight:@selector(handleFollowTap)];
    r218 = [r1->_dateFollowLabel setFont:r217];
    r219 = [UIColor colorWithWhite:r217 alpha:@selector(handleFollowTap)];
    r220 = [r1->_dateFollowLabel setTextColor:r219];
    r221 = [r1->_dateFollowLabel setLineBreakMode:4];
    r222 = [r1->_dateFollowLabel setAdjustsFontSizeToFitWidth:1];
    r223 = [r1->_dateFollowLabel setMinimumScaleFactor:1];
    r224 = [r1->_dateFollowLabel setUserInteractionEnabled:0];
    r225 = [r1->_dateFollowLabel setHidden:1];
    r226 = [UIColor blackColor];
    r227 = [(id)r226 CGColor];
    r228 = [r1->_dateFollowLabel layer];
    r229 = [(id)r228 setShadowColor:r227];
    r230 = [r1->_dateFollowLabel layer];
    r231 = [(id)r230 setShadowOpacity:r227];
    r232 = [r1->_dateFollowLabel layer];
    r233 = [(id)r232 setShadowRadius:r227];
    r234 = [r1->_dateFollowLabel layer];
    r235 = [(id)r234 setShadowOffset:r227];
    r236 = [r1->_authorContainer addSubview:r1->_dateFollowLabel];
    r237 = [[UILabel alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_captionLabel = r237;
    r238 = [r1->_captionLabel setNumberOfLines:2];
    r239 = [r1->_captionLabel setLineBreakMode:4];
    r240 = [r1->_captionLabel setUserInteractionEnabled:1];
    r241 = [UIColor blackColor];
    r242 = [(id)r241 CGColor];
    r243 = [r1->_captionLabel layer];
    r244 = [(id)r243 setShadowColor:r242];
    r245 = [r1->_captionLabel layer];
    r246 = [(id)r245 setShadowOpacity:r242];
    r247 = [r1->_captionLabel layer];
    r248 = [(id)r247 setShadowRadius:r242];
    r249 = [r1->_captionLabel layer];
    r250 = [(id)r249 setShadowOffset:r242];
    r251 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleCaptionTap:)];
    r1->_captionTap = r251;
    r252 = [r1->_captionTap setDelegate:r1];
    r253 = [r1->_captionLabel addGestureRecognizer:r1->_captionTap];
    r254 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleCaptionLongPress:)];
    r1->_captionLongPress = r254;
    r255 = [r1->_captionLongPress setMinimumPressDuration:r1];
    r256 = [r1->_captionLongPress setCancelsTouchesInView:1];
    r257 = [r1->_captionLongPress setDelegate:r1];
    r258 = [r1->_captionLabel addGestureRecognizer:r1->_captionLongPress];
    r259 = [r1->_captionTap requireGestureRecognizerToFail:r1->_captionLongPress];
    r260 = [(id)r1 addSubview:r1->_captionLabel];
    r261 = [[UILabel alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_dateBottomLabel = r261;
    r262 = [UIFont systemFontOfSize:r1->_captionLabel weight:@selector(handleCaptionLongPress:)];
    r263 = [r1->_dateBottomLabel setFont:r262];
    r264 = [UIColor colorWithWhite:r262 alpha:@selector(handleCaptionLongPress:)];
    r265 = [r1->_dateBottomLabel setTextColor:r264];
    r266 = [r1->_dateBottomLabel setLineBreakMode:4];
    r267 = [r1->_dateBottomLabel setAdjustsFontSizeToFitWidth:0];
    r268 = [r1->_dateBottomLabel setMinimumScaleFactor:0];
    r269 = [r1->_dateBottomLabel setUserInteractionEnabled:0];
    r270 = [r1->_dateBottomLabel setHidden:1];
    r271 = [UIColor blackColor];
    r272 = [(id)r271 CGColor];
    r273 = [r1->_dateBottomLabel layer];
    r274 = [(id)r273 setShadowColor:r272];
    r275 = [r1->_dateBottomLabel layer];
    r276 = [(id)r275 setShadowOpacity:r272];
    r277 = [r1->_dateBottomLabel layer];
    r278 = [(id)r277 setShadowRadius:r272];
    r279 = [r1->_dateBottomLabel layer];
    r280 = [(id)r279 setShadowOffset:r272];
    r281 = [(id)r1 addSubview:r1->_dateBottomLabel];
    r282 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_actionBar = r282;
    r283 = [r1->_actionBar setClipsToBounds:0];
    r284 = [(id)r1 addSubview:r1->_actionBar];
    *(v29 - 0xd8) = /* weak */ r1;
    r285 = [[DIXActionPillButton alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_commentPill = r285;
    r286 = [r1->_commentPill setOnTap:&local_0xc0];
    r287 = [r1->_actionBar addSubview:r1->_commentPill];
    r288 = [[DIXActionPillButton alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_repostPill = r288;
    r289 = [r1->_repostPill setOnTap:&local_0x98];
    r290 = [r1->_actionBar addSubview:r1->_repostPill];
    r291 = [[DIXActionPillButton alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_likePill = r291;
    r292 = [r1->_likePill setOnTap:&local_0x70];
    r293 = [r1->_actionBar addSubview:r1->_likePill];
    r294 = [[DIXActionPillButton alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_favPill = r294;
    r295 = [r1->_favPill setOnTap:&local_0x48];
    r296 = [r1->_actionBar addSubview:r1->_favPill];
    r297 = [[DIXActionPillButton alloc] initWithFrame:CGRectMake(0.0, 1, 0.941, 1)];
    r1->_sharePill = r297;
    r298 = [r1->_sharePill setOnTap:&local_0x20];
    r299 = [r1->_actionBar addSubview:r1->_sharePill];
    r300 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_musicDiscGlass = r300;
    r301 = [r1->_musicDiscGlass setFrame:CGRectMake(0.0, 0.0, 38, 1)];
    r302 = [(id)r1 addSubview:r1->_musicDiscGlass];
    r303 = [UIButton buttonWithType:0];
    r1->_musicDiscBtn = r303;
    r304 = [r1->_musicDiscGlass bounds];
    r305 = [r1->_musicDiscBtn setFrame:CGRectMake(0.0, 0.0, 38, 1)];
    r306 = [UIColor clearColor];
    r307 = [r1->_musicDiscBtn setBackgroundColor:r306];
    r308 = [r1->_musicDiscBtn addTarget:r1 action:@selector(handleMusicDiscTap) forControlEvents:64];
    r309 = [r1->_musicDiscGlass contentView];
    r310 = [(id)r309 addSubview:r1->_musicDiscBtn];
    r311 = [[UIImageView alloc] initWithFrame:CGRectMake(6, 6, 26, 26)];
    r1->_musicCoverIV = r311;
    r312 = [r1->_musicCoverIV layer];
    r313 = [(id)r312 setCornerRadius:13];
    r314 = [r1->_musicCoverIV setClipsToBounds:1];
    r315 = [r1->_musicCoverIV setContentMode:2];
    r316 = [UIColor colorWithWhite:2 alpha:@selector(handleMusicDiscTap)];
    r317 = [r1->_musicCoverIV setBackgroundColor:r316];
    r318 = [r1->_musicCoverIV layer];
    r319 = [(id)r318 setBorderWidth:1];
    r320 = [UIColor colorWithWhite:r316 alpha:@selector(handleMusicDiscTap)];
    r321 = [(id)r320 CGColor];
    r322 = [r1->_musicCoverIV layer];
    r323 = [(id)r322 setBorderColor:r321];
    r324 = [r1->_musicCoverIV setUserInteractionEnabled:0];
    r325 = [r1->_musicDiscBtn addSubview:r1->_musicCoverIV];
    r326 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_danmakuGlass = r326;
    r327 = [r1->_danmakuGlass setFrame:CGRectMake(0.0, 0.0, 32, 26)];
    r328 = [r1->_danmakuGlass setHidden:1];
    r329 = [r1->_danmakuGlass setUserInteractionEnabled:0];
    r1->_lastDanmakuGlassMode = -1;
    r330 = [(id)r1 addSubview:r1->_danmakuGlass];
    r331 = [UIButton buttonWithType:0];
    r1->_danmakuBtn = r331;
    r332 = [r1->_danmakuBtn setFrame:CGRectMake(0.0, 0.0, 32, 26)];
    r333 = [UIColor colorWithWhite:0 alpha:@selector(handleMusicDiscTap)];
    r334 = [r1->_danmakuBtn setBackgroundColor:r333];
    r335 = [r1->_danmakuBtn layer];
    r336 = [(id)r335 setCornerRadius:16];
    r337 = [r1->_danmakuBtn layer];
    r338 = [(id)r337 setBorderWidth:16];
    r339 = [UIColor colorWithWhite:r333 alpha:@selector(handleMusicDiscTap)];
    r340 = [(id)r339 CGColor];
    r341 = [r1->_danmakuBtn layer];
    r342 = [(id)r341 setBorderColor:r340];
    r343 = [r1->_danmakuBtn setClipsToBounds:1];
    r344 = [r1->_danmakuBtn setImageEdgeInsets:1];
    r345 = [r1->_danmakuBtn imageView];
    r346 = [(id)r345 setContentMode:1];
    r347 = [UIColor whiteColor];
    r348 = [r1->_danmakuBtn setTintColor:r347];
    r349 = [r1->_danmakuBtn setHidden:1];
    r350 = [r1->_danmakuBtn addTarget:r1 action:@selector(handleDanmakuTap) forControlEvents:64];
    r351 = [(id)r1 addSubview:r1->_danmakuBtn];
    r352 = [UIButton buttonWithType:0];
    r1->_poiAnchorBtn = r352;
    r353 = [UIColor colorWithWhite:0 alpha:@selector(handleDanmakuTap)];
    r354 = [r1->_poiAnchorBtn setBackgroundColor:r353];
    r355 = [r1->_poiAnchorBtn layer];
    r356 = [(id)r355 setCornerRadius:12];
    r357 = [r1->_poiAnchorBtn layer];
    r358 = [(id)r357 setBorderWidth:12];
    r359 = [UIColor colorWithWhite:r353 alpha:@selector(handleDanmakuTap)];
    r360 = [(id)r359 CGColor];
    r361 = [r1->_poiAnchorBtn layer];
    r362 = [(id)r361 setBorderColor:r360];
    r363 = [r1->_poiAnchorBtn setClipsToBounds:1];
    r364 = [UIFont systemFontOfSize:1 weight:@selector(handleDanmakuTap)];
    r365 = [r1->_poiAnchorBtn titleLabel];
    r366 = [(id)r365 setFont:r364];
    r367 = [r1->_poiAnchorBtn titleLabel];
    r368 = [(id)r367 setLineBreakMode:4];
    r369 = [UIColor colorWithWhite:4 alpha:@selector(handleDanmakuTap)];
    r370 = [r1->_poiAnchorBtn setTitleColor:r369 forState:0];
    r371 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:0];
    r372 = [UIImage systemImageNamed:@"mappin.and.ellipse" withConfiguration:r371];
    r373 = [r1->_poiAnchorBtn setImage:r372 forState:0];
    r374 = [UIColor colorWithRed:r372 green:0 blue:64 alpha:v5];
    r375 = [r1->_poiAnchorBtn setTintColor:r374];
    r376 = [r1->_poiAnchorBtn setContentEdgeInsets:r374];
    r377 = [r1->_poiAnchorBtn setTitleEdgeInsets:r374];
    r378 = [r1->_poiAnchorBtn setHidden:1];
    r379 = [r1->_poiAnchorBtn addTarget:r1 action:@selector(handlePoiAnchorTap) forControlEvents:64];
    r380 = [(id)r1 addSubview:r1->_poiAnchorBtn];
    if ((*stack_chk_guard) != &local_0xc0) goto label_0x496464;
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
    r1 = [self musicCoverIV];
    if (!r1) goto label_0x496598;
    r2 = [self musicDiscGlass];
    r3 = [(id)r2 isHidden];
    if ((r3 & 1)) goto label_0x496598;
    r4 = [self musicCoverIV];
    r5 = [(id)r4 layer];
    r6 = [(id)r5 animationForKey:@"dix_music_spin"];
    if (!r6) goto label_0x4965a0;

label_0x496598: ;
    return;
    r7 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r8 = [(id)r7 setFromValue:0x8025c0];
    r9 = [(id)r7 setToValue:@(6.283185307179586)];
    r10 = [(id)r7 setDuration:@(6.283185307179586)];
    r11 = [(id)r7 setRepeatCount:@(6.283185307179586)];
    r12 = [(id)r7 setRemovedOnCompletion:0];
    r13 = [self musicCoverIV];
    r14 = [(id)r13 layer];
    r15 = [(id)r14 addAnimation:r7 forKey:@"dix_music_spin"];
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
    r1 = [self rawCaptionText];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4971a8;
    if (!handleCaptionTap) goto label_0x496c48;
    r3 = [self captionLinks];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x4969c0;
    r5 = [self captionVisibleLen];
    if (!r5) goto label_0x496c48;
    r6 = [self captionLabel];
    r7 = [handleCaptionTap locationInView:r6];
    r8 = [self captionLabel];
    r9 = [self captionLinks];
    r10 = [self captionVisibleLen];
    r11 = [(id)r8 attributedText];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x4969c8;
    r13 = [(id)r9 count];
    if (!r13) goto label_0x4969c8;
    if (!r10) goto label_0x4969cc;
    r14 = [(id)r8 attributedText];
    r15 = [(id)r14 mutableCopy];
    r16 = [(id)r15 length];
    r17 = [(id)r15 enumerateAttribute:(*NSParagraphStyleAttributeName) inRange:0 options:r16 usingBlock:0];
    r18 = [[NSTextStorage alloc] initWithAttributedString:r15];
    r19 = [NSLayoutManager new];
    r20 = [(id)r8 bounds];
    r21 = DY_SDK_CALL(CGRectGetWidth, r20, v30, r15, 0);
    r22 = [[NSTextContainer alloc] initWithSize:r15];
    r23 = [(id)r22 setLineFragmentPadding:r15];
    r24 = [(id)r8 numberOfLines];
    r25 = [(id)r22 setMaximumNumberOfLines:r24];
    r26 = [(id)r19 addTextContainer:r22];
    r27 = [(id)r18 addLayoutManager:r19];
    r28 = [(id)r19 ensureLayoutForTextContainer:r22];
    r29 = [(id)r19 usedRectForTextContainer:r22];
    r30 = [(id)r8 bounds];
    r31 = DY_SDK_CALL(CGRectGetHeight, r30, v30, r22, 0);
    r32 = DY_SDK_CALL(CGRectGetHeight, r31, v30, r22, 0);
    r33 = [(id)r9 countByEnumeratingWithState:&local_0xd0 objects:&local_0x198 count:16];
    if (!r33) goto label_0x4969d4;

label_0x49686c: ;
    if ((*v8) == (*&local_0xd0)) goto label_0x49687c;
    r34 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x49687c: ;
    r35 = [v8[0] range];
    if (r35 >= r10) goto label_0x4969a4;
    r36 = [v8[0] range];
    r37 = [(id)r15 length];
    if ((r36 + v1) hi r37) goto label_0x4969a4;
    r38 = [v8[0] range];
    r39 = [v8[0] range];
    r40 = [v8[0] range];
    r41 = [(id)r19 glyphRangeForCharacterRange:r38 actualCharacterRange:((((r39 + v1) < r10) ? (r39 + v1) : r10) - r40)];
    r42 = [(id)r19 enumerateEnclosingRectsForGlyphRange:r41 withinSelectedGlyphRange:v1 inTextContainer:9223372036854775807 usingBlock:0];
    if (!g_data_0x74f778) goto label_0x496980;
    if (2.22507e-308 <= d12) goto label_0x496980;
    goto label_0x496988;

label_0x496980: ;

label_0x496988: ;
    r43 = __Block_object_dispose(&local_0x48, 8);
    r44 = __Block_object_dispose(&local_0x90, 8);
    if ((0 + 1) < r33) goto label_0x496870;
    r45 = [(id)r9 countByEnumeratingWithState:&local_0xd0 objects:&local_0x198 count:16];
    if (r45) goto label_0x49686c;
    goto label_0x4969d8;
    goto label_0x496c48;

label_0x4969cc: ;
    goto label_0x4969f4;

label_0x4969d4: ;
    if (!0) goto label_0x496c48;
    r46 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r47 = [(id)r46 impactOccurred];
    r48 = [self interactionVC];
    if (!r48) goto label_0x496cac;
    r49 = [0 text];
    r50 = [(id)r49 length];
    if (((r50 == 0) & 1)) goto label_0x496cac;
    r51 = [(id)r48 viewIfLoaded];
    r52 = hook_or_fn_0x4a39d8(r51, 0, 0);
    if (!r52) goto label_0x496cac;
    r53 = hook_or_fn_0x494254(r52, @"attributedText", 0);
    r54 = [NSAttributedString class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r54, 0);
    if (!(r55 & 1)) goto label_0x496ca4;
    r56 = [(id)r53 length];
    if (!r56) goto label_0x496ca4;
    r57 = [0 isMention];
    r58 = [0 text];
    r59 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r60 = [(id)r58 stringByTrimmingCharactersInSet:r59];
    r61 = [((r57 != 0) ? @"@" : @"#") stringByAppendingString:r60];
    r62 = [(id)r53 length];
    r63 = [(id)r53 enumerateAttribute:@"YYTextHighlight" inRange:0 options:r62 usingBlock:0];
    if (!g_data_0x4a3b28) goto label_0x4972f0;
    if (d15[0x30] != 9223372036854775807) goto label_0x497260;
    goto label_0x4972f0;

label_0x496c48: ;
    r64 = [(id)r48 captionExpanded];
    r65 = [(id)r48 setCaptionExpanded:v2];
    r66 = [(id)r48 interactionVC];
    if (((r66 == 0) & 1)) goto label_0x4971a8;
    r67 = [(id)r48 interactionVC];
    r68 = [(id)r48 syncWithInteractionVC:r67 force:1];
    goto label_0x4971a0;
    r69 = [NSMutableArray array];
    r70 = [(id)r67 isMention];
    if (!r70) goto label_0x496e04;
    r71 = [(id)r67 uid];
    r72 = [(id)r71 length];
    if (!r72) goto label_0x496cf8;
    goto label_0x496d20;

label_0x496cf8: ;
    r73 = [(id)r67 secUID];
    r74 = [(id)r73 length];
    if (((r74 == 0) & 1)) goto label_0x496e04;

label_0x496d20: ;
    r75 = [(id)r67 uid];
    r76 = [(id)r75 length];
    if (!r76) goto label_0x496e74;
    r77 = [(id)r67 secUID];
    r78 = [(id)r77 length];
    if (((r78 == 0) & 1)) goto label_0x496e78;
    r79 = [(id)r67 uid];
    r80 = [(id)r67 secUID];
    r81 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@?sec_uid=%@"];
    r82 = [(id)r69 addObject:r81];
    r83 = [(id)r67 uid];
    r84 = [(id)r67 secUID];
    r85 = [NSString stringWithFormat:@"aweme://user/profile/%@?sec_uid=%@"];
    r86 = [(id)r69 addObject:r85];
    goto label_0x496fa0;

label_0x496e04: ;
    r87 = [(id)r67 text];
    r88 = [(id)r87 length];
    if (((r88 == 0) & 1)) goto label_0x496fa8;
    r89 = [(r78 == 0)[0xc58] characterSetWithCharactersInString:@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.~"];
    r90 = [(id)r67 text];
    r91 = [(id)r90 stringByAddingPercentEncodingWithAllowedCharacters:r89];
    if (!r91) goto label_0x496f18;
    goto label_0x496f2c;

label_0x496e78: ;
    r92 = [(id)r67 uid];
    r93 = [(id)r92 length];
    if (((r93 == 0) & 1)) goto label_0x4971c0;
    r94 = [(id)r67 uid];
    r95 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@"];
    r96 = [(id)r69 addObject:r95];
    r97 = [(id)r67 uid];
    r98 = [NSString stringWithFormat:@"aweme://user/profile/%@"];
    r99 = [(id)r69 addObject:r98];
    goto label_0x496fa0;

label_0x496f18: ;
    r100 = [(id)r67 text];
    r101 = [NSString stringWithFormat:@"snssdk1128://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag"];
    r102 = [(id)r69 addObject:r101];
    r103 = [NSString stringWithFormat:@"aweme://search?keyword=%@&enter_from=homepage_hot&search_from=video_hashtag"];
    r104 = [(id)r69 addObject:r103];
    r105 = [NSString stringWithFormat:@"aweme://search?keyword=%@"];
    r106 = [(id)r69 addObject:r105];
    r107 = [(id)r69 countByEnumeratingWithState:&local_0x90 objects:&local_0x118 count:16];
    if (!r107) goto label_0x497108;

label_0x496fc4: ;
    if ((*d10) == (*d10)) goto label_0x496fd4;
    r108 = DY_SDK_CALL(objc_enumerationMutation, r69);

label_0x496fd4: ;
    r109 = [v8[0] length];
    if (!r109) goto label_0x4970ec;
    if (DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x497008;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage")) goto label_0x4970ec;

label_0x497008: ;
    r110 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x198 count:16];
    if (!r110) goto label_0x4970ec;

label_0x49702c: ;
    if ((*1.0227e-312) == (*1.0227e-312)) goto label_0x497044;
    r111 = DY_SDK_CALL(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);
    r112 = DY_SDK_CALL(NSSelectorFromString, (*1.0227e-312)[0]);
    r113 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage"), r112);
    if (!(r113 & 1)) goto label_0x4970a4;
    r114 = [DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage") methodSignatureForSelector:r112];
    if (!r114) goto label_0x4970b0;
    r115 = [(id)r114 methodReturnType];
    if (!r115) goto label_0x4970b0;
    if ((*r115) == 0x63) goto label_0x49708c;
    if ((*r115) != 0x42) goto label_0x4970b0;
    r116 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage"), r112, v8[0]);
    if ((r116 & 1)) goto label_0x497184;
    if ((0 + 1) < r110) goto label_0x497030;
    goto label_0x4970d4;
    r117 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage"), r116, v8[0]);
    goto label_0x497180;
    goto label_0x4970c0;
    if (r116 != 1) goto label_0x497398;
    r118 = DY_SDK_CALL(objc_begin_catch, r117, r116, v8[0]);
    r119 = DY_SDK_CALL(objc_end_catch, r118, r116, v8[0]);
    goto label_0x4970a4;
    r120 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x198 count:16];
    if (r120) goto label_0x49702c;
    if ((0 + 1) < r107) goto label_0x496fc8;
    r121 = [(id)r69 countByEnumeratingWithState:&local_0x90 objects:&local_0x118 count:16];
    if (r121) goto label_0x496fc4;
    r122 = [(id)r69 firstObject];
    if (!r122) goto label_0x497190;
    r123 = [(id)r69 firstObject];
    r124 = [NSURL URLWithString:r123];
    if (!r124) goto label_0x497190;
    r125 = UIApplication.sharedApplication;
    r126 = [(id)r125 openURL:r124 options:NSDictionary0__struct completionHandler:0];
    goto label_0x49718c;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x497344;
    return;

label_0x4971c0: ;
    r127 = [(id)r67 secUID];
    r128 = [(id)r127 length];
    if (((r128 == 0) & 1)) goto label_0x496fa8;
    r129 = [(id)r67 secUID];
    r130 = [(0 + 1)[0xb88] stringWithFormat:@"snssdk1128://user/profile?sec_uid=%@"];
    r131 = [(id)r69 addObject:r130];
    r132 = [(id)r67 secUID];
    r133 = [(0 + 1)[0xb88] stringWithFormat:@"aweme://user/profile?sec_uid=%@"];
    r134 = [(id)r69 addObject:r133];
    goto label_0x496fa0;
    r135 = DY_SDK_CALL(NSSelectorFromString, @"tapAction", r133);
    r136 = DY_SDK_CALL(objc_opt_respondsToSelector, (0 + 1)[0xb88], r135, r133);
    if (!(r136 & 1)) goto label_0x497298;
    r137 = DY_SDK_CALL(NSSelectorFromString, @"tapAction", r135, r133);
    r138 = objc_msgSend(v8[0x28], r137, r133);
    if (r138) goto label_0x4972c8;
    r139 = DY_SDK_CALL(NSSelectorFromString, @"highlightTapAction", r137, r133);
    r140 = DY_SDK_CALL(objc_opt_respondsToSelector, (0 + 1), r139, r133);
    if (!(r140 & 1)) goto label_0x4972e4;
    r141 = DY_SDK_CALL(NSSelectorFromString, @"highlightTapAction", r139, r133);
    r142 = objc_msgSend((0 + 1), r141, r133);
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
    r146 = DY_SDK_CALL(objc_begin_catch, v0);
    r147 = DY_SDK_CALL(objc_end_catch, r146);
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
    r1 = [self captionLongPress];
    if (gestureRecognizer == r1) goto label_0x4973f0;
    r2 = [self nicknameLongPress];
    if (gestureRecognizer == r2) goto label_0x497410;
    goto label_0x497458;
    r3 = DKPrefBool(@"DYInsLongPressCopyDescription", gestureRecognizer, shouldReceiveTouch);
    if (!r3) goto label_0x497448;
    r4 = [self rawCaptionText];
    goto label_0x49743c;

label_0x497410: ;
    r5 = [(id)r4 nicknameBtn];
    r6 = [(id)r5 titleForState:0];
    r7 = DKPrefBool(@"DYInsLongPressCopyNickname", 0);
    if (!r7) goto label_0x497450;
    r8 = [(id)r6 length];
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
    r1 = shouldBeRequiredToFailByGestureRecognizer.view;
    if (!r1) goto label_0x497588;
    r2 = shouldBeRequiredToFailByGestureRecognizer.view;
    r3 = gestureRecognizer.view;
    if (r2 == r3) goto label_0x497588;
    r4 = [self captionTap];
    if (gestureRecognizer == r4) goto label_0x497528;
    r5 = [self captionLongPress];
    if (gestureRecognizer == r5) goto label_0x497544;
    r6 = [self nicknameLongPress];
    if (gestureRecognizer == r6) goto label_0x497548;
    goto label_0x497588;
    r7 = [UITapGestureRecognizer class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r7, gestureRecognizer, shouldBeRequiredToFailByGestureRecognizer);
    if (!(r8 & 1)) goto label_0x497588;
    r9 = [shouldBeRequiredToFailByGestureRecognizer numberOfTapsRequired];
    if (r9 != 1) goto label_0x497588;
    goto label_0x4975a0;

label_0x497548: ;
    r10 = [UILongPressGestureRecognizer class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldBeRequiredToFailByGestureRecognizer, r10);
    if ((r11 & 1)) goto label_0x4975a0;
    r12 = [shouldBeRequiredToFailByGestureRecognizer class];
    r13 = DY_SDK_CALL(NSStringFromClass, r12, r10);
    r14 = [(id)r13 rangeOfString:@"LongPress" options:1];
    if (r14 != 9223372036854775807) goto label_0x4975a0;

label_0x497588: ;
    return 0;

label_0x4975a0: ;
    r15 = gestureRecognizer.view;
    r16 = shouldBeRequiredToFailByGestureRecognizer.view;
    r17 = [(id)r15 isDescendantOfView:r16];
    goto label_0x49758c;

label_0x497528: ;
label_0x497544: ;
label_0x49758c: ;
    return (BOOL)DYVal();
}

// [0x4975d4..0x49762c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2;
    r1 = [self captionLongPress];
    if (gestureRecognizer == r1) goto label_0x49761c;
    r2 = [self nicknameLongPress];
    return 0;

label_0x49761c: ;
    return (BOOL)DYVal();
}

// [0x49762c..0x49775c] // Keys: DYInsLongPressCopyDescription
- (void)handleCaptionLongPress:(id)handleCaptionLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v3;
    r1 = [handleCaptionLongPress state];
    if (r1 != 1) goto label_0x497754;
    r2 = DKPrefBool(@"DYInsLongPressCopyDescription", handleCaptionLongPress);
    if (!r2) goto label_0x497754;
    r3 = [self rawCaptionText];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x497754;
    r5 = [self rawCaptionText];
    r6 = [UIPasteboard generalPasteboard];
    r7 = [(id)r6 setString:r5];
    r8 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r9 = [(id)r8 impactOccurred];
    r10 = [DKPromptContent new];
    r11 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r12 = [UIImage systemImageNamed:@"doc.on.doc" withConfiguration:r11];
    r13 = [(id)r10 setIcon:r12];
    r14 = [(id)r10 setTitle:@"已复制视频文案"];
    r15 = [(id)r10 setSubtitle:0];
    r16 = [(id)r10 setTone:2];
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
    r1 = [handleNicknameLongPress state];
    if (r1 != 1) goto label_0x4978bc;
    r2 = DKPrefBool(@"DYInsLongPressCopyNickname", handleNicknameLongPress);
    if (!r2) goto label_0x4978bc;
    r3 = [self nicknameBtn];
    r4 = [(id)r3 titleForState:0];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x4978b0;
    r6 = [@"@" stringByAppendingString:r4];
    r7 = [UIPasteboard generalPasteboard];
    r8 = [(id)r7 setString:r6];
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r10 = [(id)r9 impactOccurred];
    r11 = [DKPromptContent new];
    r12 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r13 = [UIImage systemImageNamed:@"doc.on.doc" withConfiguration:r12];
    r14 = [(id)r11 setIcon:r13];
    r15 = [(id)r11 setTitle:@"已复制用户名"];
    r16 = [(id)r11 setSubtitle:r6];
    r17 = [(id)r11 setTone:2];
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
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x497c08;
    r3 = [self followGlass];
    r4 = [(id)r3 effect];
    if (!r4) goto label_0x497970;
    r5 = [self followGlassReady];
    if (!r5) goto label_0x497970;
    r6 = [self musicDiscGlass];
    r7 = [(id)r6 isHidden];
    if (!(r7 & 1)) goto label_0x4979e0;
    goto label_0x497af0;
    r8 = [self setFollowGlassReady:0];
    r9 = [self setLastMusicGlassMode:0];
    r10 = [self setLastLayoutSig:0];
    r11 = [self interactionVC];
    if (!r11) goto label_0x4979c4;
    r12 = [self interactionVC];
    r13 = [self syncWithInteractionVC:r12 force:1];
    goto label_0x497af4;

label_0x4979c4: ;
    r14 = [(id)v0 followGlass];
    r15 = [(id)r14 isHidden];
    if (!r15) goto label_0x497a1c;
    goto label_0x497a68;

label_0x4979e0: ;
    r16 = [self musicDiscGlass];
    r17 = [(id)r16 effect];
    if (!r17) goto label_0x497978;
    goto label_0x497af8;

label_0x497a1c: ;
    r18 = [self followGlass];
    r19 = [(id)r18 bounds];
    r20 = DY_SDK_CALL(CGRectGetWidth, r19);
    if (d8 <= 10) goto label_0x497a68;
    r21 = [self followGlass];
    r22 = hook_or_fn_0x492394(r21, 1, 1);
    r23 = [self setFollowGlassReady:1];

label_0x497a68: ;
    r24 = [self musicDiscGlass];
    r25 = [(id)r24 isHidden];
    if ((r25 & 1)) goto label_0x497af4;
    r26 = [self musicDiscGlass];
    r27 = [(id)r26 bounds];
    r28 = DY_SDK_CALL(CGRectGetWidth, r27);
    if (d8 <= 10) goto label_0x497af8;
    r29 = [self musicDiscGlass];
    r30 = hook_or_fn_0x45bd14(r29);
    r31 = [self musicDiscGlass];
    r32 = [(id)r31 bounds];
    r33 = DY_SDK_CALL(CGRectGetHeight, r32);
    r34 = hook_or_fn_0x492394(r29, (r30 != 2), 1);

label_0x497af0: ;
    r35 = [self commentPill];
    r36 = [self likePill];
    r37 = [self favPill];
    r38 = [self sharePill];
    r39 = [NSArray arrayWithObjects:&local_0x58 count:4];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (!r40) goto label_0x497c04;

label_0x497b84: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x497b94;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);
    if (!(*v8)[0]) goto label_0x497bec;
    r42 = [(*v8)[0] isHidden];
    if ((r42 & 1)) goto label_0x497bec;
    r43 = [(*v8)[0] glassStyleMode];
    if (r43 < 1) goto label_0x497bec;
    r44 = [(*v8)[0] glassBg];
    r45 = [(id)r44 effect];
    if (r45) goto label_0x497bec;
    r46 = [(*v8)[0] setGlassInitialized:0];
    r47 = [(*v8)[0] setNeedsLayout];
    if ((0 + 1) < r40) goto label_0x497b88;
    r48 = [(id)r39 countByEnumeratingWithState:&local_0x0 objects:&local_0x78 count:16];
    if (r48) goto label_0x497b84;
    if ((*stack_chk_guard) != (*v8)) goto label_0x497c28;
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
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x4981ac;
    r2 = [self alpha];
    if (hitTest > 0.01) goto label_0x4981ac;
    r3 = [self danmakuBtn];
    if (!r3) goto label_0x497d20;
    r4 = [self danmakuBtn];
    r5 = [(id)r4 isHidden];
    if (!(r5 & 1)) goto label_0x497ca4;
    goto label_0x497d20;

label_0x497ca4: ;
    r6 = [self danmakuBtn];
    r7 = [(id)r6 alpha];
    if (d10 <= d12) goto label_0x497d20;
    r8 = [self danmakuBtn];
    r9 = [(id)r8 convertPoint:self fromView:v3];
    r10 = [self danmakuBtn];
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectInset, r11, self);
    r13 = DY_SDK_CALL(CGRectContainsPoint, r12, self);
    if (!r13) goto label_0x497d20;
    r14 = [self danmakuBtn];
    goto label_0x4980c4;

label_0x497d20: ;
    r15 = [self poiAnchorBtn];
    if (!r15) goto label_0x497dd4;
    r16 = [self poiAnchorBtn];
    r17 = [(id)r16 isHidden];
    if (!(r17 & 1)) goto label_0x497d58;
    goto label_0x497dd4;

label_0x497d58: ;
    r18 = [self poiAnchorBtn];
    r19 = [(id)r18 alpha];
    if (d10 <= d12) goto label_0x497dd4;
    r20 = [self poiAnchorBtn];
    r21 = [(id)r20 convertPoint:self fromView:v3];
    r22 = [self poiAnchorBtn];
    r23 = [(id)r22 bounds];
    r24 = DY_SDK_CALL(CGRectInset, r23, self);
    r25 = DY_SDK_CALL(CGRectContainsPoint, r24, self);
    if (!r25) goto label_0x497dd4;
    r26 = [self poiAnchorBtn];
    goto label_0x4980c4;

label_0x497dd4: ;
    r27 = [self musicDiscGlass];
    if (!r27) goto label_0x497e88;
    r28 = [self musicDiscGlass];
    r29 = [(id)r28 isHidden];
    if (!(r29 & 1)) goto label_0x497e0c;
    goto label_0x497e88;

label_0x497e0c: ;
    r30 = [self musicDiscGlass];
    r31 = [(id)r30 alpha];
    if (d10 <= d12) goto label_0x497e88;
    r32 = [self musicDiscGlass];
    r33 = [(id)r32 convertPoint:self fromView:v3];
    r34 = [self musicDiscGlass];
    r35 = [(id)r34 bounds];
    r36 = DY_SDK_CALL(CGRectInset, r35, self);
    r37 = DY_SDK_CALL(CGRectContainsPoint, r36, self);
    if (!r37) goto label_0x497e88;
    r38 = [self musicDiscBtn];
    goto label_0x4980c4;

label_0x497e88: ;
    r39 = [self authorContainer];
    r40 = [(id)r39 isHidden];
    if (!r40) goto label_0x497ea8;
    goto label_0x498034;

label_0x497ea8: ;
    r41 = [self authorContainer];
    r42 = [(id)r41 alpha];
    if (d10 <= d12) goto label_0x498034;
    r43 = [self followPillBtn];
    r44 = [self avatarBtn];
    r45 = [self nicknameBtn];
    r46 = [NSArray arrayWithObjects:(v29 - 0xa8) count:3];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r47) goto label_0x498018;

label_0x497f48: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x497f58;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);
    r49 = [(*v8)[0] isHidden];
    if ((r49 & 1)) goto label_0x498004;
    r50 = [(*v8)[0] alpha];
    if (d0 > d12) goto label_0x498004;
    r51 = [self followPillBtn];
    if ((*v8)[0] == r51) goto label_0x497fb0;

label_0x497f90: ;
    r52 = [(*v8)[0] convertPoint:self fromView:v3];
    r53 = [(*v8)[0] bounds];
    r54 = DY_SDK_CALL(CGRectInset, r53, self);
    r55 = DY_SDK_CALL(CGRectContainsPoint, r54, self);
    if (!r55) goto label_0x498004;
    goto label_0x498020;

label_0x497fb0: ;
    r56 = [self followGlass];
    r57 = [(id)r56 isHidden];
    if (!(r57 & 1)) goto label_0x497fd4;
    goto label_0x498004;

label_0x497fd4: ;
    r58 = [self followGlass];
    r59 = [(id)r58 alpha];
    if (d10 <= d12) goto label_0x497f90;
    if ((0 + 1) < r47) goto label_0x497f4c;
    r60 = [(id)r46 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r60) goto label_0x497f48;

label_0x498018: ;
    goto label_0x498028;
    if (!0) goto label_0x4981b0;

label_0x498034: ;
    r61 = [self captionLabel];
    r62 = [(id)r61 convertPoint:self fromView:v3];
    r63 = [self captionLabel];
    r64 = [(id)r63 isHidden];
    if ((r64 & 1)) goto label_0x4980d0;
    r65 = [self captionLabel];
    r66 = [(id)r65 alpha];
    if (d0 <= d12) goto label_0x4980cc;
    r67 = [self captionLabel];
    r68 = [(id)r67 bounds];
    r69 = DY_SDK_CALL(CGRectInset, r68, self);
    r70 = DY_SDK_CALL(CGRectContainsPoint, r69, self);
    if (!r70) goto label_0x4980d4;
    r71 = [self captionLabel];

label_0x4980c4: ;
    goto label_0x4981b0;

label_0x4980d4: ;
    r72 = [self actionBar];
    r73 = [(id)r72 convertPoint:self fromView:v3];
    r74 = [self actionBar];
    r75 = [(id)r74 isHidden];
    if (r75) goto label_0x4981a4;
    r76 = [self actionBar];
    r77 = [(id)r76 alpha];
    if (d0 <= d12) goto label_0x4981a0;
    r78 = [self actionBar];
    r79 = [(id)r78 bounds];
    r80 = DY_SDK_CALL(CGRectInset, r79, self);
    r81 = DY_SDK_CALL(CGRectContainsPoint, r80, self);
    if (!r81) goto label_0x4981ac;
    r82 = [self actionBar];
    r83 = [(id)r82 hitTest:hitTest withEvent:v3];
    if (!r83) goto label_0x498198;
    r84 = [self actionBar];
    if (r83 != r84) goto label_0x4981b0;

label_0x498198: ;
    goto label_0x4981a8;

label_0x4981a4: ;

label_0x4981a8: ;

label_0x4981ac: ;
    if ((*stack_chk_guard) != v8) goto label_0x4981c8;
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
    r1 = [self interactionVC];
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
    r4 = [(id)r1 parentViewController];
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
    r2 = [self boundIsLive];
    if (!(r2 & 1)) goto label_0x4983b4;
    r3 = [self avatarRingView];
    r4 = [(id)r3 setHidden:0];
    goto label_0x4983d4;

label_0x4982d8: ;
    r5 = [self avatarRingView];
    r6 = [(id)r5 setHidden:1];

label_0x4982f0: ;
    r7 = [self avatarLiveBadge];
    r8 = [(id)r7 setHidden:1];
    r9 = [self avatarIV];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setBorderWidth:0.9];
    r12 = [UIColor colorWithWhite:1 alpha:v3];
    r13 = [(id)r12 CGColor];
    r14 = [self avatarIV];
    r15 = [(id)r14 layer];
    r16 = [(id)r15 setBorderColor:r13];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x498754;
    return;
    r17 = [(id)r14 boundHasStory];
    r18 = [(id)r14 avatarRingView];
    r19 = [(id)r18 setHidden:r13];
    if (!(r17 & 1)) goto label_0x4982f0;
    r20 = [(id)r14 boundIsLive];
    r21 = [(id)r14 avatarLiveBadge];
    r22 = [(id)r21 setHidden:r13];
    r23 = [(id)r14 boundIsLive];
    if (!r23) goto label_0x4984ec;
    r24 = [UIColor colorWithRed:r13 green:v3 blue:v4 alpha:v5];
    r25 = [(id)r24 CGColor];
    r26 = [UIColor colorWithRed:r13 green:v3 blue:v4 alpha:v5];
    r27 = [(id)r26 CGColor];
    r28 = [UIColor colorWithRed:r13 green:v3 blue:v4 alpha:v5];
    r29 = [(id)r28 CGColor];
    r30 = [NSArray arrayWithObjects:&local_0x30 count:3];
    r31 = [(id)r14 avatarRingGrad];
    r32 = [(id)r31 setColors:r30];
    r33 = [(id)r14 avatarRingGrad];
    goto label_0x4986b8;

label_0x4984ec: ;
    r34 = [(id)r14 boundAuthorID];
    r35 = hook_or_fn_0x44b418(r34);
    if (!r35) goto label_0x4985b0;
    r36 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r37 = [(id)r36 CGColor];
    r38 = [(id)r36 CGColor];
    r39 = [NSArray arrayWithObjects:&local_0x20 count:2];
    r40 = [(id)r14 avatarRingGrad];
    r41 = [(id)r40 setColors:r39];
    r42 = [(id)r14 avatarRingGrad];
    r43 = [(id)r42 setLocations:@[@(0.0), @(1.0)]];
    goto label_0x4986bc;

label_0x4985b0: ;
    r44 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r45 = [(id)r44 CGColor];
    r46 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r47 = [(id)r46 CGColor];
    r48 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r49 = [(id)r48 CGColor];
    r50 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r51 = [(id)r50 CGColor];
    r52 = [NSArray arrayWithObjects:&local_0x0 count:4];
    r53 = [(id)r14 avatarRingGrad];
    r54 = [(id)r53 setColors:r52];
    r55 = [(id)r14 avatarRingGrad];

label_0x4986b8: ;
    r56 = [(id)v0 setLocations:v2];
    r57 = [(id)r14 avatarIV];
    r58 = [(id)r57 layer];
    r59 = [(id)r58 setBorderWidth:1.5];
    r60 = [UIColor colorWithWhite:v2 alpha:v3];
    r61 = [(id)r60 CGColor];
    r62 = [(id)r14 avatarIV];
    r63 = [(id)r62 layer];
    r64 = [(id)r63 setBorderColor:r61];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x498754;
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = hook_or_fn_0x45be08(r1, v30, 0);
    if (!r3) goto label_0x498bb4;
    r4 = [self nativeAvatarElement];
    r5 = [self boundHasStory];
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
    r8 = [self boundAuthorID];
    r9 = hook_or_fn_0x44b418(r8);
    g_data_0x88bf09 = 1;
    if ((1 & 1)) goto label_0x49882c;
    if (!r9) goto label_0x498890;

label_0x49882c: ;
    r10 = [self boundAuthorModel];
    r11 = [self boundAuthorID];
    r12 = [self avatarBtn];
    r13 = hook_or_fn_0x44ba28(r10, r11, r12);
    if (!(v8 & 1)) goto label_0x498890;
    if ((r13 & 1)) goto label_0x4988e4;
    goto label_0x4989a8;

label_0x498890: ;
    r14 = hook_or_fn_0x4a2350(0, @[@"colorRingViewDidTap:"], 0);
    if ((r14 & 1)) goto label_0x4988e4;
    r15 = hook_or_fn_0x494254(0, @"transitionManager", 0);
    r16 = DY_SDK_CALL(NSSelectorFromString, @"transferToStory25Feed", @"transitionManager", 0);
    if (!r15) goto label_0x4989a4;
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r15, r16, 0);
    if (!(r17 & 1)) goto label_0x4989a4;
    r18 = objc_msgSend(r15, r16, 0);

label_0x4988e4: ;
    g_data_0x88bf09 = 0;

label_0x4988e8: ;
    r19 = [self boundAuthorID];
    r20 = [(id)r19 length];
    if (!r20) goto label_0x498980;
    r21 = [self boundAuthorID];
    r22 = hook_or_fn_0x44b5e4(r21);
    r23 = [self boundAuthorID];
    r24 = hook_or_fn_0x44b4e0(r23);
    *&local_0x38 = /* weak */ self;
    r25 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380);
    r26 = DY_SDK_CALL(dispatch_after, r25, dispatch_main_q, &local_0x10);
    return;
    if (dispatch_main_q != 1) goto label_0x498bcc;
    r27 = DY_SDK_CALL(objc_begin_catch, r4, dispatch_main_q, &local_0x10);
    r28 = DY_SDK_CALL(objc_end_catch, r27, dispatch_main_q, &local_0x10);

label_0x4989a8: ;
    r29 = [(id)r25 boundAuthorModel];
    r30 = [(id)r25 boundAuthorID];
    r31 = [(id)r25 avatarBtn];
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
    r34 = [(id)r25 boundIsLive];
    if (!r34) goto label_0x498bb0;
    if (!r4) goto label_0x498aa8;
    r35 = hook_or_fn_0x494254(r4, @"viewModel");
    r36 = DY_SDK_CALL(NSSelectorFromString, @"onNewLiveMarkViewClicked", @"viewModel");
    if (!r35) goto label_0x498a80;
    r37 = DY_SDK_CALL(objc_opt_respondsToSelector, r35, r36);
    if (!(r37 & 1)) goto label_0x498a80;
    r38 = objc_msgSend(r35, r36, v2);
    goto label_0x498984;
    if (r36 != 1) goto label_0x498bcc;
    r39 = DY_SDK_CALL(objc_begin_catch, r38, r36);
    r40 = DY_SDK_CALL(objc_end_catch, r39, r36);
    r41 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r36);
    if (!(r41 & 1)) goto label_0x498aa4;
    r42 = objc_msgSend(r4, r36, v2);
    goto label_0x498984;
    if (r36 != 1) goto label_0x498bcc;
    r43 = DY_SDK_CALL(objc_begin_catch, r42, r36);
    r44 = DY_SDK_CALL(objc_end_catch, r43, r36);
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x498bb0;
    r45 = [(id)r25 boundLiveRoomID];
    r46 = [(id)r45 length];
    if (!r46) goto label_0x498ad0;
    goto label_0x498af0;

label_0x498ad0: ;
    r47 = [(id)r25 boundAuthorID];
    r48 = [(id)r47 length];
    if (!r48) goto label_0x498bb0;

label_0x498af0: ;
    r49 = [(id)r25 boundLiveRoomID];
    r50 = [(id)r49 length];
    if (!r50) goto label_0x498b60;
    r51 = [(id)r25 boundLiveRoomID];
    r52 = [(id)r25 boundAuthorID];
    r53 = [NSString stringWithFormat:@"snssdk1128://webcast_room?room_id=%@&anchor_id=%@"];
    goto label_0x498b90;

label_0x498b60: ;
    r54 = [(id)r25 boundAuthorID];
    r55 = [(id)r53 stringWithFormat:@"snssdk1128://webcast_room?anchor_id=%@"];
    r56 = hook_or_fn_0x4a2350(DY_SDK_CALL(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r55);
    if ((r56 & 1)) goto label_0x498988;

label_0x498bb4: ;
    [(id)r25 handleAuthorTap];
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self nativeAuthorElement];
    if (!r3) goto label_0x498c80;
    r4 = hook_or_fn_0x494254(r3, @"viewModel", 0);
    r5 = [self nativeAuthorBtn];
    r6 = hook_or_fn_0x4a2350(r4, @[@"onAuthorLabelClicked:"], r5);
    if ((r6 & 1)) goto label_0x498e00;
    r7 = [self nativeAuthorBtn];
    r8 = hook_or_fn_0x4a2350(r3, @[@"onAuthorLabelClicked:"], r7);
    if ((r8 & 1)) goto label_0x498e04;

label_0x498c80: ;
    r9 = [self nativeAvatarElement];
    if (!r9) goto label_0x498cc4;
    r10 = [self nativeAvatarBtn];
    r11 = hook_or_fn_0x4a2350(r9, @[@"onUserAvatarViewClicked:"], r10);
    if ((r11 & 1)) goto label_0x498e00;

label_0x498cc4: ;
    r12 = [self nativeAuthorBtn];
    if (!r12) goto label_0x498cfc;
    r13 = [self nativeAuthorBtn];
    r14 = hook_or_fn_0x4a209c(r13);
    if ((r14 & 1)) goto label_0x498e00;

label_0x498cfc: ;
    r15 = [self nativeAvatarBtn];
    if (!r15) goto label_0x498d34;
    r16 = [self nativeAvatarBtn];
    r17 = hook_or_fn_0x4a209c(r16);
    if ((r17 & 1)) goto label_0x498e00;

label_0x498d34: ;
    r18 = [self boundAuthorID];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x498e00;
    r20 = [self boundAuthorSecUID];
    r21 = [(id)r20 length];
    r22 = [self boundAuthorID];
    if (!r21) goto label_0x498dc4;
    r23 = [self boundAuthorSecUID];
    r24 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@?sec_uid=%@"];
    goto label_0x498de4;

label_0x498dc4: ;
    r25 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@"];
    r26 = hook_or_fn_0x4a2350(DY_SDK_CALL(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r25);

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
    r1 = [self isFollowed];
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r1 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), &local_0x8);
    return;
    goto label_0x498ea8;
    r3 = __Unwind_Resume((&local_0x8 + 0x20), ((r1 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), &local_0x8);

label_0x498ea8: ;
    return;
}

// [0x498eb0..0x499014]
- (void)executeNativeFollowToggle:(BOOL)executeNativeFollowToggle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self nativeAvatarElement];
    if (!r3) goto label_0x498f10;
    r4 = hook_or_fn_0x494254(r3, @"viewModel", 0);
    goto label_0x498f14;

label_0x498f10: ;

label_0x498f14: ;
    r5 = [self nativeFollowBtn];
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
    r10 = [(id)r5 subviews];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r11) goto label_0x498fdc;

label_0x498fa8: ;
    if ((*v8) == (*v8)) goto label_0x498fb8;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x4a209c((*v8)[0]);
    if ((r13 & 1)) goto label_0x498fdc;
    if ((0 + 1) < r11) goto label_0x498fac;
    r14 = [(id)r10 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x498fa8;

label_0x498fe0: ;
    r15 = [self setIsFollowed:v2];
    r16 = [self updateFollowPillAppearanceAnimated:1];
    if ((*stack_chk_guard) != v8) goto label_0x499010;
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
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
    goto label_0x499064;
    (&local_0x8[0x10])(&local_0x8, _cmd, &local_0x8);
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
    r1 = [self interactionVC];
    if (!r1) goto label_0x499110;
    r2 = [self interactionVC];
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x499118;
    r4 = [self interactionVC];
    r5 = [(id)r4 view];
    r6 = [(id)r5 window];
    if (!r6) goto label_0x499284;
    r7 = [self interactionVC];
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
    r9 = [(id)r8 isViewLoaded];
    if ((r9 & 1)) goto label_0x499168;

label_0x499150: ;
    r10 = [self interactionVC];

label_0x499168: ;
    if (!targetVC) goto label_0x499174;
    *targetVC = r10;

label_0x499174: ;
    if (!fallback) goto label_0x4991bc;
    r11 = fallback.window;
    if (!r11) goto label_0x4991c4;
    r12 = [(id)r10 isViewLoaded];
    if (!(r12 & 1)) goto label_0x4991c4;
    r13 = [(id)r10 view];
    r14 = [fallback isDescendantOfView:r13];
    if ((r14 & 1)) goto label_0x4992c0;

label_0x4991bc: ;
    if (r10) goto label_0x4991cc;
    goto label_0x4992c0;
    if (!r10) goto label_0x4992c0;
    r15 = [(id)r10 isViewLoaded];
    if (!r15) goto label_0x4992c0;
    r16 = [NSMutableArray array];
    r17 = [(id)r10 view];
    r18 = hook_or_fn_0x49462c(r17, @"AWEFeedVideoButton", 0, r16);
    r19 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r19) goto label_0x499250;

label_0x49921c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x49922c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r16);
    r21 = hook_or_fn_0x4946e4((*v8)[0], 0);
    if (r21 == freshNativeButtonForSlot) goto label_0x499258;
    if ((0 + 1) < r19) goto label_0x499220;
    r22 = [(id)r16 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r22) goto label_0x49921c;

label_0x499250: ;
    goto label_0x4992b4;

label_0x499258: ;
    if (freshNativeButtonForSlot hi 3) goto label_0x4992ac;
    return ((0x499278 + (0x5c2406[freshNativeButtonForSlot] << 2)))();
    r23 = [1 setNativeLikeBtn:(*v8)[0]];
    goto label_0x4992ac;

label_0x499284: ;
    goto label_0x49911c;
    r24 = [1 setNativeFavBtn:(*v8)[0]];
    goto label_0x4992ac;
    r25 = [1 setNativeShareBtn:(*v8)[0]];
    goto label_0x4992ac;
    r26 = [1 setNativeCommentBtn:(*v8)[0]];
    if (!0) goto label_0x4992c8;
    if ((*stack_chk_guard) != v8) goto label_0x4992e4;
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self nativeCommentBtn];
    r4 = [self freshNativeButtonForSlot:1 fallback:r3 targetVC:&local_0x8];
    if (!0) goto label_0x49938c;
    r5 = [self interactionVC];
    if (0 == r5) goto label_0x49938c;
    r6 = hook_or_fn_0x494254(0, @"model", 1, r3);
    if (!r6) goto label_0x4993bc;
    goto label_0x4993d0;

label_0x49938c: ;
    r7 = [self currentAwemeModel];
    if (0) goto label_0x4993d4;
    r8 = [self interactionVC];
    goto label_0x4993dc;

label_0x4993bc: ;
    r9 = [(id)r8 currentAwemeModel];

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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self isReposted];
    if (!(r3 & 1)) goto label_0x499444;
    goto label_0x499484;

label_0x499444: ;
    r4 = [self boundAwemeID];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x49947c;
    r6 = [self boundAwemeID];
    r7 = hook_or_fn_0x444e6c(r6);
    goto label_0x499480;

label_0x49947c: ;
    r8 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r9 = [(id)r8 setFromValue:0x8025c0];
    r10 = [NSNumber numberWithDouble:3.14159];
    r11 = [(id)r8 setToValue:r10];
    r12 = [(id)r8 setDuration:r10];
    r13 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r14 = [(id)r8 setTimingFunction:r13];
    r15 = [self repostPill];
    r16 = [(id)r15 iconIV];
    r17 = [(id)r16 layer];
    r18 = [(id)r17 addAnimation:r8 forKey:@"dix_repost_spin"];
    *&local_0x38 = /* weak */ self;
    r19 = [self nativeShareBtn];
    r20 = [self freshNativeButtonForSlot:3 fallback:r19 targetVC:&local_0x30];
    if (0) goto label_0x4995ac;
    r21 = [self interactionVC];

label_0x4995ac: ;
    r22 = [self boundAwemeID];
    r23 = hook_or_fn_0x3cd268(r21, r20, r22, 1);
    if (0) goto label_0x499604;

label_0x499604: ;
    r24 = hook_or_fn_0x45edbc();
    if (!r24) goto label_0x499640;
    r25 = [self boundAwemeID];
    r26 = [(id)r25 length];
    if (!r26) goto label_0x499640;
    r27 = [self setIsReposted:v2];
    r28 = [self updateRepostPillVisual];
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
    r1 = [self isDigged];
    *(v29 - 0x28) = /* weak */ self;
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((r1 != 0) ? @"确认取消点赞？" : @"确认点赞该作品？"), &local_0x8);
    return;
    r3 = __Unwind_Resume((v29 - 0x28), ((r1 != 0) ? @"确认取消点赞？" : @"确认点赞该作品？"), &local_0x8);
    return;
}

// [0x49970c..0x499778]
- (void)commitLikeHeartPreset:(NSInteger)commitLikeHeartPreset {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self setIsDigged:1];
    r2 = [self setLikedPresetIdx:commitLikeHeartPreset];
    r3 = [self updateLikePillVisualWithPreset:commitLikeHeartPreset];
    r4 = hook_or_fn_0x45ed8c(r3, commitLikeHeartPreset);
    if (((commitLikeHeartPreset >> 63) & 1)) goto label_0x499770;
    if ((r4 & 1)) goto label_0x499770;
    *(v29 - 0x18) = /* weak */ self;
    r5 = DY_SDK_CALL(dispatch_time, 0, 0xbebc200, commitLikeHeartPreset);
    r6 = DY_SDK_CALL(dispatch_after, r5, dispatch_main_q, &local_0x0);

label_0x499770: ;
    return;
}

// [0x499778..0x49980c] // Keys: DYInsConfirmFavorite
- (void)handleFavTap {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v29;
    r1 = [self isCollected];
    *(v29 - 0x28) = /* weak */ self;
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((r1 != 0) ? @"确认取消收藏？" : @"确认收藏该作品？"), &local_0x8);
    return;
    r3 = __Unwind_Resume((v29 - 0x28), ((r1 != 0) ? @"确认取消收藏？" : @"确认收藏该作品？"), &local_0x8);
    return;
}

// [0x49980c..0x4999c8]
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = hook_or_fn_0x4a2440(r1, v30, 0);
    if (!r3) goto label_0x49985c;
    r4 = [(id)r3 isViewLoaded];
    if (!r4) goto label_0x49985c;
    goto label_0x499874;

label_0x49985c: ;
    r5 = [self interactionVC];
    if (!r5) goto label_0x49990c;
    r6 = [(id)r5 isViewLoaded];
    if (!r6) goto label_0x49990c;
    r7 = [NSMutableArray array];
    r8 = [(id)r5 view];
    r9 = hook_or_fn_0x49462c(r8, @"AWEFeedVideoButton", 0, r7);
    r10 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r10) goto label_0x4998f4;

label_0x4998c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4998d0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r12 = hook_or_fn_0x4946e4((*v8)[0], 0);
    if (r12 == 3) goto label_0x4998fc;
    if ((0 + 1) < r10) goto label_0x4998c4;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x4998c0;

label_0x4998f4: ;
    goto label_0x499900;
    if (0) goto label_0x499920;

label_0x49990c: ;
    r14 = [self nativeShareBtn];

label_0x499920: ;
    r15 = [self interactionVC];
    if (r5 == r15) goto label_0x499960;
    r16 = hook_or_fn_0x494254(r5, @"model");
    if (!r16) goto label_0x499978;
    goto label_0x49998c;

label_0x499960: ;
    r17 = [(id)r16 currentAwemeModel];
    goto label_0x499990;

label_0x499978: ;
    r18 = [(id)r17 currentAwemeModel];
    r19 = hook_or_fn_0x4a295c(r14, 3, r5, r18);
    if ((*stack_chk_guard) != v8) goto label_0x4999c4;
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self nativeDanmakuView];
    if (!r3) goto label_0x499ae4;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"handleInputButtonClick", v30, 0);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, 0);
    if (!(r5 & 1)) goto label_0x499a34;
    r6 = objc_msgSend(r3, r4, 0);
    goto label_0x499ae4;
    if (r4 != 1) goto label_0x499afc;
    r7 = DY_SDK_CALL(objc_begin_catch, r6, r4, 0);
    r8 = DY_SDK_CALL(objc_end_catch, r7, r4, 0);

label_0x499a34: ;
    r9 = hook_or_fn_0x494254(r3, @"danmakuInputButton");
    r10 = [UIControl class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x499a70;
    r12 = [(id)r9 sendActionsForControlEvents:64];
    goto label_0x499ae0;
    r13 = [(id)r3 subviews];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x499adc;

label_0x499a94: ;
    if ((*v8) == (*v8)) goto label_0x499aa4;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = [UIControl class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r16);
    if ((r17 & 1)) goto label_0x499ad4;
    if ((0 + 1) < r14) goto label_0x499a98;
    r18 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r18) goto label_0x499a94;
    goto label_0x499adc;

label_0x499ad4: ;
    r19 = [(*v8)[0] sendActionsForControlEvents:64];
    if ((*stack_chk_guard) != v8) goto label_0x499af8;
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self nativePoiAnchorView];
    if (!r3) goto label_0x499bf0;
    r4 = [UIControl class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, 0);
    if (!(r5 & 1)) goto label_0x499b54;
    r6 = [(id)r3 sendActionsForControlEvents:64];
    goto label_0x499c6c;

label_0x499b54: ;
    r7 = hook_or_fn_0x4a209c(r3);
    if ((r7 & 1)) goto label_0x499c6c;
    r8 = [(id)r3 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r9) goto label_0x499bb4;

label_0x499b80: ;
    if ((*v8) == (*v8)) goto label_0x499b90;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = hook_or_fn_0x4a209c((*v8)[0]);
    if ((r11 & 1)) goto label_0x499c64;
    if ((0 + 1) < r9) goto label_0x499b84;
    r12 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r12) goto label_0x499b80;
    r13 = [(id)r3 superview];
    if (!r13) goto label_0x499bf0;
    r14 = [(id)r3 superview];
    r15 = hook_or_fn_0x4a209c(r14, &local_0x10, &local_0x58);
    if ((r15 & 1)) goto label_0x499c6c;

label_0x499bf0: ;
    r16 = [self boundPoiID];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x499c6c;
    r18 = [self boundPoiID];
    r19 = [NSString stringWithFormat:@"snssdk1128://poi/detail?id=%@"];
    r20 = hook_or_fn_0x4a2350(DY_SDK_CALL(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r19);
    goto label_0x499c68;

label_0x499c64: ;

label_0x499c68: ;
    if ((*stack_chk_guard) != v8) goto label_0x499c80;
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
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self nativeMusicBtn];
    if (!r3) goto label_0x499d90;
    r4 = [self nativeMusicBtn];
    r5 = [UIControl class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, 0);
    r7 = [self nativeMusicBtn];
    if (!(r6 & 1)) goto label_0x499d20;
    r8 = [(id)r7 sendActionsForControlEvents:64];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x499e1c;
    return;

label_0x499d20: ;
    r9 = hook_or_fn_0x4a209c();
    if ((r9 & 1)) goto label_0x499e0c;
    r10 = [self nativeMusicBtn];
    r11 = [(id)r10 subviews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r12) goto label_0x499d8c;

label_0x499d5c: ;
    if ((*v8) == (*v8)) goto label_0x499d6c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x4a209c((*v8)[0]);
    if ((r14 & 1)) goto label_0x499e04;
    if ((0 + 1) < r12) goto label_0x499d60;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r15) goto label_0x499d5c;

label_0x499d90: ;
    r16 = [self boundMusicID];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x499e0c;
    r18 = [self boundMusicID];
    r19 = [NSString stringWithFormat:@"snssdk1128://music/detail/%@"];
    r20 = hook_or_fn_0x4a2350(DY_SDK_CALL(NSClassFromString, @"AWERouter"), @[@"transferToURLString:", @"openURLString:"], r19);
    goto label_0x499e08;

label_0x499e04: ;

label_0x499e08: ;
    if ((*stack_chk_guard) != v8) goto label_0x499e1c;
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
    r1 = [self isDigged];
    r2 = hook_or_fn_0x492c94(((r1 != 0) ? @"like_active" : @"like"), v30, preset);
    if (!r2) goto label_0x499ecc;
    r3 = [self likePill];
    r4 = [(id)r3 iconIV];
    r5 = [(id)r4 setImage:r2];
    r6 = [self isDigged];
    if (!r6) goto label_0x499fb0;
    r7 = [UIColor colorWithRed:r2 green:v3 blue:v4 alpha:v5];
    goto label_0x499fc8;

label_0x499ecc: ;
    r8 = [self isDigged];
    if (!r8) goto label_0x499ef0;
    r9 = hook_or_fn_0x492c94(@"like");
    if (r9) goto label_0x499e60;

label_0x499ef0: ;
    r10 = hook_or_fn_0x4a1798();
    r11 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r12 = [self isDigged];
    if (!r12) goto label_0x499ff4;
    if (((r3 >> 63) & 1)) goto label_0x49a13c;
    r13 = hook_or_fn_0x41b500(r3, 5);
    if (!r13) goto label_0x49a13c;
    r14 = [(id)r13 imageWithRenderingMode:1];
    r15 = [self likePill];
    r16 = [(id)r15 iconIV];
    r17 = [(id)r16 setImage:r14];
    r18 = [UIColor colorWithRed:r14 green:v3 blue:v4 alpha:v5];
    goto label_0x49a134;

label_0x499fb0: ;
    r19 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r20 = [self likePill];
    r21 = [(id)r20 countLabel];
    r22 = [(id)r21 setTextColor:r19];
    goto label_0x49a29c;

label_0x499ff4: ;
    if (r16 != 1) goto label_0x49a06c;
    r23 = hook_or_fn_0x41b9b8(0, 0);
    if (!r23) goto label_0x49a06c;
    r24 = [(id)r23 imageWithRenderingMode:1];
    r25 = [(id)r21 likePill];
    r26 = [(id)r25 iconIV];
    r27 = [(id)r26 setImage:r24];
    goto label_0x49a128;
    r28 = [UIImage systemImageNamed:((r26 == 2) ? @"heart.circle" : @"heart") withConfiguration:r11];
    r29 = [(id)r28 imageWithRenderingMode:2];
    r30 = [(id)r21 likePill];
    r31 = [(id)r30 iconIV];
    r32 = [(id)r31 setImage:r29];
    r33 = [UIColor colorWithWhite:r29 alpha:r11];
    r34 = [(id)r21 likePill];
    r35 = [(id)r34 iconIV];
    r36 = [(id)r35 setTintColor:r33];

label_0x49a128: ;
    r37 = [(id)v0 colorWithWhite:v2 alpha:v3];
    goto label_0x49a270;
    r38 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    if (r35 != 1) goto label_0x49a1d0;
    r39 = hook_or_fn_0x41b9b8(0, 1);
    if (!r39) goto label_0x49a1d0;
    r40 = [(id)r39 imageWithRenderingMode:1];
    r41 = [(id)r21 likePill];
    r42 = [(id)r41 iconIV];
    r43 = [(id)r42 setImage:r40];
    goto label_0x49a264;

label_0x49a1d0: ;
    r44 = [UIImage systemImageNamed:((r41 == 2) ? @"heart.circle.fill" : @"heart.fill") withConfiguration:r11];
    r45 = [(id)r44 imageWithRenderingMode:2];
    r46 = [(id)r21 likePill];
    r47 = [(id)r46 iconIV];
    r48 = [(id)r47 setImage:r45];
    r49 = [(id)r21 likePill];
    r50 = [(id)r49 iconIV];
    r51 = [(id)r50 setTintColor:r38];

label_0x49a270: ;
    r52 = [(id)r21 likePill];
    r53 = [(id)r52 countLabel];
    r54 = [(id)r53 setTextColor:r38];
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
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r2 = [UIImage systemImageNamed:@"arrow.2.squarepath" withConfiguration:r1];
    r3 = [(id)r2 imageWithRenderingMode:2];
    r4 = [self isReposted];
    if (!(r4 & 1)) goto label_0x49a350;
    r5 = [UIColor colorWithRed:2 green:r1 blue:v4 alpha:v5];
    goto label_0x49a368;

label_0x49a350: ;
    r6 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r7 = [self repostPill];
    r8 = [(id)r7 iconIV];
    r9 = [(id)r8 setImage:r3];
    r10 = [self repostPill];
    r11 = [(id)r10 iconIV];
    r12 = [(id)r11 setTintColor:r6];
    r13 = [self repostPill];
    r14 = [(id)r13 countLabel];
    r15 = [(id)r14 setTextColor:r6];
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
    r1 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r2 = [self isCollected];
    r3 = hook_or_fn_0x492c94(((r2 != 0) ? @"fav_active" : @"fav"), v30);
    if (!r3) goto label_0x49a508;
    r4 = [self favPill];
    r5 = [(id)r4 iconIV];
    r6 = [(id)r5 setImage:r3];
    r7 = [self isCollected];
    if ((r7 & 1)) goto label_0x49a4d0;
    r8 = [UIColor colorWithWhite:r3 alpha:v3];

label_0x49a4d0: ;
    r9 = [self favPill];
    r10 = [(id)r9 countLabel];
    r11 = [(id)r10 setTextColor:r8];
    if (!(r7 & 1)) goto label_0x49a784;
    goto label_0x49a788;
    r12 = [(id)r9 isCollected];
    if (!r12) goto label_0x49a528;
    r13 = hook_or_fn_0x492c94(@"fav", r8);
    if (r13) goto label_0x49a474;

label_0x49a528: ;
    r14 = hook_or_fn_0x4a1798();
    if (r14 != 1) goto label_0x49a604;
    r15 = [(id)r9 isCollected];
    r16 = hook_or_fn_0x41b9b8(2, r15);
    if (!r16) goto label_0x49a604;
    r17 = [(id)r16 imageWithRenderingMode:1];
    r18 = [(id)r9 favPill];
    r19 = [(id)r18 iconIV];
    r20 = [(id)r19 setImage:r17];
    r21 = [(id)r9 isCollected];
    if ((r21 & 1)) goto label_0x49a5cc;
    r22 = [UIColor colorWithWhite:r17 alpha:v3];

label_0x49a5cc: ;
    r23 = [(id)r9 favPill];
    r24 = [(id)r23 countLabel];
    r25 = [(id)r24 setTextColor:r22];
    if (!(r21 & 1)) goto label_0x49a77c;
    goto label_0x49a780;
    r26 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r27 = [(id)r23 isCollected];
    tmp28 = ((r22 == 2) ? ((r27 != 0) ? @"star.fill" : @"star") : ((r27 != 0) ? @"bookmark.fill" : @"bookmark"));
    r29 = [UIImage systemImageNamed:tmp28 withConfiguration:r26];
    r30 = [(id)r29 imageWithRenderingMode:2];
    r31 = [(id)r23 favPill];
    r32 = [(id)r31 iconIV];
    r33 = [(id)r32 setImage:r30];
    r34 = [(id)r23 isCollected];
    if ((r34 & 1)) goto label_0x49a6e0;
    r35 = [UIColor colorWithWhite:r30 alpha:r26];

label_0x49a6e0: ;
    r36 = [(id)r23 favPill];
    r37 = [(id)r36 iconIV];
    r38 = [(id)r37 setTintColor:r35];
    if ((r34 & 1)) goto label_0x49a718;
    r39 = [(id)r23 isCollected];
    if ((r39 & 1)) goto label_0x49a748;
    r40 = [UIColor colorWithWhite:r35 alpha:v3];

label_0x49a748: ;
    r41 = [(id)r23 favPill];
    r42 = [(id)r41 countLabel];
    r43 = [(id)r42 setTextColor:r40];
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
    r2 = [(id)r1 length];
    if (!r2) goto label_0x49a818;
    r3 = [(id)r1 isEqualToString:@"赞"];
    if ((r3 & 1)) goto label_0x49a818;
    r4 = [(id)r1 isEqualToString:@"评论"];
    if ((r4 & 1)) goto label_0x49a818;
    r5 = [(id)r1 isEqualToString:@"收藏"];
    if ((r5 & 1)) goto label_0x49a818;
    r6 = [(id)r1 isEqualToString:@"分享"];
    if ((r6 & 1)) goto label_0x49a818;
    r7 = [(id)r1 isEqualToString:@"抢首评"];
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
    r8 = [(id)v0 stringWithFormat:v2];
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
    r1 = [self setInteractionVC:interactionVC];
    if (!interactionVC) goto label_0x4a0398;
    r2 = [interactionVC isViewLoaded];
    if (!r2) goto label_0x4a0398;
    r3 = interactionVC.view;
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, v30, interactionVC, force);
    r6 = [(id)r3 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, v30, interactionVC, force);
    if (d8 > 100) goto label_0x4a0390;
    r8 = [self isHidden];
    if (r8 == interactionVC) goto label_0x49a960;
    r9 = [self setHidden:interactionVC];

label_0x49a960: ;
    if ((self & 1)) goto label_0x4a0390;
    r10 = [self currentAwemeModel];
    if (!r10) goto label_0x49a990;
    *0x890eb8 = /* weak */ r10;
    goto label_0x49a994;

label_0x49a990: ;

label_0x49a994: ;
    r11 = hook_or_fn_0x494254(0, @"author");
    r12 = hook_or_fn_0x494254(0, @"statistics");
    r13 = hook_or_fn_0x494254(0, @"itemID");
    r14 = [NSString class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x49aa2c;
    r16 = hook_or_fn_0x494254(r10, @"itemID");
    goto label_0x49aa34;
    r17 = [self nativeLikeBtn];
    if (!r17) goto label_0x49aa7c;
    r18 = [self nativeLikeBtn];
    r19 = hook_or_fn_0x4946e4(r18, &local_0x8ef);

label_0x49aa7c: ;
    r20 = [self nativeFavBtn];
    if (((r20 == 0) & 1)) goto label_0x49aabc;
    r21 = [self nativeFavBtn];
    r22 = hook_or_fn_0x4946e4(r21, &local_0x8ee);

label_0x49aabc: ;
    r23 = hook_or_fn_0x494254(r10, @"userDigged");
    if (!r23) goto label_0x49ab04;
    r24 = DY_SDK_CALL(objc_opt_respondsToSelector, r23, @selector(boolValue));
    if (!(r24 & 1)) goto label_0x49ab04;
    r25 = [(id)r23 boolValue];
    goto label_0x49ab0c;

label_0x49ab04: ;

label_0x49ab0c: ;
    if (!(0 & 1)) goto label_0x49ab20;
    goto label_0x49ab44;

label_0x49ab20: ;
    r26 = hook_or_fn_0x494254(r10, @"userCollected");
    r27 = [(id)r26 boolValue];

label_0x49ab44: ;
    r28 = hook_or_fn_0x494254(r11, @"followStatus");
    r29 = [(id)r28 integerValue];
    r30 = [@"" length];
    if (!r30) goto label_0x49ab84;
    r31 = hook_or_fn_0x444e6c(@"", @"followStatus");
    goto label_0x49ab88;

label_0x49ab84: ;

label_0x49ab88: ;
    r32 = hook_or_fn_0x45bd14();
    r33 = hook_or_fn_0x45c054(r32);
    r34 = NSUserDefaults.standardUserDefaults;
    r35 = [(id)r34 boolForKey:@"DYInsXStyleHideHandle"];
    r36 = NSUserDefaults.standardUserDefaults;
    r37 = [(id)r36 boolForKey:@"DYInsXStyleHideFollow"];
    r38 = [self nativeDanmakuView];
    r39 = hook_or_fn_0x45e5c0(r38, @"DYInsXStyleHideFollow");
    if ((((r38 != 0) ? r39 : (0 + 1)) & 1)) goto label_0x49ac70;
    r40 = [(id)r38 isHidden];
    if ((r40 & 1)) goto label_0x49ac70;
    r41 = [(id)r38 alpha];
    if (d0 <= 0.05) goto label_0x49ac70;
    r42 = [(id)r38 superview];
    if (!r42) goto label_0x49b110;
    r43 = [(id)r38 superview];
    r44 = [(id)r43 isHidden];
    if (!(r44 & 1)) goto label_0x49b110;
    goto label_0x49b154;

label_0x49ac70: ;

label_0x49ac74: ;
    r45 = hook_or_fn_0x45d294();
    r46 = hook_or_fn_0x45d250(r45);
    r47 = [self window];
    if (!r47) goto label_0x49acb0;
    r48 = [(id)r47 bounds];
    r49 = DY_SDK_CALL(CGRectGetHeight, r48);

label_0x49acb0: ;

label_0x49acf8: ;
    if (0 hi 7) goto label_0x49b17c;
    if (!v0) goto label_0x49b17c;
    r50 = [(id)v0 class];
    r51 = DY_SDK_CALL(NSStringFromClass, r50);
    r52 = [(id)r51 containsString:@"AwemeDetail"];
    if ((r52 & 1)) goto label_0x49ad90;
    r53 = [(id)r51 containsString:@"IMDetail"];
    if ((r53 & 1)) goto label_0x49ad90;
    r54 = [(id)r51 containsString:@"DetailTableViewController"];
    if ((r54 & 1)) goto label_0x49ad90;
    r55 = [(id)r51 containsString:@"SearchDetail"];
    if ((r55 & 1)) goto label_0x49ad90;
    r56 = [(id)r51 isEqualToString:@"AWEFeedTableViewController"];
    if ((r56 & 1)) goto label_0x49b108;
    r57 = [(id)r51 isEqualToString:@"AWENormalModeTabBarController"];
    if ((r57 & 1)) goto label_0x49b108;
    r58 = [(id)v0 parentViewController];
    goto label_0x49acf8;

label_0x49ad90: ;
    r59 = interactionVC.view;
    r60 = [(id)r59 superview];

label_0x49adf0: ;
    if (0 hi 11) goto label_0x49aefc;
    if (!v0) goto label_0x49aefc;
    r61 = [(id)v0 subviews];
    r62 = [(id)r61 countByEnumeratingWithState:&local_0x960 objects:&local_0xdd0 count:16];
    if (!r62) goto label_0x49aec8;

label_0x49ae30: ;

label_0x49ae34: ;
    if ((*v8) == (*v8)) goto label_0x49ae44;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r61);

label_0x49ae44: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView")) goto label_0x49ae5c;
    r64 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"));
    if ((r64 & 1)) goto label_0x49ae7c;
    r65 = [v8[0] class];
    r66 = DY_SDK_CALL(NSStringFromClass, r65, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"));
    r67 = [(id)r66 containsString:@"CommentInputBackground"];
    if (!r67) goto label_0x49aeb0;
    r68 = [v8[0] isHidden];
    if ((r68 & 1)) goto label_0x49aeb0;
    r69 = [v8[0] alpha];
    if (d0 <= d10) goto label_0x49aeb0;
    r70 = [v8[0] bounds];
    r71 = DY_SDK_CALL(CGRectGetHeight, r70, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if (d0 <= d8) goto label_0x49aeb0;
    r72 = [v8[0] bounds];
    r73 = DY_SDK_CALL(CGRectGetHeight, r72, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if ((0 + 1) < r62) goto label_0x49ae34;
    r74 = [(id)r61 countByEnumeratingWithState:&local_0x960 objects:&local_0xdd0 count:16];
    if (r74) goto label_0x49ae30;
    if (d15 > 0.0) goto label_0x49aef8;
    r75 = [(id)v0 superview];
    goto label_0x49adf0;

label_0x49aef8: ;

label_0x49aefc: ;
    if (d15 hi 0.0) goto label_0x49b050;

label_0x49af20: ;
    if (w8 hi 4) goto label_0x49b048;
    if (!v0) goto label_0x49b048;
    r76 = [(id)v0 isViewLoaded];
    if (!r76) goto label_0x49b01c;
    r77 = [(id)v0 view];
    r78 = [(id)r77 subviews];
    r79 = [(id)r78 countByEnumeratingWithState:&local_0x920 objects:&local_0xd50 count:16];
    if (!r79) goto label_0x49b018;

label_0x49af80: ;

label_0x49af84: ;
    if ((*v8) == (*v8)) goto label_0x49af94;
    r80 = DY_SDK_CALL(objc_enumerationMutation, r78);

label_0x49af94: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView")) goto label_0x49afac;
    r81 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"));
    if ((r81 & 1)) goto label_0x49afcc;
    r82 = [v8[0] class];
    r83 = DY_SDK_CALL(NSStringFromClass, r82, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"));
    r84 = [(id)r83 containsString:@"CommentInputBackground"];
    if (!r84) goto label_0x49b000;
    r85 = [v8[0] isHidden];
    if ((r85 & 1)) goto label_0x49b000;
    r86 = [v8[0] alpha];
    if (d0 <= d10) goto label_0x49b000;
    r87 = [v8[0] bounds];
    r88 = DY_SDK_CALL(CGRectGetHeight, r87, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if (d0 <= d8) goto label_0x49b000;
    r89 = [v8[0] bounds];
    r90 = DY_SDK_CALL(CGRectGetHeight, r89, DY_SDK_CALL(NSClassFromString, @"AWECommentInputBackgroundView"), @"CommentInputBackground");
    if ((0 + 1) < r79) goto label_0x49af84;
    r91 = [(id)r78 countByEnumeratingWithState:&local_0x920 objects:&local_0xd50 count:16];
    if (r91) goto label_0x49af80;

label_0x49b01c: ;
    if (d15 > 0.0) goto label_0x49b048;
    r92 = [(id)v0 parentViewController];
    goto label_0x49af20;

label_0x49b048: ;

label_0x49b050: ;
    if (d15 hi 0.0) goto label_0x49b170;
    r93 = NSUserDefaults.standardUserDefaults;
    r94 = [(id)r93 boolForKey:@"DYInsDetailHideBottomComment"];
    if ((r94 & 1)) goto label_0x49b16c;
    r95 = DKPrefBool(@"DYInsHideChatVideoBottomBar", @"DYInsDetailHideBottomComment");
    if ((r95 & 1)) goto label_0x49b170;
    r96 = interactionVC.view;
    r97 = [(id)r96 window];
    if (!r97) goto label_0x49b160;
    r98 = interactionVC.view;
    r99 = [(id)r98 window];
    r100 = [(id)r99 safeAreaInsets];
    goto label_0x49b168;

label_0x49b108: ;
    goto label_0x49b174;

label_0x49b110: ;
    r101 = [(id)r38 bounds];
    r102 = DY_SDK_CALL(CGRectGetWidth, r101);
    if (d0 >= 12) goto label_0x49b130;
    if (0) goto label_0x49b154;
    goto label_0x49b158;

label_0x49b130: ;
    r103 = [(id)r38 bounds];
    r104 = DY_SDK_CALL(CGRectGetHeight, r103);
    if (((0 == 0) & 1)) goto label_0x49b158;
    goto label_0x49ac74;

label_0x49b160: ;

label_0x49b170: ;

label_0x49b17c: ;
    if (!r3) goto label_0x49b1b8;
    r105 = [(id)r3 bounds];
    r106 = DY_SDK_CALL(CGRectGetHeight, r105);
    if (d10 <= 300) goto label_0x49b1c0;

label_0x49b1b8: ;
    goto label_0x49b34c;

label_0x49b1c0: ;
    *(&local_0x8f0 + 0x28) = /* weak */ 0;
    *0x4a1478 = /* weak */ &local_0xd50;
    r107 = [(id)r3 subviews];
    r108 = [(id)r107 countByEnumeratingWithState:&local_0x960 objects:&local_0xdd0 count:16];
    if (!r108) goto label_0x49b308;

label_0x49b2c8: ;

label_0x49b2cc: ;
    if ((*v8) == g_data_0x4a1450) goto label_0x49b2dc;
    r109 = DY_SDK_CALL(objc_enumerationMutation, r107);

label_0x49b2dc: ;
    r110 = (&local_0xd50[0x10])(&local_0xd50, v8[0], 0);
    if ((0 + 1) < r108) goto label_0x49b2cc;
    r111 = [(id)r107 countByEnumeratingWithState:&local_0x960 objects:&local_0xdd0 count:16];
    if (r111) goto label_0x49b2c8;
    r112 = __Block_object_dispose(&local_0x8f0, 8, &local_0x960, &local_0xdd0);
    r113 = __Block_object_dispose(&local_0x920, 8, &local_0x960, &local_0xdd0);
    r114 = hook_or_fn_0x494254(r12, @"commentCount", &local_0x960, &local_0xdd0);
    r115 = [(id)r114 longLongValue];
    r116 = hook_or_fn_0x494254(r12, @"shareCount", &local_0x960, &local_0xdd0);
    r117 = [(id)r116 longLongValue];
    r118 = hook_or_fn_0x494254(r12, @"diggCount", &local_0x960, &local_0xdd0);
    r119 = [(id)r118 longLongValue];
    r120 = hook_or_fn_0x494254(r12, @"collectCount", &local_0x960, &local_0xdd0);
    r121 = [(id)r120 longLongValue];
    if (r121 > 0) goto label_0x49b410;
    r122 = hook_or_fn_0x494254(r12, @"favoriteCount", &local_0x960, &local_0xdd0);
    r123 = [(id)r122 longLongValue];

label_0x49b410: ;
    r124 = [self nativeCommentBtn];
    r125 = [self countTextFromNativeButton:r124 fallbackCount:r115];
    r126 = [self nativeShareBtn];
    r127 = [self countTextFromNativeButton:r126 fallbackCount:r117];
    r128 = [self nativeLikeBtn];
    r129 = [self countTextFromNativeButton:r128 fallbackCount:r119];
    r130 = [self nativeFavBtn];
    r131 = [self countTextFromNativeButton:r130 fallbackCount:r123];
    r132 = hook_or_fn_0x494254(r10, @"descriptionString", r130, r123);
    r133 = [NSString class];
    r134 = DY_SDK_CALL(objc_opt_isKindOfClass, r132, r133, r130, r123);
    if (!(r134 & 1)) goto label_0x49b524;
    r135 = hook_or_fn_0x494254(r10, @"descriptionString", r130, r123);
    goto label_0x49b528;

label_0x49b524: ;
    r136 = [0 length];
    if (!r136) goto label_0x49b53c;
    goto label_0x49b5ac;

label_0x49b53c: ;
    r137 = hook_or_fn_0x494254(r10, @"desc");
    r138 = [NSString class];
    r139 = DY_SDK_CALL(objc_opt_isKindOfClass, r137, r138);
    if (!(r139 & 1)) goto label_0x49b58c;
    r140 = hook_or_fn_0x494254(r10, @"desc");
    goto label_0x49b594;

label_0x49b58c: ;

label_0x49b594: ;
    if (!(r139 & 1)) goto label_0x49b5a8;
    r141 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r142 = [(id)v0 stringByTrimmingCharactersInSet:r141];
    r143 = [(id)v0 length];
    if (!r143) goto label_0x49b60c;
    r144 = [(id)r142 length];
    if (!r144) goto label_0x49b60c;
    r145 = [(id)v0 rangeOfString:r142];
    goto label_0x49b610;

label_0x49b60c: ;

label_0x49b610: ;
    r146 = [self boundAwemeID];
    r147 = [@"" isEqualToString:r146];
    if ((r147 & 1)) goto label_0x49b640;
    r148 = [self setCaptionExpanded:0];

label_0x49b640: ;
    r149 = hook_or_fn_0x45c8b4(1);
    if (!r149) goto label_0x49b66c;
    goto label_0x49b69c;

label_0x49b66c: ;
    r150 = [v8[0xbb0] colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r151 = [(id)r150 getRed:&local_0x8f0 green:&local_0x8e0 blue:&local_0x8d8 alpha:&local_0x8d0];
    r152 = [self nativePoiAnchorView];
    if (!r152) goto label_0x49b75c;
    r153 = [(id)r152 superview];
    if (!r153) goto label_0x49b758;
    r154 = [(id)r152 isHidden];
    if ((r154 & 1)) goto label_0x49b758;
    r155 = [(id)r152 alpha];
    if (0.45 <= 0.05) goto label_0x49b758;
    r156 = [(id)r152 bounds];
    r157 = DY_SDK_CALL(CGRectGetHeight, r156, &local_0x8f0, &local_0x8e0);
    if (0.0 < 12) goto label_0x49b75c;
    r158 = [(id)r152 transform];
    r159 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0xdd0, &local_0x8f0, &local_0x8e0);
    goto label_0x49b760;

label_0x49b75c: ;

label_0x49b760: ;
    r160 = [self nativeRiskText];
    r161 = [(id)r160 length];
    if (!r161) goto label_0x49b79c;
    r162 = [self nativeRiskText];
    goto label_0x49b7a4;

label_0x49b7a4: ;
    r163 = [@"" length];
    if ((((r163 == 0) ? r10 : (0 + 1)) & 1)) goto label_0x49b918;
    r164 = hook_or_fn_0x494254(r10, @"riskInfos");
    r165 = hook_or_fn_0x494254(r164, @"content");
    r166 = [NSString class];
    r167 = DY_SDK_CALL(objc_opt_isKindOfClass, r165, r166);
    if (!(r167 & 1)) goto label_0x49b830;
    r168 = hook_or_fn_0x494254(r164, @"content");
    goto label_0x49b838;

label_0x49b830: ;
    r169 = [@"" length];
    if (!r169) goto label_0x49b84c;
    goto label_0x49b8d8;

label_0x49b84c: ;
    r170 = hook_or_fn_0x494254(r10, @"aigcInfo");
    r171 = hook_or_fn_0x494254(r170, @"noticeText");
    r172 = [NSString class];
    r173 = DY_SDK_CALL(objc_opt_isKindOfClass, r171, r172);
    if (!(r173 & 1)) goto label_0x49b8b8;
    r174 = hook_or_fn_0x494254(r170, @"noticeText");
    goto label_0x49b8c0;

label_0x49b8b8: ;
    if (!(r173 & 1)) goto label_0x49b8d0;
    r175 = [@"" length];
    if (!r175) goto label_0x49b910;
    r176 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r177 = [@"" stringByTrimmingCharactersInSet:r176];

label_0x49b918: ;
    r178 = hook_or_fn_0x45cd30();
    r179 = [(id)r177 length];
    if (!r179) goto label_0x49b964;
    r180 = [NSString stringWithFormat:@"%d:%@"];
    goto label_0x49b968;

label_0x49b964: ;
    r181 = NSUserDefaults.standardUserDefaults;
    r182 = [(id)r181 boolForKey:@"DYInsDanmakuIconGlassClear"];
    if (!(r182 & 1)) goto label_0x49b998;
    goto label_0x49b9ac;

label_0x49b998: ;
    r183 = [(id)r181 boolForKey:@"DYInsDanmakuIconGlass"];

label_0x49b9ac: ;
    r184 = [(id)r181 integerForKey:@"DYInsStyleFeedDateColorMode"];
    r185 = [(id)r181 stringForKey:@"DYInsStyleFeedDateColor1Hex"];
    r186 = [(id)r181 stringForKey:@"DYInsStyleFeedDateColor2Hex"];
    r187 = [(id)r181 stringForKey:@"DYInsStyleFeedDatePartColors"];
    r188 = [NSString stringWithFormat:@"%ld|%@|%@|%@|dmg:%ld"];
    r189 = [self captionExpanded];
    r190 = hook_or_fn_0x4a15dc(r189, @"%ld|%@|%@|%@|dmg:%ld");
    r191 = hook_or_fn_0x454bc8(r190, @"%ld|%@|%@|%@|dmg:%ld");
    r192 = hook_or_fn_0x4574a4(r191, @"%ld|%@|%@|%@|dmg:%ld");
    r193 = hook_or_fn_0x45b3a4(r192, @"%ld|%@|%@|%@|dmg:%ld");
    r194 = hook_or_fn_0x45a55c(r193, @"%ld|%@|%@|%@|dmg:%ld");
    r195 = [NSString stringWithFormat:@"%@|%.0fx%.0f|exp%d|%d%d%d%d|g%ld|m%ld|sr%d|dc%.0f|art%.0f|anc%.0f_%d|hh%d|hf%d|hb%d|dm%d|dp%ld|dnf%d|sc%d|fmt%@|dc:%@|rk:%@|%@/%@/%@/%@|%d%d|%.2f,%.2f,%.2f|%llu_%llu"];
    r196 = [self window];
    if (!r196) goto label_0x49bbbc;
    if (!(r37 & 1)) goto label_0x49bbc4;
    if (r33 != 2) goto label_0x49bc08;

label_0x49bbbc: ;
    goto label_0x49bc58;

label_0x49bbc4: ;
    r197 = [self followGlassReady];
    if (!r197) goto label_0x49bc44;
    r198 = [self followGlass];
    r199 = [(id)r198 effect];
    if (!r199) goto label_0x49bc4c;
    if (r33 != 2) goto label_0x49bc08;
    goto label_0x49bc50;

label_0x49bc08: ;
    r200 = [self musicDiscGlass];
    r201 = [(id)r200 effect];
    if (!(r37 & 1)) goto label_0x49bc50;
    goto label_0x49bc58;

label_0x49bc44: ;
    goto label_0x49bc58;

label_0x49bc4c: ;
    if (!(force & 1)) goto label_0x49bcbc;
    r202 = [self lastLayoutSig];
    r203 = [(id)r195 isEqualToString:r202];
    if (!(r203 & 1)) goto label_0x49bcb8;
    r204 = [self frame];
    r205 = [(id)r3 bounds];
    r206 = DY_SDK_CALL(CGRectEqualToRect, r205, r202);
    if (!(r206 & 1)) goto label_0x49bcbc;
    goto label_0x4a0338;

label_0x49bcbc: ;
    r207 = [self setLastLayoutSig:r195];
    r208 = [self setRawCaptionText:r142];
    r209 = [self frame];
    r210 = [(id)r3 bounds];
    r211 = DY_SDK_CALL(CGRectEqualToRect, r210, r142);
    if ((r211 & 1)) goto label_0x49bd00;
    r212 = [(id)r3 bounds];
    r213 = [self setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x49bd00: ;
    r214 = [self setBoundAwemeID:@""];
    r215 = hook_or_fn_0x494254(r11, @"userID", @"");
    r216 = [NSString class];
    r217 = DY_SDK_CALL(objc_opt_isKindOfClass, r215, r216, @"");
    if (!(r217 & 1)) goto label_0x49bd5c;
    r218 = hook_or_fn_0x494254(r11, @"userID", @"");
    goto label_0x49bd64;

label_0x49bd5c: ;

label_0x49bd64: ;
    r219 = [self setBoundAuthorID:@""];
    if (!(r217 & 1)) goto label_0x49bd78;
    r220 = hook_or_fn_0x494254(r11, @"secUid", @"");
    r221 = [NSString class];
    r222 = DY_SDK_CALL(objc_opt_isKindOfClass, r220, r221, @"");
    if (!(r222 & 1)) goto label_0x49bdcc;
    r223 = hook_or_fn_0x494254(r11, @"secUid", @"");
    goto label_0x49bdd4;

label_0x49bdcc: ;

label_0x49bdd4: ;
    r224 = [self setBoundAuthorSecUID:@""];
    if (!(r222 & 1)) goto label_0x49bde8;

label_0x49bde8: ;
    r225 = [self setIsDigged:v2];
    r226 = [self setIsCollected:r27];
    r227 = [self setIsFollowed:(r29 > 0)];
    r228 = [self setIsReposted:0];
    r229 = hook_or_fn_0x494254(r11, @"nickname", 0);
    r230 = [NSString class];
    r231 = DY_SDK_CALL(objc_opt_isKindOfClass, r229, r230, 0);
    if (!(r231 & 1)) goto label_0x49be7c;
    r232 = hook_or_fn_0x494254(r11, @"nickname", 0);
    goto label_0x49be84;
    r233 = [@"" length];
    if (r233) goto label_0x49bea4;

label_0x49bea4: ;
    r234 = [self nicknameBtn];
    r235 = [(id)r234 titleForState:0];
    r236 = [(id)r235 isEqualToString:@"抖音用户"];
    if ((r236 & 1)) goto label_0x49befc;
    r237 = [self nicknameBtn];
    r238 = [(id)r237 setTitle:@"抖音用户" forState:0];

label_0x49befc: ;
    r239 = [self nicknameBtn];
    r240 = hook_or_fn_0x394ed4(r239);
    if (!r240) goto label_0x49bf30;
    goto label_0x49bf68;

label_0x49bf30: ;
    r241 = hook_or_fn_0x394ea0();
    if (!r241) goto label_0x49bf50;
    goto label_0x49bf68;
    r242 = [UIColor whiteColor];

label_0x49bf68: ;
    r243 = [(id)r239 setTitleColor:r242 forState:0];
    if (!1) goto label_0x49bf78;

label_0x49bf78: ;
    if (r240) goto label_0x49bf80;
    r244 = hook_or_fn_0x494254(r11, @"customVerify");
    r245 = [NSString class];
    r246 = DY_SDK_CALL(objc_opt_isKindOfClass, r244, r245);
    if (!(r246 & 1)) goto label_0x49bfe0;
    r247 = hook_or_fn_0x494254(r11, @"customVerify");
    goto label_0x49bfe8;
    r248 = hook_or_fn_0x494254(r11, @"enterpriseVerifyReason");
    r249 = [NSString class];
    r250 = DY_SDK_CALL(objc_opt_isKindOfClass, r248, r249);
    if (!(r250 & 1)) goto label_0x49c044;
    r251 = hook_or_fn_0x494254(r11, @"enterpriseVerifyReason");
    goto label_0x49c04c;
    r252 = hook_or_fn_0x494254(r11, @"verificationType");
    r253 = [(id)r252 integerValue];
    r254 = [@"" length];
    if (!r254) goto label_0x49c084;
    goto label_0x49c094;
    r255 = [@"" length];
    r256 = hook_or_fn_0x4a1618(@"verified", @"verificationType");
    r257 = hook_or_fn_0x4a1678(r256, @"verificationType");
    r258 = [self verifiedBadgeIV];
    r259 = [(id)r258 setImage:r257];
    r260 = [self verifiedBadgeIV];
    r261 = [(id)r260 setContentMode:((r256 == 0) ? 1 : (1 + 1))];
    r262 = [self verifiedBadgeIV];
    r263 = [(id)r262 setClipsToBounds:r256];
    r264 = [self verifiedBadgeIV];
    r265 = [(id)r264 layer];
    r266 = [(id)r265 setCornerRadius:0.0];
    if (!(r255 > 0)) goto label_0x49c15c;
    r267 = hook_or_fn_0x4a15dc(r264, @"verificationType", r256);
    goto label_0x49c160;

label_0x49c15c: ;

label_0x49c160: ;
    r268 = [self verifiedBadgeIV];
    r269 = [(id)r268 setHidden:1];
    r270 = [@[@"uniqueIDForShow", @"customID", @"uniqueID", @"displayID", @"shortID"] countByEnumeratingWithState:&local_0x890 objects:&local_0xcd0 count:16];
    if (!r270) goto label_0x49c288;

label_0x49c1c4: ;

label_0x49c1c8: ;
    if ((*v8) == (*v8)) goto label_0x49c1d8;
    r271 = DY_SDK_CALL(objc_enumerationMutation, @[@"uniqueIDForShow", @"customID", @"uniqueID", @"displayID", @"shortID"]);

label_0x49c1d8: ;
    r272 = hook_or_fn_0x494254(r11, v8[0]);
    r273 = [NSString class];
    r274 = DY_SDK_CALL(objc_opt_isKindOfClass, r272, r273);
    if (!(r274 & 1)) goto label_0x49c24c;
    r275 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r276 = [(id)r272 stringByTrimmingCharactersInSet:r275];
    r277 = [(id)r276 length];
    if (!r277) goto label_0x49c248;
    r278 = [(id)r276 isEqualToString:@"0"];
    if (!r278) goto label_0x49c274;
    if ((0 + 1) < r270) goto label_0x49c1c8;
    r279 = [@[@"uniqueIDForShow", @"customID", @"uniqueID", @"displayID", @"shortID"] countByEnumeratingWithState:&local_0x890 objects:&local_0xcd0 count:16];
    if (r279) goto label_0x49c1c4;
    goto label_0x49c28c;

label_0x49c274: ;
    goto label_0x49c28c;

label_0x49c288: ;

label_0x49c28c: ;
    r280 = hook_or_fn_0x494254(r10, @"createTime");
    r281 = [(id)r280 longLongValue];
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
    r286 = [NSString class];
    r287 = DY_SDK_CALL(objc_opt_isKindOfClass, r285, r286);
    r288 = hook_or_fn_0x494254(r10, @"cityCode");
    if (!r288) goto label_0x49c3c0;
    goto label_0x49c3e8;

label_0x49c3c0: ;
    r289 = hook_or_fn_0x494254(r10, @"city");
    r290 = [NSString class];
    r291 = DY_SDK_CALL(objc_opt_isKindOfClass, r289, r290);
    if (!(r291 & 1)) goto label_0x49c414;
    goto label_0x49c444;

label_0x49c414: ;
    r292 = DY_SDK_CALL(objc_opt_respondsToSelector, r289, @selector(stringValue));
    if (!(r292 & 1)) goto label_0x49c440;
    r293 = [(id)r289 stringValue];
    goto label_0x49c444;

label_0x49c440: ;

label_0x49c444: ;
    r294 = hook_or_fn_0x494254(r10, @"region");
    if (!r294) goto label_0x49c470;
    goto label_0x49c498;

label_0x49c470: ;
    r295 = hook_or_fn_0x494254(r10, @"country");
    r296 = [NSString class];
    r297 = DY_SDK_CALL(objc_opt_isKindOfClass, r295, r296);
    r298 = hook_or_fn_0x45d314(r281, r296, (((0 + 1) != r270) ? r295 : 0));
    if (!r45) goto label_0x49c514;
    r299 = [(id)r298 length];
    goto label_0x49c518;

label_0x49c514: ;

label_0x49c518: ;
    if (!g_data_0x88f108) goto label_0x49c534;
    goto label_0x49c584;

label_0x49c534: ;
    r300 = hook_or_fn_0x394ea0();
    if (!r300) goto label_0x49c554;
    goto label_0x49c580;
    r301 = [UIColor colorWithWhite:v2 alpha:v3];
    r302 = [UIFont systemFontOfSize:v2 weight:v3];
    r303 = [NSDictionary dictionaryWithObjects:&local_0xcc0 forKeys:&local_0xcb0 count:2];
    r304 = [((r35 != 0) ? @"" : @"") length];
    if (!r304) goto label_0x49c654;
    r305 = [NSString stringWithFormat:@"@%@"];
    r306 = [[NSAttributedString alloc] initWithString:r305 attributes:r303];
    if (!(0 & 1)) goto label_0x49c65c;
    goto label_0x49c694;

label_0x49c654: ;
    if ((0 & 1)) goto label_0x49c694;

label_0x49c65c: ;
    r307 = [(id)r298 length];
    if (!r307) goto label_0x49c694;
    r308 = hook_or_fn_0x45e488(r298, r302, r301);
    goto label_0x49c698;

label_0x49c694: ;

label_0x49c698: ;
    r309 = [self handleLabel];
    r310 = [(id)r309 setNumberOfLines:1];
    r311 = [self handleLabel];
    r312 = [(id)r311 setMinimumScaleFactor:1];
    r313 = [self handleLabel];
    r314 = [(id)r313 setAllowsDefaultTighteningForTruncation:1];
    r315 = [self handleLabel];
    r316 = [(id)r315 setAttributedText:0];
    r317 = [0 length];
    r318 = [self handleLabel];
    r319 = [(id)r318 setHidden:(r317 == 0)];
    r320 = [self handleLabel];
    r321 = [(id)r320 setTransform:&local_0xdd0];
    r322 = [self handleLabel];
    r323 = [(id)r322 setAlpha:1];
    r324 = [self dateInlineLabel];
    r325 = [(id)r324 setNumberOfLines:1];
    r326 = [self dateInlineLabel];
    r327 = [(id)r326 setAdjustsFontSizeToFitWidth:0];
    r328 = [self dateInlineLabel];
    r329 = [(id)r328 setMinimumScaleFactor:0];
    r330 = [self dateInlineLabel];
    r331 = [(id)r330 setAttributedText:0];
    r332 = [0 length];
    r333 = [self dateInlineLabel];
    r334 = [(id)r333 setHidden:(r332 == 0)];
    r335 = [self dateInlineLabel];
    r336 = [(id)r335 setTransform:&local_0xdd0];
    r337 = [self dateInlineLabel];
    r338 = [(id)r337 setAlpha:1];
    if (!0) goto label_0x49c8f0;
    r339 = [self dateBottomLabel];
    r340 = [(id)r339 font];
    r341 = [self dateBottomLabel];
    r342 = [(id)r341 textColor];
    r343 = hook_or_fn_0x45e488(r298, r340, r342);
    goto label_0x49c8f4;

label_0x49c8f0: ;

label_0x49c8f4: ;
    r344 = [self dateBottomLabel];
    r345 = [(id)r344 setAttributedText:0];
    if (!0) goto label_0x49c928;
    r346 = [self dateBottomLabel];
    r347 = [(id)r346 setTransform:&local_0xdd0];
    r348 = [self dateBottomLabel];
    r349 = [(id)r348 setAlpha:1];
    r350 = [self dateBottomLabel];
    r351 = [(id)r350 setHidden:&local_0xdd0];
    r352 = [self dateFollowLabel];
    r353 = [(id)r352 setText:@""];
    r354 = [self dateFollowLabel];
    r355 = [(id)r354 setHidden:1];
    r356 = [self updateFollowPillAppearanceAnimated:0];
    r357 = hook_or_fn_0x494254(r11, @"roomID", 0);
    r358 = [NSNumber class];
    r359 = DY_SDK_CALL(objc_opt_isKindOfClass, r357, r358, 0);
    if ((r359 & 1)) goto label_0x49ca34;
    r360 = [NSString class];
    r361 = DY_SDK_CALL(objc_opt_isKindOfClass, r357, r360, 0);
    if (!(r361 & 1)) goto label_0x49ca54;

label_0x49ca34: ;
    r362 = [(id)r357 longLongValue];
    if (r362 <= 0) goto label_0x49ca58;

label_0x49ca4c: ;
    goto label_0x49ca8c;

label_0x49ca54: ;

label_0x49ca58: ;
    r363 = hook_or_fn_0x494254(r11, @"userLiveStatus");
    r364 = [(id)r363 integerValue];
    if (r364 <= 0) goto label_0x49cd10;

label_0x49ca8c: ;
    r365 = [self setBoundAuthorModel:r11];
    if (!0) goto label_0x49cac4;
    r366 = [NSString stringWithFormat:@"%lld"];
    goto label_0x49cac8;

label_0x49cac4: ;

label_0x49cac8: ;
    r367 = [self setBoundLiveRoomID:v8];
    if (!0) goto label_0x49cadc;

label_0x49cadc: ;
    r368 = [self setBoundIsLive:(r364 > 0)];
    r369 = [self setBoundHasStory:0];
    r370 = [self applyXAvatarRingState];
    r371 = hook_or_fn_0x494254(r11, @"avatarThumb", 0);
    r372 = hook_or_fn_0x4942d0(r371, @"avatarThumb", 0);
    if (!r372) goto label_0x49cb38;
    goto label_0x49cb74;

label_0x49cb38: ;
    r373 = hook_or_fn_0x494254(r11, @"avatarMedium");
    r374 = hook_or_fn_0x4942d0(r373, @"avatarMedium");
    r375 = [(id)r374 length];
    if (!r375) goto label_0x49cc6c;
    r376 = [self loadedAvatarURL];
    r377 = [(id)r374 isEqualToString:r376];
    if ((r377 & 1)) goto label_0x49cc6c;
    r378 = [self setLoadedAvatarURL:r374];
    r379 = [NSURL URLWithString:r374];
    if (!r379) goto label_0x49cc68;
    *&local_0xdd0 = /* weak */ self;
    r380 = [NSURLSession sharedSession];
    r381 = [(id)r380 dataTaskWithURL:r379 completionHandler:&local_0x7d0];
    r382 = [(id)r381 resume];

label_0x49cc6c: ;
    r383 = hook_or_fn_0x4a1798();
    r384 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r385 = hook_or_fn_0x492c94(@"comment", 5);
    if (r385) goto label_0x49ce20;
    if (r383 != 1) goto label_0x49cde0;
    r386 = hook_or_fn_0x41b9b8(1, 0, 5);
    if (!r386) goto label_0x49cdd8;
    r387 = [(id)r386 imageWithRenderingMode:1];
    if (!r387) goto label_0x49cde0;
    goto label_0x49ce20;

label_0x49cd10: ;
    r388 = hook_or_fn_0x494254(r11, @"isLiving");
    r389 = [(id)r388 boolValue];
    if (!(r389 & 1)) goto label_0x49cd44;
    goto label_0x49ca4c;

label_0x49cd44: ;
    r390 = [self nativeAvatarElement];
    if (((r390 == 0) & 1)) goto label_0x4a03bc;
    r391 = [self nativeAvatarElement];
    r392 = hook_or_fn_0x494254(r391, @"colorRingFacade");
    if (!r392) goto label_0x4a03b0;
    r393 = hook_or_fn_0x494254(r392, @"colorRingView");
    if (!r393) goto label_0x4a03b4;
    r394 = [(id)r393 isHidden];
    if ((r394 & 1)) goto label_0x4a03b4;
    r395 = [(id)r393 alpha];
    if (d0 <= 0.05) goto label_0x4a03b4;
    goto label_0x4a0408;
    r396 = [UIImage systemImageNamed:((r392 == 2) ? @"bubble.left.fill" : @"bubble.left") withConfiguration:r384];
    r397 = [(id)r396 imageWithRenderingMode:2];

label_0x49ce20: ;
    r398 = hook_or_fn_0x492c94(@"share");
    if (r398) goto label_0x49cee4;
    if (r392 != 1) goto label_0x49cea4;
    r399 = hook_or_fn_0x41b9b8(3, 0);
    if (!r399) goto label_0x49ce9c;
    r400 = [(id)r399 imageWithRenderingMode:1];
    if (!r400) goto label_0x49cea4;
    goto label_0x49cee4;
    r401 = [UIImage systemImageNamed:((r392 == 2) ? @"paperplane.fill" : @"square.and.arrow.up") withConfiguration:r384];
    r402 = [(id)r401 imageWithRenderingMode:2];

label_0x49cee4: ;
    r403 = [self commentPill];
    r404 = [UIColor colorWithWhite:v2 alpha:v3];
    r405 = [(id)r403 configureIcon:r397 tint:r404 countText:r125 iconOnly:0 glassMode:r32];
    r406 = [self likePill];
    r407 = [(id)r406 configureIcon:0 tint:0 countText:r129 iconOnly:0 glassMode:r32];
    r408 = [self isDigged];
    if (!r408) goto label_0x49cf80;
    r409 = hook_or_fn_0x45ed8c(r408, 0, 0);
    if (!r409) goto label_0x49cf80;
    r410 = [self likedPresetIdx];
    goto label_0x49cf84;

label_0x49cf80: ;

label_0x49cf84: ;
    r411 = [self updateLikePillVisualWithPreset:v2];
    r412 = [self favPill];
    r413 = [(id)r131 length];
    r414 = [(id)r412 configureIcon:0 tint:0 countText:r131 iconOnly:(r413 == 0) glassMode:r32];
    r415 = [self updateFavPillVisual];
    r416 = [self sharePill];
    r417 = [UIColor colorWithWhite:0 alpha:0];
    r418 = [(id)r127 length];
    r419 = [(id)r416 configureIcon:r402 tint:r417 countText:r127 iconOnly:(r418 == 0) glassMode:r32];
    r420 = DKPrefBool(@"DYInsXStyleHideActionComment", r402, r417);
    r421 = [self commentPill];
    r422 = [(id)r421 setHidden:r420];
    r423 = [self repostPill];
    r424 = [(id)r423 setHidden:1];
    r425 = DKPrefBool(@"DYInsXStyleHideActionLike", 1, r417);
    r426 = [self likePill];
    r427 = [(id)r426 setHidden:r425];
    r428 = DKPrefBool(@"DYInsXStyleHideActionFavorite", r425, r417);
    r429 = [self favPill];
    r430 = [(id)r429 setHidden:r428];
    r431 = DKPrefBool(@"DYInsXStyleHideActionShare", r428, r417);
    r432 = [self sharePill];
    r433 = [(id)r432 setHidden:r431];
    if (((r47 == 0) & 1)) goto label_0x49d0f0;
    r434 = [(id)r47 safeAreaInsets];
    goto label_0x49d0f4;

label_0x49d0f0: ;

label_0x49d0f4: ;
    if (d14 > 40) goto label_0x49d148;
    if (d15 >= 0.0) goto label_0x49d12c;
    r435 = hook_or_fn_0x45b3a4();
    goto label_0x49d148;

label_0x49d12c: ;

label_0x49d148: ;
    r436 = [self nativeBottomStack];
    if (!r436) goto label_0x49d290;
    r437 = [(id)r436 superview];
    if (!r437) goto label_0x49d28c;
    r438 = [(id)r436 isHidden];
    if ((r438 & 1)) goto label_0x49d28c;
    r439 = [(id)r436 alpha];
    if (d0 <= 0.05) goto label_0x49d28c;
    r440 = [(id)r436 layer];
    r441 = [(id)r440 mask];
    if (!(r441 == 0)) goto label_0x49d290;
    r442 = [(id)r436 subviews];
    r443 = [(id)r442 countByEnumeratingWithState:&local_0x790 objects:&local_0xc30 count:16];
    if (!r443) goto label_0x49d284;

label_0x49d220: ;

label_0x49d224: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x49d234;
    r444 = DY_SDK_CALL(objc_enumerationMutation, r442);

label_0x49d234: ;
    r445 = [v8[0] isHidden];
    if ((r445 & 1)) goto label_0x49d268;
    r446 = [v8[0] alpha];
    if (d0 <= d8) goto label_0x49d268;
    r447 = [v8[0] bounds];
    if (d3 < d10) goto label_0x49d268;
    r448 = [v8[0] bounds];
    if (d2 >= d13) goto label_0x4a0410;
    if ((0 + 1) < r443) goto label_0x49d224;
    r449 = [(id)r442 countByEnumeratingWithState:&local_0x790 objects:&local_0xc30 count:16];
    if (r449) goto label_0x49d220;
    goto label_0x49d290;

label_0x49d290: ;
    r450 = [self commentPill];
    r451 = [self likePill];
    r452 = [self favPill];
    r453 = [self sharePill];
    r454 = [NSDictionary dictionaryWithObjects:&local_0xc10 forKeys:&local_0xbf0 count:4];
    r455 = [NSMutableArray array];
    r456 = hook_or_fn_0x4a17d4(r455, &local_0xc10, &local_0xbf0);
    r457 = [(id)r456 countByEnumeratingWithState:&local_0x750 objects:&local_0xb70 count:16];
    if (!r457) goto label_0x49d404;

label_0x49d3a0: ;

label_0x49d3a4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x49d3b4;
    r458 = DY_SDK_CALL(objc_enumerationMutation, r456);

label_0x49d3b4: ;
    r459 = [(id)r454 objectForKeyedSubscript:v8[0]];
    if (!r459) goto label_0x49d3e4;
    r460 = [(id)r459 isHidden];
    if ((r460 & 1)) goto label_0x49d3e4;
    r461 = [(id)r455 addObject:r459];
    if ((0 + 1) < r457) goto label_0x49d3a4;
    r462 = [(id)r456 countByEnumeratingWithState:&local_0x750 objects:&local_0xb70 count:16];
    if (r462) goto label_0x49d3a0;
    r463 = [(id)r455 count];
    r464 = [self actionBar];
    if (((r463 == 0) & 1)) goto label_0x49d528;
    r465 = [(id)r464 setHidden:0];
    r466 = [self actionBar];
    r467 = [(id)r466 setTransform:&local_0xdd0];
    r468 = [self actionBar];
    r469 = [(id)r468 setFrame:CGRectMake(14, d1, d2, 36)];
    r470 = hook_or_fn_0x4a17e8((r32 != 0), &local_0xdd0, &local_0xb70);
    if (!(r32 != 0)) goto label_0x49d530;
    r471 = [(id)r455 count];
    goto label_0x49d53c;
    r472 = [(r32 != 0) setHidden:1];
    goto label_0x49d5f4;

label_0x49d530: ;
    r473 = [(id)r455 count];
    if (r473 < 2) goto label_0x49d558;
    r474 = [(id)r455 count];

label_0x49d558: ;
    r475 = [(id)r455 count];
    if (0 >= r475) goto label_0x49d5bc;
    r476 = [(id)r455 objectAtIndexedSubscript:0];
    r477 = [(id)r476 setFrame:CGRectMake(((d1 - d0) * 0.5), 0.0, d2, 36)];
    r478 = [(id)r476 setNeedsLayout];
    goto label_0x49d574;

label_0x49d5bc: ;
    r479 = [self actionBar];
    r480 = hook_or_fn_0x4a17f4(r479, (((r32 != 0) != 0) ? @"actionsGlass" : @"actions"));
    r481 = [self actionBar];
    r482 = [(id)r481 isHidden];
    if (!0) goto label_0x49d6a0;
    r483 = [self dateBottomLabel];
    r484 = [(id)r483 setTransform:&local_0xdd0];
    r485 = [self dateBottomLabel];
    r486 = [(id)r485 setFrame:CGRectMake(14, (d1 + -16), d2, 16)];
    goto label_0x49d6c4;

label_0x49d6a0: ;
    r487 = [self dateBottomLabel];
    r488 = [(id)r487 setFrame:CGRectMake(d0, d1, d2, d3)];
    r489 = [self captionLabel];
    r490 = [(id)r489 setTransform:&local_0xdd0];
    r491 = [(id)r142 length];
    if (!r491) goto label_0x49d7b4;
    r492 = [UIFont systemFontOfSize:&local_0xdd0 weight:v3];
    r493 = [UIFont systemFontOfSize:&local_0xdd0 weight:v3];
    r494 = [NSMutableParagraphStyle new];
    r495 = [(id)r494 setLineSpacing:&local_0xdd0];
    r496 = [(id)r494 setLineBreakMode:4];
    r497 = hook_or_fn_0x394ef8([NSMutableAttributedString alloc], 4);
    if (!r497) goto label_0x49d814;
    goto label_0x49d858;
    r498 = [self setCaptionLinks:NSArray0__struct];
    r499 = [self setCaptionVisibleLen:0];
    r500 = [self captionLabel];
    r501 = [(id)r500 setHidden:1];
    r502 = [self captionLabel];
    r503 = [(id)r502 setFrame:CGRectMake(2.5, (*UIFontWeightMedium), d2, d3)];
    goto label_0x49e718;

label_0x49d814: ;
    r504 = hook_or_fn_0x394ea0();
    if (!r504) goto label_0x49d834;
    goto label_0x49d858;
    r505 = [UIColor colorWithWhite:v2 alpha:v3];
    r506 = [NSDictionary dictionaryWithObjects:&local_0xb58 forKeys:&local_0xb40 count:3];
    r507 = [[NSMutableAttributedString alloc] initWithString:r142 attributes:r506];
    if (!1) goto label_0x49d8a8;

label_0x49d8a8: ;
    if (r500) goto label_0x49d8b0;
    r508 = [(id)r142 length];
    if (!r508) goto label_0x49e27c;
    r509 = [NSMutableArray array];
    r510 = [NSMutableIndexSet indexSet];
    r511 = hook_or_fn_0x494254(r10, @"textExtra");
    r512 = [NSArray class];
    r513 = DY_SDK_CALL(objc_opt_isKindOfClass, r511, r512);
    if (!(r513 & 1)) goto label_0x49e110;
    r514 = [(id)r511 countByEnumeratingWithState:&local_0x960 objects:&local_0xdd0 count:16];
    if (!r514) goto label_0x49e10c;

label_0x49d964: ;

label_0x49d974: ;
    if ((*v8) == (*r514)) goto label_0x49d998;
    r515 = DY_SDK_CALL(objc_enumerationMutation, r511);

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
    r519 = DY_SDK_CALL(objc_opt_respondsToSelector, r518, @selector(description));
    if (!(r519 & 1)) goto label_0x49da74;
    r520 = [(id)r518 description];
    r521 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r522 = [(id)r520 stringByTrimmingCharactersInSet:r521];

label_0x49da74: ;
    r523 = [(id)v8 isEqualToString:@"0"];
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
    r527 = [NSString class];
    r528 = DY_SDK_CALL(objc_opt_isKindOfClass, r526, r527);
    r529 = hook_or_fn_0x494254(v8[v10], @"hashtagName");
    if (!r529) goto label_0x49db68;
    goto label_0x49db84;

label_0x49db68: ;
    r530 = hook_or_fn_0x494254(v8[v10], @"hashTagName");
    r531 = [NSString class];
    r532 = DY_SDK_CALL(objc_opt_isKindOfClass, r530, r531);
    r533 = hook_or_fn_0x494254(v8[v10], @"hashtagId");
    if (!r533) goto label_0x49dbe0;
    goto label_0x49dc2c;

label_0x49dbe0: ;
    r534 = hook_or_fn_0x494254(v8[v10], @"hashTagId");
    if (!r534) goto label_0x49dc0c;
    goto label_0x49dc28;

label_0x49dc0c: ;
    r535 = hook_or_fn_0x494254(v8[v10], @"cid");
    r536 = DY_SDK_CALL(objc_opt_respondsToSelector, r535, @selector(description));
    if (!(r536 & 1)) goto label_0x49dc5c;
    r537 = [(id)r535 description];

label_0x49dc5c: ;
    r538 = [(id)r537 isEqualToString:@"0"];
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
    r542 = [NSString class];
    r543 = DY_SDK_CALL(objc_opt_isKindOfClass, r541, r542);
    r544 = hook_or_fn_0x494254(v8[v10], @"start");
    r545 = [(id)r544 integerValue];
    r546 = hook_or_fn_0x494254(v8[v10], @"end");
    r547 = [(id)r546 integerValue];
    tmp548 = (r547 - ((((r547 >= 0) ? ((r545 >= 0) ? (0 == 0) : (0 + 1)) : (0 + 1)) != 0) ? 0 : 0));
    tmp549 = (r545 - ((((r547 >= 0) ? ((r545 >= 0) ? (0 == 0) : (0 + 1)) : (0 + 1)) != 0) ? 0 : 0));
    if (((r547 >= 0) ? ((r545 >= 0) ? (0 == 0) : (0 + 1)) : (0 + 1)) > 0) goto label_0x49dd9c;
    if (r547 <= r545) goto label_0x49dd9c;
    r550 = [(id)r142 length];
    if (tmp548 <= r550) goto label_0x49de80;
    r551 = [(((*v8) != (*r514)) ? r530 : @"") length];
    if (!r551) goto label_0x49ddc0;
    r552 = [@"#" stringByAppendingString:(((*v8) != (*r514)) ? r530 : @"")];
    goto label_0x49dde0;
    r553 = [((0 != 0) ? r541 : @"") length];
    if (!r553) goto label_0x49dfa4;
    r554 = [@"@" stringByAppendingString:((0 != 0) ? r541 : @"")];

label_0x49dde0: ;
    r555 = [(id)v0 length];
    if (!r555) goto label_0x49de38;
    r556 = [(id)r142 length];
    if (0 >= r556) goto label_0x49de38;
    r557 = [(id)r142 length];
    r558 = [(id)r142 rangeOfString:v0 options:0 range:0];
    if (r558 != 9223372036854775807) goto label_0x49de30;
    r559 = [(id)r142 rangeOfString:v0];

label_0x49de30: ;
    goto label_0x49de40;

label_0x49de38: ;
    if ((((9223372036854775807 == 9223372036854775807) ? w8 : (0 + 1)) & 1)) goto label_0x49dec0;
    if (r547 <= r545) goto label_0x49e088;
    r560 = [(id)r142 length];
    if (tmp549 >= r560) goto label_0x49e088;
    r561 = [(id)r142 length];
    if (tmp548 hi r561) goto label_0x49deb8;
    goto label_0x49e088;

label_0x49de80: ;
    r562 = [(id)r142 substringWithRange:tmp549];
    r563 = [(id)r562 hasPrefix:@"#"];
    if ((r563 & 1)) goto label_0x49deb4;
    r564 = [(id)r562 hasPrefix:@"@"];
    if (!(r564 & 1)) goto label_0x49e028;

label_0x49deb8: ;

label_0x49dec0: ;
    if (tmp549 == v9) goto label_0x49e088;
    if (!(tmp548 - tmp549)) goto label_0x49e088;
    r565 = [(id)r142 length];
    if (((tmp548 - tmp549) + tmp549) hi r565) goto label_0x49e088;
    r566 = [(id)r142 substringWithRange:tmp549];
    r567 = [@"" length];
    if (r567) goto label_0x49df1c;
    r568 = [(((*v8) != (*r514)) ? r526 : @"") length];
    if (r568) goto label_0x49df1c;
    r569 = [(id)r566 hasPrefix:@"@"];
    if (!(r569 & 1)) goto label_0x49e0c8;

label_0x49df20: ;
    r570 = [DIXCaptionLink new];
    r571 = [(id)r570 setRange:tmp549];
    r572 = [(id)r570 setIsMention:1];
    if (!0) goto label_0x49dfac;
    r573 = [(((*v8) != (*r514)) ? r530 : @"") length];
    if (r573) goto label_0x49df88;
    r574 = [NSCharacterSet characterSetWithCharactersInString:@"#"];
    r575 = [(id)r566 stringByTrimmingCharactersInSet:r574];

label_0x49df88: ;
    r576 = [(id)r570 setText:v2];
    if (!(r573 == 0)) goto label_0x49dff0;
    goto label_0x49dfec;

label_0x49dfa4: ;
    goto label_0x49dde4;
    r577 = [NSCharacterSet characterSetWithCharactersInString:@"@"];
    r578 = [(id)r566 stringByTrimmingCharactersInSet:r577];
    r579 = [(id)r578 length];
    r580 = [(id)r570 setText:((r579 == 0) ? ((0 != 0) ? r541 : @"") : r578)];

label_0x49dff0: ;
    r581 = [(id)r570 setUid:@""];
    r582 = [(id)r570 setSecUID:(((*v8) != (*r514)) ? r526 : @"")];
    r583 = [(id)r570 text];
    r584 = [(id)r583 length];
    if (!r584) goto label_0x49e030;
    goto label_0x49e058;
    goto label_0x49dd9c;

label_0x49e030: ;
    r585 = [(id)r570 uid];
    r586 = [(id)r585 length];
    if (((r586 == 0) & 1)) goto label_0x49e080;

label_0x49e058: ;
    r587 = [(id)r509 addObject:r570];
    r588 = [(id)r510 addIndexesInRange:tmp549];
    if ((v10 + 1) < r514) goto label_0x49d974;
    goto label_0x49e0f4;
    r589 = [(((*v8) != (*r514)) ? r530 : @"") length];
    if (r589) goto label_0x49e0e8;
    r590 = [@"" length];
    if (r590) goto label_0x49e0e8;
    r591 = [(id)r566 hasPrefix:@"#"];
    if (!r591) goto label_0x49e084;

label_0x49e0e8: ;
    goto label_0x49df20;
    r592 = [(id)r511 countByEnumeratingWithState:&local_0x960 objects:&local_0xdd0 count:16];
    if (r592) goto label_0x49d964;

label_0x49e110: ;
    if (g_data_0x890fb0 != -1) goto label_0x4a05bc;
    r593 = [(id)r142 length];
    r594 = [(id)g_data_0x890fa8 matchesInString:r142 options:0 range:0];
    r595 = [(id)r594 countByEnumeratingWithState:&local_0x920 objects:&local_0xd50 count:16];
    if (!r595) goto label_0x49e25c;

label_0x49e178: ;

label_0x49e17c: ;
    if ((*1.0227e-312) == (*1.0227e-312)) goto label_0x49e18c;
    r596 = DY_SDK_CALL(objc_enumerationMutation, r594);

label_0x49e18c: ;
    r597 = [&local_0x920[0] range];
    if (v1 < 2) goto label_0x49e244;
    r598 = [&local_0x920[0] range];
    r599 = [(id)r510 intersectsIndexesInRange:r598];
    if ((r599 & 1)) goto label_0x49e244;
    r600 = [&local_0x920[0] range];
    r601 = [(id)r142 substringWithRange:r600];
    r602 = [DIXCaptionLink new];
    r603 = [&local_0x920[0] range];
    r604 = [(id)r602 setRange:r603];
    r605 = [(id)r601 hasPrefix:@"@"];
    r606 = [(id)r602 setIsMention:r605];
    r607 = [(id)r601 substringFromIndex:1];
    r608 = [(id)r602 setText:r607];
    r609 = [(id)r602 setUid:@""];
    r610 = [(id)r602 setSecUID:@""];
    r611 = [(id)r509 addObject:r602];
    if ((0 + 1) < r595) goto label_0x49e17c;
    r612 = [(id)r594 countByEnumeratingWithState:&local_0x920 objects:&local_0xd50 count:16];
    if (r612) goto label_0x49e178;
    r613 = [(id)r509 copy];
    goto label_0x49e280;
    r614 = [self setCaptionLinks:NSArray0__struct];
    r615 = [self captionLinks];
    r616 = [(id)r615 countByEnumeratingWithState:&local_0x680 objects:&local_0xac0 count:16];
    if (!r616) goto label_0x49e384;

label_0x49e2d0: ;

label_0x49e2d4: ;
    if ((*v8) == DITopDropCustomizeVC) goto label_0x49e2e4;
    r617 = DY_SDK_CALL(objc_enumerationMutation, r615);

label_0x49e2e4: ;
    r618 = [v8[0] range];
    r619 = [(id)r507 length];
    if ((r618 + v1) hi r619) goto label_0x49e368;
    r620 = [NSDictionary dictionaryWithObjects:&local_0xab0 forKeys:&local_0xaa0 count:2];
    r621 = [v8[0] range];
    r622 = [(id)r507 addAttributes:r620 range:r621];
    if ((0 + 1) < r616) goto label_0x49e2d4;
    r623 = [(id)r615 countByEnumeratingWithState:&local_0x680 objects:&local_0xac0 count:16];
    if (r623) goto label_0x49e2d0;
    r624 = [(id)r502 lineHeight];
    r625 = [(id)r494 lineSpacing];
    r626 = [(id)r507 boundingRectWithSize:3 options:0 context:16];
    r627 = [UIFont systemFontOfSize:3 weight:0];
    r628 = [UIColor colorWithWhite:3 alpha:0];
    r629 = [NSDictionary dictionaryWithObjects:&local_0xa88 forKeys:&local_0xa70 count:3];
    r630 = [(id)r142 length];
    r631 = [self setCaptionVisibleLen:r630];
    r632 = [self captionExpanded];
    if (@selector(iconOnlyMode) != 1) goto label_0x49e52c;
    r633 = [[NSAttributedString alloc] initWithString:@"... 展开" attributes:r629];
    r634 = [(id)r142 length];

label_0x49e4b8: ;
    if (1 >= r634) goto label_0x49e584;
    r635 = [(id)r142 rangeOfComposedCharacterSequencesForRange:0];
    r636 = [(id)r507 attributedSubstringFromRange:r635];
    r637 = [(id)r636 mutableCopy];
    r638 = [(id)r637 appendAttributedString:r633];
    r639 = [(id)r637 boundingRectWithSize:3 options:0 context:v4];
    goto label_0x49e4b8;

label_0x49e52c: ;
    r640 = [self captionExpanded];
    if (w8 != 1) goto label_0x49e5e4;
    r641 = [(id)r507 mutableCopy];
    r642 = [[NSAttributedString alloc] initWithString:@"  收起" attributes:r629];
    r643 = [(id)r641 appendAttributedString:r642];
    goto label_0x49e5dc;

label_0x49e584: ;
    tmp644 = ((((d0 hi d10) ? 1 : (d10 > (d8 + 2))) hi 1) ? ((d0 hi d10) ? 1 : (d10 > (d8 + 2))) : (0 + 1));
    r645 = [(id)r142 rangeOfComposedCharacterSequencesForRange:0];
    r646 = [self setCaptionVisibleLen:(r645 + v1)];
    r647 = [(id)r507 attributedSubstringFromRange:r645];
    r648 = [(id)r647 mutableCopy];
    r649 = [(id)r648 appendAttributedString:r641];

label_0x49e5e4: ;
    r650 = [self captionLabel];
    r651 = [(id)r650 setHidden:0];
    r652 = [self captionExpanded];
    r653 = [self captionLabel];
    r654 = [(id)r653 setNumberOfLines:((r652 != 0) ? 10 : 2)];
    r655 = [self captionLabel];
    r656 = [(id)r655 setAttributedText:r648];
    r657 = [self captionExpanded];
    r658 = [self captionLabel];
    r659 = [(id)r658 sizeThatFits:r648];
    r660 = [(id)r502 lineHeight];
    r661 = [self captionLabel];
    r662 = [(id)r661 setFrame:CGRectMake(14, (240 - d9), d2, d3)];
    r663 = [self captionLabel];
    r664 = hook_or_fn_0x4a17f4(r663, @"caption", r648);
    r665 = [(id)r177 length];
    if (!((r665 == 0) & 1)) goto label_0x49e778;
    r666 = [self riskNoticeLabel];
    r667 = [(id)r666 setHidden:1];
    r668 = [self riskNoticeLabel];
    r669 = [(id)r668 setFrame:CGRectMake((d9 + 10), ((240 - d9) - (d9 + 10)), d2, d3)];
    goto label_0x49e9dc;

label_0x49e778: ;
    r670 = [NSMutableAttributedString new];
    r671 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:v3];
    r672 = [UIImage systemImageNamed:@"exclamationmark.circle" withConfiguration:r671];
    r673 = [UIColor colorWithWhite:@"exclamationmark.circle" alpha:r671];
    r674 = [(id)r672 imageWithTintColor:r673 renderingMode:1];
    if (!r674) goto label_0x49e8d0;
    r675 = [NSTextAttachment new];
    r676 = [(id)r675 setImage:r674];
    r677 = [(id)r675 setBounds:r674];
    r678 = [NSAttributedString attributedStringWithAttachment:r675];
    r679 = [(id)r670 appendAttributedString:r678];
    r680 = [self riskNoticeLabel];
    r681 = [(id)r680 font];
    r682 = [NSDictionary dictionaryWithObjects:&local_0xa68 forKeys:&local_0xa60 count:1];
    r683 = [[NSAttributedString alloc] initWithString:@" " attributes:r682];
    r684 = [(id)r670 appendAttributedString:r683];
    r685 = [self riskNoticeLabel];
    r686 = [(id)r685 font];
    r687 = [UIColor colorWithWhite:r683 alpha:r682];
    r688 = [NSDictionary dictionaryWithObjects:&local_0xa50 forKeys:&local_0xa40 count:2];
    r689 = [[NSAttributedString alloc] initWithString:r177 attributes:r688];
    r690 = [(id)r670 appendAttributedString:r689];
    r691 = [self riskNoticeLabel];
    r692 = [(id)r691 setAttributedText:r670];
    r693 = [self riskNoticeLabel];
    r694 = [(id)r693 setHidden:0];
    r695 = [self riskNoticeLabel];
    r696 = [(id)r695 setFrame:CGRectMake(14, (-1.8 + -16), 12, 16)];
    r697 = [self authorContainer];
    r698 = [(id)r697 setTransform:&local_0xdd0];
    r699 = [self authorContainer];
    r700 = [(id)r699 setFrame:CGRectMake(14, (((-1.8 + -16) + -22) + -44), 12, 44)];
    r701 = [self avatarBtn];
    r702 = [(id)r701 setTransform:&local_0xdd0];
    r703 = [self avatarBtn];
    r704 = [(id)r703 setFrame:CGRectMake(0.0, 2, 40, 44)];
    r705 = [self nicknameBtn];
    r706 = [(id)r705 setTransform:&local_0xdd0];
    r707 = [self verifiedBadgeIV];
    r708 = [(id)r707 setTransform:&local_0xdd0];
    r709 = [self riskPillLabel];
    r710 = [(id)r709 setTransform:&local_0xdd0];
    r711 = [self handleLabel];
    r712 = [(id)r711 setTransform:&local_0xdd0];
    r713 = [self dateInlineLabel];
    r714 = [(id)r713 setTransform:&local_0xdd0];
    r715 = [self followGlass];
    r716 = [(id)r715 setTransform:&local_0xdd0];
    if ((r37 & 1)) goto label_0x49ec34;
    r717 = [self isFollowed];

label_0x49ec34: ;
    r718 = hook_or_fn_0x4a1940(@"musicDisc");
    if (d0 <= 0.5) goto label_0x49ec50;
    goto label_0x49ec64;

label_0x49ec50: ;
    r719 = hook_or_fn_0x4a19e0(@"musicDisc");
    r720 = [self verifiedBadgeIV];
    r721 = [(id)r720 isHidden];
    if (!r178) goto label_0x49ecd8;
    r722 = hook_or_fn_0x45cd7c(r177);
    goto label_0x49ece0;

label_0x49ecd8: ;

label_0x49ece0: ;
    r723 = [(id)v0 length];
    if (!r723) goto label_0x49ed74;
    r724 = [self riskPillLabel];
    r725 = [(id)r724 font];
    r726 = [NSDictionary dictionaryWithObjects:&local_0xa38 forKeys:&local_0xa30 count:1];
    r727 = [(id)v0 sizeWithAttributes:r726];
    r728 = [self nicknameBtn];
    r729 = [(id)r728 titleLabel];
    r730 = [(id)r729 font];
    r731 = [NSDictionary dictionaryWithObjects:&local_0xa28 forKeys:&local_0xa20 count:1];
    r732 = [@"抖音用户" sizeWithAttributes:r731];
    r733 = [0 length];
    if (!r733) goto label_0x49ee88;
    r734 = [0 size];
    r735 = [0 length];
    if (!r735) goto label_0x49eeac;
    r736 = [0 size];

label_0x49eeac: ;
    if ((d8 > 0.0) != 1) goto label_0x49ef4c;
    if (((d8 + 8) + d10) ls d9) goto label_0x49ef94;
    r737 = [self authorContainer];
    r738 = [(id)r737 setFrame:CGRectMake(14, (d1 + -60), d2, 60)];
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
    r739 = [0 length];
    if (r739) goto label_0x49efd8;
    r740 = [0 length];

label_0x49efd8: ;
    r741 = [self nicknameBtn];
    r742 = [(id)r741 setFrame:CGRectMake(50, d1, d2, 21)];
    r743 = [self verifiedBadgeIV];
    r744 = [(id)r743 setFrame:CGRectMake(((d12 + 50) + 4), 2.5, 16, 16)];
    r745 = [self riskPillLabel];
    if (!(d11 > 0.0)) goto label_0x49f094;
    r746 = [(id)r745 setText:v0];
    r747 = [self riskPillLabel];
    r748 = [(id)r747 setHidden:0];
    goto label_0x49f0a8;
    r749 = [(id)r747 setHidden:1];

label_0x49f0a8: ;
    r750 = [self riskPillLabel];
    r751 = [(id)r750 setFrame:CGRectMake(d0, d1, d2, d3)];
    r752 = [0 length];
    if (!r752) goto label_0x49f0e8;
    goto label_0x49f0f4;

label_0x49f0f4: ;
    r753 = [self handleLabel];
    r754 = [(id)r753 setFrame:CGRectMake(d0, d1, d2, d3)];
    r755 = [0 length];
    if (!r755) goto label_0x49f154;
    if (!0) goto label_0x49f180;
    r756 = [self dateInlineLabel];
    r757 = [(id)r756 setFrame:CGRectMake(50, 40, d2, 16)];
    goto label_0x49f1cc;
    r758 = [self dateInlineLabel];
    r759 = [(id)r758 setFrame:CGRectMake(50, 40, d2, 16)];
    goto label_0x49f1cc;
    r760 = [0 length];
    r761 = [self dateInlineLabel];
    r762 = [(id)r761 setFrame:CGRectMake((50 - d11), 24, d2, 16)];
    r763 = [self followGlass];
    r764 = [(id)r763 setHidden:r37];
    if ((r37 & 1)) goto label_0x49f380;
    r765 = [self followGlass];
    r766 = [(id)r765 frame];
    r767 = DY_SDK_CALL(CGRectEqualToRect, r766, r37);
    r768 = [self followGlass];
    r769 = [(id)r768 setFrame:CGRectMake(((((d9 + 50) + 10) + 38) + 8), 8, d2, 28)];
    r770 = [self followGlass];
    r771 = [(id)r770 bounds];
    r772 = [self followPillBtn];
    r773 = [(id)r772 setFrame:CGRectMake(((((d9 + 50) + 10) + 38) + 8), 8, d2, 28)];
    r774 = [self window];
    if (!r774) goto label_0x49f380;
    r775 = [self followGlassReady];
    if (!(0x4043000000000000 & 1)) goto label_0x49f350;
    r776 = [self followGlass];
    r777 = [(id)r776 effect];
    if ((r777 == 0)) goto label_0x49f354;
    goto label_0x49f380;

label_0x49f354: ;
    r778 = [self followGlass];
    r779 = hook_or_fn_0x492394(r778, 1, 1);
    r780 = [self setFollowGlassReady:1];
    r781 = [self dateFollowLabel];
    r782 = [(id)r781 setFrame:CGRectMake(14, d1, d2, d3)];
    r783 = [self avatarBtn];
    r784 = hook_or_fn_0x4a17f4(r783, @"avatar", 1);
    r785 = [self nicknameBtn];
    r786 = hook_or_fn_0x4a17f4(r785, @"nickname", 1);
    r787 = [self verifiedBadgeIV];
    r788 = hook_or_fn_0x4a17f4(r787, @"badge", 1);
    r789 = [self handleLabel];
    r790 = hook_or_fn_0x4a17f4(r789, @"handle", 1);
    r791 = [self dateBottomLabel];
    r792 = [(id)r791 isHidden];
    if (!(r792 & 1)) goto label_0x49f4bc;
    r793 = [self dateInlineLabel];
    r794 = [(id)r793 isHidden];
    if ((r794 & 1)) goto label_0x49f524;
    r795 = [self dateInlineLabel];
    r796 = [(id)r795 setTransform:&local_0xdd0];
    r797 = [self dateInlineLabel];
    goto label_0x49f510;
    r798 = [self dateBottomLabel];
    r799 = [(id)r798 setTransform:&local_0xdd0];
    r800 = [self dateBottomLabel];

label_0x49f510: ;
    r801 = hook_or_fn_0x4a17f4(@"dateMeta");

label_0x49f524: ;
    r802 = [self followGlass];
    r803 = [self isFollowed];
    r804 = hook_or_fn_0x4a17f4(r802, @"follow");
    r805 = [self authorContainer];
    r806 = hook_or_fn_0x4a17f4(r805, @"authorRow");
    r807 = [self poiAnchorBtn];
    r808 = [(id)r807 setHidden:1];
    r809 = [self poiAnchorBtn];
    r810 = [(id)r809 setFrame:CGRectMake(1, 1, d2, d3)];
    r811 = [self authorContainer];
    r812 = [(id)r811 frame];
    r813 = DY_SDK_CALL(CGRectGetMinY, r812, @"authorRow", 1);
    r814 = [self nativePoiAnchorView];
    if (!r814) goto label_0x49f6cc;
    r815 = [(id)r814 superview];
    if (!r815) goto label_0x49f6c8;
    r816 = [(id)r814 isHidden];
    if ((r816 & 1)) goto label_0x49f6c8;
    r817 = [(id)r814 alpha];
    if (1 <= 0.05) goto label_0x49f6c8;
    r818 = [(id)r814 bounds];
    if (((d3 < 12) & 1)) goto label_0x49f6cc;
    r819 = [(id)r814 setTransform:&local_0xdd0];
    r820 = [(id)r814 bounds];
    r821 = [(id)r814 convertRect:r3 toView:v3];
    if (d3 hi 12) goto label_0x49f6cc;
    r822 = DY_SDK_CALL(CGRectGetMaxY, r821, @"authorRow", r3);
    r823 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r822, @"authorRow", r3);
    r824 = [(id)r814 setTransform:&local_0xdd0];
    goto label_0x49f6cc;

label_0x49f6cc: ;
    if (!&local_0x920[0x28]) goto label_0x49f6f8;
    r825 = [&local_0x920[0x28] superview];
    if (!r825) goto label_0x49f6f4;
    r826 = [&local_0x920[0x28] isHidden];
    if (!r826) goto label_0x49f7c8;

label_0x49f6f8: ;
    if (!(d0 >= 12)) goto label_0x49f758;
    r827 = hook_or_fn_0x494254(r38, @"danmakuInputButton");
    r828 = [UIButton class];
    r829 = DY_SDK_CALL(objc_opt_isKindOfClass, r827, r828);
    if (!(r829 & 1)) goto label_0x49f888;
    r830 = [(id)r827 imageForState:0];
    if (!r830) goto label_0x49f854;
    goto label_0x49f9b4;

label_0x49f758: ;
    r831 = [self danmakuBtn];
    r832 = [(id)r831 setHidden:1];
    r833 = [self danmakuBtn];
    r834 = [(id)r833 setFrame:CGRectMake(d0, d1, d2, d3)];
    r835 = [self danmakuGlass];
    r836 = [(id)r835 setHidden:1];
    r837 = [self danmakuGlass];
    r838 = [(id)r837 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x49fc00;

label_0x49f7c8: ;
    r839 = [&local_0x920[0x28] alpha];
    if (!(d0 > 0.05)) goto label_0x49f6f8;
    r840 = [&local_0x920[0x28] setTransform:&local_0xdd0];
    r841 = [&local_0x920[0x28] bounds];
    r842 = [&local_0x920[0x28] convertRect:r3 toView:v3];
    r843 = DY_SDK_CALL(CGRectGetMaxY, r842, r3);
    if (CGAffineTransformIdentity[0x20] <= (d9 + -12)) goto label_0x49f6f8;
    r844 = DY_SDK_CALL(CGRectGetMaxY, r843, r3);
    r845 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r844, r3);
    r846 = [&local_0x920[0x28] setTransform:&local_0xdd0];
    goto label_0x49f6f8;

label_0x49f854: ;
    r847 = [(id)r835 imageView];
    r848 = [(id)r847 image];
    if (r848) goto label_0x49f9b8;

label_0x49f888: ;
    r849 = [(id)r38 subviews];
    r850 = [(id)r849 countByEnumeratingWithState:&local_0x400 objects:&local_0x9a0 count:16];
    if (!r850) goto label_0x49f964;

label_0x49f8cc: ;

label_0x49f8d0: ;
    if ((*v8) == (*v8)) goto label_0x49f8e0;
    r851 = DY_SDK_CALL(objc_enumerationMutation, r849);

label_0x49f8e0: ;
    r852 = [UIButton class];
    r853 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r852);
    if (!(r853 & 1)) goto label_0x49f948;
    r854 = [v8[0] imageForState:0];
    if (r854) goto label_0x49f9ac;
    r855 = [v8[0] imageView];
    r856 = [(id)r855 image];
    if (r856) goto label_0x49f9b4;
    if ((0 + 1) < r850) goto label_0x49f8d0;
    r857 = [(id)r849 countByEnumeratingWithState:&local_0x400 objects:&local_0x9a0 count:16];
    if (r857) goto label_0x49f8cc;
    r858 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:&local_0x9a0];
    r859 = [UIImage systemImageNamed:@"text.bubble" withConfiguration:r858];
    goto label_0x49f9b4;

label_0x49f9b8: ;
    r860 = [self danmakuBtn];
    r861 = [(id)r860 setImage:r859 forState:0];
    r862 = [self danmakuBtn];
    r863 = [(id)r862 setHidden:0];
    r864 = [self danmakuBtn];
    r865 = [(id)r864 setAlpha:1];
    r866 = [self danmakuBtn];
    r867 = [(id)r866 setFrame:CGRectMake(14, d1, d2, d3)];
    r868 = [self danmakuGlass];
    if (((v8 == 0) & 1)) goto label_0x49fb80;
    r869 = [(id)r868 setHidden:0];
    r870 = [self danmakuGlass];
    r871 = [(id)r870 setFrame:CGRectMake(14, d1, d2, d3)];
    r872 = [self lastDanmakuGlassMode];
    if (r872 != v8) goto label_0x49fac4;
    r873 = [self danmakuGlass];
    r874 = [(id)r873 effect];
    if (!(r874 == 0)) goto label_0x49fafc;

label_0x49fac4: ;
    r875 = [self danmakuGlass];
    r876 = hook_or_fn_0x492394(r875, (v8 == 2), 1);
    r877 = [self setLastDanmakuGlassMode:v8];
    r878 = [UIColor clearColor];
    r879 = [self danmakuBtn];
    r880 = [(id)r879 setBackgroundColor:r878];
    r881 = [self danmakuBtn];
    r882 = [(id)r881 layer];
    r883 = [(id)r882 setBorderWidth:0.0];
    r884 = [self danmakuBtn];
    r885 = [self bringSubviewToFront:r884];
    goto label_0x49fbf8;
    r886 = [(id)r884 setHidden:1];
    r887 = [UIColor colorWithWhite:1 alpha:v3];
    r888 = [self danmakuBtn];
    r889 = [(id)r888 setBackgroundColor:r887];
    r890 = [self danmakuBtn];
    r891 = [(id)r890 layer];
    r892 = [(id)r891 setBorderWidth:0.6];
    if (!(r33 == 2)) goto label_0x49fc28;
    r893 = [self musicDiscGlass];
    r894 = [(id)r893 setHidden:1];
    goto label_0x4a0050;

label_0x49fc28: ;
    r895 = hook_or_fn_0x494254(r10, @"music");
    r896 = hook_or_fn_0x494254(r895, @"musicID");
    if (!r896) goto label_0x49fc6c;
    goto label_0x49fc8c;

label_0x49fc6c: ;
    r897 = hook_or_fn_0x494254(r895, @"idStr");
    r898 = DY_SDK_CALL(objc_opt_respondsToSelector, r897, @selector(description));
    if (!(r898 & 1)) goto label_0x49fcbc;
    r899 = [(id)r897 description];
    goto label_0x49fcc0;

label_0x49fcc0: ;
    r900 = [self setBoundMusicID:@""];
    if (!(r898 & 1)) goto label_0x49fcd4;

label_0x49fcd4: ;
    r901 = [self nativeMusicBtn];
    r902 = hook_or_fn_0x45c090(r901);
    if (!r902) goto label_0x49fd28;
    r903 = [self musicCoverIV];
    r904 = [(id)r903 setImage:r902];
    r905 = [self setLoadedMusicURL:@""];
    goto label_0x49fe24;

label_0x49fd28: ;
    r906 = hook_or_fn_0x45c1e4(r10);
    r907 = [(id)r906 length];
    if (!r907) goto label_0x49fe20;
    r908 = [self loadedMusicURL];
    r909 = [(id)r906 isEqualToString:r908];
    if ((r909 & 1)) goto label_0x49fe20;
    r910 = [self setLoadedMusicURL:r906];
    r911 = [NSURL URLWithString:r906];
    if (!r911) goto label_0x49fe1c;
    *&local_0xdd0 = /* weak */ self;
    r912 = [NSURLSession sharedSession];
    r913 = [(id)r912 dataTaskWithURL:r911 completionHandler:&local_0x3d0];
    r914 = [(id)r913 resume];

label_0x49fe24: ;
    r915 = [self musicDiscGlass];
    r916 = [(id)r915 setHidden:0];
    r917 = [self musicDiscGlass];
    r918 = [(id)r917 setTransform:&local_0xdd0];
    if (!(d0 > 0.5)) goto label_0x49fea0;
    goto label_0x49fee0;

label_0x49fea0: ;
    r919 = [self authorContainer];
    r920 = [(id)r919 frame];
    r921 = DY_SDK_CALL(CGRectGetMinY, r920);

label_0x49fee0: ;
    r922 = [self musicDiscGlass];
    r923 = [(id)r922 frame];
    r924 = DY_SDK_CALL(CGRectEqualToRect, r923);
    r925 = [self musicDiscGlass];
    r926 = [(id)r925 setFrame:CGRectMake(d0, d1, d2, d3)];
    r927 = [self musicDiscGlass];
    r928 = [(id)r927 bounds];
    r929 = [self musicDiscBtn];
    r930 = [(id)r929 setFrame:CGRectMake(d0, d1, d2, d3)];
    r931 = [self window];
    if (!r931) goto label_0x4a001c;
    if (!r924) goto label_0x49ffdc;
    r932 = [self lastMusicGlassMode];
    if (r932 != ((r32 != 2) ? 1 : (1 + 1))) goto label_0x49ffdc;
    r933 = [self musicDiscGlass];
    r934 = [(id)r933 effect];
    if ((r934 == 0)) goto label_0x49ffe0;
    goto label_0x4a001c;

label_0x49ffe0: ;
    r935 = [self musicDiscGlass];
    r936 = hook_or_fn_0x492394(r935, (r32 != 2), 1);
    r937 = [self setLastMusicGlassMode:((r32 != 2) ? 1 : (1 + 1))];

label_0x4a001c: ;
    r938 = [self musicDiscGlass];
    r939 = hook_or_fn_0x4a17f4(r938, @"musicDisc");
    r940 = [self ensureMusicDiscSpinning];
    if (!self) goto label_0x4a00d4;

label_0x4a0064: ;
    if (0 hi 23) goto label_0x4a00d4;
    r941 = [self class];
    r942 = DY_SDK_CALL(NSStringFromClass, r941);
    r943 = [(id)r942 containsString:@"Story25Feed"];
    if ((r943 & 1)) goto label_0x4a0138;
    r944 = [(id)r942 containsString:@"AWEStoryPlay"];
    if ((r944 & 1)) goto label_0x4a0138;
    r945 = [(id)r942 containsString:@"AFDStory"];
    if ((r945 & 1)) goto label_0x4a0138;
    r946 = [(id)r942 containsString:@"AFDMoment"];
    if (r946) goto label_0x4a0138;
    r947 = [(id)r942 containsString:@"StoryFeed"];
    if ((r947 & 1)) goto label_0x4a013c;
    r948 = [self nextResponder];
    if (r948) goto label_0x4a0064;

label_0x4a00d4: ;
    r949 = [self avatarBtn];
    r950 = [(id)r949 isHidden];
    if (!r950) goto label_0x4a0108;
    r951 = [self avatarBtn];
    r952 = [(id)r951 setHidden:0];

label_0x4a0108: ;
    if (!r32) goto label_0x4a02c8;
    r953 = [self actionBar];
    r954 = [(id)r953 isHidden];
    if ((r954 & 1)) goto label_0x4a02c8;
    r955 = hook_or_fn_0x006e90(r3);
    goto label_0x4a02c8;

label_0x4a013c: ;
    r956 = [self setHidden:0];
    r957 = [self actionBar];
    r958 = [(id)r957 setHidden:1];
    r959 = [self authorContainer];
    r960 = [(id)r959 setHidden:0];
    r961 = [self avatarBtn];
    r962 = [(id)r961 setHidden:1];
    r963 = [self nicknameBtn];
    r964 = [(id)r963 setHidden:0];
    r965 = [self verifiedBadgeIV];
    r966 = [(id)r965 setHidden:1];
    r967 = [self handleLabel];
    r968 = [(id)r967 setHidden:1];
    r969 = [self dateInlineLabel];
    r970 = [(id)r969 setHidden:1];
    r971 = [self followGlass];
    r972 = [(id)r971 setHidden:1];
    r973 = [self dateFollowLabel];
    r974 = [(id)r973 setHidden:1];
    r975 = [self dateBottomLabel];
    r976 = [(id)r975 setHidden:1];
    r977 = [self musicDiscGlass];
    r978 = [(id)r977 setHidden:1];
    r979 = [self poiAnchorBtn];
    r980 = [(id)r979 setHidden:1];
    r981 = [(id)r142 length];
    r982 = [self captionLabel];
    r983 = [(id)r982 setHidden:(r981 == 0)];
    r984 = [self nicknameBtn];
    r985 = [(id)r984 frame];
    r986 = [self nicknameBtn];
    r987 = [(id)r986 setFrame:CGRectMake(0.0, d1, d2, d3)];
    if ((*stack_chk_guard) != v8) goto label_0x4a05d4;
    return;

label_0x4a03b0: ;

label_0x4a03bc: ;
    r988 = hook_or_fn_0x494254(r11, @"storyCount");
    r989 = [(id)r988 integerValue];
    if (r989 <= 0) goto label_0x4a03e8;
    goto label_0x49ca84;

label_0x4a03e8: ;
    r990 = hook_or_fn_0x494254(r11, @"hasUnreadStory");
    r991 = [(id)r990 boolValue];
    if (!(r991 & 1)) goto label_0x4a04f0;

label_0x4a0408: ;
    goto label_0x4a05b4;
    r992 = [(id)r436 transform];
    if (d0 <= -10) goto label_0x4a045c;
    r993 = hook_or_fn_0x0283d4(@"DYInsRelatedBarOffset");
    if (d0 hi 0.5) goto label_0x4a045c;
    r994 = [(id)r436 setTransform:&local_0xdd0];

label_0x4a045c: ;
    r995 = [(id)r436 bounds];
    r996 = [(id)r436 convertRect:r3 toView:v3];
    if (d3 < 16) goto label_0x49d290;
    r997 = DY_SDK_CALL(CGRectGetMinY, r996, r3);
    if ((d1 * 0.5) <= (d9 * 0.5)) goto label_0x49d290;
    r998 = DY_SDK_CALL(CGRectGetMinY, r997, r3);
    if ((d1 * 0.5) <= d9) goto label_0x49d290;
    r999 = DY_SDK_CALL(CGRectGetMinY, r998, r3);
    goto label_0x49d290;

label_0x4a04f0: ;
    r1000 = hook_or_fn_0x494254(r11, @"storyModel");
    r1001 = hook_or_fn_0x494254(r1000, @"storyCount");
    r1002 = [(id)r1001 integerValue];
    if (r1002 <= 0) goto label_0x4a0534;
    goto label_0x4a05ac;

label_0x4a0534: ;
    r1003 = [self boundAuthorID];
    r1004 = hook_or_fn_0x44b620(r11, r1003);
    if (!(r1004 & 1)) goto label_0x4a0560;
    goto label_0x4a05a8;

label_0x4a0560: ;
    r1005 = [self boundAuthorID];
    r1006 = [(id)r1005 length];
    if (!r1006) goto label_0x4a05a0;
    r1007 = [self boundAuthorID];
    r1008 = hook_or_fn_0x44b51c(r1007);
    goto label_0x4a05a4;

label_0x4a05a0: ;
    goto label_0x49ca84;

label_0x4a05bc: ;
    r1009 = DY_SDK_CALL(dispatch_once, 0x890fb0, __global_block_0x4a1b8c);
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

// [0x4a1298..0x4a1434]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
