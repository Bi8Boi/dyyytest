// ============================================================================
//  TKKSProfileGridCardHook.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSProfileGridCardHook : NSObject
//  Layout    : Binary Class @ 0x881100 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 3 methods, 39 helper/hook funcs
//  Class Refs: CAShapeLayer, NSArray, NSHashTable, NSMutableArray, NSNotificationCenter, NSNumber, NSOperationQueue, NSThread (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0aa498..0x0aa500] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa4c0;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setChatListVC:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(attachOverlayIfPossible));
    return arg1;

label_0x0aa4c0: ;
    return (DYVal)DYVal();
}

// [0x0aa500..0x0aa59c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa528;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(resumePrefetchOnAppearIfNeeded:), arg1);
    r5 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(overlayView));
    r7 = DYMsg(r6, @selector(syncExternalThemeBackgroundIfNeeded));
    return arg1;

label_0x0aa528: ;
    return (DYVal)DYVal();
}

// [0x0aa59c..0x0aa624] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa5c4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(reloadData), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatListVC));
    if (!r2) goto label_0x0aa610;
    r3 = DYMsg(r1, @selector(nativeTableViewForVC:), r2);
    if (arg1 != r3) goto label_0x0aa610;
    r4 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), r2);
    return arg1;

label_0x0aa5c4: ;
label_0x0aa610: ;
    return (DYVal)DYVal();
}

// [0x0aa624..0x0aa698] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa644;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatListVC));
    if (!r2) goto label_0x0aa688;
    r3 = DYMsg(r1, @selector(chatListVC));
    r4 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), r3);
    return arg1;

label_0x0aa644: ;
label_0x0aa688: ;
    return (DYVal)DYVal();
}

// [0x0aa698..0x0aa6e0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa6b8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), arg1);
    return arg1;

label_0x0aa6b8: ;
    return (DYVal)DYVal();
}

// [0x0aa6e0..0x0aa728] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa6e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa700;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), arg1);
    return arg1;

label_0x0aa700: ;
    return (DYVal)DYVal();
}

// [0x0aa728..0x0aa924] // Refs: NSArray, TKKSMessageCoordinator, TKKSRuntime
DYVal hook_or_fn_0x0aa728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal w1;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"chatList"]);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg1, @[@"chatList"]);
    if (!(r4 & 1)) goto label_0x0aa7a0;
    r5 = DYMsg(r2, @selector(count));
    if (r5) goto label_0x0aa7e8;

label_0x0aa7a0: ;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), arg1, @[@"chatListDataController", @"viewModel"]);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r6, @[@"chatArray", @"chatList"]);

label_0x0aa7e8: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x0aa8d0;
    r10 = DYMsg(arg3, @selector(row));
    if (((r10 >> 63) & 1)) goto label_0x0aa8d0;
    r11 = DYMsg(arg3, @selector(row));
    r12 = DYMsg(r7, @selector(count));
    if (r11 >= r12) goto label_0x0aa8d0;
    r13 = DYMsg(arg3, @selector(row));
    r14 = DYMsg(r7, @selector(objectAtIndex:), r13);
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r14, @[@"chat"]);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeStringFrom:selectors:), ((r15 == 0) ? DYVal(r14 ) : DYVal(r15)), @[@"sessionId", @"trackSameChatIdentifier", @"groupID"]);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x0aa8bc;
    r18 = DYMsg(r1, @selector(accumulatedChatsById));
    r19 = DYMsg(r18, @selector(objectForKeyedSubscript:), r16);
    if (!r19) goto label_0x0aa8c0;
    r20 = DYMsg(r1, @selector(recordReadMarkerForItem:), r19);
    goto label_0x0aa8c0;

label_0x0aa8bc: ;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa8e0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;
    goto label_0x0aa90c;
    goto label_0x0aa90c;
    goto label_0x0aa90c;
    goto label_0x0aa90c;
    goto label_0x0aa90c;

label_0x0aa90c: ;
    if (w1 != 1) goto label_0x0aa920;
    r21 = DYCallSDK(objc_begin_catch);
    r22 = DYCallSDK(objc_end_catch, r21);
    goto label_0x0aa8d4;

label_0x0aa920: ;
    r23 = __Unwind_Resume();

label_0x0aa8c0: ;
label_0x0aa8d0: ;
label_0x0aa8d4: ;
label_0x0aa8e0: ;
    return (DYVal)DYVal();
}

// [0x0aa924..0x0aa978] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa950;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), arg1);
    return arg1;

label_0x0aa950: ;
    return (DYVal)DYVal();
}

// [0x0aa978..0x0aa9c8]
DYVal hook_or_fn_0x0aa978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa99c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;

label_0x0aa99c: ;
    return (DYVal)DYVal();
}

// [0x0aa9c8..0x0aaa54] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa9c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa9e8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatListVC));
    if (!r2) goto label_0x0aaa44;
    r3 = DYMsg(r1, @selector(overlayView));
    if (!r3) goto label_0x0aaa44;
    r4 = DYMsg(r1, @selector(chatListVC));
    r5 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), r4);
    return arg1;

label_0x0aa9e8: ;
label_0x0aaa44: ;
    return (DYVal)DYVal();
}

// [0x0aaa54..0x0aaae0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aaa54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aaa74;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatListVC));
    if (!r2) goto label_0x0aaad0;
    r3 = DYMsg(r1, @selector(overlayView));
    if (!r3) goto label_0x0aaad0;
    r4 = DYMsg(r1, @selector(chatListVC));
    r5 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), r4);
    return arg1;

label_0x0aaa74: ;
label_0x0aaad0: ;
    return (DYVal)DYVal();
}

// [0x0aaae0..0x0aab78] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aaae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatListVC));
    if (!r2) goto label_0x0aab6c;
    r3 = DYMsg(r1, @selector(overlayView));
    if (!r3) goto label_0x0aab6c;
    r4 = DYMsg(r1, @selector(changedUnreadModels));
    r5 = DYMsg(r4, @selector(addObject:), arg0[0x20]);
    r6 = DYMsg(r1, @selector(chatListVC));
    r7 = DYMsg(r1, @selector(scheduleSyncChatListFromVC:), r6);

label_0x0aab6c: ;
    return r1;
}

// [0x0aab78..0x0aabe0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aab78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aaba0;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLoad), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageTabVC:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(attachOverlayIfPossible));
    return arg1;

label_0x0aaba0: ;
    return (DYVal)DYVal();
}

// [0x0aabe0..0x0aac78] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aabe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aac08;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageTabVC:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(attachOverlayIfPossible));
    r5 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(overlayView));
    r7 = DYMsg(r6, @selector(setOverlayVisibleOnScreen:), 1);
    return arg1;

label_0x0aac08: ;
    return (DYVal)DYVal();
}

// [0x0aac78..0x0aae6c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aac78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aaca4;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, arg3);

label_0x0aaca4: ;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageTabVC:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(attachOverlayIfPossible));
    r5 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r6 = DYMsg(r5, @selector(overlayView));
    r7 = DYMsg(r6, @selector(setOverlayVisibleOnScreen:), 1);
    r8 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r9 = DYMsg(r8, @selector(chatListVC));
    if (!r9) goto label_0x0aadfc;
    r10 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r11 = DYMsg(r10, @selector(setLastChatSnapshotSignature:), @"");
    r12 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r13 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r14 = DYMsg(r13, @selector(chatListVC));
    r15 = DYMsg(r12, @selector(syncChatListFromVC:), r14);
    r16 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r17 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r18 = DYMsg(r17, @selector(chatListVC));
    r19 = DYMsg(r16, @selector(resumePrefetchOnAppearIfNeeded:), r18);
    r20 = DYCallSDK(dispatch_time, 0, 0x11e1a300, r18);
    r21 = DYCallSDK(dispatch_after, r20, dispatch_main_q, __global_block_0x0ab030);

label_0x0aadfc: ;
    r22 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r23 = DYMsg(r22, @selector(refreshInteractEntryBadgeFromChats:), 0);
    r24 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r25 = DYMsg(r24, @selector(resetDailyRecovery));
    r26 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r27 = DYMsg(r26, @selector(scheduleSyncSkylight));
    r28 = DYCallSDK(dispatch_time, 0, 0xee6b280, 0);
    r29 = DYCallSDK(dispatch_after, r28, dispatch_main_q, __global_block_0x0aafcc);
    return arg1;
}

// [0x0aae6c..0x0aaecc] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aae6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aae94;
    r1 = (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidDisappear:), arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(overlayView));
    r4 = DYMsg(r3, @selector(setOverlayVisibleOnScreen:), 0);
    return r2;

label_0x0aae94: ;
    return (DYVal)DYVal();
}

// [0x0aaecc..0x0aafcc] // Refs: TKKSConfig, TKKSMessageCoordinator
DYVal hook_or_fn_0x0aaecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(enabled));
    if (!r3) goto label_0x0aaf44;
    r4 = DYMsg(r1, @selector(overlayView));
    if (!r4) goto label_0x0aaf44;
    r5 = DYMsg(r1, @selector(overlayView));
    r6 = DYMsg(r5, @selector(isHidden));
    if (!(r6 & 1)) goto label_0x0aaf7c;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aaf64;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(preferredStatusBarStyle), v30, arg3);
    goto label_0x0aaf68;

label_0x0aaf64: ;
    return 0;

label_0x0aaf7c: ;
    r7 = DYMsg(r1, @selector(messageTabVC));
    if (arg1 != r7) goto label_0x0aaf48;
    r8 = DYMsg(r1, @selector(overlayView));
    r9 = DYMsg(r8, @selector(prefersDarkStatusBar));
    goto label_0x0aaf68;

label_0x0aaf44: ;
label_0x0aaf48: ;
label_0x0aaf68: ;
    return (DYVal)DYVal();
}

// [0x0aafcc..0x0ab030] // GlobalBlock struct @ 0x73c668 | Refs: TKKSMessageCoordinator
DYVal __global_block_invoke_0x0aafcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(overlayView));
    r3 = DYMsg(r2, @selector(syncExternalThemeBackgroundIfNeeded));
    r4 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(syncNativeSkylightMountState));
    return r4;
}

// [0x0ab030..0x0ab0c4] // GlobalBlock struct @ 0x73c648 | Refs: TKKSMessageCoordinator
DYVal __global_block_invoke_0x0ab030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatListVC));
    if (!r2) goto label_0x0ab0bc;
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(chatListVC));
    r6 = DYMsg(r3, @selector(scheduleSyncChatListFromVC:), r5);
    return r3;

label_0x0ab0bc: ;
    return v0;
}

// [0x0ab0c4..0x0ab120] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0ab0c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ab0ec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(recordStreakFromTagComponent:viewConfig:manager:), arg1, arg2, arg3);
    return arg1;

label_0x0ab0ec: ;
    return (DYVal)DYVal();
}

// [0x0ab120..0x0ab158]
DYVal hook_or_fn_0x0ab120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ab144;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(layoutSubviews), arg2, arg3);
    r1 = DYMsg(arg0[0x28], @selector(applyLongPressGlassToPopoverSheet:), arg1);
    return arg1;

label_0x0ab144: ;
    return (DYVal)DYVal();
}

// [0x0ab158..0x0ab1ac]
DYVal hook_or_fn_0x0ab158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0ab180;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(didMoveToWindow), arg2, arg3);

label_0x0ab180: ;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x0ab1a0;
    r2 = DYMsg(arg0[0x28], @selector(applyLongPressGlassToPopoverSheet:), arg1);

label_0x0ab1a0: ;
    return arg1;
}

// [0x0ab1ac..0x0ab294] // Refs: CAShapeLayer, UIColor
DYVal hook_or_fn_0x0ab1ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(sublayers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x0ab27c;

label_0x0ab1e4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0ab1f4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(objc_getClass("CAShapeLayer"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r4);
    if (!(r5 & 1)) goto label_0x0ab268;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg((*DYVal(v8))[0], @selector(setFillColor:), r7);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = DYMsg((*DYVal(v8))[0], @selector(setStrokeColor:), r10);
    r12 = DYMsg((*DYVal(v8))[0], @selector(setShadowOpacity:), r10);
    if ((0 + 1) < r2) goto label_0x0ab1e8;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r13) goto label_0x0ab1e4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ab290;
    return r1;

label_0x0ab290: ;

label_0x0ab1e8: ;
label_0x0ab1f4: ;
label_0x0ab268: ;
label_0x0ab27c: ;
    return (DYVal)DYVal();
}

// [0x0ab54c..0x0abacc] // Refs: NSHashTable, NSNotificationCenter, NSOperationQueue, TKKSConfig
DYVal hook_or_fn_0x0ab54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x120, local_0x150, local_0x170, local_0x1a0, local_0x1c0, local_0x1f0, local_0x210, local_0x240, local_0x280, local_0x38, local_0x80;
    DYVal local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88d038 = r1;
    r2 = DYMsg(@[@"UICollectionViewCell", @"AWEUserWorkCollectionViewComponentCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0xf0), 16);
    if (!r2) goto label_0x0ab798;

label_0x0ab5c8: ;

label_0x0ab5ec: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88d038))) goto label_0x0ab604;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"UICollectionViewCell", @"AWEUserWorkCollectionViewComponentCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell"]);

label_0x0ab604: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0ab774;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(layoutSubviews), &local_0x210);
    g_data_0x73c800 = r4;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(applyLayoutAttributes:), &local_0x1c0);
    g_data_0x73c830 = r5;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(didMoveToWindow), &local_0x170);
    g_data_0x73c800 = r6;
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(prepareForReuse), &local_0x120);
    g_data_0x73c800 = r7;
    r8 = __Block_object_dispose(&local_0x150, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(prepareForReuse));
    r9 = __Block_object_dispose(&local_0x1a0, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(prepareForReuse));
    r10 = __Block_object_dispose(&local_0x1f0, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(prepareForReuse));
    r11 = __Block_object_dispose(&local_0x80, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(prepareForReuse));
    if ((0 + 1) < r2) goto label_0x0ab5ec;
    r12 = DYMsg(@[@"UICollectionViewCell", @"AWEUserWorkCollectionViewComponentCell", @"AWEPostWorkCustomLiveStreamCollectionViewCell"], @selector(countByEnumeratingWithState:objects:count:), &local_0x240, (v29 - 0xf0), 16);
    if (r12) goto label_0x0ab5c8;
    r13 = DYMsg(@[@"AWEUserHomeViewController", @"AWEUserDetailViewController", @"AWEProfileTabListViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x280, 16);
    if (!r13) goto label_0x0ab878;

label_0x0ab7dc: ;

label_0x0ab7e0: ;
    if ((*DYVal(v8)) == g_data_0x85e000) goto label_0x0ab7f8;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserHomeViewController", @"AWEUserDetailViewController", @"AWEProfileTabListViewController"]);

label_0x0ab7f8: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0ab854;
    r15 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), @selector(viewDidAppear:), &local_0xb0);
    g_data_0x0abc70 = r15;
    r16 = __Block_object_dispose(&local_0x80, 8, DYCallSDK(NSClassFromString, v8[0]), @selector(viewDidAppear:));
    if ((0 + 1) < r13) goto label_0x0ab7e0;
    r17 = DYMsg(@[@"AWEUserHomeViewController", @"AWEUserDetailViewController", @"AWEProfileTabListViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x280, 16);
    if (r17) goto label_0x0ab7dc;
    r18 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r19 = DYMsg(r18, @selector(profileGridGlassEnabled));
    r20 = DYMsg(r18, @selector(profileGridGlowEnabled));
    r21 = DYMsg(r18, @selector(profileGridCornerRadius));
    r22 = DYMsg(r18, @selector(customTextColorHex));
    r23 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r24 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r25 = DYMsg(r23, @selector(addObserverForName:object:queue:usingBlock:), @"TKKSConfigDidChangeNotification", 0, r24, &local_0x38);
    r26 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r27 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r28 = DYMsg(r26, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r27, &local_0x10);
    r29 = DYMsg(arg0[0x20], @selector(refreshVisibleCells));
    r30 = __Block_object_dispose(&local_0x80, 8, DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r31 = __Block_object_dispose(&local_0x150, 8, DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r32 = __Block_object_dispose(&local_0x1a0, 8, DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r33 = __Block_object_dispose(&local_0x1f0, 8, DYVal(UIApplicationDidBecomeActiveNotification), 0);
    if (stack_chk_guard != arg0) goto label_0x0aba58;
    return r18;

label_0x0aba58: ;
    goto label_0x0aba7c;
    goto label_0x0aba80;
    goto label_0x0aba84;
    r34 = __Block_object_dispose(&local_0x80, 8);
    r35 = __Block_object_dispose(&local_0x150, 8);
    r36 = __Block_object_dispose(&local_0x1a0, 8);

label_0x0aba84: ;
    goto label_0x0ababc;
    goto label_0x0aba9c;
    r37 = __Block_object_dispose(&local_0x150, 8);
    goto label_0x0abab0;

label_0x0aba9c: ;
    goto label_0x0abab8;
    goto label_0x0abab4;
    r38 = __Block_object_dispose(&local_0x1a0, 8);
    r39 = __Block_object_dispose(&local_0x1f0, 8);

label_0x0abab8: ;
    r40 = __Block_object_dispose(&local_0x80, 8);
    goto label_0x0abac8;
    r41 = __Unwind_Resume(r40, 8);

label_0x0ab774: ;
label_0x0ab798: ;
label_0x0ab854: ;
label_0x0ab878: ;
label_0x0aba7c: ;
label_0x0aba80: ;
label_0x0abab0: ;
label_0x0abab4: ;
label_0x0ababc: ;
label_0x0abac8: ;
    return (DYVal)DYVal();
}

// [0x0abacc..0x0abb14]
DYVal hook_or_fn_0x0abacc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0abae8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0abae8: ;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x0abb08;
    r2 = hook_or_fn_0x0ac2e8(arg1, 1);

label_0x0abb08: ;
    return arg1;
}

// [0x0abb14..0x0abbd0] // Refs: TKKSConfig
DYVal hook_or_fn_0x0abb14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0abb3c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);

label_0x0abb3c: ;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x0abbc0;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGridGlassEnabled));
    if ((r3 & 1)) goto label_0x0abb94;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(profileGridGlowEnabled));
    if (!r5) goto label_0x0abba8;

label_0x0abb94: ;
    r6 = hook_or_fn_0x0abfd4(arg1);
    if (!(r3 & 1)) goto label_0x0abbac;
    goto label_0x0abbb0;

label_0x0abba8: ;
    if (!0) goto label_0x0abbc0;
    r7 = hook_or_fn_0x0ad2e8(arg1);
    return arg1;

label_0x0abbac: ;
label_0x0abbb0: ;
label_0x0abbc0: ;
    return (DYVal)DYVal();
}

// [0x0abbd0..0x0abc24]
DYVal hook_or_fn_0x0abbd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0abbec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0abbec: ;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x0abc14;
    r2 = hook_or_fn_0x0ac2e8(arg1, 1);
    goto label_0x0abc18;

label_0x0abc14: ;
    r3 = hook_or_fn_0x0ad124();

label_0x0abc18: ;
    return arg1;
}

// [0x0abc24..0x0abc58]
DYVal hook_or_fn_0x0abc24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x0ad124(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x056520(arg1, 0, arg2, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0abc4c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0abc4c: ;
    return arg1;
}

// [0x0abc58..0x0abce4] // Refs: TKKSConfig
DYVal hook_or_fn_0x0abc58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0abc7c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    if (!arg1) goto label_0x0abcd4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGridGlassEnabled));
    if ((r2 & 1)) goto label_0x0abca8;
    r3 = DYMsg(r1, @selector(profileGridGlowEnabled));
    if (!r3) goto label_0x0abcd0;
    *&local_0x28 = /* weak */ arg1;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg1;

label_0x0abc7c: ;
label_0x0abca8: ;
label_0x0abcd0: ;
label_0x0abcd4: ;
    return (DYVal)DYVal();
}

// [0x0abce4..0x0abce8]
DYVal hook_or_fn_0x0abce4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x0abce8..0x0abcec]
DYVal hook_or_fn_0x0abce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x0abcec..0x0abdec] // Refs: TKKSProfileGridCardHook
DYVal hook_or_fn_0x0abcec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v8;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(customTextColorHex));
    r2 = DYMsg(v8[0x8][0x28], @selector(isEqualToString:), r1);
    if (!r2) goto label_0x0abd78;
    r3 = DYMsg(arg0[0x20], @selector(profileGridGlassEnabled));
    if (arg0[0x30][0x8][0x18] != r3) goto label_0x0abd78;
    r4 = DYMsg(arg0[0x20], @selector(profileGridGlowEnabled));
    if (arg0[0x38][0x8][0x18] != r4) goto label_0x0abd78;
    r5 = DYMsg(arg0[0x20], @selector(profileGridCornerRadius));
    if (arg0[0x40][0x8][0x18] == d0) goto label_0x0abde4;

label_0x0abd78: ;
    r6 = DYMsg(arg0[0x20], @selector(profileGridGlassEnabled));
    *(arg0[0x30][0x8] + 0x18) = r6;
    r7 = DYMsg(arg0[0x20], @selector(profileGridGlowEnabled));
    *(arg0[0x38][0x8] + 0x18) = r7;
    r8 = DYMsg(arg0[0x20], @selector(profileGridCornerRadius));
    *(arg0[0x40][0x8] + 0x18) = d0;
    r9 = DYMsg(arg0[0x20], @selector(customTextColorHex));
    *(arg0[0x28][0x8] + 0x28) = r9;
    return DYMsg(objc_getClass("TKKSProfileGridCardHook"), @selector(refreshVisibleCells));

label_0x0abde4: ;
    return v0;
}

// [0x0abdec..0x0abdf4]
DYVal hook_or_fn_0x0abdec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshVisibleCells));
}

// [0x0abdf4..0x0abe1c]
DYVal hook_or_fn_0x0abdf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    r3 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
}

// [0x0abe1c..0x0abe48]
DYVal hook_or_fn_0x0abe1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    r3 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    r4 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x0abe48..0x0abec0]
DYVal hook_or_fn_0x0abe48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x0abeb8;
    r3 = DYMsg(*(arg0 + 0x20), @selector(view));
    r4 = hook_or_fn_0x0abec0(r3, 0, arg2, arg3);
    return *(arg0 + 0x20);

label_0x0abeb8: ;
    return v0;
}

// [0x0abec0..0x0abfd4] // Refs: UICollectionView
DYVal hook_or_fn_0x0abec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x0abfbc;
    if (arg1 > 24) goto label_0x0abfbc;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x0abfbc;
    r2 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x0abf68;
    r4 = DYMsg(arg0, @selector(visibleCells));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r5) goto label_0x0abf64;

label_0x0abf24: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0abf34;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x0abf34: ;
    r7 = hook_or_fn_0x0abfd4(v8[0]);
    if (!r7) goto label_0x0abf4c;
    r8 = hook_or_fn_0x0ac2e8(v8[0], 0);
    if ((0 + 1) < r5) goto label_0x0abf28;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r9) goto label_0x0abf24;
    r10 = DYMsg(arg0, @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r11) goto label_0x0abfb8;

label_0x0abf88: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0abf98;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = hook_or_fn_0x0abec0((*DYVal(v8))[0], (arg1 + 1));
    if ((0 + 1) < r11) goto label_0x0abf8c;
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r14) goto label_0x0abf88;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0abfd0;
    return arg0;

label_0x0abfd0: ;

label_0x0abf28: ;
label_0x0abf4c: ;
label_0x0abf64: ;
label_0x0abf68: ;
label_0x0abf8c: ;
label_0x0abf98: ;
label_0x0abfb8: ;
label_0x0abfbc: ;
    return (DYVal)DYVal();
}

// [0x0abfd4..0x0ac2e8]
DYVal hook_or_fn_0x0abfd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    if (!arg0) goto label_0x0ac01c;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88b930, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!(r2 & 1)) goto label_0x0ac024;
    goto label_0x0ac130;

label_0x0ac01c: ;
    goto label_0x0ac130;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3);
    r5 = DYMsg(r4, @selector(containsString:), @"Mix");
    if ((r5 & 1)) goto label_0x0ac128;
    r6 = DYMsg(r4, @selector(containsString:), @"Header");
    if ((r6 & 1)) goto label_0x0ac128;
    r7 = DYMsg(r4, @selector(containsString:), @"Footer");
    if ((r7 & 1)) goto label_0x0ac128;
    r8 = DYMsg(r4, @selector(containsString:), @"Empty");
    if ((r8 & 1)) goto label_0x0ac128;
    r9 = DYMsg(r4, @selector(containsString:), @"NoContent");
    if ((r9 & 1)) goto label_0x0ac128;
    r10 = DYMsg(r4, @selector(containsString:), @"TabContainer");
    if ((r10 & 1)) goto label_0x0ac128;
    r11 = DYMsg(r4, @selector(containsString:), @"MonthCell");
    if ((r11 & 1)) goto label_0x0ac128;
    r12 = DYMsg(r4, @selector(containsString:), @"PrivateEntrance");
    if ((r12 & 1)) goto label_0x0ac128;
    r13 = DYMsg(r4, @selector(containsString:), @"SwitchLoading");
    if ((r13 & 1)) goto label_0x0ac128;
    r14 = DYMsg(r4, @selector(containsString:), @"TabContentItemContainer");
    if ((r14 & 1)) goto label_0x0ac128;
    r15 = DYMsg(r4, @selector(containsString:), @"Filter");
    if ((r15 & 1)) goto label_0x0ac128;
    r16 = DYMsg(r4, @selector(containsString:), @"Category");
    if ((r16 & 1)) goto label_0x0ac128;
    r17 = DYMsg(r4, @selector(containsString:), @"DCFeed");
    if ((r17 & 1)) goto label_0x0ac128;
    r18 = DYMsg(r4, @selector(containsString:), @"Search");
    if ((r18 & 1)) goto label_0x0ac128;
    r19 = DYMsg(r4, @selector(containsString:), @"Cachalot");
    if (!(r19 & 1)) goto label_0x0ac140;

label_0x0ac128: ;
    return 0;

label_0x0ac140: ;
    r20 = DYMsg(r4, @selector(containsString:), @"AWEUserWorkCollectionViewComponentCell");
    if ((r20 & 1)) goto label_0x0ac160;
    r21 = DYMsg(r4, @selector(containsString:), @"AWEPostWorkAweme");
    if (!(r21 & 1)) goto label_0x0ac168;

label_0x0ac160: ;
    goto label_0x0ac12c;

label_0x0ac168: ;
    r22 = DYMsg(arg0, @selector(nextResponder));

label_0x0ac1a0: ;
    if (!r22) goto label_0x0ac2d8;
    if (0 > 23) goto label_0x0ac2d8;
    r23 = DYMsg(r22, @selector(class));
    r24 = DYCallSDK(NSStringFromClass, r23);
    r25 = DYMsg(r24, @selector(containsString:), @"AWEProfileHeader");
    if ((r25 & 1)) goto label_0x0ac2d0;
    r26 = DYMsg(r24, @selector(containsString:), @"AWERLTabListTopView");
    if ((r26 & 1)) goto label_0x0ac2d0;
    r27 = DYMsg(r24, @selector(containsString:), @"DCFeed");
    if ((r27 & 1)) goto label_0x0ac2d0;
    r28 = DYMsg(r24, @selector(containsString:), @"Search");
    if ((r28 & 1)) goto label_0x0ac2d0;
    r29 = DYMsg(r24, @selector(containsString:), @"Cachalot");
    if ((r29 & 1)) goto label_0x0ac2d0;
    r30 = DYMsg(r24, @selector(containsString:), @"AWERLPageScrollView");
    if ((r30 & 1)) goto label_0x0ac2c8;
    r31 = DYMsg(r24, @selector(containsString:), @"Story25");
    if ((r31 & 1)) goto label_0x0ac2c8;
    r32 = DYMsg(r24, @selector(containsString:), @"AWEUserWork");
    if ((r32 & 1)) goto label_0x0ac2c8;
    r33 = DYMsg(r24, @selector(containsString:), @"AWEProfile");
    if ((r33 & 1)) goto label_0x0ac2c8;
    r34 = DYMsg(r24, @selector(containsString:), @"AWEFavorite");
    if ((r34 & 1)) goto label_0x0ac2c8;
    r35 = DYMsg(r24, @selector(containsString:), @"AWEPostWork");
    if ((r35 & 1)) goto label_0x0ac2c8;
    r36 = DYMsg(r24, @selector(containsString:), @"AWEUserHomeViewController");
    if (r36) goto label_0x0ac2c8;
    r37 = DYMsg(r24, @selector(containsString:), @"AWEUserDetailViewController");
    if ((r37 & 1)) goto label_0x0ac2e0;
    r38 = DYMsg(r22, @selector(nextResponder));
    goto label_0x0ac1a0;

label_0x0ac2c8: ;
    goto label_0x0ac2d4;

label_0x0ac2d0: ;
    goto label_0x0ac12c;

label_0x0ac2e0: ;
    goto label_0x0ac2d8;

label_0x0ac024: ;
label_0x0ac12c: ;
label_0x0ac130: ;
label_0x0ac2d4: ;
label_0x0ac2d8: ;
    return (DYVal)DYVal();
}

// [0x0ac2e8..0x0ad124] // Refs: NSArray, NSMutableArray, NSNumber, TKKSConfig
DYVal hook_or_fn_0x0ac2e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r161, r162, r163, r164;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x290, local_0x310, local_0x390, local_0x410, local_0x490, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, v8, w9;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(profileGridGlassEnabled));
    r3 = DYMsg(r1, @selector(profileGridGlowEnabled));
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde3, v30, arg3);
    r5 = DYMsg(arg0, @selector(window));
    if (!r5) goto label_0x0ac418;
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x0ac418;
    r6 = hook_or_fn_0x0abfd4(arg0, 0x88bde3, v30, arg3);
    if (!(r6 & 1)) goto label_0x0ac41c;
    r7 = DYMsg(arg0, @selector(contentView));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(arg0, @selector(superview));
    if (!r9) goto label_0x0ac3ec;

label_0x0ac3c0: ;
    r10 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10);
    if ((r11 & 1)) goto label_0x0ac3ec;
    r12 = DYMsg(r9, @selector(superview));
    if (r12) goto label_0x0ac3c0;
    r13 = DYMsg(r12, @selector(bounds));
    if (d2 != 0.0) goto label_0x0ac428;
    r14 = DYMsg(arg0, @selector(window));
    r15 = DYMsg(r14, @selector(bounds));
    goto label_0x0ac42c;

label_0x0ac41c: ;
    if (!r4) goto label_0x0ad104;
    r16 = hook_or_fn_0x0ad124(arg0);
    goto label_0x0ad100;

label_0x0ac428: ;

label_0x0ac42c: ;
    if (d10 > 70) goto label_0x0ac67c;
    if (d9 > 85) goto label_0x0ac67c;
    if (d8 <= 0.0) goto label_0x0ac67c;
    if (((((d10 / d8) > 0.36) ? 0 : ((d10 / d8) >= 0.27)) & 1)) goto label_0x0ac490;
    if ((d10 / d8) <= 0.36) goto label_0x0ac67c;
    if ((d10 / d8) > 0.54) goto label_0x0ac67c;

label_0x0ac490: ;
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r7);
    r18 = DYMsg(r17, @selector(count));
    if ((r18 < 0) != 1) goto label_0x0ac6c0;
    r19 = DYMsg(r17, @selector(firstObject));
    r20 = DYMsg(r17, @selector(removeObjectAtIndex:), 0);
    r21 = DYMsg(r19, @selector(class));
    r22 = DYCallSDK(NSStringFromClass, r21, 0);
    r23 = DYMsg(r22, @selector(containsString:), @"LiveCard");
    if ((r23 & 1)) goto label_0x0ac6b4;
    r24 = DYMsg(r22, @selector(containsString:), @"LivePreview");
    if ((r24 & 1)) goto label_0x0ac6b4;
    r25 = DYMsg(r22, @selector(containsString:), @"LiveWork");
    if ((r25 & 1)) goto label_0x0ac6b4;
    r26 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r19, r26, @"LiveWork");
    if (!(r27 & 1)) goto label_0x0ac5ec;
    r28 = DYMsg(r19, @selector(text));
    if (!r28) goto label_0x0ac584;
    goto label_0x0ac5a8;

label_0x0ac584: ;
    r29 = DYMsg(r19, @selector(attributedText));
    r30 = DYMsg(r29, @selector(string));
    r31 = DYMsg(r30, @selector(isEqualToString:), @"直播中");
    if ((r31 & 1)) goto label_0x0ac6ac;
    r32 = DYMsg(r30, @selector(isEqualToString:), @"LIVE");
    if ((r32 & 1)) goto label_0x0ac6ac;
    r33 = DYMsg(r30, @selector(isEqualToString:), @"正在直播");
    if ((r33 & 1)) goto label_0x0ac6ac;

label_0x0ac5ec: ;
    r34 = DYMsg(r19, @selector(subviews));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0x490, 16);
    if (!r35) goto label_0x0ac660;

label_0x0ac624: ;

label_0x0ac628: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0ac638;
    r36 = DYCallSDK(objc_enumerationMutation, r34);

label_0x0ac638: ;
    r37 = DYMsg(r17, @selector(addObject:), v8[0]);
    if ((0 + 1) < r35) goto label_0x0ac628;
    r38 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0x490, 16);
    if (r38) goto label_0x0ac624;

label_0x0ac660: ;
    goto label_0x0ac4c8;

label_0x0ac67c: ;
    if (!r4) goto label_0x0ac684;
    r39 = hook_or_fn_0x0ad124((0 + 1));

label_0x0ac684: ;
    if (!r17) goto label_0x0ac6a4;
    r40 = DYCallSDK(CGRectIsEmpty);
    if ((r40 & 1)) goto label_0x0ac6a0;
    r41 = DYMsg(r12, @selector(bounds));
    if (d2 > 0.0) goto label_0x0ac6a4;
    r42 = hook_or_fn_0x0ad2e8((0 + 1));

label_0x0ac6a4: ;
    goto label_0x0ad0f8;
    if (!w9) goto label_0x0ac894;
    r43 = DYMsg(r7, @selector(bounds));
    r44 = DYMsg(r7, @selector(subviews));
    r45 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x490, 16);
    if (!r45) goto label_0x0ac7d4;

label_0x0ac740: ;

label_0x0ac744: ;
    if ((*DYVal(v8)) == (*DYVal(w9))) goto label_0x0ac754;
    r46 = DYCallSDK(objc_enumerationMutation, r44);

label_0x0ac754: ;
    r47 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r47);
    if ((r48 & 1)) goto label_0x0ac7b8;
    r49 = DYMsg(v8[0], @selector(class));
    r50 = DYCallSDK(NSStringFromClass, r49, r47);
    r51 = DYMsg(r50, @selector(containsString:), @"BDImageView");
    if ((r51 & 1)) goto label_0x0ac79c;
    r52 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r52, @"BDImageView");
    if (!(r53 & 1)) goto label_0x0ac7b4;
    r54 = DYMsg(v8[0], @selector(bounds));
    if (d2 < d14) goto label_0x0ac7b4;
    r55 = DYMsg(v8[0], @selector(bounds));
    if (d3 >= d15) goto label_0x0ac8a8;
    if ((0 + 1) < r45) goto label_0x0ac744;
    r56 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, &local_0x490, 16);
    if (r56) goto label_0x0ac740;
    r57 = DYMsg(r7, @selector(subviews));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x410, 16);
    if (!r58) goto label_0x0ac8c8;

label_0x0ac834: ;

label_0x0ac838: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ac848;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x0ac848: ;
    r60 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r60);
    if ((r61 & 1)) goto label_0x0ac874;
    r62 = DYMsg(v8[0], @selector(bounds));
    if (d2 < d13) goto label_0x0ac874;
    r63 = DYMsg(v8[0], @selector(bounds));
    if (d3 >= d8) goto label_0x0ac8c0;
    if ((0 + 1) < r58) goto label_0x0ac838;
    r64 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x410, 16);
    if (r64) goto label_0x0ac834;
    goto label_0x0ac8e0;

label_0x0ac894: ;
    goto label_0x0ac8f0;
    goto label_0x0ac8d4;
    goto label_0x0ac8e0;

label_0x0ac8c8: ;

label_0x0ac8d4: ;

label_0x0ac8f0: ;
    if (!r4) goto label_0x0ac948;
    r65 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde4);
    r66 = DYMsg(r65, @selector(integerValue));
    if (r66 != ((0x88bde3 != 0) ? 4 : ((0 == 0) ? 2 : (2 + 1)))) goto label_0x0ac93c;
    goto label_0x0ac9a4;
    r67 = hook_or_fn_0x0ad124(arg0, 0x88bde4);

label_0x0ac948: ;
    r68 = DYMsg(objc_getClass("TKPureCardLayout"), @selector(claimCardView:), r7);
    if (!r68) goto label_0x0ad0f4;
    r69 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde3, r68, 1);
    r70 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((0x88bde3 != 0) ? 4 : ((0 == 0) ? 2 : (2 + 1))));
    r71 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde4, r70, 1);
    r72 = DYMsg(g_data_0x88d038, @selector(addObject:), arg0);

label_0x0ac9a4: ;
    r73 = DYMsg(r1, @selector(profileGridCornerRadius));
    if (((0 == 0) ? 0x88bde3 : (0 + 1)) != 1) goto label_0x0ac9f4;
    r74 = DYCallSDK(CGRectInset, r73);

label_0x0ac9f4: ;
    r75 = DYMsg(r68, @selector(beginLayout));
    r76 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r77 = DYMsg(r68, @selector(setBackground:forView:), r76, arg0);
    r78 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r79 = DYMsg(r68, @selector(setBackground:forView:), r78, r7);
    r80 = DYMsg(r68, @selector(roundView:radius:), arg0, r7);
    r81 = DYMsg(r68, @selector(roundView:radius:), r7, r7);
    if (!0x88bde3) goto label_0x0acc30;
    r82 = DYCallSDK(CGRectInset, r81, r7, r7);
    r83 = DYMsg(r7, @selector(subviews));
    r84 = DYMsg(r83, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x390, 16);
    if (!r84) goto label_0x0acd84;

label_0x0acadc: ;

label_0x0acae0: ;
    if ((*DYVal(v8)) == (*((0 == 0) ? 0x88bde3 : (0 + 1)))) goto label_0x0acaf0;
    r85 = DYCallSDK(objc_enumerationMutation, r83);

label_0x0acaf0: ;
    r86 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r86);
    if ((r87 & 1)) goto label_0x0acc08;
    r88 = DYMsg(v8[0], @selector(bounds));
    if (d2 < d10) goto label_0x0acc08;
    r89 = DYMsg(v8[0], @selector(bounds));
    if (d3 < d12) goto label_0x0acc08;
    r90 = DYMsg(r68, @selector(setFrame:forView:), v8[0], v3);
    r91 = DYMsg(r68, @selector(roundView:radius:), v8[0], v3);
    r92 = hook_or_fn_0x0ad378(v8[0], r86, v8[0]);
    r93 = DYMsg(v8[0], @selector(setClipsToBounds:), 1);
    r94 = DYMsg(v8[0], @selector(subviews));
    r95 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x310, 16);
    if (!r95) goto label_0x0acbf8;

label_0x0acb74: ;

label_0x0acb78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0acb88;
    r96 = DYCallSDK(objc_enumerationMutation, r94);

label_0x0acb88: ;
    r97 = DYMsg(v8[0], @selector(bounds));
    r98 = DYMsg(v8[0], @selector(bounds));
    if (d9 < (d2 * d8)) goto label_0x0acbe0;
    r99 = DYMsg(v8[0], @selector(bounds));
    r100 = DYMsg(v8[0], @selector(bounds));
    if (d9 < (d3 * d11)) goto label_0x0acbe0;
    r101 = DYMsg(v8[0], @selector(bounds));
    r102 = DYMsg(r68, @selector(setFrame:forView:), v8[0], v3);
    r103 = DYMsg(r68, @selector(roundView:radius:), v8[0], v3);
    r104 = hook_or_fn_0x0ad378(v8[0], v8[0]);
    r105 = DYMsg(v8[0], @selector(setClipsToBounds:), 1);
    if ((0 + 1) < r95) goto label_0x0acb78;
    r106 = DYMsg(r94, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x310, 16);
    if (r106) goto label_0x0acb74;
    if ((0 + 1) < r84) goto label_0x0acae0;
    r107 = DYMsg(r106, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x390, 16);
    if (r107) goto label_0x0acadc;
    goto label_0x0acd7c;

label_0x0acc30: ;
    if (!(*DYVal(v8))) goto label_0x0acd94;
    r108 = DYCallSDK(CGRectInset);
    r109 = DYMsg(r68, @selector(setFrame:forView:), (*DYVal(v8)), v3);
    r110 = DYMsg(r68, @selector(roundView:radius:), (*DYVal(v8)), v3);
    r111 = DYMsg(r107, @selector(subviews));
    r112 = DYMsg(r111, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x290, 16);
    if (!r112) goto label_0x0ace4c;

label_0x0acc9c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0accb0;
    r113 = DYCallSDK(objc_enumerationMutation, r111);

label_0x0accb0: ;
    if (v8[0] == (*DYVal(v8))) goto label_0x0acd54;
    r114 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r115 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r114);
    if ((r115 & 1)) goto label_0x0acd54;
    r116 = DYMsg(v8[0], @selector(isHidden));
    if ((r116 & 1)) goto label_0x0acd54;
    r117 = DYMsg(v8[0], @selector(tag));
    if (r117 == 0xe0301) goto label_0x0acd54;
    r118 = DYMsg(v8[0], @selector(tag));
    if (r118 == 0xe22ca) goto label_0x0acd54;
    r119 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r120 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r119);
    if (!(r120 & 1)) goto label_0x0acd14;

label_0x0acd00: ;
    r121 = DYMsg(r68, @selector(insetOverlayView:insideBounds:by:), v8[0], v3, v4);
    goto label_0x0acd54;
    r122 = DYMsg(v8[0], @selector(bounds));
    r123 = DYCallSDK(CGRectGetWidth, r122, v8[0]);
    if (d0 <= d8) goto label_0x0acd54;
    r124 = DYMsg(v8[0], @selector(bounds));
    r125 = DYCallSDK(CGRectGetHeight, r124, v8[0]);
    if (d0 <= d8) goto label_0x0acd54;
    r126 = DYMsg(v8[0], @selector(bounds));
    r127 = DYCallSDK(CGRectGetHeight, r126, v8[0]);
    r128 = DYCallSDK(CGRectGetHeight, r127, v8[0]);
    if (d13 > (d0 * d14)) goto label_0x0acd00;
    if ((0 + 1) < r112) goto label_0x0acca4;
    r129 = DYMsg(r111, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x290, 16);
    if (r129) goto label_0x0acc9c;

label_0x0acd7c: ;
    goto label_0x0acd8c;

label_0x0acd84: ;

label_0x0acd8c: ;
    goto label_0x0ace50;
    r130 = DYMsg(r129, @selector(subviews));
    r131 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (!r131) goto label_0x0ace4c;

label_0x0acde0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0acdf0;
    r132 = DYCallSDK(objc_enumerationMutation, r130);

label_0x0acdf0: ;
    r133 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r134 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r133);
    if ((r134 & 1)) goto label_0x0ace24;
    r135 = DYMsg(v8[0], @selector(bounds));
    if (d2 < d8) goto label_0x0ace24;
    r136 = DYMsg(v8[0], @selector(bounds));
    if (d3 < d9) goto label_0x0ace24;
    r137 = DYMsg(r68, @selector(roundView:radius:), v8[0], v3);
    if ((0 + 1) < r131) goto label_0x0acde4;
    r138 = DYMsg(r130, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x210, 16);
    if (r138) goto label_0x0acde0;
    goto label_0x0ace54;

label_0x0ace4c: ;

label_0x0ace50: ;
    r139 = DYMsg(r68, @selector(finishLayout));
    r140 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bde5);
    if (!r2) goto label_0x0acf04;
    if (r140) goto label_0x0aced4;
    r141 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), v2, v3);
    r142 = DYMsg(r141, @selector(setUserInteractionEnabled:), 0);
    r143 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bde5, r141, 1);

label_0x0aced4: ;
    r144 = DYMsg(r141, @selector(superview));
    if (r144 == r7) goto label_0x0acf20;
    r145 = DYMsg(r7, @selector(insertSubview:atIndex:), r141, 0);
    goto label_0x0acf60;

label_0x0acf04: ;
    if (!r141) goto label_0x0acf18;
    r146 = DYMsg(r141, @selector(removeFromSuperview));
    r147 = DYCallSDK(objc_setAssociatedObject, 0x88bde3, 0x88bde5, 0, 1);

label_0x0acf18: ;
    goto label_0x0acfa4;

label_0x0acf20: ;
    r148 = DYMsg(v0, @selector(subviews));
    r149 = DYMsg(r148, @selector(firstObject));
    if (r149 == r141) goto label_0x0acf60;
    r150 = DYMsg(r7, @selector(sendSubviewToBack:), r141);
    r151 = DYMsg(r141, @selector(frame));
    r152 = DYCallSDK(CGRectEqualToRect, r151, r141);
    if ((r152 & 1)) goto label_0x0acf88;
    r153 = DYMsg(r141, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x0acf88: ;
    r154 = DYMsg(r141, @selector(cornerRadius));
    if (d0 == d9) goto label_0x0acfa4;
    r155 = DYMsg(r141, @selector(setCornerRadius:), d0);

label_0x0acfa4: ;
    if (!(0x88bde3 & 1)) goto label_0x0acfb8;
    goto label_0x0ad0bc;
    r156 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r157 = DYMsg(r156, @selector(customTextColor));
    if (!r157) goto label_0x0ad008;
    r158 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x490, 1);
    goto label_0x0ad0b4;

label_0x0ad008: ;
    r159 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r160 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r161 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r162 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x490, 3);

label_0x0ad0bc: ;
    r163 = DYMsg(r68, @selector(updateCardRimInRect:radius:colors:), r162, v3, v4);
    if ((0x88bde3 & 1)) goto label_0x0ad0e0;

label_0x0ad0e0: ;
    if (!arg1) goto label_0x0ad0ec;
    r164 = hook_or_fn_0x0ad2e8(arg0);
    if (stack_chk_guard != v8) goto label_0x0ad120;
    return arg0;

label_0x0ad120: ;

label_0x0ac3ec: ;
label_0x0ac418: ;
label_0x0ac4c8: ;
label_0x0ac5a8: ;
label_0x0ac6a0: ;
label_0x0ac6ac: ;
label_0x0ac6b4: ;
label_0x0ac6c0: ;
label_0x0ac79c: ;
label_0x0ac7b4: ;
label_0x0ac7b8: ;
label_0x0ac7d4: ;
label_0x0ac874: ;
label_0x0ac8a8: ;
label_0x0ac8c0: ;
label_0x0ac8e0: ;
label_0x0ac93c: ;
label_0x0acbe0: ;
label_0x0acbf8: ;
label_0x0acc08: ;
label_0x0acca4: ;
label_0x0acd14: ;
label_0x0acd54: ;
label_0x0acd94: ;
label_0x0acde4: ;
label_0x0ace24: ;
label_0x0ace54: ;
label_0x0acf60: ;
label_0x0acfb8: ;
label_0x0ad0b4: ;
label_0x0ad0ec: ;
label_0x0ad0f4: ;
label_0x0ad0f8: ;
label_0x0ad100: ;
label_0x0ad104: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSProfileGridCardHook

@implementation TKKSProfileGridCardHook

// [0x0ab294..0x0ab2d8]
+ (void)didConfigureWorkCell:(id)didConfigureWorkCell {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x056520(didConfigureWorkCell, 1, didConfigureWorkCell);
    r2 = DYMsg(didConfigureWorkCell, @selector(window));
    if (!r2) goto label_0x0ab2cc;
    r3 = hook_or_fn_0x0ac2e8(didConfigureWorkCell, 1, didConfigureWorkCell);

label_0x0ab2cc: ;
    return;
}

// [0x0ab2d8..0x0ab4fc]
+ (void)refreshVisibleCells {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x100, local_0x180, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x0ab328;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(profileGridGlassEnabled));
    if (!(r3 & 1)) goto label_0x0ab35c;
    goto label_0x0ab368;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xd8);
    goto label_0x0ab4e4;

label_0x0ab35c: ;
    r5 = DYMsg(r2, @selector(profileGridGlowEnabled));
    r6 = DYMsg(g_data_0x88d038, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (!r7) goto label_0x0ab3d0;

label_0x0ab398: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x0ab3a8;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x0ab3a8: ;
    r9 = hook_or_fn_0x0ac2e8(v8[0], 0);
    if ((0 + 1) < r7) goto label_0x0ab39c;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xf0), 16);
    if (r10) goto label_0x0ab398;
    if (!r5) goto label_0x0ab4e0;
    r11 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r12 = DYMsg(r11, @selector(connectedScenes));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x180, 16);
    if (!r13) goto label_0x0ab4d8;

label_0x0ab428: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0ab438;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r15);
    if (!(r16 & 1)) goto label_0x0ab4bc;
    r17 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x100, 16);
    if (!r18) goto label_0x0ab4b8;

label_0x0ab46c: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x0ab47c;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r20 & 1)) goto label_0x0ab49c;
    r21 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x0ab49c;
    r22 = hook_or_fn_0x0abec0((*DYVal(v8))[0], 0);
    if ((0 + 1) < r18) goto label_0x0ab470;
    r23 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x100, 16);
    if (r23) goto label_0x0ab46c;
    if ((0 + 1) < r13) goto label_0x0ab42c;
    r24 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x180, 16);
    if (r24) goto label_0x0ab428;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0ab4f8;
    return;

label_0x0ab4f8: ;

label_0x0ab328: ;
label_0x0ab368: ;
label_0x0ab39c: ;
label_0x0ab3d0: ;
label_0x0ab42c: ;
label_0x0ab438: ;
label_0x0ab470: ;
label_0x0ab47c: ;
label_0x0ab49c: ;
label_0x0ab4b8: ;
label_0x0ab4bc: ;
label_0x0ab4d8: ;
label_0x0ab4e0: ;
label_0x0ab4e4: ;
    return;
}

// [0x0ab4fc..0x0ab54c]
+ (void)installHooks {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88b978 != -1) goto label_0x0ab53c;

label_0x0ab534: ;
    return;

label_0x0ab53c: ;
    r1 = DYCallSDK(dispatch_once, 0x88b978, &local_0x8);
    goto label_0x0ab534;
    return;
}

@end
