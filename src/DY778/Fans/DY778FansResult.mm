// ============================================================================
//  DY778FansResult.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansResult : NSObject
//  Layout    : Binary Class @ 0x884468 | Instance Size: 120 bytes
//  Members   : 14 ivars, 14 properties, 34 methods, 52 helper/hook funcs
//  Pref Keys : DYInsCommentMediaCleanBottomBar
//  Class Refs: AWECommentABTestSettings, AWECommentMediaFeedImageCell, AWECommentMediaFeedViewController, DY778FansLibraryEditor, NSArray, NSCharacterSet, NSDate, NSDateFormatter (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x23cc10..0x23cc34]
DYVal hook_or_fn_0x23cc10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) nextBatch:arg0[0x28]];
    return *(arg0 + 0x20);
}

// [0x23cc34..0x23cc58]
DYVal hook_or_fn_0x23cc34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) pause];
    return *(arg0 + 0x20);
}

// [0x23cc58..0x23cd44] // Refs: NSString
DYVal hook_or_fn_0x23cc58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x28) generation];
    if (arg0[0x30] != r1) goto label_0x23cd30;
    r2 = [(id)*(arg0 + 0x28) current];
    if (!r2) goto label_0x23cd28;
    r3 = [(id)*(arg0 + 0x28) progressToken];
    r4 = [arg0[0x20] count];
    r5 = [NSString stringWithFormat:@"添加中 0/%lu"];
    r6 = hook_or_fn_0x192958(@"fans-library", r3, r5, &local_0x8);
    r7 = [(id)*(arg0 + 0x28) nextBatch:arg0[0x30]];

label_0x23cd28: ;
    return v0;

label_0x23cd30: ;
    return *(arg0 + 0x28);
    r8 = __Unwind_Resume(*(arg0 + 0x28));
    return (DYVal)DYVal();
}

// [0x23cd44..0x23cd68]
DYVal hook_or_fn_0x23cd44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) pause];
    return *(arg0 + 0x20);
}

// [0x23cd68..0x23cdb4]
DYVal hook_or_fn_0x23cd68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (arg0[0x28] != r1) goto label_0x23cda0;
    r2 = [(id)*(arg0 + 0x20) current];
    goto label_0x23cda4;

label_0x23cda0: ;
    return 0;

label_0x23cda4: ;
    return (DYVal)DYVal();
}

// [0x23cdb4..0x23cfe8] // Refs: NSDictionary
DYVal hook_or_fn_0x23cdb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x20, local_0x50, local_0x90;
    DYVal stack_chk_guard, v30, v8;
    if (!*(arg0 + 0x28)) goto label_0x23cfc8;
    r1 = [(id)*(arg0 + 0x28) generation];
    if (arg0[0x30] != r1) goto label_0x23cfc8;
    r2 = [(id)*(arg0 + 0x28) index];
    if (r2 != arg0[0x38]) goto label_0x23cfc8;
    r3 = [(id)*(arg0 + 0x28) current];
    if (!r3) goto label_0x23cfc8;
    r4 = [(id)*(arg0 + 0x28) busyKind];
    r5 = [(id)r4 isEqual:@"profiles"];
    if (!r5) goto label_0x23cfc8;
    r6 = hook_or_fn_0x30da50(arg2, arg1, @"profiles", v30);
    if (!r6) goto label_0x23ce64;
    r7 = [(id)*(arg0 + 0x28) stop];
    r8 = [(id)*(arg0 + 0x28) setStatus:((r6 == 0x1ad) ? @"请求频繁已暂停" : @"更新已暂停")];
    r9 = [(id)*(arg0 + 0x28) updateStatus];
    goto label_0x23cfc8;
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r10, ((r6 == 0x1ad) ? @"请求频繁已暂停" : @"更新已暂停"), v30);
    if (arg2) goto label_0x23cf70;
    if (!(r11 & 1)) goto label_0x23cf70;
    r12 = [(id)arg1 mutableCopy];
    r13 = [(id)*(arg0 + 0x28) draft];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r14) goto label_0x23cf60;

label_0x23ceac: ;

label_0x23ceb0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x23cec0;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x23cec0: ;
    r16 = [v8[0] objectForKeyedSubscript:@"id"];
    r17 = [arg0[0x20] objectForKeyedSubscript:@"id"];
    r18 = [(id)r16 isEqual:r17];
    if (r18) goto label_0x23cf30;
    if ((0 + 1) < r14) goto label_0x23ceb0;
    r19 = [(id)r13 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r19) goto label_0x23ceac;
    goto label_0x23cf60;

label_0x23cf30: ;
    r20 = [v8[0] objectForKeyedSubscript:@"enabled"];
    r21 = [(id)r12 setObject:((r20 == 0) ? kCFBooleanTrue : r20) forKeyedSubscript:@"enabled"];
    r22 = [(id)*(arg0 + 0x28) replaceEntry:r12];
    r23 = [(id)*(arg0 + 0x28) index];
    r24 = [(id)*(arg0 + 0x28) setIndex:(r23 + 1)];
    r25 = DY_SDK_CALL(dispatch_time, 0, 0x35a4e900, (r23 + 1), @"enabled");
    r26 = DY_SDK_CALL(dispatch_after, r25, dispatch_main_q, &local_0x20, @"enabled");
    if ((*stack_chk_guard) != arg0[0x30]) goto label_0x23cfe4;
    return arg1;

label_0x23cfe4: ;

label_0x23ce64: ;
label_0x23cf60: ;
label_0x23cf70: ;
label_0x23cfc8: ;
    return (DYVal)DYVal();
}

// [0x23cfe8..0x23d00c]
DYVal hook_or_fn_0x23cfe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) nextProfile:arg0[0x28]];
    return *(arg0 + 0x20);
}

// [0x23d00c..0x23d038]
DYVal hook_or_fn_0x23d00c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) beginBatch:arg1];
    return *(arg0 + 0x20);
}

// [0x23d038..0x23d0c8] // Refs: NSNumber
DYVal hook_or_fn_0x23d038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x28) current];
    if (!r1) goto label_0x23d0c0;
    r2 = [arg0[0x20] mutableCopy];
    r3 = [NSNumber numberWithInt:arg2];
    r4 = [(id)r2 setObject:r3 forKeyedSubscript:@"enabled"];
    r5 = [(id)*(arg0 + 0x28) setDirty:1];
    r6 = [(id)*(arg0 + 0x28) replaceEntry:r2];
    return r2;

label_0x23d0c0: ;
    return v0;
}

// [0x23d0c8..0x23d0ec]
DYVal hook_or_fn_0x23d0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) removeEntry:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x23d0ec..0x23d13c]
DYVal hook_or_fn_0x23d0ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"id"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"id"];
    r3 = [(id)r1 isEqual:r2];
    return r3;
}

// [0x23d13c..0x23d18c]
DYVal hook_or_fn_0x23d13c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"id"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"id"];
    r3 = [(id)r1 isEqual:r2];
    return r3;
}

// [0x23d18c..0x23d1dc]
DYVal hook_or_fn_0x23d18c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"id"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"id"];
    r3 = [(id)r1 isEqual:r2];
    return r3;
}

// [0x23d1dc..0x23d264] // Refs: NSArray, NSIndexPath
DYVal hook_or_fn_0x23d1dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [arg0[0x20] tableView];
    r2 = [NSIndexPath indexPathForRow:1 inSection:0];
    r3 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r4 = [(id)r1 reloadRowsAtIndexPaths:r3 withRowAnimation:5];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x23d260;
    return r1;

label_0x23d260: ;
    return (DYVal)DYVal();
}

// [0x23d264..0x23d290]
DYVal hook_or_fn_0x23d264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] tableView];
    r2 = [(id)r1 reloadData];
    return r1;
}

// [0x23d290..0x23d2ac] // Refs: DY778FansLibraryEditor
DYVal hook_or_fn_0x23d290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [DY778FansLibraryEditor new];
    return r1;
}

// [0x23e174..0x23e224] // Refs: NSDictionary
DYVal hook_or_fn_0x23e174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x23e1bc;
    r3 = hook_or_fn_0x2465d8(arg0, @"data", arg2, arg3);
    goto label_0x23e20c;

label_0x23e1bc: ;
    r4 = hook_or_fn_0x2465d8(arg0, @"hasData_p");
    if (!r4) goto label_0x23e20c;
    r5 = [(id)r4 boolValue];
    if (!(r5 & 1)) goto label_0x23e208;
    r6 = hook_or_fn_0x2465d8(arg0, @"data_p");
    goto label_0x23e210;

label_0x23e208: ;
    return 0;

label_0x23e20c: ;
label_0x23e210: ;
    return (DYVal)DYVal();
}

// [0x23e224..0x23e2a8]
DYVal hook_or_fn_0x23e224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg2 length];
    if (!r1) goto label_0x23e274;
    r2 = hook_or_fn_0x2465d8(arg0, arg2, arg2, arg3);
    if (!r2) goto label_0x23e278;
    r3 = [(id)r2 boolValue];
    if (r3) goto label_0x23e278;
    goto label_0x23e28c;

label_0x23e274: ;
    r4 = hook_or_fn_0x2466bc(arg0, arg1);
    return r4;

label_0x23e278: ;
label_0x23e28c: ;
    return (DYVal)DYVal();
}

// [0x23e2a8..0x23ea8c] // Refs: NSArray, NSDictionary, NSJSONSerialization, NSMutableArray
DYVal hook_or_fn_0x23e2a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82;
    DYVal local_0x100, local_0x140, local_0x180, local_0x200, local_0x280, local_0x2c0, local_0x300, local_0x380, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x23e338;
    r1 = hook_or_fn_0x2466bc(arg0, @[@"user", @"user_info", @"userInfo"], arg2, arg3);
    if (!r1) goto label_0x23e2f4;

label_0x23e2f4: ;
    r2 = hook_or_fn_0x2466bc(r1, @[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"]);
    r3 = hook_or_fn_0x246b88(r2, @[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"]);
    r4 = [(id)r3 isEqual:@"111111"];
    if (!(r4 & 1)) goto label_0x23e340;
    goto label_0x23e4ec;

label_0x23e338: ;
    goto label_0x23e4f4;
    r5 = [@[@"uid", @"userID", @"id_str", @"idStr", @"id_p", @"id"] countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x23e3dc;

label_0x23e370: ;

label_0x23e374: ;
    if ((*v8) == (*v8)) goto label_0x23e384;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"uid", @"userID", @"id_str", @"idStr", @"id_p", @"id"]);

label_0x23e384: ;
    r7 = hook_or_fn_0x2465d8(r1, v8[0]);
    r8 = hook_or_fn_0x246b88(r7, v8[0]);
    r9 = hook_or_fn_0x246c80(r8, v8[0]);
    if ((r9 & 1)) goto label_0x23e3e4;
    if ((0 + 1) < r5) goto label_0x23e374;
    r10 = [@[@"uid", @"userID", @"id_str", @"idStr", @"id_p", @"id"] countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x23e370;
    goto label_0x23e3e4;

label_0x23e3dc: ;
    r11 = [@[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"] countByEnumeratingWithState:&local_0x100 objects:&local_0x380 count:16];
    if (!r11) goto label_0x23e480;

label_0x23e414: ;

label_0x23e418: ;
    if ((*v8) == (*v8)) goto label_0x23e428;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"]);

label_0x23e428: ;
    r13 = hook_or_fn_0x2465d8(r1, v8[0]);
    r14 = hook_or_fn_0x246b88(r13, v8[0]);
    r15 = hook_or_fn_0x246ce8(r14, v8[0]);
    if ((r15 & 1)) goto label_0x23e488;
    if ((0 + 1) < r11) goto label_0x23e418;
    r16 = [@[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"] countByEnumeratingWithState:&local_0x100 objects:&local_0x380 count:16];
    if (r16) goto label_0x23e414;
    goto label_0x23e488;

label_0x23e480: ;
    r17 = [@"" length];
    if (r17) goto label_0x23e49c;
    r18 = [@"" length];
    if (!r18) goto label_0x23e4e0;

label_0x23e49c: ;
    r19 = [@"" isEqual:@"111111"];
    if ((r19 & 1)) goto label_0x23e4e0;
    r20 = [@"" isEqual:@"111111"];
    if ((r20 & 1)) goto label_0x23e4e0;
    r21 = hook_or_fn_0x2465d8(r1, @"is_anonymous", @"111111");
    r22 = [(id)r21 boolValue];
    if (!(r22 & 1)) goto label_0x23e50c;

label_0x23e4e0: ;
    if ((*stack_chk_guard) != v8) goto label_0x23ea88;
    return 0;
    r23 = [@[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"display_id", @"customID", @"short_id", @"shortID", @"shortId"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x300 count:16];
    if (!r23) goto label_0x23e5e0;

label_0x23e544: ;

label_0x23e548: ;
    if ((*v8) == (*v8)) goto label_0x23e558;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"display_id", @"customID", @"short_id", @"shortID", @"shortId"]);

label_0x23e558: ;
    r25 = hook_or_fn_0x2465d8(r1, v8[0]);
    r26 = hook_or_fn_0x246b88(r25, v8[0]);
    r27 = hook_or_fn_0x23ec40(r26, v8[0]);
    r28 = [(id)r27 length];
    if (!r28) goto label_0x23e5ac;
    r29 = [(id)r27 isEqual:@"0"];
    if (!r29) goto label_0x23e5d4;
    if ((0 + 1) < r23) goto label_0x23e548;
    r30 = [@[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"display_id", @"customID", @"short_id", @"shortID", @"shortId"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x300 count:16];
    if (r30) goto label_0x23e544;

label_0x23e5d4: ;
    goto label_0x23e5e8;

label_0x23e5e0: ;
    r31 = [@"" length];
    if (!r31) goto label_0x23e5f8;
    goto label_0x23e664;

label_0x23e5f8: ;
    r32 = hook_or_fn_0x24683c(r1, @"uniqueIDForShow", NSArray0__struct);
    r33 = hook_or_fn_0x246b88(r32, @"uniqueIDForShow", NSArray0__struct);
    r34 = hook_or_fn_0x23ec40(r33, @"uniqueIDForShow", NSArray0__struct);
    r35 = [(id)r34 length];
    if (!r35) goto label_0x23e65c;
    r36 = [(id)r34 isEqual:@"0"];
    if ((r36 & 1)) goto label_0x23e65c;

label_0x23e65c: ;

label_0x23e664: ;
    r37 = hook_or_fn_0x2466bc(r1, @[@"avatarURL", @"avatar_medium", @"avatarMedium", @"avatar_thumb", @"avatarThumb"]);
    r38 = hook_or_fn_0x23ec94(r37, @[@"avatarURL", @"avatar_medium", @"avatarMedium", @"avatar_thumb", @"avatarThumb"]);
    r39 = hook_or_fn_0x2466bc(r1, @[@"roomID", @"room_id", @"roomId"]);
    r40 = hook_or_fn_0x246b88(r39, @[@"roomID", @"room_id", @"roomId"]);
    r41 = hook_or_fn_0x246c80(r40, @[@"roomID", @"room_id", @"roomId"]);
    if ((r41 & 1)) goto label_0x23e77c;
    r42 = hook_or_fn_0x2466bc(r1, @[@"roomDict", @"room_data", @"roomData", @"roomDataInfo"]);
    r43 = [NSString class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x23e748;
    r45 = [(id)r42 length];
    if (v8) goto label_0x23e748;
    r46 = [(id)r42 dataUsingEncoding:4];
    r47 = [NSJSONSerialization JSONObjectWithData:r46 options:0 error:0];

label_0x23e748: ;
    r48 = hook_or_fn_0x2466bc(r47, @[@"id_str", @"id", @"id_p", @"room_id", @"roomID"]);
    r49 = hook_or_fn_0x246b88(r48, @[@"id_str", @"id", @"id_p", @"room_id", @"roomID"]);

label_0x23e77c: ;
    r50 = hook_or_fn_0x2466bc(r1, @[@"name", @"nickname", @"nickName"]);
    r51 = hook_or_fn_0x246b88(r50, @[@"name", @"nickname", @"nickName"]);
    r52 = hook_or_fn_0x246c80(r49, @[@"name", @"nickname", @"nickName"]);
    r53 = hook_or_fn_0x2466bc(r1, @[@"signature", @"bio"]);
    r54 = hook_or_fn_0x246b88(r53, @[@"signature", @"bio"]);
    r55 = hook_or_fn_0x2466bc(r1, @[@"ip_location", @"ipLocation"]);
    r56 = hook_or_fn_0x246b88(r55, @[@"ip_location", @"ipLocation"]);
    r57 = [NSDictionary dictionaryWithObjects:&local_0x2c0 forKeys:&local_0x280 count:8];
    r58 = [(id)r57 mutableCopy];
    r59 = hook_or_fn_0x2465d8(r1, @"lookupHandles", &local_0x2c0, &local_0x280);
    r60 = [NSArray class];
    r61 = DY_SDK_CALL(objc_opt_isKindOfClass, r59, r60, &local_0x2c0, &local_0x280);
    if (!(r61 & 1)) goto label_0x23e9d0;
    r62 = [(id)r59 count];
    if (r62 hi 16) goto label_0x23e9d0;
    r63 = [NSMutableArray array];
    r64 = [(id)r59 countByEnumeratingWithState:&local_0x80 objects:&local_0x200 count:16];
    if (!r64) goto label_0x23e9a4;

label_0x23e944: ;

label_0x23e948: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x23e958;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x23e958: ;
    r66 = [NSString class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r66);
    if (!(r67 & 1)) goto label_0x23e98c;
    r68 = [v8[0] UTF8String];
    r69 = [v8[0] lengthOfBytesUsingEncoding:4];
    r70 = hook_or_fn_0x24106c(r68, r69, 4);
    if (!r70) goto label_0x23e98c;
    r71 = [(id)r63 addObject:v8[0]];
    if ((0 + 1) < r64) goto label_0x23e948;
    r72 = [(id)r59 countByEnumeratingWithState:&local_0x80 objects:&local_0x200 count:16];
    if (r72) goto label_0x23e944;
    r73 = [(id)r63 count];
    if (!r73) goto label_0x23e9cc;
    r74 = [(id)r63 copy];
    r75 = [(id)r58 setObject:r74 forKeyedSubscript:@"lookupHandles"];
    r76 = [@{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]} countByEnumeratingWithState:&local_0x40 objects:&local_0x180 count:16];
    if (!r76) goto label_0x23ea70;

label_0x23e9f8: ;
    if ((*v8) == (*v8)) goto label_0x23ea08;
    r77 = DY_SDK_CALL(objc_enumerationMutation, @{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]});

label_0x23ea08: ;
    r78 = [@{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]} objectForKeyedSubscript:v8[0]];
    r79 = hook_or_fn_0x2466bc(r1, r78, v8[0]);
    r80 = hook_or_fn_0x246c08(r79, r78, v8[0]);
    if (!r80) goto label_0x23ea54;
    r81 = [(id)r58 setObject:r80 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r76) goto label_0x23e9fc;
    r82 = [@{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]} countByEnumeratingWithState:&local_0x40 objects:&local_0x180 count:16];
    if (r82) goto label_0x23e9f8;
    goto label_0x23e4e4;

label_0x23ea88: ;

label_0x23e340: ;
label_0x23e3e4: ;
label_0x23e488: ;
label_0x23e4e4: ;
label_0x23e4ec: ;
label_0x23e4f4: ;
label_0x23e50c: ;
label_0x23e5ac: ;
label_0x23e5e8: ;
label_0x23e98c: ;
label_0x23e9a4: ;
label_0x23e9cc: ;
label_0x23e9d0: ;
label_0x23e9fc: ;
label_0x23ea54: ;
label_0x23ea70: ;
    return (DYVal)DYVal();
}

// [0x23ea8c..0x23ec40]
DYVal hook_or_fn_0x23ea8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    if (!arg0) goto label_0x23eb10;
    if (!arg1) goto label_0x23eb10;
    r1 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r2 = [(id)r1 isEqual:@"111111"];
    if (!(r2 & 1)) goto label_0x23eae0;
    goto label_0x23eb10;

label_0x23eae0: ;
    r3 = [(id)arg1 objectForKeyedSubscript:@"secUID"];
    r4 = [(id)r3 isEqual:@"111111"];
    if (!(r4 & 1)) goto label_0x23eb24;

label_0x23eb0c: ;
    return arg0;
    r5 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r6 = hook_or_fn_0x246c80(r5, @"uid");
    if (!r6) goto label_0x23eb60;
    r7 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r8 = hook_or_fn_0x246c80(r7, @"uid");
    goto label_0x23eb64;

label_0x23eb60: ;
    r9 = [(id)arg0 objectForKeyedSubscript:@"secUID"];
    r10 = hook_or_fn_0x246ce8(r9, @"secUID");
    if (!r10) goto label_0x23ebbc;
    r11 = [(id)arg1 objectForKeyedSubscript:@"secUID"];
    r12 = hook_or_fn_0x246ce8(r11, @"secUID");
    if ((0 & 1)) goto label_0x23ebcc;
    if (!r12) goto label_0x23eb0c;
    goto label_0x23ec0c;
    if (!0) goto label_0x23eb10;

label_0x23ebcc: ;
    r13 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r14 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r15 = [(id)r13 isEqual:r14];
    if (!r15) goto label_0x23eb10;
    if (!(0 & 1)) goto label_0x23eb10;

label_0x23ec0c: ;
    r16 = [(id)arg0 objectForKeyedSubscript:@"secUID"];
    r17 = [(id)arg1 objectForKeyedSubscript:@"secUID"];
    r18 = [(id)r16 isEqual:r17];
    goto label_0x23ead8;

label_0x23ead8: ;
label_0x23eb10: ;
label_0x23eb24: ;
label_0x23eb64: ;
label_0x23ebbc: ;
    return (DYVal)DYVal();
}

// [0x23ec40..0x23ec94] // Refs: NSCharacterSet
DYVal hook_or_fn_0x23ec40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg0 stringByTrimmingCharactersInSet:r1];
    return r2;
}

// [0x23ec94..0x23ee5c] // Refs: NSArray, NSString, NSURL
DYVal hook_or_fn_0x23ec94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSURL class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x23ecd8;
    r3 = [(id)arg0 absoluteString];

label_0x23ecd8: ;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x23ed5c;
    r6 = [NSURL URLWithString:r3];
    r7 = [(id)r6 scheme];
    r8 = [(id)r7 lowercaseString];
    r9 = [(id)r8 isEqual:@"https"];
    if (!r9) goto label_0x23ed7c;
    r10 = [(id)r6 host];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x23ed50;
    r12 = [(id)r3 length];
    goto label_0x23ed80;

label_0x23ed5c: ;
    r13 = [NSArray class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r13);
    if (!(r14 & 1)) goto label_0x23ed8c;
    goto label_0x23eda8;
    goto label_0x23ee38;

label_0x23ed8c: ;
    r15 = hook_or_fn_0x2466bc(r3, @[@"url_list", @"urlListArray", @"originURLList", @"URLList", @"urlList"]);

label_0x23eda8: ;
    r16 = [(id)g_data_0x753b30 class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x23ee28;
    r18 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r18) goto label_0x23ee30;

label_0x23edd0: ;
    if ((*v8) == (*v8)) goto label_0x23ede0;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r20 = [r8[0xb88] class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r20);
    if (!(r21 & 1)) goto label_0x23ee0c;
    r22 = hook_or_fn_0x23ec94((*v8)[0], r20);
    r23 = [(id)r22 length];
    if (r23) goto label_0x23ee34;
    if ((0 + 1) < r18) goto label_0x23edd4;
    r24 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r24) goto label_0x23edd0;
    goto label_0x23ee34;
    goto label_0x23ee3c;

label_0x23ee34: ;

label_0x23ee38: ;
    if ((*stack_chk_guard) != v8) goto label_0x23ee58;
    return @"";

label_0x23ee58: ;

label_0x23ed50: ;
label_0x23ed7c: ;
label_0x23ed80: ;
label_0x23edd4: ;
label_0x23ede0: ;
label_0x23ee0c: ;
label_0x23ee28: ;
label_0x23ee30: ;
label_0x23ee3c: ;
    return (DYVal)DYVal();
}

// [0x23ee5c..0x23ef80] // Refs: NSDictionary
DYVal hook_or_fn_0x23ee5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v8;
    r1 = hook_or_fn_0x246c08(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x246c08(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x23eee0;
    if (!r2) goto label_0x23eee0;
    r3 = [(id)r2 longLongValue];
    r4 = [(id)r1 longLongValue];
    if (r3 <= r4) goto label_0x23eee0;
    goto label_0x23ef44;
    r5 = [(id)r1 longLongValue];
    if (r5 < 1) goto label_0x23eef8;
    if (!r2) goto label_0x23ef28;
    r6 = [(id)r2 longLongValue];
    if (!r6) goto label_0x23ef28;

label_0x23eef8: ;
    if (r1) goto label_0x23ef20;
    r7 = [(id)r2 longLongValue];
    if (r7 < 1) goto label_0x23ef20;
    goto label_0x23ef40;
    goto label_0x23ef54;

label_0x23ef28: ;

label_0x23ef40: ;

label_0x23ef44: ;
    r8 = [(id)v0 dictionaryWithObjects:v2 forKeys:v3 count:v4];
    if ((*stack_chk_guard) != v8) goto label_0x23ef7c;
    return r8;

label_0x23ef7c: ;

label_0x23eee0: ;
label_0x23ef20: ;
label_0x23ef54: ;
    return (DYVal)DYVal();
}

// [0x23ef80..0x23efbc]
DYVal hook_or_fn_0x23ef80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg2) goto label_0x23efa0;
    r1 = [arg0[0x20] addObject:arg2];
    r2 = [arg0[0x20] count];
    if (r2 < 0x12c) goto label_0x23efb0;
    *arg3 = 1;

label_0x23efb0: ;
    return arg2;

label_0x23efa0: ;
    return (DYVal)DYVal();
}

// [0x23efbc..0x23f094]
DYVal hook_or_fn_0x23efbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"name", @"handle", @"uid", @"secUID"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r1) goto label_0x23f070;

label_0x23effc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x23f00c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"name", @"handle", @"uid", @"secUID"]);
    r3 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    r4 = hook_or_fn_0x246b88(r3, (*v8)[0]);
    r5 = [(id)r4 length];
    if (r5) goto label_0x23f058;
    if ((0 + 1) < r1) goto label_0x23f000;
    r6 = [@[@"name", @"handle", @"uid", @"secUID"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r6) goto label_0x23effc;
    goto label_0x23f078;
    r7 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    goto label_0x23f078;

label_0x23f070: ;
    if ((*stack_chk_guard) != v8) goto label_0x23f090;
    return @"用户";

label_0x23f090: ;

label_0x23f000: ;
label_0x23f00c: ;
label_0x23f058: ;
label_0x23f078: ;
    return (DYVal)DYVal();
}

// [0x23f094..0x23f178] // GlobalBlock struct @ 0x744170 | Refs: NSNumber
DYVal __global_block_invoke_0x23f094(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg2 objectForKeyedSubscript:@"level"];
    r2 = [(id)r1 integerValue];
    r3 = [NSNumber numberWithInteger:r2];
    r4 = [(id)arg1 objectForKeyedSubscript:@"level"];
    r5 = [(id)r4 integerValue];
    r6 = [NSNumber numberWithInteger:r5];
    r7 = [(id)r3 compare:r6];
    if (r7) goto label_0x23f164;
    r8 = [(id)arg1 objectForKeyedSubscript:@"clubName"];
    r9 = [(id)arg2 objectForKeyedSubscript:@"clubName"];
    r10 = [(id)r8 compare:r9];
    return r10;

label_0x23f164: ;
    return (DYVal)DYVal();
}

// [0x23fcac..0x23fdd8] // Refs: NSString
DYVal hook_or_fn_0x23fcac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x23ee5c(arg0, arg1, v30, arg3);
    r2 = [(id)r1 count];
    if (!r2) goto label_0x23fd24;
    r3 = [(id)r1 objectForKeyedSubscript:@"minimum"];
    if (!r3) goto label_0x23fd30;
    r4 = [(id)r1 objectForKeyedSubscript:@"minimum"];
    r5 = hook_or_fn_0x23fee8(r4, arg1, @"minimum", arg3);
    goto label_0x23fd38;

label_0x23fd24: ;
    goto label_0x23fdc8;

label_0x23fd30: ;
    r6 = [(id)r1 objectForKeyedSubscript:@"maximum"];
    if (!r6) goto label_0x23fd80;
    r7 = [(id)r1 objectForKeyedSubscript:@"maximum"];
    r8 = hook_or_fn_0x23fee8(r7, @"maximum");
    goto label_0x23fd88;

label_0x23fd80: ;

label_0x23fd88: ;
    r9 = [@"等级钻石区间暂未返回\n非实际消费金额" stringWithFormat:@"等级钻石区间\n下限：%@\n上限：%@\n非实际消费金额"];
    if (!r6) goto label_0x23fdb4;
    if (!r3) goto label_0x23fdc4;
    return r9;

label_0x23fd38: ;
label_0x23fdb4: ;
label_0x23fdc4: ;
label_0x23fdc8: ;
    return (DYVal)DYVal();
}

// [0x23fdd8..0x23fee8] // GlobalBlock struct @ 0x744190 | Refs: NSNumber
DYVal __global_block_invoke_0x23fdd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [(id)arg2 objectForKeyedSubscript:@"clubLevel"];
    r2 = [(id)r1 integerValue];
    r3 = [NSNumber numberWithInteger:r2];
    r4 = [(id)arg1 objectForKeyedSubscript:@"clubLevel"];
    r5 = [(id)r4 integerValue];
    r6 = [NSNumber numberWithInteger:r5];
    r7 = [(id)r3 compare:r6];
    if (r7) goto label_0x23fed4;
    r8 = [(id)arg1 objectForKeyedSubscript:@"id"];
    r9 = hook_or_fn_0x246b88(r8, arg1, @"id", arg3);
    r10 = [(id)arg2 objectForKeyedSubscript:@"id"];
    r11 = hook_or_fn_0x246b88(r10, arg1, @"id", arg3);
    r12 = [(id)r9 compare:r11];
    return r12;

label_0x23fed4: ;
    return (DYVal)DYVal();
}

// [0x23fee8..0x23ff64]
DYVal hook_or_fn_0x23fee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = [(id)arg0 stringValue];
    r2 = [(id)r1 mutableCopy];
    r3 = [(id)r2 length];

label_0x23ff24: ;
    if (cond <= 0) goto label_0x23ff38;
    r4 = [(id)r2 insertString:@"," atIndex:(r3 - 3)];
    goto label_0x23ff24;

label_0x23ff38: ;
    r5 = [(id)r2 stringByAppendingString:@" 钻石"];
    return r5;
}

// [0x23ff64..0x240114]
DYVal hook_or_fn_0x23ff64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 scheme];
    r2 = [(id)r1 lowercaseString];
    r3 = [(id)r2 isEqual:@"https"];
    if (!r3) goto label_0x23ffe0;
    r4 = [(id)arg0 user];
    r5 = [(id)r4 length];
    if (r5) goto label_0x23ffdc;
    r6 = [(id)arg0 password];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x240004;

label_0x23ffe8: ;
    if ((*stack_chk_guard) != v8) goto label_0x240110;
    return 0;

label_0x240004: ;
    r8 = [(id)arg0 port];
    if (!r8) goto label_0x240050;
    r9 = [(id)arg0 port];
    r10 = [(id)r9 integerValue];
    if (r10 != 0x1bb) goto label_0x23ffe8;
    goto label_0x240060;

label_0x240060: ;
    r11 = [(id)arg0 host];
    r12 = [(id)r11 lowercaseString];
    r13 = [@[@"douyin.com", @"iesdouyin.com", @"amemv.com"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r13) goto label_0x2400fc;

label_0x2400ac: ;
    if ((*v8) == (*v8)) goto label_0x2400bc;
    r14 = DY_SDK_CALL(objc_enumerationMutation, @[@"douyin.com", @"iesdouyin.com", @"amemv.com"]);
    r15 = [(id)r12 isEqual:(*v8)[0]];
    if ((r15 & 1)) goto label_0x240104;
    r16 = [@"." stringByAppendingString:(*v8)[0]];
    r17 = [(id)r12 hasSuffix:r16];
    if ((r17 & 1)) goto label_0x240104;
    if ((0 + 1) < r13) goto label_0x2400b0;
    r18 = [@[@"douyin.com", @"iesdouyin.com", @"amemv.com"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r18) goto label_0x2400ac;

label_0x2400fc: ;
    goto label_0x240108;

label_0x240104: ;
    goto label_0x23ffec;

label_0x240110: ;

label_0x23ffdc: ;
label_0x23ffe0: ;
label_0x23ffec: ;
label_0x240050: ;
label_0x2400b0: ;
label_0x2400bc: ;
label_0x240108: ;
    return (DYVal)DYVal();
}

// [0x240114..0x240a58] // Refs: NSCharacterSet, NSDictionary, NSMutableDictionary, NSRegularExpression
DYVal hook_or_fn_0x240114(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal local_0x100, local_0x110, local_0x140, local_0x1c0, local_0x200, local_0x2a0, local_0x2b0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v8;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x240158;
    r3 = hook_or_fn_0x23ec40(arg0, r1, arg2, v30);
    goto label_0x240160;

label_0x240158: ;
    r4 = [@"" length];
    if (!r4) goto label_0x240174;
    r5 = [@"" length];
    if (r5 ls 0x2000) goto label_0x2401a0;

label_0x240174: ;
    if (!arg2) goto label_0x240a10;

label_0x240180: ;
    r6 = hook_or_fn_0x246dd8(400);
    *arg2 = r6;
    goto label_0x240a14;

label_0x2401a0: ;
    if (arg1 == 2) goto label_0x2401e0;
    r7 = [@"" lowercaseString];
    r8 = [(id)r7 hasPrefix:@"uid:"];
    if (!r8) goto label_0x240290;

label_0x2401e0: ;
    r9 = [@"" lowercaseString];
    r10 = [(id)r9 hasPrefix:@"uid:"];
    if (!(r10 & 1)) goto label_0x240220;
    r11 = [@"" substringFromIndex:4];
    r12 = hook_or_fn_0x23ec40(r11, 4);
    goto label_0x240228;
    r13 = hook_or_fn_0x246c80(@"", 4);
    if (!r13) goto label_0x240264;
    r14 = [NSDictionary dictionaryWithObjects:&local_0x110 forKeys:&local_0x100 count:2];
    goto label_0x240318;

label_0x240264: ;
    if (!arg2) goto label_0x240314;
    r15 = hook_or_fn_0x246dd8(400, @"UID 应为纯数字；主页显示的抖音号请使用“抖音号”模式。");
    *arg2 = r15;
    goto label_0x240318;

label_0x240290: ;
    r16 = [@"" lowercaseString];
    r17 = [(id)r16 hasPrefix:@"sec_uid:"];
    if (!r17) goto label_0x2402e8;
    r18 = [@"" substringFromIndex:8];
    r19 = hook_or_fn_0x23ec40(r18, 8);

label_0x2402e8: ;
    r20 = hook_or_fn_0x246ce8(r19);
    if (!r20) goto label_0x240320;
    goto label_0x2409e8;

label_0x240314: ;
    goto label_0x240a14;

label_0x240320: ;
    if (@"" == 1) goto label_0x24093c;
    r21 = [NSRegularExpression regularExpressionWithPattern:@"https?://[^\\s<>\\\"，。]+" options:1 error:0];
    r22 = [(id)r19 length];
    r23 = [(id)r21 firstMatchInString:r19 options:0 range:0];
    if (!r23) goto label_0x2406e8;
    r24 = [(id)r23 range];
    r25 = [(id)r19 substringWithRange:r24];
    r26 = [NSCharacterSet characterSetWithCharactersInString:@".,;!?)）】〕}]"];
    r27 = [(id)r25 stringByTrimmingCharactersInSet:r26];
    r28 = [NSURLComponents componentsWithString:r27];
    r29 = [(id)r28 scheme];
    r30 = [(id)r29 lowercaseString];
    r31 = [(id)r30 isEqual:@"http"];
    if (!r31) goto label_0x24042c;
    r32 = [(id)r28 setScheme:@"https"];

label_0x24042c: ;
    r33 = [(id)r28 URL];
    r34 = hook_or_fn_0x23ff64(r33);
    if (!r34) goto label_0x2406ec;
    r35 = [(id)r28 URL];
    r36 = [NSURLComponents componentsWithURL:r35 resolvingAgainstBaseURL:0];
    r37 = [NSMutableDictionary dictionary];
    r38 = [(id)r36 queryItems];
    r39 = [(id)r38 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r39) goto label_0x24054c;

label_0x2404d0: ;

label_0x2404d4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2404e4;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x2404e4: ;
    r41 = [v8[0] value];
    r42 = [(id)r41 length];
    if (!r42) goto label_0x240534;
    r43 = [v8[0] value];
    r44 = [v8[0] name];
    r45 = [(id)r37 setObject:r43 forKeyedSubscript:r44];
    if ((0 + 1) < r39) goto label_0x2404d4;
    r46 = [(id)r38 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r46) goto label_0x2404d0;
    r47 = [(id)r36 path];
    r48 = [(id)r47 componentsSeparatedByString:@"/"];

label_0x240584: ;
    r49 = [(id)r48 count];
    if ((0 + 1) >= r49) goto label_0x240718;
    r50 = [(id)r48 objectAtIndexedSubscript:0];
    r51 = [(id)r48 objectAtIndexedSubscript:(0 + 1)];
    r52 = [(id)r50 isEqual:@"video"];
    if ((r52 & 1)) goto label_0x2405f4;
    r53 = [(id)r50 isEqual:@"note"];
    if ((r53 & 1)) goto label_0x2405f4;
    r54 = [(id)r50 isEqual:@"slides"];
    if (!r54) goto label_0x240628;
    r55 = hook_or_fn_0x246c80(r51, @"slides");
    if (!r55) goto label_0x240628;
    goto label_0x2406b4;

label_0x240628: ;
    r56 = [(id)r50 isEqual:@"user"];
    if (!r56) goto label_0x2406d0;
    r57 = hook_or_fn_0x246ce8(r51, @"user");
    if (!r57) goto label_0x24067c;
    goto label_0x2406b4;
    r58 = hook_or_fn_0x246c80(r51, &local_0x2b0, &local_0x2a0);
    if (!r58) goto label_0x2406d0;

label_0x2406b4: ;
    r59 = [(id)v0 dictionaryWithObjects:v2 forKeys:v3 count:2];
    goto label_0x2406d4;

label_0x2406d0: ;
    if ((1 & 1)) goto label_0x240584;
    goto label_0x2408f4;

label_0x2406e8: ;
    goto label_0x240930;

label_0x2406ec: ;
    if (!1) goto label_0x24085c;
    r60 = hook_or_fn_0x246dd8(400, @"请使用抖音作品或用户主页的分享链接。");
    *1 = r60;
    goto label_0x240920;
    r61 = [@[@"modal_id", @"aweme_id", @"item_id"] countByEnumeratingWithState:&local_0x40 objects:&local_0x200 count:16];
    if (!r61) goto label_0x240794;

label_0x240738: ;
    if ((*v8) == (*v8)) goto label_0x240750;
    r62 = DY_SDK_CALL(objc_enumerationMutation, @[@"modal_id", @"aweme_id", @"item_id"]);
    r63 = [(id)r37 objectForKeyedSubscript:(*v8)[0]];
    r64 = hook_or_fn_0x246c80(r63, (*v8)[0]);
    if ((r64 & 1)) goto label_0x240864;
    if ((0 + 1) < r61) goto label_0x24073c;
    r65 = [@[@"modal_id", @"aweme_id", @"item_id"] countByEnumeratingWithState:&local_0x40 objects:&local_0x200 count:16];
    if (r65) goto label_0x240738;
    r66 = [@[@"sec_uid", @"sec_user_id"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x140 count:16];
    if (!r66) goto label_0x24081c;

label_0x2407b4: ;

label_0x2407b8: ;
    if ((*v8) == (*(*v8))) goto label_0x2407d0;
    r67 = DY_SDK_CALL(objc_enumerationMutation, @[@"sec_uid", @"sec_user_id"]);

label_0x2407d0: ;
    r68 = [(id)r37 objectForKeyedSubscript:v8[0]];
    r69 = hook_or_fn_0x246ce8(r68, v8[0]);
    if ((r69 & 1)) goto label_0x2408ac;
    if ((0 + 1) < r66) goto label_0x2407b8;
    r70 = [@[@"sec_uid", @"sec_user_id"] countByEnumeratingWithState:&local_0x1c0 objects:&local_0x140 count:16];
    if (r70) goto label_0x2407b4;

label_0x24081c: ;
    r71 = [(id)r37 objectForKeyedSubscript:@"user_id"];
    r72 = hook_or_fn_0x246c80(r71, @"user_id");
    if (!r72) goto label_0x240a34;
    goto label_0x2408bc;

label_0x24085c: ;
    goto label_0x240920;

label_0x240864: ;
    r73 = [(id)r37 objectForKeyedSubscript:0];
    goto label_0x2408e0;

label_0x2408ac: ;

label_0x2408bc: ;
    r74 = [(id)v0 objectForKeyedSubscript:v2];

label_0x2408c8: ;

label_0x2408e0: ;
    r75 = [(id)v0 dictionaryWithObjects:v2 forKeys:v3 count:2];

label_0x240920: ;
    if (r72) goto label_0x240a14;

label_0x24093c: ;
    r76 = [(id)r19 hasPrefix:@"抖音号："];
    if ((r76 & 1)) goto label_0x24095c;
    r77 = [(id)r19 hasPrefix:@"抖音号:"];
    if (!r77) goto label_0x240988;
    r78 = [(id)r19 substringFromIndex:4];
    r79 = hook_or_fn_0x23ec40(r78, 4);

label_0x240988: ;
    r80 = [(id)r79 hasPrefix:@"@"];
    if (!r80) goto label_0x2409b0;
    r81 = [(id)r79 substringFromIndex:1];
    r82 = [(id)r81 UTF8String];
    r83 = [(id)r81 lengthOfBytesUsingEncoding:4];
    r84 = hook_or_fn_0x24106c(r82, r83, 4);
    if (!r84) goto label_0x240a00;

label_0x2409e8: ;
    r85 = [(id)v0 dictionaryWithObjects:v2 forKeys:v3 count:2];
    goto label_0x240a14;

label_0x240a00: ;
    if (!arg2) goto label_0x240a10;
    goto label_0x240180;

label_0x240a10: ;
    if ((*stack_chk_guard) != v8) goto label_0x240a54;
    return 0;

label_0x240a34: ;
    r86 = [(id)r35 absoluteString];
    goto label_0x2408c8;

label_0x240a54: ;

label_0x240160: ;
label_0x240220: ;
label_0x240228: ;
label_0x240318: ;
label_0x240534: ;
label_0x24054c: ;
label_0x2405f4: ;
label_0x24067c: ;
label_0x2406d4: ;
label_0x240718: ;
label_0x24073c: ;
label_0x240750: ;
label_0x240794: ;
label_0x2408f4: ;
label_0x240930: ;
label_0x24095c: ;
label_0x2409b0: ;
label_0x240a14: ;
    return (DYVal)DYVal();
}

// [0x240a58..0x240c44]
DYVal hook_or_fn_0x240a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x240c00;
    r2 = hook_or_fn_0x23e2a8(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x240c08;
    r3 = [(id)r2 objectForKeyedSubscript:@"handle"];
    r4 = hook_or_fn_0x246b88(r3, arg1, @"handle", arg3);
    r5 = [(id)r4 caseInsensitiveCompare:arg1];
    if (!r5) goto label_0x240c18;
    r6 = [(id)r2 objectForKeyedSubscript:@"lookupHandles"];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x240b40;

label_0x240b04: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x240b14;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x240b14: ;
    r9 = [v8[0] caseInsensitiveCompare:arg1];
    if (!r9) goto label_0x240c14;
    if ((0 + 1) < r7) goto label_0x240b08;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x240b04;
    r11 = [@[@"short_id", @"shortID", @"shortId", @"customID", @"unique_id", @"uniqueIDForShow", @"uniqueID"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r11) goto label_0x240c08;

label_0x240b74: ;
    if ((*v8) == (*v8)) goto label_0x240b84;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"short_id", @"shortID", @"shortId", @"customID", @"unique_id", @"uniqueIDForShow", @"uniqueID"]);
    r13 = hook_or_fn_0x2465d8(arg0, (*v8)[0]);
    r14 = hook_or_fn_0x246b88(r13, (*v8)[0]);
    r15 = hook_or_fn_0x23ec40(r14, (*v8)[0]);
    r16 = [(id)r15 length];
    if (!r16) goto label_0x240bdc;
    r17 = [(id)r15 isEqual:@"0"];
    if ((r17 & 1)) goto label_0x240bdc;
    r18 = [(id)r15 caseInsensitiveCompare:arg1];
    if (!r18) goto label_0x240c10;
    if ((0 + 1) < r11) goto label_0x240b78;
    r19 = [@[@"short_id", @"shortID", @"shortId", @"customID", @"unique_id", @"uniqueIDForShow", @"uniqueID"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r19) goto label_0x240b74;
    goto label_0x240c1c;

label_0x240c00: ;
    goto label_0x240c20;

label_0x240c08: ;
    goto label_0x240c1c;

label_0x240c10: ;

label_0x240c18: ;
    if ((*stack_chk_guard) != v8) goto label_0x240c40;
    return 1;

label_0x240c40: ;

label_0x240b08: ;
label_0x240b40: ;
label_0x240b78: ;
label_0x240b84: ;
label_0x240bdc: ;
label_0x240c14: ;
label_0x240c1c: ;
label_0x240c20: ;
    return (DYVal)DYVal();
}

// [0x240c44..0x240e5c] // Refs: NSArray, NSDictionary
DYVal hook_or_fn_0x240c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x100, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x240e3c;
    if (arg2 == 7) goto label_0x240e3c;
    if (!(*arg3)) goto label_0x240e3c;
    *arg3 = ((*arg3) - 1);
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x240cf8;
    r3 = [(id)arg0 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x240e38;

label_0x240cb0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x240cc0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x240cc0: ;
    if (!(*arg3)) goto label_0x240cf0;
    r5 = hook_or_fn_0x240c44((*arg3)[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r3) goto label_0x240cb4;
    r6 = [(id)arg0 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r6) goto label_0x240cb0;

label_0x240cf0: ;
    goto label_0x240e38;

label_0x240cf8: ;
    r7 = hook_or_fn_0x23e2a8(arg0);
    if (!r7) goto label_0x240dc4;
    r8 = [(id)r7 objectForKeyedSubscript:@"uid"];
    r9 = [(id)r8 length];
    r10 = [(id)r7 objectForKeyedSubscript:((r9 == 0) ? @"secUID" : @"uid")];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x240dc0;
    r12 = hook_or_fn_0x2466bc(arg0, @[@"userInfo", @"user_info", @"user"], ((r9 == 0) ? @"secUID" : @"uid"));
    r13 = [NSDictionary dictionaryWithObjects:(v29 - 0xf0) forKeys:&local_0x100 count:2];
    r14 = [(id)arg1 setObject:r13 forKeyedSubscript:r10];
    r15 = [@[@"user_list", @"users", @"data", @"items", @"user_info", @"userInfo", @"user"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r15) goto label_0x240e38;

label_0x240de4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x240df4;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"user_list", @"users", @"data", @"items", @"user_info", @"userInfo", @"user"]);

label_0x240df4: ;
    if (!(*arg3)) goto label_0x240e38;
    r17 = hook_or_fn_0x2465d8(arg0, (*arg3)[0]);
    r18 = hook_or_fn_0x240c44(r17, arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r15) goto label_0x240de8;
    r19 = [@[@"user_list", @"users", @"data", @"items", @"user_info", @"userInfo", @"user"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r19) goto label_0x240de4;
    if ((*stack_chk_guard) != (*arg3)) goto label_0x240e58;
    return arg0;

label_0x240e58: ;

label_0x240cb4: ;
label_0x240dc0: ;
label_0x240dc4: ;
label_0x240de8: ;
label_0x240e38: ;
label_0x240e3c: ;
    return (DYVal)DYVal();
}

// [0x240e5c..0x240f80] // Refs: NSDictionary
DYVal hook_or_fn_0x240e5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x48, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = [(id)arg0 objectForKeyedSubscript:@"id"];
    r2 = hook_or_fn_0x246b88(r1, arg1, @"id", v30);
    r3 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x8 count:8];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x240f7c;
    return r3;

label_0x240f7c: ;
    return (DYVal)DYVal();
}

// [0x240f80..0x241008] // Refs: NSDictionary
DYVal hook_or_fn_0x240f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    if (!arg2) goto label_0x240fe0;
    r1 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r2 = [arg0[0x20] addObject:r1];
    r3 = [arg0[0x20] count];
    if (r3 < 0x12c) goto label_0x240ff0;
    *arg3 = 1;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x241004;
    return arg2;

label_0x241004: ;

label_0x240fe0: ;
label_0x240ff0: ;
    return (DYVal)DYVal();
}

// [0x241008..0x24106c]
DYVal hook_or_fn_0x241008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v1, v10, v2, v3, v8, w10;
    if (!arg0) goto label_0x241068;
    if ((arg1 - 0x15) < -20) goto label_0x241068;
    if (!arg1) goto label_0x241058;

label_0x241028: ;
    if ((w10 - 0x3a) < -10) goto label_0x241064;
    if (v8 hi (v2 - v10)) goto label_0x241064;
    if ((v1 - 1)) goto label_0x241028;

label_0x241058: ;
    *v3 = v8;
    goto label_0x241068;

label_0x241064: ;
    return 0;

label_0x241068: ;
    return (DYVal)DYVal();
}

// [0x24106c..0x2410ec]
DYVal hook_or_fn_0x24106c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1;
    if (!arg0) goto label_0x2410e0;
    if ((arg1 - 0x41) < -64) goto label_0x2410e0;
    if (!arg1) goto label_0x2410dc;

label_0x241090: ;
    if (((*v0) - 0x30) < 10) goto label_0x2410d0;
    if (((*v0) - 0x2d) == 50) goto label_0x2410e4;

label_0x2410d0: ;
    if ((v1 - 1)) goto label_0x241090;

label_0x2410dc: ;
    return 1;

label_0x2410e4: ;
    goto label_0x2410e0;

label_0x2410e0: ;
    return (DYVal)DYVal();
}

// [0x241160..0x24116c] // Keys: DYInsCommentMediaCleanBottomBar
DYVal hook_or_fn_0x241160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKPrefBool(@"DYInsCommentMediaCleanBottomBar", arg1, arg2, arg3);
}

// [0x24116c..0x241194]
DYVal hook_or_fn_0x24116c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bb38 != -1) goto label_0x241180;
    return arg0;

label_0x241180: ;
    return DY_SDK_CALL(dispatch_once, 0x88bb38, __global_block_0x241804);
}

// [0x241194..0x2411ec] // GlobalBlock struct @ 0x7441b0 | Keys: DYInsCommentMediaCleanBottomBar
DYVal __global_block_invoke_0x241194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsCommentMediaCleanBottomBar", @"评论区图片清理底栏", @"隐藏图片页底栏、返回键与底部交互，图片完整居中显示", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x2411ec, @"隐藏图片页底栏、返回键与底部交互，图片完整居中显示", arg3);
    return r1;
}

// [0x2411ec..0x24122c] // GlobalBlock struct @ 0x7441d0 | Refs: NSThread
DYVal __global_block_invoke_0x2411ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x241160(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x241200;
    r2 = hook_or_fn_0x24116c(r1, arg1, arg2, arg3);

label_0x241200: ;
    r3 = [NSThread isMainThread];
    if (!r3) goto label_0x241218;
    return __global_block_invoke_0x24122c(r3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x24122c);

label_0x241218: ;
    return (DYVal)DYVal();
}

// [0x24122c..0x241338] // GlobalBlock struct @ 0x7441f0
DYVal __global_block_invoke_0x24122c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x241160(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x2412ac;
    r2 = [(id)g_data_0x88e480 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r3) goto label_0x2412a8;

label_0x241278: ;
    if ((*v8) == g_data_0x88e000) goto label_0x241288;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x241338((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x24127c;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r6) goto label_0x241278;
    r7 = [(id)g_data_0x88e488 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r8) goto label_0x241320;

label_0x2412d4: ;
    if ((*v8) == g_data_0x88e000) goto label_0x2412e4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    if ((r1 & 1)) goto label_0x2412f4;
    r10 = hook_or_fn_0x241484((*v8)[0]);

label_0x2412f4: ;
    r11 = [(*v8)[0] viewIfLoaded];
    r12 = [(id)r11 setNeedsLayout];
    if ((0 + 1) < r8) goto label_0x2412d8;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r13) goto label_0x2412d4;
    if ((*stack_chk_guard) != v8) goto label_0x241334;
    return r7;

label_0x241334: ;

label_0x24127c: ;
label_0x241288: ;
label_0x2412a8: ;
label_0x2412ac: ;
label_0x2412d8: ;
label_0x2412e4: ;
label_0x241320: ;
    return (DYVal)DYVal();
}

// [0x241338..0x241484]
DYVal hook_or_fn_0x241338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    double d0 = 0.0;
    if (!arg0) goto label_0x241478;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be51, arg2, arg3);
    r2 = [(id)r1 boolValue];
    if (!r2) goto label_0x24143c;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be52, arg2, arg3);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be53, arg2, arg3);
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be54, arg2, arg3);
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be55, arg2, arg3);
    if (!r3) goto label_0x2413e0;
    r7 = [(id)r3 doubleValue];
    r8 = [(id)arg0 setAlpha:d0];

label_0x2413e0: ;
    if (!r4) goto label_0x2413ec;
    r9 = [(id)r4 boolValue];
    r10 = [(id)arg0 setHidden:r9];

label_0x2413ec: ;
    if (!r5) goto label_0x2413f8;
    r11 = [(id)r5 boolValue];
    r12 = [(id)arg0 setUserInteractionEnabled:r11];

label_0x2413f8: ;
    if (!r6) goto label_0x241408;
    r13 = [(id)r6 boolValue];
    r14 = [(id)arg0 setAccessibilityElementsHidden:r13];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be51, 0, 1);
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be52, 0, 1);
    r17 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be53, 0, 1);
    r18 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be54, 0, 1);
    r19 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be55, 0, 1);
    r20 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be56, 0, 1);
    if (!r20) goto label_0x24146c;
    r21 = [(id)r20 integerValue];
    r22 = [(id)arg0 setContentMode:r21];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be56, 0, 1);
    r24 = [(id)g_data_0x88e480 removeObject:arg0];

label_0x241478: ;
    return arg0;

label_0x241408: ;
label_0x24143c: ;
label_0x24146c: ;
    return (DYVal)DYVal();
}

// [0x241484..0x241554]
DYVal hook_or_fn_0x241484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = hook_or_fn_0x241554(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x241544;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88be58, arg2, arg3);
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x241544;
    r4 = hook_or_fn_0x241678(arg0, 0x88be58, arg2, arg3);
    r5 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88be50, 0, 1);
    r6 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88be58, 0, 1);
    r7 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88be59, 0, 1);
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be5a, 0, 1);
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be57, kCFBooleanTrue, 1);
    r10 = [(id)r1 collectionViewLayout];
    r11 = [(id)r10 invalidateLayout];
    r12 = [(id)arg0 view];
    r13 = [(id)r12 setNeedsLayout];
    return arg0;

label_0x241544: ;
    return (DYVal)DYVal();
}

// [0x241554..0x241678] // Refs: UICollectionView
DYVal hook_or_fn_0x241554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x241634;
    r2 = [(id)arg0 view];
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x24163c;

label_0x2415ac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2415bc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [UICollectionView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if (!(r7 & 1)) goto label_0x24161c;
    if (0) goto label_0x2415e0;

label_0x2415e0: ;
    r8 = [(*v8)[0] delegate];
    if (r8 == arg0) goto label_0x241650;
    r9 = [(*v8)[0] dataSource];
    if (r9 == arg0) goto label_0x241654;
    if ((0 + 1) < r4) goto label_0x2415b0;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r10) goto label_0x2415ac;
    goto label_0x241640;

label_0x241634: ;
    goto label_0x24165c;

label_0x24163c: ;
    goto label_0x241658;
    if ((*stack_chk_guard) != v8) goto label_0x241674;
    return 0;

label_0x241674: ;

label_0x2415b0: ;
label_0x2415bc: ;
label_0x24161c: ;
label_0x241640: ;
label_0x241650: ;
label_0x241654: ;
label_0x241658: ;
label_0x24165c: ;
    return (DYVal)DYVal();
}

// [0x241678..0x24172c] // Refs: UIView
DYVal hook_or_fn_0x241678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x241554(arg0, v30, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88be50, arg2, arg3);
    if (!r2) goto label_0x24170c;
    r3 = [(id)r1 frame];
    r4 = [(id)r2 CGRectValue];
    r5 = hook_or_fn_0x24172c(r4, 0x88be50, arg2, arg3);
    if ((r5 & 1)) goto label_0x24170c;
    r6 = [UIView performWithoutAnimation:&local_0x0];
    return r1;

label_0x24170c: ;
    return (DYVal)DYVal();
}

// [0x24172c..0x2417e4]
DYVal hook_or_fn_0x24172c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(CGRectGetMinX, v30, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGRectGetMinX, r1, arg1, arg2, arg3);
    if (d0 hi 0.5) goto label_0x2417a8;
    r3 = DY_SDK_CALL(CGRectGetMinY, r2, arg1, arg2, arg3);
    r4 = DY_SDK_CALL(CGRectGetMinY, r3, arg1, arg2, arg3);
    if (d0 ls 0.5) goto label_0x2417b0;

label_0x2417a8: ;
    goto label_0x2417c8;

label_0x2417b0: ;

label_0x2417c8: ;
    return v0;
}

// [0x2417e4..0x241804]
DYVal hook_or_fn_0x2417e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x28] CGRectValue];
    return [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
}

// [0x241804..0x241930] // GlobalBlock struct @ 0x744210 | Refs: AWECommentABTestSettings, AWECommentMediaFeedImageCell, AWECommentMediaFeedViewController
DYVal __global_block_invoke_0x241804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedViewController"), arg1, arg2, arg3);
    g_data_0x88e490 = r1;
    DYins_GatedHookMethod("DKCommentMediaCleaner", DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedViewController"), @selector(collectionView:layout:sizeForItemAtIndexPath:), &hook_or_fn_0x241930, 0x88e498);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewWillAppear:), &hook_or_fn_0x2419e0, 0x88e4a0);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x241a24, 0x88e4a8);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x2420dc, 0x88e4b0);
    r2 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedImageCell"), DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x2420dc);
    g_data_0x88e4b8 = r2;
    DYins_GatedHookMethod("DKCommentMediaCleaner", DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedImageCell"), @selector(layoutSubviews), &hook_or_fn_0x242170, 0x88e4c0);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DY_SDK_CALL(objc_getClass, "AWECommentMediaFeedImageCell"), @selector(didMoveToWindow), &hook_or_fn_0x24219c, 0x88e4c8);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWECommentABTestSettings"), @selector(enableCommentAdaptiveWindowResponsiveLayout), @selector(didMoveToWindow), &hook_or_fn_0x24219c);
    if (!(r3 & 1)) goto label_0x241928;
    r4 = DY_SDK_CALL(object_getClass, DY_SDK_CALL(objc_getClass, "AWECommentABTestSettings"), @selector(enableCommentAdaptiveWindowResponsiveLayout), @selector(didMoveToWindow), &hook_or_fn_0x24219c);
    r5 = DY_SDK_CALL(class_getSuperclass, r4, @selector(enableCommentAdaptiveWindowResponsiveLayout), @selector(didMoveToWindow), &hook_or_fn_0x24219c);
    return DYins_GatedHookMethod("DKCommentMediaCleaner", r4, @selector(enableCommentAdaptiveWindowResponsiveLayout), &hook_or_fn_0x2421c8);

label_0x241928: ;
    return v0;
}

// [0x241930..0x2419e0]
DYVal hook_or_fn_0x241930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    r1 = (g_data_0x88e498)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x241160(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x2419c4;
    r3 = hook_or_fn_0x241554(arg0, arg1, arg2, arg3);
    if (arg2 != r3) goto label_0x2419c4;
    r4 = [(id)arg0 view];
    r5 = [(id)r4 bounds];
    return v30;

label_0x2419c4: ;
    return (DYVal)DYVal();
}

// [0x2419e0..0x241a24]
DYVal hook_or_fn_0x2419e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88e4a0)(arg0, arg1, arg2, arg3);
    r2 = [(id)g_data_0x88e488 addObject:arg0];
    r3 = [(id)arg0 view];
    r4 = [(id)r3 setNeedsLayout];
    return r3;
}

// [0x241a24..0x2420dc] // Refs: UIButton, UIScreen, UIView
DYVal hook_or_fn_0x241a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8, w8;
    double d0 = 0.0, d11 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x241160(arg0, arg1, v30, arg3);
    g_data_0x88be4f = r1;
    r2 = hook_or_fn_0x241678(arg0, arg1, v30, arg3);
    return (g_data_0x88e4a8)(arg0, arg1, v30, arg3);
    g_data_0x88be4f = g_data_0x88be4f;
    r3 = [(id)g_data_0x88e488 addObject:arg0];
    if (!arg0) goto label_0x2420a8;
    r4 = [(id)arg0 isViewLoaded];
    if (!r4) goto label_0x2420a8;
    r5 = hook_or_fn_0x241160(r4, arg1, arg0, arg3);
    if (!(r5 & 1)) goto label_0x241b50;
    r6 = hook_or_fn_0x242550(arg0, 1, arg0, arg3);
    if (g_data_0x88e4e8 != -1) goto label_0x2420c0;

label_0x241ab8: ;
    if (!g_data_0x88e4e0) goto label_0x241b7c;
    r7 = [(id)arg0 isViewLoaded];
    if (!r7) goto label_0x241b7c;
    r8 = [(id)arg0 view];
    r9 = [(id)r8 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (!r10) goto label_0x241b48;

label_0x241b10: ;
    if ((*v8) == g_data_0x88e000) goto label_0x241b20;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x241b20: ;
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], g_data_0x88e4e0);
    if ((r12 & 1)) goto label_0x241b84;
    if ((0 + 1) < r10) goto label_0x241b14;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (r13) goto label_0x241b10;

label_0x241b48: ;
    goto label_0x241b88;

label_0x241b50: ;
    r14 = [(id)arg0 view];
    r15 = hook_or_fn_0x2424b4(r14);
    r16 = hook_or_fn_0x242550(arg0, 0);
    goto label_0x2420a8;

label_0x241b7c: ;
    goto label_0x241b8c;
    r17 = hook_or_fn_0x242818(0);
    r18 = [(id)arg0 isViewLoaded];
    if (!r18) goto label_0x241d58;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(backButton));
    if (!(r19 & 1)) goto label_0x241bd4;
    r20 = [(id)arg0 backButton];
    if (r20) goto label_0x241d78;
    r21 = [(id)arg0 view];
    r22 = [(id)r21 subviews];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r23) goto label_0x241d50;

label_0x241c2c: ;
    if ((*v8) == @selector(searchChanged)) goto label_0x241c40;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x241c40: ;
    r25 = [UIButton class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r25);
    if (!(r26 & 1)) goto label_0x241d38;
    r27 = [v8[0] accessibilityIdentifier];
    r28 = [(id)r27 isEqualToString:@"CommentMediaFeedBackButton"];
    if ((r28 & 1)) goto label_0x241d70;
    if (!@selector(previewDismissByClickBackBtn)) goto label_0x241d2c;
    if (!v8[0]) goto label_0x241d2c;
    r29 = [v8[0] allTargets];
    r30 = [(id)r29 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (!r30) goto label_0x241d14;

label_0x241cac: ;
    if ((*v8) == (*v8)) goto label_0x241cbc;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x241cbc: ;
    r32 = [v8[0] actionsForTarget:v8[0] forControlEvent:64];
    r33 = DY_SDK_CALL(NSStringFromSelector, @selector(previewDismissByClickBackBtn), v8[0], 64);
    r34 = [(id)r32 containsObject:r33];
    if ((r34 & 1)) goto label_0x241d60;
    if ((0 + 1) < r30) goto label_0x241cb0;
    r35 = [(id)r29 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (r35) goto label_0x241cac;
    if ((0 + 1) < r35) goto label_0x241c34;
    r36 = [(id)r34 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r36) goto label_0x241c2c;

label_0x241d50: ;
    goto label_0x241d74;

label_0x241d58: ;
    goto label_0x241d78;
    r37 = hook_or_fn_0x242818(0);
    r38 = [(id)arg0 viewIfLoaded];
    if (!r38) goto label_0x241eec;
    r39 = [(id)r38 subviews];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (!r40) goto label_0x241ee4;

label_0x241ddc: ;

label_0x241de0: ;
    if ((*v8) == (*v8)) goto label_0x241df0;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x241df0: ;
    if (!v8[0]) goto label_0x241e90;
    r42 = [v8[0] class];
    r43 = [UIView class];
    if (r42 != r43) goto label_0x241e90;
    r44 = [v8[0] subviews];
    r45 = [(id)r44 count];
    if (r45) goto label_0x241e90;
    r46 = [v8[0] frame];
    r47 = DY_SDK_CALL(CGRectGetHeight, r46);
    if (d0 > 0.0) goto label_0x241e90;
    r48 = UIScreen.mainScreen;
    r49 = [(id)r48 scale];
    r50 = [v8[0] frame];
    r51 = DY_SDK_CALL(CGRectGetMinX, r50);
    r52 = [(id)r38 bounds];
    r53 = DY_SDK_CALL(CGRectGetMinX, r52);
    if (d0 ls d11) goto label_0x241ea4;
    if ((0 + 1) < r40) goto label_0x241de0;
    goto label_0x241ed4;
    r54 = [v8[0] frame];
    r55 = DY_SDK_CALL(CGRectGetWidth, r54);
    r56 = [(id)r38 bounds];
    r57 = DY_SDK_CALL(CGRectGetWidth, r56);
    if ((d9 / d0) hi d11) goto label_0x241e98;
    r58 = hook_or_fn_0x242818(v8[0]);
    goto label_0x241e98;

label_0x241ed4: ;
    r59 = [(id)r39 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (r59) goto label_0x241ddc;
    r60 = hook_or_fn_0x242940(arg0, @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedPlayInteractionViewController", &local_0xb0, (v29 - 0x100));
    r61 = [(id)r60 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (!r61) goto label_0x242020;

label_0x241f3c: ;

label_0x241f40: ;
    if ((*v8) == (*v8)) goto label_0x241f50;
    r62 = DY_SDK_CALL(objc_enumerationMutation, r60);
    r63 = [(*v8)[0] viewIfLoaded];
    r64 = [(id)r63 subviews];
    r65 = [(id)r64 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r65) goto label_0x242000;

label_0x241f88: ;
    if ((*v8) == (*(*v8))) goto label_0x241f98;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r64);

label_0x241f98: ;
    r67 = hook_or_fn_0x242998(v8[0], @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedPlayInteractionView", 0);
    r68 = hook_or_fn_0x242998(v8[0], @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedUserNameContainerView", 0);
    if ((r68 & 1)) goto label_0x241fd4;
    r69 = hook_or_fn_0x242998(v8[0], @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedPlayInteractionTag", 0);
    if (w8 != 1) goto label_0x241fe0;

label_0x241fd4: ;
    r70 = hook_or_fn_0x242818(v8[0]);
    goto label_0x241fe8;

label_0x241fe0: ;
    r71 = hook_or_fn_0x241338(v8[0]);
    if ((0 + 1) < r65) goto label_0x241f8c;
    r72 = [(id)r64 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r72) goto label_0x241f88;
    if ((0 + 1) < r61) goto label_0x241f40;
    r73 = [(id)r60 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (r73) goto label_0x241f3c;
    r74 = hook_or_fn_0x242940(arg0, @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedCommonImageCellViewController", &local_0x70, (v29 - 0x100));
    r75 = [(id)r74 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (!r75) goto label_0x2420a4;

label_0x242058: ;

label_0x24205c: ;
    if ((*v8) == (*r61)) goto label_0x24206c;
    r76 = DY_SDK_CALL(objc_enumerationMutation, r74);

label_0x24206c: ;
    r77 = [v8[0] viewIfLoaded];
    r78 = hook_or_fn_0x242a70(r77);
    if ((0 + 1) < r75) goto label_0x24205c;
    r79 = [(id)r74 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0x100) count:16];
    if (r79) goto label_0x242058;
    if ((*stack_chk_guard) != v8) goto label_0x2420d8;
    return arg0;

label_0x2420c0: ;
    r80 = DY_SDK_CALL(dispatch_once, 0x88e4e8, __global_block_0x242e10);
    goto label_0x241ab8;

label_0x2420d8: ;

label_0x241b14: ;
label_0x241b84: ;
label_0x241b88: ;
label_0x241b8c: ;
label_0x241bd4: ;
label_0x241c34: ;
label_0x241cb0: ;
label_0x241d14: ;
label_0x241d2c: ;
label_0x241d38: ;
label_0x241d60: ;
label_0x241d70: ;
label_0x241d74: ;
label_0x241d78: ;
label_0x241e90: ;
label_0x241e98: ;
label_0x241ea4: ;
label_0x241ee4: ;
label_0x241eec: ;
label_0x241f50: ;
label_0x241f8c: ;
label_0x241fe8: ;
label_0x242000: ;
label_0x242020: ;
label_0x2420a4: ;
label_0x2420a8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansResult

@implementation DY778FansResult

// [0x23d2ac..0x23d2b8]
+ (id)fromUser:(id)fromUser target:(id)target error:(id *)error {
    return [self fromUser:fromUser target:target anchor:0 error:error];
}

// [0x23d2b8..0x23dd58]
+ (id)fromUser:(id)fromUser target:(id)target anchor:(id)anchor error:(id *)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114;
    DYVal local_0x138, local_0x1b8, local_0x1c0, local_0x80, local_0xf0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    r1 = hook_or_fn_0x23e2a8(fromUser, v30, fromUser, target);
    r2 = hook_or_fn_0x23ea8c(target, r1, fromUser, target);
    if (!(r2 & 1)) goto label_0x23d67c;
    r3 = [self new];
    r4 = target.mutableCopy;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0xf0 objects:&local_0x1c0 count:16];
    if (!r5) goto label_0x23d3c8;

label_0x23d340: ;

label_0x23d344: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x23d354;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x23d354: ;
    r7 = [(id)r1 objectForKeyedSubscript:v8[0]];
    r8 = hook_or_fn_0x246b88(r7, v8[0]);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x23d3ac;
    r10 = [(id)r1 objectForKeyedSubscript:v8[0]];
    r11 = [(id)r4 setObject:r10 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r5) goto label_0x23d344;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0xf0 objects:&local_0x1c0 count:16];
    if (r12) goto label_0x23d340;
    r13 = [(id)r3 setPerson:r4];
    r14 = [(id)r3 setAnchor:anchor];
    r15 = [NSDate date];
    r16 = [(id)r3 setDate:r15];
    r17 = hook_or_fn_0x2466bc(fromUser, @[@"pay_grade", @"payGrade"], r15, &local_0x1c0);
    r18 = hook_or_fn_0x2465d8(fromUser, @"hasPayGrade", r15, &local_0x1c0);
    if (!r18) goto label_0x23d46c;
    r19 = hook_or_fn_0x2465d8(fromUser, @"hasPayGrade", r15, &local_0x1c0);
    r20 = [(id)r19 boolValue];
    if ((r20 & 1)) goto label_0x23d46c;
    r21 = hook_or_fn_0x2465d8(0, @"level", r15, &local_0x1c0);
    r22 = hook_or_fn_0x246c08(r21, @"level", r15, &local_0x1c0);
    if (!r22) goto label_0x23d4ac;
    r23 = [(id)r22 integerValue];
    if (r23 > 0x3e8) goto label_0x23d4ac;
    r24 = [(id)r3 setLevel:r22];

label_0x23d4ac: ;
    r25 = hook_or_fn_0x2466bc(0, @[@"this_grade_min_diamond", @"thisGradeMinDiamond"]);
    r26 = hook_or_fn_0x2466bc(0, @[@"this_grade_max_diamond", @"thisGradeMaxDiamond"]);
    r27 = hook_or_fn_0x23ee5c(r25, r26);
    r28 = [(id)r3 level];
    if (!r28) goto label_0x23d560;
    r29 = [(id)r27 objectForKeyedSubscript:@"minimum"];
    r30 = [(id)r3 setMinimum:r29];
    r31 = [(id)r27 objectForKeyedSubscript:@"maximum"];
    r32 = [(id)r3 setMaximum:r31];

label_0x23d560: ;
    r33 = hook_or_fn_0x2466bc(fromUser, @[@"fans_club", @"fansClub"]);
    r34 = hook_or_fn_0x2465d8(fromUser, @"hasFansClub");
    if (!r34) goto label_0x23d5d0;
    r35 = hook_or_fn_0x2465d8(fromUser, @"hasFansClub");
    r36 = [(id)r35 boolValue];
    if ((r36 & 1)) goto label_0x23d5d0;
    r37 = [NSMutableArray array];
    r38 = hook_or_fn_0x2465d8(0, @"hasData_p");
    if (!r38) goto label_0x23d62c;
    r39 = hook_or_fn_0x2465d8(0, @"hasData_p");
    r40 = [(id)r39 boolValue];
    if (!r40) goto label_0x23d6a8;
    r41 = [NSDictionary class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r41);
    r43 = hook_or_fn_0x2465d8(0, ((r23 != 0x3e8) ? @"data" : @"data_p"));
    if (!r43) goto label_0x23d6a8;
    r44 = [(id)r37 addObject:r43];
    goto label_0x23d6ac;

label_0x23d67c: ;
    if (!r38) goto label_0x23dd28;
    r45 = hook_or_fn_0x246dd8(409, @"返回的用户与查询对象不一致，已忽略这次结果。");
    *r38 = r45;
    goto label_0x23dd2c;

label_0x23d6a8: ;

label_0x23d6ac: ;
    r46 = hook_or_fn_0x2466bc(0, @[@"prefer_data", @"preferData"]);
    r47 = [NSDictionary class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r46, r47);
    if (!(r48 & 1)) goto label_0x23d6f8;
    r49 = [(id)r46 allValues];
    r50 = [(id)r37 addObjectsFromArray:r49];
    goto label_0x23d78c;
    r51 = hook_or_fn_0x2467a4(r49, @"enumerateKeysAndObjectsUsingBlock:", "v", "@");
    if (!r51) goto label_0x23d790;
    r52 = [NSArray arrayWithObjects:&local_0x1b8 count:1];
    r53 = hook_or_fn_0x24683c(r46, @"enumerateKeysAndObjectsUsingBlock:", r52, 1);

label_0x23d790: ;
    r54 = [NSMutableDictionary dictionary];
    r55 = [(id)r37 countByEnumeratingWithState:&local_0x80 objects:&local_0x138 count:16];
    if (!r55) goto label_0x23dc6c;

label_0x23d7d8: ;

label_0x23d7dc: ;
    if ((*v8) == v9) goto label_0x23d7ec;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x23d7ec: ;
    if (!v8[0]) goto label_0x23d9ec;
    r57 = hook_or_fn_0x2465d8(v8[0], @"level");
    r58 = hook_or_fn_0x246c08(r57, @"level");
    r59 = hook_or_fn_0x2466bc(v8[0], @[@"user_fans_club_status", @"userFansClubStatus"]);
    r60 = hook_or_fn_0x246c08(r59, @[@"user_fans_club_status", @"userFansClubStatus"]);
    if (!r60) goto label_0x23d868;
    r61 = [(id)r60 integerValue];
    if (!r61) goto label_0x23da04;
    r62 = hook_or_fn_0x2465d8(v8[0], @"hasLevel");
    if (!r62) goto label_0x23d8a8;
    r63 = hook_or_fn_0x2465d8(v8[0], @"hasLevel");
    r64 = [(id)r63 boolValue];
    if ((r64 & 1)) goto label_0x23d8a8;

label_0x23d8a8: ;
    r65 = hook_or_fn_0x2466bc(v8[0], @[@"anchor_id", @"anchorId", @"anchorID"]);
    r66 = hook_or_fn_0x246b88(r65, @[@"anchor_id", @"anchorId", @"anchorID"]);
    r67 = hook_or_fn_0x2466bc(v8[0], @[@"club_name", @"clubName"]);
    r68 = hook_or_fn_0x246b88(r67, @[@"club_name", @"clubName"]);
    r69 = hook_or_fn_0x246c80(r66, @[@"club_name", @"clubName"]);
    if ((r69 & 1)) goto label_0x23d910;
    r70 = [(id)r68 length];
    if (!r70) goto label_0x23d9f4;

label_0x23d910: ;
    if (!0) goto label_0x23d928;
    r71 = [0 integerValue];
    if (r71 > 0x3e8) goto label_0x23d9f4;
    r72 = [0 integerValue];
    if (r72) goto label_0x23d930;
    r73 = [(id)r68 length];
    if (!r73) goto label_0x23d9f4;

label_0x23d930: ;
    r74 = hook_or_fn_0x246c80(r66);
    r75 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0xa0) count:4];
    r76 = [(id)r75 mutableCopy];
    if (!0) goto label_0x23d9a0;
    r77 = [(id)r76 setObject:0 forKeyedSubscript:@"level"];

label_0x23d9a0: ;
    r78 = hook_or_fn_0x2466bc(v8[0], @[@"user_fans_club_status", @"userFansClubStatus"]);
    r79 = hook_or_fn_0x246c08(r78, @[@"user_fans_club_status", @"userFansClubStatus"]);
    if (!r79) goto label_0x23d9e0;
    r80 = [(id)r76 setObject:r79 forKeyedSubscript:@"status"];
    goto label_0x23d9f8;

label_0x23d9ec: ;
    goto label_0x23da14;

label_0x23d9f4: ;
    goto label_0x23da08;

label_0x23da04: ;
    if (!0) goto label_0x23dc3c;
    if (!anchor) goto label_0x23db4c;
    if (v8[0] != 0) goto label_0x23db4c;
    r81 = [anchor objectForKeyedSubscript:@"uid"];
    r82 = hook_or_fn_0x246c80(r81, @"uid");
    if (!r82) goto label_0x23db48;
    r83 = [anchor objectForKeyedSubscript:@"roomID"];
    r84 = hook_or_fn_0x246c80(r83, @"roomID");
    if (!r84) goto label_0x23db44;
    r85 = [0 objectForKeyedSubscript:@"anchorUID"];
    r86 = [(id)r85 length];
    if (!r86) goto label_0x23da88;
    goto label_0x23db44;

label_0x23da88: ;
    r87 = [0 objectForKeyedSubscript:@"level"];
    r88 = [(id)r87 integerValue];
    if (r88 < 1) goto label_0x23dc50;
    r89 = [0 mutableCopy];
    r90 = [anchor objectForKeyedSubscript:@"uid"];
    r91 = [(id)r89 setObject:r90 forKeyedSubscript:@"anchorUID"];
    r92 = hook_or_fn_0x23efbc(anchor, r90, @"anchorUID");
    r93 = [(id)r89 setObject:r92 forKeyedSubscript:@"anchorName"];
    r94 = [anchor objectForKeyedSubscript:@"avatarURL"];
    r95 = [(id)r89 setObject:((r94 == 0) ? @"" : r94) forKeyedSubscript:@"avatarURL"];
    r96 = [(id)r89 objectForKeyedSubscript:@"anchorUID"];
    r97 = [(id)r96 length];
    if (!r97) goto label_0x23db7c;
    r98 = [(id)r89 objectForKeyedSubscript:@"anchorUID"];
    goto label_0x23dbb4;

label_0x23db7c: ;
    r99 = [(id)r89 objectForKeyedSubscript:@"clubName"];
    r100 = [@"name:" stringByAppendingString:r99];
    r101 = [(id)r54 objectForKeyedSubscript:r100];
    if (!r101) goto label_0x23dc24;
    r102 = [(id)r89 objectForKeyedSubscript:@"level"];
    r103 = [(id)r102 integerValue];
    r104 = [(id)r101 objectForKeyedSubscript:@"level"];
    r105 = [(id)r104 integerValue];
    if (r103 <= r105) goto label_0x23dc30;

label_0x23dc24: ;
    r106 = [(id)r54 setObject:r89 forKeyedSubscript:r100];

label_0x23dc3c: ;
    if ((0 + 1) < v8) goto label_0x23d7dc;
    goto label_0x23dc58;
    goto label_0x23db4c;

label_0x23dc58: ;
    r107 = [(id)r37 countByEnumeratingWithState:&local_0x80 objects:&local_0x138 count:16];
    if (r107) goto label_0x23d7d8;

label_0x23dc6c: ;
    r108 = [(id)r54 allValues];
    r109 = [(id)r108 sortedArrayUsingComparator:__global_block_0x23f094];
    r110 = [(id)r3 setClubs:r109];
    r111 = [(id)r3 setSource:@"抖音直播服务"];
    r112 = [(id)r3 clubs];
    r113 = [(id)r112 count];
    r114 = [(id)r3 setNotice:((r113 == 0) ? @"暂未取得可确认的灯牌，不代表未加入。" : @"已取得本次可查询的灯牌。")];
    goto label_0x23dd2c;

label_0x23dd28: ;
    if ((*stack_chk_guard) != v8) goto label_0x23dd54;
    return 0;

label_0x23dd54: ;

label_0x23d3ac: ;
label_0x23d3c8: ;
label_0x23d46c: ;
label_0x23d5d0: ;
label_0x23d62c: ;
label_0x23d6f8: ;
label_0x23d78c: ;
label_0x23d868: ;
label_0x23d928: ;
label_0x23d9e0: ;
label_0x23d9f8: ;
label_0x23da08: ;
label_0x23da14: ;
label_0x23db44: ;
label_0x23db48: ;
label_0x23db4c: ;
label_0x23dbb4: ;
label_0x23dc30: ;
label_0x23dc50: ;
label_0x23dd2c: ;
    return (id)DYVal();
}

// [0x23dd58..0x23e174]
+ (id)fromProfileResponse:(id)fromProfileResponse target:(id)target anchor:(id)anchor error:(id *)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x70, local_0xb0;
    DYVal stack_chk_guard, v0, v30, v8;
    r1 = hook_or_fn_0x23e174(fromProfileResponse, v30, fromProfileResponse, target);
    r2 = hook_or_fn_0x23e224(r1, @[@"user_data", @"userData", @"user"], @"hasUserData", target);
    if (!r2) goto label_0x23ddd8;

label_0x23ddb8: ;
    r3 = [self fromUser:r2 target:target anchor:anchor error:0];
    goto label_0x23de14;

label_0x23ddd8: ;
    r4 = hook_or_fn_0x23e2a8(r1);
    r5 = hook_or_fn_0x23ea8c(target, r4);
    if (!r5) goto label_0x23de0c;
    if (r1) goto label_0x23ddb8;
    goto label_0x23de14;

label_0x23de0c: ;

label_0x23de14: ;
    r6 = hook_or_fn_0x23e224(r1, @[@"user_profile", @"userProfile"], @"hasUserProfile");
    r7 = hook_or_fn_0x23e224(r6, @[@"base_info", @"baseInfo"], @"hasBaseInfo");
    r8 = hook_or_fn_0x23e2a8(((r7 == 0) ? r6 : r7), @[@"base_info", @"baseInfo"], @"hasBaseInfo");
    r9 = hook_or_fn_0x23ea8c(target, r8, @"hasBaseInfo");
    if (!r9) goto label_0x23e118;
    r10 = [(id)r8 mutableCopy];
    r11 = hook_or_fn_0x2466bc(r6, @[@"fans_club", @"fansClub"], @"hasBaseInfo");
    if (!r11) goto label_0x23dec0;
    r12 = [(id)r10 setObject:r11 forKeyedSubscript:@"fans_club"];

label_0x23dec0: ;
    r13 = hook_or_fn_0x2466bc(r6, @[@"pay_grade", @"payGrade"]);
    if (!r13) goto label_0x23def8;
    r14 = [(id)r10 setObject:r13 forKeyedSubscript:@"pay_grade"];

label_0x23def8: ;
    r15 = [(id)v0 fromUser:r10 target:target anchor:anchor error:0];
    if (!0) goto label_0x23e0f4;
    r16 = [0 level];
    if (!r16) goto label_0x23df78;
    r17 = [0 level];
    r18 = [(id)r15 level];
    r19 = [(id)r17 isEqual:r18];
    if (!r19) goto label_0x23df80;
    r20 = [0 mergeGradeFromResult:r15];

label_0x23df80: ;
    r21 = [NSMutableDictionary dictionary];
    r22 = [0 clubs];
    r23 = [(id)r15 clubs];
    r24 = [(id)r22 arrayByAddingObjectsFromArray:((r23 == 0) ? NSArray0__struct : r23)];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r25) goto label_0x23e0b8;

label_0x23e004: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x23e014;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x23e014: ;
    r27 = [v8[0] objectForKeyedSubscript:@"anchorUID"];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x23e04c;
    r29 = [v8[0] objectForKeyedSubscript:@"anchorUID"];
    goto label_0x23e090;

label_0x23e04c: ;
    r30 = [v8[0] objectForKeyedSubscript:@"clubName"];
    r31 = [@"name:" stringByAppendingString:r30];
    r32 = [(id)r21 setObject:v8[0] forKeyedSubscript:r31];
    if ((0 + 1) < r25) goto label_0x23e008;
    r33 = [(id)r24 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r33) goto label_0x23e004;
    r34 = [(id)r21 allValues];
    r35 = [0 setClubs:r34];
    goto label_0x23e0fc;

label_0x23e118: ;
    if (!r27) goto label_0x23e140;
    if (r27) goto label_0x23e140;
    r36 = hook_or_fn_0x246dd8(409, @"暂未取得对应用户的资料，请稍后重试。");
    *r27 = r36;
    if ((*stack_chk_guard) != v8) goto label_0x23e170;
    return r27;

label_0x23e170: ;

label_0x23df78: ;
label_0x23e008: ;
label_0x23e090: ;
label_0x23e0b8: ;
label_0x23e0f4: ;
label_0x23e0fc: ;
label_0x23e140: ;
    return (id)DYVal();
}

// [0x23f178..0x23f3a0]
- (void)mergeGradeFromResult:(id)mergeGradeFromResult {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v30;
    r1 = [mergeGradeFromResult level];
    r2 = hook_or_fn_0x246c08(r1, v30, mergeGradeFromResult);
    if (!r2) goto label_0x23f390;
    r3 = [(id)r2 integerValue];
    if (r3 > 0x3e8) goto label_0x23f390;
    r4 = [self person];
    r5 = [mergeGradeFromResult person];
    r6 = hook_or_fn_0x23ea8c(r4, r5, mergeGradeFromResult);
    if (!r6) goto label_0x23f390;
    r7 = [self level];
    r8 = hook_or_fn_0x246c08(r7, r5, mergeGradeFromResult);
    r9 = [(id)r8 isEqual:r2];
    r10 = [mergeGradeFromResult minimum];
    r11 = hook_or_fn_0x246c08(r10, r5, r2);
    r12 = [mergeGradeFromResult maximum];
    r13 = hook_or_fn_0x246c08(r12, r5, r2);
    if (!r11) goto label_0x23f2b0;
    if (!((r13 == 0) & 1)) goto label_0x23f2e4;

label_0x23f288: ;
    r14 = [self maximum];
    r15 = hook_or_fn_0x246c08(r14);
    goto label_0x23f2ec;

label_0x23f2b0: ;
    if (!(r11 & 1)) goto label_0x23f2e0;
    r16 = [self minimum];
    r17 = hook_or_fn_0x246c08(r16);
    if (!r13) goto label_0x23f288;
    goto label_0x23f2e4;

label_0x23f2e0: ;

label_0x23f2ec: ;
    if (!0) goto label_0x23f320;
    if (!r13) goto label_0x23f320;
    r18 = [(id)r13 longLongValue];
    r19 = [0 longLongValue];
    if (r18 > r19) goto label_0x23f320;
    r20 = hook_or_fn_0x23ee5c(r11, r13);
    r21 = [self setLevel:r2];
    r22 = [(id)r20 objectForKeyedSubscript:@"minimum"];
    r23 = [self setMinimum:r22];
    r24 = [(id)r20 objectForKeyedSubscript:@"maximum"];
    r25 = [self setMaximum:r24];
    return;

label_0x23f2e4: ;
label_0x23f320: ;
label_0x23f390: ;
    return;
}

// [0x23f3a0..0x23fba0]
- (id)shareText {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    r1 = [self person];
    r2 = hook_or_fn_0x23efbc(r1, v30);
    r3 = [self person];
    r4 = [(id)r3 objectForKeyedSubscript:@"uid"];
    r5 = hook_or_fn_0x246b88(r4, v30, @"uid");
    r6 = [@"UID：" stringByAppendingString:r5];
    r7 = [NSMutableArray arrayWithObjects:r2];
    r8 = [self person];
    r9 = [(id)r8 objectForKeyedSubscript:@"handle"];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x23f4f0;
    r11 = [self person];
    r12 = [(id)r11 objectForKeyedSubscript:@"handle"];
    r13 = [@"抖音号：" stringByAppendingString:r12];
    r14 = [(id)r7 addObject:r13];

label_0x23f4f0: ;
    r15 = [self level];
    if (!r15) goto label_0x23f544;
    r16 = [self level];
    r17 = [NSString stringWithFormat:@"消费等级：Lv.%@"];
    goto label_0x23f54c;

label_0x23f544: ;
    r18 = [(id)r7 addObject:@"消费等级：未返回"];
    if (!r15) goto label_0x23f55c;
    r19 = [self level];
    if (!r19) goto label_0x23f5b8;
    r20 = [self minimum];
    r21 = [self maximum];
    r22 = hook_or_fn_0x23fcac(r20, r21, @"消费等级：未返回");
    r23 = [(id)r7 addObject:r22];

label_0x23f5b8: ;
    r24 = [self clubs];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r25) goto label_0x23f768;

label_0x23f5f8: ;

label_0x23f5fc: ;
    if ((*v8) == (*v8)) goto label_0x23f60c;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x23f60c: ;
    r27 = [v8[0] objectForKeyedSubscript:@"anchorName"];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x23f644;
    r29 = [v8[0] objectForKeyedSubscript:@"anchorName"];
    goto label_0x23f688;

label_0x23f644: ;
    r30 = [v8[0] objectForKeyedSubscript:@"clubName"];
    r31 = [(id)r30 length];
    r32 = [v8[0] objectForKeyedSubscript:((r31 == 0) ? @"anchorUID" : @"clubName")];
    r33 = [v8[0] objectForKeyedSubscript:@"level"];
    if (!r33) goto label_0x23f6fc;
    r34 = [v8[0] objectForKeyedSubscript:@"level"];
    r35 = [(id)r34 stringValue];
    r36 = [@"Lv." stringByAppendingString:r35];
    goto label_0x23f704;

label_0x23f6fc: ;

label_0x23f704: ;
    r37 = [NSString stringWithFormat:@"%@ · 灯牌 %@"];
    r38 = [(id)r7 addObject:r37];
    if (!r33) goto label_0x23f73c;
    if ((0 + 1) < r25) goto label_0x23f5fc;
    r39 = [(id)r24 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r39) goto label_0x23f5f8;
    r40 = [self libraryRows];
    r41 = [(id)r40 sortedArrayUsingComparator:__global_block_0x23fdd8];
    r42 = [(id)r41 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r42) goto label_0x23fa9c;

label_0x23f7d4: ;
    if ((*v8) == (*r25)) goto label_0x23f7e4;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x23f7e4: ;
    r44 = [v8[0] objectForKeyedSubscript:@"state"];
    r45 = [(id)r44 isEqual:@"confirmed"];
    if (!r45) goto label_0x23fa84;
    r46 = [v8[0] objectForKeyedSubscript:@"entry"];
    r47 = hook_or_fn_0x23efbc(r46, @"entry");
    r48 = [NSMutableArray arrayWithObject:r47];
    r49 = [v8[0] objectForKeyedSubscript:@"clubState"];
    r50 = [(id)r49 isEqual:@"joined"];
    if (!r50) goto label_0x23f8ec;
    r51 = [v8[0] objectForKeyedSubscript:@"clubLevel"];
    if (!r51) goto label_0x23f8fc;
    r52 = [v8[0] objectForKeyedSubscript:@"clubLevel"];
    r53 = [NSString stringWithFormat:@"灯牌 Lv.%@"];
    goto label_0x23f904;

label_0x23f8ec: ;
    goto label_0x23f9ac;

label_0x23f8fc: ;

label_0x23f904: ;
    r54 = [(id)r48 addObject:v2];
    if (!r51) goto label_0x23f91c;
    r55 = [v8[0] objectForKeyedSubscript:@"light"];
    r56 = [(id)r55 isEqual:@"lit"];
    if ((r56 & 1)) goto label_0x23f99c;
    r57 = [v8[0] objectForKeyedSubscript:@"light"];
    r58 = [(id)r57 isEqual:@"unlit"];
    r59 = [(id)r48 addObject:((r58 != 0) ? @"未点亮" : @"亮灭未确认")];
    if ((r56 & 1)) goto label_0x23f9a8;

label_0x23f9ac: ;
    r60 = [v8[0] objectForKeyedSubscript:@"memberState"];
    r61 = [(id)r60 isEqual:@"member"];
    if (!r61) goto label_0x23fa2c;
    r62 = [v8[0] objectForKeyedSubscript:(*r25)];
    if (!r62) goto label_0x23fa38;
    r63 = [v8[0] objectForKeyedSubscript:(*r25)];
    r64 = [NSString stringWithFormat:@"专属会员 Lv.%@"];
    goto label_0x23fa40;

label_0x23fa2c: ;
    goto label_0x23fa5c;

label_0x23fa38: ;
    r65 = [(id)r48 addObject:@"专属会员"];
    if (!r62) goto label_0x23fa58;

label_0x23fa5c: ;
    r66 = [(id)r48 componentsJoinedByString:@" · "];
    r67 = [(id)r7 addObject:r66];
    if ((0 + 1) < r42) goto label_0x23f7d8;
    r68 = [(id)r41 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r68) goto label_0x23f7d4;
    r69 = [self notice];
    r70 = [(id)r69 length];
    if (!r70) goto label_0x23fadc;
    r71 = [self notice];
    r72 = [(id)r7 addObject:r71];

label_0x23fadc: ;
    r73 = [NSDateFormatter new];
    r74 = [(id)r73 setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    r75 = [self date];
    if (!r75) goto label_0x23fb60;
    r76 = [self date];
    r77 = [(id)r73 stringFromDate:r76];
    r78 = [@"查询时间：" stringByAppendingString:r77];
    r79 = [(id)r7 addObject:r78];

label_0x23fb60: ;
    r80 = [(id)r7 componentsJoinedByString:@"\n"];
    if ((*stack_chk_guard) != v8) goto label_0x23fb9c;
    return r80;

label_0x23fb9c: ;

label_0x23f54c: ;
label_0x23f55c: ;
label_0x23f688: ;
label_0x23f73c: ;
label_0x23f768: ;
label_0x23f7d8: ;
label_0x23f91c: ;
label_0x23f99c: ;
label_0x23f9a8: ;
label_0x23fa40: ;
label_0x23fa58: ;
label_0x23fa84: ;
label_0x23fa9c: ;
    return (id)DYVal();
}

// [0x23fba0..0x23fba4]
- (id)person {
    return self->_person;
}

// [0x23fba4..0x23fba8]
- (void)setPerson:(id)person {
    self->_person = person;
    return;
}

// [0x23fba8..0x23fbac]
- (id)anchor {
    return self->_anchor;
}

// [0x23fbac..0x23fbb0]
- (void)setAnchor:(id)anchor {
    self->_anchor = anchor;
    return;
}

// [0x23fbb0..0x23fbb4]
- (id)level {
    return self->_level;
}

// [0x23fbb4..0x23fbd0]
- (void)setLevel:(id)level {
    self->_level = level;
    return;
}

// [0x23fbd0..0x23fbd4]
- (id)minimum {
    return self->_minimum;
}

// [0x23fbd4..0x23fbf0]
- (void)setMinimum:(id)minimum {
    self->_minimum = minimum;
    return;
}

// [0x23fbf0..0x23fbf4]
- (id)maximum {
    return self->_maximum;
}

// [0x23fbf4..0x23fc10]
- (void)setMaximum:(id)maximum {
    self->_maximum = maximum;
    return;
}

// [0x23fc10..0x23fc14]
- (id)clubs {
    return self->_clubs;
}

// [0x23fc14..0x23fc18]
- (void)setClubs:(id)clubs {
    self->_clubs = clubs;
    return;
}

// [0x23fc18..0x23fc1c]
- (id)date {
    return self->_date;
}

// [0x23fc1c..0x23fc38]
- (void)setDate:(id)date {
    self->_date = date;
    return;
}

// [0x23fc38..0x23fc3c]
- (id)notice {
    return self->_notice;
}

// [0x23fc3c..0x23fc40]
- (void)setNotice:(id)notice {
    self->_notice = notice;
    return;
}

// [0x23fc40..0x23fc44]
- (id)source {
    return self->_source;
}

// [0x23fc44..0x23fc48]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x23fc48..0x23fc4c]
- (id)libraryRows {
    return self->_libraryRows;
}

// [0x23fc4c..0x23fc50]
- (void)setLibraryRows:(id)libraryRows {
    self->_libraryRows = libraryRows;
    return;
}

// [0x23fc50..0x23fc54]
- (NSUInteger)libraryTotal {
    return self->_libraryTotal;
}

// [0x23fc54..0x23fc58]
- (void)setLibraryTotal:(NSUInteger)libraryTotal {
    self->_libraryTotal = libraryTotal;
    return;
}

// [0x23fc58..0x23fc5c]
- (NSUInteger)libraryCompleted {
    return self->_libraryCompleted;
}

// [0x23fc5c..0x23fc60]
- (void)setLibraryCompleted:(NSUInteger)libraryCompleted {
    self->_libraryCompleted = libraryCompleted;
    return;
}

// [0x23fc60..0x23fc64]
- (NSUInteger)libraryUnknown {
    return self->_libraryUnknown;
}

// [0x23fc64..0x23fc68]
- (void)setLibraryUnknown:(NSUInteger)libraryUnknown {
    self->_libraryUnknown = libraryUnknown;
    return;
}

// [0x23fc68..0x23fc6c]
- (BOOL)libraryComplete {
    return self->_libraryComplete;
}

// [0x23fc6c..0x23fc70]
- (void)setLibraryComplete:(BOOL)libraryComplete {
    self->_libraryComplete = libraryComplete;
    return;
}

// [0x23fc70..0x23fcac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
