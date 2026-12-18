// ============================================================================
//  TKKSTabBarHook.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSTabBarHook : NSObject
//  Layout    : Binary Class @ 0x8822f8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 7 methods, 57 helper/hook funcs
//  Class Refs: AWEBaseRootNavigationController, AWEBaseTabBarController, AWEFakeTabBar, AWEFeedDoubleColumnTransitionManager, AWEFeedRootViewController, AWEHPTabBarPreviewButtonViewModel, AWEIMMessageBaseViewController, AWEIMMessageTabViewController (+22 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0e0cdc..0x0e0d70] // Refs: TKKSConfig, TKKSHomepageDockState
DYVal hook_or_fn_0x0e0cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x0e0d50;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b388, arg2, arg3);
    r2 = [TKKSConfig shared];
    if (r1) goto label_0x0e0d5c;
    r3 = [(id)r2 homeDockEnabled];
    if (!r3) goto label_0x0e0d58;
    r4 = [[TKKSHomepageDockState alloc] init];
    r5 = [(id)r4 setBar:arg0];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b388, r4, 1);
    goto label_0x0e0d5c;

label_0x0e0d50: ;
    goto label_0x0e0d60;

label_0x0e0d58: ;
    return 0;

label_0x0e0d5c: ;
label_0x0e0d60: ;
    return (DYVal)DYVal();
}

// [0x0e0d70..0x0e0efc] // Refs: NSMutableArray, UIApplication, UIWindowScene
DYVal hook_or_fn_0x0e0d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x0e0ee0;
    r1 = [NSMutableArray array];
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 connectedScenes];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r4) goto label_0x0e0e3c;

label_0x0e0de4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e0df4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x0e0df4: ;
    r6 = [UIWindowScene class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x0e0e28;
    r8 = [v8[0] windows];
    r9 = [(id)r1 addObjectsFromArray:r8];
    if ((0 + 1) < r4) goto label_0x0e0de8;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r10) goto label_0x0e0de4;
    r11 = [(id)r1 count];
    if (r11) goto label_0x0e0e78;
    r12 = UIApplication.sharedApplication;
    r13 = [(id)r12 keyWindow];
    if (!r13) goto label_0x0e0e74;
    r14 = [(id)r1 addObject:r13];
    r15 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r15) goto label_0x0e0ec8;

label_0x0e0e8c: ;
    if ((*v8) == (*v8)) goto label_0x0e0e9c;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r17 = hook_or_fn_0x0e4dc8((*v8)[0], arg0, 0);
    if (r17) goto label_0x0e0ed0;
    if ((0 + 1) < r15) goto label_0x0e0e90;
    r18 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r18) goto label_0x0e0e8c;

label_0x0e0ec8: ;
    goto label_0x0e0ed4;

label_0x0e0ed0: ;
    goto label_0x0e0ee4;

label_0x0e0ee0: ;
    if ((*stack_chk_guard) != v8) goto label_0x0e0ef8;
    return 0;

label_0x0e0ef8: ;

label_0x0e0de8: ;
label_0x0e0e28: ;
label_0x0e0e3c: ;
label_0x0e0e74: ;
label_0x0e0e78: ;
label_0x0e0e90: ;
label_0x0e0e9c: ;
label_0x0e0ed4: ;
label_0x0e0ee4: ;
    return (DYVal)DYVal();
}

// [0x0e0efc..0x0e0f2c]
DYVal hook_or_fn_0x0e0efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e0f1c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x0e4cb0(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e0f1c: ;
    return (DYVal)DYVal();
}

// [0x0e0f2c..0x0e0f8c] // Refs: TKKSRuntime, UIView
DYVal hook_or_fn_0x0e0f2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e0f48;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"container"]];
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg1, @[@"container"]);
    if (!(r3 & 1)) goto label_0x0e0f7c;
    r4 = hook_or_fn_0x0e4cb0(r1, r2, arg1, @[@"container"]);
    return arg1;

label_0x0e0f48: ;
label_0x0e0f7c: ;
    return (DYVal)DYVal();
}

// [0x0e0f8c..0x0e0fdc]
DYVal hook_or_fn_0x0e0f8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e0fc4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x0e0fc8;

label_0x0e0fc4: ;
    r2 = hook_or_fn_0x0e4cb0(arg1);
    return 0;

label_0x0e0fc8: ;
    return (DYVal)DYVal();
}

// [0x0e0fdc..0x0e100c]
DYVal hook_or_fn_0x0e0fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e0ffc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x0e4cb0(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e0ffc: ;
    return (DYVal)DYVal();
}

// [0x0e100c..0x0e1054]
DYVal hook_or_fn_0x0e100c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0e4a48(arg1, arg1, arg2, arg3);
    r2 = [(id)r1 coverDockForChat:arg1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1048;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e1048: ;
    return arg1;
}

// [0x0e1054..0x0e1114]
DYVal hook_or_fn_0x0e1054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 tabBarController];
    r2 = hook_or_fn_0x0e4bb4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x0e10a4;
    goto label_0x0e10ac;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, arg2, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e10dc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e10dc: ;
    r4 = [(id)r3 chatCover];
    if (r4 != arg1) goto label_0x0e1100;
    r5 = [(id)r3 resumeDockAfterChat];
    return arg1;

label_0x0e10a4: ;
label_0x0e10ac: ;
label_0x0e1100: ;
    return (DYVal)DYVal();
}

// [0x0e1114..0x0e115c]
DYVal hook_or_fn_0x0e1114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1134;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e1134: ;
    r1 = hook_or_fn_0x0e4a48(arg1);
    r2 = [(id)r1 resumeDockAfterChat];
    return arg1;
}

// [0x0e115c..0x0e11b4]
DYVal hook_or_fn_0x0e115c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0e48a4(arg1, arg1, arg2, arg3);
    r2 = [(id)r1 maskSidebarDockSnapshot:arg2 cutout:arg3];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e11a4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e11a4: ;
    return (DYVal)DYVal();
}

// [0x0e11b4..0x0e122c] // Refs: TKKSRuntime, UIImageView
DYVal hook_or_fn_0x0e11b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e11d4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"tabBarViewControllerSnapshot"]];
    r2 = [UIImageView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg1, @[@"tabBarViewControllerSnapshot"]);
    if (!(r3 & 1)) goto label_0x0e121c;
    r4 = hook_or_fn_0x0e48a4(arg1, r2, arg1, @[@"tabBarViewControllerSnapshot"]);
    r5 = [(id)r4 excludeDockFromSidebarHomeSnapshot:r1];
    return arg1;

label_0x0e11d4: ;
label_0x0e121c: ;
    return (DYVal)DYVal();
}

// [0x0e122c..0x0e1284]
DYVal hook_or_fn_0x0e122c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0e48a4(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x0e1264;
    r2 = [(id)r1 resumeDockAfterSidebar:arg1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1274;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e1264: ;
label_0x0e1274: ;
    return (DYVal)DYVal();
}

// [0x0e1284..0x0e12d8]
DYVal hook_or_fn_0x0e1284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0e48a4(arg1, arg1, arg2, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e12c0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = [(id)r1 resumeDockAfterSidebar:arg1];
    return arg1;

label_0x0e12c0: ;
    return (DYVal)DYVal();
}

// [0x0e12d8..0x0e133c]
DYVal hook_or_fn_0x0e12d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, arg2, arg3);
    if (!arg2) goto label_0x0e131c;
    r2 = [(id)r1 hideColumnDockSnapshot:arg2];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1328;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e131c: ;
label_0x0e1328: ;
    return (DYVal)DYVal();
}

// [0x0e133c..0x0e13a4] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e133c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1368;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didAddSubview:), arg2, arg3);
    if (g_data_0x88bded != 1) goto label_0x0e1394;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e1394;
    r3 = hook_or_fn_0x0e42cc(arg2, arg1, arg2, arg3);
    return arg1;

label_0x0e1368: ;
label_0x0e1394: ;
    return (DYVal)DYVal();
}

// [0x0e13a4..0x0e1460] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e13a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e13d4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), v30, arg3);
    if (g_data_0x88bded != 1) goto label_0x0e1448;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e1448;
    r3 = [(id)arg1 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x0e1444;

label_0x0e1414: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e1424;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x0e42cc((*v8)[0], arg1);
    if ((0 + 1) < r4) goto label_0x0e1418;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0e1414;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e145c;
    return arg1;

label_0x0e145c: ;

label_0x0e13d4: ;
label_0x0e1418: ;
label_0x0e1424: ;
label_0x0e1444: ;
label_0x0e1448: ;
    return (DYVal)DYVal();
}

// [0x0e1460..0x0e14c0] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e1460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1488;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    if (g_data_0x88bded != 1) goto label_0x0e14b4;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e14b4;
    r3 = [(id)arg1 setAlpha:0.0];
    r4 = [(id)arg1 setHidden:1];

label_0x0e14b4: ;
    return arg1;

label_0x0e1488: ;
    return (DYVal)DYVal();
}

// [0x0e14c0..0x0e1510] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e14c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e14f8;
    r3 = hook_or_fn_0x0e44e8(arg1, arg1, arg2, arg3);
    goto label_0x0e1504;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1504;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e1504: ;
    return arg1;

label_0x0e14f8: ;
    return (DYVal)DYVal();
}

// [0x0e1510..0x0e156c] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e1510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e1550;
    r3 = hook_or_fn_0x0e44e8(arg1, arg1, arg2, arg3);
    goto label_0x0e155c;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e155c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e1550: ;
label_0x0e155c: ;
    return (DYVal)DYVal();
}

// [0x0e156c..0x0e15b8]
DYVal hook_or_fn_0x0e156c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    g_data_0x88d158 = (g_data_0x88d158 + 1);
    g_data_0x88bdeb = 1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e15a8;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r1 = hook_or_fn_0x0e44e8(arg1, @selector(viewWillAppear:), arg2, arg3);
    return arg1;

label_0x0e15a8: ;
    return (DYVal)DYVal();
}

// [0x0e15b8..0x0e15ec]
DYVal hook_or_fn_0x0e15b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e15dc;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = hook_or_fn_0x0e44e8(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    return arg1;

label_0x0e15dc: ;
    return (DYVal)DYVal();
}

// [0x0e15ec..0x0e162c]
DYVal hook_or_fn_0x0e15ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    g_data_0x88bdeb = 1;
    r1 = hook_or_fn_0x0e44e8(arg1, arg1, arg2, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1618;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x0e44e8(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e1618: ;
    return (DYVal)DYVal();
}

// [0x0e162c..0x0e1664]
DYVal hook_or_fn_0x0e162c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    g_data_0x88bdeb = 1;
    r1 = hook_or_fn_0x0e44e8(arg1, arg1, arg2, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1654;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x0e44e8(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e1654: ;
    return (DYVal)DYVal();
}

// [0x0e1664..0x0e16a4]
DYVal hook_or_fn_0x0e1664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    g_data_0x88bdeb = 1;
    r1 = hook_or_fn_0x0e44e8(arg1, arg1, arg2, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1694;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillDisappear:), arg2, arg3);
    r2 = hook_or_fn_0x0e44e8(arg1, @selector(viewWillDisappear:), arg2, arg3);
    return arg1;

label_0x0e1694: ;
    return (DYVal)DYVal();
}

// [0x0e16a4..0x0e16e0]
DYVal hook_or_fn_0x0e16a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    g_data_0x88bdeb = 1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e16d0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x0e44e8(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e16d0: ;
    return (DYVal)DYVal();
}

// [0x0e16e0..0x0e1748]
DYVal hook_or_fn_0x0e16e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e170c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidDisappear:), arg2, arg3);
    r1 = hook_or_fn_0x0e44e8(arg1, @selector(viewDidDisappear:), arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x8, arg3);
    return arg1;

label_0x0e170c: ;
    return (DYVal)DYVal();
}

// [0x0e1748..0x0e17b4]
DYVal hook_or_fn_0x0e1748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    g_data_0x88d158 = (g_data_0x88d158 + 1);
    g_data_0x88bdeb = 1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e177c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e177c: ;
    r1 = [(id)arg1 viewControllers];
    r2 = [(id)r1 firstObject];
    r3 = hook_or_fn_0x0e44e8(r2);
    return arg1;
}

// [0x0e17b4..0x0e1840]
DYVal hook_or_fn_0x0e17b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    g_data_0x88bdeb = 1;
    r1 = [(id)arg1 viewControllers];
    r2 = [(id)r1 firstObject];
    r3 = hook_or_fn_0x0e44e8(r2, arg1, arg2, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1808;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e1808: ;
    r4 = [(id)arg1 viewControllers];
    r5 = [(id)r4 firstObject];
    r6 = hook_or_fn_0x0e44e8(r5);
    return arg1;
}

// [0x0e1840..0x0e189c]
DYVal hook_or_fn_0x0e1840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    g_data_0x88bdeb = 1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1864;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e1864: ;
    r1 = [(id)arg1 viewControllers];
    r2 = [(id)r1 firstObject];
    r3 = hook_or_fn_0x0e44e8(r2);
    return arg1;
}

// [0x0e189c..0x0e19e8] // Refs: TKKSConfig, UINavigationController
DYVal hook_or_fn_0x0e189c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e18c0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e19dc;
    r3 = [(id)arg1 selectedViewController];
    r4 = [UINavigationController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x0e1914;
    r6 = [(id)arg1 selectedViewController];
    goto label_0x0e1918;

label_0x0e1914: ;
    if (!arg2) goto label_0x0e19a4;
    if (!0) goto label_0x0e19a4;
    r7 = [0 viewControllers];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x0e19a0;
    r9 = [0 viewControllers];
    r10 = [(id)r9 count];
    if (r10 hi 2) goto label_0x0e19a4;
    r11 = [0 viewControllers];
    r12 = [(id)r11 firstObject];
    r13 = hook_or_fn_0x0e2d38(0, r12, 0);
    r14 = hook_or_fn_0x0e3d18(0, r12, 0);
    goto label_0x0e19d8;

label_0x0e19a4: ;
    if ((r11 & 1)) goto label_0x0e19d8;
    r15 = hook_or_fn_0x0e3f40();
    if (r15) goto label_0x0e19d8;
    if (!g_data_0x88bded) goto label_0x0e19d8;
    r16 = [0 transitionCoordinator];
    if (r16) goto label_0x0e19d8;
    r17 = hook_or_fn_0x0e2c6c(0);

label_0x0e19dc: ;
    return arg1;

label_0x0e18c0: ;
label_0x0e1918: ;
label_0x0e19a0: ;
label_0x0e19d8: ;
    return (DYVal)DYVal();
}

// [0x0e19e8..0x0e1b34] // Refs: TKKSConfig, UINavigationController
DYVal hook_or_fn_0x0e19e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1a0c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e1b28;
    r3 = [(id)arg1 selectedViewController];
    r4 = [UINavigationController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x0e1a60;
    r6 = [(id)arg1 selectedViewController];
    goto label_0x0e1a64;

label_0x0e1a60: ;
    if (!arg2) goto label_0x0e1af0;
    if (!0) goto label_0x0e1af0;
    r7 = [0 viewControllers];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x0e1aec;
    r9 = [0 viewControllers];
    r10 = [(id)r9 count];
    if (r10 hi 2) goto label_0x0e1af0;
    r11 = [0 viewControllers];
    r12 = [(id)r11 firstObject];
    r13 = hook_or_fn_0x0e2d38(0, r12, 0);
    r14 = hook_or_fn_0x0e3d18(0, r12, 0);
    goto label_0x0e1b24;

label_0x0e1af0: ;
    if ((r11 & 1)) goto label_0x0e1b24;
    r15 = hook_or_fn_0x0e3f40();
    if (r15) goto label_0x0e1b24;
    if (!g_data_0x88bded) goto label_0x0e1b24;
    r16 = [0 transitionCoordinator];
    if (r16) goto label_0x0e1b24;
    r17 = hook_or_fn_0x0e2c6c(0);

label_0x0e1b28: ;
    return arg1;

label_0x0e1a0c: ;
label_0x0e1a64: ;
label_0x0e1aec: ;
label_0x0e1b24: ;
    return (DYVal)DYVal();
}

// [0x0e1b34..0x0e1ba8] // Refs: UINavigationController
DYVal hook_or_fn_0x0e1b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1b5c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (g_data_0x88bded != 1) goto label_0x0e1b98;
    r1 = [UINavigationController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    r3 = hook_or_fn_0x0e3f40(((g_data_0x88bded != 1) ? arg2 : 0), r1, arg2, arg3);
    if ((r3 & 1)) goto label_0x0e1b94;
    r4 = [((g_data_0x88bded != 1) ? arg2 : 0) transitionCoordinator];
    if (r4) goto label_0x0e1b94;
    r5 = hook_or_fn_0x0e2c6c(((g_data_0x88bded != 1) ? arg2 : 0), r1, arg2, arg3);
    return arg1;

label_0x0e1b5c: ;
label_0x0e1b94: ;
label_0x0e1b98: ;
    return (DYVal)DYVal();
}

// [0x0e1ba8..0x0e1cdc] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e1ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg3) goto label_0x0e1c44;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!(r2 & 1)) goto label_0x0e1c40;
    r3 = [(id)arg1 viewControllers];
    r4 = [(id)r3 count];
    if (r4 != 1) goto label_0x0e1c44;
    r5 = [(id)arg1 viewControllers];
    r6 = [(id)r5 firstObject];
    if (!r6) goto label_0x0e1cd4;
    r7 = hook_or_fn_0x0e2d38(arg1, r6, 0, arg3);
    goto label_0x0e1c4c;

label_0x0e1c44: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1c58;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e1c58: ;
    if (!0) goto label_0x0e1cc0;
    if (!g_data_0x88d138) goto label_0x0e1cb4;
    r8 = [(id)g_data_0x88d138 superview];
    r9 = [0 view];
    if (r8 != r9) goto label_0x0e1cb4;
    r10 = [0 view];
    r11 = [(id)r10 bringSubviewToFront:g_data_0x88d138];

label_0x0e1cb4: ;
    r12 = hook_or_fn_0x0e3fec(arg1);
    r13 = hook_or_fn_0x0e3d18(arg1);
    return arg1;

label_0x0e1cd4: ;
    goto label_0x0e1c4c;

label_0x0e1c40: ;
label_0x0e1c4c: ;
label_0x0e1cc0: ;
    return (DYVal)DYVal();
}

// [0x0e1cdc..0x0e1dcc] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e1cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg2) goto label_0x0e1d64;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e1d70;
    r3 = [(id)arg1 viewControllers];
    r4 = [(id)r3 count];
    if (r4 != 2) goto label_0x0e1d64;
    r5 = [(id)arg1 viewControllers];
    r6 = [(id)r5 firstObject];
    goto label_0x0e1d74;

label_0x0e1d64: ;
    goto label_0x0e1d78;

label_0x0e1d70: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1d98;
    r7 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2);
    goto label_0x0e1d9c;

label_0x0e1d98: ;

label_0x0e1d9c: ;
    if (((0 == 0) ? 0 : 0) != 1) goto label_0x0e1db8;
    r8 = hook_or_fn_0x0e2d38(arg1, 0, 0);
    r9 = hook_or_fn_0x0e3d18(arg1, 0, 0);
    return 0;

label_0x0e1d74: ;
label_0x0e1d78: ;
label_0x0e1db8: ;
    return (DYVal)DYVal();
}

// [0x0e1dcc..0x0e1ebc] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e1dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg2) goto label_0x0e1e54;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e1e60;
    r3 = [(id)arg1 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x0e1e54;
    r5 = [(id)arg1 viewControllers];
    r6 = [(id)r5 firstObject];
    goto label_0x0e1e64;

label_0x0e1e54: ;
    goto label_0x0e1e68;

label_0x0e1e60: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1e88;
    r7 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2);
    goto label_0x0e1e8c;

label_0x0e1e88: ;

label_0x0e1e8c: ;
    if (((0 == 0) ? 0 : 0) != 1) goto label_0x0e1ea8;
    r8 = hook_or_fn_0x0e2d38(arg1, 0, 0);
    r9 = hook_or_fn_0x0e3d18(arg1, 0, 0);
    return 0;

label_0x0e1e64: ;
label_0x0e1e68: ;
label_0x0e1ea8: ;
    return (DYVal)DYVal();
}

// [0x0e1ebc..0x0e1f1c]
DYVal hook_or_fn_0x0e1ebc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1edc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (g_data_0x88bded != 1) goto label_0x0e1f10;
    r1 = [(id)arg1 transitionCoordinator];
    if (!r1) goto label_0x0e1f00;
    goto label_0x0e1f10;

label_0x0e1f00: ;
    r2 = hook_or_fn_0x0e3f40();
    if ((r2 & 1)) goto label_0x0e1f10;
    r3 = hook_or_fn_0x0e2c6c(arg1);

label_0x0e1f10: ;
    return arg1;

label_0x0e1edc: ;
    return (DYVal)DYVal();
}

// [0x0e1f1c..0x0e2010] // Refs: TKKSConfig, UIGestureRecognizer
DYVal hook_or_fn_0x0e1f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e1fc8;
    r3 = [(id)arg1 navigationController];
    r4 = [(id)r3 viewControllers];
    r5 = [(id)r4 count];
    if (r5 hi 1) goto label_0x0e1fcc;
    r6 = [UIGestureRecognizer class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r6, arg2, arg3);
    r8 = [(id)arg1 navigationController];
    r9 = hook_or_fn_0x0e2d38(r8, arg1, ((r5 != 1) ? arg2 : 0), arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e1fd8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (g_data_0x88bded != 1) goto label_0x0e1ffc;
    r10 = [(id)arg1 navigationController];
    r11 = hook_or_fn_0x0e3d18(r10, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e1fc8: ;
label_0x0e1fcc: ;
label_0x0e1fd8: ;
label_0x0e1ffc: ;
    return (DYVal)DYVal();
}

// [0x0e2010..0x0e20dc] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e2010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e2098;
    r3 = [(id)arg1 navigationController];
    r4 = [(id)r3 viewControllers];
    r5 = [(id)r4 count];
    if (r5 hi 1) goto label_0x0e209c;
    r6 = [(id)arg1 navigationController];
    r7 = hook_or_fn_0x0e2d38(r6, arg1, 0, v30);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e20a8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    if (g_data_0x88bded != 1) goto label_0x0e20cc;
    r8 = [(id)arg1 navigationController];
    r9 = hook_or_fn_0x0e3d18(r8, arg0[0x28], arg2, v30);
    return arg1;

label_0x0e2098: ;
label_0x0e209c: ;
label_0x0e20a8: ;
label_0x0e20cc: ;
    return (DYVal)DYVal();
}

// [0x0e20dc..0x0e2124]
DYVal hook_or_fn_0x0e20dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e20fc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e20fc: ;
    r1 = [(id)arg1 navigationController];
    r2 = hook_or_fn_0x0e2c6c(r1);
    return arg1;
}

// [0x0e2124..0x0e2228] // Refs: TKKSConfig, UIImageView
DYVal hook_or_fn_0x0e2124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    double d0 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e214c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    if (g_data_0x88bded != 1) goto label_0x0e2218;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e2214;
    r3 = [UIImageView class];
    r4 = [(id)arg2 isMemberOfClass:r3];
    if (!(r4 & 1)) goto label_0x0e2214;
    r5 = [(id)arg2 subviews];
    r6 = [(id)r5 count];
    if (r6) goto label_0x0e2218;
    r7 = [(id)arg1 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7, arg0[0x28], r3, v30);
    r9 = [(id)arg1 bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, arg0[0x28], r3, v30);
    r11 = [(id)arg2 frame];
    if (d9 < 100) goto label_0x0e2218;
    if (d3 hi 115) goto label_0x0e2218;
    r12 = DY_SDK_CALL(CGRectGetMaxY, r11, arg0[0x28], r3, v30);
    if (d0 < (d8 + -4)) goto label_0x0e2218;
    r13 = [(id)arg2 setAlpha:0.0];
    r14 = [(id)arg2 setHidden:1];
    goto label_0x0e2218;
    return arg1;

label_0x0e214c: ;
label_0x0e2214: ;
label_0x0e2218: ;
    return (DYVal)DYVal();
}

// [0x0e2228..0x0e225c]
DYVal hook_or_fn_0x0e2228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e224c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = hook_or_fn_0x0e2b18(arg1, @selector(layoutSubviews), arg2, arg3);
    return arg1;

label_0x0e224c: ;
    return (DYVal)DYVal();
}

// [0x0e225c..0x0e22c8]
DYVal hook_or_fn_0x0e225c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2280;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didMoveToWindow), arg2, arg3);

label_0x0e2280: ;
    r1 = [(id)arg1 window];
    if (!r1) goto label_0x0e22a0;
    r2 = hook_or_fn_0x0e2b98(arg1);
    goto label_0x0e22bc;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b388);
    r4 = [(id)r3 sync];

label_0x0e22bc: ;
    return arg1;

label_0x0e22a0: ;
    return (DYVal)DYVal();
}

// [0x0e22c8..0x0e2314]
DYVal hook_or_fn_0x0e22c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e22ec;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didMoveToSuperview), arg2, arg3);

label_0x0e22ec: ;
    r1 = [(id)arg1 superview];
    if (!r1) goto label_0x0e2308;
    r2 = hook_or_fn_0x0e2b18(arg1);

label_0x0e2308: ;
    return arg1;
}

// [0x0e2314..0x0e23a8] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e2314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x0e2354;
    if (!g_data_0x88bdeb) goto label_0x0e2354;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    r3 = [(id)arg1 isHidden];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2374;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setHidden:), arg2, arg3);
    r4 = [(id)arg1 isHidden];
    if (r3 == r4) goto label_0x0e239c;
    r5 = [(id)arg1 window];
    if (!r5) goto label_0x0e239c;
    r6 = hook_or_fn_0x0e2b98(arg1, @selector(setHidden:), arg2, arg3);

label_0x0e239c: ;
    return arg1;

label_0x0e2354: ;
label_0x0e2374: ;
    return (DYVal)DYVal();
}

// [0x0e23a8..0x0e2418] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e23a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg2) goto label_0x0e23f0;
    if (!g_data_0x88bdeb) goto label_0x0e23f0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2408;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e23f0: ;
label_0x0e2408: ;
    return (DYVal)DYVal();
}

// [0x0e2418..0x0e24f8] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e2418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (d8 == 0.99) goto label_0x0e2470;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    r3 = [(id)arg1 alpha];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e248c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setAlpha:), arg2, arg3);

label_0x0e248c: ;
    if (d9 <= 0.05) goto label_0x0e24ec;
    r4 = [(id)arg1 alpha];
    if (d0 < 0.05) goto label_0x0e24ec;
    r5 = [(id)arg1 window];
    if (!r5) goto label_0x0e24ec;
    r6 = [(id)arg1 isHidden];
    if ((r6 & 1)) goto label_0x0e24ec;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b388);
    r8 = [(id)r7 presentationAwaitingFrame];
    if (!r8) goto label_0x0e24e8;
    r9 = [(id)r7 sync];

label_0x0e24ec: ;
    return arg1;

label_0x0e2470: ;
label_0x0e24e8: ;
    return (DYVal)DYVal();
}

// [0x0e24f8..0x0e2588] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e24f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    double d8 = 0.0;
    if (d8 == 0.99) goto label_0x0e255c;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2574;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e255c: ;
label_0x0e2574: ;
    return (DYVal)DYVal();
}

// [0x0e2588..0x0e2690] // Refs: TKKSConfig, UIScreen
DYVal hook_or_fn_0x0e2588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d12 = 0.0;
    if (g_data_0x88bdeb != 1) goto label_0x0e2668;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 homeDockEnabled];
    if (!r2) goto label_0x0e2668;
    r3 = [(id)arg1 superview];
    if (!r3) goto label_0x0e260c;
    r4 = [(id)arg1 superview];
    goto label_0x0e2620;

label_0x0e260c: ;
    r5 = UIScreen.mainScreen;
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6);
    if (d12 < 200) goto label_0x0e2668;
    r8 = DY_SDK_CALL(CGRectGetHeight, r3);
    if ((d12 + -10) <= 20) goto label_0x0e2668;
    r9 = DY_SDK_CALL(CGRectGetHeight, r8);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2684;
    r10 = (arg0[0x20][0x8][0x18])(arg1, @selector(setFrame:));

label_0x0e2684: ;
    return arg1;

label_0x0e2620: ;
label_0x0e2668: ;
    return (DYVal)DYVal();
}

// [0x0e2690..0x0e2738] // Refs: TKKSConfig
DYVal hook_or_fn_0x0e2690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e26bc;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didAddSubview:), arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b388, arg2, arg3);
    r2 = [(id)r1 maskReplacedDockButtonIfNeeded:arg2];
    r3 = [TKKSConfig shared];
    if ((g_data_0x88bdec & 1)) goto label_0x0e2720;
    r4 = [(id)r3 floatingTabBarEnabled];
    if ((r4 & 1)) goto label_0x0e270c;
    r5 = [(id)r3 homeDockEnabled];
    if (!r5) goto label_0x0e2720;
    r6 = [(id)r1 applied];
    if (!r6) goto label_0x0e271c;
    r7 = hook_or_fn_0x0e2b98(arg1, g_data_0x88b388, arg2, arg3);
    goto label_0x0e2720;
    r8 = hook_or_fn_0x0e2b18(arg1, g_data_0x88b388, arg2, arg3);
    return arg1;

label_0x0e26bc: ;
label_0x0e270c: ;
label_0x0e271c: ;
label_0x0e2720: ;
    return (DYVal)DYVal();
}

// [0x0e2738..0x0e281c] // Refs: TKKSConfig, UIColor
DYVal hook_or_fn_0x0e2738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    r1 = [TKKSConfig shared];
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b388, arg2, v30);
    r3 = [(id)r2 applied];
    if (!r3) goto label_0x0e27bc;
    r4 = [(id)r1 homeDockEnabled];
    if (!r4) goto label_0x0e27bc;
    r5 = [UIColor clearColor];
    r6 = [(id)arg2 isEqual:r5];
    if ((r6 & 1)) goto label_0x0e27c8;
    r7 = [(id)r2 setNativeBarColor:arg2];
    goto label_0x0e27c8;

label_0x0e27bc: ;
    r8 = [(id)r1 floatingTabBarEnabled];
    if (!(r8 & 1)) goto label_0x0e27e0;

label_0x0e27c8: ;
    r9 = [UIColor clearColor];
    goto label_0x0e27e8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2800;
    r10 = (arg0[0x20][0x8][0x18])(arg1, @selector(setBackgroundColor:), arg2);
    return arg1;

label_0x0e27e0: ;
label_0x0e27e8: ;
label_0x0e2800: ;
    return (DYVal)DYVal();
}

// [0x0e281c..0x0e2890] // Refs: NSNumber
DYVal hook_or_fn_0x0e281c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2854;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e2854: ;
    r2 = [NSNumber numberWithInt:(d8 > 0.5)];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg1, g_data_0x88b378, r2, 1);
    r4 = hook_or_fn_0x0e2b18(arg1, g_data_0x88b378, r2, 1);
    return arg1;
}

// [0x0e2890..0x0e2900] // Refs: NSNumber
DYVal hook_or_fn_0x0e2890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e28c4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0e28c4: ;
    r2 = [NSNumber numberWithBool:arg2];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg1, g_data_0x88b378, r2, 1);
    r4 = hook_or_fn_0x0e2b18(arg1, g_data_0x88b378, r2, 1);
    return arg1;
}

// [0x0e2900..0x0e2938]
DYVal hook_or_fn_0x0e2900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2928;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x0e2b18(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e2928: ;
    return (DYVal)DYVal();
}

// [0x0e2938..0x0e297c]
DYVal hook_or_fn_0x0e2938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e296c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = hook_or_fn_0x0e2b18(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e296c: ;
    return (DYVal)DYVal();
}

// [0x0e297c..0x0e29ac]
DYVal hook_or_fn_0x0e297c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e299c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = hook_or_fn_0x0e2b18(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0e299c: ;
    return (DYVal)DYVal();
}

// [0x0e29ac..0x0e2a60] // Refs: NSArray
DYVal hook_or_fn_0x0e29ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e29d8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b388, arg2, v30);
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x0e2a3c;
    r4 = [(id)arg2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x0e2a38;

label_0x0e2a08: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e2a18;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg2);
    r6 = [(id)r1 maskReplacedDockButtonIfNeeded:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x0e2a0c;
    r7 = [(id)arg2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0e2a08;
    r8 = hook_or_fn_0x0e2b18(arg1, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e2a5c;
    return arg1;

label_0x0e2a5c: ;

label_0x0e29d8: ;
label_0x0e2a0c: ;
label_0x0e2a18: ;
label_0x0e2a38: ;
label_0x0e2a3c: ;
    return (DYVal)DYVal();
}

// [0x0e2a60..0x0e2b18] // Refs: NSArray
DYVal hook_or_fn_0x0e2a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0e2a90;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b388, arg2, arg3);
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x0e2af4;
    r4 = [(id)arg2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x0e2af0;

label_0x0e2ac0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e2ad0;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg2);
    r6 = [(id)r1 maskReplacedDockButtonIfNeeded:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x0e2ac4;
    r7 = [(id)arg2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x0e2ac0;
    r8 = hook_or_fn_0x0e2b18(arg1, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x0e2b14;
    return arg1;

label_0x0e2b14: ;

label_0x0e2a90: ;
label_0x0e2ac4: ;
label_0x0e2ad0: ;
label_0x0e2af0: ;
label_0x0e2af4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSTabBarHook

@implementation TKKSTabBarHook

// [0x0de170..0x0de2d8]
+ (void)refreshGlassDockForPageBackdrop:(id)refreshGlassDockForPageBackdrop light:(BOOL)light {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!refreshGlassDockForPageBackdrop) goto label_0x0de2cc;
    r1 = [refreshGlassDockForPageBackdrop wallpaperScope];
    if (r1 != 1) goto label_0x0de1ac;
    goto label_0x0de1c4;

label_0x0de1ac: ;
    r2 = [refreshGlassDockForPageBackdrop wallpaperScope];
    if (r2 != 2) goto label_0x0de2cc;
    *0x88d130 = /* weak */ refreshGlassDockForPageBackdrop;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, refreshGlassDockForPageBackdrop, g_data_0x88b370);
    if (*0x88d130 != refreshGlassDockForPageBackdrop) goto label_0x0de204;
    if (!r3) goto label_0x0de204;
    r4 = [(id)r3 boolValue];
    if (light == r4) goto label_0x0de2c4;

label_0x0de204: ;
    r5 = [NSNumber numberWithBool:light];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, refreshGlassDockForPageBackdrop, g_data_0x88b370, r5, 1);
    r7 = [*0x88d120 window];
    if (!r7) goto label_0x0de2c0;
    r8 = refreshGlassDockForPageBackdrop.window;
    r9 = [*0x88d120 window];
    if (r8 == r9) goto label_0x0de278;
    goto label_0x0de2bc;
    r10 = [TKKSConfig shared];
    r11 = [(id)r10 homeDockEnabled];
    if (!r11) goto label_0x0de2c0;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, r5, 1);
    r13 = [(id)r12 scheduleDock];

label_0x0de2cc: ;
    return;

label_0x0de1c4: ;
label_0x0de278: ;
label_0x0de2bc: ;
label_0x0de2c0: ;
label_0x0de2c4: ;
    return;
}

// [0x0de2d8..0x0de430]
+ (void)refreshDockForVideoProgressFrame:(CGRect)refreshDockForVideoProgressFrame owner:(id)owner {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388, refreshDockForVideoProgressFrame, owner);
    if (!r1) goto label_0x0de41c;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 homeDockEnabled];
    if (!r3) goto label_0x0de41c;
    r4 = DY_SDK_CALL(CGRectIsEmpty, r2, g_data_0x88b388, refreshDockForVideoProgressFrame, owner);
    if (!r4) goto label_0x0de374;
    r5 = [(id)r1 progressOwner];
    if (r5 != refreshDockForVideoProgressFrame) goto label_0x0de41c;
    r6 = [(id)r1 setProgressOwner:0];
    goto label_0x0de40c;

label_0x0de374: ;
    r7 = [*0x88d120 window];
    if (!r7) goto label_0x0de41c;
    r8 = refreshDockForVideoProgressFrame.viewIfLoaded;
    r9 = [(id)r8 window];
    r10 = [*0x88d120 window];
    if (r9 != r10) goto label_0x0de41c;
    r11 = [(id)r1 progressOwner];
    if (r11 == refreshDockForVideoProgressFrame) goto label_0x0de3f0;
    goto label_0x0de404;

label_0x0de3f0: ;
    r12 = [(id)r1 progressFrameInWindow];
    r13 = DY_SDK_CALL(CGRectEqualToRect, r12);
    if ((r13 & 1)) goto label_0x0de41c;
    r14 = [(id)r1 setProgressOwner:refreshDockForVideoProgressFrame];

label_0x0de40c: ;
    r15 = [(id)r1 setProgressFrameInWindow:v2];
    r16 = [(id)r1 scheduleDock];
    return;

label_0x0de404: ;
label_0x0de41c: ;
    return;
}

// [0x0de430..0x0de5dc]
+ (double)homeBottomClearance:(id)homeBottomClearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v3;
    double d0 = 0.0, d9 = 0.0;
    r1 = homeBottomClearance.viewIfLoaded;
    r2 = [(id)r1 window];
    if (!r2) goto label_0x0de4c4;
    r3 = homeBottomClearance.tabBarController;
    r4 = hook_or_fn_0x0e4bb4(r3, homeBottomClearance);
    if (r4) goto label_0x0de4d4;
    r5 = [*0x88d120 window];
    if (r5 == r2) goto label_0x0de4cc;
    goto label_0x0de4d4;

label_0x0de4c4: ;
    goto label_0x0de5c8;
    r6 = [(id)r2 safeAreaInsets];
    if (!*0x88d120) goto label_0x0de5c4;
    r7 = [*0x88d120 window];
    if (r7 != r2) goto label_0x0de5c4;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88b388);
    r9 = [(id)r8 applied];
    if (!r9) goto label_0x0de538;
    r10 = [(id)r8 navigation];
    goto label_0x0de53c;

label_0x0de538: ;
    r11 = [*0x88d120 bounds];
    r12 = [*0x88d120 convertRect:r2 toView:v3];
    r13 = DY_SDK_CALL(CGRectGetMinY, r12, r2);
    r14 = [0 window];
    if (r14 == r2) goto label_0x0de56c;
    goto label_0x0de594;
    r15 = [0 bounds];
    r16 = DY_SDK_CALL(CGRectIsEmpty, r15, r2);
    if ((r16 & 1)) goto label_0x0de594;
    r17 = [0 bounds];
    r18 = [0 convertRect:r2 toView:v3];
    r19 = DY_SDK_CALL(CGRectGetMinY, r18, r2);
    r20 = [(id)r2 bounds];
    r21 = DY_SDK_CALL(CGRectGetMaxY, r20, r2);
    return (d0 - d9);

label_0x0de4cc: ;
label_0x0de4d4: ;
label_0x0de53c: ;
label_0x0de56c: ;
label_0x0de594: ;
label_0x0de5c4: ;
label_0x0de5c8: ;
    return (double)DYVal();
}

// [0x0de5dc..0x0de694]
+ (double)nativeBarHeightForHome:(id)nativeBarHeightForHome {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = nativeBarHeightForHome.tabBarController;
    r2 = hook_or_fn_0x0e4bb4(r1, nativeBarHeightForHome);
    if (r2) goto label_0x0de678;
    r3 = [*0x88d120 window];
    r4 = nativeBarHeightForHome.viewIfLoaded;
    r5 = [(id)r4 window];
    if (r3 == r5) goto label_0x0de670;
    goto label_0x0de678;
    r6 = [*0x88d120 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, nativeBarHeightForHome);
    return nativeBarHeightForHome;

label_0x0de670: ;
label_0x0de678: ;
    return (double)DYVal();
}

// [0x0de694..0x0de8e0]
+ (void)refreshGlassDockForTabController:(id)refreshGlassDockForTabController selectedButton:(id)selectedButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x0e4bb4(refreshGlassDockForTabController, refreshGlassDockForTabController, selectedButton);
    if (r1) goto label_0x0de728;
    r2 = [*0x88d120 window];
    r3 = refreshGlassDockForTabController.viewIfLoaded;
    r4 = [(id)r3 window];
    if (r2 == r4) goto label_0x0de720;
    goto label_0x0de728;

label_0x0de728: ;
    r5 = hook_or_fn_0x0e0cdc(*0x88d120);
    if (!*0x88d120) goto label_0x0de8a0;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, *0x88d120, g_data_0x88a460);
    if (r6) goto label_0x0de780;
    r7 = [TKKSFullScreenBar new];
    r8 = [(id)r7 setBar:*0x88d120];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, *0x88d120, g_data_0x88a460, r7, 1);
    r10 = [(id)r7 setTabs:refreshGlassDockForTabController];
    r11 = [(id)r7 update:selectedButton];
    r12 = [TKKSConfig shared];
    r13 = [(id)r12 dockTabChoices];
    r14 = [(id)r13 count];
    if (r14) goto label_0x0de8a0;
    r15 = [TKKSRuntime safeObjectFrom:*0x88d120 selectors:@[@"tabBarButtons"]];
    r16 = [NSArray class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, *0x88d120, @[@"tabBarButtons"]);
    if (!(r17 & 1)) goto label_0x0de89c;
    r18 = [NSMutableArray array];
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r19) goto label_0x0de874;

label_0x0de824: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0de834;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r21 = [UIView class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r21);
    if (!(r22 & 1)) goto label_0x0de860;
    r23 = hook_or_fn_0x0d89c4((*v8)[0], r21);
    r24 = [(id)r18 addObject:r23];
    if ((0 + 1) < r19) goto label_0x0de828;
    r25 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r25) goto label_0x0de824;
    r26 = [TKKSConfig shared];
    r27 = [(id)r26 recordDockTabChoices:r18];
    r28 = [(id)r5 setTabController:refreshGlassDockForTabController];
    if (!selectedButton) goto label_0x0de8b4;
    r29 = [(id)r5 setSelectedNativeButton:selectedButton];

label_0x0de8b4: ;
    r30 = [(id)r5 scheduleDock];
    if ((*stack_chk_guard) != v8) goto label_0x0de8dc;
    return;

label_0x0de8dc: ;

label_0x0de720: ;
label_0x0de780: ;
label_0x0de828: ;
label_0x0de834: ;
label_0x0de860: ;
label_0x0de874: ;
label_0x0de89c: ;
label_0x0de8a0: ;
    return;
}

// [0x0de8e0..0x0e0718]
+ (void)installHooks {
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
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233;
    DYVal local_0x130, local_0x160, local_0x190, local_0x1d8, local_0x20, local_0x208, local_0x238, local_0x260, local_0x288, local_0x2b0, local_0x2e0, local_0x328;
    DYVal local_0x350, local_0x380, local_0x3c0, local_0x3e8, local_0x410, local_0x438, local_0x460, local_0x490, local_0x4b0, local_0x4e0, local_0x50, local_0x520;
    DYVal local_0x550, local_0x580, local_0x5b0, local_0x5e0, local_0x610, local_0x640, local_0x670, local_0x6a0, local_0x6d0, local_0x700, local_0x730, local_0x770;
    DYVal local_0x7a0, local_0x7c8, local_0x7f8, local_0x80, local_0x820, local_0x850, local_0x880, local_0x8a8, local_0x8d0, local_0x900, local_0x930, local_0x978;
    DYVal local_0x9a0, local_0x9c8, local_0x9f0, local_0xa70, local_0xaf0, local_0xb70, local_0xbf0, local_0xc0, local_0xc70, local_0xcf0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8;
    double d8 = 0.0;
    if (g_data_0x88bdea != 1) goto label_0x0de960;
    if (*0x88d120) goto label_0x0de92c;
    r1 = hook_or_fn_0x0e0d70(g_data_0x88d150, v30);
    if (!r1) goto label_0x0e0528;

label_0x0de92c: ;
    *0x88d120 = /* weak */ v0;
    r2 = [self applyFloatingGlassStyleToTabBar:v0];
    r3 = [(id)v0 setNeedsLayout];
    r4 = [(id)v0 layoutIfNeeded];
    if ((*stack_chk_guard) != v8) goto label_0x0e055c;
    return;

label_0x0de960: ;
    r5 = [TKKSRuntime firstExistingClassFromNames:@[@"AWENormalModeTabBar", @"AWETabBar"]];
    if (!r5) goto label_0x0e053c;
    g_data_0x88d150 = r5;
    *(v0 + 0xdea) = 1;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"showPreviewButtonViewWithChannelTitle:", @[@"AWENormalModeTabBar", @"AWETabBar"]);
    r7 = [DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralButton") instancesRespondToSelector:r6];
    if (!r7) goto label_0x0de9f8;
    r8 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENormalModeTabBarGeneralButton") selector:r6 withBlock:(v29 - 0xf0)];
    *(&local_0xcf0 + 0x18) = r8;
    r9 = __Block_object_dispose(&local_0xcf0, 8, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralButton"), r6);

label_0x0de9f8: ;
    r10 = DY_SDK_CALL(NSSelectorFromString, @"handleHideAnimationFinished");
    r11 = [DY_SDK_CALL(NSClassFromString, @"AWEHPTabBarPreviewButtonViewModel") instancesRespondToSelector:r10];
    if (!r11) goto label_0x0dea94;
    r12 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEHPTabBarPreviewButtonViewModel") selector:r10 withBlock:&local_0xcf0];
    *(&local_0xc70 + 0x18) = r12;
    r13 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWEHPTabBarPreviewButtonViewModel"), r10);

label_0x0dea94: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"showSpecialEntryWithModel:needAnimate:");
    r15 = [DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralButton") instancesRespondToSelector:r14];
    if (!r15) goto label_0x0deaf8;
    r16 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENormalModeTabBarGeneralButton") selector:r14 withBlock:&local_0xc70];
    *(&local_0x930 + 0x18) = r16;
    r17 = __Block_object_dispose(&local_0x930, 8, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralButton"), r14);

label_0x0deaf8: ;
    r18 = DY_SDK_CALL(NSSelectorFromString, @"hideSpecialEntryNeedAnimate:");
    r19 = [DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralButton") instancesRespondToSelector:r18];
    if (!r19) goto label_0x0deb60;
    r20 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWENormalModeTabBarGeneralButton") selector:r18 withBlock:&local_0x930];
    *(&local_0x730 + 0x18) = r20;
    r21 = __Block_object_dispose(&local_0x730, 8, DY_SDK_CALL(NSClassFromString, @"AWENormalModeTabBarGeneralButton"), r18);

label_0x0deb60: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController")) goto label_0x0dec94;
    r22 = [@[@"viewWillAppear:", @"viewDidAppear:"] countByEnumeratingWithState:&local_0xcf0 objects:(v29 - 0xf0) count:16];
    if (!r22) goto label_0x0dec3c;

label_0x0debbc: ;

label_0x0debc0: ;
    if ((*&hook_or_fn_0x0e0f2c) == (*&hook_or_fn_0x0e0f2c)) goto label_0x0debd0;
    r23 = DY_SDK_CALL(objc_enumerationMutation, @[@"viewWillAppear:", @"viewDidAppear:"]);

label_0x0debd0: ;
    r24 = DY_SDK_CALL(NSSelectorFromString, 1.60807e-314[0]);
    r25 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:r24 withBlock:&local_0xc70];
    *(&local_0x930 + 0x18) = r25;
    r26 = __Block_object_dispose(&local_0x930, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), r24);
    if ((0 + 1) < r22) goto label_0x0debc0;
    r27 = [@[@"viewWillAppear:", @"viewDidAppear:"] countByEnumeratingWithState:&local_0xcf0 objects:(v29 - 0xf0) count:16];
    if (r27) goto label_0x0debbc;

label_0x0dec3c: ;
    r28 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageBaseViewController") selector:@selector(viewDidDisappear:) withBlock:&local_0x930];
    *(&local_0x730 + 0x18) = r28;
    r29 = __Block_object_dispose(&local_0x730, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(viewDidDisappear:));

label_0x0dec94: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTabViewController")) goto label_0x0ded0c;
    r30 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMMessageTabViewController") selector:@selector(viewDidAppear:) withBlock:&local_0x730];
    *(&local_0x4e0 + 0x18) = r30;
    r31 = __Block_object_dispose(&local_0x4e0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageTabViewController"), @selector(viewDidAppear:));
    r32 = [TKKSRuntime log:@"[HomeDock] chat return presentation r58 installed"];
    if (!DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController")) goto label_0x0def20;
    r33 = DY_SDK_CALL(NSSelectorFromString, @"updateTabBarImageView:", 8, @"[HomeDock] chat return presentation r58 installed", @selector(viewDidAppear:));
    r34 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController") instancesRespondToSelector:r33];
    if (!r34) goto label_0x0ded80;
    r35 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r33 withBlock:&local_0xc70];
    *((v29 - 0xf0) + 0x18) = r35;
    r36 = __Block_object_dispose((v29 - 0xf0), 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r33);

label_0x0ded80: ;
    r37 = DY_SDK_CALL(NSSelectorFromString, @"updateTabBarVCSnapshot");
    r38 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController") instancesRespondToSelector:r37];
    if (!r38) goto label_0x0dede4;
    r39 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r37 withBlock:&local_0x930];
    *((v29 - 0xf0) + 0x18) = r39;
    r40 = __Block_object_dispose((v29 - 0xf0), 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r37);

label_0x0dede4: ;
    r41 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:@selector(viewWillDisappear:) withBlock:&local_0x730];
    *(&local_0x900 + 0x18) = r41;
    r42 = [@[@"viewDidDisappear:", @"viewDidAppear:"] countByEnumeratingWithState:&local_0xcf0 objects:(v29 - 0xf0) count:16];
    if (!r42) goto label_0x0def18;

label_0x0dee88: ;

label_0x0dee8c: ;
    if ((*&hook_or_fn_0x0e0f2c) == (*&hook_or_fn_0x0e0f2c)) goto label_0x0dee9c;
    r43 = DY_SDK_CALL(objc_enumerationMutation, @[@"viewDidDisappear:", @"viewDidAppear:"]);

label_0x0dee9c: ;
    r44 = DY_SDK_CALL(NSSelectorFromString, 1.60807e-314[0]);
    r45 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r44 withBlock:&local_0x4e0];
    *(&local_0x8d0 + 0x18) = r45;
    r46 = __Block_object_dispose(&local_0x8d0, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r44);
    if ((0 + 1) < r42) goto label_0x0dee8c;
    r47 = [@[@"viewDidDisappear:", @"viewDidAppear:"] countByEnumeratingWithState:&local_0xcf0 objects:(v29 - 0xf0) count:16];
    if (r47) goto label_0x0dee88;

label_0x0def18: ;
    r48 = __Block_object_dispose(&local_0x900, 8);

label_0x0def20: ;
    r49 = [@[@"setEnterFakeTabBarView:", @"setExitFakeTabBarView:"] countByEnumeratingWithState:&local_0xcf0 objects:(v29 - 0xf0) count:16];
    if (!r49) goto label_0x0df00c;

label_0x0def84: ;

label_0x0def88: ;
    if ((*&hook_or_fn_0x0e0f2c) == (*&hook_or_fn_0x0e0f2c)) goto label_0x0def98;
    r50 = DY_SDK_CALL(objc_enumerationMutation, @[@"setEnterFakeTabBarView:", @"setExitFakeTabBarView:"]);

label_0x0def98: ;
    r51 = DY_SDK_CALL(NSSelectorFromString, 1.60807e-314[0]);
    r52 = [DY_SDK_CALL(NSClassFromString, @"AWEFeedDoubleColumnTransitionManager") instancesRespondToSelector:r51];
    if (!r52) goto label_0x0deff4;
    r53 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEFeedDoubleColumnTransitionManager") selector:r51 withBlock:&local_0xc70];
    *(&local_0x930 + 0x18) = r53;
    r54 = __Block_object_dispose(&local_0x930, 8, DY_SDK_CALL(NSClassFromString, @"AWEFeedDoubleColumnTransitionManager"), r51);
    if ((0 + 1) < r49) goto label_0x0def88;
    r55 = [@[@"setEnterFakeTabBarView:", @"setExitFakeTabBarView:"] countByEnumeratingWithState:&local_0xcf0 objects:(v29 - 0xf0) count:16];
    if (r55) goto label_0x0def84;
    if (!DY_SDK_CALL(NSClassFromString, @"UINavigationTransitionView")) goto label_0x0df0cc;
    r56 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"UINavigationTransitionView") selector:@selector(didAddSubview:) withBlock:&local_0x9c8];
    g_data_0x85e018 = r56;
    r57 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"UINavigationTransitionView") selector:@selector(layoutSubviews) withBlock:&local_0x9a0];
    *(&local_0xcf0 + 0x18) = r57;
    r58 = __Block_object_dispose(&local_0xcf0, 8, DY_SDK_CALL(NSClassFromString, @"UINavigationTransitionView"), @selector(layoutSubviews));
    r59 = __Block_object_dispose((v29 - 0xf0), 8, DY_SDK_CALL(NSClassFromString, @"UINavigationTransitionView"), @selector(layoutSubviews));

label_0x0df0cc: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFakeTabBar")) goto label_0x0df140;
    r60 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEFakeTabBar") selector:@selector(layoutSubviews) withBlock:&local_0x978];
    g_data_0x866018 = r60;
    r61 = __Block_object_dispose((v29 - 0xf0), 8, DY_SDK_CALL(NSClassFromString, @"AWEFakeTabBar"), @selector(layoutSubviews));
    if (!DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController")) goto label_0x0df514;
    r62 = [@[@"p_hidesTabBarIfNeeded", @"p_loadTabBarVCSnapshotIfNeeded", @"p_tryInitTabBarVCSnapshotIfNeeded", @"p_updateTabBarVCSnapshotIfNeeded", @"p_layoutTabBarVCSnapshotIfNeeded", @"updateTabBarVCSnapshot"] countByEnumeratingWithState:&local_0x930 objects:(v29 - 0xf0) count:16];
    if (!r62) goto label_0x0df22c;

label_0x0df1a4: ;

label_0x0df1a8: ;
    if ((*d8) == (*d8)) goto label_0x0df1b8;
    r63 = DY_SDK_CALL(objc_enumerationMutation, @[@"p_hidesTabBarIfNeeded", @"p_loadTabBarVCSnapshotIfNeeded", @"p_tryInitTabBarVCSnapshotIfNeeded", @"p_updateTabBarVCSnapshotIfNeeded", @"p_layoutTabBarVCSnapshotIfNeeded", @"updateTabBarVCSnapshot"]);

label_0x0df1b8: ;
    r64 = DY_SDK_CALL(NSSelectorFromString, &local_0x930[0]);
    r65 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController") instancesRespondToSelector:r64];
    if (!r65) goto label_0x0df214;
    r66 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r64 withBlock:&local_0x900];
    *(&local_0xcf0 + 0x18) = r66;
    r67 = __Block_object_dispose(&local_0xcf0, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r64);
    if ((0 + 1) < r62) goto label_0x0df1a8;
    r68 = [@[@"p_hidesTabBarIfNeeded", @"p_loadTabBarVCSnapshotIfNeeded", @"p_tryInitTabBarVCSnapshotIfNeeded", @"p_updateTabBarVCSnapshotIfNeeded", @"p_layoutTabBarVCSnapshotIfNeeded", @"updateTabBarVCSnapshot"] countByEnumeratingWithState:&local_0x930 objects:(v29 - 0xf0) count:16];
    if (r68) goto label_0x0df1a4;
    r69 = DY_SDK_CALL(NSSelectorFromString, @"updateTabBarImageView:", 8, &local_0x930, (v29 - 0xf0));
    r70 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController") instancesRespondToSelector:r69];
    if (!r70) goto label_0x0df294;
    r71 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r69 withBlock:&local_0x8d0];
    *(&local_0xcf0 + 0x18) = r71;
    r72 = __Block_object_dispose(&local_0xcf0, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r69);
    r73 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:@selector(viewWillAppear:) withBlock:&local_0x8a8];
    *(&local_0xcf0 + 0x18) = r73;
    r74 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:@selector(viewDidLayoutSubviews) withBlock:&local_0x880];
    *(&local_0xc70 + 0x18) = r74;
    r75 = DY_SDK_CALL(NSSelectorFromString, @"dismissAnimation:", 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), @selector(viewDidLayoutSubviews));
    r76 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController") instancesRespondToSelector:r75];
    if (!r76) goto label_0x0df3b0;
    r77 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r75 withBlock:&local_0x850];
    *(&local_0x730 + 0x18) = r77;
    r78 = __Block_object_dispose(&local_0x730, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r75);

label_0x0df3b0: ;
    r79 = DY_SDK_CALL(NSSelectorFromString, @"dismissWithAnimation:");
    r80 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController") instancesRespondToSelector:r79];
    if (!r80) goto label_0x0df414;
    r81 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r79 withBlock:&local_0x820];
    *(&local_0x730 + 0x18) = r81;
    r82 = __Block_object_dispose(&local_0x730, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r79);
    r83 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:@selector(viewWillDisappear:) withBlock:&local_0x7f8];
    *(&local_0x730 + 0x18) = r83;
    r84 = DY_SDK_CALL(NSSelectorFromString, @"updateViewsWithOriginX:", 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), @selector(viewWillDisappear:));
    r85 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController") instancesRespondToSelector:r84];
    if (!r85) goto label_0x0df4b8;
    r86 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:r84 withBlock:&local_0x7c8];
    *(&local_0x4e0 + 0x18) = r86;
    r87 = __Block_object_dispose(&local_0x4e0, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), r84);
    r88 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarViewController") selector:@selector(viewDidDisappear:) withBlock:&local_0x7a0];
    *(&local_0x4e0 + 0x18) = r88;
    r89 = __Block_object_dispose(&local_0x4e0, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), @selector(viewDidDisappear:));
    r90 = __Block_object_dispose(&local_0x730, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), @selector(viewDidDisappear:));
    r91 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), @selector(viewDidDisappear:));
    r92 = __Block_object_dispose(&local_0xcf0, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarViewController"), @selector(viewDidDisappear:));

label_0x0df514: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarNavigationController")) goto label_0x0df700;
    r93 = DY_SDK_CALL(NSSelectorFromString, @"willStartPresentAnimation:");
    r94 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarNavigationController") instancesRespondToSelector:r93];
    if (!r94) goto label_0x0df59c;
    r95 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarNavigationController") selector:r93 withBlock:&local_0x770];
    *(&local_0xcf0 + 0x18) = r95;
    r96 = __Block_object_dispose(&local_0xcf0, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarNavigationController"), r93);

label_0x0df59c: ;
    r97 = [@[@"startPresentAnimation", @"sideBarNonInteractedDismissShowAnimation"] countByEnumeratingWithState:&local_0x730 objects:&local_0xcf0 count:16];
    if (!r97) goto label_0x0df68c;

label_0x0df5f8: ;

label_0x0df5fc: ;
    if ((*d8) == (*d8)) goto label_0x0df60c;
    r98 = DY_SDK_CALL(objc_enumerationMutation, @[@"startPresentAnimation", @"sideBarNonInteractedDismissShowAnimation"]);

label_0x0df60c: ;
    r99 = DY_SDK_CALL(NSSelectorFromString, &local_0x730[0]);
    r100 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarNavigationController") instancesRespondToSelector:r99];
    if (!r100) goto label_0x0df670;
    r101 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarNavigationController") selector:r99 withBlock:&local_0x700];
    *(&local_0xc70 + 0x18) = r101;
    r102 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarNavigationController"), r99);
    if ((0 + 1) < r97) goto label_0x0df5fc;
    r103 = [@[@"startPresentAnimation", @"sideBarNonInteractedDismissShowAnimation"] countByEnumeratingWithState:&local_0x730 objects:&local_0xcf0 count:16];
    if (r103) goto label_0x0df5f8;

label_0x0df68c: ;
    r104 = DY_SDK_CALL(NSSelectorFromString, @"sideBarNonInteractedDismissEndAnimationWithResult:");
    r105 = [DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarNavigationController") instancesRespondToSelector:r104];
    if (!r105) goto label_0x0df700;
    r106 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWELeftSideBarNavigationController") selector:r104 withBlock:&local_0x6d0];
    *(&local_0xc70 + 0x18) = r106;
    r107 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWELeftSideBarNavigationController"), r104);

label_0x0df700: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEBaseTabBarController")) goto label_0x0df868;
    r108 = DY_SDK_CALL(NSSelectorFromString, @"setNavigationTransitionFlag:");
    r109 = [DY_SDK_CALL(NSClassFromString, @"AWEBaseTabBarController") instancesRespondToSelector:r108];
    if (!r109) goto label_0x0df788;
    r110 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEBaseTabBarController") selector:r108 withBlock:&local_0x6a0];
    *(&local_0xc70 + 0x18) = r110;
    r111 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWEBaseTabBarController"), r108);

label_0x0df788: ;
    r112 = DY_SDK_CALL(NSSelectorFromString, @"setNavigationPopTransitionFlag:");
    r113 = [DY_SDK_CALL(NSClassFromString, @"AWEBaseTabBarController") instancesRespondToSelector:r112];
    if (!r113) goto label_0x0df7f4;
    r114 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEBaseTabBarController") selector:r112 withBlock:&local_0x670];
    *(&local_0xc70 + 0x18) = r114;
    r115 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWEBaseTabBarController"), r112);

label_0x0df7f4: ;
    r116 = DY_SDK_CALL(NSSelectorFromString, @"navigationControllerDidChangeViewControllerStack:isPop:");
    r117 = [DY_SDK_CALL(NSClassFromString, @"AWEBaseTabBarController") instancesRespondToSelector:r116];
    if (!r117) goto label_0x0df868;
    r118 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEBaseTabBarController") selector:r116 withBlock:&local_0x640];
    *(&local_0xc70 + 0x18) = r118;
    r119 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWEBaseTabBarController"), r116);

label_0x0df868: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEBaseRootNavigationController")) goto label_0x0dfa10;
    r120 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEBaseRootNavigationController") selector:@selector(pushViewController:animated:) withBlock:&local_0x610];
    *(&local_0xc70 + 0x18) = r120;
    r121 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEBaseRootNavigationController") selector:@selector(popViewControllerAnimated:) withBlock:&local_0x5e0];
    *(&local_0x4e0 + 0x18) = r121;
    r122 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEBaseRootNavigationController") selector:@selector(popToRootViewControllerAnimated:) withBlock:&local_0x5b0];
    *(&local_0x550 + 0x18) = r122;
    r123 = DY_SDK_CALL(NSSelectorFromString, @"notifyViewControllerStackDidChangeForPop:", DY_SDK_CALL(NSClassFromString, @"AWEBaseRootNavigationController"), @selector(popToRootViewControllerAnimated:));
    r124 = [DY_SDK_CALL(NSClassFromString, @"AWEBaseRootNavigationController") instancesRespondToSelector:r123];
    if (!r124) goto label_0x0dfa04;
    r125 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEBaseRootNavigationController") selector:r123 withBlock:&local_0x580];
    *(&local_0x520 + 0x18) = r125;
    r126 = __Block_object_dispose(&local_0x520, 8, DY_SDK_CALL(NSClassFromString, @"AWEBaseRootNavigationController"), r123);
    r127 = __Block_object_dispose(&local_0x550, 8, DY_SDK_CALL(NSClassFromString, @"AWEBaseRootNavigationController"), r123);
    r128 = __Block_object_dispose(&local_0x4e0, 8, DY_SDK_CALL(NSClassFromString, @"AWEBaseRootNavigationController"), r123);
    r129 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWEBaseRootNavigationController"), r123);

label_0x0dfa10: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEFeedRootViewController")) goto label_0x0dfbec;
    r130 = DY_SDK_CALL(NSSelectorFromString, @"transition_willStartTransitionWithGesture:context:");
    r131 = [DY_SDK_CALL(NSClassFromString, @"AWEFeedRootViewController") instancesRespondToSelector:r130];
    if (!r131) goto label_0x0dfa98;
    r132 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEFeedRootViewController") selector:r130 withBlock:&local_0x550];
    *(&local_0xc70 + 0x18) = r132;
    r133 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWEFeedRootViewController"), r130);

label_0x0dfa98: ;
    r134 = DY_SDK_CALL(NSSelectorFromString, @"transition_didStartTransitionWithContext:");
    r135 = [DY_SDK_CALL(NSClassFromString, @"AWEFeedRootViewController") instancesRespondToSelector:r134];
    if (!r135) goto label_0x0dfb04;
    r136 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEFeedRootViewController") selector:r134 withBlock:&local_0x520];
    *(&local_0xc70 + 0x18) = r136;
    r137 = __Block_object_dispose(&local_0xc70, 8, DY_SDK_CALL(NSClassFromString, @"AWEFeedRootViewController"), r134);
    r138 = [@[@"transition_didCancelPercentDrivenTransitionWithContext:", @"transition_didPopDoneTransitionWithContext:"] countByEnumeratingWithState:&local_0x4e0 objects:&local_0xc70 count:16];
    if (!r138) goto label_0x0dfbec;

label_0x0dfb50: ;

label_0x0dfb54: ;
    if ((*6.81691e-313) == (*6.81691e-313)) goto label_0x0dfb64;
    r139 = DY_SDK_CALL(objc_enumerationMutation, @[@"transition_didCancelPercentDrivenTransitionWithContext:", @"transition_didPopDoneTransitionWithContext:"]);

label_0x0dfb64: ;
    r140 = DY_SDK_CALL(NSSelectorFromString, &local_0x4e0[0]);
    r141 = [DY_SDK_CALL(NSClassFromString, @"AWEFeedRootViewController") instancesRespondToSelector:r140];
    if (!r141) goto label_0x0dfbd0;
    r142 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEFeedRootViewController") selector:r140 withBlock:&local_0x4b0];
    *(&local_0x460 + 0x18) = r142;
    r143 = __Block_object_dispose(&local_0x460, 8, DY_SDK_CALL(NSClassFromString, @"AWEFeedRootViewController"), r140);
    if ((0 + 1) < r138) goto label_0x0dfb54;
    r144 = [@[@"transition_didCancelPercentDrivenTransitionWithContext:", @"transition_didPopDoneTransitionWithContext:"] countByEnumeratingWithState:&local_0x4e0 objects:&local_0xc70 count:16];
    if (r144) goto label_0x0dfb50;
    if (!DY_SDK_CALL(NSClassFromString, @"UINavigationTransitionView")) goto label_0x0dfc6c;
    r145 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"UINavigationTransitionView") selector:@selector(didAddSubview:) withBlock:&local_0x460];
    *(&local_0x490 + 0x18) = r145;
    r146 = __Block_object_dispose(&local_0x490, 8, DY_SDK_CALL(NSClassFromString, @"UINavigationTransitionView"), @selector(didAddSubview:));

label_0x0dfc6c: ;
    r147 = hook_or_fn_0x0cdff0();
    r148 = NSNotificationCenter.defaultCenter;
    r149 = [NSOperationQueue mainQueue];
    r150 = [(id)r148 addObserverForName:@"TKKSConfigDidChangeNotification" object:0 queue:r149 usingBlock:__global_block_0x0e2c14];
    r151 = [TKKSRuntime hookInstanceMethod:@"TKKSConfigDidChangeNotification" selector:@selector(layoutSubviews) withBlock:&local_0x438];
    g_data_0x866018 = r151;
    r152 = __Block_object_dispose((v29 - 0xf0), 8, @"TKKSConfigDidChangeNotification", @selector(layoutSubviews));
    r153 = [TKKSRuntime hookInstanceMethod:@"TKKSConfigDidChangeNotification" selector:@selector(didMoveToWindow) withBlock:&local_0x410];
    g_data_0x85e018 = r153;
    r154 = __Block_object_dispose((v29 - 0xf0), 8, @"TKKSConfigDidChangeNotification", @selector(didMoveToWindow));
    r155 = [TKKSRuntime hookInstanceMethod:@"TKKSConfigDidChangeNotification" selector:@selector(didMoveToSuperview) withBlock:&local_0x3e8];
    g_data_0x85e018 = r155;
    r156 = __Block_object_dispose((v29 - 0xf0), 8, @"TKKSConfigDidChangeNotification", @selector(didMoveToSuperview));
    r157 = [TKKSRuntime hookInstanceMethod:@"TKKSConfigDidChangeNotification" selector:@selector(setHidden:) withBlock:&local_0x3c0];
    g_data_0x86d018 = r157;
    r158 = [@[@"taskSetHidden:callerID:", @"p_setHidden:callerID:"] countByEnumeratingWithState:&local_0x380 objects:&local_0xbf0 count:16];
    if (!r158) goto label_0x0dfee8;

label_0x0dfe58: ;

label_0x0dfe5c: ;
    if ((*v8) == @selector(setDirty:)) goto label_0x0dfe6c;
    r159 = DY_SDK_CALL(objc_enumerationMutation, @[@"taskSetHidden:callerID:", @"p_setHidden:callerID:"]);

label_0x0dfe6c: ;
    r160 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r161 = [(v29 - 0xf0) instancesRespondToSelector:r160];
    if (!(r161 & 1)) goto label_0x0dfecc;
    r162 = [TKKSRuntime hookInstanceMethod:r160 selector:r160 withBlock:&local_0x350];
    *(&local_0xcf0 + 0x18) = r162;
    r163 = __Block_object_dispose(&local_0xcf0, 8, r160, r160);
    if ((0 + 1) < r158) goto label_0x0dfe5c;
    r164 = [@[@"taskSetHidden:callerID:", @"p_setHidden:callerID:"] countByEnumeratingWithState:&local_0x380 objects:&local_0xbf0 count:16];
    if (r164) goto label_0x0dfe58;

label_0x0dfee8: ;
    r165 = __Block_object_dispose((v29 - 0xf0), 8);
    r166 = [TKKSRuntime hookInstanceMethod:v2 selector:@selector(setAlpha:) withBlock:&local_0x328];
    g_data_0x86b018 = r166;
    r167 = [@[@"taskSetAlpha:animateDuration:callerID:", @"p_setAlpha:animateDuration:callerID:"] countByEnumeratingWithState:&local_0x2e0 objects:&local_0xb70 count:16];
    if (!r167) goto label_0x0e000c;

label_0x0dff80: ;

label_0x0dff84: ;
    if ((*v8) == @selector(rowKey)) goto label_0x0dff94;
    r168 = DY_SDK_CALL(objc_enumerationMutation, @[@"taskSetAlpha:animateDuration:callerID:", @"p_setAlpha:animateDuration:callerID:"]);

label_0x0dff94: ;
    r169 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r170 = [&local_0x350 instancesRespondToSelector:r169];
    if (!(r170 & 1)) goto label_0x0dfff0;
    r171 = [TKKSRuntime hookInstanceMethod:r169 selector:r169 withBlock:&local_0x2b0];
    *(&local_0xcf0 + 0x18) = r171;
    r172 = __Block_object_dispose(&local_0xcf0, 8, r169, r169);
    if ((0 + 1) < r167) goto label_0x0dff84;
    r173 = [@[@"taskSetAlpha:animateDuration:callerID:", @"p_setAlpha:animateDuration:callerID:"] countByEnumeratingWithState:&local_0x2e0 objects:&local_0xb70 count:16];
    if (r173) goto label_0x0dff80;

label_0x0e000c: ;
    r174 = __Block_object_dispose((v29 - 0xf0), 8);
    r175 = [TKKSRuntime hookInstanceMethod:v2 selector:@selector(setFrame:) withBlock:&local_0x288];
    g_data_0x86d018 = r175;
    r176 = __Block_object_dispose((v29 - 0xf0), 8, @selector(setFrame:));
    r177 = [TKKSRuntime hookInstanceMethod:v2 selector:@selector(didAddSubview:) withBlock:&local_0x260];
    g_data_0x85e018 = r177;
    r178 = __Block_object_dispose((v29 - 0xf0), 8, @selector(didAddSubview:));
    r179 = [TKKSRuntime hookInstanceMethod:v2 selector:@selector(setBackgroundColor:) withBlock:&local_0x238];
    g_data_0x86c018 = r179;
    r180 = __Block_object_dispose((v29 - 0xf0), 8, @selector(setBackgroundColor:));
    r181 = DY_SDK_CALL(NSSelectorFromString, @"switchToLightModeWithProgress:businessID:", 8, @selector(setBackgroundColor:));
    r182 = [(id)r181 instancesRespondToSelector:r181];
    if (!r182) goto label_0x0e0174;
    r183 = [TKKSRuntime hookInstanceMethod:r181 selector:r181 withBlock:&local_0x208];
    *((v29 - 0xf0) + 0x18) = r183;
    r184 = __Block_object_dispose((v29 - 0xf0), 8, r181, r181);

label_0x0e0174: ;
    r185 = DY_SDK_CALL(NSSelectorFromString, @"setupWithLightMode:businessID:");
    r186 = [(id)r185 instancesRespondToSelector:r185];
    if (!r186) goto label_0x0e01d8;
    r187 = [TKKSRuntime hookInstanceMethod:r185 selector:r185 withBlock:&local_0x1d8];
    *((v29 - 0xf0) + 0x18) = r187;
    r188 = __Block_object_dispose((v29 - 0xf0), 8, r185, r185);
    r189 = [@[@"updateBackgroundImagesByHambLightModeWithProgress:", @"updateCompactModeViewToLightModeWithProgress:", @"updateBottomTabSeparatorLineAlpha:"] countByEnumeratingWithState:&local_0x190 objects:&local_0xaf0 count:16];
    if (!r189) goto label_0x0e0294;

label_0x0e021c: ;

label_0x0e0220: ;
    if ((*v8) == (*(v29 - 0xf0))) goto label_0x0e0230;
    r190 = DY_SDK_CALL(objc_enumerationMutation, @[@"updateBackgroundImagesByHambLightModeWithProgress:", @"updateCompactModeViewToLightModeWithProgress:", @"updateBottomTabSeparatorLineAlpha:"]);

label_0x0e0230: ;
    r191 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r192 = [(id)r191 instancesRespondToSelector:r191];
    if (!r192) goto label_0x0e0278;
    r193 = [TKKSRuntime hookInstanceMethod:r191 selector:r191 withBlock:&local_0x160];
    *(NSConcreteStackBlock + 0x18) = r193;
    r194 = __Block_object_dispose((v29 - 0xf0), 8, r191, r191);
    if ((0 + 1) < r189) goto label_0x0e0220;
    r195 = [@[@"updateBackgroundImagesByHambLightModeWithProgress:", @"updateCompactModeViewToLightModeWithProgress:", @"updateBottomTabSeparatorLineAlpha:"] countByEnumeratingWithState:&local_0x190 objects:&local_0xaf0 count:16];
    if (r195) goto label_0x0e021c;

label_0x0e0294: ;
    r196 = DY_SDK_CALL(NSSelectorFromString, @"showBackgroundImagesByHambWithProgress:needReloadRenderer:");
    r197 = [(id)r196 instancesRespondToSelector:r196];
    if (!r197) goto label_0x0e02f4;
    r198 = [TKKSRuntime hookInstanceMethod:r196 selector:r196 withBlock:&local_0x130];
    *((v29 - 0xf0) + 0x18) = r198;
    r199 = __Block_object_dispose((v29 - 0xf0), 8, r196, r196);
    r200 = [@[@"updateBottomTabSeparatorLineHidden:", @"setBackgroundImagesHidden:"] countByEnumeratingWithState:&local_0xf0 objects:&local_0xa70 count:16];
    if (!r200) goto label_0x0e03a8;

label_0x0e032c: ;
    if ((*v8) == (*(v29 - 0xf0))) goto label_0x0e033c;
    r201 = DY_SDK_CALL(objc_enumerationMutation, @[@"updateBottomTabSeparatorLineHidden:", @"setBackgroundImagesHidden:"]);

label_0x0e033c: ;
    r202 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r203 = [(id)r202 instancesRespondToSelector:r202];
    if (!r203) goto label_0x0e038c;
    r204 = [TKKSRuntime hookInstanceMethod:r202 selector:r202 withBlock:&local_0xc0];
    g_data_0x73d500 = r204;
    r205 = __Block_object_dispose((v29 - 0xf0), 8, r202, r202);
    if ((0 + 1) < r200) goto label_0x0e0330;
    r206 = [@[@"updateBottomTabSeparatorLineHidden:", @"setBackgroundImagesHidden:"] countByEnumeratingWithState:&local_0xf0 objects:&local_0xa70 count:16];
    if (r206) goto label_0x0e032c;
    r207 = [@[@"updateTabBarButtons:", @"setTabBarButtons:"] countByEnumeratingWithState:&local_0x80 objects:&local_0x9f0 count:16];
    if (!r207) goto label_0x0e0458;

label_0x0e03e8: ;
    if ((*v8) == g_data_0x73d4e8) goto label_0x0e03f8;
    r208 = DY_SDK_CALL(objc_enumerationMutation, @[@"updateTabBarButtons:", @"setTabBarButtons:"]);

label_0x0e03f8: ;
    r209 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r210 = [(id)r209 instancesRespondToSelector:r209];
    if (!r210) goto label_0x0e043c;
    r211 = [TKKSRuntime hookInstanceMethod:r209 selector:r209 withBlock:&local_0x50];
    *(NSConcreteStackBlock + 0x18) = r211;
    r212 = __Block_object_dispose((v29 - 0xf0), 8, r209, r209);
    if ((0 + 1) < r207) goto label_0x0e03ec;
    r213 = [@[@"updateTabBarButtons:", @"setTabBarButtons:"] countByEnumeratingWithState:&local_0x80 objects:&local_0x9f0 count:16];
    if (r213) goto label_0x0e03e8;

label_0x0e0458: ;
    r214 = DY_SDK_CALL(NSSelectorFromString, @"updateTabBarButtons:animated:");
    r215 = [(id)r214 instancesRespondToSelector:r214];
    if (!r215) goto label_0x0e04b8;
    r216 = [TKKSRuntime hookInstanceMethod:r214 selector:r214 withBlock:&local_0x20];
    *((v29 - 0xf0) + 0x18) = r216;
    r217 = __Block_object_dispose((v29 - 0xf0), 8, r214, r214);

label_0x0e04b8: ;
    r218 = hook_or_fn_0x0e0d70();
    if (!r218) goto label_0x0e04ec;
    *0x88d120 = /* weak */ r218;
    r219 = [(id)r218 applyFloatingGlassStyleToTabBar:r218];
    r220 = [(id)r218 setNeedsLayout];
    r221 = [(id)r218 layoutIfNeeded];

label_0x0e04ec: ;
    r222 = DY_SDK_CALL(NSStringFromClass);
    r223 = [TKKSRuntime log:@"[TabBar] Installed on %@ (liveFound=%d)"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x0e055c;
    return;

label_0x0e053c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0e055c;
    [TKKSRuntime[0xf60] log:@"[Warn] TabBar class not found (AWENormalModeTabBar/AWETabBar)"];
    return;

label_0x0e055c: ;
    goto label_0x0e0690;
    goto label_0x0e0690;
    r224 = __Block_object_dispose(&local_0x520, 8);
    goto label_0x0e0650;
    goto label_0x0e0690;
    goto label_0x0e0690;
    goto label_0x0e0690;
    goto label_0x0e0690;
    goto label_0x0e05e0;
    goto label_0x0e065c;
    goto label_0x0e065c;
    goto label_0x0e069c;
    goto label_0x0e069c;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0604;
    goto label_0x0e06f0;
    goto label_0x0e0690;
    goto label_0x0e069c;
    goto label_0x0e0708;
    goto label_0x0e064c;
    goto label_0x0e0654;
    goto label_0x0e0690;

label_0x0e05e0: ;
    r225 = __Block_object_dispose(&local_0x4e0, 8);
    goto label_0x0e0660;
    goto label_0x0e065c;
    goto label_0x0e066c;
    goto label_0x0e069c;
    goto label_0x0e0700;
    goto label_0x0e06c4;
    goto label_0x0e0700;

label_0x0e0604: ;
    goto label_0x0e0708;
    goto label_0x0e06d4;
    goto label_0x0e06d4;
    goto label_0x0e0708;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;

label_0x0e064c: ;
    r226 = __Block_object_dispose(&local_0x550, 8);
    r227 = __Block_object_dispose(&local_0x4e0, 8);
    goto label_0x0e0694;

label_0x0e065c: ;
    r228 = __Block_object_dispose(&local_0x730, 8);
    goto label_0x0e0670;
    goto label_0x0e066c;

label_0x0e066c: ;
    r229 = __Block_object_dispose(&local_0xc70, 8);
    goto label_0x0e06a0;
    goto label_0x0e06d4;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0708;

label_0x0e0690: ;

label_0x0e0694: ;
    goto label_0x0e0708;

label_0x0e069c: ;

label_0x0e06a0: ;
    goto label_0x0e0708;
    goto label_0x0e06d4;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e0700;
    goto label_0x0e06c4;
    goto label_0x0e0700;

label_0x0e06c4: ;
    r230 = __Block_object_dispose(&local_0xcf0, 8);
    goto label_0x0e0704;
    goto label_0x0e06f0;

label_0x0e06d4: ;
    goto label_0x0e06e8;
    r231 = __Block_object_dispose(&local_0x8d0, 8);

label_0x0e06e8: ;
    goto label_0x0e0708;

label_0x0e06f0: ;
    goto label_0x0e0708;
    goto label_0x0e0700;

label_0x0e0700: ;

label_0x0e0704: ;
    r232 = __Block_object_dispose((v29 - 0xf0), 8);
    goto label_0x0e0714;
    r233 = __Unwind_Resume(r232, 8);

label_0x0ded0c: ;
label_0x0deff4: ;
label_0x0df00c: ;
label_0x0df140: ;
label_0x0df214: ;
label_0x0df22c: ;
label_0x0df294: ;
label_0x0df414: ;
label_0x0df4b8: ;
label_0x0df670: ;
label_0x0dfa04: ;
label_0x0dfb04: ;
label_0x0dfbd0: ;
label_0x0dfbec: ;
label_0x0dfecc: ;
label_0x0dfff0: ;
label_0x0e01d8: ;
label_0x0e0278: ;
label_0x0e02f4: ;
label_0x0e0330: ;
label_0x0e038c: ;
label_0x0e03a8: ;
label_0x0e03ec: ;
label_0x0e043c: ;
label_0x0e0528: ;
label_0x0e0650: ;
label_0x0e0654: ;
label_0x0e0660: ;
label_0x0e0670: ;
label_0x0e0708: ;
label_0x0e0714: ;
    return;
}

// [0x0e0718..0x0e0cdc]
+ (void)applyFloatingGlassStyleToTabBar:(id)applyFloatingGlassStyleToTabBar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    DYVal local_0x10, local_0x150, local_0x158, local_0x1d8, local_0x1e0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v2, v3, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!applyFloatingGlassStyleToTabBar) goto label_0x0e0cc0;
    if ((g_data_0x88bdec & 1)) goto label_0x0e0cc0;
    g_data_0x88bdec = 1;
    r1 = hook_or_fn_0x0e0cdc(applyFloatingGlassStyleToTabBar, applyFloatingGlassStyleToTabBar);
    r2 = [(id)r1 sync];
    if (!r2) goto label_0x0e0774;
    g_data_0x88bdec = 0;
    goto label_0x0e0cbc;

label_0x0e0774: ;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 floatingTabBarEnabled];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, applyFloatingGlassStyleToTabBar, g_data_0x88b380);
    r6 = DY_SDK_CALL(objc_getAssociatedObject, applyFloatingGlassStyleToTabBar, g_data_0x88b390);
    r7 = [(id)r6 boolValue];
    if (!(r4 & 1)) goto label_0x0e08fc;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, applyFloatingGlassStyleToTabBar, g_data_0x88b390, kCFBooleanTrue, 1);
    r9 = [UIColor clearColor];
    r10 = [applyFloatingGlassStyleToTabBar setBackgroundColor:r9];
    r11 = [applyFloatingGlassStyleToTabBar setClipsToBounds:0];
    r12 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x50 objects:&local_0x158 count:16];
    if (!r12) goto label_0x0e08d0;

label_0x0e0838: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0e0848;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]);

label_0x0e0848: ;
    r14 = [NSArray arrayWithObjects:&local_0x150 count:1];
    r15 = [TKKSRuntime safeObjectFrom:applyFloatingGlassStyleToTabBar selectors:r14];
    r16 = [UIView class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16, applyFloatingGlassStyleToTabBar, r14);
    if (!(r17 & 1)) goto label_0x0e08b4;
    r18 = [(id)r15 alpha];
    if (d0 <= d8) goto label_0x0e08a4;
    r19 = [(id)r15 setAlpha:0.0];
    r20 = [(id)r15 isHidden];
    if ((r20 & 1)) goto label_0x0e08b0;
    r21 = [(id)r15 setHidden:1];
    if ((0 + 1) < r12) goto label_0x0e083c;
    r22 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x50 objects:&local_0x158 count:16];
    if (r22) goto label_0x0e0838;

label_0x0e08d0: ;
    if (!r5) goto label_0x0e09d0;
    r23 = [(id)r5 superview];
    if (r23 == applyFloatingGlassStyleToTabBar) goto label_0x0e09f4;
    r24 = [applyFloatingGlassStyleToTabBar insertSubview:r5 atIndex:0];
    goto label_0x0e09f4;
    r25 = [(0 + 1) setHidden:1];
    if (!r23) goto label_0x0e09c0;
    r26 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x90 objects:&local_0x1e0 count:16];
    if (!r26) goto label_0x0e09b0;

label_0x0e0928: ;
    if ((*v8) == (*v8)) goto label_0x0e0938;
    r27 = DY_SDK_CALL(objc_enumerationMutation, @[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"]);

label_0x0e0938: ;
    r28 = [NSArray arrayWithObjects:&local_0x1d8 count:1];
    r29 = [TKKSRuntime safeObjectFrom:applyFloatingGlassStyleToTabBar selectors:r28];
    r30 = [UIView class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r30, applyFloatingGlassStyleToTabBar, r28);
    if (!(r31 & 1)) goto label_0x0e0994;
    r32 = [(id)r29 setHidden:0];
    r33 = [(id)r29 setAlpha:1];
    if ((0 + 1) < r26) goto label_0x0e092c;
    r34 = [@[@"backgroundView", @"awe_blurView", @"darkBackgroundImageView", @"lightBackgroundImageView", @"separatorLine", @"compactModeBackgroundView", @"skinContainerView", @"customCoverView"] countByEnumeratingWithState:&local_0x90 objects:&local_0x1e0 count:16];
    if (r34) goto label_0x0e0928;

label_0x0e09b0: ;
    r35 = DY_SDK_CALL(objc_setAssociatedObject, applyFloatingGlassStyleToTabBar, g_data_0x88b390, kCFBooleanFalse, 1);

label_0x0e09c0: ;
    g_data_0x88bdec = 0;
    goto label_0x0e0cb8;
    r36 = [[TKKSGlassCardView alloc] initWithCornerRadius:v2 tintAlpha:v3];
    r37 = [(id)r36 setUserInteractionEnabled:0];
    r38 = [applyFloatingGlassStyleToTabBar insertSubview:r36 atIndex:0];
    r39 = DY_SDK_CALL(objc_setAssociatedObject, applyFloatingGlassStyleToTabBar, g_data_0x88b380, r36, 1);
    r40 = [(id)r36 setHidden:0];
    r41 = [(id)r36 setAlpha:1];
    r42 = DY_SDK_CALL(objc_getAssociatedObject, applyFloatingGlassStyleToTabBar, g_data_0x88b378, 0, 1);
    if (!r42) goto label_0x0e0a44;
    r43 = [(id)r42 boolValue];
    r44 = [(id)r36 overrideUserInterfaceStyle];
    if (r44 == ((r43 != 0) ? 1 : (1 + 1))) goto label_0x0e0a44;
    r45 = [(id)r36 setOverrideUserInterfaceStyle:((r43 != 0) ? 1 : (1 + 1))];
    r46 = [(id)r36 refreshGlassAppearance];
    r47 = applyFloatingGlassStyleToTabBar.bounds;
    r48 = applyFloatingGlassStyleToTabBar.bounds;
    r49 = [applyFloatingGlassStyleToTabBar safeAreaInsets];
    r50 = [TKKSRuntime safeObjectFrom:applyFloatingGlassStyleToTabBar selectors:@[@"tabBarButtons"]];
    r51 = [NSArray class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, r50, r51, applyFloatingGlassStyleToTabBar, @[@"tabBarButtons"]);
    r53 = [applyFloatingGlassStyleToTabBar safeAreaInsets];
    r54 = [applyFloatingGlassStyleToTabBar safeAreaInsets];
    r55 = [TKKSConfig shared];
    r56 = [(id)r55 dockTabSpacing];
    r57 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) count];
    if (r57 < 2) goto label_0x0e0b28;
    if (((r56 >> 63) & 1)) goto label_0x0e0b28;
    r58 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) count];

label_0x0e0b28: ;
    r59 = [(id)r36 frame];
    r60 = DY_SDK_CALL(CGRectEqualToRect, r59);
    if ((r60 & 1)) goto label_0x0e0b54;
    r61 = [(id)r36 setFrame:CGRectMake(-2, 0.0, d2, d3)];

label_0x0e0b54: ;
    r62 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r62) goto label_0x0e0bc8;

label_0x0e0b74: ;
    if ((*v8) == (*v8)) goto label_0x0e0b84;
    r63 = DY_SDK_CALL(objc_enumerationMutation, ((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0));
    r64 = [UIView class];
    r65 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r64);
    if (!(r65 & 1)) goto label_0x0e0bb0;
    r66 = [(*v8)[0] superview];
    if (r66 == applyFloatingGlassStyleToTabBar) goto label_0x0e0bd0;
    if ((0 + 1) < r62) goto label_0x0e0b78;
    r67 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r67) goto label_0x0e0b74;
    goto label_0x0e0bf4;
    if (!(*v8)[0]) goto label_0x0e0bf4;
    r68 = [applyFloatingGlassStyleToTabBar insertSubview:r36 belowSubview:(*v8)[0]];
    goto label_0x0e0c00;

label_0x0e0bf4: ;
    r69 = [applyFloatingGlassStyleToTabBar sendSubviewToBack:r36];

label_0x0e0c00: ;
    r70 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) count];
    if (!r70) goto label_0x0e0ca4;
    r71 = [(id)r36 frame];
    r72 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) count];
    r73 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) count];
    if (0 >= r73) goto label_0x0e0ca4;
    r74 = [((r44 != ((r43 != 0) ? 1 : (1 + 1))) ? r50 : 0) objectAtIndexedSubscript:0];
    r75 = [UIView class];
    r76 = DY_SDK_CALL(objc_opt_isKindOfClass, r74, r75, 0);
    if (!(r76 & 1)) goto label_0x0e0c98;
    r77 = [(id)r74 frame];
    r78 = DY_SDK_CALL(CGRectEqualToRect, r77, r75, 0);
    if ((r78 & 1)) goto label_0x0e0c98;
    r79 = [(id)r74 setFrame:CGRectMake(2, d1, d2, d3)];
    goto label_0x0e0c40;

label_0x0e0ca4: ;
    g_data_0x88bdec = 0;
    if ((*stack_chk_guard) != 0x88b000) goto label_0x0e0cd8;
    return;

label_0x0e0cd8: ;

label_0x0e083c: ;
label_0x0e08a4: ;
label_0x0e08b0: ;
label_0x0e08b4: ;
label_0x0e08fc: ;
label_0x0e092c: ;
label_0x0e0994: ;
label_0x0e09d0: ;
label_0x0e09f4: ;
label_0x0e0a44: ;
label_0x0e0b78: ;
label_0x0e0b84: ;
label_0x0e0bb0: ;
label_0x0e0bc8: ;
label_0x0e0bd0: ;
label_0x0e0c40: ;
label_0x0e0c98: ;
label_0x0e0cb8: ;
label_0x0e0cbc: ;
label_0x0e0cc0: ;
    return;
}

@end
