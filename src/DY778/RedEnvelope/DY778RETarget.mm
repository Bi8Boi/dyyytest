// ============================================================================
//  DY778RETarget.mm
//  Subsystem : DY778 / RedEnvelope
//  Hierarchy : DY778RETarget : NSObject
//  Layout    : Binary Class @ 0x8866c8 | Instance Size: 80 bytes
//  Members   : 8 ivars, 8 properties, 17 methods, 16 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: NSArray, NSHashTable, NSMutableSet, NSNotificationCenter, NSNumber, NSOperationQueue, NSSet, NSThread
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x318494..0x318604] // Refs: NSThread
DYVal hook_or_fn_0x318494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(owned));
    if (!r1) goto label_0x3185d0;
    r2 = DYMsg(arg0, @selector(busy));
    if ((r2 & 1)) goto label_0x3185d0;
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x3185d0;
    r4 = hook_or_fn_0x318604(arg0, arg1, arg2, arg3);
    if (!r4) goto label_0x3185c8;
    r5 = DYMsg(arg0, @selector(service));
    r6 = hook_or_fn_0x317060(r5, @"isFixedMaxDuration", arg2, arg3);
    if (!r6) goto label_0x3185c4;
    r7 = DYMsg(arg0, @selector(context));
    r8 = hook_or_fn_0x318dcc(r7, @"isFixedMaxDuration", arg2, arg3);
    r9 = DYMsg(arg0, @selector(setOwned:), 0);
    if (!r8) goto label_0x3185d0;
    r10 = DYMsg(arg0, @selector(original));
    if (@selector(iconOnlyMode) > 9218868437227405311) goto label_0x3185d0;
    r11 = DYMsg(arg0, @selector(original));
    if (d0 <= 0.0) goto label_0x3185d0;
    r12 = DYMsg(arg0, @selector(setBusy:), 1);
    r13 = DYMsg(arg0, @selector(setRestoring:), 1);
    r14 = DYMsg(arg0, @selector(service));
    r15 = DYCallSDK(NSSelectorFromString, @"startFixedMaxDurationMode:", @"isFixedMaxDuration", 1, arg3);
    r16 = DYMsg(arg0, @selector(original));
    r17 = DYMsg(r14, r15, 1);
    r18 = DYMsg(arg0, @selector(service));
    r19 = DYCallSDK(NSSelectorFromString, @"endFixedMaxDurationMode", r15, 1, arg3);
    r20 = DYMsg(r18, r19, 1);
    r21 = DYMsg(arg0, @selector(setRestoring:), 0);
    r22 = DYMsg(arg0, @selector(setBusy:), 0);
    if (!0) goto label_0x3185d0;
    r23 = DYCallSDK(objc_exception_rethrow, r22, r19, 0, arg3);
    r24 = DYMsg(arg0, @selector(setOwned:), 0);

label_0x3185d0: ;
    return arg0;
    goto label_0x3185ec;
    if (!0) goto label_0x3185f0;

label_0x3185ec: ;
    r25 = DYCallSDK(objc_end_catch);
    r26 = __Unwind_Resume(arg0);
    r27 = DYCallSDK(objc_terminate, r26);
    r28 = DYCallSDK(objc_begin_catch, r27);
    goto label_0x3185ac;

label_0x3185ac: ;
label_0x3185c4: ;
label_0x3185c8: ;
label_0x3185f0: ;
    return (DYVal)DYVal();
}

// [0x318604..0x31870c]
DYVal hook_or_fn_0x318604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(repository));
    if (!r1) goto label_0x318690;
    r2 = DYMsg(arg0, @selector(context));
    if (!r2) goto label_0x318698;
    r3 = DYMsg(arg0, @selector(service));
    r4 = hook_or_fn_0x190d78(r3, @"publishModel", arg2, arg3);
    r5 = DYMsg(arg0, @selector(repository));
    if (r4 == r5) goto label_0x3186a0;
    goto label_0x3186e8;

label_0x318690: ;
    goto label_0x3186f8;

label_0x318698: ;
    goto label_0x3186f4;

label_0x3186a0: ;
    r6 = DYMsg(arg0, @selector(repository));
    r7 = hook_or_fn_0x190d78(r6, @"repoContext");
    r8 = DYMsg(arg0, @selector(context));
    return (r7 == r8);

label_0x3186e8: ;
label_0x3186f4: ;
label_0x3186f8: ;
    return (DYVal)DYVal();
}

// [0x31870c..0x318dcc]
DYVal hook_or_fn_0x31870c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r65;
    DYVal r66, r67, tmp64;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(suspended));
    if (!r1) goto label_0x31874c;
    r2 = DYMsg(arg1, @selector(setDenial:), @"outside_recorder");
    goto label_0x318908;
    r3 = hook_or_fn_0x190d78(arg0, @"publishModel", @"outside_recorder", arg3);
    r4 = hook_or_fn_0x190d78(r3, @"repoContext", @"outside_recorder", arg3);
    r5 = hook_or_fn_0x190d78(arg0, @"switchModeService", @"outside_recorder", arg3);
    r6 = hook_or_fn_0x190d78(r5, @"changingToMode", @"outside_recorder", arg3);
    if (!r6) goto label_0x3187c0;
    goto label_0x3187dc;

label_0x3187c0: ;
    r7 = hook_or_fn_0x190d78(r5, @"currentRecordMode");
    if (!r3) goto label_0x3188e8;
    if (!r4) goto label_0x3188e8;
    if (!r7) goto label_0x3188e8;
    r8 = hook_or_fn_0x190d78(r3, @"repoMusic");
    r9 = hook_or_fn_0x190d78(r3, @"repoDraft");
    r10 = hook_or_fn_0x316fe8(r8, @"music");
    if ((r10 & 1)) goto label_0x3188c8;
    r11 = hook_or_fn_0x316fe8(r8, @"bgmAsset");
    if ((r11 & 1)) goto label_0x3188c8;
    r12 = hook_or_fn_0x316fe8(r8, @"bgmAssetURL");
    if ((r12 & 1)) goto label_0x3188c8;
    r13 = hook_or_fn_0x316fe8(r8, @"musicModel");
    if ((r13 & 1)) goto label_0x3188c8;
    r14 = hook_or_fn_0x316fe8(r8, @"selectedMusic");
    if ((r14 & 1)) goto label_0x3188c8;
    r15 = hook_or_fn_0x316fe8(r8, @"musicAsset");
    if ((r15 & 1)) goto label_0x3188c8;
    r16 = hook_or_fn_0x316fe8(r8, @"bgmURL");
    if ((r16 & 1)) goto label_0x3188c8;
    r17 = hook_or_fn_0x316fe8(r8, @"musicURL");
    if ((r17 & 1)) goto label_0x3188c8;
    r18 = hook_or_fn_0x316fe8(r8, @"rearApplyMusic");
    if ((r18 & 1)) goto label_0x3188c8;
    r19 = hook_or_fn_0x316fe8(r8, @"editPageNeedDelayLoadMusicId");
    if (!r19) goto label_0x31893c;

label_0x3188cc: ;
    r20 = DYMsg(arg1, @selector(setDenial:), @"soundtrack_duration");

label_0x3188d8: ;
    goto label_0x3188f8;

label_0x3188e8: ;
    r21 = DYMsg(arg1, @selector(setDenial:), @"mode_not_ready");
    if (stack_chk_guard != v8) goto label_0x318dc8;
    return 0;

label_0x31893c: ;
    r22 = hook_or_fn_0x317060(r8, @"hasClipMusic");
    if ((r22 & 1)) goto label_0x3188cc;
    r23 = hook_or_fn_0x317060(r9, @"isDraft");
    if ((r23 & 1)) goto label_0x3188cc;
    r24 = hook_or_fn_0x317060(r9, @"isBackUp");
    if ((r24 & 1)) goto label_0x3188cc;
    r25 = hook_or_fn_0x317060(r4, @"isDraft");
    if ((r25 & 1)) goto label_0x3188cc;
    r26 = hook_or_fn_0x317060(r4, @"isFromDraft");
    if ((r26 & 1)) goto label_0x3188cc;
    r27 = hook_or_fn_0x317060(r4, @"isReedit");
    if (r27) goto label_0x3188cc;
    r28 = DYMsg(@[@"isMVVideo", @"isKaraokeAudio", @"isKaraokeOfficialBGVideo", @"isImageAlbumOnly", @"isReedit", @"isFromMomentFeed", @"isIMRecord", @"isLive", @"isLivePhoto", @"isSystemLivePhoto", @"isMomentLivePhoto"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r28) goto label_0x318a24;

label_0x3189d0: ;

label_0x3189d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3189ec;
    r29 = DYCallSDK(objc_enumerationMutation, @[@"isMVVideo", @"isKaraokeAudio", @"isKaraokeOfficialBGVideo", @"isImageAlbumOnly", @"isReedit", @"isFromMomentFeed", @"isIMRecord", @"isLive", @"isLivePhoto", @"isSystemLivePhoto", @"isMomentLivePhoto"]);

label_0x3189ec: ;
    r30 = hook_or_fn_0x317060(r4, v8[0]);
    if ((0 + 1) < r28) goto label_0x3189d4;
    r31 = DYMsg(@[@"isMVVideo", @"isKaraokeAudio", @"isKaraokeOfficialBGVideo", @"isImageAlbumOnly", @"isReedit", @"isFromMomentFeed", @"isIMRecord", @"isLive", @"isLivePhoto", @"isSystemLivePhoto", @"isMomentLivePhoto"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r31) goto label_0x3189d0;

label_0x318a24: ;
    r32 = hook_or_fn_0x190d78(r3, @"repoDuet");
    r33 = hook_or_fn_0x317060(r32, @"isDuet");
    if (!(r33 & 1)) goto label_0x318a58;
    goto label_0x318a90;

label_0x318a58: ;
    r34 = hook_or_fn_0x190d78(r3, @"repoDuet");
    r35 = hook_or_fn_0x317060(r34, @"isDuetSing");
    r36 = hook_or_fn_0x190d78(r3, @"repoCutSame");
    r37 = hook_or_fn_0x317060(r36, @"isCutSame");
    if (!(r37 & 1)) goto label_0x318ac8;
    goto label_0x318af4;

label_0x318ac8: ;
    r38 = hook_or_fn_0x190d78(r3, @"repoCutSame");
    r39 = hook_or_fn_0x317060(r38, @"isNLECutSame");
    r40 = hook_or_fn_0x190d78(r3, @"repoTemplateVideo");
    r41 = hook_or_fn_0x317060(r40, @"hasTemplateVideo");
    r42 = hook_or_fn_0x190d78(r3, @"repoIM");
    r43 = hook_or_fn_0x316fe8(r42, @"toConversationID");
    if (!(r43 & 1)) goto label_0x318b58;
    goto label_0x318b90;

label_0x318b58: ;
    r44 = hook_or_fn_0x190d78(r3, @"repoIM");
    r45 = hook_or_fn_0x316fe8(r44, @"toUserID");
    r46 = hook_or_fn_0x190d78(r3, @"repoLive");
    r47 = hook_or_fn_0x316fe8(r46, @"liveRoomId");
    if (!(r47 & 1)) goto label_0x318bc8;
    goto label_0x318bf4;

label_0x318bc8: ;
    r48 = hook_or_fn_0x190d78(r3, @"repoLive");
    r49 = hook_or_fn_0x316fe8(r48, @"liveFragmentId");
    r50 = hook_or_fn_0x190d78(r3, @"repoMV");
    r51 = hook_or_fn_0x316fe8(r50, @"templateModelId");
    if (!(r51 & 1)) goto label_0x318c2c;
    goto label_0x318c58;

label_0x318c2c: ;
    r52 = hook_or_fn_0x190d78(r3, @"repoMV");
    r53 = hook_or_fn_0x316fe8(r52, @"mvID");
    r54 = hook_or_fn_0x190d78(r3, @"repoGame");
    r55 = hook_or_fn_0x190d78(r54, @"gameType");
    r56 = DYMsg(r55, @selector(integerValue));
    r57 = hook_or_fn_0x317060(r7, @"isVideo");
    if (!(r57 & 1)) goto label_0x318cc0;
    goto label_0x318cd0;

label_0x318cc0: ;
    r58 = hook_or_fn_0x317060(r7, @"onlySupportRecordVideo");

label_0x318cd0: ;
    r59 = hook_or_fn_0x317060(r7, @"isPhoto");
    r60 = hook_or_fn_0x317060(arg0, @"isFixedMaxDuration");
    if (!r60) goto label_0x318cf4;
    r61 = DYMsg(arg1, @selector(owned));
    goto label_0x318cf8;

label_0x318cf4: ;
    r62 = hook_or_fn_0x190cc4(@"record.extendedDuration");
    if (!r62) goto label_0x318d60;
    if (r58) goto label_0x318d68;
    if (((r56 == 0) ? 1 : (0 + 1))) goto label_0x318d68;
    r63 = DYMsg(arg1, @selector(assetLimited));
    tmp64 = ((r63 != 0) ? @"asset_limit" : ((0 != 0) ? DYVal(@"native_fixed_limit" ) : DYVal(@"invalid_native_duration")));
    goto label_0x318d68;

label_0x318d60: ;
    r65 = DYMsg(arg1, @selector(setDenial:), @"disabled");
    r66 = hook_or_fn_0x190cc4(@"record.extendedDuration", @"disabled");
    r67 = DYMsg(arg1, @selector(assetLimited));
    if ((r58 & 1)) goto label_0x3188d8;
    goto label_0x3188dc;

label_0x318dc8: ;

label_0x31874c: ;
label_0x3187dc: ;
label_0x3188c8: ;
label_0x3188dc: ;
label_0x3188f8: ;
label_0x318908: ;
label_0x318a90: ;
label_0x318af4: ;
label_0x318b90: ;
label_0x318bf4: ;
label_0x318c58: ;
label_0x318cf8: ;
label_0x318d68: ;
    return (DYVal)DYVal();
}

// [0x318dcc..0x318e38] // Refs: NSNumber
DYVal hook_or_fn_0x318dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x190d78(arg0, @"maxDuration", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x318e24;
    r4 = DYMsg(r1, @selector(doubleValue));
    goto label_0x318e28;

label_0x318e24: ;
    return 0;

label_0x318e28: ;
    return (DYVal)DYVal();
}

// [0x318e38..0x318eec]
DYVal hook_or_fn_0x318e38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(context));
    r2 = DYCallSDK(NSSelectorFromString, @"setMaxDuration:", arg1, arg2, arg3);
    r3 = DYCallSDK(object_getClass, r1, arg1, arg2, arg3);
    r4 = hook_or_fn_0x317838(r3, @"setMaxDuration:", @"v", @[@"d"]);
    if (!r4) goto label_0x318ed8;
    r5 = DYMsg(r1, r2, @"v");
    r6 = hook_or_fn_0x190d78(r1, @"maxDuration", @"v", @[@"d"]);
    r7 = DYMsg(r6, @selector(doubleValue));
    goto label_0x318edc;

label_0x318ed8: ;
    return 0;

label_0x318edc: ;
    return (DYVal)DYVal();
}

// [0x318eec..0x31903c] // Refs: NSArray, NSHashTable, NSSet
DYVal hook_or_fn_0x318eec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(arg0, @selector(service));
    r2 = hook_or_fn_0x190d78(r1, @"durationHandlers", arg2, arg3);
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x318f68;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r2, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x318f68;
    r7 = DYMsg(objc_getClass("NSSet"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r2, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x319024;

label_0x318f68: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r2, r9);
    if (!(r10 & 1)) goto label_0x318f80;
    r11 = DYMsg(r2, @selector(copy));
    goto label_0x318f90;

label_0x318f80: ;
    r12 = DYMsg(r2, @selector(allObjects));

label_0x318f90: ;
    r13 = DYCallSDK(NSSelectorFromString, @"didSetMaxDuration:");
    r14 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r14) goto label_0x31901c;

label_0x318fcc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x318fdc;
    r15 = DYCallSDK(objc_enumerationMutation, v0);
    r16 = DYCallSDK(object_getClass, (*DYVal(v8))[0]);
    r17 = hook_or_fn_0x317838(r16, @"didSetMaxDuration:", @"v", @[@"d"]);
    if (!r17) goto label_0x319008;
    r18 = DYMsg((*DYVal(v8))[0], r13, @"v");
    if ((0 + 1) < r14) goto label_0x318fd0;
    r19 = DYMsg(v0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x318fcc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x319038;
    return r2;

label_0x319038: ;

label_0x318fd0: ;
label_0x318fdc: ;
label_0x319008: ;
label_0x31901c: ;
label_0x319024: ;
    return (DYVal)DYVal();
}

// [0x31903c..0x3190b4] // GlobalBlock struct @ 0x747688
DYVal __global_block_invoke_0x31903c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x190d78(arg1, @"flowService", arg2, arg3);
    r2 = hook_or_fn_0x3180c4(r1, @"flowService", arg2, arg3);
    if (!r2) goto label_0x319090;
    r3 = hook_or_fn_0x318194(r2, @"flowService", arg2, arg3);
    goto label_0x319094;

label_0x319090: ;

label_0x319094: ;
    r4 = hook_or_fn_0x318494(0);
    r5 = DYMsg(0, @selector(setSuspended:), 1);
    return r2;
}

// [0x3190b4..0x319160] // Refs: NSThread
DYVal hook_or_fn_0x3190b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x319154;
    r2 = hook_or_fn_0x3180c4(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x319150;
    r3 = hook_or_fn_0x318194(r2, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(busy));
    if (!(r4 & 1)) goto label_0x319144;
    r5 = DYMsg(r3, @selector(owned));
    if (!r5) goto label_0x31914c;
    r6 = DYMsg(r3, @selector(restoring));
    if ((r6 & 1)) goto label_0x31914c;
    r7 = hook_or_fn_0x318604(r3, arg1, arg2, arg3);
    if (!r7) goto label_0x31914c;
    r8 = DYMsg(r3, @selector(original));
    r9 = hook_or_fn_0x31870c(r2, r3, arg2, arg3);
    if (!r9) goto label_0x31914c;
    r10 = hook_or_fn_0x318e38(r3, r3, arg2, arg3);
    goto label_0x31914c;

label_0x319144: ;
    r11 = hook_or_fn_0x318204(r2);

label_0x319154: ;
    return arg0;

label_0x31914c: ;
label_0x319150: ;
    return (DYVal)DYVal();
}

// [0x319160..0x319168] // GlobalBlock struct @ 0x747638
DYVal __global_block_invoke_0x319160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3190b4(arg1, arg1, arg2, arg3);
}

// [0x319168..0x3191c8] // Refs: NSThread
DYVal hook_or_fn_0x319168(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x319198;
    if (!arg0[0x20]) goto label_0x319198;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x319198: ;
    r2 = (v8[0x8][0x18])(arg1);
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x3191bc;
    if (!arg0[0x28]) goto label_0x3191bc;
    return (arg0[0x28][0x10])(arg0[0x28], arg1);

label_0x3191bc: ;
    return arg1;
}

// [0x3191c8..0x319200] // GlobalBlock struct @ 0x7475e8
DYVal __global_block_invoke_0x3191c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x318194(arg1, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(busy));
    if ((r2 & 1)) goto label_0x3191f4;
    r3 = DYMsg(r1, @selector(setOwned:), 0);

label_0x3191f4: ;
    return r1;
}

// [0x319200..0x3192cc] // GlobalBlock struct @ 0x747488 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSHashTable, NSMutableSet, NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x319200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    g_data_0x88eba0 = r1;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88eba8 = r2;
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r5 = DYMsg(r3, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsSparkPreferencesChangedNotification", 0, r4, __global_block_0x3193c0);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), DYVal(NSBundleDidLoadNotification), 0, 0, __global_block_0x3192cc);
    return r6;
}

// [0x3192cc..0x3193bc] // GlobalBlock struct @ 0x7474c8
DYVal __global_block_invoke_0x3192cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(NSLoadedClasses));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x3193a4;

label_0x319338: ;
    if ((*DYVal(v8)) == DYVal(NSLoadedClasses)) goto label_0x319348;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x319348: ;
    r5 = DYMsg(v8[0], @selector(isEqual:), @"ACCRecordConfigServiceImpl");
    if ((r5 & 1)) goto label_0x319394;
    r6 = DYMsg(v8[0], @selector(isEqual:), @"ACCRecordSwitchModeServiceImpl");
    if ((r6 & 1)) goto label_0x319394;
    r7 = DYMsg(v8[0], @selector(isEqual:), @"ACCRecordFlowServiceImpl");
    if ((r7 & 1)) goto label_0x319394;
    r8 = DYMsg(v8[0], @selector(isEqual:), @"ACCRecordFlowComponent");
    if (r8) goto label_0x319394;
    if ((0 + 1) < r3) goto label_0x31933c;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x319338;
    goto label_0x3193a4;
    r10 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3193bc, &local_0x0, &local_0x48);
    if (stack_chk_guard != v8) goto label_0x3193b8;
    return r2;

label_0x3193b8: ;

label_0x31933c: ;
label_0x319394: ;
label_0x3193a4: ;
    return (DYVal)DYVal();
}

// [0x3193bc..0x3193c0] // GlobalBlock struct @ 0x7474e8
DYVal __global_block_invoke_0x3193bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3170a8(arg0, arg1, arg2, arg3);
}

// [0x3193c0..0x3194a0] // GlobalBlock struct @ 0x7474a8
DYVal __global_block_invoke_0x3193c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"key");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x31941c;
    r4 = DYMsg(r2, @selector(isEqual:), @"record.extendedDuration");
    if (!r4) goto label_0x319488;
    r5 = DYMsg(g_data_0x88eba8, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x319484;

label_0x319448: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x319458;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x190cc4(@"record.extendedDuration");
    if ((r8 & 1)) goto label_0x319470;
    r9 = hook_or_fn_0x318494((*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x31944c;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x319448;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x31949c;
    return r2;

label_0x31949c: ;

label_0x31941c: ;
label_0x31944c: ;
label_0x319458: ;
label_0x319470: ;
label_0x319484: ;
label_0x319488: ;
    return (DYVal)DYVal();
}

// [0x3194a0..0x3194a4] // GlobalBlock struct @ 0x747468
DYVal __global_block_invoke_0x3194a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3170a8(arg0, arg1, arg2, arg3);
}

#pragma mark - @implementation DY778RETarget

@implementation DY778RETarget

// [0x3194a4..0x3194a8]
- (id)control {
    return self->_control;
}

// [0x3194a8..0x3194c4]
- (void)setControl:(id)control {
    self->_control = control;
    return;
}

// [0x3194c4..0x3194c8]
- (id)lynxUI {
    return self->_lynxUI;
}

// [0x3194c8..0x3194e4]
- (void)setLynxUI:(id)lynxUI {
    self->_lynxUI = lynxUI;
    return;
}

// [0x3194e4..0x3194e8]
- (id)eventTarget {
    return self->_eventTarget;
}

// [0x3194e8..0x319504]
- (void)setEventTarget:(id)eventTarget {
    self->_eventTarget = eventTarget;
    return;
}

// [0x319504..0x31950c]
- (CGPoint)pointInView {
    return self->_pointInView;
}

// [0x31950c..0x319514]
- (void)setPointInView:(CGPoint)pointInView {
    self->_pointInView = pointInView;
    return;
}

// [0x319514..0x319518]
- (id)cardNodes {
    return self->_cardNodes;
}

// [0x319518..0x31951c]
- (void)setCardNodes:(id)cardNodes {
    self->_cardNodes = cardNodes;
    return;
}

// [0x31951c..0x319520]
- (id)view {
    return self->_view;
}

// [0x319520..0x31953c]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x31953c..0x319540]
- (id)eventName {
    return self->_eventName;
}

// [0x319540..0x319544]
- (void)setEventName:(id)eventName {
    self->_eventName = eventName;
    return;
}

// [0x319544..0x319548]
- (NSUInteger)event {
    return self->_event;
}

// [0x319548..0x31954c]
- (void)setEvent:(NSUInteger)event {
    self->_event = event;
    return;
}


@end
