// ============================================================================
//  TKKSHomeHook.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomeHook : NSObject
//  Layout    : Binary Class @ 0x880f48 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 6 helper/hook funcs
//  Class Refs: AWEAwemeDetailCellViewController, AWEElementStackView, AWEFeedVideoButtonContainerView, AWENormalModeTabBarController, AWEPlayInteractionViewController, TKKSRuntime, TKKSTabBarHook, UIView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0901a4..0x09083c] // GlobalBlock struct @ 0x73c408 | Refs: AWEAwemeDetailCellViewController, AWEElementStackView, AWEFeedVideoButtonContainerView, AWENormalModeTabBarController
DYVal __global_block_invoke_0x0901a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x0, local_0x100, local_0x130, local_0x150, local_0x178, local_0x198, local_0x1c0, local_0x1e0, local_0x208, local_0x230, local_0x258, local_0x28;
    DYVal local_0x280, local_0x2a8, local_0x2d8, local_0x2f8, local_0x320, local_0x58, local_0x88, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v8;
    if (!DYCallSDK(NSClassFromString, @"AWENormalModeTabBarController")) goto label_0x090294;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWENormalModeTabBarController"), @selector(viewDidLayoutSubviews), &local_0x2f8);
    *(&local_0x320 + 0x18) = r1;
    r2 = DYCallSDK(NSSelectorFromString, @"updateTabBarButtonStatusesWithSelectedButton:", arg1, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarController"), @selector(viewDidLayoutSubviews));
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWENormalModeTabBarController"), @selector(instancesRespondToSelector:), r2);
    if (!r3) goto label_0x090290;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWENormalModeTabBarController"), r2, &local_0x2a8);
    *(&local_0x2d8 + 0x18) = r4;
    r5 = __Block_object_dispose(&local_0x2d8, 8, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarController"), r2);
    r6 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarController"), r2);
    if (!DYCallSDK(NSClassFromString, @"AWEElementStackView")) goto label_0x090370;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEElementStackView"), @selector(layoutSubviews), &local_0x280);
    *(&local_0x320 + 0x18) = r7;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEElementStackView"), @selector(didAddSubview:), &local_0x258);
    *(&local_0x2d8 + 0x18) = r8;
    r9 = __Block_object_dispose(&local_0x2d8, 8, DYCallSDK(NSClassFromString, @"AWEElementStackView"), @selector(didAddSubview:));
    r10 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEElementStackView"), @selector(didAddSubview:));

label_0x090370: ;
    if (!DYCallSDK(NSClassFromString, @"AWEFeedVideoButtonContainerView")) goto label_0x0903d8;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEFeedVideoButtonContainerView"), @selector(layoutSubviews), &local_0x230);
    *(&local_0x320 + 0x18) = r11;
    r12 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEFeedVideoButtonContainerView"), @selector(layoutSubviews));
    if (!DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController")) goto label_0x090694;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPlayInteractionViewController"), @selector(viewDidLayoutSubviews), &local_0x208);
    *(&local_0x320 + 0x18) = r13;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPlayInteractionViewController"), @selector(viewWillAppear:), &local_0x1e0);
    *(&local_0x2d8 + 0x18) = r14;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPlayInteractionViewController"), @selector(viewDidAppear:), &local_0x198);
    g_data_0x85e018 = r15;
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPlayInteractionViewController"), @selector(viewWillDisappear:), &local_0x150);
    g_data_0x85e018 = r16;
    r17 = DYCallSDK(NSSelectorFromString, @"hideRightContainer:animated:", 8, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(viewWillDisappear:));
    r18 = DYMsg(DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(instancesRespondToSelector:), r17);
    if (!r18) goto label_0x090568;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPlayInteractionViewController"), r17, &local_0x100);
    *(&local_0x130 + 0x18) = r19;
    r20 = __Block_object_dispose(&local_0x130, 8, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), r17);
    r21 = DYMsg(@[@"commentVCDidDismiss", @"rebuildRightContainer"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (!r21) goto label_0x090628;

label_0x0905a0: ;

label_0x0905a4: ;
    if ((*DYVal(v8)) == (*&local_0x130)) goto label_0x0905b4;
    r22 = DYCallSDK(objc_enumerationMutation, @[@"commentVCDidDismiss", @"rebuildRightContainer"]);

label_0x0905b4: ;
    r23 = DYCallSDK(NSSelectorFromString, v8[0]);
    r24 = DYMsg(DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(instancesRespondToSelector:), r23);
    if (!(r24 & 1)) goto label_0x090610;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPlayInteractionViewController"), r23, &local_0x88);
    g_data_0x090d10 = r25;
    r26 = __Block_object_dispose(&local_0x130, 8, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), r23);
    if ((0 + 1) < r21) goto label_0x0905a4;
    r27 = DYMsg(@[@"commentVCDidDismiss", @"rebuildRightContainer"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (r27) goto label_0x0905a0;

label_0x090628: ;
    r28 = DYCallSDK(NSSelectorFromString, @"setModel:");
    r29 = DYMsg(DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(instancesRespondToSelector:), r28);
    if (!r29) goto label_0x09067c;
    r30 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPlayInteractionViewController"), r28, &local_0x58);
    *(&local_0x130 + 0x18) = r30;
    r31 = __Block_object_dispose(&local_0x130, 8, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), r28);

label_0x09067c: ;
    r32 = __Block_object_dispose(&local_0x178, 8);
    r33 = __Block_object_dispose(&local_0x1c0, 8);
    r34 = __Block_object_dispose(&local_0x2d8, 8);
    r35 = __Block_object_dispose(&local_0x320, 8);

label_0x090694: ;
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeDetailCellViewController")) goto label_0x0906fc;
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEAwemeDetailCellViewController"), @selector(viewDidLayoutSubviews), &local_0x28);
    *(&local_0x320 + 0x18) = r36;
    r37 = __Block_object_dispose(&local_0x320, 8, DYCallSDK(NSClassFromString, @"AWEAwemeDetailCellViewController"), @selector(viewDidLayoutSubviews));

label_0x0906fc: ;
    if ((g_data_0x88b970 & 1)) goto label_0x090788;
    g_data_0x88b970 = 1;
    r38 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r38, @selector(sendEvent:), &local_0x0);
    *(&local_0x320 + 0x18) = r39;
    r40 = __Block_object_dispose(&local_0x320, 8, r38, @selector(sendEvent:));
    r41 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[HomeRail] right interaction rail & tabbar sync hooks installed");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0907ac;
    return r41;

label_0x0907ac: ;
    goto label_0x090808;
    goto label_0x090808;
    goto label_0x0907dc;
    goto label_0x0907f8;
    goto label_0x09081c;
    goto label_0x09081c;
    goto label_0x090828;
    goto label_0x0907dc;
    goto label_0x0907f8;
    goto label_0x0907f8;

label_0x0907dc: ;
    goto label_0x090830;
    goto label_0x0907f8;
    goto label_0x0907f8;
    goto label_0x0907f8;
    goto label_0x09081c;
    goto label_0x09081c;

label_0x0907f8: ;
    goto label_0x090834;
    goto label_0x09081c;
    goto label_0x09081c;

label_0x090808: ;
    r42 = __Block_object_dispose(&local_0x130, 8);
    goto label_0x090820;
    goto label_0x090838;

label_0x09081c: ;

label_0x090820: ;
    r43 = __Block_object_dispose(&local_0x178, 8);

label_0x090828: ;
    r44 = __Block_object_dispose(&local_0x1c0, 8);
    r45 = __Block_object_dispose(&local_0x2d8, 8);
    r46 = __Block_object_dispose(&local_0x320, 8);
    r47 = __Unwind_Resume(v0, 8);

label_0x090290: ;
label_0x090294: ;
label_0x0903d8: ;
label_0x090568: ;
label_0x090610: ;
label_0x090788: ;
label_0x090830: ;
label_0x090834: ;
label_0x090838: ;
    return (DYVal)DYVal();
}

// [0x09083c..0x090878] // Refs: TKKSTabBarHook
DYVal hook_or_fn_0x09083c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x090860;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(refreshGlassDockForTabController:selectedButton:), arg1, 0);
    return arg1;

label_0x090860: ;
    return (DYVal)DYVal();
}

// [0x090878..0x0908d0] // Refs: TKKSTabBarHook, UIView
DYVal hook_or_fn_0x090878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal cond;
    if (!arg0[0x20][0x8][0x18]) goto label_0x09089c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x09089c: ;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1);
    r3 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(refreshGlassDockForTabController:selectedButton:), arg1, ((cond != 0) ? DYVal(arg2 ) : DYVal(0)));
    return arg1;
}

// [0x0908d0..0x090974] // Refs: AWEPlayInteractionViewController
DYVal hook_or_fn_0x0908d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0908f8;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x0908f8: ;
    r1 = hook_or_fn_0x08b53c();
    if (!r1) goto label_0x090968;
    r2 = DYMsg(arg1, @selector(nextResponder));
    if (!r2) goto label_0x090964;
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"));
    if ((r3 & 1)) goto label_0x090944;
    r4 = DYMsg(r2, @selector(nextResponder));
    if (!r4) goto label_0x090964;
    goto label_0x09091c;
    r5 = DYCallSDK(objc_getAssociatedObject, r4, g_data_0x88b290);
    r6 = DYMsg(r5, @selector(railStackDidLayout));

label_0x090968: ;
    return arg1;

label_0x09091c: ;
label_0x090944: ;
label_0x090964: ;
    return (DYVal)DYVal();
}

// [0x090974..0x090a24] // Refs: AWEPlayInteractionViewController
DYVal hook_or_fn_0x090974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0909a4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didAddSubview:), arg2, arg3);

label_0x0909a4: ;
    r1 = hook_or_fn_0x08b53c();
    if (!r1) goto label_0x090a14;
    r2 = DYMsg(arg1, @selector(nextResponder));
    if (!r2) goto label_0x090a10;
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"));
    if ((r3 & 1)) goto label_0x0909f0;
    r4 = DYMsg(r2, @selector(nextResponder));
    if (!r4) goto label_0x090a10;
    goto label_0x0909c8;
    r5 = DYCallSDK(objc_getAssociatedObject, r4, g_data_0x88b290);
    r6 = DYMsg(r5, @selector(railStackDidLayout));
    return arg1;

label_0x0909c8: ;
label_0x0909f0: ;
label_0x090a10: ;
label_0x090a14: ;
    return (DYVal)DYVal();
}

// [0x090a24..0x090ac8] // Refs: AWEPlayInteractionViewController
DYVal hook_or_fn_0x090a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x090a4c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x090a4c: ;
    r1 = hook_or_fn_0x08b53c();
    if (!r1) goto label_0x090abc;
    r2 = DYMsg(arg1, @selector(nextResponder));
    if (!r2) goto label_0x090ab8;
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"));
    if ((r3 & 1)) goto label_0x090a98;
    r4 = DYMsg(r2, @selector(nextResponder));
    if (!r4) goto label_0x090ab8;
    goto label_0x090a70;
    r5 = DYCallSDK(objc_getAssociatedObject, r4, g_data_0x88b290);
    r6 = DYMsg(r5, @selector(railStackDidLayout));

label_0x090abc: ;
    return arg1;

label_0x090a70: ;
label_0x090a98: ;
label_0x090ab8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSHomeHook

@implementation TKKSHomeHook

// [0x0900cc..0x09017c]
+ (BOOL)openCommentPreviewInWindow:(id)openCommentPreviewInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v3;
    double d8 = 0.0;
    r1 = DYMsg((*DYVal(0x88cff8)), @selector(viewIfLoaded));
    r2 = DYCallSDK(NSSelectorFromString, @"performCommentAction", openCommentPreviewInWindow);
    if (!openCommentPreviewInWindow) goto label_0x090160;
    r3 = hook_or_fn_0x083ee8(r1, openCommentPreviewInWindow, openCommentPreviewInWindow);
    if (!r3) goto label_0x090160;
    r4 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x88cff8)), r2, openCommentPreviewInWindow);
    if (!(r4 & 1)) goto label_0x090160;
    r5 = DYMsg(openCommentPreviewInWindow, @selector(bounds));
    r6 = DYMsg(r1, @selector(bounds));
    r7 = DYMsg(r1, @selector(convertRect:toView:), openCommentPreviewInWindow, v3);
    r8 = DYCallSDK(CGRectIntersection, r7, r2, openCommentPreviewInWindow);
    r9 = DYCallSDK(CGRectGetHeight, r8, r2, openCommentPreviewInWindow);
    r10 = DYMsg(openCommentPreviewInWindow, @selector(bounds));
    r11 = DYCallSDK(CGRectGetHeight, r10, r2, openCommentPreviewInWindow);
    if (d8 > (openCommentPreviewInWindow * 0.5)) goto label_0x090160;
    r12 = DYMsg((*DYVal(0x88cff8)), r2, openCommentPreviewInWindow);
    goto label_0x090164;

label_0x090160: ;
    return 0;

label_0x090164: ;
    return (BOOL)DYVal();
}

// [0x09017c..0x0901a4]
+ (void)installHooks {
    if (g_data_0x88b968 != -1) goto label_0x090190;
    return;

label_0x090190: ;
    DYCallSDK(dispatch_once, 0x88b968, __global_block_0x0901a4);
    return;
}

@end
