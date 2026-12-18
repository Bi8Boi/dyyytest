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
    r1 = [(id)*(arg0 + 0x20) stopped];
    if ((r1 & 1)) goto label_0x27703c;
    r2 = [(id)*(arg0 + 0x20) hotTimer];
    if (!r2) goto label_0x27703c;
    r3 = [(id)*(arg0 + 0x20) entry];
    r4 = [(id)r3 contextValid];
    if (!r4) goto label_0x27703c;
    r5 = [(id)*(arg0 + 0x20) hotClient];
    r6 = [(id)r5 get:arg1 params:arg2 completion:&local_0x0];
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
    r1 = [(id)*(arg0 + 0x28) stopped];
    if ((r1 & 1)) goto label_0x2770c8;
    r2 = [(id)*(arg0 + 0x28) hotTimer];
    if (!r2) goto label_0x2770c8;
    r3 = [(id)*(arg0 + 0x28) entry];
    r4 = [(id)r3 contextValid];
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
    r1 = [(id)*(arg0 + 0x20) tickHot];
    goto label_0x277114;
    r2 = [(id)arg1 invalidate];

label_0x277114: ;
    return arg1;

label_0x277110: ;
    return (DYVal)DYVal();
}

// [0x277120..0x2771d4]
DYVal hook_or_fn_0x277120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x2771c4;
    r1 = [(id)*(arg0 + 0x20) stopped];
    if ((r1 & 1)) goto label_0x2771c4;
    r2 = [(id)*(arg0 + 0x20) viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x2771c0;
    r4 = [(id)*(arg0 + 0x20) entry];
    r5 = [(id)r4 contextValid];
    if (!r5) goto label_0x2771c4;
    r6 = [(id)*(arg0 + 0x20) entry];
    r7 = [(id)r6 board];
    r8 = [(id)r7 applyClub:arg1];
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
    r1 = [NSHashTable hashTableWithOptions:512];
    r2 = hook_or_fn_0x2777a0(arg0, 0, r1, &local_0xc8);
    r3 = hook_or_fn_0x2f751c(r2, @"owner", r1, &local_0xc8);
    if (!r3) goto label_0x277268;
    goto label_0x277284;

label_0x277268: ;
    r4 = hook_or_fn_0x2f751c(r2, @"ownerUser");
    r5 = hook_or_fn_0x2f751c(r2, @"stats");
    r6 = [@[@"id_str", @"idStr", @"id_p", @"userID", @"userId", @"uid", @"id", @"identifier"] countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x277328;

label_0x2772d0: ;
    if ((*v8) == (*v8)) goto label_0x2772e0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"id_str", @"idStr", @"id_p", @"userID", @"userId", @"uid", @"id", @"identifier"]);

label_0x2772e0: ;
    r8 = hook_or_fn_0x2f751c(r4, v8[0]);
    r9 = hook_or_fn_0x2a1c1c(r8, v8[0]);
    if (r9) goto label_0x2773a0;
    if ((0 + 1) < r6) goto label_0x2772d4;
    r10 = [@[@"id_str", @"idStr", @"id_p", @"userID", @"userId", @"uid", @"id", @"identifier"] countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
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
    r15 = [NSMutableOrderedSet orderedSet];
    r16 = [@[@"avatarThumb", @"avatar_thumb", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarURL", @"avatar"] countByEnumeratingWithState:&local_0x40 objects:&local_0x170 count:16];
    if (!r16) goto label_0x27744c;

label_0x2773e0: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x2773f0;
    r17 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarThumb", @"avatar_thumb", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarURL", @"avatar"]);

label_0x2773f0: ;
    r18 = hook_or_fn_0x2f751c(r4, v8[0]);
    r19 = hook_or_fn_0x213450(r18, v8[0]);
    r20 = [(id)r15 addObjectsFromArray:r19];
    r21 = [(id)r15 count];
    if (r21) goto label_0x27744c;
    if ((0 + 1) < r16) goto label_0x2773e4;
    r22 = [@[@"avatarThumb", @"avatar_thumb", @"avatarMedium", @"avatar_medium", @"avatarURLList", @"avatarURL", @"avatar"] countByEnumeratingWithState:&local_0x40 objects:&local_0x170 count:16];
    if (r22) goto label_0x2773e0;

label_0x27744c: ;
    r23 = hook_or_fn_0x2778ec(r4, @[@"nickname", @"nickName", @"name"], 0);
    r24 = hook_or_fn_0x2778ec(r4, @[@"sec_uid", @"secUserID", @"secUid", @"secUID"], 0);
    r25 = hook_or_fn_0x2778ec(r4, @[@"display_id", @"displayID", @"uniqueID", @"unique_id"], 0);
    r26 = [(id)r15 array];
    r27 = hook_or_fn_0x2778ec(r2, @[@"user_count", @"userCount"], 1);
    r28 = hook_or_fn_0x2778ec(r2, @[@"like_count", @"likeCount"], 1);
    r29 = hook_or_fn_0x2778ec(r5, @[@"total_user", @"totalUser"], 1);
    r30 = hook_or_fn_0x2dad14(arg1, @[@"total_user", @"totalUser"], 1);
    if ((r30 & 1)) goto label_0x2775e4;
    r31 = hook_or_fn_0x2778ec(r5, @[@"follow_count", @"followCount"], 1);

label_0x2775e4: ;
    r32 = [NSDictionary dictionaryWithObjects:&local_0x120 forKeys:&local_0xd0 count:10];
    if ((r30 & 1)) goto label_0x277610;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x277660;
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
    r1 = [(id)*(arg0 + 0x20) stopped];
    if ((r1 & 1)) goto label_0x277704;
    r2 = [(id)*(arg0 + 0x20) entry];
    r3 = [(id)r2 contextValid];
    if (!(r3 & 1)) goto label_0x277704;
    r4 = [(id)*(arg0 + 0x20) client];
    r5 = [(id)r4 get:arg1 params:arg2 completion:&local_0x0];
    goto label_0x27770c;

label_0x277704: ;
    r6 = [(id)*(arg0 + 0x20) lostContext];
    return arg1;
    r7 = __Unwind_Resume(arg1);

label_0x27770c: ;
    return (DYVal)DYVal();
}

// [0x27772c..0x2777a0]
DYVal hook_or_fn_0x27772c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x28)) goto label_0x277784;
    r1 = [(id)*(arg0 + 0x28) stopped];
    if ((r1 & 1)) goto label_0x277784;
    r2 = [(id)*(arg0 + 0x28) entry];
    r3 = [(id)r2 contextValid];
    if (!(r3 & 1)) goto label_0x277784;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    goto label_0x27778c;

label_0x277784: ;
    r4 = [(id)*(arg0 + 0x28) lostContext];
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
    if (arg1 hi 5) goto label_0x277840;
    if (!(*arg3)) goto label_0x2777e4;
    r1 = [(id)arg2 containsObject:arg0];
    if (!(r1 & 1)) goto label_0x2777ec;

label_0x2777e4: ;
    goto label_0x277840;
    *arg3 = ((*arg3) - 1);
    r2 = [(id)arg2 addObject:arg0];
    r3 = hook_or_fn_0x2f751c(arg0, @"owner", arg0);
    if (!r3) goto label_0x277818;
    goto label_0x277838;

label_0x277818: ;
    r4 = hook_or_fn_0x2f751c(arg0, @"ownerUser");
    if (!r4) goto label_0x27785c;
    if ((*stack_chk_guard) != v8) goto label_0x2778e8;
    return arg0;
    r5 = [@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x2777e4;

label_0x27787c: ;
    if ((*v8) == (*v8)) goto label_0x27788c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"]);
    r7 = hook_or_fn_0x2f751c(arg0, (*v8)[0]);
    if (r7 == 0) goto label_0x2778c4;
    r8 = hook_or_fn_0x2777a0(r7, (arg1 + 1), arg2, arg3);
    if (r8) goto label_0x2778e0;
    if ((0 + 1) < r5) goto label_0x277880;
    r9 = [@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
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
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x277994;

label_0x27791c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x27792c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = hook_or_fn_0x2f751c(arg0, (*v8)[0]);
    if (!(arg2 & 1)) goto label_0x277954;
    r4 = hook_or_fn_0x2a19ac(r3, (*v8)[0]);
    goto label_0x277960;

label_0x277954: ;
    r5 = hook_or_fn_0x2a18cc();
    r6 = [(id)r5 length];
    if (!r6) goto label_0x277974;
    if (r6) goto label_0x27799c;
    if ((0 + 1) < r1) goto label_0x277920;
    r7 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r7) goto label_0x27791c;

label_0x277994: ;
    if ((*stack_chk_guard) != v8) goto label_0x2779bc;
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
    r1 = [(id)*(arg0 + 0x20) stopped];
    if ((r1 & 1)) goto label_0x277a78;
    r2 = [(id)*(arg0 + 0x20) viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x277a78;
    r4 = [(id)*(arg0 + 0x20) view];
    r5 = [(id)r4 setNeedsLayout];
    r6 = [(id)*(arg0 + 0x20) view];
    r7 = [(id)r6 layoutIfNeeded];
    r8 = [(id)*(arg0 + 0x20) table];
    r9 = [(id)r8 reloadData];
    r10 = [(id)*(arg0 + 0x20) table];
    r11 = [(id)r10 layoutIfNeeded];
    r12 = [(id)*(arg0 + 0x20) render:0];

label_0x277a78: ;
    return *(arg0 + 0x20);
}

// [0x277a84..0x277b04]
DYVal hook_or_fn_0x277a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!*(arg0 + 0x20)) goto label_0x277af8;
    r1 = [(id)*(arg0 + 0x20) setRenderQueued:0];
    r2 = [(id)*(arg0 + 0x20) renderReordered];
    r3 = [(id)*(arg0 + 0x20) setRenderReordered:0];
    r4 = [(id)*(arg0 + 0x20) stopped];
    if ((r4 & 1)) goto label_0x277af8;
    r5 = [(id)*(arg0 + 0x20) viewIfLoaded];
    r6 = [(id)r5 window];
    if (!r6) goto label_0x277af8;
    r7 = [(id)*(arg0 + 0x20) render:r2];

label_0x277af8: ;
    return *(arg0 + 0x20);
}

// [0x277b04..0x277b10]
DYVal hook_or_fn_0x277b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 displayPreferencesChanged:arg2];
}

// [0x277b10..0x277b38]
DYVal hook_or_fn_0x277b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) scheduleRender:arg1];
    return *(arg0 + 0x20);
}

// [0x277b38..0x277bd4]
DYVal hook_or_fn_0x277b38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)*(arg0 + 0x20) stopped];
    if ((r1 & 1)) goto label_0x277bc0;
    r2 = [(id)*(arg0 + 0x20) entry];
    r3 = [(id)r2 contextValid];
    if (!r3) goto label_0x277bc4;
    r4 = [(id)*(arg0 + 0x20) entry];
    r5 = [(id)r4 board];
    r6 = [(id)r5 applyPK:arg2 room:arg1];
    return arg1;

label_0x277bc0: ;
label_0x277bc4: ;
    return (DYVal)DYVal();
}

// [0x278820..0x278840]
DYVal hook_or_fn_0x278820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) stop];
    return *(arg0 + 0x20);
}

// [0x278840..0x278904]
DYVal hook_or_fn_0x278840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!*(arg0 + 0x20)) goto label_0x2788f8;
    r1 = [(id)*(arg0 + 0x20) panel];
    if (r1 != *(arg0 + 0x28)) goto label_0x2788f8;
    r2 = [(id)*(arg0 + 0x20) setOverlay:0];
    r3 = [(id)*(arg0 + 0x20) setPanel:0];
    r4 = [(id)*(arg0 + 0x20) button];
    r5 = [(id)r4 superview];
    if (!r5) goto label_0x2788f4;
    r6 = [(id)*(arg0 + 0x20) contextValid];
    if (!r6) goto label_0x2788f8;
    r7 = [(id)*(arg0 + 0x20) host];
    r8 = [(id)*(arg0 + 0x20) room];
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x278b88;
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x278c38;
    r3 = [(id)arg1 length];
    if (!r3) goto label_0x278c38;
    if (g_data_0x88e870) goto label_0x278ac8;
    r4 = [DY778LivePointsRunner new];
    g_data_0x88e870 = r4;
    r5 = [NSMutableDictionary new];
    r6 = [(id)g_data_0x88e870 setRecords:r5];
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 addObserver:g_data_0x88e870 selector:@selector(preferencesChanged) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r9 = [NSArray arrayWithObjects:&local_0x2e8 count:3];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x120 objects:&local_0x300 count:16];
    if (!r10) goto label_0x278a98;

label_0x278a30: ;

label_0x278a3c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x278a4c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x278a4c: ;
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [(id)r12 addObserver:g_data_0x88e870 selector:@selector(refresh) name:v8[0] object:0];
    if ((0 + 1) < r10) goto label_0x278a3c;
    r14 = [(id)r9 countByEnumeratingWithState:&local_0x120 objects:&local_0x300 count:16];
    if (r14) goto label_0x278a30;
    r15 = NSNotificationCenter.defaultCenter;
    r16 = [(id)r15 addObserver:g_data_0x88e870 selector:@selector(stop) name:(*UIApplicationWillResignActiveNotification) object:0];

label_0x278ac8: ;
    r17 = hook_or_fn_0x21179c();
    r18 = hook_or_fn_0x211e74(r17);
    r19 = [(id)g_data_0x88e870 host];
    if (r19 != arg0) goto label_0x278b9c;
    r20 = [(id)g_data_0x88e870 room];
    r21 = [(id)r20 isEqual:arg1];
    if (!r21) goto label_0x278b98;
    r22 = [(id)g_data_0x88e870 account];
    r23 = [(id)r22 isEqual:r17];
    if (!r23) goto label_0x278b94;
    r24 = [(id)g_data_0x88e870 accountGeneration];
    if (r24 != r18) goto label_0x278ba0;
    r25 = [(id)g_data_0x88e870 pauseIfCovered];
    if ((r25 & 1)) goto label_0x278c30;
    r26 = [(id)g_data_0x88e870 pausedForPanel];
    if ((r26 & 1)) goto label_0x278b70;
    r27 = [(id)g_data_0x88e870 waitingVisibility];
    if (!r27) goto label_0x279668;

label_0x278b70: ;
    r28 = [(id)g_data_0x88e870 current];
    if (!r28) goto label_0x279668;
    r29 = [(id)g_data_0x88e870 tick];
    goto label_0x278c30;

label_0x278b88: ;
    r30 = hook_or_fn_0x2796fc(arg0);
    goto label_0x2795ac;

label_0x278ba0: ;
    r31 = [(id)g_data_0x88e870 host];
    if (!r31) goto label_0x278bc8;
    r32 = hook_or_fn_0x302d00(arg0, arg1);
    if (!(r32 & 1)) goto label_0x2795c8;

label_0x278bcc: ;
    r33 = [(id)g_data_0x88e870 stop];
    r34 = [(id)g_data_0x88e870 setEnteredAt:v2];
    r35 = [NSHashTable weakObjectsHashTable];
    r36 = [(id)g_data_0x88e870 setPanels:r35];
    r37 = [(id)g_data_0x88e870 setRoundEndedAt:0];
    r38 = [(id)g_data_0x88e870 setHost:arg0];
    r39 = [(id)g_data_0x88e870 setRoom:arg1];

label_0x278c28: ;
    r40 = [(id)g_data_0x88e870 refresh];
    r41 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if ((r41 & 1)) goto label_0x278c50;
    r42 = hook_or_fn_0x190cc4(@"livePK.enabled");
    if (!(r42 & 1)) goto label_0x2795a4;

label_0x278c50: ;
    r43 = hook_or_fn_0x191df0();
    r44 = hook_or_fn_0x279814(arg0);
    if (g_data_0x88e5f8) goto label_0x278cc8;
    r45 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e5f8 = r45;
    r46 = [NSMutableDictionary new];
    r47 = [@[@"data"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x268 count:16];
    if (!r47) goto label_0x278f54;

label_0x278d10: ;

label_0x278d1c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x278d34;
    r48 = DY_SDK_CALL(objc_enumerationMutation, @[@"data"]);

label_0x278d34: ;
    r49 = [(id)r44 objectForKeyedSubscript:v8[0]];
    if (!r49) goto label_0x278dc0;
    r50 = [(id)r49 room];
    r51 = [(id)r50 isEqual:arg1];
    if (!r51) goto label_0x278db4;
    r52 = [(id)r49 owner];
    r53 = [(id)r52 isEqual:((r43 == 0) ? @"" : r43)];
    if (!r53) goto label_0x278db0;
    r54 = [(id)r49 revision];
    if (r54 != g_data_0x88e660) goto label_0x278db8;
    goto label_0x278f18;

label_0x278dc0: ;
    r55 = hook_or_fn_0x2888d0();
    r56 = [DY778LAEntry new];
    r57 = [(id)g_data_0x88e5f8 addObject:r56];
    r58 = [(id)r56 setHost:arg0];
    r59 = [(id)r56 setRoom:arg1];
    r60 = [(id)r56 setOwner:((r43 == 0) ? @"" : r43)];
    r61 = [(id)r56 setRevision:g_data_0x88e660];
    r62 = [(id)r56 setKind:v8[0]];
    r63 = [[DY778LiveFloatingButton alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r64 = [(id)r56 setButton:r63];
    r65 = [(id)r56 button];
    r66 = [(id)r65 setOverlayRole:4];
    r67 = [(id)r56 button];
    r68 = [(id)r67 setPositionKey:@"liveAnalysis.entryPosition"];
    r69 = [(id)r56 button];
    r70 = [(id)r69 setDefaultPosition:@"liveAnalysis.entryPosition"];
    r71 = hook_or_fn_0x19226c(@"chart.bar.fill", @"liveAnalysis.entryPosition");
    r72 = [(id)r56 button];
    r73 = [(id)r72 symbol];
    r74 = [(id)r73 setImage:r71];
    r75 = [(id)r56 button];
    r76 = [(id)r75 setAccessibilityLabel:@"直播数据"];
    r77 = [(id)r56 button];
    r78 = [(id)r77 addTarget:r56 action:@selector(show) forControlEvents:64];
    r79 = [(id)r56 setKind:v8[0]];
    r80 = [(id)r46 setObject:r56 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r47) goto label_0x278d1c;
    r81 = [@[@"data"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x268 count:16];
    if (r81) goto label_0x278d10;
    r82 = [(id)r46 copy];
    r83 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be64, r82, 1);
    r84 = [(id)r44 allValues];
    r85 = [(id)r84 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e8 count:16];
    if (!r85) goto label_0x278ff8;

label_0x278f98: ;

label_0x278f9c: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x278fac;
    r86 = DY_SDK_CALL(objc_enumerationMutation, r84);

label_0x278fac: ;
    r87 = [(id)r46 allValues];
    r88 = [(id)r87 containsObject:v8[0]];
    if ((r88 & 1)) goto label_0x278fe0;
    r89 = hook_or_fn_0x2798e0(v8[0], v8[0]);
    if ((0 + 1) < r85) goto label_0x278f9c;
    r90 = [(id)r84 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e8 count:16];
    if (r90) goto label_0x278f98;
    r91 = [(id)r46 allValues];
    r92 = [(id)r91 countByEnumeratingWithState:&local_0x60 objects:&local_0x168 count:16];
    if (!r92) goto label_0x279590;

label_0x279028: ;

label_0x27902c: ;
    if ((*v8) == (*v8)) goto label_0x27903c;
    r93 = DY_SDK_CALL(objc_enumerationMutation, r91);

label_0x27903c: ;
    r94 = [v8[0] button];
    r95 = [(id)r94 superview];
    r96 = [(id)arg0 view];
    if (r95 == r96) goto label_0x2790b0;
    r97 = [(id)arg0 view];
    r98 = [v8[0] button];
    r99 = [(id)r97 addSubview:r98];
    r100 = [DAITheme monoAccentBg];
    r101 = [UITraitCollection traitCollectionWithUserInterfaceStyle:2];
    r102 = [(id)r100 resolvedColorWithTraitCollection:r101];
    r103 = [v8[0] button];
    r104 = [(id)r103 symbol];
    r105 = [(id)r104 setTintColor:r102];
    r106 = hook_or_fn_0x190cc4(@"liveAnalysis.compact", r102);
    r107 = [v8[0] button];
    r108 = [(id)r107 detail];
    r109 = [(id)r108 setText:((r106 != 0) ? @"" : @"数据")];
    r110 = [v8[0] overlay];
    if (!arg0) goto label_0x2791f8;

label_0x279198: ;
    if (((r110 != 0) & 1)) goto label_0x2791f8;
    r111 = [(id)arg0 presentedViewController];
    if (!r111) goto label_0x2791d4;
    r112 = [(id)arg0 presentedViewController];
    r113 = [(id)r112 isBeingDismissed];
    goto label_0x2791d8;

label_0x2791d4: ;
    r114 = [(id)arg0 parentViewController];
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
    r118 = [v8[0] recordGifts:v2];

label_0x279234: ;
    r119 = [v8[0] button];
    r120 = [(id)r119 setHidden:1];
    if (!r115) goto label_0x279308;
    r121 = hook_or_fn_0x190cc4(@"livePK.enabled", 1);
    if (!r121) goto label_0x279308;
    r122 = hook_or_fn_0x2b5f24(r121, 1);
    if (!r122) goto label_0x279308;
    r123 = [v8[0] audienceUID];
    r124 = [(id)r123 length];
    if (r124) goto label_0x2792c4;
    r125 = hook_or_fn_0x2771d4(arg0, arg1, 1);
    r126 = [(id)r125 objectForKeyedSubscript:@"uid"];
    r127 = hook_or_fn_0x2a1c1c(r126, arg1, @"uid");
    r128 = [v8[0] setAudienceUID:r127];

label_0x2792c4: ;
    r129 = [v8[0] pkBar];
    if (!r129) goto label_0x279518;
    r130 = [v8[0] pkBar];
    r131 = [v8[0] audienceUID];
    r132 = [(id)r130 updateAnchor:r131];
    goto label_0x27954c;

label_0x279308: ;
    r133 = [v8[0] pkBar];
    if (!r133) goto label_0x279340;
    r134 = [v8[0] pkBar];
    r135 = [(id)r134 stop];
    r136 = [v8[0] setPkBar:0];

label_0x279340: ;
    r137 = [v8[0] button];
    r138 = [(id)r137 setNeedsLayout];
    r139 = [v8[0] button];
    r140 = [(id)r139 isHidden];
    if ((r140 & 1)) goto label_0x279390;
    r141 = [v8[0] button];
    r142 = [(id)r141 fitInParent];

label_0x279390: ;
    r143 = [v8[0] overlay];
    if (!r143) goto label_0x279438;
    r144 = [v8[0] board];
    r145 = [(id)r144 awaitingIdentity];
    if (!r145) goto label_0x279430;
    r146 = [v8[0] contextValid];
    if (!r146) goto label_0x279438;
    r147 = hook_or_fn_0x2771d4(arg0, arg1);
    r148 = [(id)r147 objectForKeyedSubscript:@"uid"];
    r149 = hook_or_fn_0x2a18cc(r148, arg1, @"uid");
    r150 = [(id)r149 length];
    if (!r150) goto label_0x279444;

label_0x279418: ;
    r151 = [v8[0] panel];
    r152 = [(id)r151 refreshAll];
    if ((0 + 1) < r92) goto label_0x27902c;
    goto label_0x279580;

label_0x279444: ;
    r153 = [(id)r147 objectForKeyedSubscript:@"sec"];
    r154 = hook_or_fn_0x2a18cc(r153, @"sec");
    r155 = [(id)r154 length];
    if (!r155) goto label_0x279570;
    r156 = [(id)r147 objectForKeyedSubscript:@"sec"];
    r157 = hook_or_fn_0x2a18cc(r156, @"sec");
    r158 = [v8[0] board];
    r159 = [(id)r158 current];
    r160 = [(id)r159 objectForKeyedSubscript:@"sec"];
    r161 = [(id)r157 isEqual:r160];
    if (!(r161 & 1)) goto label_0x279418;
    goto label_0x279434;

label_0x279518: ;
    r162 = [v8[0] audienceUID];
    r163 = [[DY778LivePKBar alloc] initWithHost:arg0 room:arg1 anchor:r162];
    r164 = [v8[0] setPkBar:r163];
    r165 = [v8[0] pkBar];
    r166 = [(id)r165 refresh];
    goto label_0x279340;
    goto label_0x279430;
    r167 = [(id)r91 countByEnumeratingWithState:&local_0x60 objects:&local_0x168 count:16];
    if (r167) goto label_0x279028;
    goto label_0x2795ac;

label_0x2795a4: ;
    r168 = hook_or_fn_0x279770(arg0);
    if ((*stack_chk_guard) != v8) goto label_0x2796f8;
    return arg0;

label_0x2795c8: ;
    r169 = [arg1[0x870] host];
    r170 = hook_or_fn_0x2eadcc(r169);
    if (!(r170 & 1)) goto label_0x2795f0;
    goto label_0x278c30;

label_0x2795f0: ;
    r171 = [arg1[0x870] host];
    r172 = [arg1[0x870] room];
    r173 = hook_or_fn_0x302d00(r171, r172);
    if (!r173) goto label_0x279658;
    r174 = [arg1[0x870] room];
    r175 = hook_or_fn_0x3030c8(r174, r172);
    if (!(r175 & 1)) goto label_0x278bcc;
    goto label_0x278c30;
    goto label_0x278bc8;

label_0x279668: ;
    r176 = [arg1[0x870] busy];
    if ((r176 & 1)) goto label_0x278c30;
    r177 = [arg1[0x870] timer];
    if (r177) goto label_0x2795e8;
    r178 = hook_or_fn_0x190cc4(@"livePoints.enabled");
    if (!r178) goto label_0x2795e8;
    r179 = [arg1[0x870] current];
    if (!(r179 & 1)) goto label_0x2795e8;
    r180 = [NSDate date];
    r181 = hook_or_fn_0x2eb888(r180);
    r182 = [arg1[0x870] completedForDay:r181];
    if (!(r182 & 1)) goto label_0x278c28;
    goto label_0x278c30;

label_0x2796dc: ;
    r183 = DY_SDK_CALL(dispatch_once, 0x88e600, __global_block_0x279980);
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
    r1 = [super init];
    if (!r1) goto label_0x277c30;
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 addObserver:r1 selector:@selector(visibilityChanged:) name:@"DY778LiveOverlaysVisibilityDidChange" object:0];

label_0x277c30: ;
    return r1;
}

// [0x277c3c..0x277c94]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    if (self[0x8] != 1) goto label_0x277c74;
    r3 = hook_or_fn_0x2a7834(0, self);

label_0x277c74: ;
    r4 = [super dealloc];
    return;
}

// [0x277c94..0x277d9c]
- (void)recordGifts:(BOOL)recordGifts {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self observingNative];
    if (recordGifts == r1) goto label_0x277d40;
    r2 = [self setObservingNative:recordGifts];
    if (!recordGifts) goto label_0x277d48;
    r3 = [self room];
    r4 = [[DY778LAGiftLedger alloc] initWithRoom:r3];
    r5 = [self setRoomGifts:r4];
    r6 = [NSMutableDictionary new];
    r7 = [self setRoomRankScores:r6];
    r8 = [self setRoomRankClock:0];
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [(id)r9 addObserver:self selector:@selector(recordGiftMessage:) name:@"DY778LANativeMessageNotification" object:0];
    goto label_0x277d88;

label_0x277d40: ;
    return;
    r11 = NSNotificationCenter.defaultCenter;
    r12 = [(id)r11 removeObserver:self name:@"DY778LANativeMessageNotification" object:0];
    r13 = [self setRoomGifts:0];
    r14 = [self setRoomRankScores:0];
    r15 = [self setRoomRankClock:0];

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
    r1 = [self contextValid];
    if (!r1) goto label_0x2781d0;
    r2 = [recordGiftMessage userInfo];
    r3 = [(id)r2 objectForKeyedSubscript:@"method"];
    r4 = [recordGiftMessage userInfo];
    r5 = [(id)r4 objectForKeyedSubscript:@"payload"];
    r6 = [(id)r3 isEqual:@"WebcastGiftMessage"];
    if (!r6) goto label_0x277e88;
    r7 = [NSData class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r7, @"WebcastGiftMessage");
    if (!(r8 & 1)) goto label_0x2781c8;
    r9 = [self roomGifts];
    if (!r9) goto label_0x2781c8;
    r10 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", r7, @"WebcastGiftMessage");
    if (!r10) goto label_0x2781c8;
    r11 = [self roomGifts];
    r12 = [(id)r11 consumePayload:r5];
    goto label_0x2781c4;

label_0x277e88: ;
    r13 = [(id)r3 isEqual:@"WebcastRoomRankMessage"];
    if (!r13) goto label_0x2781c8;
    r14 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", @"WebcastRoomRankMessage");
    if (!r14) goto label_0x2781c8;
    r15 = [r11[0xda0] class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r15, @"WebcastRoomRankMessage");
    if (!(r16 & 1)) goto label_0x277f88;
    r17 = [(id)r5 length];
    if (!r17) goto label_0x277f88;
    r18 = [self roomRankClock];
    r19 = [recordGiftMessage userInfo];
    r20 = [(id)r19 objectForKeyedSubscript:@"appSchema"];
    r21 = [(id)r20 boolValue];
    r22 = [self room];
    r23 = hook_or_fn_0x2a5274(r5, r22, &local_0x88, r21);
    if (r23) goto label_0x277f60;
    if (!r21) goto label_0x277f60;
    r24 = [self room];
    r25 = hook_or_fn_0x2a5274(r5, r24, &local_0x88, 0);
    r26 = [(id)r25 count];
    if (!r26) goto label_0x277f8c;
    r27 = [self roomRankClock];
    r28 = [self setRoomRankClock:((r27 hi r18) ? r27 : r18)];
    goto label_0x277f8c;

label_0x277f88: ;

label_0x277f8c: ;
    r29 = [recordGiftMessage userInfo];
    r30 = [(id)r29 objectForKeyedSubscript:@"decodedScores"];
    r31 = [recordGiftMessage userInfo];
    r32 = [(id)r31 objectForKeyedSubscript:@"room"];
    r33 = [0 count];
    if (r33) goto label_0x278034;
    r34 = [NSDictionary class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r34, @"room");
    if (!(r35 & 1)) goto label_0x278034;
    r36 = [(id)r30 count];
    if (!r36) goto label_0x278034;
    r37 = [(id)r32 length];
    if (!r37) goto label_0x278028;
    r38 = [self room];
    r39 = [(id)r32 isEqual:r38];
    if (!r39) goto label_0x278034;
    r40 = [(id)r30 count];
    if (!r40) goto label_0x2781b8;
    r41 = [self roomRankScores];
    if (r41) goto label_0x278070;
    r42 = [NSMutableDictionary new];
    r43 = [self setRoomRankScores:r42];
    r44 = [(id)r30 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r44) goto label_0x2781a8;

label_0x278094: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2780a4;
    r45 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x2780a4: ;
    r46 = [(id)r30 objectForKeyedSubscript:v8[0]];
    r47 = [self roomRankScores];
    r48 = [(id)r47 objectForKeyedSubscript:v8[0]];
    r49 = [(id)r46 objectForKeyedSubscript:@"score"];
    r50 = [(id)r49 length];
    if (r50) goto label_0x27811c;
    r51 = [(id)r46 objectForKeyedSubscript:@"hidden"];
    r52 = [(id)r51 boolValue];
    if (!(r52 & 1)) goto label_0x278150;

label_0x278120: ;
    r53 = [self roomRankScores];
    r54 = [(id)r53 setObject:r46 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r44) goto label_0x278098;
    goto label_0x278198;
    r55 = [(id)r48 objectForKeyedSubscript:@"score"];
    r56 = [(id)r55 length];
    if (!r56) goto label_0x278120;
    goto label_0x27813c;
    r57 = [(id)r30 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r57) goto label_0x278094;

label_0x2781c4: ;
    if ((*stack_chk_guard) != v8) goto label_0x2781e4;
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
    r1 = [self host];
    if (!r1) goto label_0x278298;
    r2 = [self revision];
    if (r2 != g_data_0x88e660) goto label_0x278298;
    r3 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if (!r3) goto label_0x278298;
    r4 = [self owner];
    r5 = hook_or_fn_0x191df0(r4);
    r6 = [(id)r4 isEqual:((r5 == 0) ? @"" : r5)];
    if (!r6) goto label_0x2782ac;
    r7 = [self host];
    r8 = [self room];
    r9 = hook_or_fn_0x302d00(r7, r8, ((r5 == 0) ? @"" : r5));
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
    r1 = [visibilityChanged object];
    r2 = [self host];
    r3 = [(id)r2 viewIfLoaded];
    if (r1 == r3) goto label_0x278318;
    return;

label_0x278318: ;
    r4 = [self host];
    r5 = [self room];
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
    r1 = [self overlay];
    if (r1) goto label_0x2784b0;
    r2 = [self contextValid];
    if (!(r2 & 1)) goto label_0x2784b0;
    r3 = [self host];
    r4 = hook_or_fn_0x2e3630(r3, v30);
    if ((r4 & 1)) goto label_0x278688;
    r5 = hook_or_fn_0x19161c(r3, v30);
    if (!r5) goto label_0x278684;
    r6 = [(id)r5 presentedViewController];
    if (r6) goto label_0x278680;
    r7 = [(id)r5 isBeingDismissed];
    if (r7) goto label_0x278680;
    r8 = [(id)r5 viewIfLoaded];
    r9 = [(id)r8 window];
    r10 = [self host];
    r11 = [(id)r10 viewIfLoaded];
    r12 = [(id)r11 window];
    r13 = [(id)r9 isEqual:r12];
    if (!r13) goto label_0x278684;
    r14 = [self board];
    if (!r14) goto label_0x2784c8;
    r15 = [self board];
    r16 = [self host];
    r17 = [self room];
    r18 = hook_or_fn_0x2771d4(r16, r17, r12);
    r19 = [(id)r15 updateSeed:r18];
    goto label_0x27852c;

label_0x2784b0: ;
    return;

label_0x2784c8: ;
    r20 = [self room];
    r21 = [self host];
    r22 = [self room];
    r23 = hook_or_fn_0x2771d4(r21, r22);
    r24 = [[DY778LABoard alloc] initWithRoom:r20 seed:r23];
    r25 = [self setBoard:r24];
    r26 = [DY778LAPanel new];
    r27 = [(id)r26 setEntry:self];
    r28 = [self setPanel:r26];
    r29 = [[DY778LAOverlay alloc] initWithPage:r26];
    r30 = [self setOverlay:r29];
    *(v29 - 0x58) = /* weak */ self;
    *&local_0x60 = /* weak */ r26;
    r31 = [(id)r29 setWillClose:&local_0x38];
    r32 = [(id)r29 setDidClose:&local_0x8];
    r33 = [self host];
    r34 = hook_or_fn_0x2e3308(r29, r33, &local_0x8, r23);
    r35 = [self button];
    r36 = [(id)r35 setHidden:1];
    r37 = [(id)r29 showFromController:r5];
    if (!r37) goto label_0x27862c;
    r38 = [(id)r26 beginVisibleWork];
    goto label_0x278668;
    r39 = [(id)r29 closeAnimated:0];
    r40 = [self setOverlay:0];
    r41 = [self setPanel:0];
    r42 = [self button];
    r43 = [(id)r42 setHidden:0];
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

// [0x2787d4..0x278820]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
