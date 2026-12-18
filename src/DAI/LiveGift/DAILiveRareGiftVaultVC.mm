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
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1b8ed8;
    r3 = [(id)arg0 valueForKey:arg1];
    goto label_0x1b8edc;
    r4 = DY_SDK_CALL(objc_begin_catch, r3, r1, arg1, arg3);
    r5 = DY_SDK_CALL(objc_end_catch, r4, r1, arg1, arg3);

label_0x1b8ed8: ;
    return 0;

label_0x1b8edc: ;
    return (DYVal)DYVal();
}

// [0x1b8ef0..0x1b9008] // Refs: NSString, UIPasteboard
DYVal hook_or_fn_0x1b8ef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v1;
    r1 = [UIPasteboard generalPasteboard];
    r2 = [(id)r1 changeCount];
    if (r2 == arg1) goto label_0x1b8ff8;
    r3 = [(id)r1 string];
    r4 = [@"@" stringByAppendingString:arg0];
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r5, arg0, arg3);
    if (!(r6 & 1)) goto label_0x1b8fa8;
    r7 = [(id)r3 hasPrefix:r4];
    if (!r7) goto label_0x1b8fa8;
    r8 = [(id)r4 length];
    r9 = [(id)r3 substringFromIndex:r8];
    r10 = [(id)r9 rangeOfString:@"^\\s*[:：]\\s*" options:1024];
    if (r10 != 9223372036854775807) goto label_0x1b8fb0;
    goto label_0x1b8fd8;

label_0x1b8fa8: ;
    goto label_0x1b8fdc;

label_0x1b8fb0: ;
    r11 = [(id)r9 substringFromIndex:(v0 + v1)];
    r12 = [(id)r11 length];
    if (!((r12 == 0) ? 0 : r11)) goto label_0x1b8ff4;
    r13 = [(id)r1 setString:((r12 == 0) ? 0 : r11)];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1b9b94;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x1b9b94: ;
    return (DYVal)DYVal();
}

// [0x1b9ba0..0x1b9be8]
DYVal hook_or_fn_0x1b9ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_time, 0, 0x11e1a300, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_after, r1, dispatch_main_q, &local_0x8, arg3);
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
    r1 = [DAILiveLocalGift isCurrentlyActive];
    if (!r1) goto label_0x1ba970;
    if (!arg0) goto label_0x1b9c3c;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, arg1, arg2, arg3);
    goto label_0x1b9c44;

label_0x1b9c3c: ;

label_0x1b9c44: ;
    g_data_0x88d630 = @"(nil)";
    if (!arg0) goto label_0x1b9d14;
    if (!DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftStruct")) goto label_0x1b9c84;
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftStruct"));
    if ((r4 & 1)) goto label_0x1b9d08;
    r5 = [@[@"gift", @"giftStruct", @"giftModel", @"model", @"realGift", @"originGift"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
    if (!r5) goto label_0x1b9d08;

label_0x1b9cac: ;

label_0x1b9cb0: ;
    if ((*v8) == g_data_0x88d000) goto label_0x1b9cc0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"gift", @"giftStruct", @"giftModel", @"model", @"realGift", @"originGift"]);

label_0x1b9cc0: ;
    r7 = hook_or_fn_0x1ba994(arg0, v8[0]);
    if (!r7) goto label_0x1b9cec;
    if (!DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftStruct")) goto label_0x1b9d18;
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftStruct"));
    if ((r8 & 1)) goto label_0x1b9d18;
    if ((0 + 1) < r5) goto label_0x1b9cb0;
    r9 = [@[@"gift", @"giftStruct", @"giftModel", @"model", @"realGift", @"originGift"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
    if (r9) goto label_0x1b9cac;
    goto label_0x1b9d18;

label_0x1b9d14: ;
    if (!0) goto label_0x1b9d2c;
    goto label_0x1b9f48;

label_0x1b9d2c: ;
    if (arg1 < 1) goto label_0x1b9d88;
    r10 = hook_or_fn_0x1ba9fc();
    r11 = [NSString stringWithFormat:@"%lld"];
    r12 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4, @"%lld");
    r13 = [(id)g_data_0x88d660 objectForKeyedSubscript:r11];
    if (!r13) goto label_0x1b9d90;
    goto label_0x1b9dac;

label_0x1b9d88: ;
    goto label_0x1b9f40;

label_0x1b9d90: ;
    r14 = [(id)g_data_0x88d670 objectForKeyedSubscript:r11];
    r15 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, r11);
    if (!r14) goto label_0x1b9dc8;
    goto label_0x1b9f38;
    if (!*0x88d5f8) goto label_0x1b9f2c;
    r16 = hook_or_fn_0x1ba994(*0x88d5f8, @"giftModels", r11);
    r17 = [NSArray class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, r11);
    if (!(r18 & 1)) goto label_0x1b9f10;
    r19 = [(id)r16 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
    if (!r19) goto label_0x1b9f08;

label_0x1b9e30: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1b9e44;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r16);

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
    r26 = [(id)r16 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xf0) count:16];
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
    r36 = [(id)r35 length];
    if (r36) goto label_0x1ba090;

label_0x1ba090: ;
    r37 = [NSDate timeIntervalSinceReferenceDate];
    r38 = [NSString stringWithFormat:@"%lld"];
    r39 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4, @"%lld");
    if (!g_data_0x88d678) goto label_0x1ba12c;
    r40 = [(id)g_data_0x88d678 isEqualToString:r38];
    if (!r40) goto label_0x1ba0fc;
    if ((d8 - d0) <= 0.12) goto label_0x1ba0fc;
    r41 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, r38);
    goto label_0x1ba964;

label_0x1ba0fc: ;
    if (!g_data_0x88d678) goto label_0x1ba12c;
    r42 = [(id)g_data_0x88d678 isEqualToString:r38];
    if (!r42) goto label_0x1ba12c;
    if ((d8 - d0) <= 4) goto label_0x1ba12c;
    goto label_0x1ba140;
    g_data_0x88d678 = r38;

label_0x1ba140: ;
    g_data_0x88d690 = d8;
    g_data_0x88d698 = (g_data_0x88d698 + 1);
    r43 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4);
    r44 = [DAIConfig shared];
    r45 = [(id)r44 liveLocalDiamondCurrent];
    if ((d8 - d0) >= 4) goto label_0x1ba1a0;
    r46 = [(id)r44 liveLocalDiamondConfigured];

label_0x1ba1a0: ;
    r47 = [(id)r44 setLiveLocalDiamondCurrent:v2];
    r48 = DY_SDK_CALL(NSSelectorFromString, @"addFakeMessage:");
    if (!*0x88d5f0) goto label_0x1ba95c;
    r49 = DY_SDK_CALL(objc_opt_respondsToSelector, *0x88d5f0, r48);
    if (!(r49 & 1)) goto label_0x1ba95c;
    if (!DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftMessage")) goto label_0x1ba95c;
    if (!0) goto label_0x1ba20c;
    r50 = hook_or_fn_0x1ba994(0, @"primaryEffectId");
    r51 = hook_or_fn_0x1badf0(r50, @"primaryEffectId");
    goto label_0x1ba210;

label_0x1ba20c: ;

label_0x1ba210: ;
    r52 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4);
    r53 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4);
    if (!(*((0 != 0) ? 0x88d620 : 0x88d618))) goto label_0x1ba280;
    r54 = DY_SDK_CALL(objc_opt_respondsToSelector, (*((0 != 0) ? 0x88d620 : 0x88d618)), @selector(copyWithZone:));
    if (!(r54 & 1)) goto label_0x1ba280;
    r55 = [(*((0 != 0) ? 0x88d620 : 0x88d618)) copy];
    if (r55) goto label_0x1ba28c;

label_0x1ba280: ;
    r56 = [[DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftMessage") alloc] init];
    if (!r56) goto label_0x1ba948;

label_0x1ba28c: ;
    r57 = DY_SDK_CALL(objc_setAssociatedObject, 0x5c2814, kCFBooleanTrue, 1);
    r58 = hook_or_fn_0x1bae9c(r57, 0x5c2814, kCFBooleanTrue, 1);
    r59 = [NSString stringWithFormat:@"%@ 送出了 %@ ×%ld"];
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
    r67 = hook_or_fn_0x1ba994(*0x88d5f8, @"toUser", arg3);
    if (!((r67 == 0) ? g_data_0x88d610 : r67)) goto label_0x1ba8a0;
    r68 = hook_or_fn_0x1bb10c(v0, @"toUser", ((r67 == 0) ? g_data_0x88d610 : r67));
    if (!0) goto label_0x1ba3ec;
    r69 = hook_or_fn_0x1bb10c(v0, @"gift", 0);

label_0x1ba3ec: ;
    if (r30 < 1) goto label_0x1ba420;
    r70 = [NSNumber numberWithLongLong:r30];
    r71 = hook_or_fn_0x1bb10c(v0, @"giftId", r70);
    r72 = [NSDate date];
    r73 = [(id)r72 timeIntervalSince1970];
    r74 = [NSNumber numberWithLongLong:r70];
    r75 = hook_or_fn_0x1bb10c(v0, @"groupId", r74);
    r76 = [NSNumber numberWithInteger:v10];
    r77 = hook_or_fn_0x1bb10c(v0, @"comboCount", r76);
    r78 = [NSNumber numberWithUnsignedInteger:((@"礼物" hi 1) ? @"礼物" : (0 + 1))];
    r79 = hook_or_fn_0x1bb10c(v0, @"groupCount", r78);
    r80 = [NSNumber numberWithInteger:v10];
    r81 = hook_or_fn_0x1bb10c(v0, @"repeatCount", r80);
    r82 = hook_or_fn_0x1bb10c(v0, @"repeatEnd", @(9007199261256542));
    r83 = [NSNumber numberWithInteger:v10];
    r84 = hook_or_fn_0x1bb10c(v0, @"totalCount", r83);
    r85 = hook_or_fn_0x1bb10c(v0, @"sendType", @(9007199261256542));
    r86 = hook_or_fn_0x1bb10c(v0, @"clientGiftSource", @(9007199261256542));
    r87 = hook_or_fn_0x1bb10c(v0, @"forceDisplayEffects", 0x801270);
    r88 = hook_or_fn_0x1bb10c(v0, @"bannedDisplayEffects", @(9007199261256542));
    r89 = hook_or_fn_0x1bb10c(v0, @"displayForSelf", 0x801270);
    r90 = [NSNumber numberWithLongLong:((arg2 hi 1) ? arg2 : (0 + 1))];
    r91 = hook_or_fn_0x1bb10c(v0, @"fanTicketCount", r90);
    r92 = [NSNumber numberWithLongLong:g_data_0x88d680];
    r93 = hook_or_fn_0x1bb10c(v0, @"roomFanTicketCount", r92);
    if (!(0 > 0)) goto label_0x1ba674;
    r94 = [NSNumber numberWithLongLong:0];
    r95 = hook_or_fn_0x1bb10c(v0, @"effectId", r94);
    r96 = hook_or_fn_0x1ba994(v0, @"assetIdsArray", r94);
    if (!r96) goto label_0x1ba648;
    r97 = DY_SDK_CALL(NSSelectorFromString, @"removeAll", @"assetIdsArray", r94);
    r98 = DY_SDK_CALL(objc_opt_respondsToSelector, r96, r97, r94);
    if (!(r98 & 1)) goto label_0x1ba628;
    r99 = objc_msgSend(r96, r97, r94);

label_0x1ba628: ;
    r100 = DY_SDK_CALL(NSSelectorFromString, @"addValue:");
    r101 = DY_SDK_CALL(objc_opt_respondsToSelector, r96, r100);
    if (!(r101 & 1)) goto label_0x1ba648;
    r102 = objc_msgSend(r96, r100, 0);

label_0x1ba648: ;
    r103 = hook_or_fn_0x1ba994(v0, @"priority");
    if ((r103 == 0)) goto label_0x1ba850;

label_0x1ba674: ;
    r104 = hook_or_fn_0x1ba994(v0, @"trayInfo");
    if (!r104) goto label_0x1ba7a4;
    r105 = [NSString stringWithFormat:@"送出 %@"];
    r106 = hook_or_fn_0x1bb1e0(r105, @"大礼", @"送出 %@");
    if (!r106) goto label_0x1ba6d8;
    r107 = hook_or_fn_0x1bb10c(r104, @"trayDisplayText", r106);

label_0x1ba6dc: ;
    r108 = [NSString stringWithFormat:@"%@ (id=%lld, eff=%lld, big=%d)"];
    g_data_0x88d638 = r108;
    r109 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0xb0, @"%@ (id=%lld, eff=%lld, big=%d)");
    goto label_0x1ba950;

label_0x1ba7a4: ;
    if (!DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftTrayInfo")) goto label_0x1ba6e0;
    r110 = [[DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftTrayInfo") alloc] init];
    if (!r110) goto label_0x1ba6e0;
    r111 = [NSString stringWithFormat:@"送出 %@"];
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
    if (!DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftMessage_Priority")) goto label_0x1ba670;
    r117 = [[DY_SDK_CALL(NSClassFromString, @"HTSLiveGiftMessage_Priority") alloc] init];
    if (!r117) goto label_0x1ba670;
    r118 = hook_or_fn_0x1bb10c(r117, @"selfGetPriority", 0x801270);
    r119 = hook_or_fn_0x1bb10c(r117, @"priority", 0x801270);
    r120 = hook_or_fn_0x1bb10c(v0, @"priority", r117);
    goto label_0x1ba670;

label_0x1ba8a0: ;
    if (0) goto label_0x1ba3e0;
    goto label_0x1ba3ec;
    if (w1 != 1) goto label_0x1ba990;
    r121 = DY_SDK_CALL(objc_begin_catch);
    r122 = DY_SDK_CALL(objc_end_catch, r121);
    goto label_0x1ba670;
    if (w1 != 1) goto label_0x1ba990;
    r123 = DY_SDK_CALL(objc_begin_catch, r122);
    r124 = DY_SDK_CALL(objc_end_catch, r123);
    goto label_0x1ba648;
    if (w1 != 1) goto label_0x1ba990;
    r125 = DY_SDK_CALL(objc_begin_catch, r124);
    r126 = DY_SDK_CALL(objc_end_catch, r125);
    goto label_0x1ba628;
    if (w1 != 1) goto label_0x1ba990;
    r127 = DY_SDK_CALL(objc_begin_catch, r126);
    r128 = DY_SDK_CALL(objc_end_catch, r127);
    goto label_0x1ba6dc;
    if (w1 != 1) goto label_0x1ba990;
    r129 = DY_SDK_CALL(objc_begin_catch, r128);
    r130 = DY_SDK_CALL(objc_end_catch, r129);
    goto label_0x1ba280;
    if (w1 != 1) goto label_0x1ba990;
    r131 = DY_SDK_CALL(objc_begin_catch, r130);
    r132 = DY_SDK_CALL(objc_end_catch, r131);

label_0x1ba948: ;
    if ((*stack_chk_guard) != v8) goto label_0x1ba98c;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1ba9e4;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1ba9e4;
    r4 = [(id)arg0 valueForKey:arg1];
    goto label_0x1ba9e8;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg1, arg3);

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
    return DY_SDK_CALL(dispatch_once, 0x88ba60, __global_block_0x1bc22c);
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
    r6 = [NSString stringWithFormat:@"%lld"];
    r7 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4, @"%lld");
    r8 = [(id)g_data_0x88d660 setObject:arg0 forKeyedSubscript:r6];
    r9 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, arg0, r6);
    if (!arg1) goto label_0x1badd4;
    r10 = hook_or_fn_0x1ba994(arg0, @"diamondCount", arg0, r6);
    r11 = hook_or_fn_0x1badf0(r10, @"diamondCount", arg0, r6);
    r12 = hook_or_fn_0x1ba994(arg0, @"primaryEffectId", arg0, r6);
    r13 = hook_or_fn_0x1badf0(r12, @"primaryEffectId", arg0, r6);
    r14 = hook_or_fn_0x1ba994(arg0, @"giftSource", arg0, r6);
    r15 = hook_or_fn_0x1badf0(r14, @"giftSource", arg0, r6);
    r16 = hook_or_fn_0x1ba994(arg0, @"name", arg0, r6);
    r17 = hook_or_fn_0x1bae30(r16, @"name", arg0, r6);
    r18 = [(id)r17 length];
    if (r18) goto label_0x1babc4;
    r19 = [NSString stringWithFormat:@"稀有大礼 #%lld"];

label_0x1babc4: ;
    if (r11 > 0x3e7) goto label_0x1babdc;
    if (r11 < 0x1f3) goto label_0x1badd0;

label_0x1babdc: ;
    r20 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4);
    r21 = [(id)g_data_0x88d670 setObject:arg0 forKeyedSubscript:r6];
    r22 = [(id)g_data_0x88d668 countByEnumeratingWithState:&local_0x20 objects:&local_0xb0 count:16];
    if (!r22) goto label_0x1bac70;

label_0x1bac1c: ;

label_0x1bac20: ;
    if ((*v8) == (*v8)) goto label_0x1bac30;
    r23 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88d668);

label_0x1bac30: ;
    r24 = [v8[0] objectForKeyedSubscript:@"giftId"];
    r25 = [(id)r24 isEqualToString:r6];
    if ((r25 & 1)) goto label_0x1badc8;
    if ((0 + 1) < r22) goto label_0x1bac20;
    r26 = [(id)g_data_0x88d668 countByEnumeratingWithState:&local_0x20 objects:&local_0xb0 count:16];
    if (r26) goto label_0x1bac1c;

label_0x1bac70: ;
    r27 = [[NSDateFormatter alloc] init];
    r28 = [(id)r27 setDateFormat:@"MM-dd HH:mm"];
    r29 = [NSNumber numberWithLongLong:@"MM-dd HH:mm"];
    r30 = [NSNumber numberWithLongLong:@"MM-dd HH:mm"];
    r31 = [NSDate date];
    r32 = [(id)r27 stringFromDate:r31];
    r33 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x60 count:5];
    r34 = [(id)g_data_0x88d668 insertObject:r33 atIndex:0];

label_0x1bad74: ;
    r35 = [(id)g_data_0x88d668 count];
    if (r35 < 61) goto label_0x1bad90;
    r36 = [(id)g_data_0x88d668 removeLastObject];
    goto label_0x1bad74;
    r37 = NSUserDefaults.standardUserDefaults;
    r38 = [(id)g_data_0x88d668 copy];
    r39 = [(id)r37 setObject:r38 forKey:@"dai_v103_live_rare_gifts"];
    r40 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, r38, @"dai_v103_live_rare_gifts");
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1badec;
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
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x1bae1c;
    r2 = [(id)arg0 longLongValue];
    goto label_0x1bae20;

label_0x1bae1c: ;
    return 0;

label_0x1bae20: ;
    return (DYVal)DYVal();
}

// [0x1bae30..0x1bae9c] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x1bae30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1bae5c;
    goto label_0x1bae8c;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x1bae84;
    r5 = [(id)arg0 stringValue];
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
    r1 = [DAIJokerProfile isCurrentlyActive];
    if (!r1) goto label_0x1baf00;
    r2 = [DAIJokerProfile activeTargetSummary];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x1baefc;
    r4 = [(id)r2 rangeOfString:@"（"];
    if (r4 != 0) goto label_0x1baf64;
    goto label_0x1baf54;

label_0x1baf00: ;
    r5 = hook_or_fn_0x1bbdf4();
    r6 = hook_or_fn_0x1ba994(r5, @"nickname");
    r7 = hook_or_fn_0x1bae30(r6, @"nickname");
    r8 = [(id)r7 length];
    return ((r8 == 0) ? @"神秘大佬" : r7);
    r9 = [(id)r5 substringToIndex:((r8 == 0) ? @"神秘大佬" : r7)];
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [DAITheme makeTopBarPillButtonWithTitle:@"清空" target:self action:@selector(clearAll)];
    r6 = [NSArray arrayWithObjects:(v29 - 0x68) count:1];
    r7 = [DAITheme buildDYinsTopBarForViewController:self title:@"稀有礼物捕获库" rightButtons:r6];
    r8 = [self view];
    r9 = [(id)r8 addSubview:r7];
    r10 = [[UITableView alloc] initWithFrame:2 style:@"稀有礼物捕获库"];
    r11 = [self setTableView:r10];
    r12 = [self tableView];
    r13 = [(id)r12 setTranslatesAutoresizingMaskIntoConstraints:0];
    r14 = [self tableView];
    r15 = [(id)r14 setDataSource:self];
    r16 = [self tableView];
    r17 = [(id)r16 setDelegate:self];
    r18 = [self tableView];
    r19 = [DAITheme applyAmberStyleToTableView:r18];
    r20 = [self view];
    r21 = [self tableView];
    r22 = [(id)r20 addSubview:r21];
    r23 = [(id)r7 topAnchor];
    r24 = [self view];
    r25 = [(id)r24 topAnchor];
    r26 = [(id)r23 constraintEqualToAnchor:r25];
    r27 = [(id)r7 leadingAnchor];
    r28 = [self view];
    r29 = [(id)r28 leadingAnchor];
    r30 = [(id)r27 constraintEqualToAnchor:r29];
    r31 = [(id)r7 trailingAnchor];
    r32 = [self view];
    r33 = [(id)r32 trailingAnchor];
    r34 = [(id)r31 constraintEqualToAnchor:r33];
    r35 = [(id)r7 bottomAnchor];
    r36 = [self view];
    r37 = [(id)r36 safeAreaLayoutGuide];
    r38 = [(id)r37 topAnchor];
    r39 = [(id)r35 constraintEqualToAnchor:r38 constant:@"稀有礼物捕获库"];
    r40 = [self tableView];
    r41 = [(id)r40 topAnchor];
    r42 = [(id)r7 bottomAnchor];
    r43 = [(id)r41 constraintEqualToAnchor:r42];
    r44 = [self tableView];
    r45 = [(id)r44 leadingAnchor];
    r46 = [self view];
    r47 = [(id)r46 leadingAnchor];
    r48 = [(id)r45 constraintEqualToAnchor:r47];
    r49 = [self tableView];
    r50 = [(id)r49 trailingAnchor];
    r51 = [self view];
    r52 = [(id)r51 trailingAnchor];
    r53 = [(id)r50 constraintEqualToAnchor:r52];
    r54 = [self tableView];
    r55 = [(id)r54 bottomAnchor];
    r56 = [self view];
    r57 = [(id)r56 bottomAnchor];
    r58 = [(id)r55 constraintEqualToAnchor:r57];
    r59 = [NSArray arrayWithObjects:(v29 - 0xa8) count:8];
    r60 = [NSLayoutConstraint activateConstraints:r59];
    r61 = [self reloadVault];
    if ((*stack_chk_guard) != 0x404b000000000000) goto label_0x1b9594;
    return;

label_0x1b9594: ;
    return;
}

// [0x1b9598..0x1b95e4]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    return;
}

// [0x1b95e4..0x1b965c]
- (void)reloadVault {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x1ba9fc(self);
    r2 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4);
    r3 = [(id)g_data_0x88d668 mutableCopy];
    if (r3) goto label_0x1b9624;
    r4 = [NSMutableArray array];
    r5 = [self setItems:r4];
    if (r3) goto label_0x1b9634;
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, r4);
    r7 = [self tableView];
    r8 = [(id)r7 reloadData];
    return;

label_0x1b9624: ;
label_0x1b9634: ;
    return;
}

// [0x1b965c..0x1b96ac] // Keys: dai_v103_live_rare_gifts
- (void)clearAll {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4);
    r2 = [(id)g_data_0x88d668 removeAllObjects];
    r3 = [(id)g_data_0x88d670 removeAllObjects];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 removeObjectForKey:@"dai_v103_live_rare_gifts"];
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, @"dai_v103_live_rare_gifts");
    [self reloadVault];
    return;
}

// [0x1b96ac..0x1b96d8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self items];
    r2 = [(id)r1 count];
    return ((r2 hi 1) ? r2 : (0 + 1));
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
    r1 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r2 = [DAITheme styleCell:r1];
    r3 = [self items];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x1b98f4;
    r5 = [self items];
    r6 = [cellForRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [(id)r7 objectForKeyedSubscript:@"name"];
    r9 = [(id)r7 objectForKeyedSubscript:@"diamonds"];
    r10 = [(id)r9 longLongValue];
    r11 = hook_or_fn_0x1bd5f0(r10, v30, @"diamonds", 0);
    r12 = [NSString stringWithFormat:@"%@（%@ 钻）"];
    r13 = [(id)r1 textLabel];
    r14 = [(id)r13 setText:r12];
    r15 = [UIFont systemFontOfSize:r12 weight:0];
    r16 = [(id)r1 textLabel];
    r17 = [(id)r16 setFont:r15];
    r18 = [(id)r7 objectForKeyedSubscript:@"giftId"];
    r19 = [(id)r7 objectForKeyedSubscript:@"time"];
    r20 = [NSString stringWithFormat:@"ID: %@ · 捕获于 %@ · 点按重放"];
    r21 = [(id)r1 detailTextLabel];
    r22 = [(id)r21 setText:r20];
    r23 = [DAITheme secondaryText];
    r24 = [(id)r1 detailTextLabel];
    r25 = [(id)r24 setTextColor:r23];
    goto label_0x1b9980;
    r26 = [(id)r1 setSelectionStyle:0];
    r27 = [(id)r1 textLabel];
    r28 = [(id)r27 setText:@"暂未捕获到稀有礼物"];
    r29 = [DAITheme secondaryText];
    r30 = [(id)r1 textLabel];
    r31 = [(id)r30 setTextColor:r29];
    r32 = [(id)r1 detailTextLabel];
    r33 = [(id)r32 setText:@"开启本地刷礼物后进入直播间，他人送出高价值或稀有特效礼物将自动收藏"];
    r34 = [(id)r1 detailTextLabel];
    r35 = [(id)r34 setNumberOfLines:0];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self items];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1b9ab0;
    r4 = [self items];
    r5 = [didSelectRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [(id)r6 objectForKeyedSubscript:@"giftId"];
    r8 = [(id)r7 longLongValue];
    r9 = [DAILiveLocalGift isCurrentlyActive];
    if (!(r9 & 1)) goto label_0x1b9a9c;
    r10 = [self navigationController];
    if (!r10) goto label_0x1b9aa4;
    r11 = [self navigationController];
    r12 = [(id)r11 presentingViewController];
    if (!r12) goto label_0x1b9aa4;
    r13 = [self navigationController];
    r14 = [(id)r13 dismissViewControllerAnimated:1 completion:&local_0x8];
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

// [0x1b9b2c..0x1b9b54]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
