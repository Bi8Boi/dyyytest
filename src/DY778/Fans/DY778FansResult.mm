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
    r1 = DYMsg(*(arg0 + 0x20), @selector(nextBatch:), arg0[0x28]);
    return *(arg0 + 0x20);
}

// [0x23cc34..0x23cc58]
DYVal hook_or_fn_0x23cc34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pause));
    return *(arg0 + 0x20);
}

// [0x23cc58..0x23cd44] // Refs: NSString
DYVal hook_or_fn_0x23cc58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(generation));
    if (arg0[0x30] != r1) goto label_0x23cd30;
    r2 = DYMsg(*(arg0 + 0x28), @selector(current));
    if (!r2) goto label_0x23cd28;
    r3 = DYMsg(*(arg0 + 0x28), @selector(progressToken));
    r4 = DYMsg(arg0[0x20], @selector(count));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"添加中 0/%lu");
    r6 = hook_or_fn_0x192958(@"fans-library", r3, r5, &local_0x8);
    r7 = DYMsg(*(arg0 + 0x28), @selector(nextBatch:), arg0[0x30]);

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
    r1 = DYMsg(*(arg0 + 0x20), @selector(pause));
    return *(arg0 + 0x20);
}

// [0x23cd68..0x23cdb4]
DYVal hook_or_fn_0x23cd68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (arg0[0x28] != r1) goto label_0x23cda0;
    r2 = DYMsg(*(arg0 + 0x20), @selector(current));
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
    r1 = DYMsg(*(arg0 + 0x28), @selector(generation));
    if (arg0[0x30] != r1) goto label_0x23cfc8;
    r2 = DYMsg(*(arg0 + 0x28), @selector(index));
    if (r2 != arg0[0x38]) goto label_0x23cfc8;
    r3 = DYMsg(*(arg0 + 0x28), @selector(current));
    if (!r3) goto label_0x23cfc8;
    r4 = DYMsg(*(arg0 + 0x28), @selector(busyKind));
    r5 = DYMsg(r4, @selector(isEqual:), @"profiles");
    if (!r5) goto label_0x23cfc8;
    r6 = hook_or_fn_0x30da50(arg2, arg1, @"profiles", v30);
    if (!r6) goto label_0x23ce64;
    r7 = DYMsg(*(arg0 + 0x28), @selector(stop));
    r8 = DYMsg(*(arg0 + 0x28), @selector(setStatus:), ((r6 == 0x1ad) ? DYVal(@"请求频繁已暂停" ) : DYVal(@"更新已暂停")));
    r9 = DYMsg(*(arg0 + 0x28), @selector(updateStatus));
    goto label_0x23cfc8;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg1, r10, ((r6 == 0x1ad) ? DYVal(@"请求频繁已暂停" ) : DYVal(@"更新已暂停")), v30);
    if (arg2) goto label_0x23cf70;
    if (!(r11 & 1)) goto label_0x23cf70;
    r12 = DYMsg(arg1, @selector(mutableCopy));
    r13 = DYMsg(*(arg0 + 0x28), @selector(draft));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r14) goto label_0x23cf60;

label_0x23ceac: ;

label_0x23ceb0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x23cec0;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x23cec0: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r17 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"id");
    r18 = DYMsg(r16, @selector(isEqual:), r17);
    if (r18) goto label_0x23cf30;
    if ((0 + 1) < r14) goto label_0x23ceb0;
    r19 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r19) goto label_0x23ceac;
    goto label_0x23cf60;

label_0x23cf30: ;
    r20 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"enabled");
    r21 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), ((r20 == 0) ? DYVal(kCFBooleanTrue ) : DYVal(r20)), @"enabled");
    r22 = DYMsg(*(arg0 + 0x28), @selector(replaceEntry:), r12);
    r23 = DYMsg(*(arg0 + 0x28), @selector(index));
    r24 = DYMsg(*(arg0 + 0x28), @selector(setIndex:), (r23 + 1));
    r25 = DYCallSDK(dispatch_time, 0, 0x35a4e900, (r23 + 1), @"enabled");
    r26 = DYCallSDK(dispatch_after, r25, dispatch_main_q, &local_0x20, @"enabled");
    if (stack_chk_guard != arg0[0x30]) goto label_0x23cfe4;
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
    r1 = DYMsg(*(arg0 + 0x20), @selector(nextProfile:), arg0[0x28]);
    return *(arg0 + 0x20);
}

// [0x23d00c..0x23d038]
DYVal hook_or_fn_0x23d00c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(beginBatch:), arg1);
    return *(arg0 + 0x20);
}

// [0x23d038..0x23d0c8] // Refs: NSNumber
DYVal hook_or_fn_0x23d038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(current));
    if (!r1) goto label_0x23d0c0;
    r2 = DYMsg(arg0[0x20], @selector(mutableCopy));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), arg2);
    r4 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r3, @"enabled");
    r5 = DYMsg(*(arg0 + 0x28), @selector(setDirty:), 1);
    r6 = DYMsg(*(arg0 + 0x28), @selector(replaceEntry:), r2);
    return r2;

label_0x23d0c0: ;
    return v0;
}

// [0x23d0c8..0x23d0ec]
DYVal hook_or_fn_0x23d0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(removeEntry:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x23d0ec..0x23d13c]
DYVal hook_or_fn_0x23d0ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"id");
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    return r3;
}

// [0x23d13c..0x23d18c]
DYVal hook_or_fn_0x23d13c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"id");
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    return r3;
}

// [0x23d18c..0x23d1dc]
DYVal hook_or_fn_0x23d18c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"id");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"id");
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    return r3;
}

// [0x23d1dc..0x23d264] // Refs: NSArray, NSIndexPath
DYVal hook_or_fn_0x23d1dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0[0x20], @selector(tableView));
    r2 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), 1, 0);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    r4 = DYMsg(r1, @selector(reloadRowsAtIndexPaths:withRowAnimation:), r3, 5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x23d260;
    return r1;

label_0x23d260: ;
    return (DYVal)DYVal();
}

// [0x23d264..0x23d290]
DYVal hook_or_fn_0x23d264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(tableView));
    r2 = DYMsg(r1, @selector(reloadData));
    return r1;
}

// [0x23d290..0x23d2ac] // Refs: DY778FansLibraryEditor
DYVal hook_or_fn_0x23d290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("DY778FansLibraryEditor"), @selector(new));
    return r1;
}

// [0x23e174..0x23e224] // Refs: NSDictionary
DYVal hook_or_fn_0x23e174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x23e1bc;
    r3 = hook_or_fn_0x2465d8(arg0, @"data", arg2, arg3);
    goto label_0x23e20c;

label_0x23e1bc: ;
    r4 = hook_or_fn_0x2465d8(arg0, @"hasData_p");
    if (!r4) goto label_0x23e20c;
    r5 = DYMsg(r4, @selector(boolValue));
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
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x23e274;
    r2 = hook_or_fn_0x2465d8(arg0, arg2, arg2, arg3);
    if (!r2) goto label_0x23e278;
    r3 = DYMsg(r2, @selector(boolValue));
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
    r4 = DYMsg(r3, @selector(isEqual:), @"111111");
    if (!(r4 & 1)) goto label_0x23e340;
    goto label_0x23e4ec;

label_0x23e338: ;
    goto label_0x23e4f4;
    r5 = DYMsg(@[@"uid", @"userID", @"id_str", @"idStr", @"id_p", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (!r5) goto label_0x23e3dc;

label_0x23e370: ;

label_0x23e374: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x23e384;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"uid", @"userID", @"id_str", @"idStr", @"id_p", @"id"]);

label_0x23e384: ;
    r7 = hook_or_fn_0x2465d8(r1, v8[0]);
    r8 = hook_or_fn_0x246b88(r7, v8[0]);
    r9 = hook_or_fn_0x246c80(r8, v8[0]);
    if ((r9 & 1)) goto label_0x23e3e4;
    if ((0 + 1) < r5) goto label_0x23e374;
    r10 = DYMsg(@[@"uid", @"userID", @"id_str", @"idStr", @"id_p", @"id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (r10) goto label_0x23e370;
    goto label_0x23e3e4;

label_0x23e3dc: ;
    r11 = DYMsg(@[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x380, 16);
    if (!r11) goto label_0x23e480;

label_0x23e414: ;

label_0x23e418: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x23e428;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"]);

label_0x23e428: ;
    r13 = hook_or_fn_0x2465d8(r1, v8[0]);
    r14 = hook_or_fn_0x246b88(r13, v8[0]);
    r15 = hook_or_fn_0x246ce8(r14, v8[0]);
    if ((r15 & 1)) goto label_0x23e488;
    if ((0 + 1) < r11) goto label_0x23e418;
    r16 = DYMsg(@[@"secUID", @"sec_uid", @"sec_user_id", @"secUserID", @"secUid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x380, 16);
    if (r16) goto label_0x23e414;
    goto label_0x23e488;

label_0x23e480: ;
    r17 = DYMsg(@"", @selector(length));
    if (r17) goto label_0x23e49c;
    r18 = DYMsg(@"", @selector(length));
    if (!r18) goto label_0x23e4e0;

label_0x23e49c: ;
    r19 = DYMsg(@"", @selector(isEqual:), @"111111");
    if ((r19 & 1)) goto label_0x23e4e0;
    r20 = DYMsg(@"", @selector(isEqual:), @"111111");
    if ((r20 & 1)) goto label_0x23e4e0;
    r21 = hook_or_fn_0x2465d8(r1, @"is_anonymous", @"111111");
    r22 = DYMsg(r21, @selector(boolValue));
    if (!(r22 & 1)) goto label_0x23e50c;

label_0x23e4e0: ;
    if (stack_chk_guard != v8) goto label_0x23ea88;
    return 0;
    r23 = DYMsg(@[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"display_id", @"customID", @"short_id", @"shortID", @"shortId"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x300, 16);
    if (!r23) goto label_0x23e5e0;

label_0x23e544: ;

label_0x23e548: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x23e558;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"display_id", @"customID", @"short_id", @"shortID", @"shortId"]);

label_0x23e558: ;
    r25 = hook_or_fn_0x2465d8(r1, v8[0]);
    r26 = hook_or_fn_0x246b88(r25, v8[0]);
    r27 = hook_or_fn_0x23ec40(r26, v8[0]);
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x23e5ac;
    r29 = DYMsg(r27, @selector(isEqual:), @"0");
    if (!r29) goto label_0x23e5d4;
    if ((0 + 1) < r23) goto label_0x23e548;
    r30 = DYMsg(@[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"display_id", @"customID", @"short_id", @"shortID", @"shortId"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x300, 16);
    if (r30) goto label_0x23e544;

label_0x23e5d4: ;
    goto label_0x23e5e8;

label_0x23e5e0: ;
    r31 = DYMsg(@"", @selector(length));
    if (!r31) goto label_0x23e5f8;
    goto label_0x23e664;

label_0x23e5f8: ;
    r32 = hook_or_fn_0x24683c(r1, @"uniqueIDForShow", NSArray0__struct);
    r33 = hook_or_fn_0x246b88(r32, @"uniqueIDForShow", NSArray0__struct);
    r34 = hook_or_fn_0x23ec40(r33, @"uniqueIDForShow", NSArray0__struct);
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x23e65c;
    r36 = DYMsg(r34, @selector(isEqual:), @"0");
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
    r43 = DYMsg(objc_getClass("NSString"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43);
    if (!(r44 & 1)) goto label_0x23e748;
    r45 = DYMsg(r42, @selector(length));
    if (v8) goto label_0x23e748;
    r46 = DYMsg(r42, @selector(dataUsingEncoding:), 4);
    r47 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r46, 0, 0);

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
    r57 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2c0, &local_0x280, 8);
    r58 = DYMsg(r57, @selector(mutableCopy));
    r59 = hook_or_fn_0x2465d8(r1, @"lookupHandles", &local_0x2c0, &local_0x280);
    r60 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, r59, r60, &local_0x2c0, &local_0x280);
    if (!(r61 & 1)) goto label_0x23e9d0;
    r62 = DYMsg(r59, @selector(count));
    if (r62 > 16) goto label_0x23e9d0;
    r63 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r64 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (!r64) goto label_0x23e9a4;

label_0x23e944: ;

label_0x23e948: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x23e958;
    r65 = DYCallSDK(objc_enumerationMutation, r59);

label_0x23e958: ;
    r66 = DYMsg(objc_getClass("NSString"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r66);
    if (!(r67 & 1)) goto label_0x23e98c;
    r68 = DYMsg(v8[0], @selector(UTF8String));
    r69 = DYMsg(v8[0], @selector(lengthOfBytesUsingEncoding:), 4);
    r70 = hook_or_fn_0x24106c(r68, r69, 4);
    if (!r70) goto label_0x23e98c;
    r71 = DYMsg(r63, @selector(addObject:), v8[0]);
    if ((0 + 1) < r64) goto label_0x23e948;
    r72 = DYMsg(r59, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (r72) goto label_0x23e944;
    r73 = DYMsg(r63, @selector(count));
    if (!r73) goto label_0x23e9cc;
    r74 = DYMsg(r63, @selector(copy));
    r75 = DYMsg(r58, @selector(setObject:forKeyedSubscript:), r74, @"lookupHandles");
    r76 = DYMsg(@{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]}, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
    if (!r76) goto label_0x23ea70;

label_0x23e9f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x23ea08;
    r77 = DYCallSDK(objc_enumerationMutation, @{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]});

label_0x23ea08: ;
    r78 = DYMsg(@{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]}, @selector(objectForKeyedSubscript:), v8[0]);
    r79 = hook_or_fn_0x2466bc(r1, r78, v8[0]);
    r80 = hook_or_fn_0x246c08(r79, r78, v8[0]);
    if (!r80) goto label_0x23ea54;
    r81 = DYMsg(r58, @selector(setObject:forKeyedSubscript:), r80, v8[0]);
    if ((0 + 1) < r76) goto label_0x23e9fc;
    r82 = DYMsg(@{@"followers": @[@"followers", @"follower_count", @"followerCount"], @"following": @[@"following", @"following_count", @"followingCount"], @"likes": @[@"likes", @"total_favorited", @"totalFavorited"], @"works": @[@"works", @"aweme_count", @"awemeCount"]}, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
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
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(r1, @selector(isEqual:), @"111111");
    if (!(r2 & 1)) goto label_0x23eae0;
    goto label_0x23eb10;

label_0x23eae0: ;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");
    r4 = DYMsg(r3, @selector(isEqual:), @"111111");
    if (!(r4 & 1)) goto label_0x23eb24;

label_0x23eb0c: ;
    return arg0;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x246c80(r5, @"uid");
    if (!r6) goto label_0x23eb60;
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r8 = hook_or_fn_0x246c80(r7, @"uid");
    goto label_0x23eb64;

label_0x23eb60: ;
    r9 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secUID");
    r10 = hook_or_fn_0x246ce8(r9, @"secUID");
    if (!r10) goto label_0x23ebbc;
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");
    r12 = hook_or_fn_0x246ce8(r11, @"secUID");
    if ((0 & 1)) goto label_0x23ebcc;
    if (!r12) goto label_0x23eb0c;
    goto label_0x23ec0c;
    if (!0) goto label_0x23eb10;

label_0x23ebcc: ;
    r13 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r15 = DYMsg(r13, @selector(isEqual:), r14);
    if (!r15) goto label_0x23eb10;
    if (!(0 & 1)) goto label_0x23eb10;

label_0x23ec0c: ;
    r16 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secUID");
    r17 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");
    r18 = DYMsg(r16, @selector(isEqual:), r17);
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r1);
    return r2;
}

// [0x23ec94..0x23ee5c] // Refs: NSArray, NSString, NSURL
DYVal hook_or_fn_0x23ec94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x23ecd8;
    r3 = DYMsg(arg0, @selector(absoluteString));

label_0x23ecd8: ;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x23ed5c;
    r6 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r3);
    r7 = DYMsg(r6, @selector(scheme));
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(isEqual:), @"https");
    if (!r9) goto label_0x23ed7c;
    r10 = DYMsg(r6, @selector(host));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x23ed50;
    r12 = DYMsg(r3, @selector(length));
    goto label_0x23ed80;

label_0x23ed5c: ;
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r3, r13);
    if (!(r14 & 1)) goto label_0x23ed8c;
    goto label_0x23eda8;
    goto label_0x23ee38;

label_0x23ed8c: ;
    r15 = hook_or_fn_0x2466bc(r3, @[@"url_list", @"urlListArray", @"originURLList", @"URLList", @"urlList"]);

label_0x23eda8: ;
    r16 = DYMsg(g_data_0x753b30, @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x23ee28;
    r18 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r18) goto label_0x23ee30;

label_0x23edd0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x23ede0;
    r19 = DYCallSDK(objc_enumerationMutation, r15);
    r20 = DYMsg(r8[0xb88], @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r20);
    if (!(r21 & 1)) goto label_0x23ee0c;
    r22 = hook_or_fn_0x23ec94((*DYVal(v8))[0], r20);
    r23 = DYMsg(r22, @selector(length));
    if (r23) goto label_0x23ee34;
    if ((0 + 1) < r18) goto label_0x23edd4;
    r24 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r24) goto label_0x23edd0;
    goto label_0x23ee34;
    goto label_0x23ee3c;

label_0x23ee34: ;

label_0x23ee38: ;
    if (stack_chk_guard != v8) goto label_0x23ee58;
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
    r3 = DYMsg(r2, @selector(longLongValue));
    r4 = DYMsg(r1, @selector(longLongValue));
    if (r3 <= r4) goto label_0x23eee0;
    goto label_0x23ef44;
    r5 = DYMsg(r1, @selector(longLongValue));
    if (r5 < 1) goto label_0x23eef8;
    if (!r2) goto label_0x23ef28;
    r6 = DYMsg(r2, @selector(longLongValue));
    if (!r6) goto label_0x23ef28;

label_0x23eef8: ;
    if (r1) goto label_0x23ef20;
    r7 = DYMsg(r2, @selector(longLongValue));
    if (r7 < 1) goto label_0x23ef20;
    goto label_0x23ef40;
    goto label_0x23ef54;

label_0x23ef28: ;

label_0x23ef40: ;

label_0x23ef44: ;
    r8 = DYMsg(v0, @selector(dictionaryWithObjects:forKeys:count:), v2, v3, v4);
    if (stack_chk_guard != v8) goto label_0x23ef7c;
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
    r1 = DYMsg(arg0[0x20], @selector(addObject:), arg2);
    r2 = DYMsg(arg0[0x20], @selector(count));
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
    r1 = DYMsg(@[@"name", @"handle", @"uid", @"secUID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r1) goto label_0x23f070;

label_0x23effc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x23f00c;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"name", @"handle", @"uid", @"secUID"]);
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x246b88(r3, (*DYVal(v8))[0]);
    r5 = DYMsg(r4, @selector(length));
    if (r5) goto label_0x23f058;
    if ((0 + 1) < r1) goto label_0x23f000;
    r6 = DYMsg(@[@"name", @"handle", @"uid", @"secUID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r6) goto label_0x23effc;
    goto label_0x23f078;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    goto label_0x23f078;

label_0x23f070: ;
    if (stack_chk_guard != v8) goto label_0x23f090;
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
    r1 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"level");
    r2 = DYMsg(r1, @selector(integerValue));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r2);
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"level");
    r5 = DYMsg(r4, @selector(integerValue));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r7 = DYMsg(r3, @selector(compare:), r6);
    if (r7) goto label_0x23f164;
    r8 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"clubName");
    r9 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"clubName");
    r10 = DYMsg(r8, @selector(compare:), r9);
    return r10;

label_0x23f164: ;
    return (DYVal)DYVal();
}

// [0x23fcac..0x23fdd8] // Refs: NSString
DYVal hook_or_fn_0x23fcac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x23ee5c(arg0, arg1, v30, arg3);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x23fd24;
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"minimum");
    if (!r3) goto label_0x23fd30;
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"minimum");
    r5 = hook_or_fn_0x23fee8(r4, arg1, @"minimum", arg3);
    goto label_0x23fd38;

label_0x23fd24: ;
    goto label_0x23fdc8;

label_0x23fd30: ;
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"maximum");
    if (!r6) goto label_0x23fd80;
    r7 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"maximum");
    r8 = hook_or_fn_0x23fee8(r7, @"maximum");
    goto label_0x23fd88;

label_0x23fd80: ;

label_0x23fd88: ;
    r9 = DYMsg(@"等级钻石区间暂未返回\n非实际消费金额", @selector(stringWithFormat:), @"等级钻石区间\n下限：%@\n上限：%@\n非实际消费金额");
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
    r1 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"clubLevel");
    r2 = DYMsg(r1, @selector(integerValue));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r2);
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"clubLevel");
    r5 = DYMsg(r4, @selector(integerValue));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r5);
    r7 = DYMsg(r3, @selector(compare:), r6);
    if (r7) goto label_0x23fed4;
    r8 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"id");
    r9 = hook_or_fn_0x246b88(r8, arg1, @"id", arg3);
    r10 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"id");
    r11 = hook_or_fn_0x246b88(r10, arg1, @"id", arg3);
    r12 = DYMsg(r9, @selector(compare:), r11);
    return r12;

label_0x23fed4: ;
    return (DYVal)DYVal();
}

// [0x23fee8..0x23ff64]
DYVal hook_or_fn_0x23fee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = DYMsg(arg0, @selector(stringValue));
    r2 = DYMsg(r1, @selector(mutableCopy));
    r3 = DYMsg(r2, @selector(length));

label_0x23ff24: ;
    if (cond <= 0) goto label_0x23ff38;
    r4 = DYMsg(r2, @selector(insertString:atIndex:), @",", (r3 - 3));
    goto label_0x23ff24;

label_0x23ff38: ;
    r5 = DYMsg(r2, @selector(stringByAppendingString:), @" 钻石");
    return r5;
}

// [0x23ff64..0x240114]
DYVal hook_or_fn_0x23ff64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(scheme));
    r2 = DYMsg(r1, @selector(lowercaseString));
    r3 = DYMsg(r2, @selector(isEqual:), @"https");
    if (!r3) goto label_0x23ffe0;
    r4 = DYMsg(arg0, @selector(user));
    r5 = DYMsg(r4, @selector(length));
    if (r5) goto label_0x23ffdc;
    r6 = DYMsg(arg0, @selector(password));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x240004;

label_0x23ffe8: ;
    if (stack_chk_guard != v8) goto label_0x240110;
    return 0;

label_0x240004: ;
    r8 = DYMsg(arg0, @selector(port));
    if (!r8) goto label_0x240050;
    r9 = DYMsg(arg0, @selector(port));
    r10 = DYMsg(r9, @selector(integerValue));
    if (r10 != 0x1bb) goto label_0x23ffe8;
    goto label_0x240060;

label_0x240060: ;
    r11 = DYMsg(arg0, @selector(host));
    r12 = DYMsg(r11, @selector(lowercaseString));
    r13 = DYMsg(@[@"douyin.com", @"iesdouyin.com", @"amemv.com"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r13) goto label_0x2400fc;

label_0x2400ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2400bc;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"douyin.com", @"iesdouyin.com", @"amemv.com"]);
    r15 = DYMsg(r12, @selector(isEqual:), (*DYVal(v8))[0]);
    if ((r15 & 1)) goto label_0x240104;
    r16 = DYMsg(@".", @selector(stringByAppendingString:), (*DYVal(v8))[0]);
    r17 = DYMsg(r12, @selector(hasSuffix:), r16);
    if ((r17 & 1)) goto label_0x240104;
    if ((0 + 1) < r13) goto label_0x2400b0;
    r18 = DYMsg(@[@"douyin.com", @"iesdouyin.com", @"amemv.com"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x240158;
    r3 = hook_or_fn_0x23ec40(arg0, r1, arg2, v30);
    goto label_0x240160;

label_0x240158: ;
    r4 = DYMsg(@"", @selector(length));
    if (!r4) goto label_0x240174;
    r5 = DYMsg(@"", @selector(length));
    if (r5 <= 0x2000) goto label_0x2401a0;

label_0x240174: ;
    if (!arg2) goto label_0x240a10;

label_0x240180: ;
    r6 = hook_or_fn_0x246dd8(400);
    *arg2 = r6;
    goto label_0x240a14;

label_0x2401a0: ;
    if (arg1 == 2) goto label_0x2401e0;
    r7 = DYMsg(@"", @selector(lowercaseString));
    r8 = DYMsg(r7, @selector(hasPrefix:), @"uid:");
    if (!r8) goto label_0x240290;

label_0x2401e0: ;
    r9 = DYMsg(@"", @selector(lowercaseString));
    r10 = DYMsg(r9, @selector(hasPrefix:), @"uid:");
    if (!(r10 & 1)) goto label_0x240220;
    r11 = DYMsg(@"", @selector(substringFromIndex:), 4);
    r12 = hook_or_fn_0x23ec40(r11, 4);
    goto label_0x240228;
    r13 = hook_or_fn_0x246c80(@"", 4);
    if (!r13) goto label_0x240264;
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x110, &local_0x100, 2);
    goto label_0x240318;

label_0x240264: ;
    if (!arg2) goto label_0x240314;
    r15 = hook_or_fn_0x246dd8(400, @"UID 应为纯数字；主页显示的抖音号请使用“抖音号”模式。");
    *arg2 = r15;
    goto label_0x240318;

label_0x240290: ;
    r16 = DYMsg(@"", @selector(lowercaseString));
    r17 = DYMsg(r16, @selector(hasPrefix:), @"sec_uid:");
    if (!r17) goto label_0x2402e8;
    r18 = DYMsg(@"", @selector(substringFromIndex:), 8);
    r19 = hook_or_fn_0x23ec40(r18, 8);

label_0x2402e8: ;
    r20 = hook_or_fn_0x246ce8(r19);
    if (!r20) goto label_0x240320;
    goto label_0x2409e8;

label_0x240314: ;
    goto label_0x240a14;

label_0x240320: ;
    if (@"" == 1) goto label_0x24093c;
    r21 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"https?://[^\\s<>\\\"，。]+", 1, 0);
    r22 = DYMsg(r19, @selector(length));
    r23 = DYMsg(r21, @selector(firstMatchInString:options:range:), r19, 0, 0);
    if (!r23) goto label_0x2406e8;
    r24 = DYMsg(r23, @selector(range));
    r25 = DYMsg(r19, @selector(substringWithRange:), r24);
    r26 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @".,;!?)）】〕}]");
    r27 = DYMsg(r25, @selector(stringByTrimmingCharactersInSet:), r26);
    r28 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r27);
    r29 = DYMsg(r28, @selector(scheme));
    r30 = DYMsg(r29, @selector(lowercaseString));
    r31 = DYMsg(r30, @selector(isEqual:), @"http");
    if (!r31) goto label_0x24042c;
    r32 = DYMsg(r28, @selector(setScheme:), @"https");

label_0x24042c: ;
    r33 = DYMsg(r28, @selector(URL));
    r34 = hook_or_fn_0x23ff64(r33);
    if (!r34) goto label_0x2406ec;
    r35 = DYMsg(r28, @selector(URL));
    r36 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithURL:resolvingAgainstBaseURL:), r35, 0);
    r37 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r38 = DYMsg(r36, @selector(queryItems));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r39) goto label_0x24054c;

label_0x2404d0: ;

label_0x2404d4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2404e4;
    r40 = DYCallSDK(objc_enumerationMutation, r38);

label_0x2404e4: ;
    r41 = DYMsg(v8[0], @selector(value));
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x240534;
    r43 = DYMsg(v8[0], @selector(value));
    r44 = DYMsg(v8[0], @selector(name));
    r45 = DYMsg(r37, @selector(setObject:forKeyedSubscript:), r43, r44);
    if ((0 + 1) < r39) goto label_0x2404d4;
    r46 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r46) goto label_0x2404d0;
    r47 = DYMsg(r36, @selector(path));
    r48 = DYMsg(r47, @selector(componentsSeparatedByString:), @"/");

label_0x240584: ;
    r49 = DYMsg(r48, @selector(count));
    if ((0 + 1) >= r49) goto label_0x240718;
    r50 = DYMsg(r48, @selector(objectAtIndexedSubscript:), 0);
    r51 = DYMsg(r48, @selector(objectAtIndexedSubscript:), (0 + 1));
    r52 = DYMsg(r50, @selector(isEqual:), @"video");
    if ((r52 & 1)) goto label_0x2405f4;
    r53 = DYMsg(r50, @selector(isEqual:), @"note");
    if ((r53 & 1)) goto label_0x2405f4;
    r54 = DYMsg(r50, @selector(isEqual:), @"slides");
    if (!r54) goto label_0x240628;
    r55 = hook_or_fn_0x246c80(r51, @"slides");
    if (!r55) goto label_0x240628;
    goto label_0x2406b4;

label_0x240628: ;
    r56 = DYMsg(r50, @selector(isEqual:), @"user");
    if (!r56) goto label_0x2406d0;
    r57 = hook_or_fn_0x246ce8(r51, @"user");
    if (!r57) goto label_0x24067c;
    goto label_0x2406b4;
    r58 = hook_or_fn_0x246c80(r51, &local_0x2b0, &local_0x2a0);
    if (!r58) goto label_0x2406d0;

label_0x2406b4: ;
    r59 = DYMsg(v0, @selector(dictionaryWithObjects:forKeys:count:), v2, v3, 2);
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
    r61 = DYMsg(@[@"modal_id", @"aweme_id", @"item_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x200, 16);
    if (!r61) goto label_0x240794;

label_0x240738: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x240750;
    r62 = DYCallSDK(objc_enumerationMutation, @[@"modal_id", @"aweme_id", @"item_id"]);
    r63 = DYMsg(r37, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r64 = hook_or_fn_0x246c80(r63, (*DYVal(v8))[0]);
    if ((r64 & 1)) goto label_0x240864;
    if ((0 + 1) < r61) goto label_0x24073c;
    r65 = DYMsg(@[@"modal_id", @"aweme_id", @"item_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x200, 16);
    if (r65) goto label_0x240738;
    r66 = DYMsg(@[@"sec_uid", @"sec_user_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x140, 16);
    if (!r66) goto label_0x24081c;

label_0x2407b4: ;

label_0x2407b8: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x2407d0;
    r67 = DYCallSDK(objc_enumerationMutation, @[@"sec_uid", @"sec_user_id"]);

label_0x2407d0: ;
    r68 = DYMsg(r37, @selector(objectForKeyedSubscript:), v8[0]);
    r69 = hook_or_fn_0x246ce8(r68, v8[0]);
    if ((r69 & 1)) goto label_0x2408ac;
    if ((0 + 1) < r66) goto label_0x2407b8;
    r70 = DYMsg(@[@"sec_uid", @"sec_user_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x140, 16);
    if (r70) goto label_0x2407b4;

label_0x24081c: ;
    r71 = DYMsg(r37, @selector(objectForKeyedSubscript:), @"user_id");
    r72 = hook_or_fn_0x246c80(r71, @"user_id");
    if (!r72) goto label_0x240a34;
    goto label_0x2408bc;

label_0x24085c: ;
    goto label_0x240920;

label_0x240864: ;
    r73 = DYMsg(r37, @selector(objectForKeyedSubscript:), 0);
    goto label_0x2408e0;

label_0x2408ac: ;

label_0x2408bc: ;
    r74 = DYMsg(v0, @selector(objectForKeyedSubscript:), v2);

label_0x2408c8: ;

label_0x2408e0: ;
    r75 = DYMsg(v0, @selector(dictionaryWithObjects:forKeys:count:), v2, v3, 2);

label_0x240920: ;
    if (r72) goto label_0x240a14;

label_0x24093c: ;
    r76 = DYMsg(r19, @selector(hasPrefix:), @"抖音号：");
    if ((r76 & 1)) goto label_0x24095c;
    r77 = DYMsg(r19, @selector(hasPrefix:), @"抖音号:");
    if (!r77) goto label_0x240988;
    r78 = DYMsg(r19, @selector(substringFromIndex:), 4);
    r79 = hook_or_fn_0x23ec40(r78, 4);

label_0x240988: ;
    r80 = DYMsg(r79, @selector(hasPrefix:), @"@");
    if (!r80) goto label_0x2409b0;
    r81 = DYMsg(r79, @selector(substringFromIndex:), 1);
    r82 = DYMsg(r81, @selector(UTF8String));
    r83 = DYMsg(r81, @selector(lengthOfBytesUsingEncoding:), 4);
    r84 = hook_or_fn_0x24106c(r82, r83, 4);
    if (!r84) goto label_0x240a00;

label_0x2409e8: ;
    r85 = DYMsg(v0, @selector(dictionaryWithObjects:forKeys:count:), v2, v3, 2);
    goto label_0x240a14;

label_0x240a00: ;
    if (!arg2) goto label_0x240a10;
    goto label_0x240180;

label_0x240a10: ;
    if (stack_chk_guard != v8) goto label_0x240a54;
    return 0;

label_0x240a34: ;
    r86 = DYMsg(r35, @selector(absoluteString));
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
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x240c00;
    r2 = hook_or_fn_0x23e2a8(arg0, arg1, v30, arg3);
    if (!r2) goto label_0x240c08;
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"handle");
    r4 = hook_or_fn_0x246b88(r3, arg1, @"handle", arg3);
    r5 = DYMsg(r4, @selector(caseInsensitiveCompare:), arg1);
    if (!r5) goto label_0x240c18;
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"lookupHandles");
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r7) goto label_0x240b40;

label_0x240b04: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x240b14;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x240b14: ;
    r9 = DYMsg(v8[0], @selector(caseInsensitiveCompare:), arg1);
    if (!r9) goto label_0x240c14;
    if ((0 + 1) < r7) goto label_0x240b08;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r10) goto label_0x240b04;
    r11 = DYMsg(@[@"short_id", @"shortID", @"shortId", @"customID", @"unique_id", @"uniqueIDForShow", @"uniqueID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r11) goto label_0x240c08;

label_0x240b74: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x240b84;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"short_id", @"shortID", @"shortId", @"customID", @"unique_id", @"uniqueIDForShow", @"uniqueID"]);
    r13 = hook_or_fn_0x2465d8(arg0, (*DYVal(v8))[0]);
    r14 = hook_or_fn_0x246b88(r13, (*DYVal(v8))[0]);
    r15 = hook_or_fn_0x23ec40(r14, (*DYVal(v8))[0]);
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x240bdc;
    r17 = DYMsg(r15, @selector(isEqual:), @"0");
    if ((r17 & 1)) goto label_0x240bdc;
    r18 = DYMsg(r15, @selector(caseInsensitiveCompare:), arg1);
    if (!r18) goto label_0x240c10;
    if ((0 + 1) < r11) goto label_0x240b78;
    r19 = DYMsg(@[@"short_id", @"shortID", @"shortId", @"customID", @"unique_id", @"uniqueIDForShow", @"uniqueID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r19) goto label_0x240b74;
    goto label_0x240c1c;

label_0x240c00: ;
    goto label_0x240c20;

label_0x240c08: ;
    goto label_0x240c1c;

label_0x240c10: ;

label_0x240c18: ;
    if (stack_chk_guard != v8) goto label_0x240c40;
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
    if (!(*DYVal(arg3))) goto label_0x240e3c;
    *arg3 = ((*DYVal(arg3)) - 1);
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x240cf8;
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r3) goto label_0x240e38;

label_0x240cb0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x240cc0;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x240cc0: ;
    if (!(*DYVal(arg3))) goto label_0x240cf0;
    r5 = hook_or_fn_0x240c44((*DYVal(arg3))[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r3) goto label_0x240cb4;
    r6 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r6) goto label_0x240cb0;

label_0x240cf0: ;
    goto label_0x240e38;

label_0x240cf8: ;
    r7 = hook_or_fn_0x23e2a8(arg0);
    if (!r7) goto label_0x240dc4;
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"uid");
    r9 = DYMsg(r8, @selector(length));
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), ((r9 == 0) ? DYVal(@"secUID" ) : DYVal(@"uid")));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x240dc0;
    r12 = hook_or_fn_0x2466bc(arg0, @[@"userInfo", @"user_info", @"user"], ((r9 == 0) ? DYVal(@"secUID" ) : DYVal(@"uid")));
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf0), &local_0x100, 2);
    r14 = DYMsg(arg1, @selector(setObject:forKeyedSubscript:), r13, r10);
    r15 = DYMsg(@[@"user_list", @"users", @"data", @"items", @"user_info", @"userInfo", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r15) goto label_0x240e38;

label_0x240de4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x240df4;
    r16 = DYCallSDK(objc_enumerationMutation, @[@"user_list", @"users", @"data", @"items", @"user_info", @"userInfo", @"user"]);

label_0x240df4: ;
    if (!(*DYVal(arg3))) goto label_0x240e38;
    r17 = hook_or_fn_0x2465d8(arg0, (*DYVal(arg3))[0]);
    r18 = hook_or_fn_0x240c44(r17, arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r15) goto label_0x240de8;
    r19 = DYMsg(@[@"user_list", @"users", @"data", @"items", @"user_info", @"userInfo", @"user"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r19) goto label_0x240de4;
    if (stack_chk_guard != (*DYVal(arg3))) goto label_0x240e58;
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
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"id");
    r2 = hook_or_fn_0x246b88(r1, arg1, @"id", v30);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x8, 8);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x240f7c;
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r2 = DYMsg(arg0[0x20], @selector(addObject:), r1);
    r3 = DYMsg(arg0[0x20], @selector(count));
    if (r3 < 0x12c) goto label_0x240ff0;
    *arg3 = 1;
    if (stack_chk_guard != stack_chk_guard) goto label_0x241004;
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
    if (((*DYVal(v0)) - 0x30) < 10) goto label_0x2410d0;
    if (((*DYVal(v0)) - 0x2d) == 50) goto label_0x2410e4;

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
    return DYCallSDK(dispatch_once, 0x88bb38, __global_block_0x241804);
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
    r3 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r3) goto label_0x241218;
    return __global_block_invoke_0x24122c(r3);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x24122c);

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
    r2 = DYMsg(g_data_0x88e480, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r3) goto label_0x2412a8;

label_0x241278: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x241288;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x241338((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x24127c;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r6) goto label_0x241278;
    r7 = DYMsg(g_data_0x88e488, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r8) goto label_0x241320;

label_0x2412d4: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2412e4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    if ((r1 & 1)) goto label_0x2412f4;
    r10 = hook_or_fn_0x241484((*DYVal(v8))[0]);

label_0x2412f4: ;
    r11 = DYMsg((*DYVal(v8))[0], @selector(viewIfLoaded));
    r12 = DYMsg(r11, @selector(setNeedsLayout));
    if ((0 + 1) < r8) goto label_0x2412d8;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r13) goto label_0x2412d4;
    if (stack_chk_guard != v8) goto label_0x241334;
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
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be51, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x24143c;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be52, arg2, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be53, arg2, arg3);
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be54, arg2, arg3);
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be55, arg2, arg3);
    if (!r3) goto label_0x2413e0;
    r7 = DYMsg(r3, @selector(doubleValue));
    r8 = DYMsg(arg0, @selector(setAlpha:), d0);

label_0x2413e0: ;
    if (!r4) goto label_0x2413ec;
    r9 = DYMsg(r4, @selector(boolValue));
    r10 = DYMsg(arg0, @selector(setHidden:), r9);

label_0x2413ec: ;
    if (!r5) goto label_0x2413f8;
    r11 = DYMsg(r5, @selector(boolValue));
    r12 = DYMsg(arg0, @selector(setUserInteractionEnabled:), r11);

label_0x2413f8: ;
    if (!r6) goto label_0x241408;
    r13 = DYMsg(r6, @selector(boolValue));
    r14 = DYMsg(arg0, @selector(setAccessibilityElementsHidden:), r13);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be51, 0, 1);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be52, 0, 1);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be53, 0, 1);
    r18 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be54, 0, 1);
    r19 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be55, 0, 1);
    r20 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be56, 0, 1);
    if (!r20) goto label_0x24146c;
    r21 = DYMsg(r20, @selector(integerValue));
    r22 = DYMsg(arg0, @selector(setContentMode:), r21);
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be56, 0, 1);
    r24 = DYMsg(g_data_0x88e480, @selector(removeObject:), arg0);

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
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be58, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x241544;
    r4 = hook_or_fn_0x241678(arg0, 0x88be58, arg2, arg3);
    r5 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be50, 0, 1);
    r6 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be58, 0, 1);
    r7 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be59, 0, 1);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be5a, 0, 1);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be57, kCFBooleanTrue, 1);
    r10 = DYMsg(r1, @selector(collectionViewLayout));
    r11 = DYMsg(r10, @selector(invalidateLayout));
    r12 = DYMsg(arg0, @selector(view));
    r13 = DYMsg(r12, @selector(setNeedsLayout));
    return arg0;

label_0x241544: ;
    return (DYVal)DYVal();
}

// [0x241554..0x241678] // Refs: UICollectionView
DYVal hook_or_fn_0x241554(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x241634;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x24163c;

label_0x2415ac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2415bc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r6);
    if (!(r7 & 1)) goto label_0x24161c;
    if (0) goto label_0x2415e0;

label_0x2415e0: ;
    r8 = DYMsg((*DYVal(v8))[0], @selector(delegate));
    if (r8 == arg0) goto label_0x241650;
    r9 = DYMsg((*DYVal(v8))[0], @selector(dataSource));
    if (r9 == arg0) goto label_0x241654;
    if ((0 + 1) < r4) goto label_0x2415b0;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r10) goto label_0x2415ac;
    goto label_0x241640;

label_0x241634: ;
    goto label_0x24165c;

label_0x24163c: ;
    goto label_0x241658;
    if (stack_chk_guard != v8) goto label_0x241674;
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
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be50, arg2, arg3);
    if (!r2) goto label_0x24170c;
    r3 = DYMsg(r1, @selector(frame));
    r4 = DYMsg(r2, @selector(CGRectValue));
    r5 = hook_or_fn_0x24172c(r4, 0x88be50, arg2, arg3);
    if ((r5 & 1)) goto label_0x24170c;
    r6 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    return r1;

label_0x24170c: ;
    return (DYVal)DYVal();
}

// [0x24172c..0x2417e4]
DYVal hook_or_fn_0x24172c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = DYCallSDK(CGRectGetMinX, v30, arg1, arg2, arg3);
    r2 = DYCallSDK(CGRectGetMinX, r1, arg1, arg2, arg3);
    if (d0 > 0.5) goto label_0x2417a8;
    r3 = DYCallSDK(CGRectGetMinY, r2, arg1, arg2, arg3);
    r4 = DYCallSDK(CGRectGetMinY, r3, arg1, arg2, arg3);
    if (d0 <= 0.5) goto label_0x2417b0;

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
    r1 = DYMsg(arg0[0x28], @selector(CGRectValue));
    return DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
}

// [0x241804..0x241930] // GlobalBlock struct @ 0x744210 | Refs: AWECommentABTestSettings, AWECommentMediaFeedImageCell, AWECommentMediaFeedViewController
DYVal __global_block_invoke_0x241804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentMediaFeedViewController"), arg1, arg2, arg3);
    g_data_0x88e490 = r1;
    DYins_GatedHookMethod("DKCommentMediaCleaner", DYCallSDK(objc_getClass, "AWECommentMediaFeedViewController"), @selector(collectionView:layout:sizeForItemAtIndexPath:), &hook_or_fn_0x241930, 0x88e498);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DYCallSDK(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewWillAppear:), &hook_or_fn_0x2419e0, 0x88e4a0);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DYCallSDK(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewDidLayoutSubviews), &hook_or_fn_0x241a24, 0x88e4a8);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DYCallSDK(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x2420dc, 0x88e4b0);
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWECommentMediaFeedImageCell"), DYCallSDK(objc_getClass, "AWECommentMediaFeedViewController"), @selector(viewDidDisappear:), &hook_or_fn_0x2420dc);
    g_data_0x88e4b8 = r2;
    DYins_GatedHookMethod("DKCommentMediaCleaner", DYCallSDK(objc_getClass, "AWECommentMediaFeedImageCell"), @selector(layoutSubviews), &hook_or_fn_0x242170, 0x88e4c0);
    DYins_GatedHookMethod("DKCommentMediaCleaner", DYCallSDK(objc_getClass, "AWECommentMediaFeedImageCell"), @selector(didMoveToWindow), &hook_or_fn_0x24219c, 0x88e4c8);
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWECommentABTestSettings"), @selector(enableCommentAdaptiveWindowResponsiveLayout), @selector(didMoveToWindow), &hook_or_fn_0x24219c);
    if (!(r3 & 1)) goto label_0x241928;
    r4 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWECommentABTestSettings"), @selector(enableCommentAdaptiveWindowResponsiveLayout), @selector(didMoveToWindow), &hook_or_fn_0x24219c);
    r5 = DYCallSDK(class_getSuperclass, r4, @selector(enableCommentAdaptiveWindowResponsiveLayout), @selector(didMoveToWindow), &hook_or_fn_0x24219c);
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
    r4 = DYMsg(arg0, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    return v30;

label_0x2419c4: ;
    return (DYVal)DYVal();
}

// [0x2419e0..0x241a24]
DYVal hook_or_fn_0x2419e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88e4a0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88e488, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(view));
    r4 = DYMsg(r3, @selector(setNeedsLayout));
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
    r3 = DYMsg(g_data_0x88e488, @selector(addObject:), arg0);
    if (!arg0) goto label_0x2420a8;
    r4 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r4) goto label_0x2420a8;
    r5 = hook_or_fn_0x241160(r4, arg1, arg0, arg3);
    if (!(r5 & 1)) goto label_0x241b50;
    r6 = hook_or_fn_0x242550(arg0, 1, arg0, arg3);
    if (g_data_0x88e4e8 != -1) goto label_0x2420c0;

label_0x241ab8: ;
    if (!g_data_0x88e4e0) goto label_0x241b7c;
    r7 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r7) goto label_0x241b7c;
    r8 = DYMsg(arg0, @selector(view));
    r9 = DYMsg(r8, @selector(subviews));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (!r10) goto label_0x241b48;

label_0x241b10: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x241b20;
    r11 = DYCallSDK(objc_enumerationMutation, r9);

label_0x241b20: ;
    r12 = DYCallSDK(objc_opt_isKindOfClass, v8[0], g_data_0x88e4e0);
    if ((r12 & 1)) goto label_0x241b84;
    if ((0 + 1) < r10) goto label_0x241b14;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (r13) goto label_0x241b10;

label_0x241b48: ;
    goto label_0x241b88;

label_0x241b50: ;
    r14 = DYMsg(arg0, @selector(view));
    r15 = hook_or_fn_0x2424b4(r14);
    r16 = hook_or_fn_0x242550(arg0, 0);
    goto label_0x2420a8;

label_0x241b7c: ;
    goto label_0x241b8c;
    r17 = hook_or_fn_0x242818(0);
    r18 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r18) goto label_0x241d58;
    r19 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(backButton));
    if (!(r19 & 1)) goto label_0x241bd4;
    r20 = DYMsg(arg0, @selector(backButton));
    if (r20) goto label_0x241d78;
    r21 = DYMsg(arg0, @selector(view));
    r22 = DYMsg(r21, @selector(subviews));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r23) goto label_0x241d50;

label_0x241c2c: ;
    if ((*DYVal(v8)) == @selector(searchChanged)) goto label_0x241c40;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x241c40: ;
    r25 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r25);
    if (!(r26 & 1)) goto label_0x241d38;
    r27 = DYMsg(v8[0], @selector(accessibilityIdentifier));
    r28 = DYMsg(r27, @selector(isEqualToString:), @"CommentMediaFeedBackButton");
    if ((r28 & 1)) goto label_0x241d70;
    if (!@selector(previewDismissByClickBackBtn)) goto label_0x241d2c;
    if (!v8[0]) goto label_0x241d2c;
    r29 = DYMsg(v8[0], @selector(allTargets));
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (!r30) goto label_0x241d14;

label_0x241cac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x241cbc;
    r31 = DYCallSDK(objc_enumerationMutation, r29);

label_0x241cbc: ;
    r32 = DYMsg(v8[0], @selector(actionsForTarget:forControlEvent:), v8[0], 64);
    r33 = DYCallSDK(NSStringFromSelector, @selector(previewDismissByClickBackBtn), v8[0], 64);
    r34 = DYMsg(r32, @selector(containsObject:), r33);
    if ((r34 & 1)) goto label_0x241d60;
    if ((0 + 1) < r30) goto label_0x241cb0;
    r35 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (r35) goto label_0x241cac;
    if ((0 + 1) < r35) goto label_0x241c34;
    r36 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r36) goto label_0x241c2c;

label_0x241d50: ;
    goto label_0x241d74;

label_0x241d58: ;
    goto label_0x241d78;
    r37 = hook_or_fn_0x242818(0);
    r38 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r38) goto label_0x241eec;
    r39 = DYMsg(r38, @selector(subviews));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (!r40) goto label_0x241ee4;

label_0x241ddc: ;

label_0x241de0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x241df0;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x241df0: ;
    if (!v8[0]) goto label_0x241e90;
    r42 = DYMsg(v8[0], @selector(class));
    r43 = DYMsg(objc_getClass("UIView"), @selector(class));
    if (r42 != r43) goto label_0x241e90;
    r44 = DYMsg(v8[0], @selector(subviews));
    r45 = DYMsg(r44, @selector(count));
    if (r45) goto label_0x241e90;
    r46 = DYMsg(v8[0], @selector(frame));
    r47 = DYCallSDK(CGRectGetHeight, r46);
    if (d0 > 0.0) goto label_0x241e90;
    r48 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r49 = DYMsg(r48, @selector(scale));
    r50 = DYMsg(v8[0], @selector(frame));
    r51 = DYCallSDK(CGRectGetMinX, r50);
    r52 = DYMsg(r38, @selector(bounds));
    r53 = DYCallSDK(CGRectGetMinX, r52);
    if (d0 <= d11) goto label_0x241ea4;
    if ((0 + 1) < r40) goto label_0x241de0;
    goto label_0x241ed4;
    r54 = DYMsg(v8[0], @selector(frame));
    r55 = DYCallSDK(CGRectGetWidth, r54);
    r56 = DYMsg(r38, @selector(bounds));
    r57 = DYCallSDK(CGRectGetWidth, r56);
    if ((d9 / d0) > d11) goto label_0x241e98;
    r58 = hook_or_fn_0x242818(v8[0]);
    goto label_0x241e98;

label_0x241ed4: ;
    r59 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (r59) goto label_0x241ddc;
    r60 = hook_or_fn_0x242940(arg0, @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedPlayInteractionViewController", &local_0xb0, (v29 - 0x100));
    r61 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (!r61) goto label_0x242020;

label_0x241f3c: ;

label_0x241f40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x241f50;
    r62 = DYCallSDK(objc_enumerationMutation, r60);
    r63 = DYMsg((*DYVal(v8))[0], @selector(viewIfLoaded));
    r64 = DYMsg(r63, @selector(subviews));
    r65 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r65) goto label_0x242000;

label_0x241f88: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x241f98;
    r66 = DYCallSDK(objc_enumerationMutation, r64);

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
    r72 = DYMsg(r64, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r72) goto label_0x241f88;
    if ((0 + 1) < r61) goto label_0x241f40;
    r73 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (r73) goto label_0x241f3c;
    r74 = hook_or_fn_0x242940(arg0, @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedCommonImageCellViewController", &local_0x70, (v29 - 0x100));
    r75 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (!r75) goto label_0x2420a4;

label_0x242058: ;

label_0x24205c: ;
    if ((*DYVal(v8)) == (*DYVal(r61))) goto label_0x24206c;
    r76 = DYCallSDK(objc_enumerationMutation, r74);

label_0x24206c: ;
    r77 = DYMsg(v8[0], @selector(viewIfLoaded));
    r78 = hook_or_fn_0x242a70(r77);
    if ((0 + 1) < r75) goto label_0x24205c;
    r79 = DYMsg(r74, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0x100), 16);
    if (r79) goto label_0x242058;
    if (stack_chk_guard != v8) goto label_0x2420d8;
    return arg0;

label_0x2420c0: ;
    r80 = DYCallSDK(dispatch_once, 0x88e4e8, __global_block_0x242e10);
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
    return DYMsg(self, @selector(fromUser:target:anchor:error:), fromUser, target, 0, error);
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
    r3 = DYMsg(self, @selector(new));
    r4 = DYMsg(target, @selector(mutableCopy));
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x1c0, 16);
    if (!r5) goto label_0x23d3c8;

label_0x23d340: ;

label_0x23d344: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x23d354;
    r6 = DYCallSDK(objc_enumerationMutation, r1);

label_0x23d354: ;
    r7 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    r8 = hook_or_fn_0x246b88(r7, v8[0]);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x23d3ac;
    r10 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    r11 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r10, v8[0]);
    if ((0 + 1) < r5) goto label_0x23d344;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x1c0, 16);
    if (r12) goto label_0x23d340;
    r13 = DYMsg(r3, @selector(setPerson:), r4);
    r14 = DYMsg(r3, @selector(setAnchor:), anchor);
    r15 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r16 = DYMsg(r3, @selector(setDate:), r15);
    r17 = hook_or_fn_0x2466bc(fromUser, @[@"pay_grade", @"payGrade"], r15, &local_0x1c0);
    r18 = hook_or_fn_0x2465d8(fromUser, @"hasPayGrade", r15, &local_0x1c0);
    if (!r18) goto label_0x23d46c;
    r19 = hook_or_fn_0x2465d8(fromUser, @"hasPayGrade", r15, &local_0x1c0);
    r20 = DYMsg(r19, @selector(boolValue));
    if ((r20 & 1)) goto label_0x23d46c;
    r21 = hook_or_fn_0x2465d8(0, @"level", r15, &local_0x1c0);
    r22 = hook_or_fn_0x246c08(r21, @"level", r15, &local_0x1c0);
    if (!r22) goto label_0x23d4ac;
    r23 = DYMsg(r22, @selector(integerValue));
    if (r23 > 0x3e8) goto label_0x23d4ac;
    r24 = DYMsg(r3, @selector(setLevel:), r22);

label_0x23d4ac: ;
    r25 = hook_or_fn_0x2466bc(0, @[@"this_grade_min_diamond", @"thisGradeMinDiamond"]);
    r26 = hook_or_fn_0x2466bc(0, @[@"this_grade_max_diamond", @"thisGradeMaxDiamond"]);
    r27 = hook_or_fn_0x23ee5c(r25, r26);
    r28 = DYMsg(r3, @selector(level));
    if (!r28) goto label_0x23d560;
    r29 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"minimum");
    r30 = DYMsg(r3, @selector(setMinimum:), r29);
    r31 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"maximum");
    r32 = DYMsg(r3, @selector(setMaximum:), r31);

label_0x23d560: ;
    r33 = hook_or_fn_0x2466bc(fromUser, @[@"fans_club", @"fansClub"]);
    r34 = hook_or_fn_0x2465d8(fromUser, @"hasFansClub");
    if (!r34) goto label_0x23d5d0;
    r35 = hook_or_fn_0x2465d8(fromUser, @"hasFansClub");
    r36 = DYMsg(r35, @selector(boolValue));
    if ((r36 & 1)) goto label_0x23d5d0;
    r37 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r38 = hook_or_fn_0x2465d8(0, @"hasData_p");
    if (!r38) goto label_0x23d62c;
    r39 = hook_or_fn_0x2465d8(0, @"hasData_p");
    r40 = DYMsg(r39, @selector(boolValue));
    if (!r40) goto label_0x23d6a8;
    r41 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, 0, r41);
    r43 = hook_or_fn_0x2465d8(0, ((r23 != 0x3e8) ? DYVal(@"data" ) : DYVal(@"data_p")));
    if (!r43) goto label_0x23d6a8;
    r44 = DYMsg(r37, @selector(addObject:), r43);
    goto label_0x23d6ac;

label_0x23d67c: ;
    if (!r38) goto label_0x23dd28;
    r45 = hook_or_fn_0x246dd8(409, @"返回的用户与查询对象不一致，已忽略这次结果。");
    *r38 = r45;
    goto label_0x23dd2c;

label_0x23d6a8: ;

label_0x23d6ac: ;
    r46 = hook_or_fn_0x2466bc(0, @[@"prefer_data", @"preferData"]);
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r46, r47);
    if (!(r48 & 1)) goto label_0x23d6f8;
    r49 = DYMsg(r46, @selector(allValues));
    r50 = DYMsg(r37, @selector(addObjectsFromArray:), r49);
    goto label_0x23d78c;
    r51 = hook_or_fn_0x2467a4(r49, @"enumerateKeysAndObjectsUsingBlock:", "v", "@");
    if (!r51) goto label_0x23d790;
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1b8, 1);
    r53 = hook_or_fn_0x24683c(r46, @"enumerateKeysAndObjectsUsingBlock:", r52, 1);

label_0x23d790: ;
    r54 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r55 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x138, 16);
    if (!r55) goto label_0x23dc6c;

label_0x23d7d8: ;

label_0x23d7dc: ;
    if ((*DYVal(v8)) == v9) goto label_0x23d7ec;
    r56 = DYCallSDK(objc_enumerationMutation, r37);

label_0x23d7ec: ;
    if (!v8[0]) goto label_0x23d9ec;
    r57 = hook_or_fn_0x2465d8(v8[0], @"level");
    r58 = hook_or_fn_0x246c08(r57, @"level");
    r59 = hook_or_fn_0x2466bc(v8[0], @[@"user_fans_club_status", @"userFansClubStatus"]);
    r60 = hook_or_fn_0x246c08(r59, @[@"user_fans_club_status", @"userFansClubStatus"]);
    if (!r60) goto label_0x23d868;
    r61 = DYMsg(r60, @selector(integerValue));
    if (!r61) goto label_0x23da04;
    r62 = hook_or_fn_0x2465d8(v8[0], @"hasLevel");
    if (!r62) goto label_0x23d8a8;
    r63 = hook_or_fn_0x2465d8(v8[0], @"hasLevel");
    r64 = DYMsg(r63, @selector(boolValue));
    if ((r64 & 1)) goto label_0x23d8a8;

label_0x23d8a8: ;
    r65 = hook_or_fn_0x2466bc(v8[0], @[@"anchor_id", @"anchorId", @"anchorID"]);
    r66 = hook_or_fn_0x246b88(r65, @[@"anchor_id", @"anchorId", @"anchorID"]);
    r67 = hook_or_fn_0x2466bc(v8[0], @[@"club_name", @"clubName"]);
    r68 = hook_or_fn_0x246b88(r67, @[@"club_name", @"clubName"]);
    r69 = hook_or_fn_0x246c80(r66, @[@"club_name", @"clubName"]);
    if ((r69 & 1)) goto label_0x23d910;
    r70 = DYMsg(r68, @selector(length));
    if (!r70) goto label_0x23d9f4;

label_0x23d910: ;
    if (!0) goto label_0x23d928;
    r71 = DYMsg(0, @selector(integerValue));
    if (r71 > 0x3e8) goto label_0x23d9f4;
    r72 = DYMsg(0, @selector(integerValue));
    if (r72) goto label_0x23d930;
    r73 = DYMsg(r68, @selector(length));
    if (!r73) goto label_0x23d9f4;

label_0x23d930: ;
    r74 = hook_or_fn_0x246c80(r66);
    r75 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), (v29 - 0xa0), 4);
    r76 = DYMsg(r75, @selector(mutableCopy));
    if (!0) goto label_0x23d9a0;
    r77 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), 0, @"level");

label_0x23d9a0: ;
    r78 = hook_or_fn_0x2466bc(v8[0], @[@"user_fans_club_status", @"userFansClubStatus"]);
    r79 = hook_or_fn_0x246c08(r78, @[@"user_fans_club_status", @"userFansClubStatus"]);
    if (!r79) goto label_0x23d9e0;
    r80 = DYMsg(r76, @selector(setObject:forKeyedSubscript:), r79, @"status");
    goto label_0x23d9f8;

label_0x23d9ec: ;
    goto label_0x23da14;

label_0x23d9f4: ;
    goto label_0x23da08;

label_0x23da04: ;
    if (!0) goto label_0x23dc3c;
    if (!anchor) goto label_0x23db4c;
    if (v8[0] != 0) goto label_0x23db4c;
    r81 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r82 = hook_or_fn_0x246c80(r81, @"uid");
    if (!r82) goto label_0x23db48;
    r83 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"roomID");
    r84 = hook_or_fn_0x246c80(r83, @"roomID");
    if (!r84) goto label_0x23db44;
    r85 = DYMsg(0, @selector(objectForKeyedSubscript:), @"anchorUID");
    r86 = DYMsg(r85, @selector(length));
    if (!r86) goto label_0x23da88;
    goto label_0x23db44;

label_0x23da88: ;
    r87 = DYMsg(0, @selector(objectForKeyedSubscript:), @"level");
    r88 = DYMsg(r87, @selector(integerValue));
    if (r88 < 1) goto label_0x23dc50;
    r89 = DYMsg(0, @selector(mutableCopy));
    r90 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r91 = DYMsg(r89, @selector(setObject:forKeyedSubscript:), r90, @"anchorUID");
    r92 = hook_or_fn_0x23efbc(anchor, r90, @"anchorUID");
    r93 = DYMsg(r89, @selector(setObject:forKeyedSubscript:), r92, @"anchorName");
    r94 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"avatarURL");
    r95 = DYMsg(r89, @selector(setObject:forKeyedSubscript:), ((r94 == 0) ? DYVal(@"" ) : DYVal(r94)), @"avatarURL");
    r96 = DYMsg(r89, @selector(objectForKeyedSubscript:), @"anchorUID");
    r97 = DYMsg(r96, @selector(length));
    if (!r97) goto label_0x23db7c;
    r98 = DYMsg(r89, @selector(objectForKeyedSubscript:), @"anchorUID");
    goto label_0x23dbb4;

label_0x23db7c: ;
    r99 = DYMsg(r89, @selector(objectForKeyedSubscript:), @"clubName");
    r100 = DYMsg(@"name:", @selector(stringByAppendingString:), r99);
    r101 = DYMsg(r54, @selector(objectForKeyedSubscript:), r100);
    if (!r101) goto label_0x23dc24;
    r102 = DYMsg(r89, @selector(objectForKeyedSubscript:), @"level");
    r103 = DYMsg(r102, @selector(integerValue));
    r104 = DYMsg(r101, @selector(objectForKeyedSubscript:), @"level");
    r105 = DYMsg(r104, @selector(integerValue));
    if (r103 <= r105) goto label_0x23dc30;

label_0x23dc24: ;
    r106 = DYMsg(r54, @selector(setObject:forKeyedSubscript:), r89, r100);

label_0x23dc3c: ;
    if ((0 + 1) < v8) goto label_0x23d7dc;
    goto label_0x23dc58;
    goto label_0x23db4c;

label_0x23dc58: ;
    r107 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x138, 16);
    if (r107) goto label_0x23d7d8;

label_0x23dc6c: ;
    r108 = DYMsg(r54, @selector(allValues));
    r109 = DYMsg(r108, @selector(sortedArrayUsingComparator:), __global_block_0x23f094);
    r110 = DYMsg(r3, @selector(setClubs:), r109);
    r111 = DYMsg(r3, @selector(setSource:), @"抖音直播服务");
    r112 = DYMsg(r3, @selector(clubs));
    r113 = DYMsg(r112, @selector(count));
    r114 = DYMsg(r3, @selector(setNotice:), ((r113 == 0) ? DYVal(@"暂未取得可确认的灯牌，不代表未加入。" ) : DYVal(@"已取得本次可查询的灯牌。")));
    goto label_0x23dd2c;

label_0x23dd28: ;
    if (stack_chk_guard != v8) goto label_0x23dd54;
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
    r3 = DYMsg(self, @selector(fromUser:target:anchor:error:), r2, target, anchor, 0);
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
    r8 = hook_or_fn_0x23e2a8(((r7 == 0) ? DYVal(r6 ) : DYVal(r7)), @[@"base_info", @"baseInfo"], @"hasBaseInfo");
    r9 = hook_or_fn_0x23ea8c(target, r8, @"hasBaseInfo");
    if (!r9) goto label_0x23e118;
    r10 = DYMsg(r8, @selector(mutableCopy));
    r11 = hook_or_fn_0x2466bc(r6, @[@"fans_club", @"fansClub"], @"hasBaseInfo");
    if (!r11) goto label_0x23dec0;
    r12 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r11, @"fans_club");

label_0x23dec0: ;
    r13 = hook_or_fn_0x2466bc(r6, @[@"pay_grade", @"payGrade"]);
    if (!r13) goto label_0x23def8;
    r14 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r13, @"pay_grade");

label_0x23def8: ;
    r15 = DYMsg(v0, @selector(fromUser:target:anchor:error:), r10, target, anchor, 0);
    if (!0) goto label_0x23e0f4;
    r16 = DYMsg(0, @selector(level));
    if (!r16) goto label_0x23df78;
    r17 = DYMsg(0, @selector(level));
    r18 = DYMsg(r15, @selector(level));
    r19 = DYMsg(r17, @selector(isEqual:), r18);
    if (!r19) goto label_0x23df80;
    r20 = DYMsg(0, @selector(mergeGradeFromResult:), r15);

label_0x23df80: ;
    r21 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r22 = DYMsg(0, @selector(clubs));
    r23 = DYMsg(r15, @selector(clubs));
    r24 = DYMsg(r22, @selector(arrayByAddingObjectsFromArray:), ((r23 == 0) ? DYVal(NSArray0__struct ) : DYVal(r23)));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r25) goto label_0x23e0b8;

label_0x23e004: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x23e014;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x23e014: ;
    r27 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorUID");
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x23e04c;
    r29 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorUID");
    goto label_0x23e090;

label_0x23e04c: ;
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubName");
    r31 = DYMsg(@"name:", @selector(stringByAppendingString:), r30);
    r32 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), v8[0], r31);
    if ((0 + 1) < r25) goto label_0x23e008;
    r33 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r33) goto label_0x23e004;
    r34 = DYMsg(r21, @selector(allValues));
    r35 = DYMsg(0, @selector(setClubs:), r34);
    goto label_0x23e0fc;

label_0x23e118: ;
    if (!r27) goto label_0x23e140;
    if (r27) goto label_0x23e140;
    r36 = hook_or_fn_0x246dd8(409, @"暂未取得对应用户的资料，请稍后重试。");
    *r27 = r36;
    if (stack_chk_guard != v8) goto label_0x23e170;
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
    r1 = DYMsg(mergeGradeFromResult, @selector(level));
    r2 = hook_or_fn_0x246c08(r1, v30, mergeGradeFromResult);
    if (!r2) goto label_0x23f390;
    r3 = DYMsg(r2, @selector(integerValue));
    if (r3 > 0x3e8) goto label_0x23f390;
    r4 = DYMsg(self, @selector(person));
    r5 = DYMsg(mergeGradeFromResult, @selector(person));
    r6 = hook_or_fn_0x23ea8c(r4, r5, mergeGradeFromResult);
    if (!r6) goto label_0x23f390;
    r7 = DYMsg(self, @selector(level));
    r8 = hook_or_fn_0x246c08(r7, r5, mergeGradeFromResult);
    r9 = DYMsg(r8, @selector(isEqual:), r2);
    r10 = DYMsg(mergeGradeFromResult, @selector(minimum));
    r11 = hook_or_fn_0x246c08(r10, r5, r2);
    r12 = DYMsg(mergeGradeFromResult, @selector(maximum));
    r13 = hook_or_fn_0x246c08(r12, r5, r2);
    if (!r11) goto label_0x23f2b0;
    if (!((r13 == 0) & 1)) goto label_0x23f2e4;

label_0x23f288: ;
    r14 = DYMsg(self, @selector(maximum));
    r15 = hook_or_fn_0x246c08(r14);
    goto label_0x23f2ec;

label_0x23f2b0: ;
    if (!(r11 & 1)) goto label_0x23f2e0;
    r16 = DYMsg(self, @selector(minimum));
    r17 = hook_or_fn_0x246c08(r16);
    if (!r13) goto label_0x23f288;
    goto label_0x23f2e4;

label_0x23f2e0: ;

label_0x23f2ec: ;
    if (!0) goto label_0x23f320;
    if (!r13) goto label_0x23f320;
    r18 = DYMsg(r13, @selector(longLongValue));
    r19 = DYMsg(0, @selector(longLongValue));
    if (r18 > r19) goto label_0x23f320;
    r20 = hook_or_fn_0x23ee5c(r11, r13);
    r21 = DYMsg(self, @selector(setLevel:), r2);
    r22 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"minimum");
    r23 = DYMsg(self, @selector(setMinimum:), r22);
    r24 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"maximum");
    r25 = DYMsg(self, @selector(setMaximum:), r24);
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
    r1 = DYMsg(self, @selector(person));
    r2 = hook_or_fn_0x23efbc(r1, v30);
    r3 = DYMsg(self, @selector(person));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"uid");
    r5 = hook_or_fn_0x246b88(r4, v30, @"uid");
    r6 = DYMsg(@"UID：", @selector(stringByAppendingString:), r5);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObjects:), r2);
    r8 = DYMsg(self, @selector(person));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"handle");
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x23f4f0;
    r11 = DYMsg(self, @selector(person));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"handle");
    r13 = DYMsg(@"抖音号：", @selector(stringByAppendingString:), r12);
    r14 = DYMsg(r7, @selector(addObject:), r13);

label_0x23f4f0: ;
    r15 = DYMsg(self, @selector(level));
    if (!r15) goto label_0x23f544;
    r16 = DYMsg(self, @selector(level));
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"消费等级：Lv.%@");
    goto label_0x23f54c;

label_0x23f544: ;
    r18 = DYMsg(r7, @selector(addObject:), @"消费等级：未返回");
    if (!r15) goto label_0x23f55c;
    r19 = DYMsg(self, @selector(level));
    if (!r19) goto label_0x23f5b8;
    r20 = DYMsg(self, @selector(minimum));
    r21 = DYMsg(self, @selector(maximum));
    r22 = hook_or_fn_0x23fcac(r20, r21, @"消费等级：未返回");
    r23 = DYMsg(r7, @selector(addObject:), r22);

label_0x23f5b8: ;
    r24 = DYMsg(self, @selector(clubs));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r25) goto label_0x23f768;

label_0x23f5f8: ;

label_0x23f5fc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x23f60c;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x23f60c: ;
    r27 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorName");
    r28 = DYMsg(r27, @selector(length));
    if (!r28) goto label_0x23f644;
    r29 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorName");
    goto label_0x23f688;

label_0x23f644: ;
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubName");
    r31 = DYMsg(r30, @selector(length));
    r32 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), ((r31 == 0) ? DYVal(@"anchorUID" ) : DYVal(@"clubName")));
    r33 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"level");
    if (!r33) goto label_0x23f6fc;
    r34 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"level");
    r35 = DYMsg(r34, @selector(stringValue));
    r36 = DYMsg(@"Lv.", @selector(stringByAppendingString:), r35);
    goto label_0x23f704;

label_0x23f6fc: ;

label_0x23f704: ;
    r37 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · 灯牌 %@");
    r38 = DYMsg(r7, @selector(addObject:), r37);
    if (!r33) goto label_0x23f73c;
    if ((0 + 1) < r25) goto label_0x23f5fc;
    r39 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r39) goto label_0x23f5f8;
    r40 = DYMsg(self, @selector(libraryRows));
    r41 = DYMsg(r40, @selector(sortedArrayUsingComparator:), __global_block_0x23fdd8);
    r42 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r42) goto label_0x23fa9c;

label_0x23f7d4: ;
    if ((*DYVal(v8)) == (*DYVal(r25))) goto label_0x23f7e4;
    r43 = DYCallSDK(objc_enumerationMutation, r41);

label_0x23f7e4: ;
    r44 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"state");
    r45 = DYMsg(r44, @selector(isEqual:), @"confirmed");
    if (!r45) goto label_0x23fa84;
    r46 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"entry");
    r47 = hook_or_fn_0x23efbc(r46, @"entry");
    r48 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r47);
    r49 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubState");
    r50 = DYMsg(r49, @selector(isEqual:), @"joined");
    if (!r50) goto label_0x23f8ec;
    r51 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubLevel");
    if (!r51) goto label_0x23f8fc;
    r52 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubLevel");
    r53 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"灯牌 Lv.%@");
    goto label_0x23f904;

label_0x23f8ec: ;
    goto label_0x23f9ac;

label_0x23f8fc: ;

label_0x23f904: ;
    r54 = DYMsg(r48, @selector(addObject:), v2);
    if (!r51) goto label_0x23f91c;
    r55 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"light");
    r56 = DYMsg(r55, @selector(isEqual:), @"lit");
    if ((r56 & 1)) goto label_0x23f99c;
    r57 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"light");
    r58 = DYMsg(r57, @selector(isEqual:), @"unlit");
    r59 = DYMsg(r48, @selector(addObject:), ((r58 != 0) ? DYVal(@"未点亮" ) : DYVal(@"亮灭未确认")));
    if ((r56 & 1)) goto label_0x23f9a8;

label_0x23f9ac: ;
    r60 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"memberState");
    r61 = DYMsg(r60, @selector(isEqual:), @"member");
    if (!r61) goto label_0x23fa2c;
    r62 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), (*DYVal(r25)));
    if (!r62) goto label_0x23fa38;
    r63 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), (*DYVal(r25)));
    r64 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"专属会员 Lv.%@");
    goto label_0x23fa40;

label_0x23fa2c: ;
    goto label_0x23fa5c;

label_0x23fa38: ;
    r65 = DYMsg(r48, @selector(addObject:), @"专属会员");
    if (!r62) goto label_0x23fa58;

label_0x23fa5c: ;
    r66 = DYMsg(r48, @selector(componentsJoinedByString:), @" · ");
    r67 = DYMsg(r7, @selector(addObject:), r66);
    if ((0 + 1) < r42) goto label_0x23f7d8;
    r68 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r68) goto label_0x23f7d4;
    r69 = DYMsg(self, @selector(notice));
    r70 = DYMsg(r69, @selector(length));
    if (!r70) goto label_0x23fadc;
    r71 = DYMsg(self, @selector(notice));
    r72 = DYMsg(r7, @selector(addObject:), r71);

label_0x23fadc: ;
    r73 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r74 = DYMsg(r73, @selector(setDateFormat:), @"yyyy-MM-dd HH:mm:ss");
    r75 = DYMsg(self, @selector(date));
    if (!r75) goto label_0x23fb60;
    r76 = DYMsg(self, @selector(date));
    r77 = DYMsg(r73, @selector(stringFromDate:), r76);
    r78 = DYMsg(@"查询时间：", @selector(stringByAppendingString:), r77);
    r79 = DYMsg(r7, @selector(addObject:), r78);

label_0x23fb60: ;
    r80 = DYMsg(r7, @selector(componentsJoinedByString:), @"\n");
    if (stack_chk_guard != v8) goto label_0x23fb9c;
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


@end
