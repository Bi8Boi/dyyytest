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
    r1 = [[TKKSMessageCoordinator alloc] init];
    g_data_0x88d008 = r1;
    return g_data_0x88d008;
}

// [0x0a9900..0x0a9948] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9920;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setPlusButtonComponent:arg1];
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
    r1 = [TKKSMessageCoordinator shared];
    if (arg0[0x30] != 1) goto label_0x0a9998;
    r2 = [(id)r1 setSearchComponent:arg1];
    goto label_0x0a999c;

label_0x0a9998: ;
    r3 = [(id)v0 setSearchButtonComponent:v2];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setSideBarComponent:arg1];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setInteractComponent:arg1];
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x0a9a18: ;
    return (DYVal)DYVal();
}

// [0x0a9a60..0x0a9a6c]
DYVal hook_or_fn_0x0a9a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] refreshInteractEntryBadgeFromChats:0];
}

// [0x0a9a6c..0x0a9acc] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9a8c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setSkylightDataComponent:arg1];
    r3 = [TKKSMessageCoordinator shared];
    r4 = [(id)r3 scheduleSyncSkylight];
    return arg1;

label_0x0a9a8c: ;
    return (DYVal)DYVal();
}

// [0x0a9acc..0x0a9b2c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9acc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9aec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setSkylightDataComponent:arg1];
    r3 = [TKKSMessageCoordinator shared];
    r4 = [(id)r3 scheduleSyncSkylight];
    return arg1;

label_0x0a9aec: ;
    return (DYVal)DYVal();
}

// [0x0a9b2c..0x0a9b8c] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9b4c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setSkylightDataComponent:arg1];
    r3 = [TKKSMessageCoordinator shared];
    r4 = [(id)r3 scheduleSyncSkylight];
    return arg1;

label_0x0a9b4c: ;
    return (DYVal)DYVal();
}

// [0x0a9b8c..0x0a9bc8] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9ba8;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = [TKKSMessageCoordinator shared];
    r3 = [(id)r2 scheduleSyncSkylight];
    return r2;

label_0x0a9ba8: ;
    return (DYVal)DYVal();
}

// [0x0a9bc8..0x0a9c04] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9be4;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = [TKKSMessageCoordinator shared];
    r3 = [(id)r2 scheduleSyncSkylight];
    return r2;

label_0x0a9be4: ;
    return (DYVal)DYVal();
}

// [0x0a9c04..0x0a9c40] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9c04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9c20;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = [TKKSMessageCoordinator shared];
    r3 = [(id)r2 scheduleSyncSkylight];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 scheduleSyncSkylight];
    return arg1;

label_0x0a9c84: ;
    return (DYVal)DYVal();
}

// [0x0a9c94..0x0a9cd0] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9c94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9cb0;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r2 = [TKKSMessageCoordinator shared];
    r3 = [(id)r2 scheduleSyncSkylight];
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
    r1 = [TKKSMessageCoordinator shared];
    *&local_0x38 = /* weak */ arg1;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;

label_0x0a9d04: ;
    return (DYVal)DYVal();
}

// [0x0a9d6c..0x0a9dcc] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9d8c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setSkylightViewComponent:arg1];
    r3 = [TKKSMessageCoordinator shared];
    r4 = [(id)r3 scheduleSyncSkylight];
    return arg1;

label_0x0a9d8c: ;
    return (DYVal)DYVal();
}

// [0x0a9dcc..0x0a9e14] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9dec;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setSkylightInteractComponent:arg1];
    return arg1;

label_0x0a9dec: ;
    return (DYVal)DYVal();
}

// [0x0a9e14..0x0a9e74] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9e14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9e34;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 setSkylightMomentComponent:arg1];
    r3 = [TKKSMessageCoordinator shared];
    r4 = [(id)r3 scheduleSyncSkylight];
    return arg1;

label_0x0a9e34: ;
    return (DYVal)DYVal();
}

// [0x0a9e74..0x0a9eec] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 shouldSuppressNativeSkylightAutoRefresh:arg1];
    if (!r2) goto label_0x0a9ec4;
    r3 = DY_SDK_CALL(CACurrentMediaTime, r2, arg1, arg1, arg3);
    r4 = [(id)r1 setNativeSkylightLockUntil:arg1];
    r5 = [(id)r1 restoreNativeSkylightOffsetIfNeeded];
    goto label_0x0a9edc;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0a9ed4;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg1, arg3);
    r6 = [(id)r1 handleNativeSkylightView:arg1];
    return arg1;

label_0x0a9ec4: ;
label_0x0a9ed4: ;
label_0x0a9edc: ;
    return (DYVal)DYVal();
}

// [0x0a9eec..0x0a9f68] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0a9eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [TKKSMessageCoordinator shared];
    if ((arg2 & 1)) goto label_0x0a9f48;
    r2 = [(id)r1 shouldSuppressNativeSkylightAutoRefresh:arg1];
    if (!r2) goto label_0x0a9f48;
    r3 = DY_SDK_CALL(CACurrentMediaTime, r2, arg1, arg1, arg3);
    r4 = [(id)r1 setNativeSkylightLockUntil:arg1];
    r5 = [(id)r1 restoreNativeSkylightOffsetIfNeeded];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 shouldBlockProgrammaticSkylightScroll:arg1 targetOffset:arg3];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 shouldBlockProgrammaticSkylightScroll:arg1 targetOffset:arg3];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 isManagedNativeSkylightCollectionView:arg1];
    if (!r2) goto label_0x0aa088;
    r3 = [(id)r1 nativeSkylightRestoring];
    if ((r3 & 1)) goto label_0x0aa088;
    r4 = [(id)r1 nativeSkylightAllowRefresh];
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
    r1 = [(id)arg1 window];
    if (!r1) goto label_0x0aa100;
    r2 = [TKKSMessageCoordinator shared];
    r3 = [(id)r2 handleNativeSkylightView:arg1];

label_0x0aa100: ;
    return arg1;
}

// [0x0aa10c..0x0aa150] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa10c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa128;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 nativeSkylightViewDidMoveToSuperview:arg1];
    return arg1;

label_0x0aa128: ;
    return (DYVal)DYVal();
}

// [0x0aa150..0x0aa1ac] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 adjustedFrameForNativeSkylightView:arg1 proposed:arg3];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 shouldKeepNativeSkylightVisible:arg1];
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
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 layoutMountedNativeSkylightView:arg1];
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
    r1 = DY_SDK_CALL(objc_setAssociatedObject, arg1, 0x88b973, arg2, 1);
    r2 = [TKKSMessageCoordinator shared];
    r3 = [(id)r2 styleHostedSkylightCell:arg1 force:1];
    r4 = [TKKSMessageCoordinator shared];
    r5 = [(id)r4 scheduleSyncSkylight];
    return arg1;
}

// [0x0aa2e0..0x0aa328] // Refs: TKKSMessageCoordinator
DYVal hook_or_fn_0x0aa2e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x0aa2fc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    r1 = [TKKSMessageCoordinator shared];
    r2 = [(id)r1 styleHostedSkylightCell:arg1 force:0];
    return arg1;

label_0x0aa2fc: ;
    return (DYVal)DYVal();
}

// [0x0aa328..0x0aa424] // Refs: TKKSRuntime
DYVal hook_or_fn_0x0aa328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = [arg0[0x20] nativeSkylightView];
    r2 = [TKKSRuntime safeObjectFrom:r1 selectors:@[@"skylightInterface"]];
    if (!*(arg0 + 0x28)) goto label_0x0aa418;
    if (!r2) goto label_0x0aa3a0;
    if (r2 == *(arg0 + 0x28)) goto label_0x0aa3a4;
    goto label_0x0aa418;
    r3 = [arg0[0x20] setSkylightViewComponent:*(arg0 + 0x28)];
    r4 = [arg0[0x20] scheduleSyncSkylight];
    r5 = [arg0[0x20] dailySnapshotGeneration];
    r6 = [arg0[0x20] setDailySnapshotGeneration:(r5 + 1)];
    r7 = DY_SDK_CALL(dispatch_time, 0, 0x20c85580, (r5 + 1), @[@"skylightInterface"]);
    r8 = DY_SDK_CALL(dispatch_after, r7, dispatch_main_q, &local_0x8, @[@"skylightInterface"]);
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
    r1 = [arg0[0x20] dailySnapshotGeneration];
    if (arg0[0x30] != r1) goto label_0x0aa47c;
    if (!*(arg0 + 0x28)) goto label_0x0aa47c;
    r2 = [arg0[0x20] skylightViewComponent];
    if (r2 == *(arg0 + 0x28)) goto label_0x0aa484;

label_0x0aa47c: ;
    return v0;

label_0x0aa484: ;
    return [arg0[0x20] scheduleSyncSkylight];
}

#pragma mark - @implementation TKKSMessageHook

@implementation TKKSMessageHook

// [0x0a7a0c..0x0a7a64]
+ (void)didDisplayConversation:(id)didDisplayConversation {
    DYVal r1, r2, r3, r4;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 enabled];
    if (!r2) goto label_0x0a7a58;
    r3 = [TKKSMessageCoordinator shared];
    r4 = [(id)r3 recordDisplayedConversation:didDisplayConversation];

label_0x0a7a58: ;
    return;
}

// [0x0a7a64..0x0a7aa8]
+ (void)installHooks {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self hookMessageTabVC];
    r2 = [self hookChatListVC];
    r3 = [self hookStreakComponents];
    r4 = [self hookSkylightComponent];
    r5 = [self hookNavComponents];
    [self hookPopoverActionSheet];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageLongPressGlassMode];
    if (!applyLongPressGlassToPopoverSheet) goto label_0x0a8108;
    if (r2 < 1) goto label_0x0a8108;
    r3 = applyLongPressGlassToPopoverSheet.subviews;
    r4 = [(id)r3 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0x100) count:16];
    if (!r4) goto label_0x0a7db8;

label_0x0a7b4c: ;

label_0x0a7b54: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a7b64;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x0a7b64: ;
    r6 = [v8[0] bounds];
    r7 = DY_SDK_CALL(CGRectGetWidth, r6);
    r8 = [v8[0] bounds];
    r9 = DY_SDK_CALL(CGRectGetHeight, r8);
    if (d8 > d9) goto label_0x0a7c38;
    if (d8 > d10) goto label_0x0a7c38;
    if (d0 > d11) goto label_0x0a7c38;
    r10 = [v8[0] subviews];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (!r11) goto label_0x0a7c34;

label_0x0a7bd0: ;

label_0x0a7bd4: ;
    if ((*v8) == (*v8)) goto label_0x0a7be4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x0a7be4: ;
    r13 = [UIButton class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if ((0 + 1) < r11) goto label_0x0a7bd4;
    r15 = [(id)r10 countByEnumeratingWithState:&local_0xb0 objects:&local_0x230 count:16];
    if (r15) goto label_0x0a7bd0;
    if ((0 + v8) > 0) goto label_0x0a7c5c;
    goto label_0x0a7c38;
    if ((0 + 1) < r3) goto label_0x0a7b54;
    r16 = [(id)r3 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0x100) count:16];
    if (r16) goto label_0x0a7b4c;
    goto label_0x0a8104;
    if (!r3) goto label_0x0a8108;
    r17 = [(id)r3 layer];
    r18 = hook_or_fn_0x0ab1ac(r17, r13, &local_0xf0, (v29 - 0x100));
    r19 = applyLongPressGlassToPopoverSheet.layer;
    r20 = hook_or_fn_0x0ab1ac(r19, r13, &local_0xf0, (v29 - 0x100));
    r21 = applyLongPressGlassToPopoverSheet.subviews;
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
    if (!r22) goto label_0x0a7d1c;

label_0x0a7cd0: ;
    if ((*v8) == (*v8)) goto label_0x0a7ce0;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);
    if ((*v8)[0] == r3) goto label_0x0a7d04;
    r24 = [(*v8)[0] layer];
    r25 = hook_or_fn_0x0ab1ac(r24);
    if ((0 + 1) < r22) goto label_0x0a7cd4;
    r26 = [(id)r21 countByEnumeratingWithState:&local_0x70 objects:&local_0x1b0 count:16];
    if (r26) goto label_0x0a7cd0;
    r27 = [UIColor clearColor];
    r28 = [(id)r3 setBackgroundColor:r27];
    r29 = [(id)r3 viewWithTag:0x15b59];
    if (!r29) goto label_0x0a7dc0;
    r30 = [(id)r3 subviews];
    r31 = [(id)r30 firstObject];
    if (r31 == r29) goto label_0x0a7d90;
    r32 = [(id)r3 sendSubviewToBack:r29];

label_0x0a7d90: ;
    r33 = [(id)r29 accessibilityLabel];
    r34 = [(id)r33 integerValue];
    goto label_0x0a7e28;

label_0x0a7db8: ;
    goto label_0x0a8104;

label_0x0a7dc0: ;
    r35 = [[UIVisualEffectView alloc] initWithEffect:0];
    r36 = [(id)r35 setTag:0x15b59];
    r37 = [(id)r35 setUserInteractionEnabled:0];
    r38 = [(id)r35 setClipsToBounds:1];
    r39 = [(id)r35 layer];
    r40 = [(id)r39 setCornerRadius:18];
    r41 = [(id)r35 layer];
    r42 = [(id)r41 setCornerCurve:(*kCACornerCurveContinuous)];
    r43 = [(0 + 1) insertSubview:r35 atIndex:0];
    r44 = [(0 + 1) subviews];
    r45 = [(id)r44 countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (!r45) goto label_0x0a7eac;

label_0x0a7e58: ;
    if ((*v8) == (*kCACornerCurveContinuous)) goto label_0x0a7e68;
    r46 = DY_SDK_CALL(objc_enumerationMutation, r44);

label_0x0a7e68: ;
    r47 = [UIButton class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x0a7e90;
    r49 = [v8[0] frame];
    r50 = DY_SDK_CALL(CGRectGetMinY, r49, r47);
    if ((0 + 1) < r45) goto label_0x0a7e5c;
    r51 = [(id)r44 countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (r51) goto label_0x0a7e58;
    goto label_0x0a7eb0;
    r52 = [(0 + 1) bounds];
    r53 = DY_SDK_CALL(CGRectGetWidth, r52, r47, &local_0x30, &local_0x130);
    r54 = [(0 + 1) bounds];
    r55 = DY_SDK_CALL(CGRectGetHeight, r54, r47, &local_0x30, &local_0x130);
    r56 = [(id)r35 frame];
    r57 = DY_SDK_CALL(CGRectEqualToRect, r56, r47, &local_0x30, &local_0x130);
    if ((r57 & 1)) goto label_0x0a7f0c;
    r58 = [(id)r35 setFrame:CGRectMake(0.0, 44, d2, d3)];

label_0x0a7f0c: ;
    if (!1) goto label_0x0a8060;
    r59 = [(id)r35 bounds];
    r60 = DY_SDK_CALL(CGRectGetWidth, r59);
    if (d0 <= 10) goto label_0x0a8060;
    r61 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:");
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x0a7f90;
    r62 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r61);
    if (!(r62 & 1)) goto label_0x0a7f90;
    r63 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r61, (r2 == 2));
    if (!r63) goto label_0x0a7f90;
    r64 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r61, (r2 == 2));
    r65 = DY_SDK_CALL(objc_opt_respondsToSelector, r63, r64, (r2 == 2));
    if (!(r65 & 1)) goto label_0x0a7f88;
    r66 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r64, (r2 == 2));
    r67 = objc_msgSend(r63, r66, 1);

label_0x0a7f88: ;
    goto label_0x0a7fbc;

label_0x0a7f90: ;
    r68 = [UIBlurEffect effectWithStyle:((r2 == 2) ? 6 : 8)];
    r69 = [(id)r35 setEffect:r68];
    r70 = [(id)r35 layer];
    r71 = [(id)r70 setBorderWidth:0.55];
    r72 = [UIColor colorWithWhite:r68 alpha:v3];
    r73 = [(id)r72 CGColor];
    r74 = [(id)r35 layer];
    r75 = [(id)r74 setBorderColor:r73];
    r76 = [NSString stringWithFormat:@"%ld"];
    r77 = [(id)r35 setAccessibilityLabel:r76];

label_0x0a8060: ;
    r78 = [UIColor blackColor];
    r79 = [(id)r78 CGColor];
    r80 = [(0 + 1) layer];
    r81 = [(id)r80 setShadowColor:r79];
    r82 = [(0 + 1) layer];
    r83 = [(id)r82 setShadowOpacity:r79];
    r84 = [(0 + 1) layer];
    r85 = [(id)r84 setShadowRadius:r79];
    r86 = [(0 + 1) layer];
    r87 = [(id)r86 setShadowOffset:r79];
    if ((*stack_chk_guard) != ((r2 == 2) ? 4 : 0)) goto label_0x0a8120;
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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPopoverActionSheet")) goto label_0x0a8200;
    r1 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPopoverActionSheet") selector:@selector(layoutSubviews) withBlock:&local_0x50];
    *(&local_0x80 + 0x18) = r1;
    r2 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEPopoverActionSheet") selector:@selector(didMoveToWindow) withBlock:&local_0x0];
    *(&local_0x30 + 0x18) = r2;
    r3 = __Block_object_dispose(&local_0x30, 8, DY_SDK_CALL(NSClassFromString, @"AWEPopoverActionSheet"), @selector(didMoveToWindow));
    r4 = __Block_object_dispose(&local_0x80, 8, DY_SDK_CALL(NSClassFromString, @"AWEPopoverActionSheet"), @selector(didMoveToWindow));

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
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMChatCellConsecutiveChatTagComponent")) goto label_0x0a829c;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"asyncDidUpdateIMStreakViewWithViewConfig:manager:");
    r2 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMChatCellConsecutiveChatTagComponent") selector:r1 withBlock:&local_0x0];
    *(&local_0x30 + 0x18) = r2;
    r3 = __Block_object_dispose(&local_0x30, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatCellConsecutiveChatTagComponent"), r1);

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
    r1 = [TKKSRuntime firstExistingClassFromNames:@[@"AWEIMMessageTabViewController", @"AWEIMMessageTabRootViewController"]];
    if (!r1) goto label_0x0a847c;
    r2 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(viewDidLoad) withBlock:(v29 - 0x98)];
    *((v29 - 0x70) + 0x18) = r2;
    r3 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(viewWillAppear:) withBlock:&local_0xe0];
    *((v29 - 0xb8) + 0x18) = r3;
    r4 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(viewDidAppear:) withBlock:&local_0x98];
    *(&local_0xc0 + 0x18) = r4;
    r5 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(viewDidDisappear:) withBlock:&local_0x50];
    *(&local_0x78 + 0x18) = r5;
    r6 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(preferredStatusBarStyle) withBlock:&local_0x8];
    *(&local_0x30 + 0x18) = r6;
    r7 = __Block_object_dispose(&local_0x30, 8, r1, @selector(preferredStatusBarStyle));
    r8 = __Block_object_dispose(&local_0x78, 8, r1, @selector(preferredStatusBarStyle));
    r9 = __Block_object_dispose(&local_0xc0, 8, r1, @selector(preferredStatusBarStyle));
    r10 = __Block_object_dispose((v29 - 0xb8), 8, r1, @selector(preferredStatusBarStyle));
    r11 = __Block_object_dispose((v29 - 0x70), 8, r1, @selector(preferredStatusBarStyle));
    return;

label_0x0a847c: ;
    [TKKSRuntime log:@"[Warn] MessageTabVC class not found"];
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
    r1 = [TKKSRuntime firstExistingClassFromNames:@[@"AWEIMChatListViewController"]];
    if (!r1) goto label_0x0a8a94;
    r2 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(viewDidLoad) withBlock:&local_0x368];
    *(&local_0x390 + 0x18) = r2;
    r3 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(viewDidAppear:) withBlock:&local_0x320];
    *(&local_0x348 + 0x18) = r3;
    r4 = [UITableView class];
    r5 = [TKKSRuntime hookInstanceMethod:r4 selector:@selector(reloadData) withBlock:&local_0x2d8];
    *(&local_0x300 + 0x18) = r5;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMChatListDataController")) goto label_0x0a874c;
    r6 = [@[@"didUpdateChatList", @"p_didUpdateChatList", @"handleChatListChange"] countByEnumeratingWithState:&local_0x290 objects:(v29 - 0xf0) count:16];
    if (!r6) goto label_0x0a874c;

label_0x0a86a8: ;

label_0x0a86ac: ;
    if ((*v8) == (*&local_0x300)) goto label_0x0a86bc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"didUpdateChatList", @"p_didUpdateChatList", @"handleChatListChange"]);

label_0x0a86bc: ;
    r8 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r9 = [DY_SDK_CALL(NSClassFromString, @"AWEIMChatListDataController") instancesRespondToSelector:r8];
    if (!r9) goto label_0x0a8734;
    r10 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMChatListDataController") selector:r8 withBlock:&local_0x240];
    *(&local_0x270 + 0x18) = r10;
    r11 = __Block_object_dispose(&local_0x270, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatListDataController"), r8);
    if ((0 + 1) < r6) goto label_0x0a86ac;
    r12 = [@[@"didUpdateChatList", @"p_didUpdateChatList", @"handleChatListChange"] countByEnumeratingWithState:&local_0x290 objects:(v29 - 0xf0) count:16];
    if (r12) goto label_0x0a86a8;

label_0x0a874c: ;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"reloadDataChatList:");
    r14 = [TKKSRuntime hookInstanceMethod:r1 selector:r13 withBlock:&local_0x210];
    *(&local_0x270 + 0x18) = r14;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"diffUpdateChatList:", r1, r13);
    r16 = [TKKSRuntime hookInstanceMethod:r1 selector:r15 withBlock:&local_0x1c0];
    *(&local_0x1f0 + 0x18) = r16;
    r17 = [TKKSRuntime hookInstanceMethod:r1 selector:@selector(tableView:didSelectRowAtIndexPath:) withBlock:&local_0x170];
    *(&local_0x1a0 + 0x18) = r17;
    r18 = DY_SDK_CALL(NSSelectorFromString, @"p_finalUpdateChatList:forceReloadUI:", r1, @selector(tableView:didSelectRowAtIndexPath:));
    r19 = [TKKSRuntime hookInstanceMethod:r1 selector:r18 withBlock:&local_0x120];
    *(&local_0x150 + 0x18) = r19;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel")) goto label_0x0a8a58;
    r20 = [@[@"setUnreadCount:", @"setChatCellDisplayUnreadCount:", @"setChatCellDisplayDotUnreadCount:", @"setDotUnreadCount:", @"setRealUnreadCount:", @"setProcessedUnreadCount:"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x3b0 count:16];
    if (!r20) goto label_0x0a89b8;

label_0x0a88e4: ;

label_0x0a88e8: ;
    if ((*v8) == (*&local_0x150)) goto label_0x0a88f8;
    r21 = DY_SDK_CALL(objc_enumerationMutation, @[@"setUnreadCount:", @"setChatCellDisplayUnreadCount:", @"setChatCellDisplayDotUnreadCount:", @"setDotUnreadCount:", @"setRealUnreadCount:", @"setProcessedUnreadCount:"]);

label_0x0a88f8: ;
    r22 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r23 = [DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel") instanceMethodSignatureForSelector:r22];
    r24 = [(id)r23 numberOfArguments];
    if (r24 != 3) goto label_0x0a8998;
    r25 = [(id)r23 getArgumentTypeAtIndex:2];
    r26 = DY_SDK_CALL(memchr, "qQiIlLsS", (*r25), 9);
    if (!r26) goto label_0x0a8998;
    r27 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMChatModel") selector:r22 withBlock:&local_0x90];
    g_data_0x746028 = r27;
    r28 = __Block_object_dispose(&local_0xc0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r22);
    if ((0 + 1) < r20) goto label_0x0a88e8;
    r29 = [@[@"setUnreadCount:", @"setChatCellDisplayUnreadCount:", @"setChatCellDisplayDotUnreadCount:", @"setDotUnreadCount:", @"setRealUnreadCount:", @"setProcessedUnreadCount:"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x3b0 count:16];
    if (r29) goto label_0x0a88e4;

label_0x0a89b8: ;
    r30 = DY_SDK_CALL(NSSelectorFromString, @"setMute:");
    r31 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMChatModel") selector:r30 withBlock:&local_0x60];
    *(&local_0xc0 + 0x18) = r31;
    r32 = DY_SDK_CALL(NSSelectorFromString, @"setIsMute:", DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r30);
    r33 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMChatModel") selector:r32 withBlock:&local_0x10];
    *(&local_0x40 + 0x18) = r33;
    r34 = __Block_object_dispose(&local_0x40, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r35 = __Block_object_dispose(&local_0xc0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r36 = __Block_object_dispose(&local_0x150, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r37 = __Block_object_dispose(&local_0x1a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r38 = __Block_object_dispose(&local_0x1f0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r39 = __Block_object_dispose(&local_0x270, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r40 = __Block_object_dispose(&local_0x300, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r41 = __Block_object_dispose(&local_0x348, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    r42 = __Block_object_dispose(&local_0x390, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel"), r32);
    if ((*stack_chk_guard) != &local_0x40) goto label_0x0a8ab4;
    return;

label_0x0a8a94: ;
    if ((*stack_chk_guard) != v8) goto label_0x0a8ab4;
    [DY_SDK_CALL(NSClassFromString, @"AWEIMChatModel")[0xf60] log:@"[Warn] AWEIMChatListViewController not found"];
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
    r1 = [TKKSRuntime firstExistingClassFromNames:@[@"AWEIMSkylightDataComponent"]];
    if (!r1) goto label_0x0a8cd0;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"componentDidMounted:", @[@"AWEIMSkylightDataComponent"]);
    r3 = [TKKSRuntime hookInstanceMethod:r1 selector:r2 withBlock:&local_0x570];
    *(&local_0x5a0 + 0x18) = r3;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:", r1, r2);
    r5 = [TKKSRuntime hookInstanceMethod:r1 selector:r4 withBlock:&local_0x520];
    *(&local_0x550 + 0x18) = r5;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"setCellVMDict:", r1, r4);
    r7 = [TKKSRuntime hookInstanceMethod:r1 selector:r6 withBlock:&local_0x4d0];
    *(&local_0x500 + 0x18) = r7;
    r8 = __Block_object_dispose(&local_0x500, 8, r1, r6);
    r9 = __Block_object_dispose(&local_0x550, 8, r1, r6);
    r10 = __Block_object_dispose(&local_0x5a0, 8, r1, r6);

label_0x0a8cd0: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel")) goto label_0x0a8f70;
    r11 = DY_SDK_CALL(NSSelectorFromString, @"setFriendInfoModel:");
    r12 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMOnlineContactAvatarViewModel") selector:r11 withBlock:&local_0x4a0];
    *(&local_0x5a0 + 0x18) = r12;
    r13 = [@[@"setOnline:", @"setIsOnline:", @"setHasUnreadStory:", @"setHasStory:", @"setIsLiving:"] countByEnumeratingWithState:&local_0x460 objects:(v29 - 0xf0) count:16];
    if (!r13) goto label_0x0a8e5c;

label_0x0a8d88: ;

label_0x0a8d8c: ;
    if ((*v8) == (*&local_0x5a0)) goto label_0x0a8d9c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@"setOnline:", @"setIsOnline:", @"setHasUnreadStory:", @"setHasStory:", @"setIsLiving:"]);

label_0x0a8d9c: ;
    r15 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r16 = [DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel") instanceMethodSignatureForSelector:r15];
    r17 = [(id)r16 numberOfArguments];
    if (r17 != 3) goto label_0x0a8e40;
    r18 = [(id)r16 getArgumentTypeAtIndex:2];
    r19 = DY_SDK_CALL(memchr, "BcC", (*r18), 4);
    if (!r19) goto label_0x0a8e40;
    r20 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMOnlineContactAvatarViewModel") selector:r15 withBlock:&local_0x430];
    *(&local_0x550 + 0x18) = r20;
    r21 = __Block_object_dispose(&local_0x550, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r15);
    if ((0 + 1) < r13) goto label_0x0a8d8c;
    r22 = [@[@"setOnline:", @"setIsOnline:", @"setHasUnreadStory:", @"setHasStory:", @"setIsLiving:"] countByEnumeratingWithState:&local_0x460 objects:(v29 - 0xf0) count:16];
    if (r22) goto label_0x0a8d88;

label_0x0a8e5c: ;
    r23 = DY_SDK_CALL(NSSelectorFromString, @"setStoryCoverInfos:");
    r24 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMOnlineContactAvatarViewModel") selector:r23 withBlock:&local_0x400];
    *(&local_0x550 + 0x18) = r24;
    r25 = DY_SDK_CALL(NSSelectorFromString, @"setStory25ColorRingParamsBlock:", DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r23);
    r26 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMOnlineContactAvatarViewModel") selector:r25 withBlock:&local_0x3d0];
    *(&local_0x500 + 0x18) = r26;
    r27 = DY_SDK_CALL(NSSelectorFromString, @"setMomentColorRingInfo:", DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r25);
    r28 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMOnlineContactAvatarViewModel") selector:r27 withBlock:&local_0x380];
    *(&local_0x3b0 + 0x18) = r28;
    r29 = __Block_object_dispose(&local_0x3b0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r30 = __Block_object_dispose(&local_0x500, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r31 = __Block_object_dispose(&local_0x550, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r32 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r33 = DY_SDK_CALL(NSSelectorFromString, @"componentDidMounted:", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightViewComponent")) goto label_0x0a9054;
    r34 = DY_SDK_CALL(NSSelectorFromString, @"applySnapshot:animatingDifferences:completion:", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactAvatarViewModel"), r27);
    r35 = [DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightViewComponent") instancesRespondToSelector:r34];
    if (!r35) goto label_0x0a8ffc;
    r36 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightViewComponent") selector:r34 withBlock:&local_0x350];
    *(&local_0x5a0 + 0x18) = r36;
    r37 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightViewComponent"), r34);
    r38 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightViewComponent") selector:r33 withBlock:&local_0x320];
    *(&local_0x5a0 + 0x18) = r38;
    r39 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightViewComponent"), r33);

label_0x0a9054: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightInteractComponent")) goto label_0x0a90c0;
    r40 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightInteractComponent") selector:r33 withBlock:&local_0x2f0];
    *(&local_0x5a0 + 0x18) = r40;
    r41 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightInteractComponent"), r33);

label_0x0a90c0: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightMomentComponent")) goto label_0x0a912c;
    r42 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightMomentComponent") selector:r33 withBlock:&local_0x2c0];
    *(&local_0x5a0 + 0x18) = r42;
    r43 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightMomentComponent"), r33);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView")) goto label_0x0a9488;
    r44 = DY_SDK_CALL(NSSelectorFromString, @"viewWillAppear", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightMomentComponent"), r33);
    r45 = [DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView") instancesRespondToSelector:r44];
    if (!r45) goto label_0x0a91ac;
    r46 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightListView") selector:r44 withBlock:&local_0x290];
    *(&local_0x5a0 + 0x18) = r46;
    r47 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), r44);
    r48 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithIgnoreFrequency:", 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), r44);
    r49 = [DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView") instancesRespondToSelector:r48];
    if (!r49) goto label_0x0a9214;
    r50 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightListView") selector:r48 withBlock:&local_0x260];
    *(&local_0x5a0 + 0x18) = r50;
    r51 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), r48);

label_0x0a9214: ;
    r52 = [UIScrollView class];
    r53 = [TKKSRuntime hookInstanceMethod:r52 selector:@selector(setContentOffset:) withBlock:&local_0x230];
    *(&local_0x5a0 + 0x18) = r53;
    r54 = [TKKSRuntime hookInstanceMethod:r52 selector:@selector(setContentOffset:animated:) withBlock:&local_0x200];
    *(&local_0x550 + 0x18) = r54;
    r55 = [UICollectionView class];
    r56 = [TKKSRuntime hookInstanceMethod:r55 selector:@selector(scrollToItemAtIndexPath:atScrollPosition:animated:) withBlock:&local_0x1d0];
    *(&local_0x500 + 0x18) = r56;
    r57 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightListView") selector:@selector(didMoveToWindow) withBlock:&local_0x1a0];
    *(&local_0x3b0 + 0x18) = r57;
    r58 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightListView") selector:@selector(didMoveToSuperview) withBlock:&local_0x150];
    *(&local_0x180 + 0x18) = r58;
    r59 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightListView") selector:@selector(setFrame:) withBlock:&local_0x100];
    *(&local_0x130 + 0x18) = r59;
    r60 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightListView") selector:@selector(setHidden:) withBlock:&local_0xb0];
    *(&local_0xe0 + 0x18) = r60;
    r61 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightListView") selector:@selector(layoutSubviews) withBlock:&local_0x60];
    *(&local_0x90 + 0x18) = r61;
    r62 = __Block_object_dispose(&local_0x90, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r63 = __Block_object_dispose(&local_0xe0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r64 = __Block_object_dispose(&local_0x130, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r65 = __Block_object_dispose(&local_0x180, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r66 = __Block_object_dispose(&local_0x3b0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r67 = __Block_object_dispose(&local_0x500, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r68 = __Block_object_dispose(&local_0x550, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));
    r69 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightListView"), @selector(layoutSubviews));

label_0x0a9488: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightCommonCell")) goto label_0x0a955c;
    r70 = DY_SDK_CALL(NSSelectorFromString, @"renderWithViewModel:");
    r71 = [DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightCommonCell") instancesRespondToSelector:r70];
    if (!r71) goto label_0x0a9504;
    r72 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightCommonCell") selector:r70 withBlock:&local_0x30];
    *(&local_0x5a0 + 0x18) = r72;
    r73 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightCommonCell"), r70);

label_0x0a9504: ;
    r74 = [TKKSRuntime hookInstanceMethod:NSClassFromString(@"AWEIMSkylightCommonCell") selector:@selector(layoutSubviews) withBlock:&local_0x0];
    *(&local_0x5a0 + 0x18) = r74;
    r75 = __Block_object_dispose(&local_0x5a0, 8, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightCommonCell"), @selector(layoutSubviews));
    if ((*stack_chk_guard) != &local_0x5a0) goto label_0x0a9570;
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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"componentDidMounted:");
    r2 = [TKKSRuntime firstExistingClassFromNames:@[@"AWEIMMessageTabPlusButtonComponent"]];
    if (!r2) goto label_0x0a96d8;
    r3 = [TKKSRuntime hookInstanceMethod:r2 selector:r1 withBlock:&local_0xe8];
    *(&local_0x118 + 0x18) = r3;
    r4 = __Block_object_dispose(&local_0x118, 8, r2, r1);

label_0x0a96d8: ;
    r5 = [NSArray arrayWithObjects:&local_0x138 count:2];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf8) count:16];
    if (!r6) goto label_0x0a97e0;

label_0x0a9740: ;

label_0x0a9744: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0a9754;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x0a9754: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x0a97c4;
    r8 = [v8[0] isEqualToString:@"AWEIMMessageTabNaviBarSearchComponent"];
    r9 = [TKKSRuntime hookInstanceMethod:NSClassFromString(v8[0]) selector:r1 withBlock:&local_0x68];
    g_data_0x0a9960 = r9;
    r10 = __Block_object_dispose(&local_0x118, 8, DY_SDK_CALL(NSClassFromString, v8[0]), r1);
    if ((0 + 1) < r6) goto label_0x0a9744;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xf8) count:16];
    if (r11) goto label_0x0a9740;
    r12 = [TKKSRuntime firstExistingClassFromNames:@[@"AWEIMMessageTabSideBarButtonComponent"]];
    if (!r12) goto label_0x0a9860;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"hostVC_viewDidAppear", 8, @[@"AWEIMMessageTabSideBarButtonComponent"], (v29 - 0xf8));
    r14 = [TKKSRuntime hookInstanceMethod:r12 selector:r13 withBlock:&local_0x38];
    *(&local_0x118 + 0x18) = r14;
    r15 = __Block_object_dispose(&local_0x118, 8, r12, r13);
    r16 = [TKKSRuntime firstExistingClassFromNames:@[@"AWEIMMessageTabInteractComponent"]];
    if (!r16) goto label_0x0a98c8;
    r17 = [TKKSRuntime hookInstanceMethod:r16 selector:r1 withBlock:&local_0x8];
    *(&local_0x118 + 0x18) = r17;
    r18 = __Block_object_dispose(&local_0x118, 8, r16, r1);
    if ((*stack_chk_guard) != &local_0x118) goto label_0x0a98dc;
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
