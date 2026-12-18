// ============================================================================
//  DAILiveRareGiftOverlayCell.mm
//  Subsystem : DAI / LiveGift
//  Hierarchy : DAILiveRareGiftOverlayCell : UITableViewCell
//  Layout    : Binary Class @ 0x883400 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 10 methods, 22 helper/hook funcs
//  Class Refs: DAIConfig, DAIConfirmGuard, DAILiveLocalGift, HTSLiveGiftStore, HTSLivePayGradeResponse_Data, HTSLiveUser, IESLiveAioLinkPayGradeInfo, IESLiveAudienceListModel (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1bd000..0x1bd004]
DYVal hook_or_fn_0x1bd000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1b9be8(0, arg0[0x20], 1, 0);
}

// [0x1bd5f0..0x1bd69c] // Refs: NSNumber, NSNumberFormatter, NSString
DYVal hook_or_fn_0x1bd5f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v22;
    r1 = DYMsg(DYMsg(objc_getClass("NSNumberFormatter"), @selector(alloc)), @selector(init));
    r2 = DYMsg(r1, @selector(setNumberStyle:), 1);
    r3 = DYMsg(r1, @selector(setGroupingSeparator:), @",");
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v22);
    r5 = DYMsg(r1, @selector(stringFromNumber:), r4);
    if (!r5) goto label_0x1bd668;
    goto label_0x1bd684;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    return r6;

label_0x1bd668: ;
label_0x1bd684: ;
    return (DYVal)DYVal();
}

// [0x1bd69c..0x1bd6e4] // Refs: DAIConfig
DYVal hook_or_fn_0x1bd69c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setHasAcceptedLiveGiftDisclaimer:), 1);
    if (!arg0[0x20]) goto label_0x1bd6dc;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], 1, arg3);

label_0x1bd6dc: ;
    return v0;
}

// [0x1bd6e4..0x1bd9cc] // Refs: DAIConfirmGuard
DYVal hook_or_fn_0x1bd6e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1bd70c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);

label_0x1bd70c: ;
    if (g_data_0x88be12 != 1) goto label_0x1bd9ac;
    if (!arg1) goto label_0x1bd7a8;
    (*DYVal(0x88d5f0)) = /* weak */ arg1;
    if (g_data_0x88d6d0 == arg1) goto label_0x1bd7a8;
    g_data_0x88d6d0 = arg1;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, arg1);
    g_data_0x88d680 = 0;
    g_data_0x88d608 = 0;
    g_data_0x88d610 = 0;
    g_data_0x88d618 = 0;
    r2 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, arg1);
    if (g_data_0x88d6b0) goto label_0x1bd7a8;
    if ((g_data_0x88be15 & 1)) goto label_0x1bd7a8;
    g_data_0x88be15 = 1;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1bdac4);

label_0x1bd7a8: ;
    if (!arg2) goto label_0x1bd9a4;
    r4 = DYCallSDK(objc_getAssociatedObject, arg2, 0x5c2814);
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x1bd9a4;
    r6 = DYMsg(arg2, @selector(class));
    r7 = DYCallSDK(NSStringFromClass, r6, 0x5c2814);
    r8 = hook_or_fn_0x1ba994(arg2, @"common");
    if (!r8) goto label_0x1bd850;
    r9 = hook_or_fn_0x1ba994(r8, @"roomId");
    r10 = hook_or_fn_0x1badf0(r9, @"roomId");
    if (r10 < 1) goto label_0x1bd850;
    r11 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, @"roomId");
    if (g_data_0x88d608) goto label_0x1bd84c;
    g_data_0x88d608 = r8;
    r12 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, @"roomId");

label_0x1bd850: ;
    r13 = DYMsg(r7, @selector(isEqualToString:), @"HTSLiveGiftMessage");
    if (!r13) goto label_0x1bd8d0;
    r14 = hook_or_fn_0x1ba994(arg2, @"gift", @"HTSLiveGiftMessage");
    if (!r14) goto label_0x1bd884;
    r15 = hook_or_fn_0x1baa24(r14, 1, @"HTSLiveGiftMessage");
    r16 = hook_or_fn_0x1ba994(arg2, @"toUser", @"HTSLiveGiftMessage");
    if (!r14) goto label_0x1bd928;
    r17 = hook_or_fn_0x1ba994(r14, @"primaryEffectId", @"HTSLiveGiftMessage");
    r18 = hook_or_fn_0x1badf0(r17, @"primaryEffectId", @"HTSLiveGiftMessage");
    goto label_0x1bd92c;

label_0x1bd8d0: ;
    r19 = DYMsg(r7, @selector(containsString:), @"UserSeq");
    if ((r19 & 1)) goto label_0x1bd900;
    r20 = DYMsg(r7, @selector(containsString:), @"RoomRank");
    if ((r20 & 1)) goto label_0x1bd900;
    r21 = DYMsg(r7, @selector(containsString:), @"AudienceRank");
    if (!r21) goto label_0x1bd99c;
    r22 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, @"AudienceRank");
    g_data_0x88d628 = arg2;
    r23 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, @"AudienceRank");
    r24 = hook_or_fn_0x1bba98(arg2, @"AudienceRank");
    goto label_0x1bd99c;

label_0x1bd928: ;
    r25 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    if (g_data_0x88d618) goto label_0x1bd94c;
    g_data_0x88d618 = arg2;

label_0x1bd94c: ;
    if ((((g_data_0x88d620 == 0) ? 1 : (0 + 1)) & 1)) goto label_0x1bd970;
    g_data_0x88d620 = arg2;

label_0x1bd970: ;
    if (!r16) goto label_0x1bd990;
    if (g_data_0x88d610) goto label_0x1bd990;
    g_data_0x88d610 = r16;
    r26 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4);

label_0x1bd9ac: ;
    r27 = DYMsg(objc_getClass("DAIConfirmGuard"), @selector(observeLiveDispatchedMessage:fromDispatcher:), arg2, arg1);
    return arg1;

label_0x1bd84c: ;
label_0x1bd884: ;
label_0x1bd900: ;
label_0x1bd92c: ;
label_0x1bd990: ;
label_0x1bd99c: ;
label_0x1bd9a4: ;
    return (DYVal)DYVal();
}

// [0x1bd9cc..0x1bda28] // Refs: NSString
DYVal hook_or_fn_0x1bd9cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!arg1) goto label_0x1bda00;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1bda0c;
    r2 = DYCallSDK(method_getTypeEncoding, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1bda18;
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r2);
    goto label_0x1bda20;

label_0x1bda00: ;
    return @"(类不存在)";

label_0x1bda0c: ;
    goto label_0x1bda20;

label_0x1bda18: ;

label_0x1bda20: ;
    return v0;
}

// [0x1bda28..0x1bdac4] // Refs: NSMutableArray, NSString
DYVal hook_or_fn_0x1bda28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88d5e8) goto label_0x1bda74;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d5e8 = r1;
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@.%@ %@");
    r3 = DYMsg(g_data_0x88d5e8, @selector(addObject:), r2);
    return arg0;

label_0x1bda74: ;
    return (DYVal)DYVal();
}

// [0x1bdac4..0x1bdacc] // GlobalBlock struct @ 0x7404c8
DYVal __global_block_invoke_0x1bdac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1bdacc(1, arg1, arg2, arg3);
}

// [0x1bdacc..0x1bdc24] // Refs: NSMutableSet
DYVal hook_or_fn_0x1bdacc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x70, local_0x8;
    DYVal stack_chk_guard, v8;
    if (g_data_0x88d5d8) goto label_0x1bdb14;
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88d5d8 = r1;
    r2 = DYMsg(@[@"IESLiveWalletModel", @"IESLiveRevenueImpl.objc_getClass("IESLiveWalletModel")", @"HTSLiveWalletModel", @"IESLiveWalletInfoModel", @"IESLiveWalletBalanceModel", @"IESLiveChargeWalletModel", @"IESLiveWalletData", @"IESLiveWalletResponse_Data", @"HTSLiveWalletInfo", @"IESLiveWalletManager", @"IESLiveWalletServiceImpl", @"IESLiveChargeServiceImpl", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r2) goto label_0x1bdbe0;

label_0x1bdb54: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88d5d8))) goto label_0x1bdb64;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"IESLiveWalletModel", @"IESLiveRevenueImpl.objc_getClass("IESLiveWalletModel")", @"HTSLiveWalletModel", @"IESLiveWalletInfoModel", @"IESLiveWalletBalanceModel", @"IESLiveChargeWalletModel", @"IESLiveWalletData", @"IESLiveWalletResponse_Data", @"HTSLiveWalletInfo", @"IESLiveWalletManager", @"IESLiveWalletServiceImpl", @"IESLiveChargeServiceImpl", /* +2 more */]);

label_0x1bdb64: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1bdbb4;
    r4 = DYMsg(v8[0], @selector(containsString:), @"WalletModel");
    if ((r4 & 1)) goto label_0x1bdba4;
    r5 = DYMsg(v8[0], @selector(containsString:), @"WalletInfo");
    if ((r5 & 1)) goto label_0x1bdba4;
    r6 = DYMsg(v8[0], @selector(containsString:), @"WalletData");
    if ((r6 & 1)) goto label_0x1bdba4;
    r7 = DYMsg(v8[0], @selector(containsString:), @"WalletBalance");
    if (!(r7 & 1)) goto label_0x1bdbc0;

label_0x1bdba4: ;

label_0x1bdba8: ;
    r8 = hook_or_fn_0x1bdc24(DYCallSDK(NSClassFromString, v8[0]), arg0);
    if ((0 + 1) < r2) goto label_0x1bdb58;
    goto label_0x1bdbd0;

label_0x1bdbc0: ;
    r9 = DYMsg(v8[0], @selector(containsString:), @"WalletResponse");
    goto label_0x1bdba8;
    r10 = DYMsg(@[@"IESLiveWalletModel", @"IESLiveRevenueImpl.objc_getClass("IESLiveWalletModel")", @"HTSLiveWalletModel", @"IESLiveWalletInfoModel", @"IESLiveWalletBalanceModel", @"IESLiveChargeWalletModel", @"IESLiveWalletData", @"IESLiveWalletResponse_Data", @"HTSLiveWalletInfo", @"IESLiveWalletManager", @"IESLiveWalletServiceImpl", @"IESLiveChargeServiceImpl", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r10) goto label_0x1bdb54;
    r11 = DYCallSDK(dispatch_get_global_queue, 17, 0, &local_0x30, &local_0x70);
    r12 = DYCallSDK(dispatch_async, r11, &local_0x8, &local_0x30, &local_0x70);
    if (stack_chk_guard != &hook_or_fn_0x1bde5c) goto label_0x1bdc20;
    return r11;

label_0x1bdc20: ;

label_0x1bdb14: ;
label_0x1bdb58: ;
label_0x1bdbb4: ;
label_0x1bdbd0: ;
label_0x1bdbe0: ;
    return (DYVal)DYVal();
}

// [0x1bdc24..0x1bde5c]
DYVal hook_or_fn_0x1bdc24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8, w1;
    if (!arg0) goto label_0x1bde30;
    r1 = DYCallSDK(NSStringFromClass, arg0, arg1, arg2, v30);
    if (!r1) goto label_0x1bdd68;
    r2 = DYMsg(r1, @selector(containsString:), @"Model");
    if ((r2 & 1)) goto label_0x1bdca0;
    r3 = DYMsg(r1, @selector(containsString:), @"Data");
    if ((r3 & 1)) goto label_0x1bdca0;
    r4 = DYMsg(r1, @selector(containsString:), @"Info");
    if ((r4 & 1)) goto label_0x1bdca0;
    r5 = DYMsg(r1, @selector(containsString:), @"Response");
    if (!r5) goto label_0x1bdd68;

label_0x1bdca0: ;
    r6 = DYMsg(r1, @selector(containsString:), @"ViewModel");
    if ((r6 & 1)) goto label_0x1bdd68;
    r7 = DYMsg(r1, @selector(containsString:), @"Service");
    if ((r7 & 1)) goto label_0x1bdd68;
    r8 = DYMsg(r1, @selector(containsString:), @"Manager");
    if ((r8 & 1)) goto label_0x1bdd68;
    r9 = DYMsg(r1, @selector(containsString:), @"Store");
    if ((r9 & 1)) goto label_0x1bdd68;
    r10 = DYMsg(DYMsg(arg0, @selector(alloc)), @selector(init));
    if (!r10) goto label_0x1bdd68;
    r11 = DYMsg(@[@"diamondNumX10", @"diamondNum", @"diamondNumDisplayString", @"diamondDisplayString", @"diamondCount", @"diamond", @"currentDiamondNum", @"availableDiamond", @"diamondBalance"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r11) goto label_0x1bdd64;

label_0x1bdd10: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bdd20;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"diamondNumX10", @"diamondNum", @"diamondNumDisplayString", @"diamondDisplayString", @"diamondCount", @"diamond", @"currentDiamondNum", @"availableDiamond", @"diamondBalance"]);
    r13 = DYMsg(r10, @selector(valueForKey:), (*DYVal(v8))[0]);
    if ((0 + 1) < r11) goto label_0x1bdd14;
    goto label_0x1bdd54;
    if (w1 != 1) goto label_0x1bde58;
    r14 = DYCallSDK(objc_begin_catch, r13, (*DYVal(v8))[0]);
    r15 = DYCallSDK(objc_end_catch, r14, (*DYVal(v8))[0]);
    goto label_0x1bdd34;
    r16 = DYMsg(@[@"diamondNumX10", @"diamondNum", @"diamondNumDisplayString", @"diamondDisplayString", @"diamondCount", @"diamond", @"currentDiamondNum", @"availableDiamond", @"diamondBalance"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x1bdd10;
    r17 = hook_or_fn_0x1be348(arg0, @"diamondNumX10", 1, 0);
    r18 = hook_or_fn_0x1be348(arg0, @"diamondNum", 0, 0);
    r19 = hook_or_fn_0x1be348(arg0, @"diamondNumDisplayString", 0, 1);
    r20 = hook_or_fn_0x1be348(arg0, @"diamondDisplayString", 0, 1);
    r21 = hook_or_fn_0x1be348(arg0, @"currentDiamondNum", 0, 0);
    r22 = hook_or_fn_0x1be348(arg0, @"availableDiamond", 0, 0);
    r23 = hook_or_fn_0x1be348(arg0, @"availableDiamondNum", 0, 0);
    r24 = hook_or_fn_0x1be348(arg0, @"realDiamondNum", 0, 0);
    r25 = hook_or_fn_0x1be348(arg0, @"totalDiamondNum", 0, 0);
    r26 = hook_or_fn_0x1be348(arg0, @"walletDiamondNum", 0, 0);
    r27 = hook_or_fn_0x1be348(arg0, @"diamondBalance", 0, 0);
    r28 = hook_or_fn_0x1be348(arg0, @"diamondAmount", 0, 0);
    if (!arg1) goto label_0x1bde30;
    r29 = hook_or_fn_0x1be348(arg0, @"diamondCount", 0, 0);
    r30 = hook_or_fn_0x1be348(arg0, @"diamond", 0, 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1bde40;
    return r30;

label_0x1bde40: ;
    if (w1 != 1) goto label_0x1bde58;
    r31 = DYCallSDK(objc_begin_catch);
    r32 = DYCallSDK(objc_end_catch, r31);
    goto label_0x1bdd68;

label_0x1bde58: ;
    r33 = __Unwind_Resume();

label_0x1bdd14: ;
label_0x1bdd20: ;
label_0x1bdd34: ;
label_0x1bdd54: ;
label_0x1bdd64: ;
label_0x1bdd68: ;
label_0x1bde30: ;
    return (DYVal)DYVal();
}

// [0x1bde5c..0x1bdfc8] // Refs: NSMutableArray
DYVal hook_or_fn_0x1bde5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x3c;
    DYVal v30;
    r1 = DYCallSDK(objc_copyClassList, &local_0x3c, v30, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!r1) goto label_0x1bdf88;

label_0x1bdecc: ;
    if (0 >= 0) goto label_0x1bdf80;
    r3 = DYCallSDK(class_getName, r1[0]);
    if (!r3) goto label_0x1bdf78;
    r4 = DYCallSDK(strncmp, r3, "IESLive", 7);
    if (!r4) goto label_0x1bdf24;
    r5 = DYCallSDK(strncmp, r3, "HTSLive", 7);
    if (!r5) goto label_0x1bdf24;
    r6 = DYCallSDK(strncmp, r3, "AWELive", 7);
    if (!r6) goto label_0x1bdf24;
    r7 = DYCallSDK(strncmp, r3, "_TtC", 4);
    if (r7) goto label_0x1bdf78;
    r8 = DYCallSDK(strstr, r3, "Wallet", 4);
    if (r8) goto label_0x1bdf44;
    r9 = DYCallSDK(strstr, r3, "DiamondBalance", 4);
    if (!r9) goto label_0x1bdf78;

label_0x1bdf44: ;
    if (!(*DYVal(r3))) goto label_0x1bdf78;

label_0x1bdf50: ;
    if (0 == 0x248) goto label_0x1bdf70;
    r10 = DYCallSDK(strstr, r3, DYVal(0x740260)[0]);
    if (!r10) goto label_0x1bdf50;
    goto label_0x1bdf78;

label_0x1bdf70: ;
    r11 = DYMsg(r2, @selector(addObject:), r1[0]);

label_0x1bdf78: ;
    goto label_0x1bdecc;
    r12 = DYCallSDK(free, r1);
    r13 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10);
    return r2;

label_0x1bdf24: ;
label_0x1bdf80: ;
label_0x1bdf88: ;
    return (DYVal)DYVal();
}

// [0x1bdfc8..0x1be348] // Refs: IESLiveWalletModel, NSMutableArray, NSMutableString, NSString
DYVal hook_or_fn_0x1bdfc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x2c, local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r2) goto label_0x1be238;

label_0x1be028: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1be038;
    r3 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);

label_0x1be038: ;
    r4 = DYCallSDK(class_getName, v8[0]);
    if (!r4) goto label_0x1be20c;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithUTF8String:), r4);
    r6 = DYMsg(r5, @selector(containsString:), @"WalletModel");
    if ((r6 & 1)) goto label_0x1be0a8;
    r7 = DYMsg(r5, @selector(containsString:), @"WalletInfo");
    if ((r7 & 1)) goto label_0x1be0a8;
    r8 = DYMsg(r5, @selector(containsString:), @"WalletData");
    if ((r8 & 1)) goto label_0x1be0a8;
    r9 = DYMsg(r5, @selector(containsString:), @"WalletBalance");
    if (!(r9 & 1)) goto label_0x1be218;

label_0x1be0a8: ;

label_0x1be0ac: ;
    r10 = hook_or_fn_0x1bdc24(v8[0], arg0[0x28]);
    if (g_data_0x88d6b0) goto label_0x1be208;
    r11 = DYMsg(r1, @selector(count));
    if (r11 > 7) goto label_0x1be208;
    r12 = DYCallSDK(class_copyMethodList, v8[0], &local_0x2c, arg0[0x28]);
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x1be0fc: ;
    if (0 >= 0) goto label_0x1be1a4;
    r14 = DYMsg(r13, @selector(count));
    if (r14 >= 4) goto label_0x1be1a4;
    r15 = DYCallSDK(method_getName, r12[0]);
    r16 = DYCallSDK(sel_getName, r15);
    if (!r16) goto label_0x1be19c;
    r17 = DYCallSDK(strcasestr, r16, "diamond");
    if (r17) goto label_0x1be158;
    r18 = DYCallSDK(strcasestr, r16, "balance");
    if (r18) goto label_0x1be158;
    r19 = DYCallSDK(strcasestr, r16, "coin");
    if (!r19) goto label_0x1be19c;

label_0x1be158: ;
    r20 = DYCallSDK(method_getTypeEncoding, r12[0]);
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%s(%s)");
    r22 = DYMsg(r13, @selector(addObject:), r21);

label_0x1be19c: ;
    goto label_0x1be0fc;
    r23 = DYCallSDK(free, r12);
    r24 = DYMsg(r13, @selector(count));
    if (!r24) goto label_0x1be200;
    r25 = DYMsg(r13, @selector(componentsJoinedByString:), @",");
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:[%@]");
    r27 = DYMsg(r1, @selector(addObject:), r26);
    if ((0 + 1) < r2) goto label_0x1be02c;
    goto label_0x1be228;

label_0x1be218: ;
    r28 = DYMsg(r5, @selector(containsString:), @"WalletResponse");
    goto label_0x1be0ac;
    r29 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r29) goto label_0x1be028;
    if (g_data_0x88d6b0) goto label_0x1be330;
    r30 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    if (!DYCallSDK(NSClassFromString, @"IESLiveWalletModel")) goto label_0x1be298;
    r31 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"IESLiveWalletModel"), r28, &local_0x30, &local_0x70);
    if (!r31) goto label_0x1be2a8;
    r32 = DYCallSDK(NSStringFromClass, r31, r28, &local_0x30, &local_0x70);
    goto label_0x1be2b0;

label_0x1be298: ;
    r33 = DYMsg(r30, @selector(appendString:), @"IESLiveWalletModel不存在 ");
    goto label_0x1be2c8;

label_0x1be2a8: ;

label_0x1be2b0: ;
    r34 = DYMsg(r30, @selector(appendFormat:), @"IESLiveWalletModel存在(父类:%@) ");
    if (!r31) goto label_0x1be2c8;

label_0x1be2c8: ;
    r35 = DYMsg(r1, @selector(count));
    if (!r35) goto label_0x1be30c;
    r36 = DYMsg(r1, @selector(componentsJoinedByString:), @" ; ");
    r37 = DYMsg(r30, @selector(appendFormat:), @"候选=%@");
    goto label_0x1be318;

label_0x1be30c: ;
    r38 = DYMsg(r30, @selector(appendString:), @"未发现含diamond/balance的Wallet类");
    r39 = DYMsg(r30, @selector(copy));
    g_data_0x88d5e0 = r39;
    if (stack_chk_guard != g_data_0x88d5e0) goto label_0x1be344;
    return r1;

label_0x1be344: ;

label_0x1be02c: ;
label_0x1be1a4: ;
label_0x1be200: ;
label_0x1be208: ;
label_0x1be20c: ;
label_0x1be228: ;
label_0x1be238: ;
label_0x1be318: ;
label_0x1be330: ;
    return (DYVal)DYVal();
}

// [0x1be348..0x1be7f8] // Refs: NSMutableSet, NSObject, NSString
DYVal hook_or_fn_0x1be348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x48, local_0x80, local_0xb8, local_0xf0;
    DYVal v0, v29, v4, v8, w28;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x1be738;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x1be738;
    if (!arg0) goto label_0x1be738;

label_0x1be38c: ;
    r3 = DYMsg(objc_getClass("NSObject"), @selector(class));
    if (arg0 == r3) goto label_0x1be738;
    r4 = DYCallSDK(class_copyMethodList, arg0, (v29 - 0x78));

label_0x1be3b4: ;
    if (0 >= v8) goto label_0x1be3d8;
    r5 = DYCallSDK(method_getName, r4[0]);
    if (r5 != r2) goto label_0x1be3b4;
    goto label_0x1be3ec;
    r6 = DYCallSDK(free, r4);
    r7 = DYCallSDK(class_getSuperclass, arg0);
    if (!r7) goto label_0x1be738;
    goto label_0x1be38c;
    r8 = DYCallSDK(free, r4);
    r9 = DYCallSDK(NSStringFromClass, r7);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@|%@");
    if (g_data_0x88d5d8) goto label_0x1be468;
    r11 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88d5d8 = r11;
    r12 = DYMsg(g_data_0x88d5d8, @selector(containsObject:), r10);
    if ((r12 & 1)) goto label_0x1be730;
    r13 = DYCallSDK(class_getInstanceMethod, r7, r2, r10);
    if (!r13) goto label_0x1be730;
    r14 = DYCallSDK(method_getNumberOfArguments, r13, r2, r10);
    if (r14 != 2) goto label_0x1be730;
    r15 = DYCallSDK(method_copyReturnType, r13, r2, r10);
    if (!r15) goto label_0x1be730;

label_0x1be4a4: ;
    if ((w28 - 0x4e) == 36) goto label_0x1be4c4;
    goto label_0x1be4a4;

label_0x1be4c4: ;
    r16 = DYCallSDK(free);
    r17 = DYCallSDK(method_getImplementation, r13);
    if ((w28 - 0x64) <= 8) goto label_0x1be530;
    if (w28 == 64) goto label_0x1be794;
    if (w28 == 0x49) goto label_0x1be658;
    if (w28 == 0x4c) goto label_0x1be614;
    if (w28 == 0x51) goto label_0x1be614;
    if (w28 == 0x53) goto label_0x1be658;
    if (w28 == 0x71) goto label_0x1be594;
    if (w28 == 0x73) goto label_0x1be5d4;
    goto label_0x1be728;

label_0x1be530: ;
    return ((0x1be548 + (DYVal(0x5c2291)[v8] << 2)))();
    r18 = DYCallSDK(imp_implementationWithBlock, (v29 - 0xb0));
    goto label_0x1be69c;
    r19 = DYCallSDK(imp_implementationWithBlock, &local_0xf0);
    goto label_0x1be694;
    r20 = DYCallSDK(imp_implementationWithBlock, &local_0x80);
    goto label_0x1be694;
    r21 = DYCallSDK(imp_implementationWithBlock, &local_0xb8);
    goto label_0x1be694;
    r22 = DYCallSDK(imp_implementationWithBlock, &local_0x48);

label_0x1be694: ;
    r23 = hook_or_fn_0x1cb920(r7, r2, 0, 113);
    if (!r23) goto label_0x1be724;
    *(v8 + 0x18) = r23;
    r24 = DYMsg(g_data_0x88d5d8, @selector(addObject:), r10);
    g_data_0x88d6b0 = (g_data_0x88d6b0 + 1);
    r25 = hook_or_fn_0x1bd9cc(r7, r2, r10, 113);
    if (!v4) goto label_0x1be714;
    r26 = DYMsg(r25, @selector(stringByAppendingString:), @" (延迟补挂)");
    r27 = hook_or_fn_0x1bda28(((r9 == 0) ? @"(unknown)" : r9), arg1, r26, 113);
    goto label_0x1be728;
    r28 = DYCallSDK(imp_removeBlock, v0, arg1, r26, 113);

label_0x1be728: ;
    r29 = __Block_object_dispose((v29 - 0x78), 8);
    return arg1;
    r30 = DYCallSDK(imp_implementationWithBlock, (v29 - 0xe8), 8);
    goto label_0x1be69c;
    r31 = DYCallSDK(imp_implementationWithBlock, &local_0x10, 8);
    goto label_0x1be69c;
    goto label_0x1be7e8;
    goto label_0x1be7e8;

label_0x1be7e8: ;
    r32 = __Block_object_dispose((v29 - 0x78), 8);
    r33 = __Unwind_Resume(v0, 8);

label_0x1be3d8: ;
label_0x1be3ec: ;
label_0x1be468: ;
label_0x1be594: ;
label_0x1be5d4: ;
label_0x1be614: ;
label_0x1be658: ;
label_0x1be69c: ;
label_0x1be714: ;
label_0x1be724: ;
label_0x1be730: ;
label_0x1be738: ;
label_0x1be794: ;
    return (DYVal)DYVal();
}

// [0x1be7f8..0x1be86c] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1be7f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1be840;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalDiamondCurrent));
    goto label_0x1be85c;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1be858;
    r4 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1be85c;

label_0x1be858: ;
    return arg1;

label_0x1be840: ;
label_0x1be85c: ;
    return (DYVal)DYVal();
}

// [0x1be86c..0x1be8e0] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1be86c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1be8b4;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalDiamondCurrent));
    goto label_0x1be8d0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1be8cc;
    r4 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1be8d0;

label_0x1be8cc: ;
    return arg1;

label_0x1be8b4: ;
label_0x1be8d0: ;
    return (DYVal)DYVal();
}

// [0x1be8e0..0x1be948] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1be8e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1be920;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalDiamondCurrent));
    goto label_0x1be938;
    if (!((arg0[0x30] != 0) ? (r3 + (r3 << 2)) : r3)[0x20][0x8][0x18]) goto label_0x1be934;
    return (((arg0[0x30] != 0) ? (r3 + (r3 << 2)) : r3)[0x20][0x8][0x18])(arg1, ((arg0[0x30] != 0) ? (r3 + (r3 << 2)) : r3)[0x28], arg2, arg3);
    goto label_0x1be938;

label_0x1be934: ;
    return 0;

label_0x1be920: ;
label_0x1be938: ;
    return (DYVal)DYVal();
}

// [0x1be948..0x1be9c0] // Refs: DAIConfig, DAILiveLocalGift, TKKSChatBackingState
DYVal hook_or_fn_0x1be948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, tmp4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1be998;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalDiamondCurrent));
    tmp4 = ((arg0[0x30] != 0) ? (objc_getClass("TKKSChatBackingState") + (TKKSChatBackingState << 2)) : objc_getClass("TKKSChatBackingState"));
    goto label_0x1be9b0;
    if (!tmp4[0x20][0x8][0x18]) goto label_0x1be9ac;
    return (tmp4[0x20][0x8][0x18])(arg1, tmp4[0x28], arg2, arg3);
    goto label_0x1be9b0;

label_0x1be9ac: ;
    return 0;

label_0x1be998: ;
label_0x1be9b0: ;
    return (DYVal)DYVal();
}

// [0x1be9c0..0x1bea38] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1be9c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, tmp4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1bea10;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalDiamondCurrent));
    tmp4 = ((((arg0[0x30] != 0) ? (r3 + (r3 << 2)) : r3) < 2147483647) ? ((arg0[0x30] != 0) ? (r3 + (r3 << 2)) : r3) : 2147483647);
    goto label_0x1bea28;
    if (!tmp4[0x20][0x8][0x18]) goto label_0x1bea24;
    return (tmp4[0x20][0x8][0x18])(arg1, tmp4[0x28], arg2, arg3);
    goto label_0x1bea28;

label_0x1bea24: ;
    return 0;

label_0x1bea10: ;
label_0x1bea28: ;
    return (DYVal)DYVal();
}

// [0x1bea38..0x1beab0] // Refs: DAIConfig, DAILiveLocalGift
DYVal hook_or_fn_0x1bea38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, tmp4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1bea88;
    r2 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(liveLocalDiamondCurrent));
    tmp4 = ((((arg0[0x30] != 0) ? (r3 + (r3 << 2)) : r3) < -1) ? ((arg0[0x30] != 0) ? (r3 + (r3 << 2)) : r3) : -1);
    goto label_0x1beaa0;
    if (!tmp4[0x20][0x8][0x18]) goto label_0x1bea9c;
    return (tmp4[0x20][0x8][0x18])(arg1, tmp4[0x28], arg2, arg3);
    goto label_0x1beaa0;

label_0x1bea9c: ;
    return 0;

label_0x1bea88: ;
label_0x1beaa0: ;
    return (DYVal)DYVal();
}

// [0x1beab0..0x1beb98] // Refs: DAIConfig, DAILiveLocalGift, NSNumber, NSString
DYVal hook_or_fn_0x1beab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v30;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1beaec;
    r1 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], v30, arg3);
    goto label_0x1beaf0;

label_0x1beaec: ;
    r2 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r2) goto label_0x1beb60;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(liveLocalDiamondCurrent));
    if ((arg0[0x31] & 1)) goto label_0x1beb44;
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x1beb6c;

label_0x1beb44: ;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    goto label_0x1beb80;
    goto label_0x1beb84;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), ((arg0[0x30] != 0) ? (r4 + (r4 << 2)) : r4));

label_0x1beb80: ;
    return v0;

label_0x1beaf0: ;
label_0x1beb60: ;
label_0x1beb6c: ;
label_0x1beb84: ;
    return (DYVal)DYVal();
}

// [0x1beb98..0x1bfebc] // GlobalBlock struct @ 0x73ffc0 | Refs: DAIConfig, DAILiveLocalGift, HTSLiveGiftStore, HTSLivePayGradeResponse_Data
DYVal __global_block_invoke_0x1beb98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205;
    DYVal local_0x10, local_0x100, local_0x140, local_0x170, local_0x1a0, local_0x1e0, local_0x210, local_0x250, local_0x280, local_0x2b0, local_0x2e0, local_0x320;
    DYVal local_0x350, local_0x380, local_0x3b0, local_0x3f0, local_0x40, local_0x420, local_0x460, local_0x490, local_0x4c0, local_0x4f0, local_0x520, local_0x550;
    DYVal local_0x5d0, local_0x60, local_0x650, local_0x6d0, local_0x750, local_0x7d0, local_0xa0, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8, w1;
    if ((g_data_0x88be12 & 1)) goto label_0x1bfdc8;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveLocalGiftEnabled));
    if (!(r2 & 1)) goto label_0x1becec;
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(hasAcceptedLiveGiftDisclaimer));
    if (!(r4 & 1)) goto label_0x1becf0;
    g_data_0x88be12 = 1;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    g_data_0x88d5e8 = r5;
    r6 = hook_or_fn_0x1ba9fc(g_data_0x88d5e8, arg1, arg2, arg3);
    if (!DYCallSDK(NSClassFromString, @"IESLiveGiveGiftStore")) goto label_0x1bedbc;
    r7 = DYCallSDK(NSSelectorFromString, @"sendGift:count:toUser:params:extraTrack:successCallback:errorCallback:", arg1, arg2, arg3);
    r8 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveGiveGiftStore"), r7, arg2, arg3);
    if (!r8) goto label_0x1bed04;
    r9 = DYCallSDK(method_getImplementation, r8, r7, arg2, arg3);
    r10 = DYCallSDK(imp_implementationWithBlock, &local_0x520, r7, arg2, arg3);
    r11 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveGiveGiftStore"), r7, 0, 118);
    if (!r11) goto label_0x1becfc;
    g_data_0x1bfed4 = r11;
    r12 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveGiveGiftStore"), r7, 0, 118);
    r13 = hook_or_fn_0x1bda28(@"IESLiveGiveGiftStore", @"sendGift:count:toUser:...", r12, 118);
    goto label_0x1bed00;

label_0x1becf0: ;
    g_data_0x88be13 = 0;
    goto label_0x1bfdc8;
    r14 = DYCallSDK(imp_removeBlock, r10);
    r15 = __Block_object_dispose((v29 - 0xf0), 8);

label_0x1bed04: ;
    r16 = DYCallSDK(NSSelectorFromString, @"sendWithConfig:params:isFirstCombo:callback:");
    r17 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveGiveGiftStore"), r16);
    if (!r17) goto label_0x1bedbc;
    r18 = DYCallSDK(method_getImplementation, r17, r16);
    r19 = DYCallSDK(imp_implementationWithBlock, &local_0x4f0, r16);
    r20 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveGiveGiftStore"), r16, 0, 118);
    if (!r20) goto label_0x1bedb4;
    g_data_0x1bff94 = r20;
    r21 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveGiveGiftStore"), r16, 0, 118);
    r22 = hook_or_fn_0x1bda28(@"IESLiveGiveGiftStore", @"sendWithConfig:params:isFirstCombo:callback:", r21, 118);
    goto label_0x1bedb8;
    r23 = DYCallSDK(imp_removeBlock, r19, @"sendWithConfig:params:isFirstCombo:callback:", r21, 118);
    r24 = __Block_object_dispose((v29 - 0xf0), 8, r21, 118);

label_0x1bedbc: ;
    if (!DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl")) goto label_0x1bee88;
    r25 = DYCallSDK(NSSelectorFromString, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:");
    r26 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl"), r25);
    if (!r26) goto label_0x1bee88;
    r27 = DYCallSDK(method_getImplementation, r26, r25);
    r28 = DYCallSDK(imp_implementationWithBlock, &local_0x4c0, r25);
    r29 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl"), r25, 0, 118);
    if (!r29) goto label_0x1bee80;
    g_data_0x1c01c0 = r29;
    r30 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl"), r25, 0, 118);
    r31 = hook_or_fn_0x1bda28(@"IESLiveSendGiftAPIImpl", @"sendGiftWithGiftId:...", r30, 118);
    goto label_0x1bee84;
    r32 = DYCallSDK(imp_removeBlock, r28, @"sendGiftWithGiftId:...", r30, 118);
    r33 = __Block_object_dispose((v29 - 0xf0), 8, r30, 118);

label_0x1bee88: ;
    if (!DYCallSDK(NSClassFromString, @"IESLiveVSSendGiftAPIImpl")) goto label_0x1bef50;
    r34 = DYCallSDK(NSSelectorFromString, @"sendGiftWithParams:completion:");
    r35 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveVSSendGiftAPIImpl"), r34);
    if (!r35) goto label_0x1bef50;
    r36 = DYCallSDK(method_getImplementation, r35, r34);
    r37 = DYCallSDK(imp_implementationWithBlock, &local_0x490, r34);
    r38 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveVSSendGiftAPIImpl"), r34, 0, 118);
    if (!r38) goto label_0x1bef48;
    g_data_0x1c0300 = r38;
    r39 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveVSSendGiftAPIImpl"), r34, 0, 118);
    r40 = hook_or_fn_0x1bda28(@"IESLiveVSSendGiftAPIImpl", @"sendGiftWithParams:completion:", r39, 118);
    goto label_0x1bef4c;
    r41 = DYCallSDK(imp_removeBlock, r37, @"sendGiftWithParams:completion:", r39, 118);
    r42 = __Block_object_dispose((v29 - 0xf0), 8, r39, 118);

label_0x1bef50: ;
    r43 = hook_or_fn_0x1bdacc(0);
    r44 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(ensureLiveDispatcherObserverInstalled));
    if (!DYCallSDK(NSClassFromString, @"HTSLiveGiftStore")) goto label_0x1bf028;
    r45 = DYCallSDK(NSSelectorFromString, @"giftModels");
    r46 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveGiftStore"), r45);
    if (!r46) goto label_0x1bf028;
    r47 = DYCallSDK(method_getImplementation, r46, r45);
    r48 = DYCallSDK(imp_implementationWithBlock, &local_0x460, r45);
    r49 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLiveGiftStore"), r45, 0, 64);
    if (!r49) goto label_0x1bf020;
    g_data_0x742c18 = r49;
    r50 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLiveGiftStore"), r45, 0, 64);
    r51 = hook_or_fn_0x1bda28(@"HTSLiveGiftStore", @"giftModels", r50, 64);
    goto label_0x1bf024;
    r52 = DYCallSDK(imp_removeBlock, r48, @"giftModels", r50, 64);
    r53 = __Block_object_dispose((v29 - 0xf0), 8, r50, 64);

label_0x1bf028: ;
    if (!DYCallSDK(NSClassFromString, @"IESLiveAudienceListModel")) goto label_0x1bf16c;
    r54 = DYMsg(@[@"audiences", @"bestAudiences"], @selector(countByEnumeratingWithState:objects:count:), &local_0x420, (v29 - 0xf0), 16);
    if (!r54) goto label_0x1bf16c;

label_0x1bf078: ;

label_0x1bf07c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bf094;
    r55 = DYCallSDK(objc_enumerationMutation, @[@"audiences", @"bestAudiences"]);

label_0x1bf094: ;
    r56 = DYCallSDK(NSSelectorFromString, v8[0]);
    r57 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveAudienceListModel"), r56);
    if (!r57) goto label_0x1bf14c;
    r58 = DYCallSDK(method_getImplementation, r57, r56);
    r59 = DYCallSDK(imp_implementationWithBlock, &local_0x3f0, r56);
    r60 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveAudienceListModel"), r56, 0, 64);
    if (!r60) goto label_0x1bf140;
    *(&local_0x7d0 + 0x18) = r60;
    r61 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveAudienceListModel"), r56, 0, 64);
    r62 = hook_or_fn_0x1bda28(@"IESLiveAudienceListModel", v8[0], r61, 64);
    goto label_0x1bf144;
    r63 = DYCallSDK(imp_removeBlock, r59, v8[0], r61, 64);

label_0x1bf144: ;
    r64 = __Block_object_dispose(&local_0x7d0, 8);
    if ((0 + 1) < r54) goto label_0x1bf07c;
    r65 = DYMsg(@[@"audiences", @"bestAudiences"], @selector(countByEnumeratingWithState:objects:count:), &local_0x420, (v29 - 0xf0), 16);
    if (r65) goto label_0x1bf078;
    if (!DYCallSDK(NSClassFromString, @"HTSLiveUser")) goto label_0x1bf464;
    r66 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveUser"), @selector(alloc)), @selector(init));
    if (!r66) goto label_0x1bf220;
    r67 = DYMsg(@[@"id_p", @"idStr", @"secUid", @"payGrade", @"hasPayGrade", @"level"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3b0, &local_0x7d0, 16);
    if (!r67) goto label_0x1bf220;

label_0x1bf1b8: ;

label_0x1bf1bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bf1cc;
    r68 = DYCallSDK(objc_enumerationMutation, @[@"id_p", @"idStr", @"secUid", @"payGrade", @"hasPayGrade", @"level"]);

label_0x1bf1cc: ;
    r69 = DYMsg(r66, @selector(valueForKey:), v8[0]);
    if ((0 + 1) < r67) goto label_0x1bf1bc;
    goto label_0x1bf20c;
    if (w1 != 1) goto label_0x1bfeb4;
    r70 = DYCallSDK(objc_begin_catch, r69, v8[0]);
    r71 = DYCallSDK(objc_end_catch, r70, v8[0]);
    goto label_0x1bf1e4;

label_0x1bf20c: ;
    r72 = DYMsg(@[@"id_p", @"idStr", @"secUid", @"payGrade", @"hasPayGrade", @"level"], @selector(countByEnumeratingWithState:objects:count:), &local_0x3b0, &local_0x7d0, 16);
    if (r72) goto label_0x1bf1b8;

label_0x1bf220: ;
    r73 = DYCallSDK(NSSelectorFromString, @"hasPayGrade");
    r74 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveUser"), r73);
    if (!r74) goto label_0x1bf2e8;
    r75 = DYCallSDK(method_getImplementation, r74, r73);
    r76 = DYCallSDK(imp_implementationWithBlock, &local_0x380, r73);
    r77 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLiveUser"), r73, 0, 66);
    if (!r77) goto label_0x1bf2dc;
    *(&local_0x750 + 0x18) = r77;
    r78 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLiveUser"), r73, 0, 66);
    r79 = hook_or_fn_0x1bda28(@"HTSLiveUser", @"hasPayGrade", r78, 66);
    goto label_0x1bf2e0;
    r80 = DYCallSDK(imp_removeBlock, r76, @"hasPayGrade", r78, 66);

label_0x1bf2e0: ;
    r81 = __Block_object_dispose(&local_0x750, 8);

label_0x1bf2e8: ;
    r82 = DYCallSDK(NSSelectorFromString, @"payGrade");
    r83 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveUser"), r82);
    if (!r83) goto label_0x1bf3a8;
    r84 = DYCallSDK(method_getImplementation, r83, r82);
    r85 = DYCallSDK(imp_implementationWithBlock, &local_0x350, r82);
    r86 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLiveUser"), r82, 0, 64);
    if (!r86) goto label_0x1bf39c;
    *(&local_0x750 + 0x18) = r86;
    r87 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLiveUser"), r82, 0, 64);
    r88 = hook_or_fn_0x1bda28(@"HTSLiveUser", @"payGrade", r87, 64);
    goto label_0x1bf3a0;
    r89 = DYCallSDK(imp_removeBlock, r85, @"payGrade", r87, 64);

label_0x1bf3a0: ;
    r90 = __Block_object_dispose(&local_0x750, 8);
    r91 = DYCallSDK(NSSelectorFromString, @"level", 8);
    r92 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLiveUser"), r91);
    if (!r92) goto label_0x1bf460;
    r93 = DYCallSDK(method_getImplementation, r92, r91);
    r94 = DYCallSDK(imp_implementationWithBlock, &local_0x320, r91);
    r95 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLiveUser"), r91, 0, 113);
    if (!r95) goto label_0x1bf454;
    *(&local_0x750 + 0x18) = r95;
    r96 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLiveUser"), r91, 0, 113);
    r97 = hook_or_fn_0x1bda28(@"HTSLiveUser", @"level", r96, 113);
    goto label_0x1bf458;
    r98 = DYCallSDK(imp_removeBlock, r94, @"level", r96, 113);

label_0x1bf458: ;
    r99 = __Block_object_dispose(&local_0x750, 8);
    if (!DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data")) goto label_0x1bf9fc;
    r100 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), @selector(alloc)), @selector(init));
    if (!r100) goto label_0x1bf564;
    r101 = DYMsg(@[@"level", @"score", @"gradeDescribe", @"newImIconWithLevel", @"hasNewImIconWithLevel", @"newLiveIcon", @"hasNewLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x750, 16);
    if (!r101) goto label_0x1bf568;

label_0x1bf4b4: ;

label_0x1bf4bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bf4d0;
    r102 = DYCallSDK(objc_enumerationMutation, @[@"level", @"score", @"gradeDescribe", @"newImIconWithLevel", @"hasNewImIconWithLevel", @"newLiveIcon", @"hasNewLiveIcon"]);

label_0x1bf4d0: ;
    r103 = DYMsg(r100, @selector(valueForKey:), v8[0]);
    if ((0 + 1) < r101) goto label_0x1bf4bc;
    goto label_0x1bf514;
    if (w1 != 1) goto label_0x1bfeb4;
    r104 = DYCallSDK(objc_begin_catch, r103, v8[0]);
    r105 = DYCallSDK(objc_end_catch, r104, v8[0]);
    goto label_0x1bf4e8;

label_0x1bf514: ;
    r106 = DYMsg(@[@"level", @"score", @"gradeDescribe", @"newImIconWithLevel", @"hasNewImIconWithLevel", @"newLiveIcon", @"hasNewLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x2e0, &local_0x750, 16);
    if (!r106) goto label_0x1bf568;
    goto label_0x1bf4b4;
    goto label_0x1bfe38;
    goto label_0x1bfe38;
    goto label_0x1bfe38;
    goto label_0x1bfe54;
    goto label_0x1bfe54;
    goto label_0x1bfe54;
    goto label_0x1bfe54;
    goto label_0x1bfe54;
    if (w1 != 1) goto label_0x1bfeb4;
    r107 = DYCallSDK(objc_begin_catch, r106, &local_0x2e0, &local_0x750);
    r108 = DYCallSDK(objc_end_catch, r107, &local_0x2e0, &local_0x750);

label_0x1bf564: ;
    r109 = DYCallSDK(NSSelectorFromString, @"level");
    r110 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r109);
    if (!r110) goto label_0x1bf61c;
    r111 = DYCallSDK(method_getImplementation, r110, r109);
    r112 = DYCallSDK(imp_implementationWithBlock, &local_0x2b0, r109);
    r113 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r109, 0, 113);
    if (!r113) goto label_0x1bf610;
    *(&local_0x6d0 + 0x18) = r113;
    r114 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r109, 0, 113);
    r115 = hook_or_fn_0x1bda28(@"HTSLivePayGradeResponse_Data", @"level", r114, 113);
    goto label_0x1bf614;
    r116 = DYCallSDK(imp_removeBlock, r112, @"level", r114, 113);

label_0x1bf614: ;
    r117 = __Block_object_dispose(&local_0x6d0, 8);

label_0x1bf61c: ;
    r118 = DYCallSDK(NSSelectorFromString, @"score");
    r119 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r118);
    if (!r119) goto label_0x1bf6d8;
    r120 = DYCallSDK(method_getImplementation, r119, r118);
    r121 = DYCallSDK(imp_implementationWithBlock, &local_0x280, r118);
    r122 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r118, 0, 113);
    if (!r122) goto label_0x1bf6cc;
    *(&local_0x6d0 + 0x18) = r122;
    r123 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r118, 0, 113);
    r124 = hook_or_fn_0x1bda28(@"HTSLivePayGradeResponse_Data", @"score", r123, 113);
    goto label_0x1bf6d0;
    r125 = DYCallSDK(imp_removeBlock, r121, @"score", r123, 113);

label_0x1bf6d0: ;
    r126 = __Block_object_dispose(&local_0x6d0, 8);

label_0x1bf6d8: ;
    r127 = DYCallSDK(NSSelectorFromString, @"gradeDescribe");
    r128 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r127);
    if (!r128) goto label_0x1bf79c;
    r129 = DYCallSDK(method_getImplementation, r128, r127);
    r130 = DYCallSDK(imp_implementationWithBlock, &local_0x250, r127);
    r131 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r127, 0, 64);
    if (!r131) goto label_0x1bf790;
    *(&local_0x6d0 + 0x18) = r131;
    r132 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r127, 0, 64);
    r133 = hook_or_fn_0x1bda28(@"HTSLivePayGradeResponse_Data", @"gradeDescribe", r132, 64);
    goto label_0x1bf794;
    r134 = DYCallSDK(imp_removeBlock, r130, @"gradeDescribe", r132, 64);

label_0x1bf794: ;
    r135 = __Block_object_dispose(&local_0x6d0, 8);
    r136 = DYMsg(@[@"hasNewImIconWithLevel", @"hasNewLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x6d0, 16);
    if (!r136) goto label_0x1bf8d0;

label_0x1bf7e0: ;

label_0x1bf7e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bf7fc;
    r137 = DYCallSDK(objc_enumerationMutation, @[@"hasNewImIconWithLevel", @"hasNewLiveIcon"]);

label_0x1bf7fc: ;
    r138 = DYCallSDK(NSSelectorFromString, v8[0]);
    r139 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r138);
    if (!r139) goto label_0x1bf8ac;
    r140 = DYCallSDK(method_getImplementation, r139, r138);
    r141 = DYCallSDK(imp_implementationWithBlock, &local_0x1e0, r138);
    r142 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r138, 0, 66);
    if (!r142) goto label_0x1bf8a0;
    *(&local_0x650 + 0x18) = r142;
    r143 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r138, 0, 66);
    r144 = hook_or_fn_0x1bda28(@"HTSLivePayGradeResponse_Data", v8[0], r143, 66);
    goto label_0x1bf8a4;
    r145 = DYCallSDK(imp_removeBlock, r141, v8[0], r143, 66);

label_0x1bf8a4: ;
    r146 = __Block_object_dispose(&local_0x650, 8);
    if ((0 + 1) < r136) goto label_0x1bf7e4;
    r147 = DYMsg(@[@"hasNewImIconWithLevel", @"hasNewLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x210, &local_0x6d0, 16);
    if (r147) goto label_0x1bf7e0;
    r148 = DYMsg(@[@"newImIconWithLevel", @"newLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x650, 16);
    if (!r148) goto label_0x1bf9f8;

label_0x1bf914: ;

label_0x1bf918: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bf930;
    r149 = DYCallSDK(objc_enumerationMutation, @[@"newImIconWithLevel", @"newLiveIcon"]);

label_0x1bf930: ;
    r150 = DYCallSDK(NSSelectorFromString, v8[0]);
    r151 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r150);
    if (!r151) goto label_0x1bf9d4;
    r152 = DYCallSDK(method_getImplementation, r151, r150);
    r153 = DYCallSDK(imp_implementationWithBlock, &local_0x170, r150);
    r154 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r150, 0, 64);
    if (!r154) goto label_0x1bf9c8;
    *(&local_0x5d0 + 0x18) = r154;
    r155 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"HTSLivePayGradeResponse_Data"), r150, 0, 64);
    r156 = hook_or_fn_0x1bda28(@"HTSLivePayGradeResponse_Data", v8[0], r155, 64);
    goto label_0x1bf9cc;
    r157 = DYCallSDK(imp_removeBlock, r153, v8[0], r155, 64);

label_0x1bf9cc: ;
    r158 = __Block_object_dispose(&local_0x5d0, 8);
    if ((0 + 1) < r148) goto label_0x1bf918;
    r159 = DYMsg(@[@"newImIconWithLevel", @"newLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x650, 16);
    if (r159) goto label_0x1bf914;

label_0x1bf9fc: ;
    if (!DYCallSDK(NSClassFromString, @"IESLiveAioLinkPayGradeInfo")) goto label_0x1bfbe0;
    r160 = DYCallSDK(NSSelectorFromString, @"level");
    r161 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveAioLinkPayGradeInfo"), r160);
    if (!r161) goto label_0x1bfac0;
    r162 = DYCallSDK(method_getImplementation, r161, r160);
    r163 = DYCallSDK(imp_implementationWithBlock, &local_0x140, r160);
    r164 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveAioLinkPayGradeInfo"), r160, 0, 113);
    if (!r164) goto label_0x1bfab4;
    *(&local_0x5d0 + 0x18) = r164;
    r165 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveAioLinkPayGradeInfo"), r160, 0, 113);
    r166 = hook_or_fn_0x1bda28(@"IESLiveAioLinkPayGradeInfo", @"level", r165, 113);
    goto label_0x1bfab8;
    r167 = DYCallSDK(imp_removeBlock, r163, @"level", r165, 113);

label_0x1bfab8: ;
    r168 = __Block_object_dispose(&local_0x5d0, 8);
    r169 = DYMsg(@[@"newImIconWithLevel", @"newLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x5d0, 16);
    if (!r169) goto label_0x1bfbe0;

label_0x1bfb00: ;

label_0x1bfb04: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1bfb1c;
    r170 = DYCallSDK(objc_enumerationMutation, @[@"newImIconWithLevel", @"newLiveIcon"]);

label_0x1bfb1c: ;
    r171 = DYCallSDK(NSSelectorFromString, v8[0]);
    r172 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"IESLiveAioLinkPayGradeInfo"), r171);
    if (!r172) goto label_0x1bfbbc;
    r173 = DYCallSDK(method_getImplementation, r172, r171);
    r174 = DYCallSDK(imp_implementationWithBlock, &local_0xd0, r171);
    r175 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, @"IESLiveAioLinkPayGradeInfo"), r171, 0, 64);
    if (!r175) goto label_0x1bfbb4;
    *(&local_0x550 + 0x18) = r175;
    r176 = hook_or_fn_0x1bd9cc(DYCallSDK(NSClassFromString, @"IESLiveAioLinkPayGradeInfo"), r171, 0, 64);
    r177 = hook_or_fn_0x1bda28(@"IESLiveAioLinkPayGradeInfo", v8[0], r176, 64);
    goto label_0x1bfbb8;
    r178 = DYCallSDK(imp_removeBlock, r174, v8[0], r176, 64);
    r179 = __Block_object_dispose(&local_0x550, 8, r176, 64);
    if ((0 + 1) < r169) goto label_0x1bfb04;
    r180 = DYMsg(@[@"newImIconWithLevel", @"newLiveIcon"], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x5d0, 16);
    if (r180) goto label_0x1bfb00;

label_0x1bfbe0: ;
    r181 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(class));
    if (!r181) goto label_0x1bfc98;
    r182 = DYCallSDK(class_getClassMethod, r181, @selector(JSONObjectWithData:options:error:));
    if (!r182) goto label_0x1bfc98;
    r183 = DYCallSDK(method_getImplementation, r182, @selector(JSONObjectWithData:options:error:));
    r184 = DYCallSDK(imp_implementationWithBlock, &local_0xa0, @selector(JSONObjectWithData:options:error:));
    r185 = hook_or_fn_0x1cb920(r181, @selector(JSONObjectWithData:options:error:), 1, 64);
    if (!r185) goto label_0x1bfc90;
    *(&local_0x550 + 0x18) = r185;
    r186 = hook_or_fn_0x1bda28(@"NSJSONSerialization", @"JSONObjectWithData:options:error:", @"(等级开关控流)", 64);
    goto label_0x1bfc94;
    r187 = DYCallSDK(imp_removeBlock, r184, @"JSONObjectWithData:options:error:", @"(等级开关控流)", 64);
    r188 = __Block_object_dispose(&local_0x550, 8, @"(等级开关控流)", 64);
    r189 = DYMsg(@[@"IESLiveDynamicGiftStore", @"IESLiveBigGiftComboView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x550, 16);
    if (!r189) goto label_0x1bfda4;

label_0x1bfcd8: ;
    if ((*DYVal(v8)) == (*&local_0x550)) goto label_0x1bfcf0;
    r190 = DYCallSDK(objc_enumerationMutation, @[@"IESLiveDynamicGiftStore", @"IESLiveBigGiftComboView"]);

label_0x1bfcf0: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1bfd80;
    r191 = DYCallSDK(NSSelectorFromString, @"giftAnimationRouter");
    r192 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, v8[0]), r191);
    if (!r192) goto label_0x1bfd80;
    r193 = DYCallSDK(method_getImplementation, r192, r191);
    r194 = DYCallSDK(imp_implementationWithBlock, &local_0x10, r191);
    r195 = hook_or_fn_0x1cb920(DYCallSDK(NSClassFromString, v8[0]), r191, 0, 64);
    if (!r195) goto label_0x1bfd78;
    g_data_0x742c18 = r195;
    r196 = hook_or_fn_0x1bda28(v8[0], @"giftAnimationRouter", @"@16@0:8", 64);
    goto label_0x1bfd7c;
    r197 = DYCallSDK(imp_removeBlock, r194, @"giftAnimationRouter", @"@16@0:8", 64);
    r198 = __Block_object_dispose(&local_0x40, 8, @"@16@0:8", 64);
    if ((0 + 1) < r189) goto label_0x1bfcdc;
    r199 = DYMsg(@[@"IESLiveDynamicGiftStore", @"IESLiveBigGiftComboView"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x550, 16);
    if (r199) goto label_0x1bfcd8;
    r200 = DYCallSDK(dispatch_get_global_queue, 17, 0, &local_0x60, &local_0x550);
    r201 = DYCallSDK(dispatch_async, r200, __global_block_0x1c12c4, &local_0x60, &local_0x550);
    if (stack_chk_guard != 0x742c00) goto label_0x1bfddc;
    return r200;

label_0x1bfddc: ;
    goto label_0x1bfe80;
    goto label_0x1bfe8c;
    goto label_0x1bfe24;
    goto label_0x1bfe24;
    goto label_0x1bfe24;
    if (w1 != 1) goto label_0x1bfeb4;
    r202 = DYCallSDK(objc_begin_catch);
    r203 = DYCallSDK(objc_end_catch, r202);
    goto label_0x1bf220;
    goto label_0x1bfe80;
    goto label_0x1bfe8c;
    goto label_0x1bfe24;
    goto label_0x1bfe24;

label_0x1bfe24: ;
    goto label_0x1bfeac;
    goto label_0x1bfe38;
    goto label_0x1bfe38;

label_0x1bfe38: ;
    goto label_0x1bfeac;
    goto label_0x1bfe54;
    goto label_0x1bfe54;
    goto label_0x1bfe54;
    goto label_0x1bfe54;

label_0x1bfe54: ;
    goto label_0x1bfeac;
    goto label_0x1bfe74;
    goto label_0x1bfe80;
    goto label_0x1bfe8c;
    goto label_0x1bfe98;
    goto label_0x1bfea4;

label_0x1bfe74: ;
    goto label_0x1bfeac;

label_0x1bfe80: ;
    goto label_0x1bfeac;

label_0x1bfe8c: ;
    goto label_0x1bfeac;

label_0x1bfe98: ;
    goto label_0x1bfeac;

label_0x1bfea4: ;
    r204 = __Block_object_dispose(&local_0x7d0, 8);
    goto label_0x1bfeb8;

label_0x1bfeb4: ;
    r205 = __Unwind_Resume(v0);

label_0x1becec: ;
label_0x1becfc: ;
label_0x1bed00: ;
label_0x1bedb4: ;
label_0x1bedb8: ;
label_0x1bee80: ;
label_0x1bee84: ;
label_0x1bef48: ;
label_0x1bef4c: ;
label_0x1bf020: ;
label_0x1bf024: ;
label_0x1bf140: ;
label_0x1bf14c: ;
label_0x1bf16c: ;
label_0x1bf1e4: ;
label_0x1bf2dc: ;
label_0x1bf39c: ;
label_0x1bf3a8: ;
label_0x1bf454: ;
label_0x1bf460: ;
label_0x1bf464: ;
label_0x1bf4e8: ;
label_0x1bf568: ;
label_0x1bf610: ;
label_0x1bf6cc: ;
label_0x1bf790: ;
label_0x1bf79c: ;
label_0x1bf8a0: ;
label_0x1bf8ac: ;
label_0x1bf8d0: ;
label_0x1bf9c8: ;
label_0x1bf9d4: ;
label_0x1bf9f8: ;
label_0x1bfab4: ;
label_0x1bfac0: ;
label_0x1bfbb4: ;
label_0x1bfbb8: ;
label_0x1bfbbc: ;
label_0x1bfc90: ;
label_0x1bfc94: ;
label_0x1bfc98: ;
label_0x1bfcdc: ;
label_0x1bfd78: ;
label_0x1bfd7c: ;
label_0x1bfd80: ;
label_0x1bfda4: ;
label_0x1bfdc8: ;
label_0x1bfeac: ;
label_0x1bfeb8: ;
    return (DYVal)DYVal();
}

// [0x1bfebc..0x1bff7c] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x1bfebc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1bff3c;
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, arg1, arg2, arg3);
    g_data_0x88d6a0 = (g_data_0x88d6a0 + 1);
    r3 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, arg1, arg2, arg3);
    r4 = hook_or_fn_0x1b9be8(arg2, 0, arg3, v4);
    goto label_0x1bff58;

label_0x1bff3c: ;
    if (!g_data_0x88bfc4[0x8][0x18]) goto label_0x1bff58;
    return (g_data_0x88bfc4[0x8][0x18])(arg1, g_data_0x88bfcc, arg2, arg3);
    return arg1;

label_0x1bff58: ;
    return (DYVal)DYVal();
}

// [0x1bff7c..0x1c01a8] // Refs: DAILiveLocalGift, NSDictionary
DYVal hook_or_fn_0x1bff7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!r1) goto label_0x1bffe8;
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4, arg1, arg2, arg3);
    g_data_0x88d6a0 = (g_data_0x88d6a0 + 1);
    r3 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, arg1, arg2, arg3);
    r4 = hook_or_fn_0x1ba994(arg2, @"gift", arg2, arg3);
    if (!r4) goto label_0x1c0008;
    goto label_0x1c0054;
    if (!r4[0x20][0x8][0x18]) goto label_0x1c0190;
    r5 = (r4[0x20][0x8][0x18])(arg1, r4[0x28], arg2, arg3);
    goto label_0x1c0190;

label_0x1c0008: ;
    r6 = hook_or_fn_0x1ba994(arg2, @"giftModel");
    if (!r6) goto label_0x1c0034;
    goto label_0x1c0050;

label_0x1c0034: ;
    r7 = hook_or_fn_0x1ba994(arg2, @"giftStruct");
    r8 = hook_or_fn_0x1ba994(arg2, @"giftID");
    if (!r8) goto label_0x1c0080;
    goto label_0x1c00e4;
    r9 = hook_or_fn_0x1ba994(arg2, @"giftId");
    if (!r9) goto label_0x1c00a4;
    goto label_0x1c00e4;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg3, r10);
    if (!(r11 & 1)) goto label_0x1c00d8;
    r12 = DYMsg(arg3, @selector(objectForKeyedSubscript:), @"gift_id");
    goto label_0x1c00e4;

label_0x1c00d8: ;

label_0x1c00e4: ;
    r13 = hook_or_fn_0x1badf0(0);
    if (!0) goto label_0x1c00f8;

label_0x1c00f8: ;
    if (r8) goto label_0x1c0100;
    r14 = hook_or_fn_0x1ba994(arg2, @"count");
    if (r14) goto label_0x1c0144;
    r15 = hook_or_fn_0x1ba994(arg2, @"groupCount");

label_0x1c0144: ;
    r16 = hook_or_fn_0x1badf0(r15);
    if (r14) goto label_0x1c0158;
    r17 = hook_or_fn_0x1ba994(arg2, @"toUser");
    r18 = hook_or_fn_0x1b9be8(r7, r13, ((r16 > 1) ? r16 : (0 + 1)), r17);
    return arg1;

label_0x1bffe8: ;
label_0x1c0050: ;
label_0x1c0054: ;
label_0x1c0080: ;
label_0x1c00a4: ;
label_0x1c0100: ;
label_0x1c0158: ;
label_0x1c0190: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DAILiveRareGiftOverlayCell

@implementation DAILiveRareGiftOverlayCell

// [0x1bd004..0x1bd280]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAILiveRareGiftOverlayCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x1bd274;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(objc_getClass("UIView"), @selector(new));
    r8 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r9 = DYMsg(r8, @selector(colorWithAlphaComponent:), r4);
    r10 = DYMsg(r7, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(r1, @selector(setSelectedBackgroundView:), r7);
    r12 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_titleLabel = r12;
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r7, reuseIdentifier);
    r14 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(setFont:), r13);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r16 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(setTextColor:), r15);
    r17 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_titleLabel, @selector(setLineBreakMode:), 4);
    r18 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_subLabel = r18;
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 4, reuseIdentifier);
    r20 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(setFont:), r19);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r22 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(setTextColor:), r21);
    r23 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_subLabel, @selector(setLineBreakMode:), 4);
    r24 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel = r24;
    r25 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 4, reuseIdentifier);
    r26 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setFont:), r25);
    r27 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setTextAlignment:), 1);
    r28 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerRadius:), 9);
    r30 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setClipsToBounds:), 1);
    r31 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r32 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setTextColor:), r31);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r34 = DYMsg(r33, @selector(colorWithAlphaComponent:), r31);
    r35 = DYMsg(((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel, @selector(setBackgroundColor:), r34);
    r36 = DYMsg(r1, @selector(contentView));
    r37 = DYMsg(r36, @selector(addSubview:), ((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_titleLabel);
    r38 = DYMsg(r1, @selector(contentView));
    r39 = DYMsg(r38, @selector(addSubview:), ((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_subLabel);
    r40 = DYMsg(r1, @selector(contentView));
    r41 = DYMsg(r40, @selector(addSubview:), ((DAILiveRareGiftOverlayCell *)(id)DYVal(r1))->_pillLabel);

label_0x1bd274: ;
    return r1;
}

// [0x1bd280..0x1bd3b8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v2;
    double d2 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAILiveRareGiftOverlayCell")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(contentView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self, @selector(pillLabel));
    r5 = DYMsg(r4, @selector(sizeThatFits:), v2);
    r6 = DYMsg(self, @selector(pillLabel));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake((d8 + -14), 18, d2, 20));
    r8 = DYMsg(self, @selector(pillLabel));
    r9 = DYMsg(r8, @selector(frame));
    r10 = DYCallSDK(CGRectGetMinX, r9, @selector(layoutSubviews));
    r11 = DYMsg(self, @selector(titleLabel));
    r12 = DYMsg(r11, @selector(setFrame:), CGRectMake(14, 10, d2, 20));
    r13 = DYMsg(self, @selector(subLabel));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(14, 32, d2, 16));
    return;
}

// [0x1bd3b8..0x1bd51c]
- (void)bindItem:(id)bindItem {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    r1 = DYMsg(bindItem, @selector(objectForKeyedSubscript:), @"name");
    r2 = DYMsg(self, @selector(titleLabel));
    r3 = DYMsg(r2, @selector(setText:), ((r1 == 0) ? DYVal(@"稀有礼物" ) : DYVal(r1)));
    r4 = DYMsg(bindItem, @selector(objectForKeyedSubscript:), @"giftId");
    r5 = DYMsg(bindItem, @selector(objectForKeyedSubscript:), @"time");
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"ID: %@ · %@ · 点按重放");
    r7 = DYMsg(self, @selector(subLabel));
    r8 = DYMsg(r7, @selector(setText:), r6);
    r9 = DYMsg(bindItem, @selector(objectForKeyedSubscript:), @"diamonds");
    r10 = DYMsg(r9, @selector(longLongValue));
    r11 = hook_or_fn_0x1bd5f0(r10, v30, @"diamonds");
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 钻");
    r13 = DYMsg(self, @selector(pillLabel));
    r14 = DYMsg(r13, @selector(setText:), r12);
    return;
}

// [0x1bd51c..0x1bd528]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x1bd528..0x1bd554]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x1bd554..0x1bd560]
- (id)subLabel {
    return self->_subLabel;
}

// [0x1bd560..0x1bd58c]
- (void)setSubLabel:(id)subLabel {
    self->_subLabel = subLabel;
    return;
}

// [0x1bd58c..0x1bd598]
- (id)pillLabel {
    return self->_pillLabel;
}

// [0x1bd598..0x1bd5c4]
- (void)setPillLabel:(id)pillLabel {
    self->_pillLabel = pillLabel;
    return;
}


@end
