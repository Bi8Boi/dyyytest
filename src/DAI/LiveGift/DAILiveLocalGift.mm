// ============================================================================
//  DAILiveLocalGift.mm
//  Subsystem : DAI / LiveGift
//  Hierarchy : DAILiveLocalGift : NSObject
//  Layout    : Binary Class @ 0x888dd8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 12 methods, 13 helper/hook funcs
//  Pref Keys : dai_v103_live_rare_gifts
//  Class Refs: DAIConfig, DAILiveRareGiftOverlayPage, DAILiveRareGiftVaultVC, DAITheme, DAIVideoExtractor, DKPromptContent, DY778LAOverlay, HTSLiveCommon (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1baf7c..0x1bb10c] // Refs: HTSLiveCommon, NSDate, NSNumber
DYVal hook_or_fn_0x1baf7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v23, v30;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, v30, arg2, arg3);
    r2 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, v30, arg2, arg3);
    if (!g_data_0x88d608) goto label_0x1bafcc;
    r3 = DYCallSDK(objc_opt_respondsToSelector, g_data_0x88d608, @selector(copyWithZone:), arg2, arg3);
    if (!(r3 & 1)) goto label_0x1bafcc;
    r4 = DYMsg(g_data_0x88d608, @selector(copy));
    if (r4) goto label_0x1bafe8;

label_0x1bafcc: ;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveCommon")) goto label_0x1bb0f0;
    r5 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveCommon"), @selector(alloc)), @selector(init));
    if (!r5) goto label_0x1bb0f4;

label_0x1bafe8: ;
    r6 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r7 = DYMsg(r6, @selector(timeIntervalSince1970));
    r8 = DYCallSDK(arc4random_uniform, 900);
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v23);
    r10 = hook_or_fn_0x1bb10c(r5, @"msgId", r9);
    r11 = hook_or_fn_0x1bb10c(r5, @"method", arg0);
    r12 = hook_or_fn_0x1bb10c(r5, @"isShowMsg", kCFBooleanTrue);
    r13 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r14 = DYMsg(r13, @selector(timeIntervalSince1970));
    r15 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), kCFBooleanTrue);
    r16 = hook_or_fn_0x1bb10c(r5, @"createTime", r15);
    goto label_0x1bb0f4;
    if (@"createTime" != 1) goto label_0x1bb108;
    r17 = DYCallSDK(objc_begin_catch, r13, @"createTime", r15);
    r18 = DYCallSDK(objc_end_catch, r17, @"createTime", r15);
    goto label_0x1bafcc;
    if (@"createTime" != 1) goto label_0x1bb108;
    r19 = DYCallSDK(objc_begin_catch, r18, @"createTime", r15);
    r20 = DYCallSDK(objc_end_catch, r19, @"createTime", r15);

label_0x1bb0f0: ;
    return 0;

label_0x1bb108: ;
    r21 = __Unwind_Resume();

label_0x1bb0f4: ;
    return (DYVal)DYVal();
}

// [0x1bb10c..0x1bb1e0] // Refs: NSString
DYVal hook_or_fn_0x1bb10c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    if (!arg0) goto label_0x1bb1b4;
    r1 = DYMsg(arg1, @selector(length));
    if (!arg2) goto label_0x1bb1b4;
    if (!r1) goto label_0x1bb1b4;
    r2 = DYMsg(arg1, @selector(substringToIndex:), 1);
    r3 = DYMsg(r2, @selector(uppercaseString));
    r4 = DYMsg(arg1, @selector(substringFromIndex:), 1);
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"set%@%@:");
    r6 = DYCallSDK(NSSelectorFromString, r5, arg1, @"set%@%@:", v30);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, @"set%@%@:", v30);
    if (!(r7 & 1)) goto label_0x1bb1b0;
    r8 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    return arg0;
    if (r6 != 1) goto label_0x1bb1dc;
    r9 = DYCallSDK(objc_begin_catch, arg0, r6, arg2, arg1);
    r10 = DYCallSDK(objc_end_catch, r9, r6, arg2, arg1);
    goto label_0x1bb1b0;

label_0x1bb1dc: ;
    r11 = __Unwind_Resume();

label_0x1bb1b0: ;
label_0x1bb1b4: ;
    return (DYVal)DYVal();
}

// [0x1bb1e0..0x1bb27c] // Refs: HTSLiveText
DYVal hook_or_fn_0x1bb1e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveText")) goto label_0x1bb260;
    r1 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveText"), @selector(alloc)), @selector(init));
    if (!r1) goto label_0x1bb264;
    r2 = hook_or_fn_0x1bb10c(r1, @"defaultPattern", ((arg0 == 0) ? ((arg1 == 0) ? DYVal(@"" ) : DYVal(arg1)) : arg0), arg3);
    r3 = hook_or_fn_0x1bb10c(r1, @"key", @"", arg3);
    goto label_0x1bb264;
    if (@"key" != 1) goto label_0x1bb278;
    r4 = DYCallSDK(objc_begin_catch, r3, @"key", @"", arg3);
    r5 = DYCallSDK(objc_end_catch, r4, @"key", @"", arg3);

label_0x1bb260: ;
    return 0;

label_0x1bb278: ;
    r6 = __Unwind_Resume();

label_0x1bb264: ;
    return (DYVal)DYVal();
}

// [0x1bb27c..0x1bb794] // Refs: DAIConfig, HTSLiveImage, HTSLiveUser, NSArray
DYVal hook_or_fn_0x1bb27c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v30, v8;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveUser")) goto label_0x1bb77c;
    r1 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveUser"), @selector(alloc)), @selector(init));
    if (!r1) goto label_0x1bb778;
    r2 = hook_or_fn_0x1bbdf4(r1, v30, arg2, arg3);
    r3 = hook_or_fn_0x1ba994(r2, @"userID", arg2, arg3);
    r4 = hook_or_fn_0x1bae30(r3, @"userID", arg2, arg3);
    r5 = hook_or_fn_0x1ba994(r2, @"secUserID", arg2, arg3);
    r6 = hook_or_fn_0x1bae30(r5, @"secUserID", arg2, arg3);
    r7 = hook_or_fn_0x1bae9c(r5, @"secUserID", arg2, arg3);
    r8 = hook_or_fn_0x1bbdf4(r7, @"secUserID", arg2, arg3);
    r9 = hook_or_fn_0x1ba994(r8, @"avatarThumb", arg2, arg3);
    if (!r9) goto label_0x1bb36c;
    goto label_0x1bb3b8;

label_0x1bb36c: ;
    r10 = hook_or_fn_0x1ba994(r8, @"avatarMedium");
    if (!r10) goto label_0x1bb398;
    goto label_0x1bb3b4;

label_0x1bb398: ;
    r11 = hook_or_fn_0x1ba994(r8, @"avatarLarger");
    r12 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r12) goto label_0x1bb4b0;

label_0x1bb3ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bb3fc;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x1bb3fc: ;
    r14 = hook_or_fn_0x1ba994(r11, v8[0]);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x1bb480;
    r17 = DYMsg(r14, @selector(count));
    if (!r17) goto label_0x1bb480;
    r18 = DYMsg(r14, @selector(firstObject));
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x1bb488;
    r21 = DYMsg(r18, @selector(hasPrefix:), @"http");
    if (!r21) goto label_0x1bb488;
    goto label_0x1bb48c;
    goto label_0x1bb498;

label_0x1bb488: ;
    if (!1) goto label_0x1bb4b8;
    if ((0 + 1) < r12) goto label_0x1bb3f0;
    r22 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r22) goto label_0x1bb3ec;
    r23 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r24 = DYMsg(r23, @selector(liveLocalWealthLevel));
    r25 = DYMsg(r4, @selector(longLongValue));
    if (((arg0 != 0) ? ((r25 > 0x2710) ? (r25 - 1) : 0x24cb016ea) : r25) < 1) goto label_0x1bb594;
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((arg0 != 0) ? ((r25 > 0x2710) ? (r25 - 1) : 0x24cb016ea) : r25));
    r28 = hook_or_fn_0x1bb10c(r1, @"id_p", r27, &local_0x90);
    r29 = hook_or_fn_0x1bb10c(r1, @"userID", r26, &local_0x90);
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((arg0 != 0) ? ((r25 > 0x2710) ? (r25 - 1) : 0x24cb016ea) : r25));
    r31 = hook_or_fn_0x1bb10c(r1, @"shortId", r30, &local_0x90);
    r32 = DYMsg(r6, @selector(length));
    if ((arg0 & 1)) goto label_0x1bb5bc;
    if (!r32) goto label_0x1bb5bc;
    r33 = hook_or_fn_0x1bb10c(r1, @"secUid", r6, &local_0x90);
    r34 = hook_or_fn_0x1bb10c(r1, @"secUserID", r6, &local_0x90);

label_0x1bb5bc: ;
    r35 = hook_or_fn_0x1bb10c(r1, @"nickname", r7);
    r36 = hook_or_fn_0x1bb10c(r1, @"nickName", r7);
    r37 = hook_or_fn_0x1bb10c(r1, @"displayId", r7);
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r24);
    r39 = hook_or_fn_0x1bb10c(r1, @"level", r38);
    r40 = DYMsg(@"", @selector(length));
    if (!r40) goto label_0x1bb694;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveImage")) goto label_0x1bb694;
    r41 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveImage"), @selector(alloc)), @selector(init));
    if (!r41) goto label_0x1bb698;
    r42 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), @"");
    r43 = hook_or_fn_0x1bb10c(r41, @"urlListArray", r42);
    r44 = hook_or_fn_0x1bb10c(r41, @"URLListArray", r42);
    r45 = hook_or_fn_0x1bb10c(r41, @"uri", @"");
    goto label_0x1bb698;
    if (@"uri" != 1) goto label_0x1bb790;
    r46 = DYCallSDK(objc_begin_catch, r41, @"uri", @"");
    r47 = DYCallSDK(objc_end_catch, r46, @"uri", @"");

label_0x1bb694: ;
    if (!0) goto label_0x1bb6c4;
    r48 = hook_or_fn_0x1bb10c(r1, @"avatarThumb", 0);
    r49 = hook_or_fn_0x1bb10c(r1, @"avatarMedium", 0);
    r50 = hook_or_fn_0x1bb10c(r1, @"avatarLarge", 0);

label_0x1bb6c4: ;
    r51 = hook_or_fn_0x1bbfd8(r24);
    if (!r51) goto label_0x1bb73c;
    r52 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r51);
    r53 = hook_or_fn_0x1bb10c(r1, @"badgeImageListArray", r52);
    r54 = DYMsg(r51, @selector(copy));
    r55 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r54);
    r56 = hook_or_fn_0x1bb10c(r1, @"badgeImageListV2Array", r55);
    goto label_0x1bb77c;
    if (@"badgeImageListV2Array" != 1) goto label_0x1bb790;
    r57 = DYCallSDK(objc_begin_catch, r1, @"badgeImageListV2Array", r55);
    r58 = DYCallSDK(objc_end_catch, r57, @"badgeImageListV2Array", r55);

label_0x1bb778: ;
    if (stack_chk_guard != v8) goto label_0x1bb78c;
    return 0;

label_0x1bb78c: ;

label_0x1bb790: ;
    r59 = __Unwind_Resume();

label_0x1bb3b4: ;
label_0x1bb3b8: ;
label_0x1bb3f0: ;
label_0x1bb480: ;
label_0x1bb48c: ;
label_0x1bb498: ;
label_0x1bb4b0: ;
label_0x1bb4b8: ;
label_0x1bb594: ;
label_0x1bb698: ;
label_0x1bb73c: ;
label_0x1bb77c: ;
    return (DYVal)DYVal();
}

// [0x1bb794..0x1bba98] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1bb794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x0, local_0x40, local_0x78;
    DYVal stack_chk_guard, v8, w1;
    r1 = DYMsg(arg0[0x20], arg0[0x30], arg0[0x28]);

label_0x1bb7bc: ;
    if (arg0[0x38] == 1) goto label_0x1bb84c;
    r2 = DYMsg(@[@"dispatchGiftMessage:", @"receiveGiftMessage:", @"handleGiftMessage:", @"addGiftMessage:", @"playEffectWithGiftMessage:", @"playGiftAnimationWithMessage:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (!r2) goto label_0x1bb84c;

label_0x1bb804: ;
    if ((*DYVal(v8)) == (*arg0[0x38])) goto label_0x1bb814;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"dispatchGiftMessage:", @"receiveGiftMessage:", @"handleGiftMessage:", @"addGiftMessage:", @"playEffectWithGiftMessage:", @"playGiftAnimationWithMessage:"]);
    r4 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r5 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x88d600)), r4);
    if ((r5 & 1)) goto label_0x1bb840;
    if ((0 + 1) < r2) goto label_0x1bb808;
    r6 = DYMsg(@[@"dispatchGiftMessage:", @"receiveGiftMessage:", @"handleGiftMessage:", @"addGiftMessage:", @"playEffectWithGiftMessage:", @"playGiftAnimationWithMessage:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x78, 16);
    if (r6) goto label_0x1bb804;
    goto label_0x1bb84c;

label_0x1bb840: ;
    r7 = DYMsg((*DYVal(0x88d600)), r4, arg0[0x28]);
    r8 = DYCallSDK(NSSelectorFromString, @"diamondHasUpdated", r4, arg0[0x28]);
    if (!(*DYVal(0x88d5f8))) goto label_0x1bb868;
    r9 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x88d5f8)), r8, arg0[0x28]);
    if (!(r9 & 1)) goto label_0x1bb868;
    r10 = DYMsg((*DYVal(0x88d5f8)), r8, arg0[0x28]);
    if (!(*DYVal(0x88d5f0))) goto label_0x1bba20;
    r11 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r11) goto label_0x1bba20;
    r12 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r13 = DYMsg(r12, @selector(liveLocalSyncRankEnabled));
    if (!r13) goto label_0x1bba1c;
    if (((g_data_0x88d680 < 1) & 1)) goto label_0x1bba20;
    r14 = DYCallSDK(NSSelectorFromString, @"addFakeMessage:", r8, arg0[0x28]);
    r15 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x88d5f0)), r14, arg0[0x28]);
    if (!(r15 & 1)) goto label_0x1bba20;
    r16 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, r14, arg0[0x28]);
    r17 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, r14, arg0[0x28]);
    if (!g_data_0x88d628) goto label_0x1bba1c;
    r18 = DYCallSDK(objc_opt_respondsToSelector, g_data_0x88d628, @selector(copyWithZone:), arg0[0x28]);
    if (!(r18 & 1)) goto label_0x1bba1c;
    r19 = DYMsg(g_data_0x88d628, @selector(copy));
    if (!r19) goto label_0x1bba1c;
    r20 = hook_or_fn_0x1ba994(g_data_0x88d628, @"common", arg0[0x28]);
    r21 = hook_or_fn_0x1ba994(r20, @"method", arg0[0x28]);
    r22 = hook_or_fn_0x1bae30(r21, @"method", arg0[0x28]);
    r23 = DYMsg(r22, @selector(length));
    if (r23) goto label_0x1bb99c;
    r24 = DYMsg(g_data_0x88d628, @selector(class));
    r25 = DYCallSDK(NSStringFromClass, r24, @"method", arg0[0x28]);
    r26 = DYMsg(r25, @selector(containsString:), @"RoomRank");

label_0x1bb99c: ;
    r27 = hook_or_fn_0x1baf7c(((r26 != 0) ? DYVal(@"WebcastRoomRankMessage" ) : DYVal(@"WebcastRoomUserSeqMessage")));
    if (!r27) goto label_0x1bb9c0;
    r28 = hook_or_fn_0x1bb10c(r19, @"common", r27);

label_0x1bb9c0: ;
    r29 = hook_or_fn_0x1bba98(r19);
    r30 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x40);
    if (stack_chk_guard != &hook_or_fn_0x1bbdc0) goto label_0x1bba3c;
    return (*DYVal(0x88d600));

label_0x1bba3c: ;
    if (w1 != 1) goto label_0x1bba94;
    r31 = DYCallSDK(objc_begin_catch);
    r32 = DYCallSDK(objc_end_catch, r31);
    goto label_0x1bba1c;
    if (w1 != 1) goto label_0x1bba94;
    r33 = DYCallSDK(objc_begin_catch, r32);
    r34 = DYCallSDK(objc_end_catch, r33);
    goto label_0x1bb84c;
    if (w1 != 1) goto label_0x1bba94;
    r35 = DYCallSDK(objc_begin_catch, r34);
    r36 = DYCallSDK(objc_end_catch, r35);
    goto label_0x1bb868;
    if (!w1) goto label_0x1bba94;
    if (w1 != 1) goto label_0x1bba94;
    r37 = DYCallSDK(objc_begin_catch, r36);
    r38 = DYCallSDK(objc_end_catch, r37);
    goto label_0x1bb7bc;

label_0x1bba94: ;
    r39 = __Unwind_Resume();

label_0x1bb808: ;
label_0x1bb814: ;
label_0x1bb84c: ;
label_0x1bb868: ;
label_0x1bba1c: ;
label_0x1bba20: ;
    return (DYVal)DYVal();
}

// [0x1bba98..0x1bbdc0] // Refs: DAIConfig, DAILiveLocalGift, NSMutableArray, NSMutableIndexSet
DYVal hook_or_fn_0x1bba98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v0, v2, w1;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1bbd9c;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalSyncRankEnabled));
    if (!r3) goto label_0x1bbd98;
    if (g_data_0x88d680 < 1) goto label_0x1bbd9c;
    r4 = hook_or_fn_0x1ba994(arg0, @"ranksArray", arg2, arg3);
    if (!r4) goto label_0x1bbb14;
    goto label_0x1bbb30;

label_0x1bbb14: ;
    r5 = hook_or_fn_0x1ba994(arg0, @"seatsArray");
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x1bbd98;
    r8 = DYMsg(r5, @selector(count));
    if (!r8) goto label_0x1bbd98;
    r9 = DYMsg(r5, @selector(firstObject));
    if (!r9) goto label_0x1bbd90;
    r10 = DYCallSDK(objc_opt_respondsToSelector, r9, @selector(copyWithZone:));
    if (!(r10 & 1)) goto label_0x1bbd90;
    r11 = DYMsg(r9, @selector(copy));
    if (!r11) goto label_0x1bbd90;
    r12 = hook_or_fn_0x1bbdec(r11, @selector(copyWithZone:));
    if (!r12) goto label_0x1bbba0;
    r13 = hook_or_fn_0x1bb10c(r11, @"user", r12);

label_0x1bbba0: ;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), g_data_0x88d680);
    r15 = hook_or_fn_0x1bb10c(r11, @"score", r14);
    if (g_data_0x88d680 < 0x2710) goto label_0x1bbc00;
    goto label_0x1bbc0c;

label_0x1bbc00: ;

label_0x1bbc0c: ;
    r16 = DYMsg(v0, @selector(stringWithFormat:), v2);
    r17 = hook_or_fn_0x1bb10c(r11, @"scoreStr", r16);
    r18 = hook_or_fn_0x1bb10c(r11, @"rank", 0x801270);
    r19 = hook_or_fn_0x1bbdf4(r18, @"rank", 0x801270);
    r20 = hook_or_fn_0x1ba994(r19, @"userID", 0x801270);
    r21 = hook_or_fn_0x1bae30(r20, @"userID", 0x801270);
    r22 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r23 = DYMsg(r5, @selector(count));
    if (0 >= r23) goto label_0x1bbd58;
    r24 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    r25 = hook_or_fn_0x1ba994(r24, @"user", 0);
    r26 = hook_or_fn_0x1ba994(r25, @"id_p", 0);
    if (r26) goto label_0x1bbd10;
    r27 = hook_or_fn_0x1ba994(r25, @"userID", 0);

label_0x1bbd10: ;
    r28 = hook_or_fn_0x1bae30();
    if (r26) goto label_0x1bbd28;
    r29 = DYMsg(r21, @selector(length));
    if (!r29) goto label_0x1bbd48;
    r30 = DYMsg(r28, @selector(isEqualToString:), r21);
    if (!r30) goto label_0x1bbd48;
    r31 = DYMsg(r22, @selector(addIndex:), 0);
    goto label_0x1bbcac;

label_0x1bbd58: ;
    r32 = DYMsg(r22, @selector(count));
    if (!r32) goto label_0x1bbd6c;
    r33 = DYMsg(r5, @selector(removeObjectsAtIndexes:), r22);

label_0x1bbd6c: ;
    r34 = DYMsg(r5, @selector(insertObject:atIndex:), r11, 0);

label_0x1bbd9c: ;
    return arg0;
    if (w1 != 1) goto label_0x1bbdbc;
    r35 = DYCallSDK(objc_begin_catch, arg0);
    r36 = DYCallSDK(objc_end_catch, r35);
    goto label_0x1bbd90;

label_0x1bbdbc: ;
    r37 = __Unwind_Resume();

label_0x1bbb30: ;
label_0x1bbcac: ;
label_0x1bbd28: ;
label_0x1bbd48: ;
label_0x1bbd90: ;
label_0x1bbd98: ;
    return (DYVal)DYVal();
}

// [0x1bbdc0..0x1bbdec]
DYVal hook_or_fn_0x1bbdc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], arg1, arg2);
    return r1;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg2, arg3);
    return DYCallSDK(objc_end_catch, r2, arg1, arg2, arg3);
}

// [0x1bbdec..0x1bbdf4]
DYVal hook_or_fn_0x1bbdec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1bb27c(0, arg1, arg2, arg3);
}

// [0x1bbdf4..0x1bbfd8]
DYVal hook_or_fn_0x1bbdf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v10, v2, v29, v8;
    r1 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r1) goto label_0x1bbfac;

label_0x1bbe3c: ;

label_0x1bbe40: ;
    if ((*DYVal(v8)) == (*DYVal(r1))) goto label_0x1bbe60;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"]);

label_0x1bbe60: ;
    if (!DYCallSDK(NSClassFromString, v8[v10])) goto label_0x1bbf84;
    r3 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r3) goto label_0x1bbf84;

label_0x1bbe90: ;

label_0x1bbe94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bbea4;
    r4 = DYCallSDK(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"]);

label_0x1bbea4: ;
    r5 = DYCallSDK(NSSelectorFromString, v8[0]);
    r6 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, v8[v10]), r5);
    if (!(r6 & 1)) goto label_0x1bbf54;
    r7 = DYMsg(DYCallSDK(NSClassFromString, v8[v10]), r5, v2);
    if (!r7) goto label_0x1bbf54;
    r8 = hook_or_fn_0x1ba994(r7, @"currentLoginUser");
    if (r8) goto label_0x1bbf10;
    r9 = hook_or_fn_0x1ba994(r7, @"currentUser");
    if (!r9) goto label_0x1bbf4c;

label_0x1bbf10: ;
    r10 = hook_or_fn_0x1ba994(r9, @"userID");
    r11 = hook_or_fn_0x1bae30(r10, @"userID");
    r12 = DYMsg(r11, @selector(length));
    if (!(r12 == 0)) goto label_0x1bbfb4;
    if ((0 + 1) < r3) goto label_0x1bbe94;
    goto label_0x1bbf74;
    if (@"userID" != 1) goto label_0x1bbfd4;
    r13 = DYCallSDK(objc_begin_catch, r7, @"userID");
    r14 = DYCallSDK(objc_end_catch, r13, @"userID");
    goto label_0x1bbf54;

label_0x1bbf74: ;
    r15 = DYMsg(@[@"sharedService", @"sharedInstance", @"defaultService", @"sharedManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r15) goto label_0x1bbe90;

label_0x1bbf84: ;
    if ((v10 + 1) < v8) goto label_0x1bbe40;
    r16 = DYMsg(@[@"AWEUserService", @"DYUserServiceImp", @"AWEAccountManager"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r16) goto label_0x1bbe3c;

label_0x1bbfac: ;
    goto label_0x1bbfb8;
    if (stack_chk_guard != v8) goto label_0x1bbfd0;
    return 0;

label_0x1bbfd0: ;

label_0x1bbfd4: ;
    r17 = __Unwind_Resume();

label_0x1bbf4c: ;
label_0x1bbf54: ;
label_0x1bbfb4: ;
label_0x1bbfb8: ;
    return (DYVal)DYVal();
}

// [0x1bbfd8..0x1bc22c] // Refs: HTSLiveImage, HTSLiveImage_Content, NSMutableArray, NSNumber
DYVal hook_or_fn_0x1bbfd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveImage")) goto label_0x1bc218;
    r1 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveImage"), @selector(alloc)), @selector(init));
    if (!r1) goto label_0x1bc21c;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://p3-webcast.douyinpic.com/img/webcast/new_user_grade_level_v1_%ld.png~tplv-obj.image");
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://p6-webcast.douyinpic.com/img/webcast/new_user_grade_level_v1_%ld.png~tplv-obj.image");
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://p9-webcast.douyinpic.com/img/webcast/new_user_grade_level_v1_%ld.png~tplv-obj.image");
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObjects:), r2);
    r6 = hook_or_fn_0x1bb10c(r1, @"urlListArray", r5, arg3);
    r7 = hook_or_fn_0x1bb10c(r1, @"URLListArray", r5, arg3);
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"webcast/new_user_grade_level_v1_%ld.png");
    r9 = hook_or_fn_0x1bb10c(r1, @"uri", r8, arg3);
    r10 = hook_or_fn_0x1bb10c(r1, @"imageType", 0x801270, arg3);
    r11 = hook_or_fn_0x1bb10c(r1, @"width", 0x8012a0, arg3);
    r12 = hook_or_fn_0x1bb10c(r1, @"height", @(9007199261256542), arg3);
    if (!DYCallSDK(NSClassFromString, @"HTSLiveImage_Content")) goto label_0x1bc1d8;
    r13 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveImage_Content"), @selector(alloc)), @selector(init));
    if (!r13) goto label_0x1bc1d8;
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r15 = hook_or_fn_0x1bb10c(r13, @"name", r14, arg3);
    r16 = hook_or_fn_0x1bb10c(r13, @"fontColor", @"#FFFFFF", arg3);
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), ((((arg0 > 1) ? arg0 : (0 + 1)) < 0x4b) ? ((arg0 > 1) ? arg0 : (0 + 1)) : 75));
    r18 = hook_or_fn_0x1bb10c(r13, @"level", r17, arg3);
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"荣誉等级%ld级");
    r20 = hook_or_fn_0x1bb10c(r13, @"alternativeText", r19, arg3);
    r21 = hook_or_fn_0x1bb10c(r1, @"content", r13, arg3);
    goto label_0x1bc21c;
    if (@"content" != 1) goto label_0x1bc228;
    r22 = DYCallSDK(objc_begin_catch, r1, @"content", r13, arg3);
    r23 = DYCallSDK(objc_end_catch, r22, @"content", r13, arg3);
    goto label_0x1bc1d8;
    if (@"content" != 1) goto label_0x1bc228;
    r24 = DYCallSDK(objc_begin_catch, r23, @"content", r13, arg3);
    r25 = DYCallSDK(objc_end_catch, r24, @"content", r13, arg3);

label_0x1bc218: ;

label_0x1bc21c: ;
    return 0;

label_0x1bc228: ;
    r26 = __Unwind_Resume();

label_0x1bc1d8: ;
    return (DYVal)DYVal();
}

// [0x1bc22c..0x1bc2dc] // GlobalBlock struct @ 0x73ffe0 | Keys: dai_v103_live_rare_gifts | Refs: NSArray, NSMutableArray, NSMutableDictionary, NSUserDefaults
DYVal __global_block_invoke_0x1bc22c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d660 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    g_data_0x88d670 = r2;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(arrayForKey:), @"dai_v103_live_rare_gifts");
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"dai_v103_live_rare_gifts", arg3);
    if (!(r6 & 1)) goto label_0x1bc2ac;
    r7 = DYMsg(r4, @selector(mutableCopy));
    goto label_0x1bc2bc;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d668 = r8;
    return r4;

label_0x1bc2ac: ;
label_0x1bc2bc: ;
    return (DYVal)DYVal();
}

// [0x1bc2dc..0x1bc2e0]
DYVal hook_or_fn_0x1bc2dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1b9be8(0, arg0[0x20], 1, 0);
}

// [0x1bc2e0..0x1bc38c] // Refs: DAIVideoExtractor, DKPromptContent, UIImage
DYVal hook_or_fn_0x1bc2e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTone:), 1);
    r4 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"gift.fill");
    r5 = DYMsg(r2, @selector(setIcon:), r4);
    r6 = DYMsg(r2, @selector(setTitle:), arg0[0x20]);
    r7 = DYMsg(r1, @selector(windowScene));
    r8 = hook_or_fn_0x02e570(r2, r7, @"dyins.livegift", arg3);
    return r1;
}

#pragma mark - @implementation DAILiveLocalGift

@implementation DAILiveLocalGift

// [0x1bc38c..0x1bc42c]
+ (void)installIfEnabled {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveLocalGiftEnabled));
    if (!r2) goto label_0x1bc3dc;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(hasAcceptedLiveGiftDisclaimer));
    goto label_0x1bc3e0;

label_0x1bc3dc: ;
    if ((1 & 1)) goto label_0x1bc424;
    if ((g_data_0x88be12 & 1)) goto label_0x1bc424;
    if ((g_data_0x88be13 & 1)) goto label_0x1bc424;
    g_data_0x88be13 = 1;
    r5 = DYCallSDK(dispatch_time, 0, 0xd09dc300);
    DYCallSDK(dispatch_after, r5, dispatch_main_q, __global_block_0x1beb98);
    return;

label_0x1bc424: ;
    return;

label_0x1bc3e0: ;
    return;
}

// [0x1bc42c..0x1bc54c]
+ (void)ensureLiveDispatcherObserverInstalled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    if ((g_data_0x88be14 & 1)) goto label_0x1bc538;
    if (!DYCallSDK(NSClassFromString, @"IESLiveIMMessageDispatcher")) goto label_0x1bc538;
    r1 = DYCallSDK(NSSelectorFromString, @"messageDidDispatch:");
    r2 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveIMMessageDispatcher"), r1);
    if (!r2) goto label_0x1bc538;
    g_data_0x88be14 = 1;
    r3 = DYCallSDK(method_getImplementation, r2, r1);
    r4 = DYCallSDK(imp_implementationWithBlock, &local_0x0, r1);
    r5 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveIMMessageDispatcher"), r1, 0, 118);
    if (!r5) goto label_0x1bc530;
    g_data_0x1bd6fc = r5;
    if (g_data_0x88d5e8) goto label_0x1bc500;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d5e8 = r6;
    r7 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveIMMessageDispatcher"), r1, 0, 118);
    r8 = hook_or_fn_0x1bda28(@"IESLiveIMMessageDispatcher", @"messageDidDispatch:", r7, 118);
    goto label_0x1bc534;
    r9 = DYCallSDK(imp_removeBlock, 0x88d000, @"messageDidDispatch:", r7, 118);
    r10 = __Block_object_dispose(&local_0x30, 8, r7, 118);

label_0x1bc538: ;
    return;
    goto label_0x1bc544;
    r11 = __Block_object_dispose(&local_0x30, 8);
    r12 = __Unwind_Resume(v0, 8);

label_0x1bc500: ;
label_0x1bc530: ;
label_0x1bc534: ;
label_0x1bc544: ;
    return;
}

// [0x1bc54c..0x1bc5ac]
+ (BOOL)isCurrentlyActive {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveLocalGiftEnabled));
    if (!r2) goto label_0x1bc598;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(hasAcceptedLiveGiftDisclaimer));
    goto label_0x1bc59c;

label_0x1bc598: ;
    return 0;

label_0x1bc59c: ;
    return (BOOL)DYVal();
}

// [0x1bc5ac..0x1bc5e8]
+ (BOOL)isWealthLevelActive {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(self, @selector(isCurrentlyActive));
    if (!r1) goto label_0x1bc5e0;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalWealthLevelEnabled));

label_0x1bc5e0: ;
    return v0;
}

// [0x1bc5e8..0x1bc6d8]
+ (id)summaryTextForCurrentConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(isCurrentlyActive));
    if (!r1) goto label_0x1bc664;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalWealthLevelEnabled));
    if (!r3) goto label_0x1bc670;
    r4 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(liveLocalWealthLevel));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"Lv.%ld");
    goto label_0x1bc678;

label_0x1bc664: ;
    goto label_0x1bc6cc;

label_0x1bc670: ;
    r7 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(liveLocalDiamondCurrent));
    r9 = hook_or_fn_0x1bd5f0(r8);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已开启 · %@钻 · %@");

label_0x1bc6cc: ;
    return r10;

label_0x1bc678: ;
    return (id)DYVal();
}

// [0x1bc6d8..0x1bc708]
+ (NSUInteger)capturedRareGiftCount {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1ba9fc(self);
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r3 = DYMsg(g_data_0x88d668, @selector(count));
    r4 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4);
    return r3;
}

// [0x1bc708..0x1bc734]
+ (NSInteger)currentSessionContribution {
    DYVal r1, r2;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r2 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4);
    return g_data_0x88d680;
}

// [0x1bc734..0x1bc7a8]
+ (void)resetSessionContributionAndBalance {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    g_data_0x88d678 = 0;
    r2 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4);
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(liveLocalDiamondConfigured));
    r5 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setLiveLocalDiamondCurrent:), r4);
    return;
}

// [0x1bc7a8..0x1bc818]
+ (id)diamondBalanceText {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveLocalDiamondCurrent));
    r3 = hook_or_fn_0x1bd5f0(r2);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 钻");
    return r4;
}

// [0x1bc818..0x1bc864]
+ (void)refreshGiftStoreDiamondUI {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2, w1;
    r1 = DYCallSDK(NSSelectorFromString, @"diamondHasUpdated");
    if (!(*DYVal(0x88d5f8))) goto label_0x1bc840;
    r2 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x88d5f8)), r1);
    if (!(r2 & 1)) goto label_0x1bc840;
    r3 = DYMsg((*DYVal(0x88d5f8)), r1, v2);

label_0x1bc840: ;
    return;
    if (w1 != 1) goto label_0x1bc860;
    r4 = DYCallSDK(objc_begin_catch, (*DYVal(0x88d5f8)));
    r5 = DYCallSDK(objc_end_catch, r4);
    goto label_0x1bc840;

label_0x1bc860: ;
    r6 = __Unwind_Resume();
    return;
}

// [0x1bc864..0x1bc944]
+ (void)presentComplianceGateFromViewController:(id)presentComplianceGateFromViewController onAccepted:(id /* block */)onAccepted {
    DYVal r1, r2, r3;
    DYVal local_0x18;
    if (!presentComplianceGateFromViewController) goto label_0x1bc938;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasAcceptedLiveGiftDisclaimer));
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(presentComplianceGateFromViewController:title:subtitle:clauses:checkboxText:countdownSeconds:confirmButtonTitle:cancelButtonTitle:onAccepted:), presentComplianceGateFromViewController, @"「直播间本地刷礼」合规与免责声明", @"零扣真钻 · 仅本地娱乐 · 严禁违法违规 · 与作者无关", @[@"1. 纯本地特效渲染：本功能仅在本机直播间本地渲染礼物特效、连击条、虚拟余额、财富等级与观众榜，绝不扣真实钻石，也不向服务器发送真实送礼请求。", @"2. 严禁违法违规：仅供个人正当娱乐与特效体验，严禁利用截图或录屏冒充真实消费、虚构流水、欺骗诱导主播或他人，或用于任何违法违规行为。", @"3. 责任完全自负：使用本功能产生的一切法律责任、账号风控后果及纠纷均由使用者本人独立承担，与插件作者无关。"], @"我已阅读并承诺：仅用于本地娱乐体验，绝不用于欺骗、冒充消费或任何违法违规行为，一切后果自负，与作者无关", ((r2 != 0) ? DYVal(0 ) : DYVal(5)), &local_0x18, @"暂不使用", @"我已知晓并开启");
    return;

label_0x1bc938: ;
    return;
}

// [0x1bc944..0x1bca80]
+ (void)presentRareGiftVaultFromViewController:(id)presentRareGiftVaultFromViewController {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x28;
    if (!g_data_0x88ba58) goto label_0x1bc980;
    g_data_0x88ba58 = 0;
    r1 = DYMsg(g_data_0x88ba58, @selector(closeAnimated:), 0);
    goto label_0x1bca5c;

label_0x1bc980: ;
    if (!presentRareGiftVaultFromViewController) goto label_0x1bca60;
    r2 = DYMsg(objc_getClass("DAILiveRareGiftOverlayPage"), @selector(new));
    r3 = DYMsg(DYMsg(objc_getClass("DY778LAOverlay"), @selector(alloc)), @selector(initWithPage:), r2);
    r4 = DYMsg(r2, @selector(setHostOverlay:), r3);
    g_data_0x88ba58 = r3;
    *&local_0x28 = /* weak */ r3;
    r5 = DYMsg(r3, @selector(setDidClose:), &local_0x0);
    r6 = DYMsg(r3, @selector(showFromController:), presentRareGiftVaultFromViewController);
    if ((r6 & 1)) goto label_0x1bca50;
    g_data_0x88ba58 = 0;
    r7 = DYMsg(DYMsg(objc_getClass("DAILiveRareGiftVaultVC"), @selector(alloc)), @selector(init));
    r8 = DYMsg(presentRareGiftVaultFromViewController, @selector(navigationController));
    if (!r8) goto label_0x1bca44;
    r9 = DYMsg(presentRareGiftVaultFromViewController, @selector(navigationController));
    r10 = DYMsg(r9, @selector(pushViewController:animated:), r7, 1);
    goto label_0x1bca4c;

label_0x1bca44: ;
    r11 = DYMsg(presentRareGiftVaultFromViewController, @selector(presentViewController:animated:completion:), r7, 1, 0);
    return;
    goto label_0x1bca74;
    goto label_0x1bca74;
    r12 = __Unwind_Resume(presentRareGiftVaultFromViewController, r7, 1);

label_0x1bca4c: ;
label_0x1bca50: ;
label_0x1bca5c: ;
label_0x1bca60: ;
label_0x1bca74: ;
    return;
}

@end
