// ============================================================================
//  DAILiveRareGiftVaultVC.mm
//  Subsystem : DAI / LiveGift
//  Hierarchy : DAILiveRareGiftVaultVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x8833b0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 6 properties, 13 methods, 14 helper/hook funcs
//  Pref Keys : DYInsCommentCopyWithoutName, dai_v103_live_rare_gifts
//  Class Refs: DAIConfig, DAIJokerProfile, DAILiveLocalGift, DAITheme, HTSLiveGiftMessage, HTSLiveGiftMessage_Priority, HTSLiveGiftStruct, HTSLiveGiftTrayInfo (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1b8e90..0x1b8ef0]
DYVal hook_or_fn_0x1b8e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x1b8ed8;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b8ed8;
    r3 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1b8edc;
    r4 = DYCallSDK(objc_begin_catch, r3, r1, arg1, arg3);
    r5 = DYCallSDK(objc_end_catch, r4, r1, arg1, arg3);

label_0x1b8ed8: ;
    return 0;

label_0x1b8edc: ;
    return (DYVal)DYVal();
}

// [0x1b8ef0..0x1b9008] // Refs: NSString, UIPasteboard
DYVal hook_or_fn_0x1b8ef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v1;
    r1 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r2 = DYMsg(r1, @selector(changeCount));
    if (r2 == arg1) goto label_0x1b8ff8;
    r3 = DYMsg(r1, @selector(string));
    r4 = DYMsg(@"@", @selector(stringByAppendingString:), arg0);
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r3, r5, arg0, arg3);
    if (!(r6 & 1)) goto label_0x1b8fa8;
    r7 = DYMsg(r3, @selector(hasPrefix:), r4);
    if (!r7) goto label_0x1b8fa8;
    r8 = DYMsg(r4, @selector(length));
    r9 = DYMsg(r3, @selector(substringFromIndex:), r8);
    r10 = DYMsg(r9, @selector(rangeOfString:options:), @"^\\s*[:：]\\s*", 1024);
    if (r10 != 9223372036854775807) goto label_0x1b8fb0;
    goto label_0x1b8fd8;

label_0x1b8fa8: ;
    goto label_0x1b8fdc;

label_0x1b8fb0: ;
    r11 = DYMsg(r9, @selector(substringFromIndex:), (v0 + v1));
    r12 = DYMsg(r11, @selector(length));
    if (!((r12 == 0) ? DYVal(0 ) : DYVal(r11))) goto label_0x1b8ff4;
    r13 = DYMsg(r1, @selector(setString:), ((r12 == 0) ? DYVal(0 ) : DYVal(r11)));
    return arg0;

label_0x1b8fd8: ;
label_0x1b8fdc: ;
label_0x1b8ff4: ;
label_0x1b8ff8: ;
    return (DYVal)DYVal();
}

// [0x1b9008..0x1b9014]
DYVal hook_or_fn_0x1b9008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x1b8ef0(v8, arg1, arg2, arg3);
}

// [0x1b9014..0x1b906c] // GlobalBlock struct @ 0x73ff60 | Keys: DYInsCommentCopyWithoutName
DYVal __global_block_invoke_0x1b9014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsCommentCopyWithoutName", @"复制评论移除用户名", @"长按评论点「复制该评论」时只复制评论内容。抖音原生复制为「@用户名: 评论内容」，开启后为「评论内容」。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1b906c, @"长按评论点「复制该评论」时只复制评论内容。抖音原生复制为「@用户名: 评论内容」，开启后为「评论内容」。", arg3);
    return r1;
}

// [0x1b906c..0x1b908c] // GlobalBlock struct @ 0x73ff80 | Keys: DYInsCommentCopyWithoutName
DYVal __global_block_invoke_0x1b906c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DKPrefBool(@"DYInsCommentCopyWithoutName", arg1, arg2, arg3);
    if (!r1) goto label_0x1b9084;
    return hook_or_fn_0x1b8c70(r1, arg1, arg2, arg3);

label_0x1b9084: ;
    return v0;
}

// [0x1b9b54..0x1b9ba0]
DYVal hook_or_fn_0x1b9b54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1b9b94;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x1b9b94: ;
    return (DYVal)DYVal();
}

// [0x1b9ba0..0x1b9be8]
DYVal hook_or_fn_0x1b9ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_time, 0, 0x11e1a300, arg2, arg3);
    r2 = DYCallSDK(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
    return r2;
}

// [0x1b9be8..0x1ba994] // Refs: DAIConfig, DAILiveLocalGift, HTSLiveGiftMessage, HTSLiveGiftMessage_Priority
DYVal hook_or_fn_0x1b9be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133;
    DYVal local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1ba970;
    if (!arg0) goto label_0x1b9c3c;
    r2 = DYMsg(arg0, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, arg1, arg2, arg3);
    goto label_0x1b9c44;

label_0x1b9c3c: ;

label_0x1b9c44: ;
    g_data_0x88d630 = @"(nil)";
    if (!arg0) goto label_0x1b9d14;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveGiftStruct")) goto label_0x1b9c84;
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"HTSLiveGiftStruct"));
    if ((r4 & 1)) goto label_0x1b9d08;
    r5 = DYMsg(@[@"gift", @"giftStruct", @"giftModel", @"model", @"realGift", @"originGift"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (!r5) goto label_0x1b9d08;

label_0x1b9cac: ;

label_0x1b9cb0: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x1b9cc0;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"gift", @"giftStruct", @"giftModel", @"model", @"realGift", @"originGift"]);

label_0x1b9cc0: ;
    r7 = hook_or_fn_0x1ba994(arg0, v8[0]);
    if (!r7) goto label_0x1b9cec;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveGiftStruct")) goto label_0x1b9d18;
    r8 = DYCallSDK(objc_opt_isKindOfClass, r7, DYCallSDK(NSClassFromString, @"HTSLiveGiftStruct"));
    if ((r8 & 1)) goto label_0x1b9d18;
    if ((0 + 1) < r5) goto label_0x1b9cb0;
    r9 = DYMsg(@[@"gift", @"giftStruct", @"giftModel", @"model", @"realGift", @"originGift"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (r9) goto label_0x1b9cac;
    goto label_0x1b9d18;

label_0x1b9d14: ;
    if (!0) goto label_0x1b9d2c;
    goto label_0x1b9f48;

label_0x1b9d2c: ;
    if (arg1 < 1) goto label_0x1b9d88;
    r10 = hook_or_fn_0x1ba9fc();
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r12 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, @"%lld");
    r13 = DYMsg(g_data_0x88d660, @selector(objectForKeyedSubscript:), r11);
    if (!r13) goto label_0x1b9d90;
    goto label_0x1b9dac;

label_0x1b9d88: ;
    goto label_0x1b9f40;

label_0x1b9d90: ;
    r14 = DYMsg(g_data_0x88d670, @selector(objectForKeyedSubscript:), r11);
    r15 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, r11);
    if (!r14) goto label_0x1b9dc8;
    goto label_0x1b9f38;
    if (!(*DYVal(0x88d5f8))) goto label_0x1b9f2c;
    r16 = hook_or_fn_0x1ba994((*DYVal(0x88d5f8)), @"giftModels", r11);
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, r11);
    if (!(r18 & 1)) goto label_0x1b9f10;
    r19 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (!r19) goto label_0x1b9f08;

label_0x1b9e30: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1b9e44;
    r20 = DYCallSDK(objc_enumerationMutation, r16);

label_0x1b9e44: ;
    r21 = hook_or_fn_0x1baa24(v8[0], 0);
    r22 = hook_or_fn_0x1ba994(v8[0], @"id_p");
    if (!r22) goto label_0x1b9e7c;
    goto label_0x1b9ec8;

label_0x1b9e7c: ;
    r23 = hook_or_fn_0x1ba994(v8[0], @"giftID");
    if (!r23) goto label_0x1b9ea4;
    goto label_0x1b9ec8;

label_0x1b9ea4: ;
    r24 = hook_or_fn_0x1ba994(v8[0], @"giftId");

label_0x1b9ec8: ;
    r25 = hook_or_fn_0x1badf0();
    if (!1) goto label_0x1b9ed8;

label_0x1b9ed8: ;
    if (r22) goto label_0x1b9ee0;
    if (r25 == arg1) goto label_0x1b9f18;
    if ((0 + 1) < r19) goto label_0x1b9e34;
    r26 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (r26) goto label_0x1b9e30;

label_0x1b9f08: ;
    goto label_0x1b9f20;
    goto label_0x1b9f2c;
    if (!0) goto label_0x1b9f30;

label_0x1b9f2c: ;
    if (arg1 > 0) goto label_0x1b9f84;
    if (!0) goto label_0x1b9f84;
    r27 = hook_or_fn_0x1ba994(0, @"id_p");
    if (!r27) goto label_0x1b9fa4;
    goto label_0x1b9fe8;

label_0x1b9f84: ;
    if (0) goto label_0x1ba008;
    goto label_0x1ba07c;
    r28 = hook_or_fn_0x1ba994(0, @"giftID");
    if (!r28) goto label_0x1b9fcc;
    goto label_0x1b9fe8;
    r29 = hook_or_fn_0x1ba994(0, @"giftId");

label_0x1b9fe8: ;
    r30 = hook_or_fn_0x1badf0(r29);
    if (!1) goto label_0x1b9ffc;

label_0x1b9ffc: ;
    if (r27) goto label_0x1ba004;
    r31 = hook_or_fn_0x1baa24(0, 0);
    r32 = hook_or_fn_0x1ba994(0, @"diamondCount");
    r33 = hook_or_fn_0x1badf0(r32, @"diamondCount");
    r34 = hook_or_fn_0x1ba994(0, @"name");
    r35 = hook_or_fn_0x1bae30(r34, @"name");
    r36 = DYMsg(r35, @selector(length));
    if (r36) goto label_0x1ba090;

label_0x1ba090: ;
    r37 = DYMsg(objc_getClass("NSDate"), @selector(timeIntervalSinceReferenceDate));
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r39 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, @"%lld");
    if (!g_data_0x88d678) goto label_0x1ba12c;
    r40 = DYMsg(g_data_0x88d678, @selector(isEqualToString:), r38);
    if (!r40) goto label_0x1ba0fc;
    if ((d8 - d0) <= 0.12) goto label_0x1ba0fc;
    r41 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, r38);
    goto label_0x1ba964;

label_0x1ba0fc: ;
    if (!g_data_0x88d678) goto label_0x1ba12c;
    r42 = DYMsg(g_data_0x88d678, @selector(isEqualToString:), r38);
    if (!r42) goto label_0x1ba12c;
    if ((d8 - d0) <= 4) goto label_0x1ba12c;
    goto label_0x1ba140;
    g_data_0x88d678 = r38;

label_0x1ba140: ;
    g_data_0x88d690 = d8;
    g_data_0x88d698 = (g_data_0x88d698 + 1);
    r43 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4);
    r44 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r45 = DYMsg(r44, @selector(liveLocalDiamondCurrent));
    if ((d8 - d0) >= 4) goto label_0x1ba1a0;
    r46 = DYMsg(r44, @selector(liveLocalDiamondConfigured));

label_0x1ba1a0: ;
    r47 = DYMsg(r44, @selector(setLiveLocalDiamondCurrent:), v2);
    r48 = DYCallSDK(NSSelectorFromString, @"addFakeMessage:");
    if (!(*DYVal(0x88d5f0))) goto label_0x1ba95c;
    r49 = DYCallSDK(objc_opt_respondsToSelector, (*DYVal(0x88d5f0)), r48);
    if (!(r49 & 1)) goto label_0x1ba95c;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveGiftMessage")) goto label_0x1ba95c;
    if (!0) goto label_0x1ba20c;
    r50 = hook_or_fn_0x1ba994(0, @"primaryEffectId");
    r51 = hook_or_fn_0x1badf0(r50, @"primaryEffectId");
    goto label_0x1ba210;

label_0x1ba20c: ;

label_0x1ba210: ;
    r52 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r53 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4);
    if (!(*((0 != 0) ? DYVal(0x88d620 ) : DYVal(0x88d618)))) goto label_0x1ba280;
    r54 = DYCallSDK(objc_opt_respondsToSelector, (*((0 != 0) ? DYVal(0x88d620 ) : DYVal(0x88d618))), @selector(copyWithZone:));
    if (!(r54 & 1)) goto label_0x1ba280;
    r55 = DYMsg((*((0 != 0) ? DYVal(0x88d620 ) : DYVal(0x88d618))), @selector(copy));
    if (r55) goto label_0x1ba28c;

label_0x1ba280: ;
    r56 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveGiftMessage"), @selector(alloc)), @selector(init));
    if (!r56) goto label_0x1ba948;

label_0x1ba28c: ;
    r57 = DYCallSDK(objc_setAssociatedObject, 0x5c2814, kCFBooleanTrue, 1);
    r58 = hook_or_fn_0x1bae9c(r57, 0x5c2814, kCFBooleanTrue, 1);
    r59 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 送出了 %@ ×%ld");
    r60 = hook_or_fn_0x1baf7c(@"WebcastGiftMessage", 0x5c2814, @"%@ 送出了 %@ ×%ld", 1);
    if (!r60) goto label_0x1ba354;
    r61 = hook_or_fn_0x1bb10c(r60, @"describe", r59, 1);
    r62 = hook_or_fn_0x1bb1e0(r59, r59, r59, 1);
    if (!r62) goto label_0x1ba340;
    r63 = hook_or_fn_0x1bb10c(r60, @"displayText", r62, 1);
    r64 = hook_or_fn_0x1bb10c(v0, @"common", r60, 1);

label_0x1ba354: ;
    r65 = hook_or_fn_0x1bb27c(1);
    if (!r65) goto label_0x1ba380;
    r66 = hook_or_fn_0x1bb10c(v0, @"user", r65);

label_0x1ba380: ;
    if (!arg3) goto label_0x1ba394;
    goto label_0x1ba3cc;
    r67 = hook_or_fn_0x1ba994((*DYVal(0x88d5f8)), @"toUser", arg3);
    if (!((r67 == 0) ? DYVal(g_data_0x88d610 ) : DYVal(r67))) goto label_0x1ba8a0;
    r68 = hook_or_fn_0x1bb10c(v0, @"toUser", ((r67 == 0) ? DYVal(g_data_0x88d610 ) : DYVal(r67)));
    if (!0) goto label_0x1ba3ec;
    r69 = hook_or_fn_0x1bb10c(v0, @"gift", 0);

label_0x1ba3ec: ;
    if (r30 < 1) goto label_0x1ba420;
    r70 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r30);
    r71 = hook_or_fn_0x1bb10c(v0, @"giftId", r70);
    r72 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r73 = DYMsg(r72, @selector(timeIntervalSince1970));
    r74 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r70);
    r75 = hook_or_fn_0x1bb10c(v0, @"groupId", r74);
    r76 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v10);
    r77 = hook_or_fn_0x1bb10c(v0, @"comboCount", r76);
    r78 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), ((@"礼物" hi 1) ? @"礼物" : (0 + 1)));
    r79 = hook_or_fn_0x1bb10c(v0, @"groupCount", r78);
    r80 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v10);
    r81 = hook_or_fn_0x1bb10c(v0, @"repeatCount", r80);
    r82 = hook_or_fn_0x1bb10c(v0, @"repeatEnd", @(9007199261256542));
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), v10);
    r84 = hook_or_fn_0x1bb10c(v0, @"totalCount", r83);
    r85 = hook_or_fn_0x1bb10c(v0, @"sendType", @(9007199261256542));
    r86 = hook_or_fn_0x1bb10c(v0, @"clientGiftSource", @(9007199261256542));
    r87 = hook_or_fn_0x1bb10c(v0, @"forceDisplayEffects", 0x801270);
    r88 = hook_or_fn_0x1bb10c(v0, @"bannedDisplayEffects", @(9007199261256542));
    r89 = hook_or_fn_0x1bb10c(v0, @"displayForSelf", 0x801270);
    r90 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((arg2 > 1) ? arg2 : (0 + 1)));
    r91 = hook_or_fn_0x1bb10c(v0, @"fanTicketCount", r90);
    r92 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), g_data_0x88d680);
    r93 = hook_or_fn_0x1bb10c(v0, @"roomFanTicketCount", r92);
    if (!(0 > 0)) goto label_0x1ba674;
    r94 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 0);
    r95 = hook_or_fn_0x1bb10c(v0, @"effectId", r94);
    r96 = hook_or_fn_0x1ba994(v0, @"assetIdsArray", r94);
    if (!r96) goto label_0x1ba648;
    r97 = DYCallSDK(NSSelectorFromString, @"removeAll", @"assetIdsArray", r94);
    r98 = DYCallSDK(objc_opt_respondsToSelector, r96, r97, r94);
    if (!(r98 & 1)) goto label_0x1ba628;
    r99 = DYMsg(r96, r97, r94);

label_0x1ba628: ;
    r100 = DYCallSDK(NSSelectorFromString, @"addValue:");
    r101 = DYCallSDK(objc_opt_respondsToSelector, r96, r100);
    if (!(r101 & 1)) goto label_0x1ba648;
    r102 = DYMsg(r96, r100, 0);

label_0x1ba648: ;
    r103 = hook_or_fn_0x1ba994(v0, @"priority");
    if ((r103 == 0)) goto label_0x1ba850;

label_0x1ba674: ;
    r104 = hook_or_fn_0x1ba994(v0, @"trayInfo");
    if (!r104) goto label_0x1ba7a4;
    r105 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"送出 %@");
    r106 = hook_or_fn_0x1bb1e0(r105, @"大礼", @"送出 %@");
    if (!r106) goto label_0x1ba6d8;
    r107 = hook_or_fn_0x1bb10c(r104, @"trayDisplayText", r106);

label_0x1ba6dc: ;
    r108 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ (id=%lld, eff=%lld, big=%d)");
    g_data_0x88d638 = r108;
    r109 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xb0, @"%@ (id=%lld, eff=%lld, big=%d)");
    goto label_0x1ba950;

label_0x1ba7a4: ;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveGiftTrayInfo")) goto label_0x1ba6e0;
    r110 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveGiftTrayInfo"), @selector(alloc)), @selector(init));
    if (!r110) goto label_0x1ba6e0;
    r111 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"送出 %@");
    r112 = hook_or_fn_0x1bb1e0(r111, @"大礼", @"送出 %@");
    if (!r112) goto label_0x1ba80c;
    r113 = hook_or_fn_0x1bb10c(r110, @"trayDisplayText", r112);

label_0x1ba80c: ;
    r114 = hook_or_fn_0x1bb10c(r110, @"canMirror", kCFBooleanTrue);
    if (!((0 > 0) & 1)) goto label_0x1ba838;
    r115 = hook_or_fn_0x1bb10c(r110, @"trayLevel", @(9007199261256542));

label_0x1ba838: ;
    r116 = hook_or_fn_0x1bb10c(v0, @"trayInfo", r110);
    goto label_0x1ba6dc;

label_0x1ba850: ;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveGiftMessage_Priority")) goto label_0x1ba670;
    r117 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveGiftMessage_Priority"), @selector(alloc)), @selector(init));
    if (!r117) goto label_0x1ba670;
    r118 = hook_or_fn_0x1bb10c(r117, @"selfGetPriority", 0x801270);
    r119 = hook_or_fn_0x1bb10c(r117, @"priority", 0x801270);
    r120 = hook_or_fn_0x1bb10c(v0, @"priority", r117);
    goto label_0x1ba670;

label_0x1ba8a0: ;
    if (0) goto label_0x1ba3e0;
    goto label_0x1ba3ec;
    if (w1 != 1) goto label_0x1ba990;
    r121 = DYCallSDK(objc_begin_catch);
    r122 = DYCallSDK(objc_end_catch, r121);
    goto label_0x1ba670;
    if (w1 != 1) goto label_0x1ba990;
    r123 = DYCallSDK(objc_begin_catch, r122);
    r124 = DYCallSDK(objc_end_catch, r123);
    goto label_0x1ba648;
    if (w1 != 1) goto label_0x1ba990;
    r125 = DYCallSDK(objc_begin_catch, r124);
    r126 = DYCallSDK(objc_end_catch, r125);
    goto label_0x1ba628;
    if (w1 != 1) goto label_0x1ba990;
    r127 = DYCallSDK(objc_begin_catch, r126);
    r128 = DYCallSDK(objc_end_catch, r127);
    goto label_0x1ba6dc;
    if (w1 != 1) goto label_0x1ba990;
    r129 = DYCallSDK(objc_begin_catch, r128);
    r130 = DYCallSDK(objc_end_catch, r129);
    goto label_0x1ba280;
    if (w1 != 1) goto label_0x1ba990;
    r131 = DYCallSDK(objc_begin_catch, r130);
    r132 = DYCallSDK(objc_end_catch, r131);

label_0x1ba948: ;
    if (stack_chk_guard != v8) goto label_0x1ba98c;
    return arg0;

label_0x1ba98c: ;

label_0x1ba990: ;
    r133 = __Unwind_Resume();

label_0x1b9c84: ;
label_0x1b9cec: ;
label_0x1b9d08: ;
label_0x1b9d18: ;
label_0x1b9dac: ;
label_0x1b9dc8: ;
label_0x1b9e34: ;
label_0x1b9ee0: ;
label_0x1b9f10: ;
label_0x1b9f18: ;
label_0x1b9f20: ;
label_0x1b9f30: ;
label_0x1b9f38: ;
label_0x1b9f40: ;
label_0x1b9f48: ;
label_0x1b9fa4: ;
label_0x1b9fcc: ;
label_0x1ba004: ;
label_0x1ba008: ;
label_0x1ba07c: ;
label_0x1ba12c: ;
label_0x1ba340: ;
label_0x1ba394: ;
label_0x1ba3cc: ;
label_0x1ba3e0: ;
label_0x1ba420: ;
label_0x1ba670: ;
label_0x1ba6d8: ;
label_0x1ba6e0: ;
label_0x1ba950: ;
label_0x1ba95c: ;
label_0x1ba964: ;
label_0x1ba970: ;
    return (DYVal)DYVal();
}

// [0x1ba994..0x1ba9fc]
DYVal hook_or_fn_0x1ba994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x1ba9e4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1ba9e4;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1ba9e4;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x1ba9e8;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x1ba9e4: ;
    return 0;

label_0x1ba9e8: ;
    return (DYVal)DYVal();
}

// [0x1ba9fc..0x1baa24]
DYVal hook_or_fn_0x1ba9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba60 != -1) goto label_0x1baa10;
    return arg0;

label_0x1baa10: ;
    return DYCallSDK(dispatch_once, 0x88ba60, __global_block_0x1bc22c);
}

// [0x1baa24..0x1badf0] // Keys: dai_v103_live_rare_gifts | Refs: NSDate, NSDateFormatter, NSDictionary, NSNumber
DYVal hook_or_fn_0x1baa24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x20, local_0x60, local_0x88, local_0xb0;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x1badd8;
    r1 = hook_or_fn_0x1ba9fc(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x1ba994(arg0, @"id_p", v30, arg3);
    if (!r2) goto label_0x1baa70;
    goto label_0x1baab0;
    r3 = hook_or_fn_0x1ba994(arg0, @"giftID", v30, arg3);
    if (!r3) goto label_0x1baa98;
    goto label_0x1baab0;
    r4 = hook_or_fn_0x1ba994(arg0, @"giftId", v30, arg3);

label_0x1baab0: ;
    r5 = hook_or_fn_0x1badf0(r4);
    if (!1) goto label_0x1baac4;

label_0x1baac4: ;
    if (r2) goto label_0x1baacc;
    if (r5 < 1) goto label_0x1badd8;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r7 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, @"%lld");
    r8 = DYMsg(g_data_0x88d660, @selector(setObject:forKeyedSubscript:), arg0, r6);
    r9 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, arg0, r6);
    if (!arg1) goto label_0x1badd4;
    r10 = hook_or_fn_0x1ba994(arg0, @"diamondCount", arg0, r6);
    r11 = hook_or_fn_0x1badf0(r10, @"diamondCount", arg0, r6);
    r12 = hook_or_fn_0x1ba994(arg0, @"primaryEffectId", arg0, r6);
    r13 = hook_or_fn_0x1badf0(r12, @"primaryEffectId", arg0, r6);
    r14 = hook_or_fn_0x1ba994(arg0, @"giftSource", arg0, r6);
    r15 = hook_or_fn_0x1badf0(r14, @"giftSource", arg0, r6);
    r16 = hook_or_fn_0x1ba994(arg0, @"name", arg0, r6);
    r17 = hook_or_fn_0x1bae30(r16, @"name", arg0, r6);
    r18 = DYMsg(r17, @selector(length));
    if (r18) goto label_0x1babc4;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"稀有大礼 #%lld");

label_0x1babc4: ;
    if (r11 > 0x3e7) goto label_0x1babdc;
    if (r11 < 0x1f3) goto label_0x1badd0;

label_0x1babdc: ;
    r20 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r21 = DYMsg(g_data_0x88d670, @selector(setObject:forKeyedSubscript:), arg0, r6);
    r22 = DYMsg(g_data_0x88d668, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb0, 16);
    if (!r22) goto label_0x1bac70;

label_0x1bac1c: ;

label_0x1bac20: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bac30;
    r23 = DYCallSDK(objc_enumerationMutation, g_data_0x88d668);

label_0x1bac30: ;
    r24 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"giftId");
    r25 = DYMsg(r24, @selector(isEqualToString:), r6);
    if ((r25 & 1)) goto label_0x1badc8;
    if ((0 + 1) < r22) goto label_0x1bac20;
    r26 = DYMsg(g_data_0x88d668, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb0, 16);
    if (r26) goto label_0x1bac1c;

label_0x1bac70: ;
    r27 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r28 = DYMsg(r27, @selector(setDateFormat:), @"MM-dd HH:mm");
    r29 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), @"MM-dd HH:mm");
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), @"MM-dd HH:mm");
    r31 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r32 = DYMsg(r27, @selector(stringFromDate:), r31);
    r33 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x60, 5);
    r34 = DYMsg(g_data_0x88d668, @selector(insertObject:atIndex:), r33, 0);

label_0x1bad74: ;
    r35 = DYMsg(g_data_0x88d668, @selector(count));
    if (r35 < 61) goto label_0x1bad90;
    r36 = DYMsg(g_data_0x88d668, @selector(removeLastObject));
    goto label_0x1bad74;
    r37 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r38 = DYMsg(g_data_0x88d668, @selector(copy));
    r39 = DYMsg(r37, @selector(setObject:forKey:), r38, @"dai_v103_live_rare_gifts");
    r40 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, r38, @"dai_v103_live_rare_gifts");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1badec;
    return arg0;

label_0x1badec: ;

label_0x1baa70: ;
label_0x1baa98: ;
label_0x1baacc: ;
label_0x1bad90: ;
label_0x1badc8: ;
label_0x1badd0: ;
label_0x1badd4: ;
label_0x1badd8: ;
    return (DYVal)DYVal();
}

// [0x1badf0..0x1bae30]
DYVal hook_or_fn_0x1badf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x1bae1c;
    r2 = DYMsg(arg0, @selector(longLongValue));
    goto label_0x1bae20;

label_0x1bae1c: ;
    return 0;

label_0x1bae20: ;
    return (DYVal)DYVal();
}

// [0x1bae30..0x1bae9c] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1bae30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1bae5c;
    goto label_0x1bae8c;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1bae84;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x1bae8c;

label_0x1bae84: ;
    return @"";

label_0x1bae5c: ;
label_0x1bae8c: ;
    return (DYVal)DYVal();
}

// [0x1bae9c..0x1baf7c] // Refs: DAIJokerProfile
DYVal hook_or_fn_0x1bae9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1baf00;
    r2 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(activeTargetSummary));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x1baefc;
    r4 = DYMsg(r2, @selector(rangeOfString:), @"（");
    if (r4 != 0) goto label_0x1baf64;
    goto label_0x1baf54;

label_0x1baf00: ;
    r5 = hook_or_fn_0x1bbdf4();
    r6 = hook_or_fn_0x1ba994(r5, @"nickname");
    r7 = hook_or_fn_0x1bae30(r6, @"nickname");
    r8 = DYMsg(r7, @selector(length));
    return ((r8 == 0) ? DYVal(@"神秘大佬" ) : DYVal(r7));
    r9 = DYMsg(r5, @selector(substringToIndex:), ((r8 == 0) ? DYVal(@"神秘大佬" ) : DYVal(r7)));
    goto label_0x1baf54;

label_0x1baefc: ;
label_0x1baf54: ;
label_0x1baf64: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAILiveRareGiftVaultVC

@implementation DAILiveRareGiftVaultVC

// [0x1b908c..0x1b9598]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAILiveRareGiftVaultVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"清空", self, @selector(clearAll));
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x68), 1);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"稀有礼物捕获库", r6);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(addSubview:), r7);
    r10 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @"稀有礼物捕获库");
    r11 = DYMsg(self, @selector(setTableView:), r10);
    r12 = DYMsg(self, @selector(tableView));
    r13 = DYMsg(r12, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r14 = DYMsg(self, @selector(tableView));
    r15 = DYMsg(r14, @selector(setDataSource:), self);
    r16 = DYMsg(self, @selector(tableView));
    r17 = DYMsg(r16, @selector(setDelegate:), self);
    r18 = DYMsg(self, @selector(tableView));
    r19 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), r18);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(self, @selector(tableView));
    r22 = DYMsg(r20, @selector(addSubview:), r21);
    r23 = DYMsg(r7, @selector(topAnchor));
    r24 = DYMsg(self, @selector(view));
    r25 = DYMsg(r24, @selector(topAnchor));
    r26 = DYMsg(r23, @selector(constraintEqualToAnchor:), r25);
    r27 = DYMsg(r7, @selector(leadingAnchor));
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(r28, @selector(leadingAnchor));
    r30 = DYMsg(r27, @selector(constraintEqualToAnchor:), r29);
    r31 = DYMsg(r7, @selector(trailingAnchor));
    r32 = DYMsg(self, @selector(view));
    r33 = DYMsg(r32, @selector(trailingAnchor));
    r34 = DYMsg(r31, @selector(constraintEqualToAnchor:), r33);
    r35 = DYMsg(r7, @selector(bottomAnchor));
    r36 = DYMsg(self, @selector(view));
    r37 = DYMsg(r36, @selector(safeAreaLayoutGuide));
    r38 = DYMsg(r37, @selector(topAnchor));
    r39 = DYMsg(r35, @selector(constraintEqualToAnchor:constant:), r38, @"稀有礼物捕获库");
    r40 = DYMsg(self, @selector(tableView));
    r41 = DYMsg(r40, @selector(topAnchor));
    r42 = DYMsg(r7, @selector(bottomAnchor));
    r43 = DYMsg(r41, @selector(constraintEqualToAnchor:), r42);
    r44 = DYMsg(self, @selector(tableView));
    r45 = DYMsg(r44, @selector(leadingAnchor));
    r46 = DYMsg(self, @selector(view));
    r47 = DYMsg(r46, @selector(leadingAnchor));
    r48 = DYMsg(r45, @selector(constraintEqualToAnchor:), r47);
    r49 = DYMsg(self, @selector(tableView));
    r50 = DYMsg(r49, @selector(trailingAnchor));
    r51 = DYMsg(self, @selector(view));
    r52 = DYMsg(r51, @selector(trailingAnchor));
    r53 = DYMsg(r50, @selector(constraintEqualToAnchor:), r52);
    r54 = DYMsg(self, @selector(tableView));
    r55 = DYMsg(r54, @selector(bottomAnchor));
    r56 = DYMsg(self, @selector(view));
    r57 = DYMsg(r56, @selector(bottomAnchor));
    r58 = DYMsg(r55, @selector(constraintEqualToAnchor:), r57);
    r59 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 8);
    r60 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r59);
    r61 = DYMsg(self, @selector(reloadVault));
    if (stack_chk_guard != 0x404b000000000000) goto label_0x1b9594;
    return;

label_0x1b9594: ;
    return;
}

// [0x1b9598..0x1b95e4]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAILiveRareGiftVaultVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x1b95e4..0x1b965c]
- (void)reloadVault {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x1ba9fc(self);
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r3 = DYMsg(g_data_0x88d668, @selector(mutableCopy));
    if (r3) goto label_0x1b9624;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(self, @selector(setItems:), r4);
    if (r3) goto label_0x1b9634;
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, r4);
    r7 = DYMsg(self, @selector(tableView));
    r8 = DYMsg(r7, @selector(reloadData));
    return;

label_0x1b9624: ;
label_0x1b9634: ;
    return;
}

// [0x1b965c..0x1b96ac] // Keys: dai_v103_live_rare_gifts
- (void)clearAll {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r2 = DYMsg(g_data_0x88d668, @selector(removeAllObjects));
    r3 = DYMsg(g_data_0x88d670, @selector(removeAllObjects));
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(removeObjectForKey:), @"dai_v103_live_rare_gifts");
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, @"dai_v103_live_rare_gifts");
    DYMsg(self, @selector(reloadVault));
    return;
}

// [0x1b96ac..0x1b96d8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x1b96d8..0x1b96dc]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return 0;
}

// [0x1b96dc..0x1b9994]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v30;
    r1 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r1);
    r3 = DYMsg(self, @selector(items));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x1b98f4;
    r5 = DYMsg(self, @selector(items));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"name");
    r9 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"diamonds");
    r10 = DYMsg(r9, @selector(longLongValue));
    r11 = hook_or_fn_0x1bd5f0(r10, v30, @"diamonds", 0);
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（%@ 钻）");
    r13 = DYMsg(r1, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setText:), r12);
    r15 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r12, 0);
    r16 = DYMsg(r1, @selector(textLabel));
    r17 = DYMsg(r16, @selector(setFont:), r15);
    r18 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"giftId");
    r19 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"time");
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ID: %@ · 捕获于 %@ · 点按重放");
    r21 = DYMsg(r1, @selector(detailTextLabel));
    r22 = DYMsg(r21, @selector(setText:), r20);
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r24 = DYMsg(r1, @selector(detailTextLabel));
    r25 = DYMsg(r24, @selector(setTextColor:), r23);
    goto label_0x1b9980;
    r26 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r27 = DYMsg(r1, @selector(textLabel));
    r28 = DYMsg(r27, @selector(setText:), @"暂未捕获到稀有礼物");
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r30 = DYMsg(r1, @selector(textLabel));
    r31 = DYMsg(r30, @selector(setTextColor:), r29);
    r32 = DYMsg(r1, @selector(detailTextLabel));
    r33 = DYMsg(r32, @selector(setText:), @"开启本地刷礼物后进入直播间，他人送出高价值或稀有特效礼物将自动收藏");
    r34 = DYMsg(r1, @selector(detailTextLabel));
    r35 = DYMsg(r34, @selector(setNumberOfLines:), 0);
    return r1;

label_0x1b98f4: ;
label_0x1b9980: ;
    return (id)DYVal();
}

// [0x1b9994..0x1b9abc]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(items));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x1b9ab0;
    r4 = DYMsg(self, @selector(items));
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"giftId");
    r8 = DYMsg(r7, @selector(longLongValue));
    r9 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!(r9 & 1)) goto label_0x1b9a9c;
    r10 = DYMsg(self, @selector(navigationController));
    if (!r10) goto label_0x1b9aa4;
    r11 = DYMsg(self, @selector(navigationController));
    r12 = DYMsg(r11, @selector(presentingViewController));
    if (!r12) goto label_0x1b9aa4;
    r13 = DYMsg(self, @selector(navigationController));
    r14 = DYMsg(r13, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x8);
    goto label_0x1b9aac;
    r15 = hook_or_fn_0x1b9b54(@"请先开启「开启本地刷礼物」开关", v30, 1, &local_0x8);
    goto label_0x1b9aac;

label_0x1b9aa4: ;
    r16 = hook_or_fn_0x1b9be8(0, r8, 1, 0);
    return;

label_0x1b9a9c: ;
label_0x1b9aac: ;
label_0x1b9ab0: ;
    return;
}

// [0x1b9abc..0x1b9ac8]
- (id)tableView {
    return self->_tableView;
}

// [0x1b9ac8..0x1b9af4]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1b9af4..0x1b9b00]
- (id)items {
    return self->_items;
}

// [0x1b9b00..0x1b9b2c]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}


@end
