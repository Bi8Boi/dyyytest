// ============================================================================
//  TKKSDockIconView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSDockIconView : UIView
//  Layout    : Binary Class @ 0x881178 | Instance Size: 120 bytes
//  Members   : 12 ivars, 12 properties, 31 methods, 102 helper/hook funcs
//  Pref Keys : DYInsChatGroupZoneNoAutoExpand, DYInsChatRemoveBack, DYInsChatRemoveCall, DYInsChatRemoveMenu, DYInsChatRemoveOnline, DYInsChatRemoveUnread, DYInsDockCustomIconsEnabled
//  Class Refs: AWENormalModeTabBarGeneralButton, CALayer, NSArray, NSMapTable, NSMutableArray, NSNumber, NSUserDefaults, TKKSBackgroundView (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0c8334..0x0c84a8] // Refs: TKKSRuntime, UICollectionViewCell, UIColor, UIImageView
DYVal hook_or_fn_0x0c8334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v0, v2;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(arg0[0x20], @selector(setBackgroundColor:), r1);
    r3 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r3, r1, arg3);
    if (!(r4 & 1)) goto label_0x0c83a4;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(arg0[0x20], @selector(contentView));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);

label_0x0c83a4: ;
    r8 = DYMsg(v0, @selector(clearPrivateCellInnerBackgrounds:depth:), v2, 6);
    r9 = hook_or_fn_0x0bc660(arg0[0x20], arg0[0x40], 6, 6);
    r10 = hook_or_fn_0x0bd7bc(arg0[0x20], arg0[0x38], 6, 6);
    r11 = hook_or_fn_0x13ee10(arg0[0x20], 4, 6, 6);
    r12 = DYMsg(arg0[0x30], @selector(textColorForZone:), 4);
    if (!r12) goto label_0x0c849c;
    r13 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0[0x20], @[@"arrowView"]);
    r14 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, arg0[0x20], @[@"arrowView"]);
    if (!(r15 & 1)) goto label_0x0c8498;
    r16 = DYMsg(r13, @selector(image));
    if (!r16) goto label_0x0c8494;
    r17 = DYMsg(r13, @selector(image));
    r18 = DYMsg(r12, @selector(colorWithAlphaComponent:), arg0[0x20]);
    r19 = DYMsg(r17, @selector(imageWithTintColor:renderingMode:), r18, 1);
    r20 = DYMsg(r13, @selector(setImage:), r19);

label_0x0c849c: ;
    return r12;

label_0x0c8494: ;
label_0x0c8498: ;
    return (DYVal)DYVal();
}

// [0x0c84a8..0x0c8588] // GlobalBlock struct @ 0x73ce38 | Refs: TKKSConfig, TKKSProfileCoordinator
DYVal __global_block_invoke_0x0c84a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!r2) goto label_0x0c8578;
    if (!(g_data_0x88b988 & 1)) goto label_0x0c84ec;
    goto label_0x0c8578;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(arg1, @selector(superview));
    if (!r4) goto label_0x0c8528;
    r5 = DYMsg(r3, @selector(isViewInMyProfileHome:), arg1);
    if (!(r5 & 1)) goto label_0x0c8548;
    goto label_0x0c8574;
    r6 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2e0, arg1, arg3);
    r7 = DYMsg(r6, @selector(boolValue));
    goto label_0x0c8574;

label_0x0c8548: ;
    r8 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2e0);
    if (!r8) goto label_0x0c8574;
    r9 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b2e0, 0, 1);
    return 0;

label_0x0c84ec: ;
label_0x0c8528: ;
label_0x0c8574: ;
label_0x0c8578: ;
    return (DYVal)DYVal();
}

// [0x0c8588..0x0c85b4] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0c8588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safePerformVoid:selectorName:), arg0[0x20], @"p_updateTitleContent");
    return hook_or_fn_0x0be06c(r1, arg0[0x30], arg0[0x20], @"p_updateTitleContent");
}

// [0x0c85b4..0x0c868c] // GlobalBlock struct @ 0x73cd28 | Refs: TKKSConfig, TKKSProfileCoordinator
DYVal __global_block_invoke_0x0c85b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!arg1) goto label_0x0c867c;
    if (!r2) goto label_0x0c867c;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(arg1, @selector(window));
    r5 = DYMsg(r3, @selector(isViewInMyProfileHome:), arg1);
    if (!r4) goto label_0x0c8650;
    if ((r5 & 1)) goto label_0x0c8654;
    r6 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2e0, arg1, arg3);
    if (!r6) goto label_0x0c8678;
    r7 = DYCallSDK(objc_setAssociatedObject, arg1, g_data_0x88b2e0, 0, 1);
    goto label_0x0c8678;

label_0x0c8650: ;
    if (!(v0 & 1)) goto label_0x0c865c;

label_0x0c8654: ;
    goto label_0x0c8678;
    r8 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b2e0);
    r9 = DYMsg(r8, @selector(boolValue));
    return r9;

label_0x0c865c: ;
label_0x0c8678: ;
label_0x0c867c: ;
    return (DYVal)DYVal();
}

// [0x0c868c..0x0c87d4] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook, UIView
DYVal hook_or_fn_0x0c868c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal cond;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c86b8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg3, r2, arg2, arg3);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    if (!((cond != 0) ? DYVal(arg3 ) : DYVal(0))) goto label_0x0c8710;
    r5 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg3);
    if ((r5 & 1)) goto label_0x0c8798;

label_0x0c8710: ;
    if (!r4) goto label_0x0c8720;
    r6 = DYMsg(r1, @selector(isUnderUserHomeVC:), r4);
    if (r6) goto label_0x0c8798;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSocialStatisticSectionController:), arg1);
    r8 = DYMsg(r1, @selector(socialStatisticSectionController));
    if (r8) goto label_0x0c87b0;
    r9 = DYMsg(r1, @selector(userHomeVC));
    r10 = DYMsg(r9, @selector(isViewLoaded));
    if (!r10) goto label_0x0c87ac;
    r11 = DYMsg(r1, @selector(userHomeVC));
    r12 = DYMsg(r11, @selector(view));
    r13 = DYMsg(r12, @selector(window));
    if (!r13) goto label_0x0c87b4;
    r14 = DYMsg(r1, @selector(setSocialStatisticSectionController:), arg1);
    r15 = DYMsg(r1, @selector(captureSocialStatisticComponentsFromSectionController:), arg1);
    goto label_0x0c87b4;

label_0x0c87ac: ;

label_0x0c87b0: ;
    return arg1;

label_0x0c86b8: ;
label_0x0c8720: ;
label_0x0c8798: ;
label_0x0c87b4: ;
    return (DYVal)DYVal();
}

// [0x0c87d4..0x0c891c] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook, UIView
DYVal hook_or_fn_0x0c87d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal cond;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8804;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("UIView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"viewController"]);
    if (!((cond != 0) ? DYVal(arg2 ) : DYVal(0))) goto label_0x0c8858;
    r5 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg2);
    if ((r5 & 1)) goto label_0x0c88e0;

label_0x0c8858: ;
    if (!r4) goto label_0x0c8868;
    r6 = DYMsg(r1, @selector(isUnderUserHomeVC:), r4);
    if (r6) goto label_0x0c88e0;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSocialStatisticSectionController:), arg1);
    r8 = DYMsg(r1, @selector(socialStatisticSectionController));
    if (r8) goto label_0x0c88f8;
    r9 = DYMsg(r1, @selector(userHomeVC));
    r10 = DYMsg(r9, @selector(isViewLoaded));
    if (!r10) goto label_0x0c88f4;
    r11 = DYMsg(r1, @selector(userHomeVC));
    r12 = DYMsg(r11, @selector(view));
    r13 = DYMsg(r12, @selector(window));
    if (!r13) goto label_0x0c88fc;
    r14 = DYMsg(r1, @selector(setSocialStatisticSectionController:), arg1);
    r15 = DYMsg(r1, @selector(captureSocialStatisticComponentsFromSectionController:), arg1);
    goto label_0x0c88fc;

label_0x0c88f4: ;

label_0x0c88f8: ;
    return arg1;

label_0x0c8804: ;
label_0x0c8868: ;
label_0x0c88e0: ;
label_0x0c88fc: ;
    return (DYVal)DYVal();
}

// [0x0c891c..0x0c89b4] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c891c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8944;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if ((r1 & 1)) goto label_0x0c897c;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(isViewInMyProfileHome:), arg1);
    if (!r3) goto label_0x0c899c;

label_0x0c897c: ;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(setMySocialStatisticView:), arg1);
    goto label_0x0c89a4;
    r6 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSocialStatisticView:), arg1);
    return arg1;

label_0x0c8944: ;
label_0x0c899c: ;
label_0x0c89a4: ;
    return (DYVal)DYVal();
}

// [0x0c89b4..0x0c8a4c] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c89b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c89dc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if ((r1 & 1)) goto label_0x0c8a14;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(isViewInMyProfileHome:), arg1);
    if (!r3) goto label_0x0c8a34;

label_0x0c8a14: ;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(setMySocialStatisticView:), arg1);
    goto label_0x0c8a3c;
    r6 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSocialStatisticView:), arg1);
    return arg1;

label_0x0c89dc: ;
label_0x0c8a34: ;
label_0x0c8a3c: ;
    return (DYVal)DYVal();
}

// [0x0c8a4c..0x0c8bac] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c8a4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8a8c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    if (!arg2) goto label_0x0c8ad4;
    r3 = DYCallSDK(NSSelectorFromString, @"isCurrentUser", arg0[0x28], arg2, arg3);
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg2, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x0c8abc;
    r5 = DYCallSDK(NSSelectorFromString, @"isHomePage", r3, arg2, arg3);
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg2, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x0c8ad4;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg2, @[@"isCurrentUser", @"isHomePage"], 0);
    if (r7) goto label_0x0c8b30;
    goto label_0x0c8b64;

label_0x0c8ad4: ;
    r8 = DYMsg(r2, @selector(userHomeVC));
    r9 = DYMsg(r8, @selector(isViewLoaded));
    if (!(r9 & 1)) goto label_0x0c8b60;
    r10 = DYMsg(r2, @selector(userHomeVC));
    r11 = DYMsg(r10, @selector(view));
    r12 = DYMsg(r11, @selector(window));
    if (!r12) goto label_0x0c8b64;

label_0x0c8b30: ;
    if (arg0[0x30] > 3) goto label_0x0c8b70;
    return ((0xc8b54 + (DYVal(0x5c21a6)[arg0[0x30]] << 2)))();
    r13 = DYMsg(r2, @selector(setPraiseComponent:), arg1);
    goto label_0x0c8b70;
    r14 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSocialStatisticComponent:itemId:), arg1, v4);
    return arg1;
    r15 = DYMsg(r2, @selector(setFollowComponent:), arg1);
    goto label_0x0c8b70;
    r16 = DYMsg(r2, @selector(setFansComponent:), arg1);
    goto label_0x0c8b70;
    r17 = DYMsg(r2, @selector(setMutualComponent:), arg1);
    goto label_0x0c8b70;

label_0x0c8a8c: ;
label_0x0c8abc: ;
label_0x0c8b60: ;
label_0x0c8b64: ;
label_0x0c8b70: ;
    return (DYVal)DYVal();
}

// [0x0c8bac..0x0c8d60] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c8bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8bd4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"context"]);
    if (!r2) goto label_0x0c8c24;
    r3 = DYCallSDK(NSSelectorFromString, @"isCurrentUser", arg0[0x28], arg1, @[@"context"]);
    r4 = DYCallSDK(objc_opt_respondsToSelector, r2, r3, arg1, @[@"context"]);
    if (!(r4 & 1)) goto label_0x0c8c2c;
    goto label_0x0c8c38;

label_0x0c8c24: ;
    goto label_0x0c8c38;
    r5 = DYCallSDK(NSSelectorFromString, @"isHomePage");
    r6 = DYCallSDK(objc_opt_respondsToSelector, r2, r5);

label_0x0c8c38: ;
    r7 = DYMsg(r1, @selector(userHomeVC));
    r8 = DYMsg(r7, @selector(isViewLoaded));
    if (!r8) goto label_0x0c8ca4;
    r9 = DYMsg(r1, @selector(userHomeVC));
    r10 = DYMsg(r9, @selector(view));
    r11 = DYMsg(r10, @selector(window));
    if (!(r6 & 1)) goto label_0x0c8ccc;
    goto label_0x0c8cb0;
    if (!(r6 & 1)) goto label_0x0c8d08;

label_0x0c8cb0: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r2, @[@"isCurrentUser", @"isHomePage"], 0);
    if ((r12 & 1)) goto label_0x0c8cd4;
    goto label_0x0c8d08;

label_0x0c8ccc: ;
    if (!@selector(iconOnlyMode)) goto label_0x0c8d08;

label_0x0c8cd4: ;
    if (arg0[0x30] > 3) goto label_0x0c8d34;
    return ((0xc8cf8 + (DYVal(0x5c21aa)[arg0[0x30]] << 2)))();
    r13 = DYMsg(r1, @selector(setPraiseComponent:), arg1);
    if (1) goto label_0x0c8d38;
    goto label_0x0c8d3c;
    r14 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSocialStatisticComponent:itemId:), arg1, arg0[0x30]);
    goto label_0x0c8d3c;
    r15 = DYMsg(r1, @selector(setFollowComponent:), arg1);
    if (1) goto label_0x0c8d38;
    goto label_0x0c8d3c;
    r16 = DYMsg(r1, @selector(setFansComponent:), arg1);

label_0x0c8d34: ;
    if (!1) goto label_0x0c8d3c;
    r17 = DYMsg(r1, @selector(scheduleRefreshUI));
    return arg1;
    r18 = DYMsg(r1, @selector(setMutualComponent:), arg1);
    if (1) goto label_0x0c8d38;
    goto label_0x0c8d3c;

label_0x0c8bd4: ;
label_0x0c8c2c: ;
label_0x0c8ca4: ;
label_0x0c8d08: ;
label_0x0c8d38: ;
label_0x0c8d3c: ;
    return (DYVal)DYVal();
}

// [0x0c8d60..0x0c8e1c] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, UIView
DYVal hook_or_fn_0x0c8d60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8d98;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x0c8d9c;

label_0x0c8d98: ;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 1);
    if (!r2) goto label_0x0c8e0c;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(setAddFriendItemController:), arg1);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(profileGlassEnabled));
    if (!r6) goto label_0x0c8e04;
    r7 = DYMsg(objc_getClass("UIView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, 0, r7, arg1, @[@"isCurrentUser"]);
    if (!(r8 & 1)) goto label_0x0c8e08;
    r9 = DYMsg(r3, @selector(dynamicallySilenceNavViewClassIfNeeded:), 0);
    r10 = hook_or_fn_0x0bd2a4(0, 1, 0, @[@"isCurrentUser"]);
    goto label_0x0c8e08;
    return 0;

label_0x0c8d9c: ;
label_0x0c8e04: ;
label_0x0c8e08: ;
label_0x0c8e0c: ;
    return (DYVal)DYVal();
}

// [0x0c8e1c..0x0c8e80] // Refs: TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c8e1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8e40;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 1);
    if (!r1) goto label_0x0c8e70;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setAddFriendItemController:), arg1);
    return arg1;

label_0x0c8e40: ;
label_0x0c8e70: ;
    return (DYVal)DYVal();
}

// [0x0c8e80..0x0c8f3c] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, UIView
DYVal hook_or_fn_0x0c8e80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8eb8;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x0c8ebc;

label_0x0c8eb8: ;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 1);
    if (!r2) goto label_0x0c8f2c;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(setVisitorItemController:), arg1);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(profileGlassEnabled));
    if (!r6) goto label_0x0c8f24;
    r7 = DYMsg(objc_getClass("UIView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, 0, r7, arg1, @[@"isCurrentUser"]);
    if (!(r8 & 1)) goto label_0x0c8f28;
    r9 = DYMsg(r3, @selector(dynamicallySilenceNavViewClassIfNeeded:), 0);
    r10 = hook_or_fn_0x0bd2a4(0, 1, 0, @[@"isCurrentUser"]);
    goto label_0x0c8f28;
    return 0;

label_0x0c8ebc: ;
label_0x0c8f24: ;
label_0x0c8f28: ;
label_0x0c8f2c: ;
    return (DYVal)DYVal();
}

// [0x0c8f3c..0x0c8fc0] // Refs: TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c8f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8f60;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 1);
    if (!r1) goto label_0x0c8fb0;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setVisitorItemController:), arg1);
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(scheduleRefreshUI));
    return arg1;

label_0x0c8f60: ;
label_0x0c8fb0: ;
    return (DYVal)DYVal();
}

// [0x0c8fc0..0x0c903c] // Refs: TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0c8fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c8fe0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 1);
    if (!r1) goto label_0x0c9030;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setVisitorItemController:), arg1);
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(scheduleRefreshUI));

label_0x0c9030: ;
    return arg1;

label_0x0c8fe0: ;
    return (DYVal)DYVal();
}

// [0x0c903c..0x0c9120] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c903c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal cond;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9074;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x0c9078;

label_0x0c9074: ;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if (!r2) goto label_0x0c90e0;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(setSearchItemController:), arg1);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(profileGlassEnabled));
    if (!r6) goto label_0x0c9108;
    r7 = DYMsg(objc_getClass("UIView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, 0, r7, arg1, @[@"isCurrentUser"]);
    if (!(r8 & 1)) goto label_0x0c910c;
    r9 = DYMsg(r3, @selector(dynamicallySilenceNavViewClassIfNeeded:), 0);
    r10 = hook_or_fn_0x0bd2a4(0, 1, 0, @[@"isCurrentUser"]);
    goto label_0x0c910c;

label_0x0c90e0: ;
    r11 = DYMsg(objc_getClass("UIView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, 0, r11);
    r13 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleNavItemController:itemView:isSearch:), arg1, ((cond != 0) ? DYVal(0 ) : DYVal(0)), 1);
    goto label_0x0c9110;
    return 0;

label_0x0c9078: ;
label_0x0c9108: ;
label_0x0c910c: ;
label_0x0c9110: ;
    return (DYVal)DYVal();
}

// [0x0c9120..0x0c9198] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c9120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9144;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if (!r1) goto label_0x0c9178;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setSearchItemController:), arg1);
    goto label_0x0c9188;
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleNavItemController:itemView:isSearch:), arg1, 0, 1);
    return arg1;

label_0x0c9144: ;
label_0x0c9178: ;
label_0x0c9188: ;
    return (DYVal)DYVal();
}

// [0x0c9198..0x0c9238] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook, UIView
DYVal hook_or_fn_0x0c9198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal cond;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c91cc;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x0c91d0;

label_0x0c91cc: ;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if (!r2) goto label_0x0c9204;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(setMoreFuncItemController:), arg1);
    goto label_0x0c9228;

label_0x0c9204: ;
    r5 = DYMsg(objc_getClass("UIView"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleNavItemController:itemView:isSearch:), arg1, ((cond != 0) ? DYVal(0 ) : DYVal(0)), 0);
    return 0;

label_0x0c91d0: ;
label_0x0c9228: ;
    return (DYVal)DYVal();
}

// [0x0c9238..0x0c92b0] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c9238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c925c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if (!r1) goto label_0x0c9290;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setMoreFuncItemController:), arg1);
    goto label_0x0c92a0;
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleNavItemController:itemView:isSearch:), arg1, 0, 0);
    return arg1;

label_0x0c925c: ;
label_0x0c9290: ;
label_0x0c92a0: ;
    return (DYVal)DYVal();
}

// [0x0c92b0..0x0c92f4] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c92b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c92cc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setProfileSideBarComponent:), arg1);
    return arg1;

label_0x0c92cc: ;
    return (DYVal)DYVal();
}

// [0x0c92f4..0x0c9338] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c92f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9310;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setProfileSideBarComponent:), arg1);
    return arg1;

label_0x0c9310: ;
    return (DYVal)DYVal();
}

// [0x0c9338..0x0c938c] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c9338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9364;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setSideBarEntranceAbility:), arg1);
    return arg1;

label_0x0c9364: ;
    return (DYVal)DYVal();
}

// [0x0c938c..0x0c93e4] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c938c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSideBarEntranceAbility:), arg1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c93d0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg1, arg3);
    goto label_0x0c93d4;

label_0x0c93d0: ;
    return 0;

label_0x0c93d4: ;
    return (DYVal)DYVal();
}

// [0x0c93e4..0x0c951c] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c93e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9408;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), v30, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c94d8;
    r4 = DYMsg(r1, @selector(userHomeVC));
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!r5) goto label_0x0c94d4;
    r6 = DYMsg(arg1, @selector(superview));
    r7 = DYMsg(r1, @selector(userHomeVC));
    r8 = DYMsg(r7, @selector(view));
    if (r6 != r8) goto label_0x0c94dc;
    r9 = DYMsg(r1, @selector(userHomeVC));
    r10 = DYMsg(r9, @selector(view));
    r11 = DYMsg(r1, @selector(configureNativeNavContainersForEnabled:inRootView:), 1, r10);
    goto label_0x0c950c;

label_0x0c94dc: ;
    r12 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    r13 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(isActiveForCoordinator:), r12);
    if (!r13) goto label_0x0c950c;
    r14 = hook_or_fn_0x0bd2a4(arg1, 1, r12);
    return arg1;

label_0x0c9408: ;
label_0x0c94d4: ;
label_0x0c94d8: ;
label_0x0c950c: ;
    return (DYVal)DYVal();
}

// [0x0c951c..0x0c9664] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c951c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c954c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didAddSubview:), arg2, v30);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c961c;
    r4 = DYMsg(r1, @selector(userHomeVC));
    r5 = DYMsg(r4, @selector(isViewLoaded));
    if (!r5) goto label_0x0c9618;
    r6 = DYMsg(arg1, @selector(superview));
    r7 = DYMsg(r1, @selector(userHomeVC));
    r8 = DYMsg(r7, @selector(view));
    if (r6 != r8) goto label_0x0c9620;
    r9 = DYMsg(r1, @selector(userHomeVC));
    r10 = DYMsg(r9, @selector(view));
    r11 = DYMsg(r1, @selector(configureNativeNavContainersForEnabled:inRootView:), 1, r10);
    goto label_0x0c9650;

label_0x0c9620: ;
    r12 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    r13 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(isActiveForCoordinator:), r12);
    if (!r13) goto label_0x0c9650;
    r14 = hook_or_fn_0x0bd2a4(arg1, 1, r12);
    return arg1;

label_0x0c954c: ;
label_0x0c9618: ;
label_0x0c961c: ;
label_0x0c9650: ;
    return (DYVal)DYVal();
}

// [0x0c9664..0x0c96cc] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0c9664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c96c0;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setAlpha:), arg1, arg3);

label_0x0c96c0: ;
    return arg1;
}

// [0x0c96cc..0x0c9760] // Refs: TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c96cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r2) goto label_0x0c9714;
    r3 = DYMsg(r1, @selector(isViewOnMenuPassthroughBranch:), arg1);
    if (!r3) goto label_0x0c9744;

label_0x0c9714: ;
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    r5 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(isActiveForCoordinator:), r4);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9750;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setAlpha:), r4);
    return arg1;

label_0x0c9744: ;
label_0x0c9750: ;
    return (DYVal)DYVal();
}

// [0x0c9760..0x0c97f8] // Refs: TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c9760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r2) goto label_0x0c97a4;
    r3 = DYMsg(r1, @selector(isViewOnMenuPassthroughBranch:), arg1);
    if (!r3) goto label_0x0c97d0;

label_0x0c97a4: ;
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    r5 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(isActiveForCoordinator:), r4);
    goto label_0x0c97d4;

label_0x0c97d0: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c97e8;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setHidden:), 1);
    return arg1;

label_0x0c97d4: ;
label_0x0c97e8: ;
    return (DYVal)DYVal();
}

// [0x0c97f8..0x0c9898] // Refs: TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c97f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9820;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isMySegmentView:), arg1);
    if (!r2) goto label_0x0c987c;
    r3 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (((r3 >> 63) & 1)) goto label_0x0c986c;
    r4 = DYCallSDK(CACurrentMediaTime, r3, arg0[0x28], arg1, arg3);
    r5 = DYMsg(r1, @selector(pendingSelectedTabUntil));
    if (d8 <= d0) goto label_0x0c986c;
    r6 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (arg2 != r6) goto label_0x0c9888;
    r7 = DYMsg(r1, @selector(updateProfileTabSelectionForNativeIndex:animated:), arg2, arg3);
    goto label_0x0c9888;
    r8 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSegmentViewSelectedIndex:segmentView:), arg2, arg1);
    return arg1;

label_0x0c9820: ;
label_0x0c986c: ;
label_0x0c987c: ;
label_0x0c9888: ;
    return (DYVal)DYVal();
}

// [0x0c9898..0x0c992c] // Refs: TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c9898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c98bc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isMySegmentView:), arg1);
    if (!r2) goto label_0x0c9910;
    r3 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (((r3 >> 63) & 1)) goto label_0x0c9900;
    r4 = DYCallSDK(CACurrentMediaTime, r3, arg0[0x28], arg1, arg3);
    r5 = DYMsg(r1, @selector(pendingSelectedTabUntil));
    if (d8 <= d0) goto label_0x0c9900;
    r6 = DYMsg(r1, @selector(pendingSelectedTabIndex));
    if (arg2 != r6) goto label_0x0c991c;
    r7 = DYMsg(r1, @selector(updateProfileTabSelectionForNativeIndex:animated:), arg2, 0);
    goto label_0x0c991c;
    r8 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSegmentViewSelectedIndex:segmentView:), arg2, arg1);
    return arg1;

label_0x0c98bc: ;
label_0x0c9900: ;
label_0x0c9910: ;
label_0x0c991c: ;
    return (DYVal)DYVal();
}

// [0x0c992c..0x0c998c] // Refs: TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c992c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9948;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isMySegmentView:), arg1);
    if (!r2) goto label_0x0c9974;
    r3 = DYMsg(r1, @selector(hasMappedProfileTabs));
    r4 = hook_or_fn_0x0bc1a4(arg1, r3, arg1, arg3);
    goto label_0x0c997c;
    r5 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleSegmentViewLayout:), arg1);
    return arg1;

label_0x0c9948: ;
label_0x0c9974: ;
label_0x0c997c: ;
    return (DYVal)DYVal();
}

// [0x0c998c..0x0c9a14] // Refs: TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c998c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isMySegmentView:), arg1);
    if (!(r2 & 1)) goto label_0x0c99c8;
    goto label_0x0c99ec;

label_0x0c99c8: ;
    r3 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(isActiveForCoordinator:), r3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9a08;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setHidden:), r3);

label_0x0c9a08: ;
    return arg1;

label_0x0c99ec: ;
    return (DYVal)DYVal();
}

// [0x0c9a14..0x0c9aa8] // Refs: TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0c9a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isMySegmentView:), arg1);
    if (!r2) goto label_0x0c9a54;
    goto label_0x0c9a88;

label_0x0c9a54: ;
    r3 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(coordinatorForView:), arg1);
    r4 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(isActiveForCoordinator:), r3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9a9c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(setAlpha:), r3);

label_0x0c9a9c: ;
    return arg1;

label_0x0c9a88: ;
    return (DYVal)DYVal();
}

// [0x0c9aa8..0x0c9cd0] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c9aa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9acc;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), v30, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c9c80;
    r4 = DYMsg(r1, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c9c84;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(arg1, @selector(view));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"topBackgroundView"]);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"topContainerView"]);
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"segmentPlaceholderView"]);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r12 = DYMsg(r8, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = DYMsg(r9, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r16 = DYMsg(r10, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"headerViewController"]);
    r18 = DYMsg(r17, @selector(isViewLoaded));
    if (!r18) goto label_0x0c9c2c;
    r19 = DYMsg(r17, @selector(view));
    r20 = hook_or_fn_0x0c0e64(r19, 1, arg1, @[@"headerViewController"]);

label_0x0c9c2c: ;
    r21 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"segmentView"]);
    if (!r21) goto label_0x0c9ca4;
    r22 = DYMsg(r1, @selector(setMySegmentView:), r21);
    r23 = DYMsg(r1, @selector(hasMappedProfileTabs));
    if (!r23) goto label_0x0c9c90;
    r24 = DYMsg(r1, @selector(mappedProfileTabList));
    goto label_0x0c9c94;
    r25 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleTabListEvent:scrollView:), arg1, 0);
    goto label_0x0c9cc0;

label_0x0c9c90: ;

label_0x0c9c94: ;
    r26 = hook_or_fn_0x0bc1a4(r21);
    if (!r23) goto label_0x0c9ca4;
    r27 = DYMsg(r1, @selector(clearPageViewControllerBackgrounds:), arg1);
    return arg1;

label_0x0c9acc: ;
label_0x0c9c80: ;
label_0x0c9c84: ;
label_0x0c9ca4: ;
label_0x0c9cc0: ;
    return (DYVal)DYVal();
}

// [0x0c9cd0..0x0c9e3c] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0c9cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9cfc;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c9df8;
    r4 = DYMsg(r1, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c9dfc;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(arg1, @selector(view));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"headerViewController"]);
    r9 = DYMsg(r8, @selector(isViewLoaded));
    if (!r9) goto label_0x0c9da4;
    r10 = DYMsg(r8, @selector(view));
    r11 = hook_or_fn_0x0c0e64(r10, 1, arg1, @[@"headerViewController"]);

label_0x0c9da4: ;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"segmentView"]);
    if (!r12) goto label_0x0c9e1c;
    r13 = DYMsg(r1, @selector(setMySegmentView:), r12);
    r14 = DYMsg(r1, @selector(hasMappedProfileTabs));
    if (!r14) goto label_0x0c9e08;
    r15 = DYMsg(r1, @selector(mappedProfileTabList));
    goto label_0x0c9e0c;
    r16 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleTabListEvent:scrollView:), arg1, 0);
    goto label_0x0c9e2c;

label_0x0c9e08: ;

label_0x0c9e0c: ;
    r17 = hook_or_fn_0x0bc1a4(r12);
    if (!r14) goto label_0x0c9e1c;
    r18 = DYMsg(r1, @selector(clearPageViewControllerBackgrounds:), arg1);
    return arg1;

label_0x0c9cfc: ;
label_0x0c9df8: ;
label_0x0c9dfc: ;
label_0x0c9e1c: ;
label_0x0c9e2c: ;
    return (DYVal)DYVal();
}

// [0x0c9e3c..0x0c9f04] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook, UIViewController
DYVal hook_or_fn_0x0c9e3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9e74;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0c9ed0;
    r4 = DYMsg(r1, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0c9ed4;
    r5 = DYMsg(r1, @selector(clearPageViewControllerBackgrounds:), arg1);
    r6 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg3, r6, arg1, arg3);
    if (!(r7 & 1)) goto label_0x0c9eec;
    r8 = DYMsg(r1, @selector(styleChildListViewController:), arg3);
    goto label_0x0c9eec;
    r9 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, arg3, r9, arg3, arg3);
    if (!(r10 & 1)) goto label_0x0c9eec;
    r11 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), arg3);
    return arg1;

label_0x0c9e74: ;
label_0x0c9ed0: ;
label_0x0c9ed4: ;
label_0x0c9eec: ;
    return (DYVal)DYVal();
}

// [0x0c9f04..0x0ca004] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook, UIViewController
DYVal hook_or_fn_0x0c9f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0c9f38;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(profileGlassEnabled));
    if (!r4) goto label_0x0c9fb0;
    r5 = DYMsg(r2, @selector(isUnderUserHomeVC:), arg1);
    if (!r5) goto label_0x0c9fb4;
    r6 = DYMsg(r2, @selector(clearPageViewControllerBackgrounds:), arg1);
    r7 = DYCallSDK(NSSelectorFromString, @"itemViewControllerAtIndex:", arg0[0x28], arg1, arg3);
    r8 = DYCallSDK(objc_opt_respondsToSelector, arg1, r7, arg1, arg3);
    if (!(r8 & 1)) goto label_0x0c9ff0;
    r9 = DYMsg(arg1, r7, arg3);
    r10 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, arg3, arg3);
    if (!(r11 & 1)) goto label_0x0c9fec;
    r12 = DYMsg(r2, @selector(styleChildListViewController:), r9);
    goto label_0x0c9fec;
    r13 = DYCallSDK(NSSelectorFromString, @"itemViewControllerAtIndex:", r10, r9, arg3);
    r14 = DYCallSDK(objc_opt_respondsToSelector, arg1, r13, r9, arg3);
    if (!(r14 & 1)) goto label_0x0c9ff0;
    r15 = DYMsg(arg1, r13, r9);
    r16 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16, r9, arg3);
    if (!(r17 & 1)) goto label_0x0c9fec;
    r18 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), r15);
    return arg1;

label_0x0c9f38: ;
label_0x0c9fb0: ;
label_0x0c9fb4: ;
label_0x0c9fec: ;
label_0x0c9ff0: ;
    return (DYVal)DYVal();
}

// [0x0ca004..0x0ca0f4] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca030;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0ca0cc;
    r4 = DYMsg(r1, @selector(userHomeVC));
    if (!r4) goto label_0x0ca0cc;
    r5 = DYMsg(r1, @selector(userHomeVC));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"tabListViewController"]);
    if (r6 != arg1) goto label_0x0ca0d0;
    r7 = DYMsg(r1, @selector(syncScrollLayoutWithTabListVC:scrollView:), arg1, arg3);
    goto label_0x0ca0dc;
    r8 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleTabListEvent:scrollView:), arg1, arg3);
    return arg1;

label_0x0ca030: ;
label_0x0ca0cc: ;
label_0x0ca0d0: ;
label_0x0ca0dc: ;
    return (DYVal)DYVal();
}

// [0x0ca0f4..0x0ca1d8] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca0f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca124;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0ca1b8;
    r4 = DYMsg(r1, @selector(userHomeVC));
    if (!r4) goto label_0x0ca1b8;
    r5 = DYMsg(r1, @selector(userHomeVC));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r5, @[@"tabListViewController"]);
    if (r6 != arg1) goto label_0x0ca1bc;
    r7 = DYMsg(r1, @selector(syncScrollLayoutWithTabListVC:scrollView:), arg1, 0);
    goto label_0x0ca1c4;
    r8 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleTabListEvent:scrollView:), arg1, 0);
    return arg1;

label_0x0ca124: ;
label_0x0ca1b8: ;
label_0x0ca1bc: ;
label_0x0ca1c4: ;
    return (DYVal)DYVal();
}

// [0x0ca1d8..0x0ca370] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca1d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca20c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(profileGlassEnabled));
    if (!r4) goto label_0x0ca34c;
    r5 = DYMsg(r2, @selector(userHomeVC));
    if (!r5) goto label_0x0ca34c;
    r6 = DYMsg(r2, @selector(userHomeVC));
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"tabListViewController"]);
    if (r7 != arg1) goto label_0x0ca350;
    r8 = DYMsg(r2, @selector(pendingSelectedTabIndex));
    if (((r8 >> 63) & 1)) goto label_0x0ca2d4;
    r9 = DYCallSDK(CACurrentMediaTime, r8, arg0[0x28], r6, @[@"tabListViewController"]);
    r10 = DYMsg(r2, @selector(pendingSelectedTabUntil));
    if (d8 <= d0) goto label_0x0ca2d4;
    r11 = DYMsg(r2, @selector(pendingSelectedTabIndex));
    if (arg3 != r11) goto label_0x0ca2dc;
    r12 = DYMsg(r2, @selector(setPendingSelectedTabUntil:), r6);
    r13 = DYMsg(r2, @selector(setPendingSelectedTabIndex:), -1);
    r14 = DYMsg(r2, @selector(updateProfileTabSelectionForNativeIndex:animated:), arg3, 1);

label_0x0ca2dc: ;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"selectedItemViewController"]);
    if (!r15) goto label_0x0ca308;
    r16 = DYMsg(r2, @selector(styleChildListViewController:), r15);
    r17 = DYCallSDK(dispatch_time, 0, 0x8583b00, r15, @[@"selectedItemViewController"]);
    r18 = DYCallSDK(dispatch_after, r17, dispatch_main_q, &local_0x0, @[@"selectedItemViewController"]);
    goto label_0x0ca35c;
    r19 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleTabListDidScrollToIndex:tabListVC:), r15, arg1);
    return arg1;

label_0x0ca20c: ;
label_0x0ca2d4: ;
label_0x0ca308: ;
label_0x0ca34c: ;
label_0x0ca350: ;
label_0x0ca35c: ;
    return (DYVal)DYVal();
}

// [0x0ca370..0x0ca4a0] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca3a0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0ca470;
    r4 = DYMsg(r1, @selector(isUnderUserHomeVC:), arg1);
    if (!r4) goto label_0x0ca474;
    r5 = DYMsg(arg1, @selector(isViewLoaded));
    if (!r5) goto label_0x0ca410;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(arg1, @selector(view));
    r8 = DYMsg(r7, @selector(setBackgroundColor:), r6);
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"scrollView", @"contentScrollView"]);
    r10 = DYMsg(objc_getClass("UIView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, arg1, @[@"scrollView", @"contentScrollView"]);
    if (!(r11 & 1)) goto label_0x0ca454;
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r9, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, arg2, r14, r12, @[@"scrollView", @"contentScrollView"]);
    if (!(r15 & 1)) goto label_0x0ca468;
    r16 = DYMsg(r1, @selector(styleChildListViewController:), arg2);
    goto label_0x0ca48c;
    r17 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, arg2, r17, arg2, @[@"scrollView", @"contentScrollView"]);
    if (!(r18 & 1)) goto label_0x0ca48c;
    r19 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleChildPostWorkVC:), arg2);
    return arg1;

label_0x0ca3a0: ;
label_0x0ca410: ;
label_0x0ca454: ;
label_0x0ca468: ;
label_0x0ca470: ;
label_0x0ca474: ;
label_0x0ca48c: ;
    return (DYVal)DYVal();
}

// [0x0ca4a0..0x0ca4f0] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0ca4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0[0x20], @[@"selectedItemViewController"]);
    if (!r1) goto label_0x0ca4dc;
    r2 = DYMsg(arg0[0x28], @selector(styleChildListViewController:), r1);

label_0x0ca4dc: ;
    r3 = DYMsg(v0, @selector(syncScrollLayoutWithTabListVC:scrollView:), v2, 0);
    return r1;
}

// [0x0ca4f0..0x0ca59c] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca4f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca514;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0ca584;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isMyProfileHeaderVC:), arg1);
    if (!r4) goto label_0x0ca588;
    r5 = DYMsg(arg1, @selector(view));
    r6 = hook_or_fn_0x0c0e64(r5, 1, arg1, arg3);
    r7 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r8 = DYMsg(r7, @selector(scheduleRefreshUI));
    goto label_0x0ca590;
    r9 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleHeaderContainerEvent:), arg1);

label_0x0ca590: ;
    return arg1;

label_0x0ca514: ;
label_0x0ca584: ;
label_0x0ca588: ;
    return (DYVal)DYVal();
}

// [0x0ca59c..0x0ca630] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca5c4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0ca618;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isMyProfileHeaderVC:), arg1);
    if (!r4) goto label_0x0ca61c;
    r5 = DYMsg(arg1, @selector(view));
    r6 = hook_or_fn_0x0c0e64(r5, 1, arg1, arg3);
    goto label_0x0ca624;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleHeaderContainerEvent:), arg1);

label_0x0ca624: ;
    return arg1;

label_0x0ca5c4: ;
label_0x0ca618: ;
label_0x0ca61c: ;
    return (DYVal)DYVal();
}

// [0x0ca630..0x0ca6bc] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca650;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0ca6a4;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isMyProfileHeaderVC:), arg1);
    if (!r4) goto label_0x0ca6a8;
    r5 = DYMsg(arg1, @selector(view));
    r6 = hook_or_fn_0x0c0e64(r5, 1, arg1, arg3);
    goto label_0x0ca6b0;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleHeaderContainerEvent:), arg1);

label_0x0ca6b0: ;
    return arg1;

label_0x0ca650: ;
label_0x0ca6a4: ;
label_0x0ca6a8: ;
    return (DYVal)DYVal();
}

// [0x0ca6bc..0x0ca754] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca6e8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGlassEnabled));
    if (!(r2 & 1)) goto label_0x0ca73c;
    r3 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(isMyProfileHeaderVC:), arg1);
    if (!r4) goto label_0x0ca740;
    r5 = DYMsg(arg1, @selector(view));
    r6 = hook_or_fn_0x0c0e64(r5, 1, arg1, arg3);
    goto label_0x0ca748;
    r7 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleHeaderContainerEvent:), arg1);

label_0x0ca748: ;
    return arg1;

label_0x0ca6e8: ;
label_0x0ca73c: ;
label_0x0ca740: ;
    return (DYVal)DYVal();
}

// [0x0ca754..0x0ca818] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca784;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isMyProfileHeaderVC:), arg1);
    if (!r2) goto label_0x0ca800;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(profileGlassEnabled));
    if (!r4) goto label_0x0ca7dc;
    r5 = DYMsg(arg1, @selector(isViewLoaded));
    if (!r5) goto label_0x0ca7e0;
    r6 = DYMsg(arg1, @selector(view));
    r7 = hook_or_fn_0x0c0e64(r6, 1, arg1, arg3);

label_0x0ca7e0: ;
    r8 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r9 = DYMsg(r8, @selector(scheduleRefreshUI));
    goto label_0x0ca808;
    r10 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleHeaderContainerEvent:), arg1);
    return arg1;

label_0x0ca784: ;
label_0x0ca7dc: ;
label_0x0ca800: ;
label_0x0ca808: ;
    return (DYVal)DYVal();
}

// [0x0ca818..0x0ca8cc] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v3, v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca848;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x0ca850;

label_0x0ca848: ;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!(r3 & 1)) goto label_0x0ca8a8;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(isMyProfileHeaderVC:), arg1);
    if (!r5) goto label_0x0ca8ac;
    r6 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r7 = DYMsg(r6, @selector(reportedNativeHeaderHeightForVC:), arg1);
    goto label_0x0ca8bc;
    r8 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(reportedHeaderHeightForHeaderVC:fallback:), arg1, v3);
    return arg1;

label_0x0ca850: ;
label_0x0ca8a8: ;
label_0x0ca8ac: ;
label_0x0ca8bc: ;
    return (DYVal)DYVal();
}

// [0x0ca8cc..0x0ca980] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca8cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v3, v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca8fc;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x0ca904;

label_0x0ca8fc: ;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!(r3 & 1)) goto label_0x0ca95c;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(isMyProfileHeaderVC:), arg1);
    if (!r5) goto label_0x0ca960;
    r6 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r7 = DYMsg(r6, @selector(reportedNativeHeaderHeightForVC:), arg1);
    goto label_0x0ca970;
    r8 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(reportedHeaderHeightForHeaderVC:fallback:), arg1, v3);
    return arg1;

label_0x0ca904: ;
label_0x0ca95c: ;
label_0x0ca960: ;
label_0x0ca970: ;
    return (DYVal)DYVal();
}

// [0x0ca980..0x0caa84] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0ca980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ca9b0;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!(r3 & 1)) goto label_0x0caa6c;
    r4 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(isMyProfileHeaderVC:), arg1);
    if (!r5) goto label_0x0caa70;
    r6 = DYMsg(arg1, @selector(view));
    r7 = hook_or_fn_0x0c0e64(r6, 1, arg1, arg3);
    r8 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r9 = DYMsg(r8, @selector(userHomeVC));
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r9, @[@"tabListViewController"]);
    r11 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r12 = DYMsg(r11, @selector(syncScrollLayoutWithTabListVC:scrollView:), r10, 0);
    goto label_0x0caa78;
    r13 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleHeaderContainerEvent:), arg1);

label_0x0caa78: ;
    return arg1;

label_0x0ca9b0: ;
label_0x0caa6c: ;
label_0x0caa70: ;
    return (DYVal)DYVal();
}

// [0x0caa84..0x0cac8c] // Refs: TKKSBackgroundView, TKKSConfig, TKKSProfileCoordinator, UIColor
DYVal hook_or_fn_0x0caa84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setPrimaryHomeTabVC:), arg1);
    r3 = DYMsg(r1, @selector(userHomeVC));
    if (r3 == arg1) goto label_0x0caadc;
    r4 = DYMsg(r1, @selector(clearProfileTabMapping));
    r5 = DYMsg(r1, @selector(setMySegmentView:), 0);
    r6 = DYMsg(r1, @selector(setUserHomeVC:), arg1);
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(profileGlassEnabled));
    if (!r8) goto label_0x0cac6c;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(arg1, @selector(view));
    r11 = DYMsg(r10, @selector(setBackgroundColor:), r9);
    r12 = DYMsg(r1, @selector(backgroundView));
    if (r12) goto label_0x0cabc4;
    r13 = DYMsg(arg1, @selector(view));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYMsg(DYMsg(objc_getClass("TKKSBackgroundView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg(r1, @selector(setBackgroundView:), r15);
    r17 = DYMsg(r1, @selector(backgroundView));
    r18 = DYMsg(r17, @selector(setWallpaperScope:), 2);
    r19 = DYMsg(r1, @selector(backgroundView));
    r20 = DYMsg(r19, @selector(setTag:), 0xbdf75);
    r21 = DYMsg(r1, @selector(backgroundView));
    r22 = DYMsg(r21, @selector(setAutoresizingMask:), 18);

label_0x0cabc4: ;
    r23 = DYMsg(r1, @selector(backgroundView));
    r24 = DYMsg(r23, @selector(superview));
    r25 = DYMsg(arg1, @selector(view));
    if (r24 == r25) goto label_0x0cac6c;
    r26 = DYMsg(arg1, @selector(view));
    r27 = DYMsg(r26, @selector(bounds));
    r28 = DYMsg(r1, @selector(backgroundView));
    r29 = DYMsg(r28, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r30 = DYMsg(arg1, @selector(view));
    r31 = DYMsg(r1, @selector(backgroundView));
    r32 = DYMsg(r30, @selector(insertSubview:atIndex:), r31, 0);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cac78;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), r31, 0);
    r33 = DYMsg(r1, @selector(refreshAllProfileUI));
    return arg1;

label_0x0caadc: ;
label_0x0cac6c: ;
label_0x0cac78: ;
    return (DYVal)DYVal();
}

// [0x0cac8c..0x0cad20] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cac8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setPrimaryHomeTabVC:), arg1);
    r3 = DYMsg(r1, @selector(userHomeVC));
    if (r3 == arg1) goto label_0x0cacec;
    r4 = DYMsg(r1, @selector(clearProfileTabMapping));
    r5 = DYMsg(r1, @selector(setMySegmentView:), 0);
    r6 = DYMsg(r1, @selector(setUserHomeVC:), arg1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cad08;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);

label_0x0cad08: ;
    r7 = DYMsg(r1, @selector(refreshAllProfileUI));
    return arg1;

label_0x0cacec: ;
    return (DYVal)DYVal();
}

// [0x0cad20..0x0cae24] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cad20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cad4c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, v30);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setPrimaryHomeTabVC:), arg1);
    r3 = DYMsg(r1, @selector(setUserHomeVC:), arg1);
    r4 = DYMsg(r1, @selector(setProfileShortcutsVisible:), 1);
    r5 = DYMsg(r1, @selector(scheduleRefreshUI));
    r6 = DYCallSDK(dispatch_time, 0, 0xee6b280, 1, v30);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x28, v30);
    r8 = DYMsg(r1, @selector(didAutoJumpFromHiddenProfileTab));
    if (!r8) goto label_0x0cae10;
    r9 = DYMsg(r1, @selector(didHydrateColdStartMergedTab));
    if ((r9 & 1)) goto label_0x0cae10;
    r10 = DYCallSDK(CACurrentMediaTime, r9, dispatch_main_q, &local_0x28, v30);
    r11 = DYMsg(r1, @selector(coldStartMergedTabGuardUntil));
    if (d8 <= d0) goto label_0x0cae10;
    r12 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, &local_0x28, v30);
    return arg1;

label_0x0cad4c: ;
label_0x0cae10: ;
    return (DYVal)DYVal();
}

// [0x0cae24..0x0caec0] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cae24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(userHomeVC));
    if (r2 != arg1) goto label_0x0caea4;
    r3 = DYMsg(r1, @selector(setProfileShortcutsVisible:), 0);
    r4 = DYMsg(r1, @selector(shortcutsView));
    r5 = DYMsg(r4, @selector(collapseShortcuts));
    r6 = DYMsg(r1, @selector(shortcutsView));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0caeb0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0caea4: ;
label_0x0caeb0: ;
    return (DYVal)DYVal();
}

// [0x0caec0..0x0cb004] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0caec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    double d0 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0caee4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), v30, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(userHomeVC));
    if (r2 != arg1) goto label_0x0caff0;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(profileGlassEnabled));
    if (!r4) goto label_0x0caff4;
    r5 = DYMsg(r1, @selector(enforceNativeSilenceDuringScroll));
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"tabListViewController", @"currentTabListViewController"]);
    r7 = DYMsg(r1, @selector(syncScrollLayoutWithTabListVC:scrollView:), r6, 0);
    r8 = DYMsg(arg1, @selector(view));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYMsg(r1, @selector(lastLayoutBoundsSize));
    if (d0 > 0.5) goto label_0x0cafe4;
    r11 = DYMsg(r1, @selector(lastLayoutBoundsSize));
    if (d0 > 0.5) goto label_0x0cafe4;
    r12 = DYMsg(r1, @selector(navBar));
    if (!r12) goto label_0x0cafe4;
    r13 = DYMsg(r1, @selector(editorialHeaderView));
    if (!r13) goto label_0x0cafe0;
    r14 = DYMsg(r1, @selector(tabPillBar));
    if (!r14) goto label_0x0cafe4;
    goto label_0x0caff0;
    r15 = DYMsg(r1, @selector(setLastLayoutBoundsSize:), r6);
    r16 = DYMsg(r1, @selector(scheduleRefreshUI));
    return arg1;

label_0x0caee4: ;
label_0x0cafe0: ;
label_0x0cafe4: ;
label_0x0caff0: ;
label_0x0caff4: ;
    return (DYVal)DYVal();
}

// [0x0cb004..0x0cb220] // Refs: TKKSBackgroundView, TKKSConfig, TKKSProfileCoordinator, UIColor
DYVal hook_or_fn_0x0cb004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x0bc53c(arg1, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    if (!r1) goto label_0x0cb1f4;
    r3 = DYMsg(r2, @selector(userHomeVC));
    if (r3 == arg1) goto label_0x0cb064;
    r4 = DYMsg(r2, @selector(clearProfileTabMapping));
    r5 = DYMsg(r2, @selector(setMySegmentView:), 0);
    r6 = DYMsg(r2, @selector(setUserHomeVC:), arg1);
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(profileGlassEnabled));
    if (!r8) goto label_0x0cb1f4;
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(arg1, @selector(view));
    r11 = DYMsg(r10, @selector(setBackgroundColor:), r9);
    r12 = DYMsg(r2, @selector(backgroundView));
    if (r12) goto label_0x0cb14c;
    r13 = DYMsg(arg1, @selector(view));
    r14 = DYMsg(r13, @selector(bounds));
    r15 = DYMsg(DYMsg(objc_getClass("TKKSBackgroundView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg(r2, @selector(setBackgroundView:), r15);
    r17 = DYMsg(r2, @selector(backgroundView));
    r18 = DYMsg(r17, @selector(setWallpaperScope:), 2);
    r19 = DYMsg(r2, @selector(backgroundView));
    r20 = DYMsg(r19, @selector(setTag:), 0xbdf75);
    r21 = DYMsg(r2, @selector(backgroundView));
    r22 = DYMsg(r21, @selector(setAutoresizingMask:), 18);

label_0x0cb14c: ;
    r23 = DYMsg(r2, @selector(backgroundView));
    r24 = DYMsg(r23, @selector(superview));
    r25 = DYMsg(arg1, @selector(view));
    if (r24 == r25) goto label_0x0cb1f4;
    r26 = DYMsg(arg1, @selector(view));
    r27 = DYMsg(r26, @selector(bounds));
    r28 = DYMsg(r2, @selector(backgroundView));
    r29 = DYMsg(r28, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r30 = DYMsg(arg1, @selector(view));
    r31 = DYMsg(r2, @selector(backgroundView));
    r32 = DYMsg(r30, @selector(insertSubview:atIndex:), r31, 0);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb200;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), r31, 0);
    r33 = hook_or_fn_0x0bc53c(arg1, @selector(viewDidLoad), r31, 0);
    if (!r33) goto label_0x0cb210;
    r34 = DYMsg(r2, @selector(setUserHomeVC:), arg1);
    r35 = DYMsg(r2, @selector(refreshAllProfileUI));
    return arg1;

label_0x0cb064: ;
label_0x0cb1f4: ;
label_0x0cb200: ;
label_0x0cb210: ;
    return (DYVal)DYVal();
}

// [0x0cb220..0x0cb2b8] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cb220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = hook_or_fn_0x0bc53c(arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x0cb284;
    r3 = DYMsg(r1, @selector(userHomeVC));
    if (r3 == arg1) goto label_0x0cb280;
    r4 = DYMsg(r1, @selector(clearProfileTabMapping));
    r5 = DYMsg(r1, @selector(setMySegmentView:), 0);
    r6 = DYMsg(r1, @selector(setUserHomeVC:), arg1);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb298;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r7 = hook_or_fn_0x0bc53c(arg1, @selector(viewWillAppear:), arg2, arg3);
    if (!r7) goto label_0x0cb2a8;
    r8 = DYMsg(r1, @selector(setUserHomeVC:), arg1);
    r9 = DYMsg(r1, @selector(refreshAllProfileUI));
    return arg1;

label_0x0cb280: ;
label_0x0cb284: ;
label_0x0cb298: ;
label_0x0cb2a8: ;
    return (DYVal)DYVal();
}

// [0x0cb2b8..0x0cb31c] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cb2b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb2e0;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, arg3);
    r1 = hook_or_fn_0x0bc53c(arg1, @selector(viewDidAppear:), arg2, arg3);
    if (!r1) goto label_0x0cb310;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setUserHomeVC:), arg1);
    r4 = DYMsg(r2, @selector(setProfileShortcutsVisible:), 1);
    r5 = DYMsg(r2, @selector(scheduleRefreshUI));

label_0x0cb310: ;
    return arg1;

label_0x0cb2e0: ;
    return (DYVal)DYVal();
}

// [0x0cb31c..0x0cb444] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cb31c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(userHomeVC));
    if (r2 != arg1) goto label_0x0cb420;
    r3 = DYMsg(r1, @selector(setProfileShortcutsVisible:), 0);
    r4 = DYMsg(r1, @selector(shortcutsView));
    r5 = DYMsg(r4, @selector(collapseShortcuts));
    r6 = DYMsg(r1, @selector(shortcutsView));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    r8 = DYMsg(arg1, @selector(isMovingFromParentViewController));
    if ((r8 & 1)) goto label_0x0cb3b0;
    r9 = DYMsg(arg1, @selector(isBeingDismissed));
    if (!r9) goto label_0x0cb420;

label_0x0cb3b0: ;
    r10 = DYMsg(r1, @selector(primaryHomeTabVC));
    if (!r10) goto label_0x0cb420;
    r11 = DYMsg(r1, @selector(clearProfileTabMapping));
    r12 = DYMsg(r1, @selector(setMySegmentView:), 0);
    r13 = DYMsg(r1, @selector(primaryHomeTabVC));
    r14 = DYMsg(r1, @selector(setUserHomeVC:), r13);
    r15 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r13);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb434;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillDisappear:), arg2);
    return arg1;

label_0x0cb420: ;
label_0x0cb434: ;
    return (DYVal)DYVal();
}

// [0x0cb444..0x0cb590] // Refs: TKKSConfig, TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0cb444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    double d0 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb468;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), v30, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(userHomeVC));
    if (r2 != arg1) goto label_0x0cb57c;
    r3 = hook_or_fn_0x0bc53c(arg1, @selector(viewDidLayoutSubviews), v30, arg3);
    if (!r3) goto label_0x0cb57c;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(profileGlassEnabled));
    if (!r5) goto label_0x0cb580;
    r6 = DYMsg(r1, @selector(enforceNativeSilenceDuringScroll));
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"tabListViewController", @"currentTabListViewController"]);
    r8 = DYMsg(r1, @selector(syncScrollLayoutWithTabListVC:scrollView:), r7, 0);
    r9 = DYMsg(arg1, @selector(view));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYMsg(r1, @selector(lastLayoutBoundsSize));
    if (d0 > 0.5) goto label_0x0cb570;
    r12 = DYMsg(r1, @selector(lastLayoutBoundsSize));
    if (d0 > 0.5) goto label_0x0cb570;
    r13 = DYMsg(r1, @selector(navBar));
    if (!r13) goto label_0x0cb570;
    r14 = DYMsg(r1, @selector(editorialHeaderView));
    if (!r14) goto label_0x0cb56c;
    r15 = DYMsg(r1, @selector(tabPillBar));
    if (!r15) goto label_0x0cb570;
    goto label_0x0cb57c;
    r16 = DYMsg(r1, @selector(setLastLayoutBoundsSize:), r7);
    r17 = DYMsg(r1, @selector(scheduleRefreshUI));
    return arg1;

label_0x0cb468: ;
label_0x0cb56c: ;
label_0x0cb570: ;
label_0x0cb57c: ;
label_0x0cb580: ;
    return (DYVal)DYVal();
}

// [0x0cb590..0x0cb600] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cb590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb5b4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setUserHomeVC:), arg1);
    r3 = DYMsg(r1, @selector(scheduleRefreshUI));
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x0cb5b4: ;
    return (DYVal)DYVal();
}

// [0x0cb600..0x0cb640] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cb600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb61c;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(scheduleRefreshUI));
    return r2;

label_0x0cb61c: ;
    return (DYVal)DYVal();
}

// [0x0cb640..0x0cb738] // Refs: TKKSConfig, TKKSProfileCoordinator
DYVal hook_or_fn_0x0cb640(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGlassEnabled));
    if (!r3) goto label_0x0cb700;
    r4 = DYMsg(r1, @selector(userHomeVC));
    if (r4 != arg1) goto label_0x0cb6fc;
    r5 = DYMsg(r1, @selector(backgroundView));
    if (!r5) goto label_0x0cb6fc;
    r6 = DYMsg(r1, @selector(backgroundView));
    r7 = DYMsg(r6, @selector(isHidden));
    if ((r7 & 1)) goto label_0x0cb704;
    r8 = DYMsg(r1, @selector(backgroundView));
    r9 = DYMsg(r8, @selector(isTopLightBackdrop));
    goto label_0x0cb724;
    if (!((r9 != 0) ? 3 : (0 + 1))[0x20][0x8][0x18]) goto label_0x0cb720;
    return (((r9 != 0) ? 3 : (0 + 1))[0x20][0x8][0x18])(arg1, @selector(preferredStatusBarStyle), v30, arg3);
    goto label_0x0cb724;

label_0x0cb720: ;
    return 0;

label_0x0cb6fc: ;
label_0x0cb700: ;
label_0x0cb704: ;
label_0x0cb724: ;
    return (DYVal)DYVal();
}

// [0x0cb738..0x0cb798]
DYVal hook_or_fn_0x0cb738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = DYMsg(arg0[0x20], @selector(didAutoJumpFromHiddenProfileTab));
    if (!r1) goto label_0x0cb760;
    r2 = DYMsg(arg0[0x20], @selector(didHydrateColdStartMergedTab));
    if (!(r2 & 1)) goto label_0x0cb768;

label_0x0cb760: ;
    goto label_0x0cb77c;

label_0x0cb768: ;
    r3 = DYCallSDK(CACurrentMediaTime);
    r4 = DYMsg(arg0[0x20], @selector(coldStartMergedTabGuardUntil));

label_0x0cb77c: ;
    return DYMsg(arg0[0x20], @selector(refreshActiveMergedTabIfNeededWithLanding:reason:), v2, @"fullUserUpdate");
}

// [0x0cb798..0x0cb7a0]
DYVal hook_or_fn_0x0cb798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshAllProfileUI));
}

// [0x0cb7a0..0x0cb910] // Refs: TKKSConfig
DYVal hook_or_fn_0x0cb7a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsg(arg0[0x20], @selector(userHomeVC));
    if (!r1) goto label_0x0cb8d0;
    r2 = DYMsg(r1, @selector(isViewLoaded));
    if (!r2) goto label_0x0cb8d0;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(profileGlassEnabled));
    if (!r4) goto label_0x0cb8d0;
    r5 = DYMsg(arg0[0x20], @selector(backgroundView));
    r6 = DYMsg(r5, @selector(externalThemeImage));
    r7 = DYMsg(arg0[0x20], @selector(backgroundView));
    r8 = DYMsg(r7, @selector(isLightBackdrop));
    r9 = DYMsg(arg0[0x20], @selector(backgroundView));
    r10 = DYMsg(r9, @selector(isTopLightBackdrop));
    r11 = DYMsg(r1, @selector(view));
    r12 = DYMsg(arg0[0x20], @selector(syncExternalThemeBackgroundInHomeView:enabled:), r11, 1);
    r13 = DYMsg(arg0[0x20], @selector(backgroundView));
    r14 = DYMsg(r13, @selector(externalThemeImage));
    if (r14 != r6) goto label_0x0cb8bc;
    r15 = DYMsg(arg0[0x20], @selector(backgroundView));
    r16 = DYMsg(r15, @selector(isLightBackdrop));
    if (r8 == r16) goto label_0x0cb8dc;

label_0x0cb8c4: ;
    r17 = DYMsg(arg0[0x20], @selector(applyProfileBackdropContrast));

label_0x0cb8d0: ;
    return r1;

label_0x0cb8dc: ;
    r18 = DYMsg(arg0[0x20], @selector(backgroundView));
    r19 = DYMsg(r18, @selector(isTopLightBackdrop));
    if (r10 != r19) goto label_0x0cb8c4;
    goto label_0x0cb8cc;

label_0x0cb8bc: ;
label_0x0cb8cc: ;
    return (DYVal)DYVal();
}

// [0x0cb910..0x0cb924]
DYVal hook_or_fn_0x0cb910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshActiveMergedTabIfNeededWithLanding:reason:), 1, @"viewDidAppear");
}

// [0x0cb924..0x0cb9e0] // Refs: TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0cb924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cb94c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(userHomeVC));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"profileContext"]);
    if (!r3) goto label_0x0cb9c8;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg2, @[@"profileContext"]);
    if (r4 != r3) goto label_0x0cb9c8;
    r5 = DYMsg(r1, @selector(setAllFunctionsCard:), arg1);
    return arg1;

label_0x0cb94c: ;
label_0x0cb9c8: ;
    return (DYVal)DYVal();
}

// [0x0cb9e0..0x0cbab4] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0cb9e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cba0c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(userHomeVC));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"profileContext"]);
    if (!r3) goto label_0x0cba80;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg2, @[@"profileContext"]);
    if (r4 == r3) goto label_0x0cba90;
    r5 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleExtensionAreaContainer:headerContext:), arg1, arg2);
    goto label_0x0cba98;
    r6 = DYMsg(r1, @selector(setNativeShortcutsContainer:), arg1);
    return arg1;

label_0x0cba0c: ;
label_0x0cba80: ;
label_0x0cba90: ;
label_0x0cba98: ;
    return (DYVal)DYVal();
}

// [0x0cbab4..0x0cbb80] // Refs: TKKSProfileCoordinator, TKKSRuntime, TKKSUserDetailHook
DYVal hook_or_fn_0x0cbab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cbadc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(userHomeVC));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r2, @[@"profileContext"]);
    if (!r3) goto label_0x0cbb50;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg2, @[@"profileContext"]);
    if (r4 == r3) goto label_0x0cbb60;
    r5 = DYMsg(objc_getClass("TKKSUserDetailHook"), @selector(handleExtensionAreaKMPHost:headerContext:), arg1, arg2);
    goto label_0x0cbb68;
    r6 = DYMsg(r1, @selector(setNativeShortcutsPageHost:), arg1);
    return arg1;

label_0x0cbadc: ;
label_0x0cbb50: ;
label_0x0cbb60: ;
label_0x0cbb68: ;
    return (DYVal)DYVal();
}

// [0x0cbb80..0x0cbbfc] // Refs: TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0cbb80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cbba8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    if (!arg2) goto label_0x0cbbc8;
    r2 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg2);
    if ((r2 & 1)) goto label_0x0cbbdc;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if (!r3) goto label_0x0cbbe4;
    r4 = DYMsg(r1, @selector(setNativeStoryPublishController:), arg1);
    return arg1;

label_0x0cbba8: ;
label_0x0cbbc8: ;
label_0x0cbbdc: ;
label_0x0cbbe4: ;
    return (DYVal)DYVal();
}

// [0x0cbbfc..0x0cbc70] // Refs: TKKSProfileCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0cbbfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cbc28;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (!(arg1 & 1)) goto label_0x0cbc28;
    goto label_0x0cbc40;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), arg1, @[@"isCurrentUser"], 0);
    if (!r1) goto label_0x0cbc60;
    r2 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(setNativeStoryPublishController:), arg1);
    return 0;

label_0x0cbc28: ;
label_0x0cbc40: ;
label_0x0cbc60: ;
    return (DYVal)DYVal();
}

// [0x0cbc70..0x0cbcc0] // Refs: TKKSProfileCoordinator
DYVal hook_or_fn_0x0cbc70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0cbc8c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSProfileCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isViewInMyProfileHome:), arg1);
    if (!r2) goto label_0x0cbcb0;
    r3 = DYMsg(r1, @selector(polishProfileSubtabBackground:), arg1);
    return arg1;

label_0x0cbc8c: ;
label_0x0cbcb0: ;
    return (DYVal)DYVal();
}

// [0x0cc144..0x0cc1d0]
DYVal hook_or_fn_0x0cc144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 1);
    r3 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 2);
    r4 = DKMakeSwitchSettingItem(r1, r2, r3, arg3);
    r5 = DKSettingsAttachOnChangeBlock(r4, __global_block_0x0cc9dc, r3, arg3);
    return r5;
}

// [0x0cc1d0..0x0cc254] // Keys: DYInsChatRemoveUnread | Refs: NSNumber
DYVal hook_or_fn_0x0cc1d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), arg2);
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde8, r1, 1);
    r3 = DKPrefBool(@"DYInsChatRemoveUnread", 0x88bde8, r1, 1);
    if (!r3) goto label_0x0cc230;
    r4 = hook_or_fn_0x4e4b60(arg0, 0x88bde8, r1, 1);

label_0x0cc230: ;
    r5 = (g_data_0x88d070)(arg0, arg1, ((r4 == 0) ? DYVal(arg2 ) : DYVal(0)));
    return hook_or_fn_0x0cc96c(arg0, arg1, ((r4 == 0) ? DYVal(arg2 ) : DYVal(0)));
}

// [0x0cc254..0x0cc280]
DYVal hook_or_fn_0x0cc254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88d078)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0cc96c(arg0, arg1, arg2, arg3);
}

// [0x0cc280..0x0cc30c] // Keys: DYInsChatRemoveBack
DYVal hook_or_fn_0x0cc280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    r1 = DKPrefBool(@"DYInsChatRemoveBack", arg1, arg2, v30);
    if (!r1) goto label_0x0cc2e0;
    r2 = hook_or_fn_0x4e4b60(arg0, arg1, arg2, v30);
    if (!r2) goto label_0x0cc2e0;
    r3 = DYMsg(arg0, @selector(backButton));
    r4 = DYMsg(r3, @selector(frame));
    r5 = DYCallSDK(CGRectContainsPoint, r4, arg1, arg2, v30);
    if (!(r5 & 1)) goto label_0x0cc2e0;
    goto label_0x0cc2fc;

label_0x0cc2e0: ;
    r6 = (g_data_0x88d080)(arg0, 0, arg2);
    return r6;

label_0x0cc2fc: ;
    return (DYVal)DYVal();
}

// [0x0cc30c..0x0cc418] // Keys: DYInsChatRemoveBack, DYInsChatRemoveUnread
DYVal hook_or_fn_0x0cc30c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d8 = 0.0;
    r1 = (g_data_0x88d090)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0cc3bc;
    r2 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x0cc3bc;
    r3 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bde8, arg2, arg3);
    if (!r3) goto label_0x0cc384;
    r4 = DYMsg(r3, @selector(longLongValue));
    r5 = DYMsg(r1, @selector(updateWithCount:), r4);

label_0x0cc384: ;
    r6 = hook_or_fn_0x0cc96c(r1);
    r7 = DKPrefBool(@"DYInsChatRemoveBack");
    if (!r7) goto label_0x0cc3f4;
    r8 = DKPrefBool(@"DYInsChatRemoveUnread");
    if ((r8 & 1)) goto label_0x0cc400;
    r9 = DYMsg(r1, @selector(unreadCountView));
    r10 = DYMsg(r9, @selector(isHidden));
    if (!r10) goto label_0x0cc3c8;
    goto label_0x0cc400;
    goto label_0x0cc408;

label_0x0cc3c8: ;
    r11 = DYMsg(r1, @selector(unreadCountView));
    r12 = DYMsg(r11, @selector(alpha));
    if (d8 <= 0.01) goto label_0x0cc400;
    goto label_0x0cc404;

label_0x0cc400: ;
    return 0;

label_0x0cc3bc: ;
label_0x0cc3f4: ;
label_0x0cc404: ;
label_0x0cc408: ;
    return (DYVal)DYVal();
}

// [0x0cc418..0x0cc464] // Keys: DYInsChatRemoveOnline
DYVal hook_or_fn_0x0cc418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d0a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0cc728(arg0, @"DYInsChatRemoveOnline", arg2, arg3);
    return ((r2 != 0) ? DYVal(0 ) : DYVal(r1));
}

// [0x0cc464..0x0cc490]
DYVal hook_or_fn_0x0cc464(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88d0b0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0cc770(arg0, arg1, arg2, arg3);
}

// [0x0cc490..0x0cc4c8]
DYVal hook_or_fn_0x0cc490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d0b8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0cc770(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x0cc4c8..0x0cc514] // Keys: DYInsChatRemoveCall
DYVal hook_or_fn_0x0cc4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d0c8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0cc728(arg0, @"DYInsChatRemoveCall", arg2, arg3);
    return ((r2 != 0) ? DYVal(0 ) : DYVal(r1));
}

// [0x0cc514..0x0cc550] // Keys: DYInsChatRemoveMenu
DYVal hook_or_fn_0x0cc514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d0d8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0cc728(arg0, @"DYInsChatRemoveMenu", arg2, arg3);
    return ((r2 != 0) ? DYVal(0 ) : DYVal(r1));
}

// [0x0cc550..0x0cc58c] // Keys: DYInsChatRemoveMenu
DYVal hook_or_fn_0x0cc550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d0e8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0cc728(arg0, @"DYInsChatRemoveMenu", arg2, arg3);
    return ((r2 != 0) ? DYVal(0 ) : DYVal(r1));
}

// [0x0cc58c..0x0cc5cc] // Keys: DYInsChatRemoveMenu
DYVal hook_or_fn_0x0cc58c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x0cc728(arg0, @"DYInsChatRemoveMenu", arg2, arg3);
    if (!(r1 & 1)) goto label_0x0cc5b8;
    return r1;

label_0x0cc5b8: ;
    return (g_data_0x88d0f8)(arg0, arg1, g_data_0x88d0f8);
}

// [0x0cc5cc..0x0cc63c] // Keys: DYInsChatGroupZoneNoAutoExpand
DYVal hook_or_fn_0x0cc5cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88d100)(arg0, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsChatGroupZoneNoAutoExpand", arg1, arg2, arg3);
    if (!r2) goto label_0x0cc634;
    r3 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x0cc634;
    r4 = DYMsg(arg0, @selector(isGroupZoneExpanded));
    if (!r4) goto label_0x0cc634;
    return DYMsg(arg0, @selector(toggleGroupZoneExpanded:), 0);

label_0x0cc634: ;
    return v0;
}

// [0x0cc63c..0x0cc668]
DYVal hook_or_fn_0x0cc63c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88d110)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0cc6d4(arg0, arg1, arg2, arg3);
}

// [0x0cc668..0x0cc6d4] // Keys: DYInsChatRemoveMenu
DYVal hook_or_fn_0x0cc668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsChatRemoveMenu", arg1, arg2, arg3);
    if (!r1) goto label_0x0cc6a8;
    r2 = hook_or_fn_0x4e4b60(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x0cc6a8;
    goto label_0x0cc6c4;

label_0x0cc6a8: ;
    r3 = (g_data_0x88d118)(arg0, 0, arg2);
    return r3;

label_0x0cc6c4: ;
    return (DYVal)DYVal();
}

// [0x0cc6d4..0x0cc728] // Keys: DYInsChatRemoveMenu
DYVal hook_or_fn_0x0cc6d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4e4b60(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0cc71c;
    r2 = DYMsg(g_data_0x88d060, @selector(addObject:), arg0);
    r3 = DKPrefBool(@"DYInsChatRemoveMenu", arg1, arg0, arg3);
    r4 = hook_or_fn_0x02cdb8(arg0, arg1, arg0, arg3);

label_0x0cc71c: ;
    return arg0;
}

// [0x0cc728..0x0cc770]
DYVal hook_or_fn_0x0cc728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x0cc75c;
    r2 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    goto label_0x0cc760;

label_0x0cc75c: ;
    return 0;

label_0x0cc760: ;
    return (DYVal)DYVal();
}

// [0x0cc770..0x0cc7e4] // Keys: DYInsChatRemoveOnline
DYVal hook_or_fn_0x0cc770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0cc7d8;
    r2 = DYMsg(g_data_0x88d058, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(onlineDotView));
    r4 = DKPrefBool(@"DYInsChatRemoveOnline", arg1, arg0, arg3);
    r5 = hook_or_fn_0x02d0ac(r3, arg1, arg0, arg3);
    r6 = hook_or_fn_0x0cc7e4(arg0, arg1, arg0, arg3);

label_0x0cc7d8: ;
    return arg0;
}

// [0x0cc7e4..0x0cc96c] // Keys: DYInsChatRemoveOnline
DYVal hook_or_fn_0x0cc7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0;
    r1 = DYMsg(arg0, @selector(onlineDotView));
    r2 = DKPrefBool(@"DYInsChatRemoveOnline", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x0cc820;
    goto label_0x0cc8d0;
    r3 = DYMsg(r1, @selector(superview));
    if (!r3) goto label_0x0cc874;
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bdcc, kCFBooleanTrue, arg3);
    if (r4) goto label_0x0cc880;
    r5 = DYMsg(r3, @selector(superview));
    if (r5) goto label_0x0cc844;
    goto label_0x0cc8a8;

label_0x0cc880: ;
    r6 = DYMsg(v0, @selector(onlineDot));
    if (r6 == r1) goto label_0x0cc814;

label_0x0cc8a8: ;
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde9);
    if (!r7) goto label_0x0cc95c;

label_0x0cc8d0: ;
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde9, 1);
    r9 = DYMsg(arg0, @selector(contentView));
    r10 = DYMsg(r9, @selector(layer));
    if ((0 & 1)) goto label_0x0cc930;
    if (!r1) goto label_0x0cc930;
    r11 = DYMsg(r1, @selector(isHidden));
    if (!(r11 & 1)) goto label_0x0cc91c;
    goto label_0x0cc930;

label_0x0cc91c: ;
    r12 = DYMsg(arg0, @selector(notchLayer));

label_0x0cc930: ;
    r13 = DYMsg(r10, @selector(mask));
    if (r13 == r12) goto label_0x0cc954;
    r14 = DYMsg(r10, @selector(setMask:), r12);
    return arg0;

label_0x0cc814: ;
label_0x0cc820: ;
label_0x0cc844: ;
label_0x0cc874: ;
label_0x0cc954: ;
label_0x0cc95c: ;
    return (DYVal)DYVal();
}

// [0x0cc96c..0x0cc9dc] // Keys: DYInsChatRemoveBack
DYVal hook_or_fn_0x0cc96c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4e4b60(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x0cc9d0;
    r2 = DYMsg(g_data_0x88d050, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(backButton));
    r4 = DKPrefBool(@"DYInsChatRemoveBack", arg1, arg0, arg3);
    r5 = hook_or_fn_0x02d0ac(r3, arg1, arg0, arg3);

label_0x0cc9d0: ;
    return arg0;
}

// [0x0cc9dc..0x0cc9e0] // GlobalBlock struct @ 0x73d1a8
DYVal __global_block_invoke_0x0cc9dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x027b74(arg0, arg1, arg2, arg3);
}

// [0x0cc9e0..0x0cca84]
DYVal hook_or_fn_0x0cc9e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x0cca6c;
    r1 = DYMsg(g_data_0x88d058, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x0cca68;

label_0x0cca20: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x0cca30;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(onlineDotView));
    if (r4 != arg0) goto label_0x0cca54;
    r5 = hook_or_fn_0x0cc7e4((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x0cca24;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x0cca20;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0cca80;
    return arg0;

label_0x0cca80: ;

label_0x0cca24: ;
label_0x0cca30: ;
label_0x0cca54: ;
label_0x0cca68: ;
label_0x0cca6c: ;
    return (DYVal)DYVal();
}

// [0x0cdee0..0x0cdf38]
DYVal hook_or_fn_0x0cdee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0ce190(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x0cdf08;
    goto label_0x0cdf28;

label_0x0cdf08: ;
    r2 = hook_or_fn_0x0ce220(arg0);
    if ((r2 & 1)) goto label_0x0cdf28;
    if (!arg1) goto label_0x0cdf28;
    r3 = hook_or_fn_0x0ce270(arg0);
    return r3;

label_0x0cdf28: ;
    return (DYVal)DYVal();
}

// [0x0cdf38..0x0cdff0]
DYVal hook_or_fn_0x0cdf38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (arg0 == arg1) goto label_0x0cdfd0;
    if (((arg3 >> 63) & 1)) goto label_0x0cdfd0;
    r1 = DYMsg(arg1, @selector(isDescendantOfView:), arg0);
    if (!(r1 & 1)) goto label_0x0cdfcc;
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x0cdfc4;

label_0x0cdf94: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0cdfa4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x0cdf38((*DYVal(v8))[0], arg1, arg2, (arg3 - 1));
    if ((0 + 1) < r3) goto label_0x0cdf98;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x0cdf94;
    goto label_0x0cdfd0;
    r7 = DYMsg(arg2, @selector(addObject:), arg0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0cdfec;
    return arg0;

label_0x0cdfec: ;

label_0x0cdf98: ;
label_0x0cdfa4: ;
label_0x0cdfc4: ;
label_0x0cdfcc: ;
label_0x0cdfd0: ;
    return (DYVal)DYVal();
}

// [0x0cdff0..0x0ce018]
DYVal hook_or_fn_0x0cdff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88b9a0 != -1) goto label_0x0ce004;
    return arg0;

label_0x0ce004: ;
    return DYCallSDK(dispatch_once, 0x88b9a0, __global_block_0x0ce018);
}

// [0x0ce018..0x0ce0a4] // GlobalBlock struct @ 0x73d518 | Refs: AWENormalModeTabBarGeneralButton, TKKSRuntime
DYVal __global_block_invoke_0x0ce018(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    r1 = DYCallSDK(NSSelectorFromString, @"p_layoutBadge", arg1, arg2, arg3);
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"AWENormalModeTabBarGeneralButton"), @selector(instancesRespondToSelector:), r1);
    if (!r2) goto label_0x0ce094;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWENormalModeTabBarGeneralButton"), r1, &local_0x0);
    *(&local_0x30 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWENormalModeTabBarGeneralButton"), r1);

label_0x0ce094: ;
    return v0;
    r5 = __Block_object_dispose(&local_0x30, 8);
    r6 = __Unwind_Resume(v0, 8);
    return (DYVal)DYVal();
}

// [0x0ce0a4..0x0ce190]
DYVal hook_or_fn_0x0ce0a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b340, arg2, arg3);
    r2 = DYMsg(r1, @selector(restoreBadgePosition));
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ce0ec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r3 = DYMsg(r1, @selector(layoutBadgeForButton:), arg1);
    r4 = DYCallSDK(objc_getAssociatedObject, arg1, g_data_0x88b360, arg1, arg3);
    if (!r4) goto label_0x0ce17c;
    r5 = DYMsg(arg1, @selector(superview));
    if (!r5) goto label_0x0ce178;

label_0x0ce134: ;
    r6 = DYCallSDK(objc_getAssociatedObject, r5, g_data_0x88b388);
    if (r6) goto label_0x0ce16c;
    r7 = DYMsg(r5, @selector(superview));
    if (!r7) goto label_0x0ce178;
    goto label_0x0ce134;
    r8 = DYMsg(r5, @selector(syncSystemBadgeForButton:), arg1);
    return arg1;

label_0x0ce0ec: ;
label_0x0ce16c: ;
label_0x0ce178: ;
label_0x0ce17c: ;
    return (DYVal)DYVal();
}

// [0x0ce190..0x0ce220] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0ce190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"previewButtonViewModel"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r1, @[@"isShowing"], 0);
    if (!(r2 & 1)) goto label_0x0ce1e4;
    goto label_0x0ce20c;

label_0x0ce1e4: ;
    r3 = DYMsg(DYVal(1)[0xf60], @selector(safeObjectFrom:selectors:), r1, @[@"previewButtonView"]);
    r4 = hook_or_fn_0x0ce548(r3, arg0, r1, @[@"previewButtonView"]);
    return r4;

label_0x0ce20c: ;
    return (DYVal)DYVal();
}

// [0x0ce220..0x0ce270] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0ce220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg0, @[@"itemComponentViewModel"]);
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeBoolFrom:selectors:defaultValue:), r1, @[@"isShowing"], 0);
    return r2;
}

#pragma mark - @implementation TKKSDockIconView

@implementation TKKSDockIconView

// [0x0cca84..0x0ccb68]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSDockIconView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x0ccb44;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setAccessibilityElementsHidden:), 1);
    r4 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    ((TKKSDockIconView *)(id)DYVal(r1))->_nativeMasks = r4;
    r5 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    ((TKKSDockIconView *)(id)DYVal(r1))->_ownedMasks = r5;
    r6 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((TKKSDockIconView *)(id)DYVal(r1))->_glyph = r6;
    r7 = DYMsg(((TKKSDockIconView *)(id)DYVal(r1))->_glyph, @selector(setContentMode:), 4);
    r8 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((TKKSDockIconView *)(id)DYVal(r1))->_caption = r8;
    r9 = DYMsg(((TKKSDockIconView *)(id)DYVal(r1))->_caption, @selector(setTextAlignment:), 1);
    r10 = DYMsg(((TKKSDockIconView *)(id)DYVal(r1))->_caption, @selector(setLineBreakMode:), 4);
    r11 = DYMsg(r1, @selector(addSubview:), ((TKKSDockIconView *)(id)DYVal(r1))->_glyph);
    r12 = DYMsg(r1, @selector(addSubview:), ((TKKSDockIconView *)(id)DYVal(r1))->_caption);
    return r1;

label_0x0ccb44: ;
    return (id)DYVal();
}

// [0x0ccb68..0x0ccbcc]
- (void)restoreBadgePosition {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(positionedBadge));
    if (!r1) goto label_0x0ccbb8;
    r2 = DYMsg(r1, @selector(center));
    r3 = DYMsg(self, @selector(appliedBadgeCenter));
    if (d8 != d0) goto label_0x0ccbb8;
    r4 = DYMsg(self, @selector(nativeBadgeCenter));
    r5 = DYMsg(r1, @selector(setCenter:), v2);
    r6 = DYMsg(self, @selector(setPositionedBadge:), 0);
    return;

label_0x0ccbb8: ;
    return;
}

// [0x0ccbcc..0x0cccc4]
- (void)restoreBadge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(restoreBadgePosition));
    r2 = DYMsg(self, @selector(badgeCover));
    if (!r2) goto label_0x0ccc9c;
    r3 = DYMsg(self, @selector(badgeContainer));
    r4 = DYMsg(r3, @selector(layer));
    r5 = DYMsg(r4, @selector(mask));
    r6 = DYMsg(self, @selector(badgeCover));
    if (r5 != r6) goto label_0x0ccc9c;
    r7 = DYMsg(self, @selector(nativeBadgeMask));
    r8 = DYMsg(self, @selector(badgeContainer));
    r9 = DYMsg(r8, @selector(layer));
    r10 = DYMsg(r9, @selector(setMask:), r7);
    r11 = DYMsg(self, @selector(setBadgeCover:), 0);
    r12 = DYMsg(self, @selector(setNativeBadgeMask:), 0);
    DYMsg(self, @selector(setBadgeContainer:), 0);
    return;

label_0x0ccc9c: ;
    return;
}

// [0x0cccc4..0x0cd10c]
- (void)layoutBadgeForButton:(id)layoutBadgeForButton {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal v2, v3;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(superview));
    if (r1 != layoutBadgeForButton) goto label_0x0ccfa0;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), layoutBadgeForButton, @[@"badgeContainerView"]);
    r4 = DYMsg(objc_getClass("UIView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, layoutBadgeForButton, @[@"badgeContainerView"]);
    r6 = DYMsg(self, @selector(badgeContainer));
    if (r6 == ((r1 != layoutBadgeForButton) ? DYVal(r3 ) : DYVal(0))) goto label_0x0ccd68;
    goto label_0x0ccd78;

label_0x0ccd68: ;
    r7 = DYMsg(r2, @selector(homeDockEnabled));
    if ((r7 & 1)) goto label_0x0ccd80;

label_0x0ccd78: ;
    r8 = DYMsg(self, @selector(restoreBadge));

label_0x0ccd80: ;
    if (!((r1 != layoutBadgeForButton) ? DYVal(r3 ) : DYVal(0))) goto label_0x0ccf94;
    r9 = DYMsg(r3, @selector(isDescendantOfView:), layoutBadgeForButton);
    if (!r9) goto label_0x0ccf94;
    r10 = DYMsg(r2, @selector(homeDockEnabled));
    if (!r10) goto label_0x0ccf94;
    r11 = DYMsg(self, @selector(setBadgeContainer:), r3);
    r12 = DYMsg(r2, @selector(dockHidesUnreadBadges));
    if (!r12) goto label_0x0cce88;
    r13 = DYMsg(self, @selector(restoreBadgePosition));
    r14 = DYMsg(self, @selector(badgeCover));
    if (r14) goto label_0x0ccde8;
    r15 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r16 = DYMsg(self, @selector(setBadgeCover:), r15);

label_0x0ccde8: ;
    r17 = DYMsg(r3, @selector(layer));
    r18 = DYMsg(r17, @selector(mask));
    r19 = DYMsg(self, @selector(badgeCover));
    if (r18 == r19) goto label_0x0ccf94;
    r20 = DYMsg(r3, @selector(layer));
    r21 = DYMsg(r20, @selector(mask));
    r22 = DYMsg(self, @selector(setNativeBadgeMask:), r21);
    r23 = DYMsg(self, @selector(badgeCover));
    r24 = DYMsg(r3, @selector(layer));
    r25 = DYMsg(r24, @selector(setMask:), r23);
    goto label_0x0ccf8c;

label_0x0cce88: ;
    r26 = DYMsg(self, @selector(badgeCover));
    if (!r26) goto label_0x0cceb0;
    r27 = DYMsg(self, @selector(restoreBadge));
    r28 = DYMsg(self, @selector(setBadgeContainer:), r3);

label_0x0cceb0: ;
    r29 = DYMsg(r19[0xf60], @selector(safeObjectFrom:selectors:), r3, @[@"badge"]);
    r30 = DYMsg(objc_getClass("UIView"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r29, r30, r3, @[@"badge"]);
    r32 = DYMsg(self, @selector(positionedBadge));
    if (r32 == ((r18 != r19) ? DYVal(r29 ) : DYVal(0))) goto label_0x0ccf08;
    r33 = DYMsg(self, @selector(restoreBadgePosition));

label_0x0ccf08: ;
    r34 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(superview));
    if (!r34) goto label_0x0ccf88;
    r35 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(isHidden));
    if ((r35 & 1)) goto label_0x0ccf88;
    r36 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(bounds));
    r37 = DYCallSDK(CGRectIsEmpty, r36);
    if ((r37 & 1)) goto label_0x0ccf88;
    r38 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(isDescendantOfView:), r3);
    if (!(r38 & 1)) goto label_0x0ccf88;
    r39 = DYMsg(self, @selector(glyph));
    r40 = DYMsg(r39, @selector(frame));
    r41 = DYCallSDK(CGRectIsEmpty, r40, r3);
    if ((r41 & 1)) goto label_0x0ccf8c;
    r42 = DYMsg(self, @selector(positionedBadge));
    if (r42 == ((r18 != r19) ? DYVal(r29 ) : DYVal(0))) goto label_0x0ccfac;
    goto label_0x0ccfcc;

label_0x0ccfa0: ;
    return;
    r43 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(center));
    r44 = DYMsg(self, @selector(appliedBadgeCenter));
    if (d8 == d10) goto label_0x0ccfd8;
    r45 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(center));
    r46 = DYMsg(self, @selector(setNativeBadgeCenter:), v2);
    r47 = DYMsg(self, @selector(setPositionedBadge:), ((r18 != r19) ? DYVal(r29 ) : DYVal(0)));
    r48 = DYMsg(self, @selector(glyph));
    r49 = DYMsg(self, @selector(glyph));
    r50 = DYMsg(r49, @selector(bounds));
    r51 = DYMsg(r48, @selector(convertRect:toView:), layoutBadgeForButton, v3);
    r52 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(bounds));
    r53 = DYCallSDK(CGRectGetWidth, r52, layoutBadgeForButton);
    r54 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(bounds));
    r55 = DYCallSDK(CGRectGetHeight, r54, layoutBadgeForButton);
    r56 = DYMsg(self, @selector(glyph));
    r57 = DYMsg(r56, @selector(image));
    r58 = DYMsg(r57, @selector(size));
    r59 = DYMsg(layoutBadgeForButton, @selector(bounds));
    r60 = DYCallSDK(CGRectGetMaxX, r59, layoutBadgeForButton);
    r61 = DYCallSDK(CGRectGetMidX, r60, layoutBadgeForButton);
    r62 = DYMsg(layoutBadgeForButton, @selector(bounds));
    r63 = DYCallSDK(CGRectGetMinY, r62, layoutBadgeForButton);
    r64 = DYCallSDK(CGRectGetMinY, r63, layoutBadgeForButton);
    r65 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(superview));
    r66 = DYMsg(layoutBadgeForButton, @selector(convertPoint:toView:), r65, v3);
    r67 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(center));
    if ((((d0 * 0.5) + (((d0 * 0.5) + (12 - (d0 * 0.5))) + -1)) + 2) == d8) goto label_0x0cd100;
    r68 = DYMsg(((r18 != r19) ? DYVal(r29 ) : DYVal(0)), @selector(setCenter:), r65);
    r69 = DYMsg(self, @selector(setAppliedBadgeCenter:), r65);
    goto label_0x0ccf8c;

label_0x0ccf88: ;
label_0x0ccf8c: ;
label_0x0ccf94: ;
label_0x0ccfac: ;
label_0x0ccfcc: ;
label_0x0ccfd8: ;
label_0x0cd100: ;
    return;
}

// [0x0cd10c..0x0cd2bc]
- (void)restoreIcon {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x0cd168;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, g_data_0x88b340);
    if (r2 != self) goto label_0x0cd168;
    r3 = DYCallSDK(objc_setAssociatedObject, r1, g_data_0x88b340, 0, 1);

label_0x0cd168: ;
    r4 = DYMsg(self, @selector(restoreBadge));
    r5 = DYMsg(self, @selector(ownedMasks));
    r6 = DYMsg(r5, @selector(keyEnumerator));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r7) goto label_0x0cd26c;

label_0x0cd1a8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0cd1b8;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r10 = DYMsg(r9, @selector(mask));
    r11 = DYMsg(self, @selector(ownedMasks));
    r12 = DYMsg(r11, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (r10 != r12) goto label_0x0cd258;
    r13 = DYMsg(self, @selector(nativeMasks));
    r14 = DYMsg(r13, @selector(objectForKey:), (*DYVal(v8))[0]);
    r15 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r16 = DYMsg(r15, @selector(setMask:), r14);
    if ((0 + 1) < r7) goto label_0x0cd1ac;
    r17 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x0cd1a8;
    r18 = DYMsg(self, @selector(ownedMasks));
    r19 = DYMsg(r18, @selector(removeAllObjects));
    r20 = DYMsg(self, @selector(nativeMasks));
    r21 = DYMsg(r20, @selector(removeAllObjects));
    r22 = DYMsg(self, @selector(removeFromSuperview));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0cd2b8;
    return;

label_0x0cd2b8: ;

label_0x0cd1ac: ;
label_0x0cd1b8: ;
label_0x0cd258: ;
label_0x0cd26c: ;
    return;
}

// [0x0cd2bc..0x0cdc88] // Keys: DYInsDockCustomIconsEnabled
- (void)styleButton:(id)styleButton choice:(id)choice titles:(BOOL)titles selected:(BOOL)selected light:(BOOL)light {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131;
    DYVal local_0x158, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v0, v2, v29, v3, v8, w8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(choice, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(r1, @selector(isEqualToString:), @"home");
    r3 = hook_or_fn_0x0cdee0(styleButton, r2, @"home", choice);
    if (!r3) goto label_0x0cd330;
    r4 = DYMsg(self, @selector(restoreIcon));
    goto label_0x0cdc5c;

label_0x0cd330: ;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), styleButton, @[@"innerView", @"contentView"]);
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), styleButton, @[@"badgeContainerView"]);
    r7 = DYMsg(objc_getClass("UIView"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, styleButton, @[@"badgeContainerView"]);
    if (!(r8 & 1)) goto label_0x0cd7f4;
    if (r5 == styleButton) goto label_0x0cd7f4;
    r9 = DYMsg(r5, @selector(isDescendantOfView:), styleButton);
    if (!(r9 & 1)) goto label_0x0cd7f4;
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 1);
    r11 = DYMsg(objc_getClass("UIView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r6, r11, (v29 - 0x98), 1);
    if (!(r12 & 1)) goto label_0x0cd3f8;
    r13 = DYMsg(r6, @selector(isDescendantOfView:), r5);
    if (!r13) goto label_0x0cd3f8;
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r15 = hook_or_fn_0x0cdf38(r5, r6, r14, 5);
    r16 = DYMsg(r14, @selector(count));
    if (!r16) goto label_0x0cd8bc;
    r17 = DYMsg(self, @selector(ownedMasks));
    r18 = DYMsg(r17, @selector(keyEnumerator));
    r19 = DYMsg(r18, @selector(allObjects));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x158, 16);
    if (!r20) goto label_0x0cd57c;

label_0x0cd464: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0cd474;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x0cd474: ;
    r22 = DYMsg(r14, @selector(containsObject:), v8[0]);
    if ((r22 & 1)) goto label_0x0cd560;
    r23 = DYMsg(v8[0], @selector(layer));
    r24 = DYMsg(r23, @selector(mask));
    r25 = DYMsg(self, @selector(ownedMasks));
    r26 = DYMsg(r25, @selector(objectForKey:), v8[0]);
    if (r24 != r26) goto label_0x0cd528;
    r27 = DYMsg(self, @selector(nativeMasks));
    r28 = DYMsg(r27, @selector(objectForKey:), v8[0]);
    r29 = DYMsg(v8[0], @selector(layer));
    r30 = DYMsg(r29, @selector(setMask:), r28);

label_0x0cd528: ;
    r31 = DYMsg(self, @selector(ownedMasks));
    r32 = DYMsg(r31, @selector(removeObjectForKey:), v8[0]);
    r33 = DYMsg(self, @selector(nativeMasks));
    r34 = DYMsg(r33, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r20) goto label_0x0cd468;
    r35 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x158, 16);
    if (r35) goto label_0x0cd464;
    r36 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (!r36) goto label_0x0cd6f0;

label_0x0cd5a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0cd5b0;
    r37 = DYCallSDK(objc_enumerationMutation, r14);
    r38 = DYMsg(self, @selector(ownedMasks));
    r39 = DYMsg(r38, @selector(objectForKey:), (*DYVal(v8))[0]);
    if (r39) goto label_0x0cd608;
    r40 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r41 = DYMsg(self, @selector(ownedMasks));
    r42 = DYMsg(r41, @selector(setObject:forKey:), r40, (*DYVal(v8))[0]);

label_0x0cd608: ;
    r43 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r44 = DYMsg(r43, @selector(mask));
    if (r44 == r40) goto label_0x0cd6d4;
    r45 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r46 = DYMsg(r45, @selector(mask));
    r47 = DYMsg(self, @selector(nativeMasks));
    if (!r46) goto label_0x0cd6ac;
    r48 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r49 = DYMsg(r48, @selector(mask));
    r50 = DYMsg(r47, @selector(setObject:forKey:), r49, (*DYVal(v8))[0]);
    goto label_0x0cd6b4;
    r51 = DYMsg(r47, @selector(removeObjectForKey:), (*DYVal(v8))[0]);
    r52 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r53 = DYMsg(r52, @selector(setMask:), r40);
    if ((0 + 1) < r36) goto label_0x0cd5a4;
    r54 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd8, 16);
    if (r54) goto label_0x0cd5a0;
    r55 = DYMsg(self, @selector(superview));
    if (r55 == (0 + 1)) goto label_0x0cd754;
    r56 = DYMsg(objc_getClass("UIView"), @selector(class));
    r57 = DYCallSDK(objc_opt_isKindOfClass, (0 + 1), r56, &local_0x50, &local_0xd8);
    if (!(r57 & 1)) goto label_0x0cd74c;
    r58 = DYMsg((0 + 1), @selector(superview));
    if (r58 == (0 + 1)) goto label_0x0cdc78;

label_0x0cd74c: ;
    r59 = DYMsg((0 + 1), @selector(addSubview:), self);
    r60 = DYMsg(self, @selector(frame));
    r61 = DYMsg((0 + 1), @selector(bounds));
    r62 = DYCallSDK(CGRectEqualToRect, r61, self);
    if ((r62 & 1)) goto label_0x0cd770;
    r63 = DYMsg((0 + 1), @selector(bounds));
    r64 = DYMsg(self, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r65 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r66 = DYMsg(r65, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    r67 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"id");
    if (!r66) goto label_0x0cd7fc;
    r68 = DYMsg(((r67 == 0) ? DYVal(@"" ) : DYVal(r67)), @selector(length));
    if (!r68) goto label_0x0cd7fc;
    r69 = DYMsg(@"dock_", @selector(stringByAppendingString:), ((r67 == 0) ? DYVal(@"" ) : DYVal(r67)));
    r70 = hook_or_fn_0x492c50(r69, ((r67 == 0) ? DYVal(@"" ) : DYVal(r67)));
    goto label_0x0cd800;
    r71 = DYMsg(self, @selector(restoreIcon));
    goto label_0x0cdc54;

label_0x0cd7fc: ;
    r72 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"symbol");
    if (!r47) goto label_0x0cd84c;
    r73 = DYMsg(r72, @selector(isEqualToString:), @"plus");
    if ((r73 & 1)) goto label_0x0cd84c;
    r74 = DYMsg(r72, @selector(stringByAppendingString:), @".fill");

label_0x0cd84c: ;
    if (!0) goto label_0x0cd8c4;
    r75 = DYMsg(self, @selector(setSymbolName:), 0);
    r76 = DYMsg(self, @selector(setGlyphPointSize:), 0);
    r77 = DYMsg(self, @selector(glyph));
    r78 = DYMsg(r77, @selector(setContentMode:), 1);
    r79 = DYMsg(0, @selector(imageWithRenderingMode:), 1);
    r80 = DYMsg(self, @selector(glyph));
    r81 = DYMsg(r80, @selector(setImage:), r79);
    goto label_0x0cd9c8;
    r82 = DYMsg(self, @selector(restoreIcon));
    goto label_0x0cdc50;

label_0x0cd8c4: ;
    r83 = DYMsg(v0, @selector(symbolName));
    r84 = DYMsg(r83, @selector(isEqualToString:), r74);
    if (!r84) goto label_0x0cd8f4;
    r85 = DYMsg(self, @selector(glyphPointSize));
    if (d9 != d8) goto label_0x0cd8f8;
    goto label_0x0cd9d4;
    r86 = DYMsg(self, @selector(setSymbolName:), r74);
    r87 = DYMsg(self, @selector(setGlyphPointSize:), r74);
    r88 = DYMsg(self, @selector(glyph));
    r89 = DYMsg(r88, @selector(setContentMode:), 4);
    r90 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, v3);
    r91 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r74, r90);
    if (r91) goto label_0x0cd99c;
    r92 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"symbol");
    r93 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), r92, r90);

label_0x0cd99c: ;
    r94 = DYMsg(self, @selector(glyph));
    r95 = DYMsg(r94, @selector(setImage:), r93);
    if (r91) goto label_0x0cd9c4;

label_0x0cd9c4: ;
    r96 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r97 = DYMsg(self, @selector(glyph));
    r98 = DYMsg(r97, @selector(setTintColor:), r96);
    r99 = DYMsg(self, @selector(caption));
    r100 = DYMsg(r99, @selector(setTextColor:), r96);
    if (!0x5c0000) goto label_0x0cda68;
    r101 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"title");
    goto label_0x0cda6c;

label_0x0cda68: ;

label_0x0cda6c: ;
    r102 = DYMsg(self, @selector(caption));
    r103 = DYMsg(r102, @selector(setText:), 0);
    if (!w8) goto label_0x0cdaa0;

label_0x0cdaa0: ;
    r104 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r105 = DYMsg(self, @selector(caption));
    r106 = DYMsg(r105, @selector(setFont:), r104);
    r107 = DYMsg(self, @selector(caption));
    r108 = DYMsg(r107, @selector(setHidden:), r104);
    r109 = DYMsg(self, @selector(bounds));
    r110 = DYCallSDK(CGRectGetMidY, r109, r104);
    r111 = DYMsg(self, @selector(bounds));
    r112 = DYCallSDK(CGRectGetWidth, r111, r104);
    r113 = DYMsg(self, @selector(bounds));
    r114 = DYCallSDK(CGRectGetWidth, r113, r104);
    r115 = DYMsg(self, @selector(glyph));
    r116 = DYMsg(r115, @selector(frame));
    r117 = DYCallSDK(CGRectEqualToRect, r116, r104);
    if ((r117 & 1)) goto label_0x0cdba0;
    r118 = DYMsg(self, @selector(glyph));
    r119 = DYMsg(r118, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));

label_0x0cdba0: ;
    r120 = DYMsg(self, @selector(caption));
    r121 = DYMsg(r120, @selector(frame));
    r122 = DYCallSDK(CGRectEqualToRect, r121);
    if ((r122 & 1)) goto label_0x0cdbf0;
    r123 = DYMsg(self, @selector(caption));
    r124 = DYMsg(r123, @selector(setFrame:), CGRectMake(2, d1, d2, 12));
    r125 = DYMsg(objc_getClass("UIView"), @selector(class));
    r126 = DYCallSDK(objc_opt_isKindOfClass, @selector(iconOnlyMode), r125);
    if (!(r126 & 1)) goto label_0x0cdc30;
    r127 = hook_or_fn_0x0cdff0(r126, r125);
    r128 = DYCallSDK(objc_getAssociatedObject, (0 + 1), g_data_0x88b340);
    if (r128 == self) goto label_0x0cdc30;
    r129 = DYCallSDK(objc_setAssociatedObject, (0 + 1), g_data_0x88b340, self, 1);
    r130 = DYMsg(self, @selector(layoutBadgeForButton:), (0 + 1));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x0cdc84;
    return;
    r131 = DYMsg((0 + 1), @selector(insertSubview:belowSubview:), self, 0x88b000);
    goto label_0x0cd754;

label_0x0cdc84: ;

label_0x0cd3f8: ;
label_0x0cd468: ;
label_0x0cd560: ;
label_0x0cd57c: ;
label_0x0cd5a4: ;
label_0x0cd5b0: ;
label_0x0cd6ac: ;
label_0x0cd6b4: ;
label_0x0cd6d4: ;
label_0x0cd6f0: ;
label_0x0cd754: ;
label_0x0cd770: ;
label_0x0cd7f4: ;
label_0x0cd800: ;
label_0x0cd8bc: ;
label_0x0cd8f4: ;
label_0x0cd8f8: ;
label_0x0cd9c8: ;
label_0x0cd9d4: ;
label_0x0cdbf0: ;
label_0x0cdc30: ;
label_0x0cdc50: ;
label_0x0cdc54: ;
label_0x0cdc5c: ;
label_0x0cdc78: ;
    return;
}

// [0x0cdc88..0x0cdc94]
- (id)glyph {
    return self->_glyph;
}

// [0x0cdc94..0x0cdcc0]
- (void)setGlyph:(id)glyph {
    self->_glyph = glyph;
    return;
}

// [0x0cdcc0..0x0cdccc]
- (id)caption {
    return self->_caption;
}

// [0x0cdccc..0x0cdcf8]
- (void)setCaption:(id)caption {
    self->_caption = caption;
    return;
}

// [0x0cdcf8..0x0cdd04]
- (id)symbolName {
    return self->_symbolName;
}

// [0x0cdd04..0x0cdd10]
- (void)setSymbolName:(id)symbolName {
    self->_symbolName = symbolName;
    return;
}

// [0x0cdd10..0x0cdd1c]
- (double)glyphPointSize {
    return self->_glyphPointSize;
}

// [0x0cdd1c..0x0cdd28]
- (void)setGlyphPointSize:(double)glyphPointSize {
    self->_glyphPointSize = glyphPointSize;
    return;
}

// [0x0cdd28..0x0cdd34]
- (id)nativeMasks {
    return self->_nativeMasks;
}

// [0x0cdd34..0x0cdd60]
- (void)setNativeMasks:(id)nativeMasks {
    self->_nativeMasks = nativeMasks;
    return;
}

// [0x0cdd60..0x0cdd6c]
- (id)ownedMasks {
    return self->_ownedMasks;
}

// [0x0cdd6c..0x0cdd98]
- (void)setOwnedMasks:(id)ownedMasks {
    self->_ownedMasks = ownedMasks;
    return;
}

// [0x0cdd98..0x0cddb4]
- (id)badgeContainer {
    return self->_badgeContainer;
}

// [0x0cddb4..0x0cddc4]
- (void)setBadgeContainer:(id)badgeContainer {
    self->_badgeContainer = badgeContainer;
    return;
}

// [0x0cddc4..0x0cdde0]
- (id)positionedBadge {
    return self->_positionedBadge;
}

// [0x0cdde0..0x0cddf0]
- (void)setPositionedBadge:(id)positionedBadge {
    self->_positionedBadge = positionedBadge;
    return;
}

// [0x0cddf0..0x0cddfc]
- (id)badgeCover {
    return self->_badgeCover;
}

// [0x0cddfc..0x0cde28]
- (void)setBadgeCover:(id)badgeCover {
    self->_badgeCover = badgeCover;
    return;
}

// [0x0cde28..0x0cde34]
- (id)nativeBadgeMask {
    return self->_nativeBadgeMask;
}

// [0x0cde34..0x0cde60]
- (void)setNativeBadgeMask:(id)nativeBadgeMask {
    self->_nativeBadgeMask = nativeBadgeMask;
    return;
}

// [0x0cde60..0x0cde6c]
- (CGPoint)nativeBadgeCenter {
    return self->_nativeBadgeCenter;
}

// [0x0cde6c..0x0cde78]
- (void)setNativeBadgeCenter:(CGPoint)nativeBadgeCenter {
    self->_nativeBadgeCenter = nativeBadgeCenter;
    return;
}

// [0x0cde78..0x0cde84]
- (CGPoint)appliedBadgeCenter {
    return self->_appliedBadgeCenter;
}

// [0x0cde84..0x0cde90]
- (void)setAppliedBadgeCenter:(CGPoint)appliedBadgeCenter {
    self->_appliedBadgeCenter = appliedBadgeCenter;
    return;
}


@end
