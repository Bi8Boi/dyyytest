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
    if (!DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarController")) goto label_0x090294;
    r1 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENormalModeTabBarController") selector:@selector(viewDidLayoutSubviews) withBlock:&local_0x2f8];
    *(&local_0x320 + 0x18) = r1;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"updateTabBarButtonStatusesWithSelectedButton:", arg1, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarController"), @selector(viewDidLayoutSubviews));
    r3 = [DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarController") instancesRespondToSelector:r2];
    if (!r3) goto label_0x090290;
    r4 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENormalModeTabBarController") selector:r2 withBlock:&local_0x2a8];
    *(&local_0x2d8 + 0x18) = r4;
    r5 = __Block_object_dispose(&local_0x2d8, 8, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarController"), r2);
    r6 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarController"), r2);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEElementStackView")) goto label_0x090370;
    r7 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEElementStackView") selector:@selector(layoutSubviews) withBlock:&local_0x280];
    *(&local_0x320 + 0x18) = r7;
    r8 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEElementStackView") selector:@selector(didAddSubview:) withBlock:&local_0x258];
    *(&local_0x2d8 + 0x18) = r8;
    r9 = __Block_object_dispose(&local_0x2d8, 8, DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"), @selector(didAddSubview:));
    r10 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEElementStackView"), @selector(didAddSubview:));

label_0x090370: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedVideoButtonContainerView")) goto label_0x0903d8;
    r11 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEFeedVideoButtonContainerView") selector:@selector(layoutSubviews) withBlock:&local_0x230];
    *(&local_0x320 + 0x18) = r11;
    r12 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEFeedVideoButtonContainerView"), @selector(layoutSubviews));
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController")) goto label_0x090694;
    r13 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPlayInteractionViewController") selector:@selector(viewDidLayoutSubviews) withBlock:&local_0x208];
    *(&local_0x320 + 0x18) = r13;
    r14 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPlayInteractionViewController") selector:@selector(viewWillAppear:) withBlock:&local_0x1e0];
    *(&local_0x2d8 + 0x18) = r14;
    r15 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPlayInteractionViewController") selector:@selector(viewDidAppear:) withBlock:&local_0x198];
    g_data_0x85e018 = r15;
    r16 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPlayInteractionViewController") selector:@selector(viewWillDisappear:) withBlock:&local_0x150];
    g_data_0x85e018 = r16;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"hideRightContainer:animated:", 8, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"), @selector(viewWillDisappear:));
    r18 = [DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController") instancesRespondToSelector:r17];
    if (!r18) goto label_0x090568;
    r19 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPlayInteractionViewController") selector:r17 withBlock:&local_0x100];
    *(&local_0x130 + 0x18) = r19;
    r20 = __Block_object_dispose(&local_0x130, 8, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"), r17);
    r21 = [@[@"commentVCDidDismiss", @"rebuildRightContainer"] countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf0) count:16];
    if (!r21) goto label_0x090628;

label_0x0905a0: ;

label_0x0905a4: ;
    if ((*v8) == (*&local_0x130)) goto label_0x0905b4;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"commentVCDidDismiss", @"rebuildRightContainer"]);

label_0x0905b4: ;
    r23 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r24 = [DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController") instancesRespondToSelector:r23];
    if (!(r24 & 1)) goto label_0x090610;
    r25 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPlayInteractionViewController") selector:r23 withBlock:&local_0x88];
    g_data_0x090d10 = r25;
    r26 = __Block_object_dispose(&local_0x130, 8, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"), r23);
    if ((0 + 1) < r21) goto label_0x0905a4;
    r27 = [@[@"commentVCDidDismiss", @"rebuildRightContainer"] countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xf0) count:16];
    if (r27) goto label_0x0905a0;

label_0x090628: ;
    r28 = DY_SDK_CALL(NSSelectorFromString, @"setModel:");
    r29 = [DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController") instancesRespondToSelector:r28];
    if (!r29) goto label_0x09067c;
    r30 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPlayInteractionViewController") selector:r28 withBlock:&local_0x58];
    *(&local_0x130 + 0x18) = r30;
    r31 = __Block_object_dispose(&local_0x130, 8, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"), r28);

label_0x09067c: ;
    r32 = __Block_object_dispose(&local_0x178, 8);
    r33 = __Block_object_dispose(&local_0x1c0, 8);
    r34 = __Block_object_dispose(&local_0x2d8, 8);
    r35 = __Block_object_dispose(&local_0x320, 8);

label_0x090694: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEAwemeDetailCellViewController")) goto label_0x0906fc;
    r36 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEAwemeDetailCellViewController") selector:@selector(viewDidLayoutSubviews) withBlock:&local_0x28];
    *(&local_0x320 + 0x18) = r36;
    r37 = __Block_object_dispose(&local_0x320, 8, DY_SDK_CALL(NSClassFromString, @"AWEAwemeDetailCellViewController"), @selector(viewDidLayoutSubviews));

label_0x0906fc: ;
    if ((g_data_0x88b970 & 1)) goto label_0x090788;
    g_data_0x88b970 = 1;
    r38 = [UIWindow class];
    r39 = [TKKSRuntime hookInstanceMethod:r38 selector:@selector(sendEvent:) withBlock:&local_0x0];
    *(&local_0x320 + 0x18) = r39;
    r40 = __Block_object_dispose(&local_0x320, 8, r38, @selector(sendEvent:));
    r41 = [TKKSRuntime log:@"[HomeRail] right interaction rail & tabbar sync hooks installed"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0907ac;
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
    r1 = [TKKSTabBarHook refreshGlassDockForTabController:arg1 selectedButton:0];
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
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1);
    r3 = [TKKSTabBarHook refreshGlassDockForTabController:arg1 selectedButton:((cond != 0) ? arg2 : 0)];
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
    r2 = [(id)arg1 nextResponder];
    if (!r2) goto label_0x090964;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"));
    if ((r3 & 1)) goto label_0x090944;
    r4 = [(id)r2 nextResponder];
    if (!r4) goto label_0x090964;
    goto label_0x09091c;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, g_data_0x88b290);
    r6 = [(id)r5 railStackDidLayout];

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
    r2 = [(id)arg1 nextResponder];
    if (!r2) goto label_0x090a10;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"));
    if ((r3 & 1)) goto label_0x0909f0;
    r4 = [(id)r2 nextResponder];
    if (!r4) goto label_0x090a10;
    goto label_0x0909c8;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, g_data_0x88b290);
    r6 = [(id)r5 railStackDidLayout];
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
    r2 = [(id)arg1 nextResponder];
    if (!r2) goto label_0x090ab8;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"));
    if ((r3 & 1)) goto label_0x090a98;
    r4 = [(id)r2 nextResponder];
    if (!r4) goto label_0x090ab8;
    goto label_0x090a70;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, g_data_0x88b290);
    r6 = [(id)r5 railStackDidLayout];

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
    r1 = [*0x88cff8 viewIfLoaded];
    r2 = DY_SDK_CALL(NSSelectorFromString, @"performCommentAction", openCommentPreviewInWindow);
    if (!openCommentPreviewInWindow) goto label_0x090160;
    r3 = hook_or_fn_0x083ee8(r1, openCommentPreviewInWindow, openCommentPreviewInWindow);
    if (!r3) goto label_0x090160;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, *0x88cff8, r2, openCommentPreviewInWindow);
    if (!(r4 & 1)) goto label_0x090160;
    r5 = openCommentPreviewInWindow.bounds;
    r6 = [(id)r1 bounds];
    r7 = [(id)r1 convertRect:openCommentPreviewInWindow toView:v3];
    r8 = DY_SDK_CALL(CGRectIntersection, r7, r2, openCommentPreviewInWindow);
    r9 = DY_SDK_CALL(CGRectGetHeight, r8, r2, openCommentPreviewInWindow);
    r10 = openCommentPreviewInWindow.bounds;
    r11 = DY_SDK_CALL(CGRectGetHeight, r10, r2, openCommentPreviewInWindow);
    if (d8 > (openCommentPreviewInWindow * 0.5)) goto label_0x090160;
    r12 = objc_msgSend(*0x88cff8, r2, openCommentPreviewInWindow);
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
    DY_SDK_CALL(dispatch_once, 0x88b968, __global_block_0x0901a4);
    return;
}

@end
