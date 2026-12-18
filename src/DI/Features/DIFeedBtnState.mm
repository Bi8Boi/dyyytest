// ============================================================================
//  DIFeedBtnState.mm
//  Subsystem : DI / Features
//  Hierarchy : DIFeedBtnState : NSObject
//  Layout    : Binary Class @ 0x8878e8 | Instance Size: 96 bytes
//  Members   : 14 ivars, 14 properties, 30 methods, 50 helper/hook funcs
//  Pref Keys : DYInsAutoPlayNext, DYInsCleanHideAuthorInfo, DYInsCleanHideBottomTabBar, DYInsCleanHideDanmaku, DYInsCleanHideProgress, DYInsCleanHideRightBar, DYInsCleanHideTopBar, DYInsDefaultLiveQuality (+15 more)
//  Class Refs: AWEPlayInteractionViewController, DAIInsDialogAction, DAITheme, DAIVideoExtractor, DIInsEnhancedMoreCustomizeVC, DIMoreIconPickerDelegate, DIPetdexPickerViewController, NSMutableArray (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3caf7c..0x3cafc4]
DYVal hook_or_fn_0x3caf7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x3cafb0;
    r1 = DYCallSDK(NSSelectorFromString, @"isPlaying", arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3cafb0;
    r3 = DYMsg(arg0, r1, arg2);
    goto label_0x3cafb4;

label_0x3cafb0: ;
    return 0;

label_0x3cafb4: ;
    return (DYVal)DYVal();
}

// [0x3cafc4..0x3cb040]
DYVal hook_or_fn_0x3cafc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x3cb034;
    if ((1.0f + -1) <= 0.02.0f) goto label_0x3cb034;
    r1 = hook_or_fn_0x3caf7c(*(arg0 + 0x20), arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3cb020;
    return *(arg0 + 0x20);
    r2 = hook_or_fn_0x3bfb24(*(arg0 + 0x20), 0, arg2, arg3);

label_0x3cb034: ;
    return *(arg0 + 0x20);

label_0x3cb020: ;
    return (DYVal)DYVal();
}

// [0x3cb040..0x3cb0b8]
DYVal hook_or_fn_0x3cb040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    double d0 = 0.0, d1 = 0.0;
    r1 = hook_or_fn_0x3bc304(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3cb0ac;
    if ((*DYVal(0x88f398))) goto label_0x3cb0ac;
    r2 = DYCallSDK(CACurrentMediaTime, (*DYVal(0x88f398)), arg1, arg2, arg3);
    if ((d0 - d1) > 1.2) goto label_0x3cb0ac;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x3cb0ac: ;
    return (DYVal)DYVal();
}

// [0x3cb0b8..0x3cb3fc] // Refs: DAIVideoExtractor, UITableView, UIViewController
DYVal hook_or_fn_0x3cb0b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal v0, v3, v30, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x3bc304(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x3cb180;
    r2 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r2) goto label_0x3cb330;
    r3 = hook_or_fn_0x3bd57c(r2, v30, arg2, arg3);
    if ((r3 & 1)) goto label_0x3cb330;
    r4 = hook_or_fn_0x3bd74c(r2, v30, arg2, arg3);
    if ((r4 & 1)) goto label_0x3cb330;
    r5 = hook_or_fn_0x3cb3fc(r2, 0, arg2, arg3);
    if ((r5 & 1)) goto label_0x3cb330;
    r6 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x3cb234;
    r8 = DYMsg(arg0[0x20], @selector(isViewLoaded));
    if (!r8) goto label_0x3cb174;
    r9 = DYMsg(arg0[0x20], @selector(view));
    r10 = DYMsg(r9, @selector(window));
    if (r10 != r2) goto label_0x3cb16c;
    r11 = DYMsg(arg0[0x20], @selector(view));
    r12 = DYMsg(r11, @selector(isHidden));
    if (!(r12 & 1)) goto label_0x3cb188;

label_0x3cb174: ;
    goto label_0x3cb32c;

label_0x3cb180: ;
    return v0;

label_0x3cb188: ;
    r13 = DYMsg(arg0[0x20], @selector(view));
    r14 = DYMsg(r13, @selector(alpha));
    if (d8 <= 0.05) goto label_0x3cb174;
    r15 = DYMsg(arg0[0x20], @selector(parentViewController));
    if (!r15) goto label_0x3cb22c;
    r16 = DYCallSDK(NSSelectorFromString, @"scrollToNextVideo:");
    r17 = DYCallSDK(objc_opt_respondsToSelector, r15, r16);
    if ((r17 & 1)) goto label_0x3cb2e0;
    r18 = DYCallSDK(NSSelectorFromString, @"scrollToNextVideo", r16);
    r19 = DYCallSDK(objc_opt_respondsToSelector, r15, r18);
    if ((r19 & 1)) goto label_0x3cb2e0;
    r20 = DYCallSDK(NSSelectorFromString, @"playNextVideoInner", r18);
    r21 = DYCallSDK(objc_opt_respondsToSelector, r15, r20);
    if ((r21 & 1)) goto label_0x3cb2e0;
    r22 = DYMsg(r15, @selector(parentViewController));
    if (r22) goto label_0x3cb1ec;

label_0x3cb234: ;
    r23 = DYMsg(r2, @selector(rootViewController));
    r24 = hook_or_fn_0x3cb67c(r23, r2);
    if (!r24) goto label_0x3cb32c;

label_0x3cb25c: ;
    r25 = DYMsg(r24, @selector(presentedViewController));
    if (!r25) goto label_0x3cb290;
    r26 = DYMsg(r24, @selector(presentedViewController));
    r27 = DYMsg(r26, @selector(isBeingDismissed));
    if (!r27) goto label_0x3cb32c;

label_0x3cb290: ;
    r28 = DYCallSDK(CACurrentMediaTime);
    g_data_0x88f660 = d0;
    r29 = DYCallSDK(NSSelectorFromString, @"scrollToNextVideo:");
    r30 = DYCallSDK(NSSelectorFromString, @"scrollToNextVideo");
    r31 = DYCallSDK(NSSelectorFromString, @"playNextVideoInner");
    r32 = DYCallSDK(objc_opt_respondsToSelector, r24, r29);
    if (!(r32 & 1)) goto label_0x3cb300;
    r33 = DYMsg(r24, r29, 1);
    goto label_0x3cb32c;
    goto label_0x3cb25c;
    if (r29 != 1) goto label_0x3cb3f8;
    r34 = DYCallSDK(objc_begin_catch, r31, r29, 1);
    r35 = DYCallSDK(objc_end_catch, r34, r29, 1);
    r36 = DYCallSDK(objc_opt_respondsToSelector, r24, r30, 1);
    if (!(r36 & 1)) goto label_0x3cb320;
    r37 = DYMsg(r24, r30, 1);
    goto label_0x3cb32c;
    if (r30 != 1) goto label_0x3cb3f8;
    r38 = DYCallSDK(objc_begin_catch, r37, r30, 1);
    r39 = DYCallSDK(objc_end_catch, r38, r30, 1);
    r40 = DYCallSDK(objc_opt_respondsToSelector, r24, r31, 1);
    if (!(r40 & 1)) goto label_0x3cb34c;
    r41 = DYMsg(r24, r31, 1);

label_0x3cb330: ;
    return r2;
    if (w1 != 1) goto label_0x3cb3f8;
    r42 = DYCallSDK(objc_begin_catch, r2);
    r43 = DYCallSDK(objc_end_catch, r42);

label_0x3cb34c: ;
    r44 = DYCallSDK(NSSelectorFromString, @"tableView");
    r45 = DYCallSDK(objc_opt_respondsToSelector, r24, r44);
    if (!(r45 & 1)) goto label_0x3cb390;
    r46 = DYMsg(r24, @selector(valueForKey:), @"tableView");
    goto label_0x3cb394;
    if (r44 != 1) goto label_0x3cb3f8;
    r47 = DYCallSDK(objc_begin_catch, r46, r44, @"tableView");
    r48 = DYCallSDK(objc_end_catch, r47, r44, @"tableView");

label_0x3cb390: ;

label_0x3cb394: ;
    r49 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, 0, r49);
    if (!(r50 & 1)) goto label_0x3cb178;
    r51 = DYMsg(0, @selector(bounds));
    r52 = DYCallSDK(CGRectGetHeight, r51, r49);
    if (d0 <= 100) goto label_0x3cb178;
    r53 = DYMsg(0, @selector(bounds));
    r54 = DYCallSDK(CGRectGetHeight, r53, r49);
    r55 = DYMsg(0, @selector(contentOffset));
    r56 = DYMsg(0, @selector(contentSize));
    if ((d8 + 100) <= (100 + -10)) goto label_0x3cb178;
    r57 = DYMsg(0, @selector(contentOffset));
    r58 = DYMsg(0, @selector(setContentOffset:animated:), 1, v3);
    goto label_0x3cb178;

label_0x3cb3f8: ;
    r59 = __Unwind_Resume();

label_0x3cb16c: ;
label_0x3cb178: ;
label_0x3cb1ec: ;
label_0x3cb22c: ;
label_0x3cb2e0: ;
label_0x3cb300: ;
label_0x3cb320: ;
label_0x3cb32c: ;
    return (DYVal)DYVal();
}

// [0x3cb3fc..0x3cb67c] // Refs: UIViewController
DYVal hook_or_fn_0x3cb3fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3cb654;
    if (arg1 > 7) goto label_0x3cb654;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3cb508;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3cb508;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, v30, arg3);
    r5 = DYMsg(r4, @selector(containsString:), @"CommentContainer");
    if ((r5 & 1)) goto label_0x3cb484;
    r6 = DYMsg(r4, @selector(containsString:), @"CommentPanelContainer");
    if ((r6 & 1)) goto label_0x3cb484;
    r7 = DYMsg(r4, @selector(containsString:), @"CommentListContainer");
    if (!r7) goto label_0x3cb514;
    r8 = DYMsg(arg0, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, arg1, @"CommentListContainer", arg3);
    if (d0 <= 160) goto label_0x3cb514;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, arg1, @"CommentListContainer", arg3);
    if (d0 <= 200) goto label_0x3cb514;
    r12 = DYMsg(arg0, @selector(window));
    if (!r12) goto label_0x3cb510;
    r13 = DYMsg(arg0, @selector(bounds));
    r14 = DYMsg(arg0, @selector(convertRect:toView:), r12, arg3);
    r15 = DYMsg(r12, @selector(bounds));
    r16 = DYCallSDK(CGRectIntersectsRect, r15, arg1, r12, arg3);
    if (!r16) goto label_0x3cb510;
    r17 = DYCallSDK(CGRectGetMinY, r16, arg1, r12, arg3);
    r18 = DYMsg(r12, @selector(bounds));
    r19 = DYCallSDK(CGRectGetHeight, r18, arg1, r12, arg3);
    if (d8 <= (d0 + -80)) goto label_0x3cb510;
    goto label_0x3cb650;

label_0x3cb508: ;
    goto label_0x3cb654;

label_0x3cb514: ;
    r20 = DYMsg(arg0, @selector(nextResponder));
    r21 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21);
    if (!(r22 & 1)) goto label_0x3cb5f4;
    r23 = DYMsg(r20, @selector(class));
    r24 = DYCallSDK(NSStringFromClass, r23, r21);
    r25 = DYMsg(r24, @selector(containsString:), @"CommentContainer");
    if ((r25 & 1)) goto label_0x3cb570;
    r26 = DYMsg(r24, @selector(containsString:), @"CommentPanelContainer");
    if ((r26 & 1)) goto label_0x3cb570;
    r27 = DYMsg(r24, @selector(containsString:), @"DIInsIGCommentSheet");
    if (!r27) goto label_0x3cb5f0;
    r28 = DYMsg(arg0, @selector(bounds));
    r29 = DYCallSDK(CGRectGetHeight, r28, r21, @"DIInsIGCommentSheet");
    if (d0 <= 160) goto label_0x3cb5f0;
    r30 = DYMsg(arg0, @selector(window));
    if (!r30) goto label_0x3cb5ec;
    r31 = DYMsg(arg0, @selector(bounds));
    r32 = DYMsg(arg0, @selector(convertRect:toView:), r30, v3);
    r33 = DYMsg(r30, @selector(bounds));
    r34 = DYCallSDK(CGRectIntersectsRect, r33, r21, r30);
    if (!r34) goto label_0x3cb5ec;
    r35 = DYCallSDK(CGRectGetMinY, r34, r21, r30);
    r36 = DYMsg(r30, @selector(bounds));
    r37 = DYCallSDK(CGRectGetHeight, r36, r21, r30);
    if (d8 <= (d0 + -80)) goto label_0x3cb5ec;
    goto label_0x3cb64c;
    r38 = DYMsg(arg0, @selector(subviews));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r39) goto label_0x3cb644;

label_0x3cb610: ;
    if ((*DYVal(v8)) == ((*DYVal(0xc054000000000000)))) goto label_0x3cb620;
    r40 = DYCallSDK(objc_enumerationMutation, r38);
    r41 = hook_or_fn_0x3cb3fc((*DYVal(v8))[0], (arg1 + 1));
    if ((r41 & 1)) goto label_0x3cb5e0;
    if ((0 + 1) < r39) goto label_0x3cb614;
    r42 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r42) goto label_0x3cb610;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3cb678;
    return 0;

label_0x3cb678: ;

label_0x3cb484: ;
label_0x3cb510: ;
label_0x3cb570: ;
label_0x3cb5e0: ;
label_0x3cb5ec: ;
label_0x3cb5f0: ;
label_0x3cb5f4: ;
label_0x3cb614: ;
label_0x3cb620: ;
label_0x3cb644: ;
label_0x3cb64c: ;
label_0x3cb650: ;
label_0x3cb654: ;
    return (DYVal)DYVal();
}

// [0x3cb67c..0x3cb8f4] // Refs: UINavigationController, UITabBarController
DYVal hook_or_fn_0x3cb67c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x3cb7fc;
    r1 = DYMsg(arg0, @selector(presentedViewController));
    if (!r1) goto label_0x3cb6fc;
    r2 = DYMsg(arg0, @selector(presentedViewController));
    r3 = DYMsg(r2, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x3cb6fc;
    r4 = DYMsg(arg0, @selector(presentedViewController));
    r5 = hook_or_fn_0x3cb67c(r4, arg1, v30, arg3);
    if (r5) goto label_0x3cb800;
    r6 = DYMsg(objc_getClass("UITabBarController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6, v30, arg3);
    if (!(r7 & 1)) goto label_0x3cb71c;
    r8 = DYMsg(arg0, @selector(selectedViewController));
    goto label_0x3cb738;
    r9 = DYMsg(objc_getClass("UINavigationController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg0, r9, v30, arg3);
    if (!(r10 & 1)) goto label_0x3cb750;
    r11 = DYMsg(arg0, @selector(topViewController));
    r12 = hook_or_fn_0x3cb67c(r11, arg1, v30, arg3);
    goto label_0x3cb800;
    r13 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r13) goto label_0x3cb7a4;
    r14 = DYMsg(arg0, @selector(view));
    r15 = DYMsg(r14, @selector(window));
    if (r15 != arg1) goto label_0x3cb79c;
    r16 = DYMsg(arg0, @selector(view));
    r17 = DYMsg(r16, @selector(isHidden));
    if (!(r17 & 1)) goto label_0x3cb82c;
    r18 = DYMsg(arg0, @selector(childViewControllers));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r19) goto label_0x3cb7f8;

label_0x3cb7c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3cb7d0;
    r20 = DYCallSDK(objc_enumerationMutation, r18);
    r21 = hook_or_fn_0x3cb67c((*DYVal(v8))[0], arg1);
    if (r21) goto label_0x3cb748;
    if ((0 + 1) < r19) goto label_0x3cb7c4;
    r22 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r22) goto label_0x3cb7c0;

label_0x3cb7fc: ;
    if (stack_chk_guard != v8) goto label_0x3cb8f0;
    return 0;

label_0x3cb82c: ;
    r23 = DYMsg(arg0, @selector(view));
    r24 = DYMsg(r23, @selector(alpha));
    if (d8 <= 0.05) goto label_0x3cb7a4;
    r25 = DYMsg(arg0, @selector(class));
    r26 = DYCallSDK(NSStringFromClass, r25);
    r27 = DYMsg(r26, @selector(containsString:), @"AWEFeedTableViewController");
    if ((r27 & 1)) goto label_0x3cb894;
    r28 = DYMsg(r26, @selector(containsString:), @"AWEAwemeDetailTableViewController");
    if (!r28) goto label_0x3cb7a0;

label_0x3cb894: ;
    r29 = DYMsg(arg0, @selector(view));
    r30 = DYMsg(arg0, @selector(view));
    r31 = DYMsg(r30, @selector(bounds));
    r32 = DYMsg(r29, @selector(convertRect:toView:), arg1, v3);
    r33 = DYCallSDK(CGRectGetWidth, r29, arg1);
    if (d0 <= 120) goto label_0x3cb7a0;
    r34 = DYCallSDK(CGRectGetHeight, r33, arg1);
    if (d0 <= 200) goto label_0x3cb7a0;
    goto label_0x3cb800;

label_0x3cb8f0: ;

label_0x3cb6fc: ;
label_0x3cb71c: ;
label_0x3cb738: ;
label_0x3cb748: ;
label_0x3cb750: ;
label_0x3cb79c: ;
label_0x3cb7a0: ;
label_0x3cb7a4: ;
label_0x3cb7c4: ;
label_0x3cb7d0: ;
label_0x3cb7f8: ;
label_0x3cb800: ;
    return (DYVal)DYVal();
}

// [0x3cb8f4..0x3cb918] // GlobalBlock struct @ 0x74a458 | Keys: DYInsEnhancedMoreResetPos
DYVal __global_block_invoke_0x3cb8f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsEnhancedMoreResetPos", @"重置按钮拖动位置", @"还原默认", __global_block_0x3cb918);
}

// [0x3cb918..0x3cb9a4] // GlobalBlock struct @ 0x74a478 | Keys: DYInsEnhancedMore_FloatPosX, DYInsEnhancedMore_FloatPosY | Refs: NSUserDefaults
DYVal __global_block_invoke_0x3cb918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(removeObjectForKey:), @"DYInsEnhancedMore_FloatPosX");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(removeObjectForKey:), @"DYInsEnhancedMore_FloatPosY");
    r5 = hook_or_fn_0x3c1f6c(r3, arg1, @"DYInsEnhancedMore_FloatPosY", arg3);
    r6 = DYMsg(g_data_0x88f3a8, @selector(removeFromSuperview));
    g_data_0x88f3a8 = 0;
    r7 = hook_or_fn_0x3bb500(g_data_0x88f3a8, arg1, @"DYInsEnhancedMore_FloatPosY", arg3);
    return hook_or_fn_0x3ba01c(@"已重置快捷按钮位置", 0, 2, arg3);
}

// [0x3cb9a4..0x3cb9c0] // GlobalBlock struct @ 0x74a438 | Keys: DYInsDefaultLiveQuality
DYVal __global_block_invoke_0x3cb9a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsDefaultLiveQuality", @"默认直播画质", @[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], arg3);
}

// [0x3cb9c0..0x3cb9d4] // GlobalBlock struct @ 0x74a418 | Keys: DYInsAutoPlayNext
DYVal __global_block_invoke_0x3cb9c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsAutoPlayNext", @"自动连播", 0, arg3);
}

// [0x3cb9d4..0x3cba04] // GlobalBlock struct @ 0x74a3d8 | Keys: DYInsEnhancedMoreBtnAlpha
DYVal __global_block_invoke_0x3cb9d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsEnhancedMoreBtnAlpha", @"悬浮工具图标透明度", 0, 10);
}

// [0x3cba04..0x3cba08] // GlobalBlock struct @ 0x74a3f8
DYVal __global_block_invoke_0x3cba04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3c6cd4(arg0, arg1, arg2, arg3);
}

// [0x3cba08..0x3cba38] // GlobalBlock struct @ 0x74a398 | Keys: DYInsEnhancedMoreBtnScale
DYVal __global_block_invoke_0x3cba08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsEnhancedMoreBtnScale", @"悬浮工具图标大小缩放", 0, 50);
}

// [0x3cba38..0x3cba3c] // GlobalBlock struct @ 0x74a3b8
DYVal __global_block_invoke_0x3cba38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3c6cd4(arg0, arg1, arg2, arg3);
}

// [0x3cba3c..0x3cba9c] // GlobalBlock struct @ 0x74a338 | Keys: DYInsEnhancedMoreCustomIcon
DYVal __global_block_invoke_0x3cba3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsEnhancedMoreCustomIcon", @"悬浮工具按钮图标", @"", __global_block_0x3cbb2c);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x3cba9c, @"", __global_block_0x3cbb2c);
    return r1;
}

// [0x3cba9c..0x3cbb2c] // GlobalBlock struct @ 0x74a378 | Refs: NSString
DYVal __global_block_invoke_0x3cba9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x3c7734(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3cbaf0;
    r3 = hook_or_fn_0x3bc848(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x3cbaf0;
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"桌宠：%@");
    goto label_0x3cbb1c;

label_0x3cbaf0: ;
    r5 = hook_or_fn_0x3bc7a4();
    return ((r5 == 0) ? DYVal(@"默认圆点" ) : DYVal(@"已自定义"));

label_0x3cbb1c: ;
    return (DYVal)DYVal();
}

// [0x3cbb2c..0x3cbcd0] // GlobalBlock struct @ 0x74a358 | Refs: DAIInsDialogAction, DAITheme, NSMutableArray
DYVal __global_block_invoke_0x3cbb2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x58, local_0x8;
    if (!arg2) goto label_0x3cbc98;
    *&local_0x58 = /* weak */ arg2;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"从 Petdex 挑选动态桌宠", 0, &local_0x30);
    r3 = DYMsg(r1, @selector(addObject:), r2);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"从相册选择图片 / GIF", 1, &local_0x8);
    r5 = DYMsg(r1, @selector(addObject:), r4);
    r6 = hook_or_fn_0x3bc7a4(r4, &local_0x58, r4, 1);
    if (!r6) goto label_0x3cbc44;
    r7 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复默认图标", 2, __global_block_0x3cbdf8);
    r8 = DYMsg(r1, @selector(addObject:), r7);

label_0x3cbc44: ;
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r10 = DYMsg(r1, @selector(addObject:), r9);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg2, @"sparkles", @"悬浮工具按钮图标", @"挑选 Petdex 动态桌宠、相册图片/GIF，或恢复默认白色三点圆环", r1);
    return arg1;
    goto label_0x3cbcc8;
    goto label_0x3cbcc0;
    goto label_0x3cbcc4;
    r12 = __Unwind_Resume(arg1, arg2, @"sparkles");

label_0x3cbc98: ;
label_0x3cbcc0: ;
label_0x3cbcc4: ;
label_0x3cbcc8: ;
    return (DYVal)DYVal();
}

// [0x3cbcd0..0x3cbd40] // Refs: DIPetdexPickerViewController
DYVal hook_or_fn_0x3cbcd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!*(arg0 + 0x20)) goto label_0x3cbd34;
    r1 = DYMsg(objc_getClass("DIPetdexPickerViewController"), @selector(new));
    r2 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    if (!r2) goto label_0x3cbd2c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    r4 = DYMsg(r3, @selector(pushViewController:animated:), r1, 1);
    goto label_0x3cbd30;
    r5 = DYMsg(r3, @selector(presentViewController:animated:completion:), r1, 1, 0);

label_0x3cbd34: ;
    return *(arg0 + 0x20);

label_0x3cbd2c: ;
label_0x3cbd30: ;
    return (DYVal)DYVal();
}

// [0x3cbd40..0x3cbdf8] // Refs: DIMoreIconPickerDelegate, PHPickerConfiguration, PHPickerFilter, PHPickerViewController
DYVal hook_or_fn_0x3cbd40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    if (!*(arg0 + 0x20)) goto label_0x3cbdec;
    r1 = DYMsg(DYMsg(objc_getClass("PHPickerConfiguration"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setSelectionLimit:), 1);
    r3 = DYMsg(objc_getClass("PHPickerFilter"), @selector(imagesFilter));
    r4 = DYMsg(r1, @selector(setFilter:), r3);
    r5 = DYMsg(r1, @selector(setPreferredAssetRepresentationMode:), 1);
    r6 = DYMsg(DYMsg(objc_getClass("PHPickerViewController"), @selector(alloc)), @selector(initWithConfiguration:), r1);
    if (g_data_0x88bc68) goto label_0x3cbdd8;
    r7 = DYMsg(objc_getClass("DIMoreIconPickerDelegate"), @selector(new));
    g_data_0x88bc68 = r7;

label_0x3cbdd8: ;
    r8 = DYMsg(r6, @selector(setDelegate:), v2);
    r9 = DYMsg(*(arg0 + 0x20), @selector(presentViewController:animated:completion:), r6, 1, 0);

label_0x3cbdec: ;
    return *(arg0 + 0x20);
}

// [0x3cbdf8..0x3cbe20] // GlobalBlock struct @ 0x74a658
DYVal __global_block_invoke_0x3cbdf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3c82b8(0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
    return hook_or_fn_0x3ba01c(@"已恢复默认图标", 0, 2, arg3);
}

// [0x3cbe20..0x3cbe70] // GlobalBlock struct @ 0x74a2f8 | Keys: DYInsLiveCleanBottomBar
DYVal __global_block_invoke_0x3cbe20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3cbe70(@"DYInsLiveCleanBottomBar", @"清屏隐藏底部输入与功能栏", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3cbee0, arg2, arg3);
    return r1;
}

// [0x3cbe70..0x3cbee0] // Refs: NSUserDefaults
DYVal hook_or_fn_0x3cbe70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (r2) goto label_0x3cbeb8;
    r3 = DYMsg(r1, @selector(setBool:forKey:), 1, arg0);
    r4 = DKMakeSwitchSettingItem(arg0, arg1, 0, arg0);
    return r4;

label_0x3cbeb8: ;
    return (DYVal)DYVal();
}

// [0x3cbee0..0x3cbee4] // GlobalBlock struct @ 0x74a318
DYVal __global_block_invoke_0x3cbee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bb49c(arg0, arg1, arg2, arg3);
}

// [0x3cbee4..0x3cbf34] // GlobalBlock struct @ 0x74a2b8 | Keys: DYInsLiveCleanGiftTray
DYVal __global_block_invoke_0x3cbee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3cbe70(@"DYInsLiveCleanGiftTray", @"清屏隐藏礼物列表", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3cbf34, arg2, arg3);
    return r1;
}

// [0x3cbf34..0x3cbf38] // GlobalBlock struct @ 0x74a2d8
DYVal __global_block_invoke_0x3cbf34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bb49c(arg0, arg1, arg2, arg3);
}

// [0x3cbf38..0x3cbf88] // GlobalBlock struct @ 0x74a278 | Keys: DYInsLiveCleanComments
DYVal __global_block_invoke_0x3cbf38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3cbe70(@"DYInsLiveCleanComments", @"清屏隐藏公屏评论与进场消息", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3cbf88, arg2, arg3);
    return r1;
}

// [0x3cbf88..0x3cbf8c] // GlobalBlock struct @ 0x74a298
DYVal __global_block_invoke_0x3cbf88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bb49c(arg0, arg1, arg2, arg3);
}

// [0x3cbf8c..0x3cbfdc] // GlobalBlock struct @ 0x74a238 | Keys: DYInsLiveCleanLotteryRow
DYVal __global_block_invoke_0x3cbf8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3cbe70(@"DYInsLiveCleanLotteryRow", @"清屏隐藏福袋与活动挂件行", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3cbfdc, arg2, arg3);
    return r1;
}

// [0x3cbfdc..0x3cbfe0] // GlobalBlock struct @ 0x74a258
DYVal __global_block_invoke_0x3cbfdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bb49c(arg0, arg1, arg2, arg3);
}

// [0x3cbfe0..0x3cc030] // GlobalBlock struct @ 0x74a1f8 | Keys: DYInsLiveCleanRankRow
DYVal __global_block_invoke_0x3cbfe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3cbe70(@"DYInsLiveCleanRankRow", @"清屏隐藏直播间排行榜行", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3cc030, arg2, arg3);
    return r1;
}

// [0x3cc030..0x3cc034] // GlobalBlock struct @ 0x74a218
DYVal __global_block_invoke_0x3cc030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bb49c(arg0, arg1, arg2, arg3);
}

// [0x3cc034..0x3cc084] // GlobalBlock struct @ 0x74a1b8 | Keys: DYInsLiveCleanTopProfile
DYVal __global_block_invoke_0x3cc034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3cbe70(@"DYInsLiveCleanTopProfile", @"清屏隐藏顶部头像与观众信息", arg2, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3cc084, arg2, arg3);
    return r1;
}

// [0x3cc084..0x3cc088] // GlobalBlock struct @ 0x74a1d8
DYVal __global_block_invoke_0x3cc084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3bb49c(arg0, arg1, arg2, arg3);
}

// [0x3cc088..0x3cc09c] // GlobalBlock struct @ 0x74a198 | Keys: DYInsCleanHideDanmaku
DYVal __global_block_invoke_0x3cc088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3cbe70(@"DYInsCleanHideDanmaku", @"清屏隐藏弹幕", arg2, arg3);
}

// [0x3cc09c..0x3cc0b0] // GlobalBlock struct @ 0x74a178 | Keys: DYInsCleanHideProgress
DYVal __global_block_invoke_0x3cc09c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3cbe70(@"DYInsCleanHideProgress", @"清屏隐藏进度条与时间", arg2, arg3);
}

// [0x3cc0b0..0x3cc0c4] // GlobalBlock struct @ 0x74a158 | Keys: DYInsCleanHideBottomTabBar
DYVal __global_block_invoke_0x3cc0b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3cbe70(@"DYInsCleanHideBottomTabBar", @"清屏隐藏低栏", arg2, arg3);
}

// [0x3cc0c4..0x3cc0d8] // GlobalBlock struct @ 0x74a138 | Keys: DYInsCleanHideTopBar
DYVal __global_block_invoke_0x3cc0c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3cbe70(@"DYInsCleanHideTopBar", @"清屏隐藏顶部频道", arg2, arg3);
}

// [0x3cc0d8..0x3cc0ec] // GlobalBlock struct @ 0x74a118 | Keys: DYInsCleanHideAuthorInfo
DYVal __global_block_invoke_0x3cc0d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3cbe70(@"DYInsCleanHideAuthorInfo", @"清屏隐藏作者与文案信息", arg2, arg3);
}

// [0x3cc0ec..0x3cc100] // GlobalBlock struct @ 0x74a0f8 | Keys: DYInsCleanHideRightBar
DYVal __global_block_invoke_0x3cc0ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3cbe70(@"DYInsCleanHideRightBar", @"清屏隐藏右侧按钮栏", arg2, arg3);
}

// [0x3cc100..0x3cc160] // GlobalBlock struct @ 0x74a098 | Keys: DYInsEnhancedMoreCustomize
DYVal __global_block_invoke_0x3cc100(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsEnhancedMoreCustomize", @"自定义功能项与排序", @"", __global_block_0x3cc1b0);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x3cc160, @"", __global_block_0x3cc1b0);
    return r1;
}

// [0x3cc160..0x3cc1b0] // GlobalBlock struct @ 0x74a0d8 | Refs: NSString
DYVal __global_block_invoke_0x3cc160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3c0e68(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已启 %lu 项");
    return r3;
}

// [0x3cc1b0..0x3cc224] // GlobalBlock struct @ 0x74a0b8 | Refs: DIInsEnhancedMoreCustomizeVC
DYVal __global_block_invoke_0x3cc1b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(DYMsg(objc_getClass("DIInsEnhancedMoreCustomizeVC"), @selector(alloc)), @selector(init));
    r2 = DYMsg(arg2, @selector(navigationController));
    if (!r2) goto label_0x3cc210;
    r3 = DYMsg(arg2, @selector(navigationController));
    r4 = DYMsg(r3, @selector(pushViewController:animated:), r1, 1);
    goto label_0x3cc214;
    r5 = DYMsg(r4, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;

label_0x3cc210: ;
label_0x3cc214: ;
    return (DYVal)DYVal();
}

// [0x3cc224..0x3cc240] // GlobalBlock struct @ 0x74a078 | Keys: DYInsEnhancedMoreStyle
DYVal __global_block_invoke_0x3cc224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsEnhancedMoreStyle", @"悬浮快捷工具材质样式", @[@"普通液态", @"清透液态", @"Ins 纯色"], arg3);
}

// [0x3cc240..0x3cc294] // GlobalBlock struct @ 0x74a038 | Keys: DYInsEnhancedMoreEnabled
DYVal __global_block_invoke_0x3cc240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsEnhancedMoreEnabled", @"悬浮增强快捷工具", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x3cc294, 0, arg3);
    return r1;
}

// [0x3cc294..0x3cc2a8] // GlobalBlock struct @ 0x74a058
DYVal __global_block_invoke_0x3cc294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3bb500(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x3cc2a8..0x3cc308]
DYVal hook_or_fn_0x3cc2a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x3cc2fc;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bc60, arg2, arg3);
    if (!r1) goto label_0x3cc2f4;
    r2 = DYMsg(arg0, @selector(removeArrangedSubview:), r1);
    r3 = DYMsg(r1, @selector(removeFromSuperview));
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc60, 0, 1);

label_0x3cc2f4: ;
    r5 = hook_or_fn_0x3caccc();

label_0x3cc2fc: ;
    return arg0;
}

// [0x3cc308..0x3cc3a4] // Refs: AWEPlayInteractionViewController, DAIVideoExtractor
DYVal hook_or_fn_0x3cc308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x3cc3a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3cc380;
    r2 = DYMsg(r1, @selector(rootViewController));
    r3 = hook_or_fn_0x3bdf54(r2, r1, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), arg3);
    if (!r3) goto label_0x3cc37c;
    r4 = hook_or_fn_0x3bb308(r3, r1, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), arg3);
    if (!r4) goto label_0x3cc37c;
    goto label_0x3cc394;
    r5 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(currentVisibleAwemeModel));
    return r5;

label_0x3cc37c: ;
label_0x3cc380: ;
label_0x3cc394: ;
    return (DYVal)DYVal();
}

// [0x3cc3a4..0x3cc508] // Refs: DAIVideoExtractor, TKKSChatBackingState, UIApplication, UIWindowScene
DYVal hook_or_fn_0x3cc3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (!r3) goto label_0x3cc4c8;

label_0x3cc408: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3cc418;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x3cc4b0;
    r7 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r8) goto label_0x3cc4a8;

label_0x3cc450: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x3cc460;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x3cc490;
    r11 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r11 & 1)) goto label_0x3cc490;
    r12 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));
    if (r12) goto label_0x3cc4e4;
    if ((0 + 1) < r8) goto label_0x3cc454;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r13) goto label_0x3cc450;
    if ((0 + 1) < r3) goto label_0x3cc40c;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xf0), 16);
    if (r14) goto label_0x3cc408;
    r15 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    goto label_0x3cc4f0;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x3cc504;
    return r15;

label_0x3cc504: ;

label_0x3cc40c: ;
label_0x3cc418: ;
label_0x3cc454: ;
label_0x3cc460: ;
label_0x3cc490: ;
label_0x3cc4a8: ;
label_0x3cc4b0: ;
label_0x3cc4c8: ;
label_0x3cc4e4: ;
label_0x3cc4f0: ;
    return (DYVal)DYVal();
}

// [0x3cc508..0x3cc5e0] // Refs: AWEPlayInteractionViewController, DAIVideoExtractor
DYVal hook_or_fn_0x3cc508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3cc5d0;
    r2 = hook_or_fn_0x3cc3a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3cc594;
    r3 = DYMsg(r2, @selector(rootViewController));
    r4 = hook_or_fn_0x3bdf54(r3, r2, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), arg3);
    if (arg1) goto label_0x3cc598;
    if (!r4) goto label_0x3cc598;
    r5 = hook_or_fn_0x3bb308(r4, r2, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), arg3);
    if (!r5) goto label_0x3cc5a4;
    goto label_0x3cc5b8;

label_0x3cc594: ;
    if (arg1) goto label_0x3cc5b8;
    r6 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(currentVisibleAwemeModel));
    r7 = hook_or_fn_0x3ba48c(arg0, 0, r6);
    return arg0;

label_0x3cc598: ;
label_0x3cc5a4: ;
label_0x3cc5b8: ;
label_0x3cc5d0: ;
    return (DYVal)DYVal();
}

// [0x3cc5e0..0x3cc5e8]
DYVal hook_or_fn_0x3cc5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3cc508(arg0, 0, arg2, arg3);
}

#pragma mark - @implementation DIFeedBtnState

@implementation DIFeedBtnState

// [0x3cc5e8..0x3cc620]
- (id)init {
    DYVal r1;
    DYVal v0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIFeedBtnState")), @selector(init));
    if (!r1) goto label_0x3cc618;
    *(r1 + 0x50) = -1;

label_0x3cc618: ;
    return v0;
}

// [0x3cc620..0x3cc634]
- (id)imageView {
    return self->_imageView;
}

// [0x3cc634..0x3cc638]
- (void)setImageView:(id)imageView {
    self->_imageView = imageView;
    return;
}

// [0x3cc638..0x3cc63c]
- (id)nativeImage {
    return self->_nativeImage;
}

// [0x3cc63c..0x3cc658]
- (void)setNativeImage:(id)nativeImage {
    self->_nativeImage = nativeImage;
    return;
}

// [0x3cc658..0x3cc65c]
- (id)replacement {
    return self->_replacement;
}

// [0x3cc65c..0x3cc678]
- (void)setReplacement:(id)replacement {
    self->_replacement = replacement;
    return;
}

// [0x3cc678..0x3cc67c]
- (id)nativeFont {
    return self->_nativeFont;
}

// [0x3cc67c..0x3cc698]
- (void)setNativeFont:(id)nativeFont {
    self->_nativeFont = nativeFont;
    return;
}

// [0x3cc698..0x3cc69c]
- (id)nativeTextColor {
    return self->_nativeTextColor;
}

// [0x3cc69c..0x3cc6b8]
- (void)setNativeTextColor:(id)nativeTextColor {
    self->_nativeTextColor = nativeTextColor;
    return;
}

// [0x3cc6b8..0x3cc6bc]
- (NSUInteger)depth {
    return self->_depth;
}

// [0x3cc6bc..0x3cc6c0]
- (void)setDepth:(NSUInteger)depth {
    self->_depth = depth;
    return;
}

// [0x3cc6c0..0x3cc6c4]
- (id)boundItemID {
    return self->_boundItemID;
}

// [0x3cc6c4..0x3cc6c8]
- (void)setBoundItemID:(id)boundItemID {
    self->_boundItemID = boundItemID;
    return;
}

// [0x3cc6c8..0x3cc6cc]
- (BOOL)initializedLikeState {
    return self->_initializedLikeState;
}

// [0x3cc6cc..0x3cc6d0]
- (void)setInitializedLikeState:(BOOL)initializedLikeState {
    self->_initializedLikeState = initializedLikeState;
    return;
}

// [0x3cc6d0..0x3cc6d4]
- (BOOL)lastLikeActive {
    return self->_lastLikeActive;
}

// [0x3cc6d4..0x3cc6d8]
- (void)setLastLikeActive:(BOOL)lastLikeActive {
    self->_lastLikeActive = lastLikeActive;
    return;
}

// [0x3cc6d8..0x3cc6dc]
- (BOOL)deferLikeFill {
    return self->_deferLikeFill;
}

// [0x3cc6dc..0x3cc6e0]
- (void)setDeferLikeFill:(BOOL)deferLikeFill {
    self->_deferLikeFill = deferLikeFill;
    return;
}

// [0x3cc6e0..0x3cc6e4]
- (double)lastDropAnimTS {
    return self->_lastDropAnimTS;
}

// [0x3cc6e4..0x3cc6e8]
- (void)setLastDropAnimTS:(double)lastDropAnimTS {
    self->_lastDropAnimTS = lastDropAnimTS;
    return;
}

// [0x3cc6e8..0x3cc6ec]
- (NSInteger)likeGradientPreset {
    return self->_likeGradientPreset;
}

// [0x3cc6ec..0x3cc6f0]
- (void)setLikeGradientPreset:(NSInteger)likeGradientPreset {
    self->_likeGradientPreset = likeGradientPreset;
    return;
}

// [0x3cc6f0..0x3cc6f4]
- (BOOL)inGradientTransition {
    return self->_inGradientTransition;
}

// [0x3cc6f4..0x3cc6f8]
- (void)setInGradientTransition:(BOOL)inGradientTransition {
    self->_inGradientTransition = inGradientTransition;
    return;
}

// [0x3cc6f8..0x3cc6fc]
- (NSUInteger)likeFadeGen {
    return self->_likeFadeGen;
}

// [0x3cc6fc..0x3cc700]
- (void)setLikeFadeGen:(NSUInteger)likeFadeGen {
    self->_likeFadeGen = likeFadeGen;
    return;
}


@end
