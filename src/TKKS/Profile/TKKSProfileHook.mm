// ============================================================================
//  TKKSProfileHook.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileHook : NSObject
//  Layout    : Binary Class @ 0x881150 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 11 methods, 51 helper/hook funcs
//  Pref Keys : DYInsProfileHideMixBar
//  Class Refs: AWEFavoriteV2ViewController_New, AWEHPProfileSideBarEntranceViewAbilityImpl, AWELikeMergedTabProvider, AWEMixPrivateEntranceStackView, AWEPostWorkAwemeSectionController, AWEPostWorkHorizontalSectionController, AWEPostWorkPrivateEntranceController, AWEPostWorkSwitchLoadingCollectionViewCell (+47 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0c1678..0x0c16a0] // GlobalBlock struct @ 0x73c898 | Refs: TKKSProfileCoordinator
DYVal __global_block_invoke_0x0c1678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(alloc)), @selector(init));
    g_data_0x88d040 = r1;
    return g_data_0x88d040;
}

// [0x0c4bc8..0x0c4c60] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c4bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c4bec;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0c4c48;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c4c4c;
    r5 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(styleChildListViewController:), arg1);
    goto label_0x0c4c54;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), arg1);

label_0x0c4c54: ;
    return arg1;

label_0x0c4bec: ;
label_0x0c4c48: ;
label_0x0c4c4c: ;
    return (DYVal)DYVal();
}

// [0x0c4c60..0x0c4d00] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c4c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c4c8c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0c4ce8;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c4cec;
    r5 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(styleChildListViewController:), arg1);
    goto label_0x0c4cf4;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), arg1);

label_0x0c4cf4: ;
    return arg1;

label_0x0c4c8c: ;
label_0x0c4ce8: ;
label_0x0c4cec: ;
    return (DYVal)DYVal();
}

// [0x0c4d00..0x0c4d98] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c4d00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c4d24;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0c4d80;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c4d84;
    r5 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(styleChildListViewController:), arg1);
    goto label_0x0c4d8c;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), arg1);

label_0x0c4d8c: ;
    return arg1;

label_0x0c4d24: ;
label_0x0c4d80: ;
label_0x0c4d84: ;
    return (DYVal)DYVal();
}

// [0x0c4d98..0x0c4e30] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c4d98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c4dbc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0c4e18;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c4e1c;
    r5 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(styleChildListViewController:), arg1);
    goto label_0x0c4e24;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), arg1);

label_0x0c4e24: ;
    return arg1;

label_0x0c4dbc: ;
label_0x0c4e18: ;
label_0x0c4e1c: ;
    return (DYVal)DYVal();
}

// [0x0c4e30..0x0c4ec8] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c4e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c4e54;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0c4eb0;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c4eb4;
    r5 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(styleChildListViewController:), arg1);
    goto label_0x0c4ebc;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), arg1);

label_0x0c4ebc: ;
    return arg1;

label_0x0c4e54: ;
label_0x0c4eb0: ;
label_0x0c4eb4: ;
    return (DYVal)DYVal();
}

// [0x0c4ec8..0x0c4f4c]
DYVal hook_or_fn_0x0c4ec8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0, v8;
    if (!arg0) goto label_0x0c4f30;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0c4f30;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    if (r2 != 2) goto label_0x0c4f2c;
    r3 = DYCallSDK(method_getReturnType, r1, &local_0x0, 64, arg3);
    r4 = DYCallSDK(memcmp, &local_0x0, "{UIEdgeInsets=dddd}", 20, arg3);
    goto label_0x0c4f30;

label_0x0c4f2c: ;

label_0x0c4f30: ;
    if (stack_chk_guard != v8) goto label_0x0c4f48;
    return v0;

label_0x0c4f48: ;
    return (DYVal)DYVal();
}

// [0x0c4f4c..0x0c51a4] // Keys: DYInsProfileHideMixBar | Refs: NSArray, NSUserDefaults, TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c4f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d11 = 0.0;
    r1 = (stack_chk_guard[0x8][0x18])(arg1, arg1, v30, arg3);
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, arg0[0x30], v30, arg3);
    if (!(r2 & 1)) goto label_0x0c5178;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg1, @[@"viewController"]);
    if (!(r5 & 1)) goto label_0x0c5014;
    r6 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r7 = DYMsg(r6, @selector(isUnderUserHomeVC:), r3);
    if (!r7) goto label_0x0c5014;
    r8 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r9 = DYMsg(r8, @selector(boolForKey:), @"DYInsProfileHideMixBar");
    if (!r9) goto label_0x0c5014;
    goto label_0x0c5174;
    r10 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(profileGlassEnabled));
    if (!r11) goto label_0x0c5174;
    if (d11 >= 12) goto label_0x0c5174;
    r12 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r3, r12, @"DYInsProfileHideMixBar", @[@"viewController"]);
    if (!(r13 & 1)) goto label_0x0c5174;
    r14 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r15 = DYMsg(r14, @selector(isUnderUserHomeVC:), r3);
    if (!r15) goto label_0x0c5174;
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewModel"]);
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r16, @[@"mixDataManager"]);
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r17, @[@"dataSource"]);
    r19 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, r17, @[@"dataSource"]);
    if (!(r20 & 1)) goto label_0x0c5168;
    r21 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r21) goto label_0x0c5158;

label_0x0c50fc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0c510c;
    r22 = DYCallSDK(objc_enumerationMutation, r18);
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), (*DYVal(v8))[0], @[@"privateEntrance"], 0);
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), (*DYVal(v8))[0], @[@"privateAwemeCombineCount"], 0);
    if ((r23 & 1)) goto label_0x0c515c;
    if (r24 > 0) goto label_0x0c515c;
    if ((0 + 1) < r21) goto label_0x0c5100;
    r25 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r25) goto label_0x0c50fc;

label_0x0c5158: ;
    if (stack_chk_guard != v8) goto label_0x0c51a0;
    return v30;

label_0x0c51a0: ;

label_0x0c5014: ;
label_0x0c5100: ;
label_0x0c510c: ;
label_0x0c515c: ;
label_0x0c5168: ;
label_0x0c5174: ;
label_0x0c5178: ;
    return (DYVal)DYVal();
}

// [0x0c51a4..0x0c52d0] // Keys: DYInsProfileHideMixBar | Refs: NSUserDefaults, TKKSConfig, TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c51a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c51d4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x0c5268;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    if (!r4) goto label_0x0c5250;
    r5 = DYMsg(r1, @selector(isUnderUserHomeVC:), r4);
    if (!(r5 & 1)) goto label_0x0c5258;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(boolForKey:), @"DYInsProfileHideMixBar");
    if (!r7) goto label_0x0c5280;
    r8 = DYMsg(arg2, @selector(setHidden:), 1);
    r9 = DYMsg(arg2, @selector(setAlpha:), 0.0);
    goto label_0x0c5264;
    r10 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg2);
    if (r10) goto label_0x0c5224;
    r11 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handlePostWorkCell:isHorizontal:), arg2, 1);
    return arg1;
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(profileGlassEnabled));
    if (!r13) goto label_0x0c5264;
    r14 = DYMsg(arg2, @selector(setHidden:), 0);
    r15 = DYMsg(arg2, @selector(setAlpha:), 1);
    r16 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r17 = DYMsg(r16, @selector(profilePurifyEnabled));
    r18 = DYMsg(r1, @selector(polishPostWorkCell:forcePrivatePill:purify:), arg2, 1, r17);
    goto label_0x0c5264;

label_0x0c51d4: ;
label_0x0c5224: ;
label_0x0c5250: ;
label_0x0c5258: ;
label_0x0c5264: ;
label_0x0c5268: ;
label_0x0c5280: ;
    return (DYVal)DYVal();
}

// [0x0c52d0..0x0c53c4] // Keys: DYInsProfileHideMixBar | Refs: NSUserDefaults, TKKSProfileCoordinator, TKKSRuntime, UIViewController
DYVal hook_or_fn_0x0c52d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c5318;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x0c5320;

label_0x0c5320: ;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, arg0[0x30]);
    if (!(r2 & 1)) goto label_0x0c53b0;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg1, @[@"viewController"]);
    if (!(r5 & 1)) goto label_0x0c53ac;
    r6 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r7 = DYMsg(r6, @selector(isUnderUserHomeVC:), r3);
    if (!(r7 & 1)) goto label_0x0c53a8;
    r8 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r9 = DYMsg(r8, @selector(boolForKey:), @"DYInsProfileHideMixBar");
    goto label_0x0c53ac;
    return arg1;

label_0x0c5318: ;
label_0x0c53a8: ;
label_0x0c53ac: ;
label_0x0c53b0: ;
    return (DYVal)DYVal();
}

// [0x0c53c4..0x0c56b4] // Refs: NSArray, TKKSConfig, TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c53c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x30, local_0x70;
    DYVal cond, stack_chk_guard, v30, v8;
    double d11 = 0.0;
    r1 = (stack_chk_guard[0x8][0x18])(arg1, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c568c;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg1, @[@"viewController"]);
    if (!(r6 & 1)) goto label_0x0c5688;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"container"]);
    r8 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, r4, @[@"container"]);
    if (!((cond != 0) ? DYVal(r7 ) : DYVal(r4))) goto label_0x0c5680;

label_0x0c5484: ;
    r10 = DYCallSDK(objc_opt_isKindOfClass, ((cond != 0) ? DYVal(r7 ) : DYVal(r4)), arg0[0x30]);
    if ((r10 & 1)) goto label_0x0c54bc;
    r11 = DYCallSDK(objc_opt_isKindOfClass, ((cond != 0) ? DYVal(r7 ) : DYVal(r4)), arg0[0x38]);
    if ((r11 & 1)) goto label_0x0c54bc;
    r12 = DYMsg(((cond != 0) ? DYVal(r7 ) : DYVal(r4)), @selector(parentViewController));
    if (!r12) goto label_0x0c5680;
    goto label_0x0c5484;

label_0x0c54bc: ;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r12, @[@"isInLandingPage"], 0);
    if ((r13 & 1)) goto label_0x0c5680;
    r14 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r15 = DYMsg(r14, @selector(isUnderUserHomeVC:), r12);
    if (!(r15 & 1)) goto label_0x0c55c8;

label_0x0c54f0: ;
    r16 = DYCallSDK(objc_opt_isKindOfClass, r12, arg0[0x30]);
    if ((r16 & 1)) goto label_0x0c5610;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r12, @[@"tabItems"]);
    r18 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, r12, @[@"tabItems"]);
    if (!(r19 & 1)) goto label_0x0c567c;
    r20 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r20) goto label_0x0c5678;

label_0x0c5550: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0c5560;
    r21 = DYCallSDK(objc_enumerationMutation);

label_0x0c5560: ;
    r22 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), v8[0], @[@"provider"]);
    r23 = DYCallSDK(objc_opt_isKindOfClass, r22, arg0[0x40], v8[0], @[@"provider"]);
    if ((r23 & 1)) goto label_0x0c55f8;
    if ((0 + 1) < r20) goto label_0x0c5554;
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r24) goto label_0x0c5550;
    goto label_0x0c5680;

label_0x0c55c8: ;
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r12, @[@"isInUserHomePage"], 0);
    if (!r25) goto label_0x0c567c;
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r12, @[@"isCurrentUser"], 0);
    if ((r26 & 1)) goto label_0x0c54f0;
    goto label_0x0c5680;

label_0x0c55f8: ;

label_0x0c5610: ;
    r27 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88a3f0);
    if (r27) goto label_0x0c5680;
    r28 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88a3f0, kCFBooleanTrue, 1);
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileGap] %@ filter bottom=%.1.0f");
    goto label_0x0c5680;
    if (stack_chk_guard != ((d11 != 12) ? DYVal(@"favorite" ) : DYVal(@"like"))) goto label_0x0c56b0;
    return v30;

label_0x0c56b0: ;

label_0x0c5554: ;
label_0x0c5678: ;
label_0x0c567c: ;
label_0x0c5680: ;
label_0x0c5688: ;
label_0x0c568c: ;
    return (DYVal)DYVal();
}

// [0x0c56b4..0x0c58b4] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, UICollectionViewCell
DYVal hook_or_fn_0x0c56b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal cond;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c5810;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg1, @[@"viewController"]);
    if (!(r6 & 1)) goto label_0x0c579c;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r4, @[@"container"]);
    r8 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, r4, @[@"container"]);
    r10 = DYMsg(r1, @selector(isUnderUserHomeVC:), ((cond != 0) ? DYVal(r7 ) : DYVal(r4)));
    if (!(r10 & 1)) goto label_0x0c57bc;
    goto label_0x0c57f0;

label_0x0c579c: ;
    r11 = DYMsg(objc_getClass("UIView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg2, r11);
    if (!(r12 & 1)) goto label_0x0c5808;
    r13 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg2);
    goto label_0x0c580c;

label_0x0c57bc: ;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), ((cond != 0) ? DYVal(r7 ) : DYVal(r4)), @[@"isInUserHomePage"], 0);
    if (!r14) goto label_0x0c57f0;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), ((cond != 0) ? DYVal(r7 ) : DYVal(r4)), @[@"isCurrentUser"], 0);
    goto label_0x0c580c;

label_0x0c5808: ;

label_0x0c5810: ;
    r16 = DYMsg(objc_getClass("UIView"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, arg2, r16);
    if (!(r17 & 1)) goto label_0x0c5834;
    r18 = DYCallSDK(objc_setAssociatedObject, arg2, g_data_0x88b2e0, ((0 != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);

label_0x0c5834: ;
    if (!0) goto label_0x0c5848;
    g_data_0x88b988 = 1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c5864;
    r19 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0c5864: ;
    g_data_0x88b988 = g_data_0x88b988;
    if (!0) goto label_0x0c589c;
    r20 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, arg2, r20);
    if (!(r21 & 1)) goto label_0x0c589c;
    r22 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r23 = DYMsg(r22, @selector(profilePurifyEnabled));
    r24 = DYMsg(r1, @selector(polishPostWorkCell:forcePrivatePill:purify:), arg2, 1, r23);
    return arg1;

label_0x0c57f0: ;
label_0x0c580c: ;
label_0x0c5848: ;
label_0x0c589c: ;
    return (DYVal)DYVal();
}

// [0x0c58b4..0x0c5928] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c58b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c58d4;
    return (arg0[0x28][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x0c58d4: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);
    if (!arg0[0x20]) goto label_0x0c591c;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profilePurifyEnabled));
    r4 = DYMsg(r1, @selector(polishPostWorkCell:forcePrivatePill:purify:), arg1, 1, r3);

label_0x0c591c: ;
    return arg1;
}

// [0x0c5928..0x0c5a80] // Refs: NSNumber, TKKSConfig, TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c5928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, v30);
    if (!arg0[0x20]) goto label_0x0c5964;
    g_data_0x88b988 = 1;

label_0x0c5964: ;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c5978;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2);

label_0x0c5978: ;
    g_data_0x88b988 = g_data_0x88b988;
    if (!arg0[0x20]) goto label_0x0c5a70;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"collectionView"]);
    r2 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg1, @[@"collectionView"]);
    if (!(r3 & 1)) goto label_0x0c5a30;
    r4 = DYMsg(r1, @selector(numberOfSections));
    if (r4 < 1) goto label_0x0c5a30;
    r5 = DYMsg(r1, @selector(numberOfItemsInSection:), 0);
    r6 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88b300, 0, @[@"collectionView"]);
    if (!r6) goto label_0x0c59f4;
    r7 = DYMsg(r6, @selector(integerValue));
    if (r7 == r5) goto label_0x0c5a2c;

label_0x0c59f4: ;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r9 = DYCallSDK(objc_setAssociatedObject, r1, g_data_0x88b300, r8, 1);
    r10 = DYCallSDK(objc_setAssociatedObject, r1, g_data_0x88b2d0, 0, 1);
    r11 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(profilePurifyEnabled));
    r14 = DYMsg(r11, @selector(polishPostWorkCell:forcePrivatePill:purify:), arg1, 1, r13);
    return arg1;

label_0x0c5a2c: ;
label_0x0c5a30: ;
label_0x0c5a70: ;
    return (DYVal)DYVal();
}

// [0x0c5a80..0x0c5bc8] // Refs: NSNumber, TKKSConfig, TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c5a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x0c5ab8;
    g_data_0x88b988 = 1;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c5ac8;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x0c5ac8: ;
    g_data_0x88b988 = g_data_0x88b988;
    if (!arg0[0x20]) goto label_0x0c5bbc;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"collectionView"]);
    r2 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg1, @[@"collectionView"]);
    if (!(r3 & 1)) goto label_0x0c5b7c;
    r4 = DYMsg(r1, @selector(numberOfSections));
    if (r4 < 1) goto label_0x0c5b7c;
    r5 = DYMsg(r1, @selector(numberOfItemsInSection:), 0);
    r6 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88b300, 0, @[@"collectionView"]);
    if (!r6) goto label_0x0c5b40;
    r7 = DYMsg(r6, @selector(integerValue));
    if (r7 == r5) goto label_0x0c5b78;

label_0x0c5b40: ;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r9 = DYCallSDK(objc_setAssociatedObject, r1, g_data_0x88b300, r8, 1);
    r10 = DYCallSDK(objc_setAssociatedObject, r1, g_data_0x88b2d0, 0, 1);
    r11 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r12 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(profilePurifyEnabled));
    r14 = DYMsg(r11, @selector(polishPostWorkCell:forcePrivatePill:purify:), arg1, 1, r13);

label_0x0c5bbc: ;
    return arg1;

label_0x0c5ab8: ;
label_0x0c5b78: ;
label_0x0c5b7c: ;
    return (DYVal)DYVal();
}

// [0x0c5bc8..0x0c5ce0] // Refs: NSNumber, TKKSProfileCoordinator, UIView
DYVal hook_or_fn_0x0c5bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x0c5c1c;
    g_data_0x88b988 = 1;

label_0x0c5c1c: ;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c5cbc;
    r2 = (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);
    g_data_0x88b988 = g_data_0x88b988;
    if (!r2) goto label_0x0c5cc4;
    r3 = DYMsg(objc_getClass("UIView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x0c5cc4;
    r5 = DYCallSDK(objc_setAssociatedObject, r2, g_data_0x88b2e0, ((arg0[0x20] != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);
    if (!arg0[0x20]) goto label_0x0c5cc4;
    r6 = DYMsg(r1, @selector(backgroundView));
    r7 = hook_or_fn_0x0bd5e4(r6, g_data_0x88b2e0, ((arg0[0x20] != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r9 = DYCallSDK(objc_setAssociatedObject, r2, g_data_0x88b2d8, r8, 1);
    goto label_0x0c5cc4;

label_0x0c5cbc: ;
    *(r8 + 0x988) = g_data_0x88b988;
    return 0;

label_0x0c5cc4: ;
    return (DYVal)DYVal();
}

// [0x0c5ce0..0x0c5eb8] // Refs: TKKSProfileCoordinator, TKKSRuntime, UIColor, UIView
DYVal hook_or_fn_0x0c5ce0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x8;
    DYVal v0, w8;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg3) goto label_0x0c5d40;
    r2 = DYCallSDK(objc_setAssociatedObject, arg3, g_data_0x88b2e0, ((arg0[0x20] != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);

label_0x0c5d40: ;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c5d58;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x0c5d58: ;
    if ((((arg3 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x0c5e9c;
    r3 = DYMsg(r1, @selector(backgroundView));
    r4 = hook_or_fn_0x0bd5e4(r3);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"indicatorView"]);
    r6 = DYMsg(objc_getClass("UIView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, arg1, @[@"indicatorView"]);
    if (!(r7 & 1)) goto label_0x0c5dd8;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r5, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(r5, @selector(setHidden:), 1);

label_0x0c5dd8: ;
    r11 = DYCallSDK(objc_getAssociatedObject, arg3, g_data_0x88b2e8);
    if (!r11) goto label_0x0c5e08;
    r12 = DYMsg(r11, @selector(boolValue));
    goto label_0x0c5e0c;
    r13 = DYMsg(arg3, @selector(isSelected));

label_0x0c5e0c: ;
    r14 = DYCallSDK(objc_getAssociatedObject, arg3, g_data_0x88b2d8);
    if (!r14) goto label_0x0c5e50;
    r15 = DYMsg(r14, @selector(integerValue));
    if (r15 != r4) goto label_0x0c5e50;
    r16 = hook_or_fn_0x0be06c(arg3, v0, r4);
    goto label_0x0c5e8c;

label_0x0c5e50: ;
    r17 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return arg1;

label_0x0c5e08: ;
label_0x0c5e8c: ;
label_0x0c5e9c: ;
    return (DYVal)DYVal();
}

// [0x0c5eb8..0x0c5f4c] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c5eb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x0c5f14;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(backgroundView));
    r3 = hook_or_fn_0x0bd5e4(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x0bf31c(r3, arg1, arg2, arg3);
    goto label_0x0c5f3c;
    if (!r4[0x28][0x8][0x18]) goto label_0x0c5f38;
    r5 = (r4[0x28][0x8][0x18])(arg1, r4[0x30], arg2, arg3);
    goto label_0x0c5f3c;

label_0x0c5f38: ;
    return 0;

label_0x0c5f14: ;
label_0x0c5f3c: ;
    return (DYVal)DYVal();
}

// [0x0c5f4c..0x0c5fe0] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c5f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x0c5fa8;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(backgroundView));
    r3 = hook_or_fn_0x0bd5e4(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x0bf29c(r3, arg1, arg2, arg3);
    goto label_0x0c5fd0;
    if (!r4[0x28][0x8][0x18]) goto label_0x0c5fcc;
    r5 = (r4[0x28][0x8][0x18])(arg1, r4[0x30], arg2, arg3);
    goto label_0x0c5fd0;

label_0x0c5fcc: ;
    return 0;

label_0x0c5fa8: ;
label_0x0c5fd0: ;
    return (DYVal)DYVal();
}

// [0x0c5fe0..0x0c6108] // Refs: TKKSProfileCoordinator, UIColor, UIImage
DYVal hook_or_fn_0x0c5fe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v2, v3, v4, v5;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c6020;
    r1 = (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);
    goto label_0x0c6024;

label_0x0c6020: ;

label_0x0c6024: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);
    if (!arg0[0x20]) goto label_0x0c60a8;
    r2 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x0c60a8;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(backgroundView));
    r6 = hook_or_fn_0x0bd5e4(r5, r2);
    if (r6 != 2) goto label_0x0c60b4;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x0c60d8;
    goto label_0x0c60f4;

label_0x0c60b4: ;
    r8 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r9 = DYMsg(0, @selector(imageWithTintColor:renderingMode:), r8, 1);
    return r9;

label_0x0c60a8: ;
label_0x0c60d8: ;
label_0x0c60f4: ;
    return (DYVal)DYVal();
}

// [0x0c6108..0x0c614c]
DYVal hook_or_fn_0x0c6108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c6140;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x0c6140: ;
    return arg1;
}

// [0x0c614c..0x0c6220] // Refs: NSNumber, TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c614c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, v30);
    if (!arg0[0x20]) goto label_0x0c61bc;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg2, @[@"selected"], 0);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r1);
    r3 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b2e8, r2, 1);
    goto label_0x0c61c0;

label_0x0c61bc: ;

label_0x0c61c0: ;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c61d4;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2);

label_0x0c61d4: ;
    if (!arg0[0x20]) goto label_0x0c6210;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(backgroundView));
    r6 = hook_or_fn_0x0bd5e4(r5);
    r7 = hook_or_fn_0x0be06c(arg1, 0, r6);
    return arg1;

label_0x0c6210: ;
    return (DYVal)DYVal();
}

// [0x0c6220..0x0c62d0] // Refs: NSNumber, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c6220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x0c6274;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r2 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b2e8, r1, 1);

label_0x0c6274: ;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c6288;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2);

label_0x0c6288: ;
    if (!arg0[0x20]) goto label_0x0c62c4;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(backgroundView));
    r5 = hook_or_fn_0x0bd5e4(r4);
    r6 = hook_or_fn_0x0be06c(arg1, arg2, r5);

label_0x0c62c4: ;
    return arg1;
}

// [0x0c62d0..0x0c6390] // Refs: NSNumber, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c62d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x0c632c;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg2);
    r2 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b2e8, r1, 1);

label_0x0c632c: ;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c6344;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x0c6344: ;
    if (!arg0[0x20]) goto label_0x0c6380;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(backgroundView));
    r5 = hook_or_fn_0x0bd5e4(r4);
    r6 = hook_or_fn_0x0be06c(arg1, arg2, r5);
    return arg1;

label_0x0c6380: ;
    return (DYVal)DYVal();
}

// [0x0c6390..0x0c6444] // Refs: TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c6390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c63b4;
    return (arg0[0x28][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x0c63b4: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);
    if (!arg0[0x20]) goto label_0x0c6438;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2e8);
    if (!r2) goto label_0x0c63fc;
    r3 = DYMsg(r2, @selector(boolValue));
    goto label_0x0c640c;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isSelected"], 0);
    r5 = DYMsg(r1, @selector(backgroundView));
    r6 = hook_or_fn_0x0bd5e4(r5, g_data_0x88b2e8, arg1, @[@"isSelected"]);
    r7 = hook_or_fn_0x0be06c(arg1, r4, r6, @[@"isSelected"]);

label_0x0c6438: ;
    return arg1;

label_0x0c63fc: ;
label_0x0c640c: ;
    return (DYVal)DYVal();
}

// [0x0c6444..0x0c6550] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSProfileGridCardHook, TKKSRuntime
DYVal hook_or_fn_0x0c6444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c6474;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x0c6538;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    if (!r4) goto label_0x0c6510;
    r5 = DYMsg(r1, @selector(isUnderUserHomeVC:), r4);
    if (!(r5 & 1)) goto label_0x0c6518;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(profileGlassEnabled));
    if (!r7) goto label_0x0c6524;
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(profilePurifyEnabled));
    r10 = DYMsg(r1, @selector(polishPostWorkCell:forcePrivatePill:purify:), arg2, 0, r9);
    goto label_0x0c6524;
    r11 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg2);
    if (r11) goto label_0x0c64c4;
    r12 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handlePostWorkCell:isHorizontal:), arg2, 0);

label_0x0c6524: ;
    r13 = DYMsg(objc_getClass("TKKSProfileGridCardHook"), @selector(didConfigureWorkCell:), arg2);
    return arg1;

label_0x0c6474: ;
label_0x0c64c4: ;
label_0x0c6510: ;
label_0x0c6518: ;
label_0x0c6538: ;
    return (DYVal)DYVal();
}

// [0x0c6550..0x0c6654] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, UIView
DYVal hook_or_fn_0x0c6550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c6580;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c6638;
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg2, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x0c663c;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    if (!r6) goto label_0x0c65f0;
    r7 = DYMsg(r1, @selector(isUnderUserHomeVC:), r6);
    if ((r7 & 1)) goto label_0x0c65f8;
    goto label_0x0c6638;
    r8 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg2);
    if (!r8) goto label_0x0c6634;

label_0x0c65f8: ;
    if (!(arg0[0x30] & 1)) goto label_0x0c6608;
    goto label_0x0c6624;

label_0x0c6608: ;
    r9 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(profilePurifyEnabled));

label_0x0c6624: ;
    r11 = hook_or_fn_0x0bd2a4(arg2, r10);
    goto label_0x0c6638;

label_0x0c6634: ;
    return arg1;

label_0x0c6580: ;
label_0x0c65f0: ;
label_0x0c6638: ;
label_0x0c663c: ;
    return (DYVal)DYVal();
}

// [0x0c6654..0x0c66d8] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c6654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c667c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c66c0;
    r4 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r4) goto label_0x0c66c4;
    r5 = hook_or_fn_0x0bd2a4(arg1, 1, arg1, arg3);
    goto label_0x0c66c4;
    return arg1;

label_0x0c667c: ;
label_0x0c66c0: ;
label_0x0c66c4: ;
    return (DYVal)DYVal();
}

// [0x0c66d8..0x0c6708]
DYVal hook_or_fn_0x0c66d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c66f4;
    return (arg0[0x28][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);

label_0x0c66f4: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);
    return arg1;
}

// [0x0c6708..0x0c6748]
DYVal hook_or_fn_0x0c6708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c6734;
    r1 = (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x0c6734: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);
    return arg1;
}

// [0x0c6748..0x0c6788]
DYVal hook_or_fn_0x0c6748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c6774;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x0c6774: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);
    return arg1;
}

// [0x0c6788..0x0c67d0]
DYVal hook_or_fn_0x0c6788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c67bc;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x0c67bc: ;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);
    return arg1;
}

// [0x0c67d0..0x0c688c] // Refs: TKKSConfig, UIColor
DYVal hook_or_fn_0x0c67d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0c6870;
    r3 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2b8, arg2, arg3);
    if (!r3) goto label_0x0c6874;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(arg1, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(arg1, @selector(layer));
    r9 = DYMsg(r8, @selector(setBackgroundColor:), r7);
    goto label_0x0c6880;
    if (!r6[0x20][0x8][0x18]) goto label_0x0c6880;
    return (r6[0x20][0x8][0x18])(arg1, r6[0x28], r7, arg3);

label_0x0c6880: ;
    return arg1;

label_0x0c6870: ;
label_0x0c6874: ;
    return (DYVal)DYVal();
}

// [0x0c688c..0x0c693c] // Refs: TKKSConfig, UIColor
DYVal hook_or_fn_0x0c688c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c6908;
    r3 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2b8, arg2, arg3);
    if (!r3) goto label_0x0c6910;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x0c690c;

label_0x0c6908: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c6928;
    r5 = (arg0[0x20][0x8][0x18])(arg1, @selector(setBackgroundColor:), arg2);
    return arg1;

label_0x0c690c: ;
label_0x0c6910: ;
label_0x0c6928: ;
    return (DYVal)DYVal();
}

// [0x0c693c..0x0c69e8] // Refs: TKKSConfig, UIView
DYVal hook_or_fn_0x0c693c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c69c4;
    r3 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    goto label_0x0c69d0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c69d0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);

label_0x0c69d0: ;
    return arg1;

label_0x0c69c4: ;
    return (DYVal)DYVal();
}

// [0x0c69e8..0x0c6db8] // Refs: NSArray, NSMutableArray, NSString, TKKSConfig
DYVal hook_or_fn_0x0c69e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x118, local_0x38, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(privateThumbCache));
    r3 = hook_or_fn_0x0c7ac4(arg1, r2, arg2, arg3);
    r4 = DYMsg(arg1, @selector(window));
    if (!r4) goto label_0x0c6a68;
    r5 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    goto label_0x0c6a6c;

label_0x0c6a68: ;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(profileGlassEnabled));
    if (!r7) goto label_0x0c6c54;
    if (!(1 & 1)) goto label_0x0c6c54;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg2, r9);
    if (!(r10 & 1)) goto label_0x0c6b38;
    r11 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe8), 16);
    if (!r11) goto label_0x0c6b30;

label_0x0c6ae4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0c6af4;
    r12 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x0c6af4: ;
    r13 = hook_or_fn_0x0c7bf8(v8[0]);
    r14 = DYMsg(r8, @selector(addObject:), r13);
    if ((0 + 1) < r11) goto label_0x0c6ae8;
    r15 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe8), 16);
    if (r15) goto label_0x0c6ae4;

label_0x0c6b38: ;
    r16 = DYMsg(r8, @selector(componentsJoinedByString:), @"|");
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld:%@");
    r18 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b308, @"%ld:%@");
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"photoViews"]);
    r20 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, arg1, @[@"photoViews"]);
    if (!(r21 & 1)) goto label_0x0c6c6c;
    r22 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x118, 16);
    if (!r22) goto label_0x0c6c80;

label_0x0c6bf8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0c6c08;
    r23 = DYCallSDK(objc_enumerationMutation, r19);
    r24 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r24);
    if (!(r25 & 1)) goto label_0x0c6c34;
    r26 = DYMsg((*DYVal(v8))[0], @selector(image));
    if (r26) goto label_0x0c6c74;
    if ((0 + 1) < r22) goto label_0x0c6bfc;
    r27 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x118, 16);
    if (r27) goto label_0x0c6bf8;
    goto label_0x0c6c78;
    if (!DYVal(0)[0x20][0x8][0x18]) goto label_0x0c6d94;
    r28 = (DYVal(0)[0x20][0x8][0x18])(arg1, DYVal(0)[0x28], arg2, r19);
    goto label_0x0c6d94;

label_0x0c6c6c: ;
    goto label_0x0c6c88;

label_0x0c6c74: ;

label_0x0c6c78: ;
    goto label_0x0c6c84;

label_0x0c6c80: ;
    r29 = DYMsg((0 + 1), @selector(length));
    if (!r29) goto label_0x0c6cd4;
    r30 = DYMsg((0 + 1), @selector(isEqualToString:), @selector(iconOnlyMode));
    if (!r30) goto label_0x0c6cd4;
    r31 = DYMsg(arg1, @selector(subviews));
    r32 = DYMsg(r31, @selector(count));
    if (!(((r32 != 0) ? 0 : (0 + 1)) & 1)) goto label_0x0c6cc8;
    if (!r32) goto label_0x0c6cd4;
    goto label_0x0c6d84;
    r33 = DYMsg(r8, @selector(count));
    if (!r33) goto label_0x0c6d84;

label_0x0c6cd4: ;
    r34 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b308, @selector(iconOnlyMode), 3);
    r35 = DYMsg(r8, @selector(copy));
    r36 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b310, r35, 3);
    r37 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x38);
    if (stack_chk_guard != arg3) goto label_0x0c6db4;
    return arg1;

label_0x0c6db4: ;

label_0x0c6a6c: ;
label_0x0c6ae8: ;
label_0x0c6b30: ;
label_0x0c6bfc: ;
label_0x0c6c08: ;
label_0x0c6c34: ;
label_0x0c6c54: ;
label_0x0c6c84: ;
label_0x0c6c88: ;
label_0x0c6cc8: ;
label_0x0c6d84: ;
label_0x0c6d94: ;
    return (DYVal)DYVal();
}

// [0x0c6db8..0x0c6f74] // Refs: TKKSConfig, TKKSGlassCardView, TKKSProfileCoordinator, UICollectionViewCell
DYVal hook_or_fn_0x0c6db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c6ddc;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), v30, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c6f60;
    r4 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r4) goto label_0x0c6f64;
    r5 = DYMsg(arg1, @selector(backgroundColor));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r5 == r6) goto label_0x0c6e68;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(arg1, @selector(setBackgroundColor:), r7);

label_0x0c6e68: ;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg(arg1, @selector(layer));
    r12 = DYMsg(r11, @selector(setBackgroundColor:), r10);
    r13 = DYMsg(r1, @selector(privateThumbCache));
    r14 = hook_or_fn_0x0c7ac4(arg1, r13, r10);
    r15 = DYMsg(arg1, @selector(superview));
    if (!r15) goto label_0x0c6f34;

label_0x0c6edc: ;
    if (0 >= 8) goto label_0x0c6f34;
    r16 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x0c6f00;
    r18 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r15, r18);
    if ((r19 & 1)) goto label_0x0c6f14;
    r20 = DYMsg(r1, @selector(clearNeutralLayerFillOnView:), r15);

label_0x0c6f14: ;
    r21 = DYMsg(r15, @selector(superview));
    if (r21) goto label_0x0c6edc;

label_0x0c6f34: ;
    if (!r15) goto label_0x0c6f5c;
    r22 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r23 = DYMsg(r22, @selector(profilePurifyEnabled));
    r24 = DYMsg(r1, @selector(polishPostWorkCell:forcePrivatePill:purify:), r15, 1, r23);
    return arg1;

label_0x0c6ddc: ;
label_0x0c6f00: ;
label_0x0c6f5c: ;
label_0x0c6f60: ;
label_0x0c6f64: ;
    return (DYVal)DYVal();
}

// [0x0c6f74..0x0c7054] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c6f74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c6f98;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c7044;
    r3 = DYMsg(arg1, @selector(window));
    if (!r3) goto label_0x0c7048;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(userHomeVC));
    r6 = DYMsg(r5, @selector(viewIfLoaded));
    if (!r6) goto label_0x0c7040;
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x0c703c;
    r8 = DYMsg(arg1, @selector(isDescendantOfView:), r6);
    if (!(r8 & 1)) goto label_0x0c703c;
    r9 = DYMsg(r4, @selector(isInsideTKKSManagedView:), arg1);
    if ((r9 & 1)) goto label_0x0c7040;
    r10 = DYMsg(r4, @selector(polishProfileTableView:), arg1);
    goto label_0x0c7040;

label_0x0c7048: ;
    return arg1;

label_0x0c6f98: ;
label_0x0c703c: ;
label_0x0c7040: ;
label_0x0c7044: ;
    return (DYVal)DYVal();
}

// [0x0c7054..0x0c7134] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c7054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c7078;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c7124;
    r3 = DYMsg(arg1, @selector(window));
    if (!r3) goto label_0x0c7128;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(userHomeVC));
    r6 = DYMsg(r5, @selector(viewIfLoaded));
    if (!r6) goto label_0x0c7120;
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x0c711c;
    r8 = DYMsg(arg1, @selector(isDescendantOfView:), r6);
    if (!(r8 & 1)) goto label_0x0c711c;
    r9 = DYMsg(r4, @selector(isInsideTKKSManagedView:), arg1);
    if ((r9 & 1)) goto label_0x0c7120;
    r10 = DYMsg(r4, @selector(polishProfileTableCell:isHeader:), arg1, 0);
    goto label_0x0c7120;

label_0x0c7128: ;
    return arg1;

label_0x0c7078: ;
label_0x0c711c: ;
label_0x0c7120: ;
label_0x0c7124: ;
    return (DYVal)DYVal();
}

// [0x0c7134..0x0c7214] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c7134(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c7158;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c7204;
    r3 = DYMsg(arg1, @selector(window));
    if (!r3) goto label_0x0c7208;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(userHomeVC));
    r6 = DYMsg(r5, @selector(viewIfLoaded));
    if (!r6) goto label_0x0c7200;
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x0c71fc;
    r8 = DYMsg(arg1, @selector(isDescendantOfView:), r6);
    if (!(r8 & 1)) goto label_0x0c71fc;
    r9 = DYMsg(r4, @selector(isInsideTKKSManagedView:), arg1);
    if ((r9 & 1)) goto label_0x0c7200;
    r10 = DYMsg(r4, @selector(polishProfileTableCell:isHeader:), arg1, 1);
    goto label_0x0c7200;

label_0x0c7208: ;
    return arg1;

label_0x0c7158: ;
label_0x0c71fc: ;
label_0x0c7200: ;
label_0x0c7204: ;
    return (DYVal)DYVal();
}

// [0x0c7214..0x0c774c] // Refs: NSNumber, TKKSConfig, TKKSProfileCoordinator, UICollectionReusableView
DYVal hook_or_fn_0x0c7214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal local_0x170, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c7250;
    r1 = (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), v30, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!(r3 & 1)) goto label_0x0c7498;
    r4 = DYMsg(arg1, @selector(window));
    if (!r4) goto label_0x0c74b0;
    r5 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(userHomeVC));
    r7 = DYMsg(r6, @selector(viewIfLoaded));
    if (!r7) goto label_0x0c74a4;
    r8 = DYMsg(r7, @selector(window));
    if (!r8) goto label_0x0c74a0;
    r9 = DYMsg(arg1, @selector(isDescendantOfView:), r7);
    if (!(r9 & 1)) goto label_0x0c74a0;
    r10 = DYMsg(r5, @selector(isInsideTKKSManagedView:), arg1);
    if ((r10 & 1)) goto label_0x0c74a4;
    r11 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r12 = DYMsg(arg1, @selector(backgroundColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r12 == r13) goto label_0x0c7350;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(arg1, @selector(setBackgroundColor:), r14);

label_0x0c7350: ;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r17 = DYMsg(r16, @selector(CGColor));
    r18 = DYMsg(arg1, @selector(layer));
    r19 = DYMsg(r18, @selector(setBackgroundColor:), r17);
    r20 = DYMsg(arg1, @selector(backgroundView));
    if (!r20) goto label_0x0c73fc;
    r21 = DYMsg(arg1, @selector(backgroundView));
    r22 = DYCallSDK(objc_setAssociatedObject, r21, g_data_0x88b2b0, kCFBooleanTrue, 1);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r24 = DYMsg(arg1, @selector(backgroundView));
    r25 = DYMsg(r24, @selector(setBackgroundColor:), r23);
    r26 = DYMsg(arg1, @selector(backgroundView));
    r27 = DYMsg(r26, @selector(setHidden:), 1);
    r28 = DYMsg(arg1, @selector(bounds));
    if (d2 <= 180) goto label_0x0c74c8;
    r29 = DYMsg(arg1, @selector(superview));
    if (!r29) goto label_0x0c7490;

label_0x0c7444: ;
    if (r29 > r7) goto label_0x0c74d4;
    r30 = DYMsg(r5, @selector(isInsideTKKSManagedView:), r29);
    if ((r30 & 1)) goto label_0x0c74d4;
    r31 = DYMsg(r5, @selector(isProtectedProfileMediaView:), r29);
    if ((r31 & 1)) goto label_0x0c74d4;
    r32 = DYMsg(r5, @selector(lockClearNeutralBgOnView:), r29);
    r33 = DYMsg(r29, @selector(superview));
    if (r33) goto label_0x0c7444;

label_0x0c7490: ;
    goto label_0x0c74d8;

label_0x0c7498: ;
    goto label_0x0c74ac;

label_0x0c74ac: ;
    if (stack_chk_guard != v8) goto label_0x0c7748;
    return arg1;
    r34 = DYMsg(r5, @selector(polishHorizontalFilterStripView:), arg1);
    goto label_0x0c74a4;

label_0x0c74d4: ;

label_0x0c74d8: ;
    r35 = DYMsg(arg1, @selector(subviews));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (!r36) goto label_0x0c75d8;

label_0x0c7514: ;

label_0x0c7518: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0c7528;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x0c7528: ;
    r38 = DYMsg(v8[0], @selector(class));
    r39 = DYCallSDK(NSStringFromClass, r38);
    r40 = DYMsg(r39, @selector(containsString:), @"AWEBaseListSectionBackgroundView");
    if ((r40 & 1)) goto label_0x0c7558;
    r41 = DYMsg(r39, @selector(containsString:), @"_UISystemBackgroundView");
    if (!r41) goto label_0x0c75b8;
    r42 = DYCallSDK(objc_setAssociatedObject, v8[0], g_data_0x88b2b0, kCFBooleanTrue, 1);
    r43 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r44 = DYMsg(v8[0], @selector(setBackgroundColor:), r43);
    r45 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(v8[0], @selector(layer));
    r48 = DYMsg(r47, @selector(setBackgroundColor:), r46);
    r49 = DYMsg(v8[0], @selector(setHidden:), 1);
    if ((0 + 1) < r36) goto label_0x0c7518;
    r50 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf0), 16);
    if (r50) goto label_0x0c7514;
    r51 = DYCallSDK(CACurrentMediaTime, r35, g_data_0x88b2b0, &local_0xb0, (v29 - 0xf0));
    r52 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2f8, &local_0xb0, (v29 - 0xf0));
    if (!r52) goto label_0x0c7620;
    r53 = DYMsg(r52, @selector(doubleValue));
    if ((d8 - d0) < 0.18) goto label_0x0c7738;

label_0x0c7620: ;
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r55 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b2f8, r54, 1);
    r56 = DYMsg(arg1, @selector(visibleCells));
    r57 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (!r57) goto label_0x0c76a4;

label_0x0c766c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0c767c;
    r58 = DYCallSDK(objc_enumerationMutation, r56);

label_0x0c767c: ;
    r59 = DYMsg(r5, @selector(polishDynamicProfileReusableView:), v8[0]);
    if ((0 + 1) < r57) goto label_0x0c7670;
    r60 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x170, 16);
    if (r60) goto label_0x0c766c;
    r61 = DYMsg(arg1, @selector(subviews));
    r62 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (!r62) goto label_0x0c7734;

label_0x0c76dc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0c76ec;
    r63 = DYCallSDK(objc_enumerationMutation, r61);

label_0x0c76ec: ;
    r64 = DYMsg(objc_getClass("UICollectionReusableView"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r64);
    if (!(r65 & 1)) goto label_0x0c771c;
    r66 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r66);
    if ((r67 & 1)) goto label_0x0c771c;
    r68 = DYMsg(r5, @selector(polishDynamicProfileReusableView:), v8[0]);
    if ((0 + 1) < r62) goto label_0x0c76e0;
    r69 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xf0, 16);
    if (r69) goto label_0x0c76dc;
    goto label_0x0c74a4;

label_0x0c7748: ;

label_0x0c7250: ;
label_0x0c73fc: ;
label_0x0c74a0: ;
label_0x0c74a4: ;
label_0x0c74b0: ;
label_0x0c74c8: ;
label_0x0c7558: ;
label_0x0c75b8: ;
label_0x0c75d8: ;
label_0x0c7670: ;
label_0x0c76a4: ;
label_0x0c76e0: ;
label_0x0c771c: ;
label_0x0c7734: ;
label_0x0c7738: ;
    return (DYVal)DYVal();
}

// [0x0c774c..0x0c782c] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c774c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c7770;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c781c;
    r3 = DYMsg(arg1, @selector(window));
    if (!r3) goto label_0x0c7820;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(userHomeVC));
    r6 = DYMsg(r5, @selector(viewIfLoaded));
    if (!r6) goto label_0x0c7818;
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x0c7814;
    r8 = DYMsg(arg1, @selector(isDescendantOfView:), r6);
    if (!(r8 & 1)) goto label_0x0c7814;
    r9 = DYMsg(r4, @selector(isInsideTKKSManagedView:), arg1);
    if ((r9 & 1)) goto label_0x0c7818;
    r10 = DYMsg(r4, @selector(polishDynamicProfileReusableView:), arg1);
    goto label_0x0c7818;

label_0x0c7820: ;
    return arg1;

label_0x0c7770: ;
label_0x0c7814: ;
label_0x0c7818: ;
label_0x0c781c: ;
    return (DYVal)DYVal();
}

// [0x0c782c..0x0c7924] // Refs: TKKSConfig, TKKSProfileCoordinator, UICollectionView, UITableView
DYVal hook_or_fn_0x0c782c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c7850;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x0c7918;
    r3 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x0c7918;
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(profileGlassEnabled));
    if (!r6) goto label_0x0c7914;
    r7 = DYMsg(arg1, @selector(window));
    if (!r7) goto label_0x0c7918;
    r8 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r9 = DYMsg(r8, @selector(userHomeVC));
    r10 = DYMsg(r9, @selector(viewIfLoaded));
    if (!r10) goto label_0x0c7910;
    r11 = DYMsg(r10, @selector(window));
    if (!r11) goto label_0x0c790c;
    r12 = DYMsg(arg1, @selector(isDescendantOfView:), r10);
    if (!(r12 & 1)) goto label_0x0c790c;
    r13 = DYMsg(r8, @selector(isInsideTKKSManagedView:), arg1);
    if ((r13 & 1)) goto label_0x0c7910;
    r14 = DYMsg(r8, @selector(polishDynamicProfileScrollView:), arg1);
    goto label_0x0c7910;

label_0x0c7918: ;
    return arg1;

label_0x0c7850: ;
label_0x0c790c: ;
label_0x0c7910: ;
label_0x0c7914: ;
    return (DYVal)DYVal();
}

// [0x0c7924..0x0c7a04] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0c7924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c7948;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c79f4;
    r3 = DYMsg(arg1, @selector(window));
    if (!r3) goto label_0x0c79f8;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(userHomeVC));
    r6 = DYMsg(r5, @selector(viewIfLoaded));
    if (!r6) goto label_0x0c79f0;
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x0c79ec;
    r8 = DYMsg(arg1, @selector(isDescendantOfView:), r6);
    if (!(r8 & 1)) goto label_0x0c79ec;
    r9 = DYMsg(r4, @selector(isInsideTKKSManagedView:), arg1);
    if ((r9 & 1)) goto label_0x0c79f0;
    r10 = DYMsg(r4, @selector(sweepProfileLynxOrDitoContainer:), arg1);
    goto label_0x0c79f0;

label_0x0c79f8: ;
    return arg1;

label_0x0c7948: ;
label_0x0c79ec: ;
label_0x0c79f0: ;
label_0x0c79f4: ;
    return (DYVal)DYVal();
}

// [0x0c7a04..0x0c7ac4] // Refs: TKKSProfileCoordinator, UIColor
DYVal hook_or_fn_0x0c7a04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x0c7a94;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2b0, arg2, arg3);
    if (!r1) goto label_0x0c7a98;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(isViewInMyProfileHome:), arg1);
    if (!r3) goto label_0x0c7a8c;
    r4 = DYMsg(r2, @selector(isNearWhiteOrLightGrayColor:forView:), arg2, arg1);
    if (!r4) goto label_0x0c7a8c;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x0c7a98;

label_0x0c7a94: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c7ab0;
    r6 = (arg0[0x20][0x8][0x18])(arg1, @selector(setBackgroundColor:), 0);
    return arg1;

label_0x0c7a8c: ;
label_0x0c7a98: ;
label_0x0c7ab0: ;
    return (DYVal)DYVal();
}

// [0x0c7ac4..0x0c7bf8] // Refs: NSArray, TKKSRuntime, UIImageView
DYVal hook_or_fn_0x0c7ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    if (!arg0) goto label_0x0c7be8;
    if (!arg1) goto label_0x0c7be8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, g_data_0x88b310, v30, arg3);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"photoViews"]);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3, arg0, @[@"photoViews"]);
    if (!(r4 & 1)) goto label_0x0c7be0;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r2, r5, arg0, @[@"photoViews"]);
    if (!(r6 & 1)) goto label_0x0c7be0;
    r7 = DYMsg(r1, @selector(count));
    r8 = DYMsg(r2, @selector(count));

label_0x0c7b60: ;
    if (((r7 < r8) ? DYVal(r7 ) : DYVal(r8)) == 0) goto label_0x0c7bdc;
    r9 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r10 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(r9, @selector(length));
    if (!r11) goto label_0x0c7bcc;
    r12 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r10, r12, 0);
    if (!(r13 & 1)) goto label_0x0c7bcc;
    r14 = DYMsg(r10, @selector(image));
    if (!r14) goto label_0x0c7bc8;
    r15 = DYMsg(arg1, @selector(setObject:forKey:), r14, r9);
    goto label_0x0c7b60;
    return arg0;

label_0x0c7bc8: ;
label_0x0c7bcc: ;
label_0x0c7bdc: ;
label_0x0c7be0: ;
label_0x0c7be8: ;
    return (DYVal)DYVal();
}

// [0x0c7bf8..0x0c7e1c] // Refs: NSArray, NSString, NSURL, TKKSRuntime
DYVal hook_or_fn_0x0c7bf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0c7c34;
    goto label_0x0c7c54;
    r3 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x0c7cb4;
    r5 = DYMsg(arg0, @selector(absoluteString));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x0c7ca0;
    r7 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r5);
    r8 = DYMsg(r7, @selector(path));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x0c7d24;
    r10 = DYMsg(r7, @selector(path));
    goto label_0x0c7da0;

label_0x0c7ca0: ;

label_0x0c7ca4: ;
    goto label_0x0c7db0;

label_0x0c7cb4: ;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg0, r11);
    if (!(r12 & 1)) goto label_0x0c7d44;
    r13 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r13) goto label_0x0c7d1c;

label_0x0c7cdc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0c7cec;
    r14 = DYCallSDK(objc_enumerationMutation, arg0);
    r15 = hook_or_fn_0x0c7bf8((*DYVal(v8))[0]);
    r16 = DYMsg(r15, @selector(length));
    if (r16) goto label_0x0c7dc8;
    if ((0 + 1) < r13) goto label_0x0c7ce0;
    r17 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x0c7cdc;

label_0x0c7d1c: ;
    goto label_0x0c7ca4;

label_0x0c7d24: ;
    r18 = DYMsg(r17, @selector(rangeOfString:), @"?");
    if (r18 != 9223372036854775807) goto label_0x0c7d90;
    goto label_0x0c7da4;

label_0x0c7d44: ;
    if (!arg0) goto label_0x0c7dd0;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"originURLList", @"URLList", @"urlList"]);
    r20 = DYMsg(r17[0xc48], @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20, arg0, @[@"originURLList", @"URLList", @"urlList"]);
    if (!(r21 & 1)) goto label_0x0c7dd8;
    r22 = hook_or_fn_0x0c7bf8(r19, r20, arg0, @[@"originURLList", @"URLList", @"urlList"]);
    goto label_0x0c7dac;
    r23 = DYMsg(r17, @selector(substringToIndex:), r19);

label_0x0c7da0: ;

label_0x0c7dac: ;
    if (stack_chk_guard != v8) goto label_0x0c7e18;
    return v0;

label_0x0c7dc8: ;
    goto label_0x0c7dac;

label_0x0c7dd0: ;
    goto label_0x0c7c54;

label_0x0c7dd8: ;
    r24 = DYMsg(v0[0xf60], @selector(safeStringFrom:selectors:), arg0, @[@"URI", @"uri", @"urlString", @"absoluteString"]);
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x0c7e08;
    goto label_0x0c7e0c;

label_0x0c7e08: ;
    goto label_0x0c7c54;

label_0x0c7e18: ;

label_0x0c7c34: ;
label_0x0c7c54: ;
label_0x0c7ce0: ;
label_0x0c7cec: ;
label_0x0c7d90: ;
label_0x0c7da4: ;
label_0x0c7db0: ;
label_0x0c7e0c: ;
    return (DYVal)DYVal();
}

// [0x0c7e1c..0x0c7fe0] // Refs: NSArray, TKKSRuntime, UIColor, UIImageView
DYVal hook_or_fn_0x0c7e1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    if (!arg0[0x40][0x8][0x18]) goto label_0x0c7e4c;
    r1 = (arg0[0x40][0x8][0x18])(arg0, v30, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0[0x20], @[@"photoViews"]);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg0[0x20], @[@"photoViews"]);
    if (!(r4 & 1)) goto label_0x0c7fd4;
    r5 = DYMsg(arg0[0x30], @selector(count));
    r6 = DYMsg(r2, @selector(count));

label_0x0c7e9c: ;
    if (((r5 < r6) ? DYVal(r5 ) : DYVal(r6)) == 0) goto label_0x0c7fd0;
    r7 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, 0);
    if (!(r9 & 1)) goto label_0x0c7f54;
    r10 = DYMsg(r7, @selector(image));
    if (!r10) goto label_0x0c7f60;

label_0x0c7eec: ;
    r11 = DYMsg(r7, @selector(backgroundColor));
    if (!r11) goto label_0x0c7f50;
    r12 = DYMsg(r7, @selector(backgroundColor));
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    if (r12 == r13) goto label_0x0c7f50;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r15 = DYMsg(r7, @selector(setBackgroundColor:), r14);
    goto label_0x0c7e9c;

label_0x0c7f60: ;
    r16 = DYMsg(arg0[0x30], @selector(objectAtIndexedSubscript:), (0 + 1));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x0c7eec;
    r18 = DYMsg(arg0[0x38], @selector(privateThumbCache));
    r19 = DYMsg(arg0[0x30], @selector(objectAtIndexedSubscript:), (0 + 1));
    r20 = DYMsg(r18, @selector(objectForKey:), r19);
    if (!r20) goto label_0x0c7ee8;
    r21 = DYMsg(r7, @selector(setImage:), r20);
    goto label_0x0c7ee8;

label_0x0c7fd0: ;

label_0x0c7fd4: ;
    return r2;

label_0x0c7e4c: ;
label_0x0c7ee8: ;
label_0x0c7f50: ;
label_0x0c7f54: ;
    return (DYVal)DYVal();
}

// [0x0c7fe0..0x0c8008]
DYVal hook_or_fn_0x0c7fe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28][0x8][0x18]) goto label_0x0c8004;
    return (arg0[0x28][0x8][0x18])(arg0[0x20], arg0[0x30], arg0[0x38], arg0[0x28][0x8][0x18]);

label_0x0c8004: ;
    return v0;
}

// [0x0c8008..0x0c8024]
DYVal hook_or_fn_0x0c8008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    return __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
}

// [0x0c8024..0x0c8334] // GlobalBlock struct @ 0x73cfa8 | Refs: NSMutableArray, TKKSConfig, TKKSProfileCoordinator, UIButton
DYVal __global_block_invoke_0x0c8024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x18, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v8;
    if (!arg1) goto label_0x0c8304;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c82fc;
    r4 = DYMsg(r2, @selector(isViewInMyProfileHome:), arg1);
    if (!r4) goto label_0x0c82fc;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg1);
    r6 = DYMsg(r5, @selector(count));
    if (0 >= r6) goto label_0x0c824c;
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(r7, @selector(class));
    r9 = DYCallSDK(NSStringFromClass, r8, arg1, 0, arg3);
    r10 = DYMsg(r9, @selector(containsString:), @"PrivateEntranceStackView");
    if (!(r10 & 1)) goto label_0x0c80f4;
    goto label_0x0c81d4;
    r11 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r7, r11, @"PrivateEntranceStackView", arg3);
    if (!(r12 & 1)) goto label_0x0c8130;
    r13 = DYMsg(r7, @selector(text));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x0c8170;
    r15 = DYMsg(r7, @selector(text));
    goto label_0x0c8168;
    r16 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r7, r16, @"PrivateEntranceStackView", arg3);
    if (!(r17 & 1)) goto label_0x0c81d4;
    r18 = DYMsg(r7, @selector(currentTitle));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x0c8184;
    r20 = DYMsg(r7, @selector(currentTitle));

label_0x0c8168: ;
    goto label_0x0c81a8;

label_0x0c8170: ;
    r21 = DYMsg(r7, @selector(attributedText));
    goto label_0x0c8194;

label_0x0c8184: ;
    r22 = DYMsg(r7, @selector(currentAttributedTitle));

label_0x0c8194: ;
    r23 = DYMsg(v0, @selector(string));
    r24 = DYMsg(r23, @selector(containsString:), @"私密作品");
    r25 = DYMsg(r23, @selector(containsString:), @"合集管理");
    if ((r25 & 1)) goto label_0x0c81c4;
    r26 = DYMsg(r23, @selector(containsString:), @"创建合集");
    if (!r26) goto label_0x0c81cc;

label_0x0c81c4: ;
    r27 = DYMsg(r5, @selector(count));
    if (r27 > 47) goto label_0x0c8240;
    r28 = DYMsg(r7, @selector(subviews));
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r29) goto label_0x0c823c;

label_0x0c8208: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x0c8218;
    r30 = DYCallSDK(objc_enumerationMutation, r28);

label_0x0c8218: ;
    r31 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r29) goto label_0x0c820c;
    r32 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r32) goto label_0x0c8208;

label_0x0c8240: ;
    goto label_0x0c80ac;

label_0x0c824c: ;
    if (!(1 & 1)) goto label_0x0c82e0;
    r33 = DYMsg(r32, @selector(backgroundView));
    r34 = hook_or_fn_0x0bd5e4(r33);
    r35 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x18);
    goto label_0x0c82f4;

label_0x0c82e0: ;
    r36 = DYMsg(1, @selector(profilePurifyEnabled));
    if (!r36) goto label_0x0c8318;
    r37 = hook_or_fn_0x0bd2a4(arg1, 1);
    if (stack_chk_guard != v8) goto label_0x0c8330;
    return arg1;

label_0x0c8318: ;
    r38 = DYMsg(1, @selector(profilePurifyEnabled));
    if ((r38 & 1)) goto label_0x0c825c;
    r39 = hook_or_fn_0x0bd2a4(arg1, 0);
    goto label_0x0c825c;

label_0x0c8330: ;

label_0x0c80ac: ;
label_0x0c80f4: ;
label_0x0c8130: ;
label_0x0c81a8: ;
label_0x0c81cc: ;
label_0x0c81d4: ;
label_0x0c820c: ;
label_0x0c823c: ;
label_0x0c825c: ;
label_0x0c82f4: ;
label_0x0c82fc: ;
label_0x0c8304: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSProfileHook

@implementation TKKSProfileHook

// [0x0c16a0..0x0c1704]
+ (void)installHooks {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(hookProfileShortcutCards));
    r2 = DYMsg(self, @selector(hookUserHomeVC));
    r3 = DYMsg(self, @selector(hookHeaderContainerVC));
    r4 = DYMsg(self, @selector(hookTabContainerVCs));
    r5 = DYMsg(self, @selector(hookSegmentView));
    r6 = DYMsg(self, @selector(hookNavItemControllers));
    r7 = DYMsg(self, @selector(hookSocialStatisticComponents));
    r8 = DYMsg(self, @selector(hookAvatarStoryPublishController));
    r9 = DYMsg(self, @selector(hookPostWorkVC));
    DYMsg(self, @selector(hookProfileSubtabBackgrounds));
    return;
}

// [0x0c1704..0x0c1814]
+ (void)hookProfileSubtabBackgrounds {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x30, local_0x50, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"AWEBaseListSectionBackgroundView", @"AWERLPageScrollView", @"AWETabContainerSectionCell", @"AWETabContentItemContainerCell", @"AWEMusicianLunaTrackCell", @"AWESelectMusicTableViewCell", @"AWESelectMusicSectionHeader", @"AWEOriginalSoundTrackMusicListHeader"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r1) goto label_0x0c17f0;

label_0x0c1760: ;
    if (@selector(instances) == (*stack_chk_guard)) goto label_0x0c1780;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"AWEBaseListSectionBackgroundView", @"AWERLPageScrollView", @"AWETabContainerSectionCell", @"AWETabContentItemContainerCell", @"AWEMusicianLunaTrackCell", @"AWESelectMusicTableViewCell", @"AWESelectMusicSectionHeader", @"AWEOriginalSoundTrackMusicListHeader"]);

label_0x0c1780: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0c17d0;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(layoutSubviews), &local_0x0);
    *(NSConcreteStackBlock + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(layoutSubviews));
    if ((0 + 1) < r1) goto label_0x0c176c;
    r5 = DYMsg(@[@"AWEBaseListSectionBackgroundView", @"AWERLPageScrollView", @"AWETabContainerSectionCell", @"AWETabContentItemContainerCell", @"AWEMusicianLunaTrackCell", @"AWESelectMusicTableViewCell", @"AWESelectMusicSectionHeader", @"AWEOriginalSoundTrackMusicListHeader"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r5) goto label_0x0c1760;
    if (stack_chk_guard != NSConcreteStackBlock) goto label_0x0c1800;
    return;

label_0x0c1800: ;
    r6 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x0c1810;
    r7 = __Unwind_Resume(r6, 8);

label_0x0c176c: ;
label_0x0c17d0: ;
label_0x0c17f0: ;
label_0x0c1810: ;
    return;
}

// [0x0c1814..0x0c1914]
+ (void)hookAvatarStoryPublishController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x30, local_0x50;
    DYVal v0, v29;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileAvatarStoryPublishController")) goto label_0x0c18f4;
    r1 = DYCallSDK(NSSelectorFromString, @"updateUIWithContainerView:anchorView:");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileAvatarStoryPublishController"), r1, &local_0x50);
    *((v29 - 0x60) + 0x18) = r2;
    r3 = DYCallSDK(NSSelectorFromString, @"canShow", DYCallSDK(NSClassFromString, @"AWEProfileAvatarStoryPublishController"), r1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileAvatarStoryPublishController"), r3, &local_0x0);
    *(&local_0x30 + 0x18) = r4;
    r5 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWEProfileAvatarStoryPublishController"), r3);
    r6 = __Block_object_dispose((v29 - 0x60), 8, DYCallSDK(NSClassFromString, @"AWEProfileAvatarStoryPublishController"), r3);

label_0x0c18f4: ;
    return;
    r7 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x0c190c;
    goto label_0x0c1908;

label_0x0c1908: ;
    r8 = __Block_object_dispose((v29 - 0x60), 8);
    r9 = __Unwind_Resume(v0, 8);

label_0x0c190c: ;
    return;
}

// [0x0c1914..0x0c1ab0]
+ (void)hookProfileShortcutCards {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x30, local_0x50, local_0x80, local_0xa0;
    DYVal v0, v29;
    r1 = DYCallSDK(NSSelectorFromString, @"configDelegate:");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileExtensionAreaFindMoreCardController"), r1, &local_0xa0);
    *((v29 - 0x70) + 0x18) = r2;
    r3 = DYCallSDK(NSSelectorFromString, @"configWithHeaderContext:extraInfoDict:", DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaFindMoreCardController"), r1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileExtensionAreaContainer_New"), r3, &local_0x50);
    *(&local_0x80 + 0x18) = r4;
    r5 = DYCallSDK(NSSelectorFromString, @"updateWithHeaderContext:", DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaContainer_New"), r3);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileExtensionAreaKMPHost"), r5, &local_0x0);
    *(&local_0x30 + 0x18) = r6;
    r7 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaKMPHost"), r5);
    r8 = __Block_object_dispose(&local_0x80, 8, DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaKMPHost"), r5);
    r9 = __Block_object_dispose((v29 - 0x70), 8, DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaKMPHost"), r5);
    return;
    r10 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWEProfileExtensionAreaKMPHost"), r5);
    goto label_0x0c1a94;
    goto label_0x0c1a90;
    goto label_0x0c1a90;

label_0x0c1a90: ;
    r11 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x0c1aa8;
    goto label_0x0c1aa4;
    goto label_0x0c1aa4;

label_0x0c1aa4: ;
    r12 = __Block_object_dispose((v29 - 0x70), 8);
    r13 = __Unwind_Resume(v0, 8);

label_0x0c1a94: ;
label_0x0c1aa8: ;
    return;
}

// [0x0c1ab0..0x0c2130]
+ (void)hookUserHomeVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x100, local_0x128, local_0x148, local_0x170, local_0x190, local_0x1b8, local_0x1d8, local_0x200, local_0x220, local_0x260, local_0x288, local_0x2a8;
    DYVal local_0x2d8, local_0x2f8, local_0x30, local_0x320, local_0x340, local_0x368, local_0x388, local_0x3b0, local_0x58, local_0x88, local_0xb8, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEUserHomeViewControllerV2"]);
    if (!r1) goto label_0x0c2058;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLoad), &local_0x388);
    *(&local_0x3b0 + 0x18) = r2;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewWillAppear:), &local_0x340);
    *(&local_0x368 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidAppear:), &local_0x2f8);
    *(&local_0x320 + 0x18) = r4;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewWillDisappear:), &local_0x2a8);
    *(&local_0x2d8 + 0x18) = r5;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLayoutSubviews), &local_0x260);
    *(&local_0x288 + 0x18) = r6;
    r7 = DYMsg(@[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, (v29 - 0xf0), 16);
    if (!r7) goto label_0x0c1f08;

label_0x0c1d04: ;

label_0x0c1d08: ;
    if ((*DYVal(v8)) == (*&local_0x288)) goto label_0x0c1d20;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"]);

label_0x0c1d20: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0c1ee4;
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(viewDidLoad), &local_0x1d8);
    *(&local_0x200 + 0x18) = r9;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(viewWillAppear:), &local_0x190);
    g_data_0x7429b8 = r10;
    r11 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(viewDidAppear:), &local_0x148);
    g_data_0x7429b8 = r11;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(viewWillDisappear:), &local_0x100);
    g_data_0x7429b8 = r12;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(viewDidLayoutSubviews), &local_0xb8);
    g_data_0x73daa0 = r13;
    r14 = __Block_object_dispose(&local_0xe0, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(viewDidLayoutSubviews));
    r15 = __Block_object_dispose(&local_0x128, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(viewDidLayoutSubviews));
    r16 = __Block_object_dispose(&local_0x170, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(viewDidLayoutSubviews));
    r17 = __Block_object_dispose(&local_0x1b8, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(viewDidLayoutSubviews));
    r18 = __Block_object_dispose(&local_0x200, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(viewDidLayoutSubviews));
    if ((0 + 1) < r7) goto label_0x0c1d08;
    r19 = DYMsg(@[@"AWEUserDetailViewControllerV2", @"AWEUserDetailViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x220, (v29 - 0xf0), 16);
    if (r19) goto label_0x0c1d04;

label_0x0c1f08: ;
    r20 = DYCallSDK(NSSelectorFromString, @"didFinishUpdateCurrentFullUserForReason:");
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r20, &local_0x88);
    *(&local_0x200 + 0x18) = r21;
    r22 = DYCallSDK(NSSelectorFromString, @"refreshTabView", r1, r20);
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r22, &local_0x58);
    *(&local_0x1b8 + 0x18) = r23;
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(preferredStatusBarStyle), &local_0x30);
    g_data_0x85e018 = r24;
    r25 = __Block_object_dispose(&local_0x170, 8, r1, @selector(preferredStatusBarStyle));
    r26 = __Block_object_dispose(&local_0x1b8, 8, r1, @selector(preferredStatusBarStyle));
    r27 = __Block_object_dispose(&local_0x200, 8, r1, @selector(preferredStatusBarStyle));
    r28 = __Block_object_dispose(&local_0x288, 8, r1, @selector(preferredStatusBarStyle));
    r29 = __Block_object_dispose(&local_0x2d8, 8, r1, @selector(preferredStatusBarStyle));
    r30 = __Block_object_dispose(&local_0x320, 8, r1, @selector(preferredStatusBarStyle));
    r31 = __Block_object_dispose(&local_0x368, 8, r1, @selector(preferredStatusBarStyle));
    r32 = __Block_object_dispose(&local_0x3b0, 8, r1, @selector(preferredStatusBarStyle));
    if (stack_chk_guard != 0x85e000) goto label_0x0c2078;
    return;

label_0x0c2058: ;
    if (stack_chk_guard != v8) goto label_0x0c2078;
    DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileWarn] objc_getClass("AWEUserHomeViewControllerV2") not found");
    return;

label_0x0c2078: ;
    goto label_0x0c20c8;
    goto label_0x0c20c0;
    goto label_0x0c20f8;
    goto label_0x0c20f8;
    goto label_0x0c2104;
    goto label_0x0c2104;
    goto label_0x0c2104;
    goto label_0x0c2110;
    goto label_0x0c2114;
    goto label_0x0c2118;
    goto label_0x0c2120;
    goto label_0x0c2104;
    goto label_0x0c2104;

label_0x0c20c0: ;
    goto label_0x0c20ec;

label_0x0c20c8: ;
    goto label_0x0c20e4;
    goto label_0x0c20e0;
    r33 = __Block_object_dispose(&local_0xe0, 8);
    r34 = __Block_object_dispose(&local_0x128, 8);

label_0x0c20e4: ;
    r35 = __Block_object_dispose(&local_0x170, 8);

label_0x0c20ec: ;
    r36 = __Block_object_dispose(&local_0x1b8, 8);
    goto label_0x0c20fc;

label_0x0c20f8: ;
    r37 = __Block_object_dispose(&local_0x200, 8);
    goto label_0x0c2108;

label_0x0c2104: ;

label_0x0c2108: ;
    r38 = __Block_object_dispose(&local_0x288, 8);
    r39 = __Block_object_dispose(&local_0x2d8, 8);
    r40 = __Block_object_dispose(&local_0x320, 8);

label_0x0c2118: ;
    r41 = __Block_object_dispose(&local_0x368, 8);
    r42 = __Block_object_dispose(&local_0x3b0, 8);
    goto label_0x0c212c;
    r43 = __Unwind_Resume(r42, 8);

label_0x0c1ee4: ;
label_0x0c20e0: ;
label_0x0c20fc: ;
label_0x0c2110: ;
label_0x0c2114: ;
label_0x0c2120: ;
label_0x0c212c: ;
    return;
}

// [0x0c2130..0x0c24d4]
+ (void)hookHeaderContainerVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x128, local_0x148, local_0x178, local_0x198, local_0x38, local_0x58, local_0x8, local_0x88, local_0xa8, local_0xd8, local_0xf8;
    DYVal v0, v29;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEProfileHeaderContainerViewController"]);
    if (!r1) goto label_0x0c2428;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLoad), (v29 - 0x98));
    *((v29 - 0x70) + 0x18) = r2;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewWillAppear:), (v29 - 0xe0));
    *((v29 - 0xb8) + 0x18) = r3;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLayoutSubviews), &local_0x198);
    *((v29 - 0x100) + 0x18) = r4;
    r5 = DYCallSDK(NSSelectorFromString, @"refreshAlphaForHeaderView:", r1, @selector(viewDidLayoutSubviews));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r5, &local_0x148);
    *(&local_0x178 + 0x18) = r6;
    r7 = DYCallSDK(NSSelectorFromString, @"configWithUser:isLogSent:useCache:", r1, r5);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r7, &local_0xf8);
    *(&local_0x128 + 0x18) = r8;
    r9 = DYCallSDK(NSSelectorFromString, @"headerViewHeight", r1, r7);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r9, &local_0xa8);
    *(&local_0xd8 + 0x18) = r10;
    r11 = DYCallSDK(NSSelectorFromString, @"heightOfListView", r1, r9);
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r11, &local_0x58);
    *(&local_0x88 + 0x18) = r12;
    r13 = DYCallSDK(NSSelectorFromString, @"refreshHeaderFrame:", r1, r11);
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r13, &local_0x8);
    *(&local_0x38 + 0x18) = r14;
    r15 = __Block_object_dispose(&local_0x38, 8, r1, r13);
    r16 = __Block_object_dispose(&local_0x88, 8, r1, r13);
    r17 = __Block_object_dispose(&local_0xd8, 8, r1, r13);
    r18 = __Block_object_dispose(&local_0x128, 8, r1, r13);
    r19 = __Block_object_dispose(&local_0x178, 8, r1, r13);
    r20 = __Block_object_dispose((v29 - 0x100), 8, r1, r13);
    r21 = __Block_object_dispose((v29 - 0xb8), 8, r1, r13);
    r22 = __Block_object_dispose((v29 - 0x70), 8, r1, r13);
    return;

label_0x0c2428: ;
    DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[ProfileWarn] objc_getClass("AWEProfileHeaderContainerViewController") not found");
    return;
    r23 = __Block_object_dispose(&local_0x38, 8, @"[ProfileWarn] objc_getClass("AWEProfileHeaderContainerViewController") not found");
    goto label_0x0c2464;
    goto label_0x0c2460;

label_0x0c2460: ;

label_0x0c2464: ;
    r24 = __Block_object_dispose(&local_0x88, 8);
    goto label_0x0c2478;
    goto label_0x0c2474;

label_0x0c2474: ;

label_0x0c2478: ;
    r25 = __Block_object_dispose(&local_0xd8, 8);
    goto label_0x0c248c;
    goto label_0x0c2488;

label_0x0c2488: ;
    r26 = __Block_object_dispose(&local_0x128, 8);
    goto label_0x0c249c;
    goto label_0x0c2498;

label_0x0c2498: ;

label_0x0c249c: ;
    r27 = __Block_object_dispose(&local_0x178, 8);

label_0x0c24a4: ;
    r28 = __Block_object_dispose((v29 - 0x100), 8);
    r29 = __Block_object_dispose((v29 - 0xb8), 8);
    r30 = __Block_object_dispose((v29 - 0x70), 8);
    r31 = __Unwind_Resume(v0, 8);
    goto label_0x0c24bc;

label_0x0c24bc: ;
    goto label_0x0c24a4;
    goto label_0x0c24ac;
    goto label_0x0c24b0;

label_0x0c248c: ;
label_0x0c24ac: ;
label_0x0c24b0: ;
    return;
}

// [0x0c24d4..0x0c282c]
+ (void)hookTabContainerVCs {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x100, local_0x120, local_0x150, local_0x170, local_0x1a0, local_0x30, local_0x60, local_0x80, local_0xb0, local_0xd0;
    DYVal v0, v29;
    if (!DYCallSDK(NSClassFromString, @"AWERLTabListViewController")) goto label_0x0c2744;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLTabListViewController"), @selector(viewDidLoad), (v29 - 0xa8));
    *((v29 - 0x80) + 0x18) = r1;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLTabListViewController"), @selector(viewWillAppear:), (v29 - 0xf0));
    *((v29 - 0xc8) + 0x18) = r2;
    r3 = DYCallSDK(NSSelectorFromString, @"pageViewController:didAddViewController:atIndex:", DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), @selector(viewWillAppear:));
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLTabListViewController"), r3, &local_0x170);
    *(&local_0x1a0 + 0x18) = r4;
    r5 = DYCallSDK(NSSelectorFromString, @"pageViewController:willScrollToIndex:", DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r3);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLTabListViewController"), r5, &local_0x120);
    *(&local_0x150 + 0x18) = r6;
    r7 = DYCallSDK(NSSelectorFromString, @"onViewControllerDidScroll:scrollView:", DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r5);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLTabListViewController"), r7, &local_0xd0);
    *(&local_0x100 + 0x18) = r8;
    r9 = DYCallSDK(NSSelectorFromString, @"onViewControllerDidScroll:contentOffset:", DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r7);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLTabListViewController"), r9, &local_0x80);
    *(&local_0xb0 + 0x18) = r10;
    r11 = DYCallSDK(NSSelectorFromString, @"pageViewController:didScrollToIndex:", DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r9);
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLTabListViewController"), r11, &local_0x30);
    *(&local_0x60 + 0x18) = r12;
    r13 = __Block_object_dispose(&local_0x60, 8, DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r11);
    r14 = __Block_object_dispose(&local_0xb0, 8, DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r11);
    r15 = __Block_object_dispose(&local_0x100, 8, DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r11);
    r16 = __Block_object_dispose(&local_0x150, 8, DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r11);
    r17 = __Block_object_dispose(&local_0x1a0, 8, DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r11);
    r18 = __Block_object_dispose((v29 - 0xc8), 8, DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r11);
    r19 = __Block_object_dispose((v29 - 0x80), 8, DYCallSDK(NSClassFromString, @"AWERLTabListViewController"), r11);

label_0x0c2744: ;
    if (!DYCallSDK(NSClassFromString, @"AWERLPageViewController")) goto label_0x0c27b0;
    r20 = DYCallSDK(NSSelectorFromString, @"__notifyWillAppear:animated:byContainer:");
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWERLPageViewController"), r20, &local_0x0);
    *((v29 - 0x80) + 0x18) = r21;
    r22 = __Block_object_dispose((v29 - 0x80), 8, DYCallSDK(NSClassFromString, @"AWERLPageViewController"), r20);

label_0x0c27b0: ;
    return;
    r23 = __Block_object_dispose(&local_0x60, 8);
    goto label_0x0c27d0;
    goto label_0x0c27cc;

label_0x0c27cc: ;
    r24 = __Block_object_dispose(&local_0xb0, 8);
    goto label_0x0c27e4;
    goto label_0x0c27e0;
    goto label_0x0c2824;

label_0x0c27e0: ;
    r25 = __Block_object_dispose(&local_0x100, 8);
    goto label_0x0c27f4;
    goto label_0x0c27f0;

label_0x0c27f0: ;
    r26 = __Block_object_dispose(&local_0x150, 8);
    goto label_0x0c2804;
    goto label_0x0c2800;

label_0x0c2800: ;
    r27 = __Block_object_dispose(&local_0x1a0, 8);

label_0x0c2808: ;
    r28 = __Block_object_dispose((v29 - 0xc8), 8);
    r29 = __Block_object_dispose((v29 - 0x80), 8);
    r30 = __Unwind_Resume(v0, 8);
    goto label_0x0c281c;

label_0x0c281c: ;
    goto label_0x0c2808;

label_0x0c2824: ;
    goto label_0x0c2810;

label_0x0c27d0: ;
label_0x0c27e4: ;
label_0x0c27f4: ;
label_0x0c2804: ;
label_0x0c2810: ;
    return;
}

// [0x0c282c..0x0c2a74]
+ (void)hookSegmentView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x30, local_0x50, local_0x78, local_0x8, local_0x98, local_0xc0, local_0xe0;
    DYVal v0, v29;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWERLSegmentView"]);
    if (!r1) goto label_0x0c2a1c;
    r2 = DYCallSDK(NSSelectorFromString, @"setSelectedIndex:animated:", @[@"AWERLSegmentView"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r2, (v29 - 0xa0));
    *((v29 - 0x70) + 0x18) = r3;
    r4 = DYCallSDK(NSSelectorFromString, @"setSelectedIndex:", r1, r2);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r4, &local_0xe0);
    *((v29 - 0xc0) + 0x18) = r5;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(layoutSubviews), &local_0x98);
    *(&local_0xc0 + 0x18) = r6;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(setHidden:), &local_0x50);
    *(&local_0x78 + 0x18) = r7;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(setAlpha:), &local_0x8);
    *(&local_0x30 + 0x18) = r8;
    r9 = __Block_object_dispose(&local_0x30, 8, r1, @selector(setAlpha:));
    r10 = __Block_object_dispose(&local_0x78, 8, r1, @selector(setAlpha:));
    r11 = __Block_object_dispose(&local_0xc0, 8, r1, @selector(setAlpha:));
    r12 = __Block_object_dispose((v29 - 0xc0), 8, r1, @selector(setAlpha:));
    r13 = __Block_object_dispose((v29 - 0x70), 8, r1, @selector(setAlpha:));

label_0x0c2a1c: ;
    return;
    r14 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x0c2a44;
    r15 = __Block_object_dispose(&local_0x78, 8);
    goto label_0x0c2a50;
    r16 = __Block_object_dispose(&local_0xc0, 8);
    goto label_0x0c2a5c;
    r17 = __Block_object_dispose((v29 - 0xc0), 8);
    goto label_0x0c2a6c;
    goto label_0x0c2a68;

label_0x0c2a68: ;
    r18 = __Block_object_dispose((v29 - 0x70), 8);
    r19 = __Unwind_Resume(v0, 8);

label_0x0c2a44: ;
label_0x0c2a50: ;
label_0x0c2a5c: ;
label_0x0c2a6c: ;
    return;
}

// [0x0c2a74..0x0c32e0]
+ (void)hookNavItemControllers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x0, local_0x100, local_0x128, local_0x150, local_0x180, local_0x1b0, local_0x1e0, local_0x210, local_0x240, local_0x270, local_0x28, local_0x2a0;
    DYVal local_0x2d0, local_0x300, local_0x320, local_0x350, local_0x380, local_0x3b0, local_0x3d0, local_0x400, local_0x420, local_0x50, local_0x98, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYCallSDK(NSSelectorFromString, @"navigationItemView");
    r2 = DYCallSDK(NSSelectorFromString, @"updateWithProfileUser:");
    if (!DYCallSDK(NSClassFromString, @"AWEProfileNaviAddFriendItemController")) goto label_0x0c2b6c;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNaviAddFriendItemController"), r1, &local_0x3d0);
    *(&local_0x400 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNaviAddFriendItemController"), r2, &local_0x380);
    *(&local_0x3b0 + 0x18) = r4;
    r5 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEProfileNaviAddFriendItemController"), r2);
    r6 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, @"AWEProfileNaviAddFriendItemController"), r2);

label_0x0c2b6c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileNavVisitorItemController")) goto label_0x0c2c90;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavVisitorItemController"), r1, &local_0x350);
    *(&local_0x400 + 0x18) = r7;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavVisitorItemController"), r2, &local_0x320);
    *(&local_0x3b0 + 0x18) = r8;
    r9 = DYCallSDK(NSSelectorFromString, @"updateVisitorButtonNumber", DYCallSDK(NSClassFromString, @"AWEProfileNavVisitorItemController"), r2);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavVisitorItemController"), r9, &local_0x2d0);
    *(&local_0x300 + 0x18) = r10;
    r11 = __Block_object_dispose(&local_0x300, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavVisitorItemController"), r9);
    r12 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavVisitorItemController"), r9);
    r13 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavVisitorItemController"), r9);

label_0x0c2c90: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileNavSearchItemController")) goto label_0x0c2d40;
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavSearchItemController"), r1, &local_0x2a0);
    *(&local_0x400 + 0x18) = r14;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavSearchItemController"), r2, &local_0x270);
    *(&local_0x3b0 + 0x18) = r15;
    r16 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavSearchItemController"), r2);
    r17 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavSearchItemController"), r2);

label_0x0c2d40: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileNavMoreFuncItemController")) goto label_0x0c2de8;
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavMoreFuncItemController"), r1, &local_0x240);
    *(&local_0x400 + 0x18) = r18;
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavMoreFuncItemController"), r2, &local_0x210);
    *(&local_0x3b0 + 0x18) = r19;
    r20 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavMoreFuncItemController"), r2);
    r21 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavMoreFuncItemController"), r2);

label_0x0c2de8: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileSideBarComponent")) goto label_0x0c2ea0;
    r22 = DYCallSDK(NSSelectorFromString, @"viewWillAppear");
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileSideBarComponent"), r22, &local_0x1e0);
    *(&local_0x400 + 0x18) = r23;
    r24 = DYCallSDK(NSSelectorFromString, @"onInit", DYCallSDK(NSClassFromString, @"AWEProfileSideBarComponent"), r22);
    r25 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileSideBarComponent"), r24, &local_0x1b0);
    *(&local_0x3b0 + 0x18) = r25;
    r26 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEProfileSideBarComponent"), r24);
    r27 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, @"AWEProfileSideBarComponent"), r24);

label_0x0c2ea0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEHPProfileSideBarEntranceViewAbilityImpl")) goto label_0x0c2f5c;
    r28 = DYCallSDK(NSSelectorFromString, @"addLeftSideBarEntranceView:completion:");
    r29 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEHPProfileSideBarEntranceViewAbilityImpl"), r28, &local_0x180);
    *(&local_0x400 + 0x18) = r29;
    r30 = DYCallSDK(NSSelectorFromString, @"sideBarStatus", DYCallSDK(NSClassFromString, @"AWEHPProfileSideBarEntranceViewAbilityImpl"), r28);
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEHPProfileSideBarEntranceViewAbilityImpl"), r30, &local_0x150);
    *(&local_0x3b0 + 0x18) = r31;
    r32 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEHPProfileSideBarEntranceViewAbilityImpl"), r30);
    r33 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, @"AWEHPProfileSideBarEntranceViewAbilityImpl"), r30);

label_0x0c2f5c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileNavigationContainerView")) goto label_0x0c3018;
    r34 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavigationContainerView"), @selector(layoutSubviews), &local_0x128);
    *(&local_0x400 + 0x18) = r34;
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileNavigationContainerView"), @selector(didAddSubview:), &local_0x100);
    *(&local_0x3b0 + 0x18) = r35;
    r36 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavigationContainerView"), @selector(didAddSubview:));
    r37 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, @"AWEProfileNavigationContainerView"), @selector(didAddSubview:));
    r38 = DYMsg(@[@"AWELeftSideBarEntranceView", @"AWEUserHomeMoreButton"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (!r38) goto label_0x0c30ec;

label_0x0c3060: ;

label_0x0c306c: ;
    if ((*DYVal(v8)) == (*&local_0x3b0)) goto label_0x0c307c;
    r39 = DYCallSDK(objc_enumerationMutation, @[@"AWELeftSideBarEntranceView", @"AWEUserHomeMoreButton"]);

label_0x0c307c: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0c30d4;
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(setAlpha:), &local_0x98);
    *(&local_0x400 + 0x18) = r40;
    r41 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(setAlpha:));
    if ((0 + 1) < r38) goto label_0x0c306c;
    r42 = DYMsg(@[@"AWELeftSideBarEntranceView", @"AWEUserHomeMoreButton"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xf0), 16);
    if (r42) goto label_0x0c3060;
    r43 = DYMsg(@[@"AWEProfileNavigationButton", @"AWEUserHomeVisitorButton", @"AWEUserHomeVisitorButtonAccessView", @"AWEUserHomeShakeButton", @"AWEProfileBannerBGCoverView", @"AWEProfileBannerBGCoverMaskView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x420, 16);
    if (!r43) goto label_0x0c3254;

label_0x0c3124: ;
    if (@selector(setDirty:) == (*&local_0x400)) goto label_0x0c314c;
    r44 = DYCallSDK(objc_enumerationMutation, @[@"AWEProfileNavigationButton", @"AWEUserHomeVisitorButton", @"AWEUserHomeVisitorButtonAccessView", @"AWEUserHomeShakeButton", @"AWEProfileBannerBGCoverView", @"AWEProfileBannerBGCoverMaskView"]);

label_0x0c314c: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0c3230;
    r45 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r46 = DYMsg(r45, @selector(hookedNavViewClasses));
    r47 = DYMsg(r46, @selector(addObject:), v8[0]);
    r48 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(setAlpha:), &local_0x28);
    *(&local_0x400 + 0x18) = r48;
    r49 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(setHidden:), &local_0x0);
    *(&local_0x3b0 + 0x18) = r49;
    r50 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(setHidden:));
    r51 = __Block_object_dispose(&local_0x400, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(setHidden:));
    if ((0 + 1) < r43) goto label_0x0c3138;
    r52 = DYMsg(@[@"AWEProfileNavigationButton", @"AWEUserHomeVisitorButton", @"AWEUserHomeVisitorButtonAccessView", @"AWEUserHomeShakeButton", @"AWEProfileBannerBGCoverView", @"AWEProfileBannerBGCoverMaskView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x420, 16);
    if (r52) goto label_0x0c3124;
    if (stack_chk_guard != &local_0x3b0) goto label_0x0c3268;
    return;

label_0x0c3268: ;
    goto label_0x0c32c0;
    goto label_0x0c32cc;
    goto label_0x0c32c0;
    goto label_0x0c32cc;
    goto label_0x0c32cc;
    goto label_0x0c32c0;
    goto label_0x0c32cc;
    goto label_0x0c32cc;
    goto label_0x0c32c0;
    goto label_0x0c32cc;
    goto label_0x0c32c0;
    goto label_0x0c32cc;
    r53 = __Block_object_dispose(&local_0x300, 8);
    goto label_0x0c32c4;
    goto label_0x0c32c0;
    goto label_0x0c32c0;
    goto label_0x0c32cc;
    goto label_0x0c32c0;
    goto label_0x0c32cc;
    goto label_0x0c32cc;

label_0x0c32c0: ;
    r54 = __Block_object_dispose(&local_0x3b0, 8);
    goto label_0x0c32d0;

label_0x0c32cc: ;
    r55 = __Block_object_dispose(&local_0x400, 8);
    goto label_0x0c32dc;
    r56 = __Unwind_Resume(r55, 8);

label_0x0c3018: ;
label_0x0c30d4: ;
label_0x0c30ec: ;
label_0x0c3138: ;
label_0x0c3230: ;
label_0x0c3254: ;
label_0x0c32c4: ;
label_0x0c32d0: ;
label_0x0c32dc: ;
    return;
}

// [0x0c32e0..0x0c3658]
+ (void)hookSocialStatisticComponents {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x110, local_0x140, local_0x160, local_0x190, local_0x38, local_0x70, local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticSectionControllerV2")) goto label_0x0c33c8;
    r1 = DYCallSDK(NSSelectorFromString, @"p_registerComponentsWithItems:cell:");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileHeaderSocialStatisticSectionControllerV2"), r1, &local_0x160);
    *(&local_0x190 + 0x18) = r2;
    r3 = DYCallSDK(NSSelectorFromString, @"configCell:index:model:", DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticSectionControllerV2"), r1);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileHeaderSocialStatisticSectionControllerV2"), r3, &local_0x110);
    *(&local_0x140 + 0x18) = r4;
    r5 = __Block_object_dispose(&local_0x140, 8, DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticSectionControllerV2"), r3);
    r6 = __Block_object_dispose(&local_0x190, 8, DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticSectionControllerV2"), r3);

label_0x0c33c8: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticViewV2")) goto label_0x0c3498;
    r7 = DYCallSDK(NSSelectorFromString, @"setupWithItems:style:");
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileSocialStatisticViewV2"), r7, &local_0xe0);
    *(&local_0x190 + 0x18) = r8;
    r9 = DYCallSDK(NSSelectorFromString, @"setItemClickHandler:", DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticViewV2"), r7);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileSocialStatisticViewV2"), r9, &local_0xb0);
    *(&local_0x140 + 0x18) = r10;
    r11 = __Block_object_dispose(&local_0x140, 8, DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticViewV2"), r9);
    r12 = __Block_object_dispose(&local_0x190, 8, DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticViewV2"), r9);

label_0x0c3498: ;
    r13 = DYCallSDK(NSSelectorFromString, @"onInitWithContext:updateHandler:itemId:");
    r14 = DYCallSDK(NSSelectorFromString, @"onUpdate");
    r15 = DYMsg(@[@[@"AWEProfileSocialStatisticPraiseComponent", @(9007199261256542)], @[@"AWEProfileSocialStatisticMutualComponent", @(0x8008e0)], @[@"AWEProfileSocialStatisticFollowComponent", @(9007199261256542)], @[@"AWEProfileSocialStatisticFansComponent", @(0x800910)]], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (!r15) goto label_0x0c3604;

label_0x0c34e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0c34fc;
    r16 = DYCallSDK(objc_enumerationMutation, @[@[@"AWEProfileSocialStatisticPraiseComponent", @(9007199261256542)], @[@"AWEProfileSocialStatisticMutualComponent", @(0x8008e0)], @[@"AWEProfileSocialStatisticFollowComponent", @(9007199261256542)], @[@"AWEProfileSocialStatisticFansComponent", @(0x800910)]]);
    r17 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg((*DYVal(v8))[0], @selector(objectAtIndexedSubscript:), 1);
    r19 = DYMsg(r18, @selector(integerValue));
    if (!DYCallSDK(NSClassFromString, r17)) goto label_0x0c35e4;
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(r17), r13, &local_0x38);
    g_data_0x73cc30 = r20;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(r17), r14, &local_0x0);
    g_data_0x73cc60 = r21;
    r22 = __Block_object_dispose(&local_0x140, 8, DYCallSDK(NSClassFromString, r17), r14);
    r23 = __Block_object_dispose(&local_0x190, 8, DYCallSDK(NSClassFromString, r17), r14);
    if ((0 + 1) < r15) goto label_0x0c34e8;
    r24 = DYMsg(@[@[@"AWEProfileSocialStatisticPraiseComponent", @(9007199261256542)], @[@"AWEProfileSocialStatisticMutualComponent", @(0x8008e0)], @[@"AWEProfileSocialStatisticFollowComponent", @(9007199261256542)], @[@"AWEProfileSocialStatisticFansComponent", @(0x800910)]], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (r24) goto label_0x0c34e4;
    if (stack_chk_guard != 0x73cc48) goto label_0x0c3618;
    return;

label_0x0c3618: ;
    goto label_0x0c3634;
    goto label_0x0c3640;
    goto label_0x0c3640;
    goto label_0x0c3634;
    goto label_0x0c3640;
    goto label_0x0c3640;

label_0x0c3634: ;
    r25 = __Block_object_dispose(&local_0x140, 8);
    goto label_0x0c3644;

label_0x0c3640: ;

label_0x0c3644: ;
    r26 = __Block_object_dispose(&local_0x190, 8);
    goto label_0x0c3654;
    r27 = __Unwind_Resume(r26, 8);

label_0x0c34e8: ;
label_0x0c34fc: ;
label_0x0c35e4: ;
label_0x0c3604: ;
label_0x0c3654: ;
    return;
}

// [0x0c3658..0x0c4bc8]
+ (void)hookPostWorkVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x10, local_0x118, local_0x140, local_0x168, local_0x190, local_0x1b8, local_0x1e8, local_0x218, local_0x240, local_0x270, local_0x2a8, local_0x2e0;
    DYVal local_0x318, local_0x348, local_0x378, local_0x38, local_0x3b0, local_0x3f8, local_0x428, local_0x458, local_0x478, local_0x4b0, local_0x4d0, local_0x508;
    DYVal local_0x528, local_0x560, local_0x598, local_0x5d0, local_0x60, local_0x608, local_0x640, local_0x678, local_0x6b0, local_0x6e8, local_0x720, local_0x750;
    DYVal local_0x780, local_0x7c8, local_0x800, local_0x830, local_0x868, local_0x890, local_0x8b0, local_0x8e0, local_0x900, local_0x930, local_0x950, local_0x978;
    DYVal local_0x998, local_0x9c0, local_0x9e0, local_0xa0, local_0xc8, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEPostWorkViewControllerV2"]);
    if (!r1) goto label_0x0c3848;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLoad), &local_0x998);
    *(&local_0x9c0 + 0x18) = r2;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewWillAppear:), &local_0x950);
    *(&local_0x978 + 0x18) = r3;
    r4 = DYCallSDK(NSSelectorFromString, @"updateBackgroundColor", r1, @selector(viewWillAppear:));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r4, &local_0x900);
    *(&local_0x930 + 0x18) = r5;
    r6 = DYCallSDK(NSSelectorFromString, @"reloadDataWithDataSourceChanged", r1, r4);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r6, &local_0x8b0);
    *(&local_0x8e0 + 0x18) = r7;
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLayoutSubviews), &local_0x868);
    *(&local_0x890 + 0x18) = r8;
    r9 = __Block_object_dispose(&local_0x890, 8, r1, @selector(viewDidLayoutSubviews));
    r10 = __Block_object_dispose(&local_0x8e0, 8, r1, @selector(viewDidLayoutSubviews));
    r11 = __Block_object_dispose(&local_0x930, 8, r1, @selector(viewDidLayoutSubviews));
    r12 = __Block_object_dispose(&local_0x978, 8, r1, @selector(viewDidLayoutSubviews));
    r13 = __Block_object_dispose(&local_0x9c0, 8, r1, @selector(viewDidLayoutSubviews));
    r14 = DYCallSDK(NSSelectorFromString, @"configCell:index:model:", 8, r1, @selector(viewDidLayoutSubviews));
    r15 = DYCallSDK(NSSelectorFromString, @"inset", 8, r1, @selector(viewDidLayoutSubviews));
    if (!DYCallSDK(NSClassFromString, @"AWEPostWorkHorizontalSectionController")) goto label_0x0c39b8;
    r16 = hook_or_fn_0x0c4ec8(DYCallSDK(NSClassFromString, @"AWEPostWorkHorizontalSectionController"), r15, r1, @selector(viewDidLayoutSubviews));
    if (!r16) goto label_0x0c38f4;
    r17 = DYCallSDK(method_getImplementation, r16, r15, r1, @selector(viewDidLayoutSubviews));
    r18 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPostWorkHorizontalSectionController"), r15, &local_0x830);
    *(&local_0x9c0 + 0x18) = r18;
    r19 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEPostWorkHorizontalSectionController"), r15);
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPostWorkHorizontalSectionController"), r14, &local_0x800);
    *(&local_0x9c0 + 0x18) = r20;
    r21 = DYCallSDK(NSSelectorFromString, @"sizeForItemAtIndex:model:collectionViewSize:", 8, DYCallSDK(NSClassFromString, @"AWEPostWorkHorizontalSectionController"), r14);
    r22 = DYMsg(DYCallSDK(NSClassFromString, @"AWEPostWorkHorizontalSectionController"), @selector(instancesRespondToSelector:), r21);
    if (!r22) goto label_0x0c39b4;
    r23 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPostWorkHorizontalSectionController"), r21, &local_0x7c8);
    *(&local_0x978 + 0x18) = r23;
    r24 = __Block_object_dispose(&local_0x978, 8, DYCallSDK(NSClassFromString, @"AWEPostWorkHorizontalSectionController"), r21);
    r25 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEPostWorkHorizontalSectionController"), r21);

label_0x0c39b8: ;
    r26 = hook_or_fn_0x0c4ec8(DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSectionController"), r15);
    if (!r26) goto label_0x0c3a80;
    r27 = DYCallSDK(method_getImplementation, r26, r15);
    r28 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSectionController"), r15, &local_0x780);
    *(&local_0x9c0 + 0x18) = r28;
    r29 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSectionController"), r15);

label_0x0c3a80: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSectionController")) goto label_0x0c3ae8;
    r30 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSectionController"), r14, &local_0x750);
    *(&local_0x9c0 + 0x18) = r30;
    r31 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSectionController"), r14);

label_0x0c3ae8: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell")) goto label_0x0c3d58;
    r32 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r33 = DYMsg(r32, @selector(hookedPrivateCellClasses));
    r34 = DYMsg(r33, @selector(addObject:), @"AWEProfileBaseHeaderCell");
    r35 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderCell"), @selector(layoutSubviews), &local_0x720);
    *(&local_0x9c0 + 0x18) = r35;
    r36 = DYCallSDK(NSSelectorFromString, @"configWithContext:", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell"), @selector(layoutSubviews));
    r37 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderCell"), r36, &local_0x6e8);
    *(&local_0x978 + 0x18) = r37;
    r38 = DYCallSDK(NSSelectorFromString, @"reloadTabItems", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell"), r36);
    r39 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderCell"), r38, &local_0x6b0);
    *(&local_0x930 + 0x18) = r39;
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderCell"), @selector(collectionView:cellForItemAtIndexPath:), &local_0x678);
    *(&local_0x8e0 + 0x18) = r40;
    r41 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderCell"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:), &local_0x640);
    *(&local_0x890 + 0x18) = r41;
    r42 = __Block_object_dispose(&local_0x890, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:));
    r43 = __Block_object_dispose(&local_0x8e0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:));
    r44 = __Block_object_dispose(&local_0x930, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:));
    r45 = __Block_object_dispose(&local_0x978, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:));
    r46 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderCell"), @selector(collectionView:willDisplayCell:forItemAtIndexPath:));

label_0x0c3d58: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell")) goto label_0x0c40e8;
    r47 = DYCallSDK(NSSelectorFromString, @"labelSelectedColor");
    r48 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), r47, &local_0x608);
    *(&local_0x9c0 + 0x18) = r48;
    r49 = DYCallSDK(NSSelectorFromString, @"labelUnSelectedColor", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r47);
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), r49, &local_0x5d0);
    *(&local_0x978 + 0x18) = r50;
    r51 = DYCallSDK(NSSelectorFromString, @"profileTabLockIconImage", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r49);
    r52 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), r51, &local_0x598);
    *(&local_0x930 + 0x18) = r52;
    r53 = DYCallSDK(NSSelectorFromString, @"setShowBackground:", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r51);
    r54 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), r53, &local_0x560);
    *(&local_0x8e0 + 0x18) = r54;
    r55 = DYCallSDK(NSSelectorFromString, @"refreshWithConfig:", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r53);
    r56 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), r55, &local_0x528);
    *(&local_0x890 + 0x18) = r56;
    r57 = DYCallSDK(NSSelectorFromString, @"refreshWithSelected:", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r55);
    r58 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), r57, &local_0x4d0);
    *(&local_0x508 + 0x18) = r58;
    r59 = DYCallSDK(NSSelectorFromString, @"configLabelWithSelected:title:", DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r57);
    r60 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), r59, &local_0x478);
    *(&local_0x4b0 + 0x18) = r60;
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews), &local_0x428);
    *(&local_0x458 + 0x18) = r61;
    r62 = __Block_object_dispose(&local_0x458, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));
    r63 = __Block_object_dispose(&local_0x4b0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));
    r64 = __Block_object_dispose(&local_0x508, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));
    r65 = __Block_object_dispose(&local_0x890, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));
    r66 = __Block_object_dispose(&local_0x8e0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));
    r67 = __Block_object_dispose(&local_0x930, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));
    r68 = __Block_object_dispose(&local_0x978, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));
    r69 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), @selector(layoutSubviews));

label_0x0c40e8: ;
    if (!DYCallSDK(NSClassFromString, @"AWEPostWorkAwemeSectionController")) goto label_0x0c4160;
    r70 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPostWorkAwemeSectionController"), r14, &local_0x3f8);
    *(&local_0x9c0 + 0x18) = r70;
    r71 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEPostWorkAwemeSectionController"), r14);
    r72 = DYMsg(@[@"AWEPostWorkPlaceHolderSectionController", @"AWEPostWorkRecommendSectionController", @"AWEPostWorkMixCreateTipSectionController", @"AWEPostWorkSwitchLoadingSectionController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3b0, (v29 - 0xf0), 16);
    if (!r72) goto label_0x0c4264;

label_0x0c41b0: ;

label_0x0c41b4: ;
    if ((*DYVal(v8)) == (*&local_0x9c0)) goto label_0x0c41cc;
    r73 = DYCallSDK(objc_enumerationMutation, @[@"AWEPostWorkPlaceHolderSectionController", @"AWEPostWorkRecommendSectionController", @"AWEPostWorkMixCreateTipSectionController", @"AWEPostWorkSwitchLoadingSectionController"]);

label_0x0c41cc: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0c4240;
    r74 = DYMsg(v8[0], @selector(containsString:), @"SwitchLoading");
    r75 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), r14, &local_0x378);
    *(&local_0x9c0 + 0x18) = r75;
    r76 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, v8[0]), r14);
    if ((0 + 1) < r72) goto label_0x0c41b4;
    r77 = DYMsg(@[@"AWEPostWorkPlaceHolderSectionController", @"AWEPostWorkRecommendSectionController", @"AWEPostWorkMixCreateTipSectionController", @"AWEPostWorkSwitchLoadingSectionController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3b0, (v29 - 0xf0), 16);
    if (r77) goto label_0x0c41b0;

label_0x0c4264: ;
    if (!DYCallSDK(NSClassFromString, @"AWEPostWorkSwitchLoadingCollectionViewCell")) goto label_0x0c42e8;
    r78 = DYCallSDK(NSSelectorFromString, @"configWithModel:");
    r79 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPostWorkSwitchLoadingCollectionViewCell"), r78, &local_0x348);
    *(&local_0x9c0 + 0x18) = r79;
    r80 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEPostWorkSwitchLoadingCollectionViewCell"), r78);

label_0x0c42e8: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell")) goto label_0x0c44b8;
    r81 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileMixItemCollectionViewCell"), @selector(layoutSubviews), &local_0x318);
    *(&local_0x9c0 + 0x18) = r81;
    r82 = DYCallSDK(NSSelectorFromString, @"configWithMixVideoModel:", DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell"), @selector(layoutSubviews));
    r83 = DYMsg(DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell"), @selector(instancesRespondToSelector:), r82);
    if (!r83) goto label_0x0c43d0;
    r84 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileMixItemCollectionViewCell"), r82, &local_0x2e0);
    *(&local_0x978 + 0x18) = r84;
    r85 = __Block_object_dispose(&local_0x978, 8, DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell"), r82);

label_0x0c43d0: ;
    r86 = DYCallSDK(NSSelectorFromString, @"configWithMixVideoModel:mixManagerNeedRecommendTip:");
    r87 = DYMsg(DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell"), @selector(instancesRespondToSelector:), r86);
    if (!r87) goto label_0x0c443c;
    r88 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileMixItemCollectionViewCell"), r86, &local_0x2a8);
    *(&local_0x978 + 0x18) = r88;
    r89 = __Block_object_dispose(&local_0x978, 8, DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell"), r86);

label_0x0c443c: ;
    r90 = DYCallSDK(NSSelectorFromString, @"configWithMixVideoModel:mixManagerNeedRecommendTip:highlight:");
    r91 = DYMsg(DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell"), @selector(instancesRespondToSelector:), r90);
    if (!r91) goto label_0x0c44ac;
    r92 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEProfileMixItemCollectionViewCell"), r90, &local_0x270);
    *(&local_0x978 + 0x18) = r92;
    r93 = __Block_object_dispose(&local_0x978, 8, DYCallSDK(NSClassFromString, @"AWEProfileMixItemCollectionViewCell"), r90);

label_0x0c44ac: ;
    r94 = __Block_object_dispose(&local_0x9c0, 8);

label_0x0c44b8: ;
    if (!DYCallSDK(NSClassFromString, @"AWETouchableView")) goto label_0x0c459c;
    r95 = DYCallSDK(NSSelectorFromString, @"resetColor");
    r96 = DYMsg(DYCallSDK(NSClassFromString, @"AWETouchableView"), @selector(instancesRespondToSelector:), r95);
    if (!r96) goto label_0x0c4538;
    r97 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWETouchableView"), r95, &local_0x240);
    *(&local_0x9c0 + 0x18) = r97;
    r98 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWETouchableView"), r95);
    r99 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWETouchableView"), @selector(setBackgroundColor:), &local_0x218);
    *(&local_0x9c0 + 0x18) = r99;
    r100 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWETouchableView"), @selector(setBackgroundColor:));

label_0x0c459c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEPostWorkPrivateEntranceController")) goto label_0x0c4614;
    r101 = DYCallSDK(NSSelectorFromString, @"updatePrivateMix:");
    r102 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPostWorkPrivateEntranceController"), r101, &local_0x1e8);
    *(&local_0x9c0 + 0x18) = r102;
    r103 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEPostWorkPrivateEntranceController"), r101);

label_0x0c4614: ;
    if (!DYCallSDK(NSClassFromString, @"AWEMixPrivateEntranceStackView")) goto label_0x0c46d0;
    r104 = DYCallSDK(NSSelectorFromString, @"configWithImageURLArrays:privateCount:");
    r105 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEMixPrivateEntranceStackView"), r104, &local_0x1b8);
    *(&local_0x9c0 + 0x18) = r105;
    r106 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEMixPrivateEntranceStackView"), @selector(layoutSubviews), &local_0x190);
    *(&local_0x978 + 0x18) = r106;
    r107 = __Block_object_dispose(&local_0x978, 8, DYCallSDK(NSClassFromString, @"AWEMixPrivateEntranceStackView"), @selector(layoutSubviews));
    r108 = __Block_object_dispose(&local_0x9c0, 8, DYCallSDK(NSClassFromString, @"AWEMixPrivateEntranceStackView"), @selector(layoutSubviews));
    r109 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r110 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r109, @selector(layoutSubviews), &local_0x168);
    *(&local_0x9c0 + 0x18) = r110;
    r111 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r112 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r111, @selector(layoutSubviews), &local_0x140);
    *(&local_0x978 + 0x18) = r112;
    r113 = DYMsg(objc_getClass("UITableViewHeaderFooterView"), @selector(class));
    r114 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r113, @selector(layoutSubviews), &local_0x118);
    *(&local_0x930 + 0x18) = r114;
    r115 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r116 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r115, @selector(layoutSubviews), &local_0xf0);
    *(&local_0x8e0 + 0x18) = r116;
    r117 = DYMsg(objc_getClass("UICollectionReusableView"), @selector(class));
    r118 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r117, @selector(layoutSubviews), &local_0xc8);
    *(&local_0x890 + 0x18) = r118;
    r119 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r120 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r119, @selector(layoutSubviews), &local_0xa0);
    *(&local_0x508 + 0x18) = r120;
    r121 = DYMsg(@[@"LynxView", @"BDXView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x9e0, 16);
    if (!r121) goto label_0x0c49c8;

label_0x0c493c: ;
    if ((*DYVal(v8)) == (*&local_0x508)) goto label_0x0c494c;
    r122 = DYCallSDK(objc_enumerationMutation, @[@"LynxView", @"BDXView"]);

label_0x0c494c: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0c49ac;
    r123 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(layoutSubviews), &local_0x38);
    *(&local_0x4b0 + 0x18) = r123;
    r124 = __Block_object_dispose(&local_0x4b0, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(layoutSubviews));
    if ((0 + 1) < r121) goto label_0x0c4940;
    r125 = DYMsg(@[@"LynxView", @"BDXView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x9e0, 16);
    if (r125) goto label_0x0c493c;

label_0x0c49c8: ;
    r126 = DYMsg(objc_getClass("UIView"), @selector(class));
    r127 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r126, @selector(setBackgroundColor:), &local_0x10);
    *(&local_0x4b0 + 0x18) = r127;
    r128 = __Block_object_dispose(&local_0x4b0, 8, r126, @selector(setBackgroundColor:));
    r129 = __Block_object_dispose(&local_0x508, 8, r126, @selector(setBackgroundColor:));
    r130 = __Block_object_dispose(&local_0x890, 8, r126, @selector(setBackgroundColor:));
    r131 = __Block_object_dispose(&local_0x8e0, 8, r126, @selector(setBackgroundColor:));
    r132 = __Block_object_dispose(&local_0x930, 8, r126, @selector(setBackgroundColor:));
    r133 = __Block_object_dispose(&local_0x978, 8, r126, @selector(setBackgroundColor:));
    r134 = __Block_object_dispose(&local_0x9c0, 8, r126, @selector(setBackgroundColor:));
    if (stack_chk_guard != &local_0x4b0) goto label_0x0c4a74;
    return;

label_0x0c4a74: ;
    goto label_0x0c4b8c;
    goto label_0x0c4b68;
    goto label_0x0c4b68;
    goto label_0x0c4b68;
    goto label_0x0c4b68;
    goto label_0x0c4b8c;
    goto label_0x0c4b68;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    r135 = __Block_object_dispose(&local_0x458, 8);
    goto label_0x0c4b80;
    goto label_0x0c4b8c;
    goto label_0x0c4b7c;
    goto label_0x0c4b94;
    goto label_0x0c4b94;
    goto label_0x0c4b50;
    goto label_0x0c4b50;
    goto label_0x0c4b58;
    goto label_0x0c4b58;
    goto label_0x0c4b60;
    goto label_0x0c4b60;
    goto label_0x0c4b68;
    goto label_0x0c4b68;
    goto label_0x0c4b8c;
    goto label_0x0c4b50;
    goto label_0x0c4b8c;
    goto label_0x0c4b58;
    goto label_0x0c4b60;
    goto label_0x0c4b68;
    goto label_0x0c4b68;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b50;
    goto label_0x0c4b58;
    goto label_0x0c4b60;
    goto label_0x0c4b60;
    goto label_0x0c4b68;
    goto label_0x0c4b68;
    goto label_0x0c4b8c;
    goto label_0x0c4b94;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b8c;
    goto label_0x0c4b7c;
    goto label_0x0c4b94;

label_0x0c4b50: ;
    goto label_0x0c4ba0;

label_0x0c4b58: ;
    goto label_0x0c4ba8;

label_0x0c4b60: ;
    goto label_0x0c4bb0;

label_0x0c4b68: ;
    goto label_0x0c4bb4;
    goto label_0x0c4b8c;
    goto label_0x0c4b94;
    goto label_0x0c4b94;

label_0x0c4b7c: ;

label_0x0c4b80: ;
    r136 = __Block_object_dispose(&local_0x4b0, 8);
    goto label_0x0c4b98;

label_0x0c4b8c: ;
    goto label_0x0c4bb8;

label_0x0c4b94: ;

label_0x0c4b98: ;
    r137 = __Block_object_dispose(&local_0x508, 8);

label_0x0c4ba0: ;
    r138 = __Block_object_dispose(&local_0x890, 8);

label_0x0c4ba8: ;
    r139 = __Block_object_dispose(&local_0x8e0, 8);
    r140 = __Block_object_dispose(&local_0x930, 8);
    r141 = __Block_object_dispose(&local_0x978, 8);
    r142 = __Block_object_dispose(&local_0x9c0, 8);
    goto label_0x0c4bc4;
    r143 = __Unwind_Resume(r142, 8);

label_0x0c3848: ;
label_0x0c38f4: ;
label_0x0c39b4: ;
label_0x0c4160: ;
label_0x0c4240: ;
label_0x0c4538: ;
label_0x0c46d0: ;
label_0x0c4940: ;
label_0x0c49ac: ;
label_0x0c4bb0: ;
label_0x0c4bb4: ;
label_0x0c4bb8: ;
label_0x0c4bc4: ;
    return;
}

@end
