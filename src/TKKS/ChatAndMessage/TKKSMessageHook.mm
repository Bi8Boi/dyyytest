// ============================================================================
//  TKKSMessageHook.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSMessageHook : NSObject
//  Layout    : Binary Class @ 0x881038 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 9 methods, 32 helper/hook funcs
//  Class Refs: AWEIMChatCellConsecutiveChatTagComponent, AWEIMChatListDataController, AWEIMChatModel, AWEIMOnlineContactAvatarViewModel, AWEIMSkylightCommonCell, AWEIMSkylightInteractComponent, AWEIMSkylightListView, AWEIMSkylightMomentComponent (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0a79e4..0x0a7a0c] // GlobalBlock struct @ 0x73c4d8 | Refs: TKKSMessageCoordinator
DYVal __global_block_invoke_0x0a79e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(alloc)), @selector(init));
    g_data_0x88d008 = r1;
    return g_data_0x88d008;
}

// [0x0a9900..0x0a9948] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9920;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setPlusButtonComponent:), arg1);
    return arg1;

label_0x0a9920: ;
    return (DYVal)DYVal();
}

// [0x0a9948..0x0a99b0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a996c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    if (arg0[0x30] != 1) goto label_0x0a9998;
    r2 = DYMsg(r1, @selector(setSearchComponent:), arg1);
    goto label_0x0a999c;

label_0x0a9998: ;
    r3 = DYMsg(v0, @selector(setSearchButtonComponent:), v2);
    return arg1;

label_0x0a996c: ;
label_0x0a999c: ;
    return (DYVal)DYVal();
}

// [0x0a99b0..0x0a99f4] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a99b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a99cc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSideBarComponent:), arg1);
    return arg1;

label_0x0a99cc: ;
    return (DYVal)DYVal();
}

// [0x0a99f4..0x0a9a60] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a99f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9a18;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setInteractComponent:), arg1);
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x0a9a18: ;
    return (DYVal)DYVal();
}

// [0x0a9a60..0x0a9a6c]
DYVal hook_or_fn_0x0a9a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(refreshInteractEntryBadgeFromChats:), 0);
}

// [0x0a9a6c..0x0a9acc] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9a8c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSkylightDataComponent:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(scheduleSyncSkylight));
    return arg1;

label_0x0a9a8c: ;
    return (DYVal)DYVal();
}

// [0x0a9acc..0x0a9b2c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9acc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9aec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSkylightDataComponent:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(scheduleSyncSkylight));
    return arg1;

label_0x0a9aec: ;
    return (DYVal)DYVal();
}

// [0x0a9b2c..0x0a9b8c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9b4c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSkylightDataComponent:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(scheduleSyncSkylight));
    return arg1;

label_0x0a9b4c: ;
    return (DYVal)DYVal();
}

// [0x0a9b8c..0x0a9bc8] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9ba8;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(scheduleSyncSkylight));
    return r2;

label_0x0a9ba8: ;
    return (DYVal)DYVal();
}

// [0x0a9bc8..0x0a9c04] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9be4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(scheduleSyncSkylight));
    return r2;

label_0x0a9be4: ;
    return (DYVal)DYVal();
}

// [0x0a9c04..0x0a9c40] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9c04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9c20;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(scheduleSyncSkylight));
    return r2;

label_0x0a9c20: ;
    return (DYVal)DYVal();
}

// [0x0a9c40..0x0a9c94] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9c40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9c64;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0a9c64: ;
    if (!arg2) goto label_0x0a9c84;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(scheduleSyncSkylight));
    return arg1;

label_0x0a9c84: ;
    return (DYVal)DYVal();
}

// [0x0a9c94..0x0a9cd0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9cb0;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(scheduleSyncSkylight));
    return r2;

label_0x0a9cb0: ;
    return (DYVal)DYVal();
}

// [0x0a9cd0..0x0a9d6c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x38, local_0x8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9d04;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    *&local_0x38 = /* weak */ arg1;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;

label_0x0a9d04: ;
    return (DYVal)DYVal();
}

// [0x0a9d6c..0x0a9dcc] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9d8c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSkylightViewComponent:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(scheduleSyncSkylight));
    return arg1;

label_0x0a9d8c: ;
    return (DYVal)DYVal();
}

// [0x0a9dcc..0x0a9e14] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9dec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSkylightInteractComponent:), arg1);
    return arg1;

label_0x0a9dec: ;
    return (DYVal)DYVal();
}

// [0x0a9e14..0x0a9e74] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9e14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9e34;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(setSkylightMomentComponent:), arg1);
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(scheduleSyncSkylight));
    return arg1;

label_0x0a9e34: ;
    return (DYVal)DYVal();
}

// [0x0a9e74..0x0a9eec] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(shouldSuppressNativeSkylightAutoRefresh:), arg1);
    if (!r2) goto label_0x0a9ec4;
    r3 = DYCallSDK(CACurrentMediaTime, r2, arg1, arg1, arg3);
    r4 = DYMsg(r1, @selector(setNativeSkylightLockUntil:), arg1);
    r5 = DYMsg(r1, @selector(restoreNativeSkylightOffsetIfNeeded));
    goto label_0x0a9edc;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9ed4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg1, arg3);
    r6 = DYMsg(r1, @selector(handleNativeSkylightView:), arg1);
    return arg1;

label_0x0a9ec4: ;
label_0x0a9ed4: ;
label_0x0a9edc: ;
    return (DYVal)DYVal();
}

// [0x0a9eec..0x0a9f68] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    if ((arg2 & 1)) goto label_0x0a9f48;
    r2 = DYMsg(r1, @selector(shouldSuppressNativeSkylightAutoRefresh:), arg1);
    if (!r2) goto label_0x0a9f48;
    r3 = DYCallSDK(CACurrentMediaTime, r2, arg1, arg1, arg3);
    r4 = DYMsg(r1, @selector(setNativeSkylightLockUntil:), arg1);
    r5 = DYMsg(r1, @selector(restoreNativeSkylightOffsetIfNeeded));
    goto label_0x0a9f58;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9f58;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0a9f48: ;
label_0x0a9f58: ;
    return (DYVal)DYVal();
}

// [0x0a9f68..0x0a9fc8] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9f68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(shouldBlockProgrammaticSkylightScroll:targetOffset:), arg1, arg3);
    if ((r2 & 1)) goto label_0x0a9fb8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9fb8;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg1, arg3);
    return arg1;

label_0x0a9fb8: ;
    return (DYVal)DYVal();
}

// [0x0a9fc8..0x0aa030] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9fc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(shouldBlockProgrammaticSkylightScroll:targetOffset:), arg1, arg3);
    if ((r2 & 1)) goto label_0x0aa020;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa020;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0aa020: ;
    return (DYVal)DYVal();
}

// [0x0aa030..0x0aa0b0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(isManagedNativeSkylightCollectionView:), arg1);
    if (!r2) goto label_0x0aa088;
    r3 = DYMsg(r1, @selector(nativeSkylightRestoring));
    if ((r3 & 1)) goto label_0x0aa088;
    r4 = DYMsg(r1, @selector(nativeSkylightAllowRefresh));
    if (!r4) goto label_0x0aa09c;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa09c;
    r5 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x0aa088: ;
label_0x0aa09c: ;
    return (DYVal)DYVal();
}

// [0x0aa0b0..0x0aa10c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa0b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa0cc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0aa0cc: ;
    r1 = DYMsg(arg1, @selector(window));
    if (!r1) goto label_0x0aa100;
    r2 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(handleNativeSkylightView:), arg1);

label_0x0aa100: ;
    return arg1;
}

// [0x0aa10c..0x0aa150] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa10c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa128;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(nativeSkylightViewDidMoveToSuperview:), arg1);
    return arg1;

label_0x0aa128: ;
    return (DYVal)DYVal();
}

// [0x0aa150..0x0aa1ac] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(adjustedFrameForNativeSkylightView:proposed:), arg1, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa1a0;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg1, arg3);

label_0x0aa1a0: ;
    return arg1;
}

// [0x0aa1ac..0x0aa220] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa1ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    if (!arg2) goto label_0x0aa200;
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(shouldKeepNativeSkylightVisible:), arg1);
    if (!r2) goto label_0x0aa200;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa214;
    goto label_0x0aa210;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa214;

label_0x0aa210: ;
    r3 = (v8)();

label_0x0aa214: ;
    return arg1;

label_0x0aa200: ;
    return (DYVal)DYVal();
}

// [0x0aa220..0x0aa264] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa23c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(layoutMountedNativeSkylightView:), arg1);
    return arg1;

label_0x0aa23c: ;
    return (DYVal)DYVal();
}

// [0x0aa264..0x0aa2e0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa288;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x0aa288: ;
    r1 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88b973, arg2, 1);
    r2 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r3 = DYMsg(r2, @selector(styleHostedSkylightCell:force:), arg1, 1);
    r4 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r5 = DYMsg(r4, @selector(scheduleSyncSkylight));
    return arg1;
}

// [0x0aa2e0..0x0aa328] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa2e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa2fc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(styleHostedSkylightCell:force:), arg1, 0);
    return arg1;

label_0x0aa2fc: ;
    return (DYVal)DYVal();
}

// [0x0aa328..0x0aa424] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0aa328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = DYMsg(arg0[0x20], @selector(nativeSkylightView));
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r1, @[@"skylightInterface"]);
    if (!*(arg0 + 0x28)) goto label_0x0aa418;
    if (!r2) goto label_0x0aa3a0;
    if (r2 == *(arg0 + 0x28)) goto label_0x0aa3a4;
    goto label_0x0aa418;
    r3 = DYMsg(arg0[0x20], @selector(setSkylightViewComponent:), *(arg0 + 0x28));
    r4 = DYMsg(arg0[0x20], @selector(scheduleSyncSkylight));
    r5 = DYMsg(arg0[0x20], @selector(dailySnapshotGeneration));
    r6 = DYMsg(arg0[0x20], @selector(setDailySnapshotGeneration:), (r5 + 1));
    r7 = DYCallSDK(dispatch_time, 0, 0x20c85580, (r5 + 1), @[@"skylightInterface"]);
    r8 = DYCallSDK(dispatch_after, r7, dispatch_main_q, &local_0x8, @[@"skylightInterface"]);
    return r2;

label_0x0aa3a0: ;
label_0x0aa3a4: ;
label_0x0aa418: ;
    return (DYVal)DYVal();
}

// [0x0aa424..0x0aa498]
DYVal hook_or_fn_0x0aa424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(dailySnapshotGeneration));
    if (arg0[0x30] != r1) goto label_0x0aa47c;
    if (!*(arg0 + 0x28)) goto label_0x0aa47c;
    r2 = DYMsg(arg0[0x20], @selector(skylightViewComponent));
    if (r2 == *(arg0 + 0x28)) goto label_0x0aa484;

label_0x0aa47c: ;
    return v0;

label_0x0aa484: ;
    return DYMsg(arg0[0x20], @selector(scheduleSyncSkylight));
}

#pragma mark - @implementation TKKSMessageHook

@implementation TKKSMessageHook

// [0x0a7a0c..0x0a7a64]
+ (void)didDisplayConversation:(id)didDisplayConversation {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(enabled));
    if (!r2) goto label_0x0a7a58;
    r3 = DYMsg(objc_getClass("TKKSMessageCoordinator"), @selector(shared));
    r4 = DYMsg(r3, @selector(recordDisplayedConversation:), didDisplayConversation);

label_0x0a7a58: ;
    return;
}

// [0x0a7a64..0x0a7aa8]
+ (void)installHooks {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(hookMessageTabVC));
    r2 = DYMsg(self, @selector(hookChatListVC));
    r3 = DYMsg(self, @selector(hookStreakComponents));
    r4 = DYMsg(self, @selector(hookSkylightComponent));
    r5 = DYMsg(self, @selector(hookNavComponents));
    DYMsg(self, @selector(hookPopoverActionSheet));
    return;
}

// [0x0a7aa8..0x0a8124]
+ (void)applyLongPressGlassToPopoverSheet:(id)applyLongPressGlassToPopoverSheet {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v3, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageLongPressGlassMode));
    if (!applyLongPressGlassToPopoverSheet) goto label_0x0a8108;
    if (r2 < 1) goto label_0x0a8108;
    r3 = DYMsg(applyLongPressGlassToPopoverSheet, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0x100), 16);
    if (!r4) goto label_0x0a7db8;

label_0x0a7b4c: ;

label_0x0a7b54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a7b64;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x0a7b64: ;
    r6 = DYMsg(v8[0], @selector(bounds));
    r7 = DYCallSDK(CGRectGetWidth, r6);
    r8 = DYMsg(v8[0], @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8);
    if (d8 > d9) goto label_0x0a7c38;
    if (d8 > d10) goto label_0x0a7c38;
    if (d0 > d11) goto label_0x0a7c38;
    r10 = DYMsg(v8[0], @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r11) goto label_0x0a7c34;

label_0x0a7bd0: ;

label_0x0a7bd4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a7be4;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x0a7be4: ;
    r13 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r13);
    if ((0 + 1) < r11) goto label_0x0a7bd4;
    r15 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r15) goto label_0x0a7bd0;
    if ((0 + v8) > 0) goto label_0x0a7c5c;
    goto label_0x0a7c38;
    if ((0 + 1) < r3) goto label_0x0a7b54;
    r16 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0x100), 16);
    if (r16) goto label_0x0a7b4c;
    goto label_0x0a8104;
    if (!r3) goto label_0x0a8108;
    r17 = DYMsg(r3, @selector(layer));
    r18 = hook_or_fn_0x0ab1ac(r17, r13, &local_0xf0, (v29 - 0x100));
    r19 = DYMsg(applyLongPressGlassToPopoverSheet, @selector(layer));
    r20 = hook_or_fn_0x0ab1ac(r19, r13, &local_0xf0, (v29 - 0x100));
    r21 = DYMsg(applyLongPressGlassToPopoverSheet, @selector(subviews));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r22) goto label_0x0a7d1c;

label_0x0a7cd0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0a7ce0;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    if ((*DYVal(v8))[0] == r3) goto label_0x0a7d04;
    r24 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r25 = hook_or_fn_0x0ab1ac(r24);
    if ((0 + 1) < r22) goto label_0x0a7cd4;
    r26 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r26) goto label_0x0a7cd0;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(r3, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(r3, @selector(viewWithTag:), 0x15b59);
    if (!r29) goto label_0x0a7dc0;
    r30 = DYMsg(r3, @selector(subviews));
    r31 = DYMsg(r30, @selector(firstObject));
    if (r31 == r29) goto label_0x0a7d90;
    r32 = DYMsg(r3, @selector(sendSubviewToBack:), r29);

label_0x0a7d90: ;
    r33 = DYMsg(r29, @selector(accessibilityLabel));
    r34 = DYMsg(r33, @selector(integerValue));
    goto label_0x0a7e28;

label_0x0a7db8: ;
    goto label_0x0a8104;

label_0x0a7dc0: ;
    r35 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    r36 = DYMsg(r35, @selector(setTag:), 0x15b59);
    r37 = DYMsg(r35, @selector(setUserInteractionEnabled:), 0);
    r38 = DYMsg(r35, @selector(setClipsToBounds:), 1);
    r39 = DYMsg(r35, @selector(layer));
    r40 = DYMsg(r39, @selector(setCornerRadius:), 18);
    r41 = DYMsg(r35, @selector(layer));
    r42 = DYMsg(r41, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r43 = DYMsg((0 + 1), @selector(insertSubview:atIndex:), r35, 0);
    r44 = DYMsg((0 + 1), @selector(subviews));
    r45 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r45) goto label_0x0a7eac;

label_0x0a7e58: ;
    if ((*DYVal(v8)) == DYVal(kCACornerCurveContinuous)) goto label_0x0a7e68;
    r46 = DYCallSDK(objc_enumerationMutation, r44);

label_0x0a7e68: ;
    r47 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x0a7e90;
    r49 = DYMsg(v8[0], @selector(frame));
    r50 = DYCallSDK(CGRectGetMinY, r49, r47);
    if ((0 + 1) < r45) goto label_0x0a7e5c;
    r51 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r51) goto label_0x0a7e58;
    goto label_0x0a7eb0;
    r52 = DYMsg((0 + 1), @selector(bounds));
    r53 = DYCallSDK(CGRectGetWidth, r52, r47, &local_0x30, &local_0x130);
    r54 = DYMsg((0 + 1), @selector(bounds));
    r55 = DYCallSDK(CGRectGetHeight, r54, r47, &local_0x30, &local_0x130);
    r56 = DYMsg(r35, @selector(frame));
    r57 = DYCallSDK(CGRectEqualToRect, r56, r47, &local_0x30, &local_0x130);
    if ((r57 & 1)) goto label_0x0a7f0c;
    r58 = DYMsg(r35, @selector(setFrame:), CGRectMake(0.0, 44, d2, d3));

label_0x0a7f0c: ;
    if (!1) goto label_0x0a8060;
    r59 = DYMsg(r35, @selector(bounds));
    r60 = DYCallSDK(CGRectGetWidth, r59);
    if (d0 <= 10) goto label_0x0a8060;
    r61 = DYCallSDK(NSSelectorFromString, @"effectWithStyle:");
    if (!DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x0a7f90;
    r62 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"UIGlassEffect"), r61);
    if (!(r62 & 1)) goto label_0x0a7f90;
    r63 = DYMsg(DYCallSDK(NSClassFromString, @"UIGlassEffect"), r61, (r2 == 2));
    if (!r63) goto label_0x0a7f90;
    r64 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r61, (r2 == 2));
    r65 = DYCallSDK(objc_opt_respondsToSelector, r63, r64, (r2 == 2));
    if (!(r65 & 1)) goto label_0x0a7f88;
    r66 = DYCallSDK(NSSelectorFromString, @"setInteractive:", r64, (r2 == 2));
    r67 = DYMsg(r63, r66, 1);

label_0x0a7f88: ;
    goto label_0x0a7fbc;

label_0x0a7f90: ;
    r68 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((r2 == 2) ? DYVal(6 ) : DYVal(8)));
    r69 = DYMsg(r35, @selector(setEffect:), r68);
    r70 = DYMsg(r35, @selector(layer));
    r71 = DYMsg(r70, @selector(setBorderWidth:), 0.55);
    r72 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r68, v3);
    r73 = DYMsg(r72, @selector(CGColor));
    r74 = DYMsg(r35, @selector(layer));
    r75 = DYMsg(r74, @selector(setBorderColor:), r73);
    r76 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r77 = DYMsg(r35, @selector(setAccessibilityLabel:), r76);

label_0x0a8060: ;
    r78 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r79 = DYMsg(r78, @selector(CGColor));
    r80 = DYMsg((0 + 1), @selector(layer));
    r81 = DYMsg(r80, @selector(setShadowColor:), r79);
    r82 = DYMsg((0 + 1), @selector(layer));
    r83 = DYMsg(r82, @selector(setShadowOpacity:), r79);
    r84 = DYMsg((0 + 1), @selector(layer));
    r85 = DYMsg(r84, @selector(setShadowRadius:), r79);
    r86 = DYMsg((0 + 1), @selector(layer));
    r87 = DYMsg(r86, @selector(setShadowOffset:), r79);
    if (stack_chk_guard != ((r2 == 2) ? DYVal(4 ) : DYVal(0))) goto label_0x0a8120;
    return;

label_0x0a8120: ;

label_0x0a7c34: ;
label_0x0a7c38: ;
label_0x0a7c5c: ;
label_0x0a7cd4: ;
label_0x0a7ce0: ;
label_0x0a7d04: ;
label_0x0a7d1c: ;
label_0x0a7e28: ;
label_0x0a7e5c: ;
label_0x0a7e90: ;
label_0x0a7eac: ;
label_0x0a7eb0: ;
label_0x0a7fbc: ;
label_0x0a8104: ;
label_0x0a8108: ;
    return;
}

// [0x0a8124..0x0a821c]
+ (void)hookPopoverActionSheet {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x30, local_0x50, local_0x80;
    if (!DYCallSDK(NSClassFromString, @"AWEPopoverActionSheet")) goto label_0x0a8200;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPopoverActionSheet"), @selector(layoutSubviews), &local_0x50);
    *(&local_0x80 + 0x18) = r1;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEPopoverActionSheet"), @selector(didMoveToWindow), &local_0x0);
    *(&local_0x30 + 0x18) = r2;
    r3 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWEPopoverActionSheet"), @selector(didMoveToWindow));
    r4 = __Block_object_dispose(&local_0x80, 8, DYCallSDK(NSClassFromString, @"AWEPopoverActionSheet"), @selector(didMoveToWindow));

label_0x0a8200: ;
    return;
    r5 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x0a8214;
    r6 = __Block_object_dispose(&local_0x80, 8);
    r7 = __Unwind_Resume(r5, 8);

label_0x0a8214: ;
    return;
}

// [0x0a821c..0x0a82ac]
+ (void)hookStreakComponents {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    if (!DYCallSDK(NSClassFromString, @"AWEIMChatCellConsecutiveChatTagComponent")) goto label_0x0a829c;
    r1 = DYCallSDK(NSSelectorFromString, @"asyncDidUpdateIMStreakViewWithViewConfig:manager:");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMChatCellConsecutiveChatTagComponent"), r1, &local_0x0);
    *(&local_0x30 + 0x18) = r2;
    r3 = __Block_object_dispose(&local_0x30, 8, DYCallSDK(NSClassFromString, @"AWEIMChatCellConsecutiveChatTagComponent"), r1);

label_0x0a829c: ;
    return;
    r4 = __Block_object_dispose(&local_0x30, 8);
    r5 = __Unwind_Resume(v0, 8);
    return;
}

// [0x0a82ac..0x0a84e0]
+ (void)hookMessageTabVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x50, local_0x78, local_0x8, local_0x98, local_0xc0, local_0xe0;
    DYVal v29;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEIMMessageTabViewController", @"AWEIMMessageTabRootViewController"]);
    if (!r1) goto label_0x0a847c;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLoad), (v29 - 0x98));
    *((v29 - 0x70) + 0x18) = r2;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewWillAppear:), &local_0xe0);
    *((v29 - 0xb8) + 0x18) = r3;
    r4 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidAppear:), &local_0x98);
    *(&local_0xc0 + 0x18) = r4;
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidDisappear:), &local_0x50);
    *(&local_0x78 + 0x18) = r5;
    r6 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(preferredStatusBarStyle), &local_0x8);
    *(&local_0x30 + 0x18) = r6;
    r7 = __Block_object_dispose(&local_0x30, 8, r1, @selector(preferredStatusBarStyle));
    r8 = __Block_object_dispose(&local_0x78, 8, r1, @selector(preferredStatusBarStyle));
    r9 = __Block_object_dispose(&local_0xc0, 8, r1, @selector(preferredStatusBarStyle));
    r10 = __Block_object_dispose((v29 - 0xb8), 8, r1, @selector(preferredStatusBarStyle));
    r11 = __Block_object_dispose((v29 - 0x70), 8, r1, @selector(preferredStatusBarStyle));
    return;

label_0x0a847c: ;
    DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"[Warn] MessageTabVC class not found");
    return;
    r12 = __Block_object_dispose(&local_0x30, 8, @"[Warn] MessageTabVC class not found");
    goto label_0x0a84b4;
    r13 = __Block_object_dispose(&local_0x78, 8, @"[Warn] MessageTabVC class not found");
    goto label_0x0a84c0;
    r14 = __Block_object_dispose(&local_0xc0, 8, @"[Warn] MessageTabVC class not found");
    goto label_0x0a84cc;
    r15 = __Block_object_dispose((v29 - 0xb8), 8, @"[Warn] MessageTabVC class not found");
    goto label_0x0a84d8;
    r16 = __Block_object_dispose((v29 - 0x70), 8, @"[Warn] MessageTabVC class not found");
    r17 = __Unwind_Resume(r15, 8, @"[Warn] MessageTabVC class not found");

label_0x0a84b4: ;
label_0x0a84c0: ;
label_0x0a84cc: ;
label_0x0a84d8: ;
    return;
}

// [0x0a84e0..0x0a8b7c]
+ (void)hookChatListVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x10, local_0x120, local_0x150, local_0x170, local_0x1a0, local_0x1c0, local_0x1f0, local_0x210, local_0x240, local_0x270, local_0x290, local_0x2d8;
    DYVal local_0x300, local_0x320, local_0x348, local_0x368, local_0x390, local_0x3b0, local_0x40, local_0x60, local_0x90, local_0xc0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEIMChatListViewController"]);
    if (!r1) goto label_0x0a8a94;
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidLoad), &local_0x368);
    *(&local_0x390 + 0x18) = r2;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(viewDidAppear:), &local_0x320);
    *(&local_0x348 + 0x18) = r3;
    r4 = DYMsg(objc_getClass("UITableView"), @selector(class));
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r4, @selector(reloadData), &local_0x2d8);
    *(&local_0x300 + 0x18) = r5;
    if (!DYCallSDK(NSClassFromString, @"AWEIMChatListDataController")) goto label_0x0a874c;
    r6 = DYMsg(@[@"didUpdateChatList", @"p_didUpdateChatList", @"handleChatListChange"], @selector(countByEnumeratingWithState:objects:count:), &local_0x290, (v29 - 0xf0), 16);
    if (!r6) goto label_0x0a874c;

label_0x0a86a8: ;

label_0x0a86ac: ;
    if ((*DYVal(v8)) == (*&local_0x300)) goto label_0x0a86bc;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"didUpdateChatList", @"p_didUpdateChatList", @"handleChatListChange"]);

label_0x0a86bc: ;
    r8 = DYCallSDK(NSSelectorFromString, v8[0]);
    r9 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMChatListDataController"), @selector(instancesRespondToSelector:), r8);
    if (!r9) goto label_0x0a8734;
    r10 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMChatListDataController"), r8, &local_0x240);
    *(&local_0x270 + 0x18) = r10;
    r11 = __Block_object_dispose(&local_0x270, 8, DYCallSDK(NSClassFromString, @"AWEIMChatListDataController"), r8);
    if ((0 + 1) < r6) goto label_0x0a86ac;
    r12 = DYMsg(@[@"didUpdateChatList", @"p_didUpdateChatList", @"handleChatListChange"], @selector(countByEnumeratingWithState:objects:count:), &local_0x290, (v29 - 0xf0), 16);
    if (r12) goto label_0x0a86a8;

label_0x0a874c: ;
    r13 = DYCallSDK(NSSelectorFromString, @"reloadDataChatList:");
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r13, &local_0x210);
    *(&local_0x270 + 0x18) = r14;
    r15 = DYCallSDK(NSSelectorFromString, @"diffUpdateChatList:", r1, r13);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r15, &local_0x1c0);
    *(&local_0x1f0 + 0x18) = r16;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, @selector(tableView:didSelectRowAtIndexPath:), &local_0x170);
    *(&local_0x1a0 + 0x18) = r17;
    r18 = DYCallSDK(NSSelectorFromString, @"p_finalUpdateChatList:forceReloadUI:", r1, @selector(tableView:didSelectRowAtIndexPath:));
    r19 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r18, &local_0x120);
    *(&local_0x150 + 0x18) = r19;
    if (!DYCallSDK(NSClassFromString, @"AWEIMChatModel")) goto label_0x0a8a58;
    r20 = DYMsg(@[@"setUnreadCount:", @"setChatCellDisplayUnreadCount:", @"setChatCellDisplayDotUnreadCount:", @"setDotUnreadCount:", @"setRealUnreadCount:", @"setProcessedUnreadCount:"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x3b0, 16);
    if (!r20) goto label_0x0a89b8;

label_0x0a88e4: ;

label_0x0a88e8: ;
    if ((*DYVal(v8)) == (*&local_0x150)) goto label_0x0a88f8;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"setUnreadCount:", @"setChatCellDisplayUnreadCount:", @"setChatCellDisplayDotUnreadCount:", @"setDotUnreadCount:", @"setRealUnreadCount:", @"setProcessedUnreadCount:"]);

label_0x0a88f8: ;
    r22 = DYCallSDK(NSSelectorFromString, v8[0]);
    r23 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMChatModel"), @selector(instanceMethodSignatureForSelector:), r22);
    r24 = DYMsg(r23, @selector(numberOfArguments));
    if (r24 != 3) goto label_0x0a8998;
    r25 = DYMsg(r23, @selector(getArgumentTypeAtIndex:), 2);
    r26 = DYCallSDK(memchr, "qQiIlLsS", (*DYVal(r25)), 9);
    if (!r26) goto label_0x0a8998;
    r27 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMChatModel"), r22, &local_0x90);
    g_data_0x746028 = r27;
    r28 = __Block_object_dispose(&local_0xc0, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r22);
    if ((0 + 1) < r20) goto label_0x0a88e8;
    r29 = DYMsg(@[@"setUnreadCount:", @"setChatCellDisplayUnreadCount:", @"setChatCellDisplayDotUnreadCount:", @"setDotUnreadCount:", @"setRealUnreadCount:", @"setProcessedUnreadCount:"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x3b0, 16);
    if (r29) goto label_0x0a88e4;

label_0x0a89b8: ;
    r30 = DYCallSDK(NSSelectorFromString, @"setMute:");
    r31 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMChatModel"), r30, &local_0x60);
    *(&local_0xc0 + 0x18) = r31;
    r32 = DYCallSDK(NSSelectorFromString, @"setIsMute:", DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r30);
    r33 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMChatModel"), r32, &local_0x10);
    *(&local_0x40 + 0x18) = r33;
    r34 = __Block_object_dispose(&local_0x40, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r35 = __Block_object_dispose(&local_0xc0, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r36 = __Block_object_dispose(&local_0x150, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r37 = __Block_object_dispose(&local_0x1a0, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r38 = __Block_object_dispose(&local_0x1f0, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r39 = __Block_object_dispose(&local_0x270, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r40 = __Block_object_dispose(&local_0x300, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r41 = __Block_object_dispose(&local_0x348, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    r42 = __Block_object_dispose(&local_0x390, 8, DYCallSDK(NSClassFromString, @"AWEIMChatModel"), r32);
    if (stack_chk_guard != &local_0x40) goto label_0x0a8ab4;
    return;

label_0x0a8a94: ;
    if (stack_chk_guard != v8) goto label_0x0a8ab4;
    DYMsg(DYCallSDK(NSClassFromString, @"AWEIMChatModel")[0xf60], @selector(log:), @"[Warn] objc_getClass("AWEIMChatListViewController") not found");
    return;

label_0x0a8ab4: ;
    r43 = __Block_object_dispose(&local_0x40, 8);
    goto label_0x0a8b20;
    goto label_0x0a8b1c;
    goto label_0x0a8b1c;
    goto label_0x0a8b44;
    goto label_0x0a8b44;
    goto label_0x0a8b3c;
    goto label_0x0a8b44;
    goto label_0x0a8b44;
    goto label_0x0a8ae0;

label_0x0a8ae0: ;
    goto label_0x0a8b4c;
    goto label_0x0a8b50;
    goto label_0x0a8b30;
    goto label_0x0a8b30;
    goto label_0x0a8b3c;
    goto label_0x0a8b3c;
    goto label_0x0a8b60;
    goto label_0x0a8b68;
    goto label_0x0a8b3c;
    goto label_0x0a8b44;
    goto label_0x0a8b3c;

label_0x0a8b1c: ;
    r44 = __Block_object_dispose(&local_0xc0, 8);
    goto label_0x0a8b48;
    goto label_0x0a8b44;
    goto label_0x0a8b3c;

label_0x0a8b30: ;
    goto label_0x0a8b54;
    goto label_0x0a8b44;

label_0x0a8b3c: ;
    goto label_0x0a8b5c;

label_0x0a8b44: ;
    r45 = __Block_object_dispose(&local_0x150, 8);
    r46 = __Block_object_dispose(&local_0x1a0, 8);
    r47 = __Block_object_dispose(&local_0x1f0, 8);

label_0x0a8b54: ;
    r48 = __Block_object_dispose(&local_0x270, 8);
    r49 = __Block_object_dispose(&local_0x300, 8);

label_0x0a8b60: ;
    r50 = __Block_object_dispose(&local_0x348, 8);

label_0x0a8b68: ;
    r51 = __Block_object_dispose(&local_0x390, 8);
    goto label_0x0a8b78;
    r52 = __Unwind_Resume(r51, 8);

label_0x0a8734: ;
label_0x0a8998: ;
label_0x0a8a58: ;
label_0x0a8b20: ;
label_0x0a8b48: ;
label_0x0a8b4c: ;
label_0x0a8b50: ;
label_0x0a8b5c: ;
label_0x0a8b78: ;
    return;
}

// [0x0a8b7c..0x0a964c]
+ (void)hookSkylightComponent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84;
    DYVal local_0x0, local_0x100, local_0x130, local_0x150, local_0x180, local_0x1a0, local_0x1d0, local_0x200, local_0x230, local_0x260, local_0x290, local_0x2c0;
    DYVal local_0x2f0, local_0x30, local_0x320, local_0x350, local_0x380, local_0x3b0, local_0x3d0, local_0x400, local_0x430, local_0x460, local_0x4a0, local_0x4d0;
    DYVal local_0x500, local_0x520, local_0x550, local_0x570, local_0x5a0, local_0x60, local_0x90, local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEIMSkylightDataComponent"]);
    if (!r1) goto label_0x0a8cd0;
    r2 = DYCallSDK(NSSelectorFromString, @"componentDidMounted:", @[@"AWEIMSkylightDataComponent"]);
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r2, &local_0x570);
    *(&local_0x5a0 + 0x18) = r3;
    r4 = DYCallSDK(NSSelectorFromString, @"refreshWithCompletion:", r1, r2);
    r5 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r4, &local_0x520);
    *(&local_0x550 + 0x18) = r5;
    r6 = DYCallSDK(NSSelectorFromString, @"setCellVMDict:", r1, r4);
    r7 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r1, r6, &local_0x4d0);
    *(&local_0x500 + 0x18) = r7;
    r8 = __Block_object_dispose(&local_0x500, 8, r1, r6);
    r9 = __Block_object_dispose(&local_0x550, 8, r1, r6);
    r10 = __Block_object_dispose(&local_0x5a0, 8, r1, r6);

label_0x0a8cd0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel")) goto label_0x0a8f70;
    r11 = DYCallSDK(NSSelectorFromString, @"setFriendInfoModel:");
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMOnlineContactAvatarViewModel"), r11, &local_0x4a0);
    *(&local_0x5a0 + 0x18) = r12;
    r13 = DYMsg(@[@"setOnline:", @"setIsOnline:", @"setHasUnreadStory:", @"setHasStory:", @"setIsLiving:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x460, (v29 - 0xf0), 16);
    if (!r13) goto label_0x0a8e5c;

label_0x0a8d88: ;

label_0x0a8d8c: ;
    if ((*DYVal(v8)) == (*&local_0x5a0)) goto label_0x0a8d9c;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"setOnline:", @"setIsOnline:", @"setHasUnreadStory:", @"setHasStory:", @"setIsLiving:"]);

label_0x0a8d9c: ;
    r15 = DYCallSDK(NSSelectorFromString, v8[0]);
    r16 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), @selector(instanceMethodSignatureForSelector:), r15);
    r17 = DYMsg(r16, @selector(numberOfArguments));
    if (r17 != 3) goto label_0x0a8e40;
    r18 = DYMsg(r16, @selector(getArgumentTypeAtIndex:), 2);
    r19 = DYCallSDK(memchr, "BcC", (*DYVal(r18)), 4);
    if (!r19) goto label_0x0a8e40;
    r20 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMOnlineContactAvatarViewModel"), r15, &local_0x430);
    *(&local_0x550 + 0x18) = r20;
    r21 = __Block_object_dispose(&local_0x550, 8, DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r15);
    if ((0 + 1) < r13) goto label_0x0a8d8c;
    r22 = DYMsg(@[@"setOnline:", @"setIsOnline:", @"setHasUnreadStory:", @"setHasStory:", @"setIsLiving:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x460, (v29 - 0xf0), 16);
    if (r22) goto label_0x0a8d88;

label_0x0a8e5c: ;
    r23 = DYCallSDK(NSSelectorFromString, @"setStoryCoverInfos:");
    r24 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMOnlineContactAvatarViewModel"), r23, &local_0x400);
    *(&local_0x550 + 0x18) = r24;
    r25 = DYCallSDK(NSSelectorFromString, @"setStory25ColorRingParamsBlock:", DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r23);
    r26 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMOnlineContactAvatarViewModel"), r25, &local_0x3d0);
    *(&local_0x500 + 0x18) = r26;
    r27 = DYCallSDK(NSSelectorFromString, @"setMomentColorRingInfo:", DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r25);
    r28 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMOnlineContactAvatarViewModel"), r27, &local_0x380);
    *(&local_0x3b0 + 0x18) = r28;
    r29 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r30 = __Block_object_dispose(&local_0x500, 8, DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r31 = __Block_object_dispose(&local_0x550, 8, DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r32 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r33 = DYCallSDK(NSSelectorFromString, @"componentDidMounted:", 8, DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    if (!DYCallSDK(NSClassFromString, @"AWEIMSkylightViewComponent")) goto label_0x0a9054;
    r34 = DYCallSDK(NSSelectorFromString, @"applySnapshot:animatingDifferences:completion:", 8, DYCallSDK(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r35 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMSkylightViewComponent"), @selector(instancesRespondToSelector:), r34);
    if (!r35) goto label_0x0a8ffc;
    r36 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightViewComponent"), r34, &local_0x350);
    *(&local_0x5a0 + 0x18) = r36;
    r37 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightViewComponent"), r34);
    r38 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightViewComponent"), r33, &local_0x320);
    *(&local_0x5a0 + 0x18) = r38;
    r39 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightViewComponent"), r33);

label_0x0a9054: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMSkylightInteractComponent")) goto label_0x0a90c0;
    r40 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightInteractComponent"), r33, &local_0x2f0);
    *(&local_0x5a0 + 0x18) = r40;
    r41 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightInteractComponent"), r33);

label_0x0a90c0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMSkylightMomentComponent")) goto label_0x0a912c;
    r42 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightMomentComponent"), r33, &local_0x2c0);
    *(&local_0x5a0 + 0x18) = r42;
    r43 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightMomentComponent"), r33);
    if (!DYCallSDK(NSClassFromString, @"AWEIMSkylightListView")) goto label_0x0a9488;
    r44 = DYCallSDK(NSSelectorFromString, @"viewWillAppear", 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightMomentComponent"), r33);
    r45 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(instancesRespondToSelector:), r44);
    if (!r45) goto label_0x0a91ac;
    r46 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightListView"), r44, &local_0x290);
    *(&local_0x5a0 + 0x18) = r46;
    r47 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), r44);
    r48 = DYCallSDK(NSSelectorFromString, @"refreshWithIgnoreFrequency:", 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), r44);
    r49 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(instancesRespondToSelector:), r48);
    if (!r49) goto label_0x0a9214;
    r50 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightListView"), r48, &local_0x260);
    *(&local_0x5a0 + 0x18) = r50;
    r51 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), r48);

label_0x0a9214: ;
    r52 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r53 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r52, @selector(setContentOffset:), &local_0x230);
    *(&local_0x5a0 + 0x18) = r53;
    r54 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r52, @selector(setContentOffset:animated:), &local_0x200);
    *(&local_0x550 + 0x18) = r54;
    r55 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r56 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r55, @selector(scrollToItemAtIndexPath:atScrollPosition:animated:), &local_0x1d0);
    *(&local_0x500 + 0x18) = r56;
    r57 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightListView"), @selector(didMoveToWindow), &local_0x1a0);
    *(&local_0x3b0 + 0x18) = r57;
    r58 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightListView"), @selector(didMoveToSuperview), &local_0x150);
    *(&local_0x180 + 0x18) = r58;
    r59 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightListView"), @selector(setFrame:), &local_0x100);
    *(&local_0x130 + 0x18) = r59;
    r60 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightListView"), @selector(setHidden:), &local_0xb0);
    *(&local_0xe0 + 0x18) = r60;
    r61 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightListView"), @selector(layoutSubviews), &local_0x60);
    *(&local_0x90 + 0x18) = r61;
    r62 = __Block_object_dispose(&local_0x90, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r63 = __Block_object_dispose(&local_0xe0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r64 = __Block_object_dispose(&local_0x130, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r65 = __Block_object_dispose(&local_0x180, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r66 = __Block_object_dispose(&local_0x3b0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r67 = __Block_object_dispose(&local_0x500, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r68 = __Block_object_dispose(&local_0x550, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r69 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));

label_0x0a9488: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMSkylightCommonCell")) goto label_0x0a955c;
    r70 = DYCallSDK(NSSelectorFromString, @"renderWithViewModel:");
    r71 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMSkylightCommonCell"), @selector(instancesRespondToSelector:), r70);
    if (!r71) goto label_0x0a9504;
    r72 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightCommonCell"), r70, &local_0x30);
    *(&local_0x5a0 + 0x18) = r72;
    r73 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightCommonCell"), r70);

label_0x0a9504: ;
    r74 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(@"AWEIMSkylightCommonCell"), @selector(layoutSubviews), &local_0x0);
    *(&local_0x5a0 + 0x18) = r74;
    r75 = __Block_object_dispose(&local_0x5a0, 8, DYCallSDK(NSClassFromString, @"AWEIMSkylightCommonCell"), @selector(layoutSubviews));
    if (stack_chk_guard != &local_0x5a0) goto label_0x0a9570;
    return;

label_0x0a9570: ;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a95d0;
    goto label_0x0a9600;
    goto label_0x0a9600;
    goto label_0x0a9624;
    goto label_0x0a9624;
    goto label_0x0a9640;
    r76 = __Block_object_dispose(&local_0x90, 8);
    goto label_0x0a95ac;
    r77 = __Block_object_dispose(&local_0xe0, 8);
    goto label_0x0a95bc;
    goto label_0x0a9640;
    r78 = __Block_object_dispose(&local_0x130, 8);
    goto label_0x0a95c8;
    r79 = __Block_object_dispose(&local_0x180, 8);
    goto label_0x0a95d4;

label_0x0a95d0: ;
    r80 = __Block_object_dispose(&local_0x3b0, 8);
    goto label_0x0a9604;
    goto label_0x0a9600;
    goto label_0x0a9624;
    goto label_0x0a9624;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9640;

label_0x0a9600: ;

label_0x0a9604: ;
    r81 = __Block_object_dispose(&local_0x500, 8);
    goto label_0x0a9628;
    goto label_0x0a9624;
    goto label_0x0a9624;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9640;

label_0x0a9624: ;
    r82 = __Block_object_dispose(&local_0x550, 8);
    goto label_0x0a9644;
    goto label_0x0a9640;
    goto label_0x0a9640;
    goto label_0x0a9648;

label_0x0a9640: ;
    r83 = __Block_object_dispose(&local_0x5a0, 8);
    r84 = __Unwind_Resume(v0, 8);

label_0x0a8e40: ;
label_0x0a8f70: ;
label_0x0a8ffc: ;
label_0x0a912c: ;
label_0x0a91ac: ;
label_0x0a955c: ;
label_0x0a95ac: ;
label_0x0a95bc: ;
label_0x0a95c8: ;
label_0x0a95d4: ;
label_0x0a9628: ;
label_0x0a9644: ;
label_0x0a9648: ;
    return;
}

// [0x0a964c..0x0a9900]
+ (void)hookNavComponents {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x118, local_0x138, local_0x38, local_0x68, local_0x8, local_0xa0, local_0xe8;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYCallSDK(NSSelectorFromString, @"componentDidMounted:");
    r2 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEIMMessageTabPlusButtonComponent"]);
    if (!r2) goto label_0x0a96d8;
    r3 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r2, r1, &local_0xe8);
    *(&local_0x118 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x118, 8, r2, r1);

label_0x0a96d8: ;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x138, 2);
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf8), 16);
    if (!r6) goto label_0x0a97e0;

label_0x0a9740: ;

label_0x0a9744: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x0a9754;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x0a9754: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x0a97c4;
    r8 = DYMsg(v8[0], @selector(isEqualToString:), @"AWEIMMessageTabNaviBarSearchComponent");
    r9 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), NSClassFromString(v8[0]), r1, &local_0x68);
    g_data_0x0a9960 = r9;
    r10 = __Block_object_dispose(&local_0x118, 8, DYCallSDK(NSClassFromString, v8[0]), r1);
    if ((0 + 1) < r6) goto label_0x0a9744;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf8), 16);
    if (r11) goto label_0x0a9740;
    r12 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEIMMessageTabSideBarButtonComponent"]);
    if (!r12) goto label_0x0a9860;
    r13 = DYCallSDK(NSSelectorFromString, @"hostVC_viewDidAppear", 8, @[@"AWEIMMessageTabSideBarButtonComponent"], (v29 - 0xf8));
    r14 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r12, r13, &local_0x38);
    *(&local_0x118 + 0x18) = r14;
    r15 = __Block_object_dispose(&local_0x118, 8, r12, r13);
    r16 = DYMsg(objc_getClass("TKKSRuntime"), @selector(firstExistingClassFromNames:), @[@"AWEIMMessageTabInteractComponent"]);
    if (!r16) goto label_0x0a98c8;
    r17 = DYMsg(objc_getClass("TKKSRuntime"), @selector(hookInstanceMethod:selector:withBlock:), r16, r1, &local_0x8);
    *(&local_0x118 + 0x18) = r17;
    r18 = __Block_object_dispose(&local_0x118, 8, r16, r1);
    if (stack_chk_guard != &local_0x118) goto label_0x0a98dc;
    return;

label_0x0a98dc: ;
    goto label_0x0a98ec;
    goto label_0x0a98ec;
    goto label_0x0a98ec;

label_0x0a98ec: ;
    r19 = __Block_object_dispose(&local_0x118, 8);
    goto label_0x0a98fc;
    r20 = __Unwind_Resume(r19, 8);

label_0x0a97c4: ;
label_0x0a97e0: ;
label_0x0a9860: ;
label_0x0a98c8: ;
label_0x0a98fc: ;
    return;
}

@end
