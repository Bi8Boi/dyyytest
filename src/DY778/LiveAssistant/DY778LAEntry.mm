// ============================================================================
//  DY778LAEntry.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAEntry : NSObject
//  Layout    : Binary Class @ 0x8849e0 | Instance Size: 128 bytes
//  Members   : 15 ivars, 15 properties, 38 methods, 17 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LABoard, DY778LAGiftLedger, DY778LAOverlay, DY778LAPanel, DY778LiveFloatingButton, DY778LivePKBar, DY778LivePointsRunner (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x276f84..0x27705c]
DYVal hook_or_fn_0x276f84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    if (!*(arg0 + 0x20)) goto label_0x27703c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if ((r1 & 1)) goto label_0x27703c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(hotTimer));
    if (!r2) goto label_0x27703c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(entry));
    r4 = DYMsg(r3, @selector(contextValid));
    if (!r4) goto label_0x27703c;
    r5 = DYMsg(*(arg0 + 0x20), @selector(hotClient));
    r6 = DYMsg(r5, @selector(get:params:completion:), arg1, arg2, &local_0x0);
    return arg1;
    r7 = __Unwind_Resume(arg1, (arg0 + 0x20), arg1, arg2);

label_0x27703c: ;
    return (DYVal)DYVal();
}

// [0x27705c..0x2770dc]
DYVal hook_or_fn_0x27705c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    if (!*(arg0 + 0x28)) goto label_0x2770c8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(stopped));
    if ((r1 & 1)) goto label_0x2770c8;
    r2 = DYMsg(*(arg0 + 0x28), @selector(hotTimer));
    if (!r2) goto label_0x2770c8;
    r3 = DYMsg(*(arg0 + 0x28), @selector(entry));
    r4 = DYMsg(r3, @selector(contextValid));
    if (!r4) goto label_0x2770c8;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, v30);
    return arg1;

label_0x2770c8: ;
    return (DYVal)DYVal();
}

// [0x2770dc..0x277120]
DYVal hook_or_fn_0x2770dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x277110;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tickHot));
    goto label_0x277114;
    r2 = DYMsg(arg1, @selector(invalidate));

label_0x277114: ;
    return arg1;

label_0x277110: ;
    return (DYVal)DYVal();
}

// [0x277120..0x2771d4]
DYVal hook_or_fn_0x277120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x2771c4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if ((r1 & 1)) goto label_0x2771c4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x2771c0;
    r4 = DYMsg(*(arg0 + 0x20), @selector(entry));
    r5 = DYMsg(r4, @selector(contextValid));
    if (!r5) goto label_0x2771c4;
    r6 = DYMsg(*(arg0 + 0x20), @selector(entry));
    r7 = DYMsg(r6, @selector(board));
    r8 = DYMsg(r7, @selector(applyClub:), arg1);
    return arg1;

label_0x2771c0: ;
label_0x2771c4: ;
    return (DYVal)DYVal();
}

// [0x2771d4..0x277664] // Refs: NSDictionary, NSHashTable, NSMutableOrderedSet, TKKSChatBackingState
DYVal hook_or_fn_0x2771d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x120, local_0x170, local_0x40, local_0x80, local_0xc8, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r2 = hook_or_fn_0x2777a0(arg0, 0, r1, &local_0xc8);
    r3 = hook_or_fn_0x2f751c(r2, @"owner", r1, &local_0xc8);
    if (!r3) goto label_0x277268;
    goto label_0x277284;

label_0x277268: ;
    r4 = hook_or_fn_0x2f751c(r2, @"ownerUser");
    r5 = hook_or_fn_0x2f751c(r2, @"stats");
    r6 = DYMsg(@[@"id_str", @"idStr", @"id_p", @"userID", @"userId", @"uid", @"id", @"identifier"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r6) goto label_0x277328;

label_0x2772d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2772e0;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"id_str", @"idStr", @"id_p", @"userID", @"userId", @"uid", @"id", @"identifier"]);

label_0x2772e0: ;
    r8 = hook_or_fn_0x2f751c(r4, v8[0]);
    r9 = hook_or_fn_0x2a1c1c(r8, v8[0]);
    if (r9) goto label_0x2773a0;
    if ((0 + 1) < r6) goto label_0x2772d4;
    r10 = DYMsg(@[@"id_str", @"idStr", @"id_p", @"userID", @"userId", @"uid", @"id", @"identifier"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r10) goto label_0x2772d0;

label_0x277328: ;
    r11 = hook_or_fn_0x2f751c(r2, @"ownerUserID");
    r12 = hook_or_fn_0x2a1c1c(r11, @"ownerUserID");
    if (!r12) goto label_0x277364;
    goto label_0x277398;

label_0x277364: ;
    r13 = hook_or_fn_0x2f751c(r2, @"owner_user_id");
    r14 = hook_or_fn_0x2a1c1c(r13, @"owner_user_id");

label_0x2773a0: ;
    r15 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    r16 = DYMsg(@[@"avatarThumb", @"avatar_thumb", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarURL", @"avatar"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x170, 16);
    if (!r16) goto label_0x27744c;

label_0x2773e0: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x2773f0;
    r17 = DYCallSDK(objc_enumerationMutation, @[@"avatarThumb", @"avatar_thumb", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarURL", @"avatar"]);

label_0x2773f0: ;
    r18 = hook_or_fn_0x2f751c(r4, v8[0]);
    r19 = hook_or_fn_0x213450(r18, v8[0]);
    r20 = DYMsg(r15, @selector(addObjectsFromArray:), r19);
    r21 = DYMsg(r15, @selector(count));
    if (r21) goto label_0x27744c;
    if ((0 + 1) < r16) goto label_0x2773e4;
    r22 = DYMsg(@[@"avatarThumb", @"avatar_thumb", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarURL", @"avatar"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x170, 16);
    if (r22) goto label_0x2773e0;

label_0x27744c: ;
    r23 = hook_or_fn_0x2778ec(r4, @[@"nickname", @"nickName", @"name"], 0);
    r24 = hook_or_fn_0x2778ec(r4, @[@"sec_uid", @"secUserID", @"secUid", @"secUID"], 0);
    r25 = hook_or_fn_0x2778ec(r4, @[@"display_id", @"displayID", @"uniqueID", @"unique_id"], 0);
    r26 = DYMsg(r15, @selector(array));
    r27 = hook_or_fn_0x2778ec(r2, @[@"user_count", @"userCount"], 1);
    r28 = hook_or_fn_0x2778ec(r2, @[@"like_count", @"likeCount"], 1);
    r29 = hook_or_fn_0x2778ec(r5, @[@"total_user", @"totalUser"], 1);
    r30 = hook_or_fn_0x2dad14(arg1, @[@"total_user", @"totalUser"], 1);
    if ((r30 & 1)) goto label_0x2775e4;
    r31 = hook_or_fn_0x2778ec(r5, @[@"follow_count", @"followCount"], 1);

label_0x2775e4: ;
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x120, &local_0xd0, 10);
    if ((r30 & 1)) goto label_0x277610;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x277660;
    return r32;

label_0x277660: ;

label_0x277284: ;
label_0x2772d4: ;
label_0x277398: ;
label_0x2773e4: ;
label_0x277610: ;
    return (DYVal)DYVal();
}

// [0x277664..0x27772c]
DYVal hook_or_fn_0x277664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    if (!*(arg0 + 0x20)) goto label_0x277704;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if ((r1 & 1)) goto label_0x277704;
    r2 = DYMsg(*(arg0 + 0x20), @selector(entry));
    r3 = DYMsg(r2, @selector(contextValid));
    if (!(r3 & 1)) goto label_0x277704;
    r4 = DYMsg(*(arg0 + 0x20), @selector(client));
    r5 = DYMsg(r4, @selector(get:params:completion:), arg1, arg2, &local_0x0);
    goto label_0x27770c;

label_0x277704: ;
    r6 = DYMsg(*(arg0 + 0x20), @selector(lostContext));
    return arg1;
    r7 = __Unwind_Resume(arg1);

label_0x27770c: ;
    return (DYVal)DYVal();
}

// [0x27772c..0x2777a0]
DYVal hook_or_fn_0x27772c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x28)) goto label_0x277784;
    r1 = DYMsg(*(arg0 + 0x28), @selector(stopped));
    if ((r1 & 1)) goto label_0x277784;
    r2 = DYMsg(*(arg0 + 0x28), @selector(entry));
    r3 = DYMsg(r2, @selector(contextValid));
    if (!(r3 & 1)) goto label_0x277784;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    goto label_0x27778c;

label_0x277784: ;
    r4 = DYMsg(*(arg0 + 0x28), @selector(lostContext));
    return arg1;

label_0x27778c: ;
    return (DYVal)DYVal();
}

// [0x2777a0..0x2778ec]
DYVal hook_or_fn_0x2777a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x277840;
    if (arg1 > 5) goto label_0x277840;
    if (!(*DYVal(arg3))) goto label_0x2777e4;
    r1 = DYMsg(arg2, @selector(containsObject:), arg0);
    if (!(r1 & 1)) goto label_0x2777ec;

label_0x2777e4: ;
    goto label_0x277840;
    *arg3 = ((*DYVal(arg3)) - 1);
    r2 = DYMsg(arg2, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x2f751c(arg0, @"owner", arg0);
    if (!r3) goto label_0x277818;
    goto label_0x277838;

label_0x277818: ;
    r4 = hook_or_fn_0x2f751c(arg0, @"ownerUser");
    if (!r4) goto label_0x27785c;
    if (stack_chk_guard != v8) goto label_0x2778e8;
    return arg0;
    r5 = DYMsg(@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x2777e4;

label_0x27787c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x27788c;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"]);
    r7 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    if (r7 == 0) goto label_0x2778c4;
    r8 = hook_or_fn_0x2777a0(r7, (arg1 + 1), arg2, arg3);
    if (r8) goto label_0x2778e0;
    if ((0 + 1) < r5) goto label_0x277880;
    r9 = DYMsg(@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r9) goto label_0x2777e4;
    goto label_0x27787c;
    goto label_0x277840;

label_0x2778e8: ;

label_0x2777ec: ;
label_0x277838: ;
label_0x277840: ;
label_0x27785c: ;
label_0x277880: ;
label_0x27788c: ;
label_0x2778c4: ;
label_0x2778e0: ;
    return (DYVal)DYVal();
}

// [0x2778ec..0x2779c0]
DYVal hook_or_fn_0x2778ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x277994;

label_0x27791c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x27792c;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    if (!(arg2 & 1)) goto label_0x277954;
    r4 = hook_or_fn_0x2a19ac(r3, (*DYVal(v8))[0]);
    goto label_0x277960;

label_0x277954: ;
    r5 = hook_or_fn_0x2a18cc();
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x277974;
    if (r6) goto label_0x27799c;
    if ((0 + 1) < r1) goto label_0x277920;
    r7 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r7) goto label_0x27791c;

label_0x277994: ;
    if (stack_chk_guard != v8) goto label_0x2779bc;
    return @"";

label_0x2779bc: ;

label_0x277920: ;
label_0x27792c: ;
label_0x277960: ;
label_0x277974: ;
label_0x27799c: ;
    return (DYVal)DYVal();
}

// [0x2779c0..0x277a84]
DYVal hook_or_fn_0x2779c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!*(arg0 + 0x20)) goto label_0x277a78;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if ((r1 & 1)) goto label_0x277a78;
    r2 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x277a78;
    r4 = DYMsg(*(arg0 + 0x20), @selector(view));
    r5 = DYMsg(r4, @selector(setNeedsLayout));
    r6 = DYMsg(*(arg0 + 0x20), @selector(view));
    r7 = DYMsg(r6, @selector(layoutIfNeeded));
    r8 = DYMsg(*(arg0 + 0x20), @selector(table));
    r9 = DYMsg(r8, @selector(reloadData));
    r10 = DYMsg(*(arg0 + 0x20), @selector(table));
    r11 = DYMsg(r10, @selector(layoutIfNeeded));
    r12 = DYMsg(*(arg0 + 0x20), @selector(render:), 0);

label_0x277a78: ;
    return *(arg0 + 0x20);
}

// [0x277a84..0x277b04]
DYVal hook_or_fn_0x277a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!*(arg0 + 0x20)) goto label_0x277af8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setRenderQueued:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(renderReordered));
    r3 = DYMsg(*(arg0 + 0x20), @selector(setRenderReordered:), 0);
    r4 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if ((r4 & 1)) goto label_0x277af8;
    r5 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r6 = DYMsg(r5, @selector(window));
    if (!r6) goto label_0x277af8;
    r7 = DYMsg(*(arg0 + 0x20), @selector(render:), r2);

label_0x277af8: ;
    return *(arg0 + 0x20);
}

// [0x277b04..0x277b10]
DYVal hook_or_fn_0x277b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(displayPreferencesChanged:), arg2);
}

// [0x277b10..0x277b38]
DYVal hook_or_fn_0x277b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(scheduleRender:), arg1);
    return *(arg0 + 0x20);
}

// [0x277b38..0x277bd4]
DYVal hook_or_fn_0x277b38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stopped));
    if ((r1 & 1)) goto label_0x277bc0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(entry));
    r3 = DYMsg(r2, @selector(contextValid));
    if (!r3) goto label_0x277bc4;
    r4 = DYMsg(*(arg0 + 0x20), @selector(entry));
    r5 = DYMsg(r4, @selector(board));
    r6 = DYMsg(r5, @selector(applyPK:room:), arg2, arg1);
    return arg1;

label_0x277bc0: ;
label_0x277bc4: ;
    return (DYVal)DYVal();
}

// [0x278820..0x278840]
DYVal hook_or_fn_0x278820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stop));
    return *(arg0 + 0x20);
}

// [0x278840..0x278904]
DYVal hook_or_fn_0x278840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!*(arg0 + 0x20)) goto label_0x2788f8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(panel));
    if (r1 != *(arg0 + 0x28)) goto label_0x2788f8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setOverlay:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setPanel:), 0);
    r4 = DYMsg(*(arg0 + 0x20), @selector(button));
    r5 = DYMsg(r4, @selector(superview));
    if (!r5) goto label_0x2788f4;
    r6 = DYMsg(*(arg0 + 0x20), @selector(contextValid));
    if (!r6) goto label_0x2788f8;
    r7 = DYMsg(*(arg0 + 0x20), @selector(host));
    r8 = DYMsg(*(arg0 + 0x20), @selector(room));
    r9 = hook_or_fn_0x278904(r7, r8, 0, arg3);

label_0x2788f8: ;
    return *(arg0 + 0x20);

label_0x2788f4: ;
    return (DYVal)DYVal();
}

// [0x278904..0x2796fc] // Keys: DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification | Refs: DAITheme, DY778LAEntry, DY778LiveFloatingButton, DY778LivePKBar
DYVal hook_or_fn_0x278904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183;
    DYVal local_0x120, local_0x168, local_0x1e8, local_0x268, local_0x2e8, local_0x300, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v2, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (g_data_0x88e600 != -1) goto label_0x2796dc;
    if (!arg0) goto label_0x2795ac;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x278b88;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x278c38;
    r3 = DYMsg(arg1, @selector(length));
    if (!r3) goto label_0x278c38;
    if (g_data_0x88e870) goto label_0x278ac8;
    r4 = DYMsg(objc_getClass("DY778LivePointsRunner"), @selector(new));
    g_data_0x88e870 = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r6 = DYMsg(g_data_0x88e870, @selector(setRecords:), r5);
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(addObserver:selector:name:object:), g_data_0x88e870, @selector(preferencesChanged), @"DYInsSparkPreferencesChangedNotification", 0);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2e8, 3);
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x300, 16);
    if (!r10) goto label_0x278a98;

label_0x278a30: ;

label_0x278a3c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x278a4c;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x278a4c: ;
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(r12, @selector(addObserver:selector:name:object:), g_data_0x88e870, @selector(refresh), v8[0], 0);
    if ((0 + 1) < r10) goto label_0x278a3c;
    r14 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x300, 16);
    if (r14) goto label_0x278a30;
    r15 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r16 = DYMsg(r15, @selector(addObserver:selector:name:object:), g_data_0x88e870, @selector(stop), DYVal(UIApplicationWillResignActiveNotification), 0);

label_0x278ac8: ;
    r17 = hook_or_fn_0x21179c();
    r18 = hook_or_fn_0x211e74(r17);
    r19 = DYMsg(g_data_0x88e870, @selector(host));
    if (r19 != arg0) goto label_0x278b9c;
    r20 = DYMsg(g_data_0x88e870, @selector(room));
    r21 = DYMsg(r20, @selector(isEqual:), arg1);
    if (!r21) goto label_0x278b98;
    r22 = DYMsg(g_data_0x88e870, @selector(account));
    r23 = DYMsg(r22, @selector(isEqual:), r17);
    if (!r23) goto label_0x278b94;
    r24 = DYMsg(g_data_0x88e870, @selector(accountGeneration));
    if (r24 != r18) goto label_0x278ba0;
    r25 = DYMsg(g_data_0x88e870, @selector(pauseIfCovered));
    if ((r25 & 1)) goto label_0x278c30;
    r26 = DYMsg(g_data_0x88e870, @selector(pausedForPanel));
    if ((r26 & 1)) goto label_0x278b70;
    r27 = DYMsg(g_data_0x88e870, @selector(waitingVisibility));
    if (!r27) goto label_0x279668;

label_0x278b70: ;
    r28 = DYMsg(g_data_0x88e870, @selector(current));
    if (!r28) goto label_0x279668;
    r29 = DYMsg(g_data_0x88e870, @selector(tick));
    goto label_0x278c30;

label_0x278b88: ;
    r30 = hook_or_fn_0x2796fc(arg0);
    goto label_0x2795ac;

label_0x278ba0: ;
    r31 = DYMsg(g_data_0x88e870, @selector(host));
    if (!r31) goto label_0x278bc8;
    r32 = hook_or_fn_0x302d00(arg0, arg1);
    if (!(r32 & 1)) goto label_0x2795c8;

label_0x278bcc: ;
    r33 = DYMsg(g_data_0x88e870, @selector(stop));
    r34 = DYMsg(g_data_0x88e870, @selector(setEnteredAt:), v2);
    r35 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r36 = DYMsg(g_data_0x88e870, @selector(setPanels:), r35);
    r37 = DYMsg(g_data_0x88e870, @selector(setRoundEndedAt:), 0);
    r38 = DYMsg(g_data_0x88e870, @selector(setHost:), arg0);
    r39 = DYMsg(g_data_0x88e870, @selector(setRoom:), arg1);

label_0x278c28: ;
    r40 = DYMsg(g_data_0x88e870, @selector(refresh));
    r41 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if ((r41 & 1)) goto label_0x278c50;
    r42 = hook_or_fn_0x190cc4(@"livePK.enabled");
    if (!(r42 & 1)) goto label_0x2795a4;

label_0x278c50: ;
    r43 = hook_or_fn_0x191df0();
    r44 = hook_or_fn_0x279814(arg0);
    if (g_data_0x88e5f8) goto label_0x278cc8;
    r45 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e5f8 = r45;
    r46 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r47 = DYMsg(@[@"data"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x268, 16);
    if (!r47) goto label_0x278f54;

label_0x278d10: ;

label_0x278d1c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x278d34;
    r48 = DYCallSDK(objc_enumerationMutation, @[@"data"]);

label_0x278d34: ;
    r49 = DYMsg(r44, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r49) goto label_0x278dc0;
    r50 = DYMsg(r49, @selector(room));
    r51 = DYMsg(r50, @selector(isEqual:), arg1);
    if (!r51) goto label_0x278db4;
    r52 = DYMsg(r49, @selector(owner));
    r53 = DYMsg(r52, @selector(isEqual:), ((r43 == 0) ? DYVal(@"" ) : DYVal(r43)));
    if (!r53) goto label_0x278db0;
    r54 = DYMsg(r49, @selector(revision));
    if (r54 != g_data_0x88e660) goto label_0x278db8;
    goto label_0x278f18;

label_0x278dc0: ;
    r55 = hook_or_fn_0x2888d0();
    r56 = DYMsg(objc_getClass("DY778LAEntry"), @selector(new));
    r57 = DYMsg(g_data_0x88e5f8, @selector(addObject:), r56);
    r58 = DYMsg(r56, @selector(setHost:), arg0);
    r59 = DYMsg(r56, @selector(setRoom:), arg1);
    r60 = DYMsg(r56, @selector(setOwner:), ((r43 == 0) ? DYVal(@"" ) : DYVal(r43)));
    r61 = DYMsg(r56, @selector(setRevision:), g_data_0x88e660);
    r62 = DYMsg(r56, @selector(setKind:), v8[0]);
    r63 = DYMsg(DYMsg(objc_getClass("DY778LiveFloatingButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r64 = DYMsg(r56, @selector(setButton:), r63);
    r65 = DYMsg(r56, @selector(button));
    r66 = DYMsg(r65, @selector(setOverlayRole:), 4);
    r67 = DYMsg(r56, @selector(button));
    r68 = DYMsg(r67, @selector(setPositionKey:), @"liveAnalysis.entryPosition");
    r69 = DYMsg(r56, @selector(button));
    r70 = DYMsg(r69, @selector(setDefaultPosition:), @"liveAnalysis.entryPosition");
    r71 = hook_or_fn_0x19226c(@"chart.bar.fill", @"liveAnalysis.entryPosition");
    r72 = DYMsg(r56, @selector(button));
    r73 = DYMsg(r72, @selector(symbol));
    r74 = DYMsg(r73, @selector(setImage:), r71);
    r75 = DYMsg(r56, @selector(button));
    r76 = DYMsg(r75, @selector(setAccessibilityLabel:), @"直播数据");
    r77 = DYMsg(r56, @selector(button));
    r78 = DYMsg(r77, @selector(addTarget:action:forControlEvents:), r56, @selector(show), 64);
    r79 = DYMsg(r56, @selector(setKind:), v8[0]);
    r80 = DYMsg(r46, @selector(setObject:forKeyedSubscript:), r56, v8[0]);
    if ((0 + 1) < r47) goto label_0x278d1c;
    r81 = DYMsg(@[@"data"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x268, 16);
    if (r81) goto label_0x278d10;
    r82 = DYMsg(r46, @selector(copy));
    r83 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be64, r82, 1);
    r84 = DYMsg(r44, @selector(allValues));
    r85 = DYMsg(r84, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e8, 16);
    if (!r85) goto label_0x278ff8;

label_0x278f98: ;

label_0x278f9c: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x278fac;
    r86 = DYCallSDK(objc_enumerationMutation, r84);

label_0x278fac: ;
    r87 = DYMsg(r46, @selector(allValues));
    r88 = DYMsg(r87, @selector(containsObject:), v8[0]);
    if ((r88 & 1)) goto label_0x278fe0;
    r89 = hook_or_fn_0x2798e0(v8[0], v8[0]);
    if ((0 + 1) < r85) goto label_0x278f9c;
    r90 = DYMsg(r84, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e8, 16);
    if (r90) goto label_0x278f98;
    r91 = DYMsg(r46, @selector(allValues));
    r92 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x168, 16);
    if (!r92) goto label_0x279590;

label_0x279028: ;

label_0x27902c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x27903c;
    r93 = DYCallSDK(objc_enumerationMutation, r91);

label_0x27903c: ;
    r94 = DYMsg(v8[0], @selector(button));
    r95 = DYMsg(r94, @selector(superview));
    r96 = DYMsg(arg0, @selector(view));
    if (r95 == r96) goto label_0x2790b0;
    r97 = DYMsg(arg0, @selector(view));
    r98 = DYMsg(v8[0], @selector(button));
    r99 = DYMsg(r97, @selector(addSubview:), r98);
    r100 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r101 = DYMsg(objc_getClass("UITraitCollection"), @selector(traitCollectionWithUserInterfaceStyle:), 2);
    r102 = DYMsg(r100, @selector(resolvedColorWithTraitCollection:), r101);
    r103 = DYMsg(v8[0], @selector(button));
    r104 = DYMsg(r103, @selector(symbol));
    r105 = DYMsg(r104, @selector(setTintColor:), r102);
    r106 = hook_or_fn_0x190cc4(@"liveAnalysis.compact", r102);
    r107 = DYMsg(v8[0], @selector(button));
    r108 = DYMsg(r107, @selector(detail));
    r109 = DYMsg(r108, @selector(setText:), ((r106 != 0) ? DYVal(@"" ) : DYVal(@"数据")));
    r110 = DYMsg(v8[0], @selector(overlay));
    if (!arg0) goto label_0x2791f8;

label_0x279198: ;
    if (((r110 != 0) & 1)) goto label_0x2791f8;
    r111 = DYMsg(arg0, @selector(presentedViewController));
    if (!r111) goto label_0x2791d4;
    r112 = DYMsg(arg0, @selector(presentedViewController));
    r113 = DYMsg(r112, @selector(isBeingDismissed));
    goto label_0x2791d8;

label_0x2791d4: ;
    r114 = DYMsg(arg0, @selector(parentViewController));
    if (r114) goto label_0x279198;
    r115 = hook_or_fn_0x302d00(arg0, arg1);
    r116 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", arg1);
    if (!(r116 & 1)) goto label_0x27921c;
    if (!(r115 & 1)) goto label_0x279228;
    goto label_0x27922c;
    r117 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", arg1, 1);
    if ((r115 & 1)) goto label_0x27922c;

label_0x279228: ;
    if ((v2 & 1)) goto label_0x279234;

label_0x27922c: ;
    r118 = DYMsg(v8[0], @selector(recordGifts:), v2);

label_0x279234: ;
    r119 = DYMsg(v8[0], @selector(button));
    r120 = DYMsg(r119, @selector(setHidden:), 1);
    if (!r115) goto label_0x279308;
    r121 = hook_or_fn_0x190cc4(@"livePK.enabled", 1);
    if (!r121) goto label_0x279308;
    r122 = hook_or_fn_0x2b5f24(r121, 1);
    if (!r122) goto label_0x279308;
    r123 = DYMsg(v8[0], @selector(audienceUID));
    r124 = DYMsg(r123, @selector(length));
    if (r124) goto label_0x2792c4;
    r125 = hook_or_fn_0x2771d4(arg0, arg1, 1);
    r126 = DYMsg(r125, @selector(objectForKeyedSubscript:), @"uid");
    r127 = hook_or_fn_0x2a1c1c(r126, arg1, @"uid");
    r128 = DYMsg(v8[0], @selector(setAudienceUID:), r127);

label_0x2792c4: ;
    r129 = DYMsg(v8[0], @selector(pkBar));
    if (!r129) goto label_0x279518;
    r130 = DYMsg(v8[0], @selector(pkBar));
    r131 = DYMsg(v8[0], @selector(audienceUID));
    r132 = DYMsg(r130, @selector(updateAnchor:), r131);
    goto label_0x27954c;

label_0x279308: ;
    r133 = DYMsg(v8[0], @selector(pkBar));
    if (!r133) goto label_0x279340;
    r134 = DYMsg(v8[0], @selector(pkBar));
    r135 = DYMsg(r134, @selector(stop));
    r136 = DYMsg(v8[0], @selector(setPkBar:), 0);

label_0x279340: ;
    r137 = DYMsg(v8[0], @selector(button));
    r138 = DYMsg(r137, @selector(setNeedsLayout));
    r139 = DYMsg(v8[0], @selector(button));
    r140 = DYMsg(r139, @selector(isHidden));
    if ((r140 & 1)) goto label_0x279390;
    r141 = DYMsg(v8[0], @selector(button));
    r142 = DYMsg(r141, @selector(fitInParent));

label_0x279390: ;
    r143 = DYMsg(v8[0], @selector(overlay));
    if (!r143) goto label_0x279438;
    r144 = DYMsg(v8[0], @selector(board));
    r145 = DYMsg(r144, @selector(awaitingIdentity));
    if (!r145) goto label_0x279430;
    r146 = DYMsg(v8[0], @selector(contextValid));
    if (!r146) goto label_0x279438;
    r147 = hook_or_fn_0x2771d4(arg0, arg1);
    r148 = DYMsg(r147, @selector(objectForKeyedSubscript:), @"uid");
    r149 = hook_or_fn_0x2a18cc(r148, arg1, @"uid");
    r150 = DYMsg(r149, @selector(length));
    if (!r150) goto label_0x279444;

label_0x279418: ;
    r151 = DYMsg(v8[0], @selector(panel));
    r152 = DYMsg(r151, @selector(refreshAll));
    if ((0 + 1) < r92) goto label_0x27902c;
    goto label_0x279580;

label_0x279444: ;
    r153 = DYMsg(r147, @selector(objectForKeyedSubscript:), @"sec");
    r154 = hook_or_fn_0x2a18cc(r153, @"sec");
    r155 = DYMsg(r154, @selector(length));
    if (!r155) goto label_0x279570;
    r156 = DYMsg(r147, @selector(objectForKeyedSubscript:), @"sec");
    r157 = hook_or_fn_0x2a18cc(r156, @"sec");
    r158 = DYMsg(v8[0], @selector(board));
    r159 = DYMsg(r158, @selector(current));
    r160 = DYMsg(r159, @selector(objectForKeyedSubscript:), @"sec");
    r161 = DYMsg(r157, @selector(isEqual:), r160);
    if (!(r161 & 1)) goto label_0x279418;
    goto label_0x279434;

label_0x279518: ;
    r162 = DYMsg(v8[0], @selector(audienceUID));
    r163 = DYMsg(DYMsg(objc_getClass("DY778LivePKBar"), @selector(alloc)), @selector(initWithHost:room:anchor:), arg0, arg1, r162);
    r164 = DYMsg(v8[0], @selector(setPkBar:), r163);
    r165 = DYMsg(v8[0], @selector(pkBar));
    r166 = DYMsg(r165, @selector(refresh));
    goto label_0x279340;
    goto label_0x279430;
    r167 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x168, 16);
    if (r167) goto label_0x279028;
    goto label_0x2795ac;

label_0x2795a4: ;
    r168 = hook_or_fn_0x279770(arg0);
    if (stack_chk_guard != v8) goto label_0x2796f8;
    return arg0;

label_0x2795c8: ;
    r169 = DYMsg(arg1[0x870], @selector(host));
    r170 = hook_or_fn_0x2eadcc(r169);
    if (!(r170 & 1)) goto label_0x2795f0;
    goto label_0x278c30;

label_0x2795f0: ;
    r171 = DYMsg(arg1[0x870], @selector(host));
    r172 = DYMsg(arg1[0x870], @selector(room));
    r173 = hook_or_fn_0x302d00(r171, r172);
    if (!r173) goto label_0x279658;
    r174 = DYMsg(arg1[0x870], @selector(room));
    r175 = hook_or_fn_0x3030c8(r174, r172);
    if (!(r175 & 1)) goto label_0x278bcc;
    goto label_0x278c30;
    goto label_0x278bc8;

label_0x279668: ;
    r176 = DYMsg(arg1[0x870], @selector(busy));
    if ((r176 & 1)) goto label_0x278c30;
    r177 = DYMsg(arg1[0x870], @selector(timer));
    if (r177) goto label_0x2795e8;
    r178 = hook_or_fn_0x190cc4(@"livePoints.enabled");
    if (!r178) goto label_0x2795e8;
    r179 = DYMsg(arg1[0x870], @selector(current));
    if (!(r179 & 1)) goto label_0x2795e8;
    r180 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r181 = hook_or_fn_0x2eb888(r180);
    r182 = DYMsg(arg1[0x870], @selector(completedForDay:), r181);
    if (!(r182 & 1)) goto label_0x278c28;
    goto label_0x278c30;

label_0x2796dc: ;
    r183 = DYCallSDK(dispatch_once, 0x88e600, __global_block_0x279980);
    if (arg0) goto label_0x278940;
    goto label_0x2795ac;

label_0x2796f8: ;

label_0x278940: ;
label_0x278a98: ;
label_0x278b94: ;
label_0x278b98: ;
label_0x278b9c: ;
label_0x278bc8: ;
label_0x278c30: ;
label_0x278c38: ;
label_0x278cc8: ;
label_0x278db0: ;
label_0x278db4: ;
label_0x278db8: ;
label_0x278f18: ;
label_0x278f54: ;
label_0x278fe0: ;
label_0x278ff8: ;
label_0x2790b0: ;
label_0x2791d8: ;
label_0x2791f8: ;
label_0x27921c: ;
label_0x279430: ;
label_0x279434: ;
label_0x279438: ;
label_0x27954c: ;
label_0x279570: ;
label_0x279580: ;
label_0x279590: ;
label_0x2795ac: ;
label_0x2795e8: ;
label_0x279658: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAEntry

@implementation DY778LAEntry

// [0x277bd4..0x277c3c]
- (id)init {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAEntry")), @selector(init));
    if (!r1) goto label_0x277c30;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(addObserver:selector:name:object:), r1, @selector(visibilityChanged:), @"DY778LiveOverlaysVisibilityDidChange", 0);

label_0x277c30: ;
    return r1;
}

// [0x277c3c..0x277c94]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    if (self[0x8] != 1) goto label_0x277c74;
    r3 = hook_or_fn_0x2a7834(0, self);

label_0x277c74: ;
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAEntry")), @selector(dealloc));
    return;
}

// [0x277c94..0x277d9c]
- (void)recordGifts:(BOOL)recordGifts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(self, @selector(observingNative));
    if (recordGifts == r1) goto label_0x277d40;
    r2 = DYMsg(self, @selector(setObservingNative:), recordGifts);
    if (!recordGifts) goto label_0x277d48;
    r3 = DYMsg(self, @selector(room));
    r4 = DYMsg(DYMsg(objc_getClass("DY778LAGiftLedger"), @selector(alloc)), @selector(initWithRoom:), r3);
    r5 = DYMsg(self, @selector(setRoomGifts:), r4);
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r7 = DYMsg(self, @selector(setRoomRankScores:), r6);
    r8 = DYMsg(self, @selector(setRoomRankClock:), 0);
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(addObserver:selector:name:object:), self, @selector(recordGiftMessage:), @"DY778LANativeMessageNotification", 0);
    goto label_0x277d88;

label_0x277d40: ;
    return;
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(r11, @selector(removeObserver:name:object:), self, @"DY778LANativeMessageNotification", 0);
    r13 = DYMsg(self, @selector(setRoomGifts:), 0);
    r14 = DYMsg(self, @selector(setRoomRankScores:), 0);
    r15 = DYMsg(self, @selector(setRoomRankClock:), 0);

label_0x277d88: ;
    hook_or_fn_0x2a7834(recordGifts);
    return;

label_0x277d48: ;
    return;
}

// [0x277d9c..0x2781e8]
- (void)recordGiftMessage:(id)recordGiftMessage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x40, local_0x88, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(contextValid));
    if (!r1) goto label_0x2781d0;
    r2 = DYMsg(recordGiftMessage, @selector(userInfo));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"method");
    r4 = DYMsg(recordGiftMessage, @selector(userInfo));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"payload");
    r6 = DYMsg(r3, @selector(isEqual:), @"WebcastGiftMessage");
    if (!r6) goto label_0x277e88;
    r7 = DYMsg(objc_getClass("NSData"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r5, r7, @"WebcastGiftMessage");
    if (!(r8 & 1)) goto label_0x2781c8;
    r9 = DYMsg(self, @selector(roomGifts));
    if (!r9) goto label_0x2781c8;
    r10 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", r7, @"WebcastGiftMessage");
    if (!r10) goto label_0x2781c8;
    r11 = DYMsg(self, @selector(roomGifts));
    r12 = DYMsg(r11, @selector(consumePayload:), r5);
    goto label_0x2781c4;

label_0x277e88: ;
    r13 = DYMsg(r3, @selector(isEqual:), @"WebcastRoomRankMessage");
    if (!r13) goto label_0x2781c8;
    r14 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", @"WebcastRoomRankMessage");
    if (!r14) goto label_0x2781c8;
    r15 = DYMsg(r11[0xda0], @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r5, r15, @"WebcastRoomRankMessage");
    if (!(r16 & 1)) goto label_0x277f88;
    r17 = DYMsg(r5, @selector(length));
    if (!r17) goto label_0x277f88;
    r18 = DYMsg(self, @selector(roomRankClock));
    r19 = DYMsg(recordGiftMessage, @selector(userInfo));
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"appSchema");
    r21 = DYMsg(r20, @selector(boolValue));
    r22 = DYMsg(self, @selector(room));
    r23 = hook_or_fn_0x2a5274(r5, r22, &local_0x88, r21);
    if (r23) goto label_0x277f60;
    if (!r21) goto label_0x277f60;
    r24 = DYMsg(self, @selector(room));
    r25 = hook_or_fn_0x2a5274(r5, r24, &local_0x88, 0);
    r26 = DYMsg(r25, @selector(count));
    if (!r26) goto label_0x277f8c;
    r27 = DYMsg(self, @selector(roomRankClock));
    r28 = DYMsg(self, @selector(setRoomRankClock:), ((r27 > r18) ? DYVal(r27 ) : DYVal(r18)));
    goto label_0x277f8c;

label_0x277f88: ;

label_0x277f8c: ;
    r29 = DYMsg(recordGiftMessage, @selector(userInfo));
    r30 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"decodedScores");
    r31 = DYMsg(recordGiftMessage, @selector(userInfo));
    r32 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"room");
    r33 = DYMsg(0, @selector(count));
    if (r33) goto label_0x278034;
    r34 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r30, r34, @"room");
    if (!(r35 & 1)) goto label_0x278034;
    r36 = DYMsg(r30, @selector(count));
    if (!r36) goto label_0x278034;
    r37 = DYMsg(r32, @selector(length));
    if (!r37) goto label_0x278028;
    r38 = DYMsg(self, @selector(room));
    r39 = DYMsg(r32, @selector(isEqual:), r38);
    if (!r39) goto label_0x278034;
    r40 = DYMsg(r30, @selector(count));
    if (!r40) goto label_0x2781b8;
    r41 = DYMsg(self, @selector(roomRankScores));
    if (r41) goto label_0x278070;
    r42 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r43 = DYMsg(self, @selector(setRoomRankScores:), r42);
    r44 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r44) goto label_0x2781a8;

label_0x278094: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2780a4;
    r45 = DYCallSDK(objc_enumerationMutation, r30);

label_0x2780a4: ;
    r46 = DYMsg(r30, @selector(objectForKeyedSubscript:), v8[0]);
    r47 = DYMsg(self, @selector(roomRankScores));
    r48 = DYMsg(r47, @selector(objectForKeyedSubscript:), v8[0]);
    r49 = DYMsg(r46, @selector(objectForKeyedSubscript:), @"score");
    r50 = DYMsg(r49, @selector(length));
    if (r50) goto label_0x27811c;
    r51 = DYMsg(r46, @selector(objectForKeyedSubscript:), @"hidden");
    r52 = DYMsg(r51, @selector(boolValue));
    if (!(r52 & 1)) goto label_0x278150;

label_0x278120: ;
    r53 = DYMsg(self, @selector(roomRankScores));
    r54 = DYMsg(r53, @selector(setObject:forKeyedSubscript:), r46, v8[0]);
    if ((0 + 1) < r44) goto label_0x278098;
    goto label_0x278198;
    r55 = DYMsg(r48, @selector(objectForKeyedSubscript:), @"score");
    r56 = DYMsg(r55, @selector(length));
    if (!r56) goto label_0x278120;
    goto label_0x27813c;
    r57 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r57) goto label_0x278094;

label_0x2781c4: ;
    if (stack_chk_guard != v8) goto label_0x2781e4;
    return;

label_0x2781e4: ;

label_0x277f60: ;
label_0x278028: ;
label_0x278034: ;
label_0x278070: ;
label_0x278098: ;
label_0x27811c: ;
label_0x27813c: ;
label_0x278150: ;
label_0x278198: ;
label_0x2781a8: ;
label_0x2781b8: ;
label_0x2781c8: ;
label_0x2781d0: ;
    return;
}

// [0x2781e8..0x2782bc]
- (BOOL)contextValid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(host));
    if (!r1) goto label_0x278298;
    r2 = DYMsg(self, @selector(revision));
    if (r2 != g_data_0x88e660) goto label_0x278298;
    r3 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if (!r3) goto label_0x278298;
    r4 = DYMsg(self, @selector(owner));
    r5 = hook_or_fn_0x191df0(r4);
    r6 = DYMsg(r4, @selector(isEqual:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r6) goto label_0x2782ac;
    r7 = DYMsg(self, @selector(host));
    r8 = DYMsg(self, @selector(room));
    r9 = hook_or_fn_0x302d00(r7, r8, ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    goto label_0x2782b0;

label_0x278298: ;
    return 0;

label_0x2782ac: ;
    goto label_0x27829c;

label_0x27829c: ;
label_0x2782b0: ;
    return (BOOL)DYVal();
}

// [0x2782bc..0x278350]
- (void)visibilityChanged:(id)visibilityChanged {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(visibilityChanged, @selector(object));
    r2 = DYMsg(self, @selector(host));
    r3 = DYMsg(r2, @selector(viewIfLoaded));
    if (r1 == r3) goto label_0x278318;
    return;

label_0x278318: ;
    r4 = DYMsg(self, @selector(host));
    r5 = DYMsg(self, @selector(room));
    r6 = hook_or_fn_0x278904(r4, r5);
    return;
}

// [0x278350..0x2786b4]
- (void)show {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x38, local_0x60, local_0x8;
    DYVal v0, v29, v30;
    r1 = DYMsg(self, @selector(overlay));
    if (r1) goto label_0x2784b0;
    r2 = DYMsg(self, @selector(contextValid));
    if (!(r2 & 1)) goto label_0x2784b0;
    r3 = DYMsg(self, @selector(host));
    r4 = hook_or_fn_0x2e3630(r3, v30);
    if ((r4 & 1)) goto label_0x278688;
    r5 = hook_or_fn_0x19161c(r3, v30);
    if (!r5) goto label_0x278684;
    r6 = DYMsg(r5, @selector(presentedViewController));
    if (r6) goto label_0x278680;
    r7 = DYMsg(r5, @selector(isBeingDismissed));
    if (r7) goto label_0x278680;
    r8 = DYMsg(r5, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(window));
    r10 = DYMsg(self, @selector(host));
    r11 = DYMsg(r10, @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(window));
    r13 = DYMsg(r9, @selector(isEqual:), r12);
    if (!r13) goto label_0x278684;
    r14 = DYMsg(self, @selector(board));
    if (!r14) goto label_0x2784c8;
    r15 = DYMsg(self, @selector(board));
    r16 = DYMsg(self, @selector(host));
    r17 = DYMsg(self, @selector(room));
    r18 = hook_or_fn_0x2771d4(r16, r17, r12);
    r19 = DYMsg(r15, @selector(updateSeed:), r18);
    goto label_0x27852c;

label_0x2784b0: ;
    return;

label_0x2784c8: ;
    r20 = DYMsg(self, @selector(room));
    r21 = DYMsg(self, @selector(host));
    r22 = DYMsg(self, @selector(room));
    r23 = hook_or_fn_0x2771d4(r21, r22);
    r24 = DYMsg(DYMsg(objc_getClass("DY778LABoard"), @selector(alloc)), @selector(initWithRoom:seed:), r20, r23);
    r25 = DYMsg(self, @selector(setBoard:), r24);
    r26 = DYMsg(objc_getClass("DY778LAPanel"), @selector(new));
    r27 = DYMsg(r26, @selector(setEntry:), self);
    r28 = DYMsg(self, @selector(setPanel:), r26);
    r29 = DYMsg(DYMsg(objc_getClass("DY778LAOverlay"), @selector(alloc)), @selector(initWithPage:), r26);
    r30 = DYMsg(self, @selector(setOverlay:), r29);
    *(v29 - 0x58) = /* weak */ self;
    *&local_0x60 = /* weak */ r26;
    r31 = DYMsg(r29, @selector(setWillClose:), &local_0x38);
    r32 = DYMsg(r29, @selector(setDidClose:), &local_0x8);
    r33 = DYMsg(self, @selector(host));
    r34 = hook_or_fn_0x2e3308(r29, r33, &local_0x8, r23);
    r35 = DYMsg(self, @selector(button));
    r36 = DYMsg(r35, @selector(setHidden:), 1);
    r37 = DYMsg(r29, @selector(showFromController:), r5);
    if (!r37) goto label_0x27862c;
    r38 = DYMsg(r26, @selector(beginVisibleWork));
    goto label_0x278668;
    r39 = DYMsg(r29, @selector(closeAnimated:), 0);
    r40 = DYMsg(self, @selector(setOverlay:), 0);
    r41 = DYMsg(self, @selector(setPanel:), 0);
    r42 = DYMsg(self, @selector(button));
    r43 = DYMsg(r42, @selector(setHidden:), 0);
    r44 = hook_or_fn_0x192488(@"直播面板未能显示，请重新打开", r33, 0, r23);

label_0x278688: ;
    return;
    goto label_0x27869c;
    goto label_0x2786a4;
    r45 = __Unwind_Resume(v0);

label_0x27852c: ;
label_0x27862c: ;
label_0x278668: ;
label_0x278680: ;
label_0x278684: ;
label_0x27869c: ;
label_0x2786a4: ;
    return;
}

// [0x2786b4..0x2786c8]
- (id)host {
    return self->_host;
}

// [0x2786c8..0x2786cc]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x2786cc..0x2786d0]
- (id)button {
    return self->_button;
}

// [0x2786d0..0x2786ec]
- (void)setButton:(id)button {
    self->_button = button;
    return;
}

// [0x2786ec..0x2786f0]
- (id)owner {
    return self->_owner;
}

// [0x2786f0..0x2786f4]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x2786f4..0x2786f8]
- (id)room {
    return self->_room;
}

// [0x2786f8..0x2786fc]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x2786fc..0x278700]
- (id)kind {
    return self->_kind;
}

// [0x278700..0x278704]
- (void)setKind:(id)kind {
    self->_kind = kind;
    return;
}

// [0x278704..0x278708]
- (id)audienceUID {
    return self->_audienceUID;
}

// [0x278708..0x27870c]
- (void)setAudienceUID:(id)audienceUID {
    self->_audienceUID = audienceUID;
    return;
}

// [0x27870c..0x278710]
- (id)pkBar {
    return self->_pkBar;
}

// [0x278710..0x27872c]
- (void)setPkBar:(id)pkBar {
    self->_pkBar = pkBar;
    return;
}

// [0x27872c..0x278730]
- (id)roomGifts {
    return self->_roomGifts;
}

// [0x278730..0x27874c]
- (void)setRoomGifts:(id)roomGifts {
    self->_roomGifts = roomGifts;
    return;
}

// [0x27874c..0x278750]
- (id)roomRankScores {
    return self->_roomRankScores;
}

// [0x278750..0x27876c]
- (void)setRoomRankScores:(id)roomRankScores {
    self->_roomRankScores = roomRankScores;
    return;
}

// [0x27876c..0x278770]
- (NSUInteger)roomRankClock {
    return self->_roomRankClock;
}

// [0x278770..0x278774]
- (void)setRoomRankClock:(NSUInteger)roomRankClock {
    self->_roomRankClock = roomRankClock;
    return;
}

// [0x278774..0x278778]
- (BOOL)observingNative {
    return self->_observingNative;
}

// [0x278778..0x27877c]
- (void)setObservingNative:(BOOL)observingNative {
    self->_observingNative = observingNative;
    return;
}

// [0x27877c..0x278780]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x278780..0x278784]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}

// [0x278784..0x278788]
- (id)board {
    return self->_board;
}

// [0x278788..0x2787a4]
- (void)setBoard:(id)board {
    self->_board = board;
    return;
}

// [0x2787a4..0x2787b8]
- (id)overlay {
    return self->_overlay;
}

// [0x2787b8..0x2787bc]
- (void)setOverlay:(id)overlay {
    self->_overlay = overlay;
    return;
}

// [0x2787bc..0x2787d0]
- (id)panel {
    return self->_panel;
}

// [0x2787d0..0x2787d4]
- (void)setPanel:(id)panel {
    self->_panel = panel;
    return;
}


@end
