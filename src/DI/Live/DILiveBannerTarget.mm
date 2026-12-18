// ============================================================================
//  DILiveBannerTarget.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveBannerTarget : NSObject
//  Layout    : Binary Class @ 0x8836a8 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 3 methods, 178 helper/hook funcs
//  Pref Keys : DYInsCommentExactTime, DYInsDisableAwemeViewRecord, DYInsDisableProfileVisitRec, DYInsExtraLiveViewerCount, DYInsExtra_AutoSparkAutoCheckOnLaunch, DYInsExtra_AutoSparkEnabled, DYInsExtra_AutoSparkHideAllToast, DYInsExtra_AutoSparkShowAllDone (+31 more)
//  Class Refs: AFDPlayerAndInteractionService, AWECommentSwiftBizUI.CommentInteractionBaseLabel, AWEDateTimeFormatter, AWEIMMessageBaseViewController, AWELiveFlowAlertView, AWENetworkService, AWEPOILivePurchaseAtmosphereView, AWEProfileRecordHelper (+77 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1d47c8..0x1d49cc] // GlobalBlock struct @ 0x740f58 | Refs: DAIConfig, DAIInsDialogAction, DAITheme, NSMutableArray
DYVal __global_block_invoke_0x1d47c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x40, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(@[@(0x801300), @(9007199261256542), @(0x801330), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r3) goto label_0x1d4900;

label_0x1d4854: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1d486c;
    r4 = DYCallSDK(objc_enumerationMutation, @[@(0x801300), @(9007199261256542), @(0x801330), @(9007199261256542)]);

label_0x1d486c: ;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"Lv.%@");
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r5, 1, &local_0x40);
    r7 = DYMsg(r2, @selector(addObject:), r6);
    if ((0 + 1) < r3) goto label_0x1d4858;
    r8 = DYMsg(@[@(0x801300), @(9007199261256542), @(0x801330), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r8) goto label_0x1d4854;

label_0x1d4900: ;
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义等级 (1 ~ 75)…", 0, &local_0x10);
    r10 = DYMsg(r2, @selector(addObject:), r9);
    r11 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r12 = DYMsg(r2, @selector(addObject:), r11);
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg2, @"crown", @"设置财富等级", @"仅本地礼物栏显示（1 ~ 75）", r2);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1d49c8;
    return r2;

label_0x1d49c8: ;

label_0x1d4858: ;
    return (DYVal)DYVal();
}

// [0x1d49cc..0x1d49f0]
DYVal hook_or_fn_0x1d49cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x28], @selector(integerValue));
    r2 = DYMsg(arg0[0x20], @selector(setLiveLocalWealthLevel:), r1);
    return hook_or_fn_0x4b5278(r2, arg1, r1, arg3);
}

// [0x1d49f0..0x1d4a78]
DYVal hook_or_fn_0x1d49f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v20;
    r1 = DYMsg(arg0, @selector(liveLocalWealthLevel));
    r2 = hook_or_fn_0x4c3af8(v20, @"财富等级", 1, 75);
    return arg0[0x28];
}

// [0x1d4a78..0x1d4a8c]
DYVal hook_or_fn_0x1d4a78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(setLiveLocalWealthLevel:), arg1);
    return hook_or_fn_0x4b5278(r1, arg1, arg1, arg3);
}

// [0x1d4a8c..0x1d4ae0] // GlobalBlock struct @ 0x740ef8 | Keys: DYInsExtra_LiveGiftWealthEnabled
DYVal __global_block_invoke_0x1d4a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsExtra_LiveGiftWealthEnabled", @"自定义财富等级", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d4ae0, 0, arg3);
    return r1;
}

// [0x1d4ae0..0x1d4ae4] // GlobalBlock struct @ 0x740f18
DYVal __global_block_invoke_0x1d4ae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x1d4ae4..0x1d4b40] // GlobalBlock struct @ 0x740e98 | Keys: DYInsExtra_LiveGiftDiamond
DYVal __global_block_invoke_0x1d4ae4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_LiveGiftDiamond", @"本地虚拟钻石余额", @"", __global_block_0x1d4b4c);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d4b40, @"", __global_block_0x1d4b4c);
    return r1;
}

// [0x1d4b40..0x1d4b4c] // GlobalBlock struct @ 0x740ed8 | Refs: DAILiveLocalGift
DYVal __global_block_invoke_0x1d4b40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAILiveLocalGift"), @selector(diamondBalanceText));
}

// [0x1d4b4c..0x1d4cd8] // GlobalBlock struct @ 0x740eb8 | Refs: DAIConfig, DAIInsDialogAction, DAITheme, NSMutableArray
DYVal __global_block_invoke_0x1d4b4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30, local_0x58;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"+100 万钻", 0, &local_0x58);
    r4 = DYMsg(r2, @selector(addObject:), r3);
    r5 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"设为 999 万钻", 1, &local_0x30);
    r6 = DYMsg(r2, @selector(addObject:), r5);
    r7 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义输入数值…", 1, &local_0x0);
    r8 = DYMsg(r2, @selector(addObject:), r7);
    r9 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r10 = DYMsg(r2, @selector(addObject:), r9);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg2, @"suit.diamond", @"设置本地虚拟钻石", @"仅本机显示，零扣真钻", r2);
    return r2;
}

// [0x1d4cd8..0x1d4d10] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x1d4cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(liveLocalDiamondCurrent));
    r2 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondCurrent:), ((((r1 < 0x3b8b87bf) ? DYVal(r1 ) : DYVal(0x3b8b87bf)) + 0xf4000) + 0x240));
    r3 = DYMsg(arg0[0x20], @selector(liveLocalDiamondConfigured));
    r4 = DYMsg(arg0[0x20], @selector(liveLocalDiamondCurrent));
    r5 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondConfigured:), ((r3 > r4) ? DYVal(r3 ) : DYVal(r4)));
    r6 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    return hook_or_fn_0x4b5278(r6, arg1, ((r3 > r4) ? DYVal(r3 ) : DYVal(r4)), arg3);
}

// [0x1d4d10..0x1d4d34] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x1d4d10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondConfigured:), 0x98967f);
    r2 = DYMsg(arg0[0x20], @selector(setLiveLocalDiamondCurrent:), 0x98967f);
    r3 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    return hook_or_fn_0x4b5278(r3, arg1, 0x98967f, arg3);
}

// [0x1d4d34..0x1d4e18] // Refs: UIAlertAction, UIAlertController
DYVal hook_or_fn_0x1d4d34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"自定义本地钻石数", @"范围 0 ~ 999,999,999", 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x38);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"确定", 0, &local_0x8);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(arg0[0x28], @selector(presentViewController:animated:completion:), r1, 1, 0);
    return r1;
}

// [0x1d4e18..0x1d4e78] // Refs: NSString
DYVal hook_or_fn_0x1d4e18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(setKeyboardType:), 4);
    r2 = DYMsg(arg0[0x20], @selector(liveLocalDiamondCurrent));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lld");
    r4 = DYMsg(arg1, @selector(setText:), r3);
    return r3;
}

// [0x1d4e78..0x1d4ef4] // Refs: DAILiveLocalGift
DYVal hook_or_fn_0x1d4e78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0[0x20], @selector(textFields));
    r2 = DYMsg(r1, @selector(firstObject));
    r3 = DYMsg(r2, @selector(text));
    r4 = DYMsg(r3, @selector(longLongValue));
    r5 = DYMsg(arg0[0x28], @selector(setLiveLocalDiamondConfigured:), r4);
    r6 = DYMsg(arg0[0x28], @selector(setLiveLocalDiamondCurrent:), r4);
    r7 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    return hook_or_fn_0x4b5278(r7, arg1, r4, arg3);
}

// [0x1d4ef4..0x1d4f4c] // GlobalBlock struct @ 0x740e18 | Keys: DYInsExtra_LiveGiftEnabled
DYVal __global_block_invoke_0x1d4ef4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c33a4(@"DYInsExtra_LiveGiftEnabled", @"开启本地刷礼物", __global_block_0x1d4f88, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d4f4c, __global_block_0x1d4f88, arg3);
    return r1;
}

// [0x1d4f4c..0x1d4f88] // GlobalBlock struct @ 0x740e78 | Refs: DAIConfig, DAILiveLocalGift
DYVal __global_block_invoke_0x1d4f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveLocalGiftEnabled));
    if (!r2) goto label_0x1d4f80;
    r3 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(installIfEnabled));

label_0x1d4f80: ;
    return hook_or_fn_0x4b5278();
}

// [0x1d4f88..0x1d4fe8] // GlobalBlock struct @ 0x740e58 | Refs: DAILiveLocalGift
DYVal __global_block_invoke_0x1d4f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(presentComplianceGateFromViewController:onAccepted:), arg1, &local_0x8);
    return arg2;
}

// [0x1d4fe8..0x1d4fec]
DYVal hook_or_fn_0x1d4fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);
}

// [0x1d4fec..0x1d5040] // GlobalBlock struct @ 0x740dd8 | Keys: DYInsExtraLiveViewerCount
DYVal __global_block_invoke_0x1d4fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsExtraLiveViewerCount", @"直播间实时人数", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d5040, 0, arg3);
    return r1;
}

// [0x1d5040..0x1d5084] // GlobalBlock struct @ 0x740df8 | Refs: DAIConfig, DAIConfirmGuard
DYVal __global_block_invoke_0x1d5040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(liveRealtimeViewerCountEnabled));
    if (!r2) goto label_0x1d507c;
    return DYMsg(objc_getClass("DAIConfirmGuard"), @selector(installIfNeeded));

label_0x1d507c: ;
    return v0;
}

// [0x1d5084..0x1d50e0] // GlobalBlock struct @ 0x740d78 | Keys: DYInsExtra_RecallArchive
DYVal __global_block_invoke_0x1d5084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_RecallArchive", @"查看撤回记录", @"", __global_block_0x1d5120);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d50e0, @"", __global_block_0x1d5120);
    return r1;
}

// [0x1d50e0..0x1d5120] // GlobalBlock struct @ 0x740db8 | Refs: DAIRecallGuard, NSString
DYVal __global_block_invoke_0x1d50e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIRecallGuard"), @selector(archivedRecallCount));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 条");
    return r2;
}

// [0x1d5120..0x1d515c] // GlobalBlock struct @ 0x740d98 | Refs: DAIRecallGuard
DYVal __global_block_invoke_0x1d5120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3812a4(arg2, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d514c;
    r2 = DYMsg(objc_getClass("DAIRecallGuard"), @selector(presentRecallArchiveFromViewController:), arg2);
    goto label_0x1d5150;
    r3 = hook_or_fn_0x1d4464(arg2, @"请先完成授权", @"请先在「授权与数据 → 插件授权状态」完成授权。", arg3);

label_0x1d5150: ;
    return arg2;

label_0x1d514c: ;
    return (DYVal)DYVal();
}

// [0x1d515c..0x1d5170] // GlobalBlock struct @ 0x740d58 | Keys: DYInsExtra_RecallShowToast
DYVal __global_block_invoke_0x1d515c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_RecallShowToast", @"撤回时顶部提示", 0, arg3);
}

// [0x1d5170..0x1d51c4] // GlobalBlock struct @ 0x740d18 | Keys: DYInsExtra_RecallGuardEnabled
DYVal __global_block_invoke_0x1d5170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsExtra_RecallGuardEnabled", @"开启私信防撤回", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d51c4, 0, arg3);
    return r1;
}

// [0x1d51c4..0x1d5200] // GlobalBlock struct @ 0x740d38 | Refs: DAIConfig, DAIRecallGuard
DYVal __global_block_invoke_0x1d51c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(recallGuardEnabled));
    if (!r2) goto label_0x1d51f8;
    r3 = DYMsg(objc_getClass("DAIRecallGuard"), @selector(installIfEnabled));

label_0x1d51f8: ;
    return hook_or_fn_0x4b5278();
}

// [0x1d5200..0x1d5214] // GlobalBlock struct @ 0x740cf8 | Keys: DYInsExtra_AutoSparkHideAllToast
DYVal __global_block_invoke_0x1d5200(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_AutoSparkHideAllToast", @"屏蔽全部续火花提示", 0, arg3);
}

// [0x1d5214..0x1d5228] // GlobalBlock struct @ 0x740cd8 | Keys: DYInsExtra_AutoSparkAutoCheckOnLaunch
DYVal __global_block_invoke_0x1d5214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_AutoSparkAutoCheckOnLaunch", @"启动时自动自检续火花", 0, arg3);
}

// [0x1d5228..0x1d523c] // GlobalBlock struct @ 0x740cb8 | Keys: DYInsExtra_AutoSparkShowAllDone
DYVal __global_block_invoke_0x1d5228(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_AutoSparkShowAllDone", @"今日全部发完提示", 0, arg3);
}

// [0x1d523c..0x1d5250] // GlobalBlock struct @ 0x740c98 | Keys: DYInsExtra_AutoSparkShowToast
DYVal __global_block_invoke_0x1d523c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsExtra_AutoSparkShowToast", @"发送时顶部提示", 0, arg3);
}

// [0x1d5250..0x1d52ac] // GlobalBlock struct @ 0x740c18 | Keys: DYInsExtra_SparkTimeWindow
DYVal __global_block_invoke_0x1d5250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_SparkTimeWindow", @"允许自动发送时段", @"", __global_block_0x1d52b8);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d52ac, @"", __global_block_0x1d52b8);
    return r1;
}

// [0x1d52ac..0x1d52b8] // GlobalBlock struct @ 0x740c78 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d52ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(windowDisplayText));
}

// [0x1d52b8..0x1d52cc] // GlobalBlock struct @ 0x740c38 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d52b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(presentTimeWindowPickerFromViewController:onChanged:), arg2, __global_block_0x1d52cc);
}

// [0x1d52cc..0x1d52d0] // GlobalBlock struct @ 0x740c58
DYVal __global_block_invoke_0x1d52cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x1d52d0..0x1d532c] // GlobalBlock struct @ 0x740bb8 | Keys: DYInsExtra_SparkProgress
DYVal __global_block_invoke_0x1d52d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_SparkProgress", @"今日发送进度", @"", __global_block_0x1d5338);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d532c, @"", __global_block_0x1d5338);
    return r1;
}

// [0x1d532c..0x1d5338] // GlobalBlock struct @ 0x740bf8 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d532c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(todayProgressBrief));
}

// [0x1d5338..0x1d5344] // GlobalBlock struct @ 0x740bd8 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d5338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(presentTodayStatusFromViewController:), arg2);
}

// [0x1d5344..0x1d53a0] // GlobalBlock struct @ 0x740b38 | Keys: DYInsExtra_SparkMessage
DYVal __global_block_invoke_0x1d5344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_SparkMessage", @"火花消息内容", @"", __global_block_0x1d53dc);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d53a0, @"", __global_block_0x1d53dc);
    return r1;
}

// [0x1d53a0..0x1d53dc] // GlobalBlock struct @ 0x740b98 | Refs: DAIConfig
DYVal __global_block_invoke_0x1d53a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(autoSparkMessageText));
    return r2;
}

// [0x1d53dc..0x1d53f0] // GlobalBlock struct @ 0x740b58 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d53dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(presentMessagePickerFromViewController:onChanged:), arg2, __global_block_0x1d53f0);
}

// [0x1d53f0..0x1d53f4] // GlobalBlock struct @ 0x740b78
DYVal __global_block_invoke_0x1d53f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x1d53f4..0x1d5450] // GlobalBlock struct @ 0x740ad8 | Keys: DYInsExtra_SparkTargets
DYVal __global_block_invoke_0x1d53f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_SparkTargets", @"发送对象（互关好友）", @"", __global_block_0x1d545c);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d5450, @"", __global_block_0x1d545c);
    return r1;
}

// [0x1d5450..0x1d545c] // GlobalBlock struct @ 0x740b18 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d5450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(objc_getClass("DAIAutoSpark"), @selector(targetsBrief));
}

// [0x1d545c..0x1d5534] // GlobalBlock struct @ 0x740af8 | Refs: DAIAutoSpark, DAITheme, UINavigationController
DYVal __global_block_invoke_0x1d545c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v9;
    r1 = DYMsg(objc_getClass("DAIAutoSpark"), @selector(createTargetsViewController));
    if (!arg2) goto label_0x1d551c;
    if (!r1) goto label_0x1d551c;
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1d54d0;
    r3 = DYMsg(arg2, @selector(navigationController));
    if (!r3) goto label_0x1d5500;
    r4 = DYMsg(arg2, @selector(navigationController));
    r5 = DYMsg(r4, @selector(pushViewController:animated:), r1, 1);
    goto label_0x1d5518;
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg2, @"lock.shield", @"请先完成授权", @"请先点击顶部 DYins 图标或开启任意开关完成免费关注授权后再使用此功能。", @"知道了", 0, @selector(iconOnlyMode), v9);
    goto label_0x1d551c;

label_0x1d5500: ;
    r7 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r8 = DYMsg(r7, @selector(setModalPresentationStyle:), 1);
    r9 = DYMsg(arg2, @selector(presentViewController:animated:completion:), r7, 1, 0);
    return arg2;

label_0x1d54d0: ;
label_0x1d5518: ;
label_0x1d551c: ;
    return (DYVal)DYVal();
}

// [0x1d5534..0x1d5590] // GlobalBlock struct @ 0x740a78 | Keys: DYInsExtra_SparkMyUID
DYVal __global_block_invoke_0x1d5534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsExtra_SparkMyUID", @"当前账号 ID", @"", __global_block_0x1d55d4);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x1d5590, @"", __global_block_0x1d55d4);
    return r1;
}

// [0x1d5590..0x1d55d4] // GlobalBlock struct @ 0x740ab8 | Refs: DAIAutoSpark
DYVal __global_block_invoke_0x1d5590(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DAIAutoSpark"), @selector(currentMyUID));
    r2 = DYMsg(r1, @selector(length));
    return ((r2 == 0) ? DYVal(@"未检测" ) : DYVal(r1));
}

// [0x1d55d4..0x1d565c] // GlobalBlock struct @ 0x740a98 | Refs: DAIAutoSpark, UIPasteboard
DYVal __global_block_invoke_0x1d55d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DAIAutoSpark"), @selector(currentMyUID));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x1d5630;
    r3 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r4 = DYMsg(r3, @selector(setString:), r1);
    goto label_0x1d5644;

label_0x1d5630: ;

label_0x1d5644: ;
    r5 = hook_or_fn_0x1d4464();
    r6 = hook_or_fn_0x4b5278(r5);
    return arg2;
}

// [0x1d565c..0x1d56b0] // GlobalBlock struct @ 0x740a38 | Keys: DYInsExtra_AutoSparkEnabled
DYVal __global_block_invoke_0x1d565c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsExtra_AutoSparkEnabled", @"启用自动续火花", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d56b0, 0, arg3);
    return r1;
}

// [0x1d56b0..0x1d56f4] // GlobalBlock struct @ 0x740a58 | Refs: DAIAutoSpark, DAIConfig
DYVal __global_block_invoke_0x1d56b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(autoSparkEnabled));
    if (!r2) goto label_0x1d56ec;
    r3 = DYMsg(objc_getClass("DAIAutoSpark"), @selector(checkAndSendNowForce:), 1);

label_0x1d56ec: ;
    return hook_or_fn_0x4b5278();
}

// [0x1d5758..0x1d577c]
DYVal hook_or_fn_0x1d5758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88d7d0 = r1;
    return g_data_0x88d7d0;
}

// [0x1d57ec..0x1d58bc] // Refs: UIView
DYVal hook_or_fn_0x1d57ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    DYVal v0, v4;
    r1 = DYMsg(g_data_0x88d798, @selector(invalidate));
    g_data_0x88d798 = 0;
    g_data_0x88d7f8 = 0;
    if (!arg0) goto label_0x1d5838;
    if (g_data_0x88d7c0 != 1) goto label_0x1d5838;
    g_data_0x88be1b = 1;

label_0x1d5838: ;
    g_data_0x88d7c0 = 0;
    if (!g_data_0x88d7a8) goto label_0x1d58b4;
    g_data_0x88d7a8 = 0;
    g_data_0x88d7b0 = 0;
    g_data_0x88d7b8 = 0;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);

label_0x1d58b4: ;
    return v0;
}

// [0x1d58bc..0x1d58f0]
DYVal hook_or_fn_0x1d58bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return r1;
}

// [0x1d58f0..0x1d59f8] // Keys: DYInsLiveSleepTimerMinutes | Refs: NSTimer, NSUserDefaults
DYVal hook_or_fn_0x1d58f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v4;
    double d0 = 0.0, d1 = 0.0;
    r1 = DYMsg(g_data_0x88d7a0, @selector(invalidate));
    g_data_0x88d7a0 = 0;
    if (arg0[0x20] <= 0) goto label_0x1d59a4;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setInteger:forKey:), arg0[0x20], @"DYInsLiveSleepTimerMinutes");
    r4 = DYCallSDK(CACurrentMediaTime, r2, arg1, arg0[0x20], @"DYInsLiveSleepTimerMinutes");
    g_data_0x88d7c8 = (d0 + d1);
    r5 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, __global_block_0x1d59f8, v4);
    g_data_0x88d7a0 = r5;
    return g_data_0x88d7a0;

label_0x1d59a4: ;
    g_data_0x88d7c8 = 0;
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(setInteger:forKey:), 0, @"DYInsLiveSleepTimerMinutes");
    if (g_data_0x88d7c0 != 2) goto label_0x1d59f0;
    return hook_or_fn_0x1d57ec(0, 0, @"DYInsLiveSleepTimerMinutes");

label_0x1d59f0: ;
    return v0;
}

// [0x1d59f8..0x1d5a80] // GlobalBlock struct @ 0x741358 | Keys: DYInsLiveSleepTimerMinutes | Refs: NSUserDefaults
DYVal __global_block_invoke_0x1d59f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1d5a80(arg0, arg1, arg2, arg3);
    if (r1 <= 0) goto label_0x1d5a28;
    if (r1 != 10) goto label_0x1d5a70;
    return r1;

label_0x1d5a28: ;
    r2 = DYMsg(g_data_0x88d7a0, @selector(invalidate));
    g_data_0x88d7a0 = 0;
    g_data_0x88d7c8 = 0;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(setInteger:forKey:), 0, @"DYInsLiveSleepTimerMinutes");
    return hook_or_fn_0x1d5ac4(r3, 0, @"DYInsLiveSleepTimerMinutes");

label_0x1d5a70: ;
    return hook_or_fn_0x1d5adc(2);
}

// [0x1d5a80..0x1d5ac4]
DYVal hook_or_fn_0x1d5a80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    double d8 = 0.0;
    if (d8 <= 0.0) goto label_0x1d5ab4;
    r1 = DYCallSDK(CACurrentMediaTime, arg0, arg1, arg2, arg3);
    goto label_0x1d5ab8;

label_0x1d5ab4: ;

label_0x1d5ab8: ;
    return v0;
}

// [0x1d5ac4..0x1d5adc]
DYVal hook_or_fn_0x1d5ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1d61fc, arg2, arg3);
}

// [0x1d5adc..0x1d5b1c]
DYVal hook_or_fn_0x1d5adc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return r1;
}

// [0x1d5b1c..0x1d6118] // Refs: DAIVideoExtractor, DILiveBannerTarget, NSTimer, UIApplication
DYVal hook_or_fn_0x1d5b1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x30, local_0x8;
    DYVal v2, v3, v30, v4, v5, v6, v7;
    double d10 = 0.0, d2 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!g_data_0x88d798) goto label_0x1d5b58;
    if (g_data_0x88d7c0 == arg0[0x20]) goto label_0x1d6100;
    r1 = hook_or_fn_0x1d57ec(0, v30, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(setIdleTimerDisabled:), 0);
    g_data_0x88d7f8 = ((arg0[0x28] > 3) ? DYVal(arg0[0x28] ) : DYVal(3));
    g_data_0x88d7c0 = arg0[0x20];
    r4 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r4) goto label_0x1d60cc;
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5, v30, 0, arg3);
    r7 = DYMsg(r4, @selector(safeAreaInsets));
    r8 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 - d9) * 0.5), 0.5, d2, 44));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, arg3, v4, v5);
    r10 = DYMsg(r8, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(r8, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 22);
    r13 = DYMsg(r8, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r15 = DYMsg(r8, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderWidth:), 0.7);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), arg3);
    r18 = DYMsg(r17, @selector(CGColor));
    r19 = DYMsg(r8, @selector(layer));
    r20 = DYMsg(r19, @selector(setBorderColor:), r18);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r22 = DYMsg(r21, @selector(CGColor));
    r23 = DYMsg(r8, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowColor:), r22);
    r25 = DYMsg(r8, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowOpacity:), r22);
    r27 = DYMsg(r8, @selector(layer));
    r28 = DYMsg(r27, @selector(setShadowRadius:), r22);
    r29 = DYMsg(r8, @selector(layer));
    r30 = DYMsg(r29, @selector(setShadowOffset:), r22);
    r31 = DYMsg(r8, @selector(layer));
    r32 = DYMsg(r31, @selector(setZPosition:), r22);
    r33 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(((d9 + -8) + -52), 8, 52, 28));
    r35 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, arg3);
    r36 = DYMsg(r33, @selector(setBackgroundColor:), r35);
    r37 = DYMsg(r33, @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerRadius:), 14);
    r39 = DYMsg(r33, @selector(setTitle:forState:), @"取消", 0);
    r40 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r41 = DYMsg(r33, @selector(setTitleColor:forState:), r40, 0);
    r42 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r40, 0);
    r43 = DYMsg(r33, @selector(titleLabel));
    r44 = DYMsg(r43, @selector(setFont:), r42);
    r45 = DYMsg(objc_getClass("DILiveBannerTarget"), @selector(shared));
    r46 = DYMsg(r33, @selector(addTarget:action:forControlEvents:), r45, @selector(handleCancelTap), 64);
    r47 = DYMsg(r8, @selector(addSubview:), r33);
    if (arg0[0x20] != 2) goto label_0x1d5fc8;
    r48 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r49 = DYMsg(r48, @selector(setFrame:), CGRectMake((((d9 + -8) + -58) + -56), 8, 56, 28));
    r50 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, @selector(handleCancelTap), 64, v5);
    r51 = DYMsg(r48, @selector(setBackgroundColor:), r50);
    r52 = DYMsg(r48, @selector(layer));
    r53 = DYMsg(r52, @selector(setCornerRadius:), 14);
    r54 = DYMsg(r48, @selector(setTitle:forState:), @"+15分", 0);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r56 = DYMsg(r48, @selector(setTitleColor:forState:), r55, 0);
    r57 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r55, 0);
    r58 = DYMsg(r48, @selector(titleLabel));
    r59 = DYMsg(r58, @selector(setFont:), r57);
    r60 = DYMsg(objc_getClass("DILiveBannerTarget"), @selector(shared));
    r61 = DYMsg(r48, @selector(addTarget:action:forControlEvents:), r60, @selector(handleExtendTap), 64);
    r62 = DYMsg(r8, @selector(addSubview:), r48);
    g_data_0x88d7b8 = r48;

label_0x1d5fc8: ;
    r63 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 0.0, (d10 + -16), 44));
    r64 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v2, v3);
    r65 = DYMsg(r63, @selector(setFont:), r64);
    r66 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r67 = DYMsg(r63, @selector(setTextColor:), r66);
    r68 = DYMsg(r63, @selector(setLineBreakMode:), 4);
    r69 = DYMsg(r8, @selector(addSubview:), r63);
    g_data_0x88d7b0 = r63;
    g_data_0x88d7a8 = r8;
    r70 = hook_or_fn_0x1d6118(g_data_0x88d7a8, r63);
    r71 = DYMsg(r8, @selector(setAlpha:), 0.0);
    r72 = DYCallSDK(CGAffineTransformMakeTranslation, r71, r63);
    r73 = DYMsg(r8, @selector(setTransform:), &local_0x30);
    r74 = DYMsg(r4, @selector(addSubview:), r8);
    r75 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);

label_0x1d60cc: ;
    r76 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, __global_block_0x1d61b4, v4);
    g_data_0x88d798 = r76;

label_0x1d6100: ;
    return v30;

label_0x1d5b58: ;
    return (DYVal)DYVal();
}

// [0x1d6118..0x1d6190] // Refs: NSString
DYVal hook_or_fn_0x1d6118(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!g_data_0x88d7b0) goto label_0x1d618c;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), ((g_data_0x88d7c0 == 1) ? DYVal(@"直播已结束 · %lds 后退出软件" ) : DYVal(@"直播定时到点 · %lds 后关闭")));
    r2 = DYMsg(g_data_0x88d7b0, @selector(setText:), r1);
    return r1;

label_0x1d618c: ;
    return v0;
}

// [0x1d6190..0x1d61b4]
DYVal hook_or_fn_0x1d6190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x1d61b4..0x1d61fc] // GlobalBlock struct @ 0x741418
DYVal __global_block_invoke_0x1d61b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal cond;
    g_data_0x88d7f8 = (g_data_0x88d7f8 - 1);
    if (cond > 0) goto label_0x1d61f8;
    r1 = DYMsg(g_data_0x88d798, @selector(invalidate));
    g_data_0x88d798 = 0;
    return hook_or_fn_0x1d5ac4(g_data_0x88d798, arg1, arg2, arg3);

label_0x1d61f8: ;
    return hook_or_fn_0x1d6118();
}

// [0x1d61fc..0x1d6258] // GlobalBlock struct @ 0x7413f8 | Refs: NSUserDefaults, UIApplication
DYVal __global_block_invoke_0x1d61fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(setIdleTimerDisabled:), 0);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYCallSDK(exit, 0, v30, 0, arg3);
    return (DYVal)DYVal();
}

// [0x1d6258..0x1d6284]
DYVal hook_or_fn_0x1d6258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x1d6284..0x1d6288]
DYVal hook_or_fn_0x1d6284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x1d632c..0x1d63a4] // Refs: NSTimer
DYVal hook_or_fn_0x1d632c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4;
    r1 = (g_data_0x88d7e8)(arg0, arg1, arg2, arg3);
    g_data_0x88be1b = 256;
    if (!g_data_0x88d790) goto label_0x1d6368;
    return r1;

label_0x1d6368: ;
    r2 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, __global_block_0x1d6b68, v4);
    g_data_0x88d790 = r2;
    return g_data_0x88d790;
}

// [0x1d63a4..0x1d63d0]
DYVal hook_or_fn_0x1d63a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d7f0)(arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_time, 0, 0x2faf0800, arg2, arg3);
    return DYCallSDK(dispatch_after, r2, dispatch_main_q, __global_block_0x1d6ab0, arg3);
}

// [0x1d63d0..0x1d6464] // GlobalBlock struct @ 0x7413d8 | Refs: AWESettingItemModel
DYVal __global_block_invoke_0x1d63d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"AWESettingItemModel"), @selector(new));
    r2 = DYMsg(r1, @selector(setTitle:), @"直播定时关闭软件");
    r3 = DYMsg(r1, @selector(setType:), 0);
    r4 = hook_or_fn_0x1d6464(r3, arg1, 0, arg3);
    r5 = DYMsg(r1, @selector(setDetail:), r4);
    *(v29 - 0x18) = /* weak */ r1;
    r6 = DYMsg(r1, @selector(setCellTappedBlock:), &local_0x0);
    return r1;
    r7 = __Unwind_Resume(r1, (v29 - 0x18), &local_0x0, arg3);
    return (DYVal)DYVal();
}

// [0x1d6464..0x1d64dc] // Refs: NSString
DYVal hook_or_fn_0x1d6464(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v2;
    r1 = hook_or_fn_0x1d5a80(arg0, arg1, arg2, arg3);
    if (r1 < 1) goto label_0x1d64b0;
    if (r1 >= 60) goto label_0x1d64bc;
    goto label_0x1d64c8;

label_0x1d64b0: ;
    goto label_0x1d64d4;

label_0x1d64bc: ;

label_0x1d64c8: ;
    r2 = DYMsg(v0, @selector(stringWithFormat:), v2);

label_0x1d64d4: ;
    return v0;
}

// [0x1d64dc..0x1d6790] // Refs: DAIInsDialogAction, DAITheme, DAIVideoExtractor, NSMutableArray
DYVal hook_or_fn_0x1d64dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x50, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v30, v5, v8;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(topMostViewController));
    if (!r1) goto label_0x1d675c;
    r2 = hook_or_fn_0x1d5a80(r1, v30, arg2, arg3);
    if (r2 < 1) goto label_0x1d6558;
    r3 = hook_or_fn_0x1d6464(r2, v30, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前定时：%@");
    goto label_0x1d6564;

label_0x1d6558: ;

label_0x1d6564: ;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(@[@(0x801360), @(9007199261256542), @(0x801390), @(9007199261256542), @(0x8013c0), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r6) goto label_0x1d6694;

label_0x1d65b0: ;

label_0x1d65b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1d65cc;
    r7 = DYCallSDK(objc_enumerationMutation, @[@(0x801360), @(9007199261256542), @(0x801390), @(9007199261256542), @(0x8013c0), @(9007199261256542)]);

label_0x1d65cc: ;
    r8 = DYMsg(v8[0], @selector(integerValue));
    if (!r8) goto label_0x1d660c;
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 分钟后关闭");
    goto label_0x1d6618;

label_0x1d660c: ;

label_0x1d6618: ;
    r10 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"关闭定时", 2, &local_0x50);
    r11 = DYMsg(r5, @selector(addObject:), r10);
    if ((0 + 1) < r6) goto label_0x1d65b4;
    r12 = DYMsg(@[@(0x801360), @(9007199261256542), @(0x801390), @(9007199261256542), @(0x8013c0), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r12) goto label_0x1d65b0;

label_0x1d6694: ;
    r13 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"自定义分钟数…", 0, &local_0x20);
    r14 = DYMsg(r5, @selector(addObject:), r13);
    r15 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r16 = DYMsg(r5, @selector(addObject:), r15);
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r15, @"moon", @"直播定时关闭", v5, r5);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1d6770;
    return r1;

label_0x1d6770: ;
    goto label_0x1d677c;
    goto label_0x1d677c;

label_0x1d677c: ;
    goto label_0x1d678c;
    r18 = __Unwind_Resume((&local_0x20 + 0x28));

label_0x1d675c: ;
label_0x1d678c: ;
    return (DYVal)DYVal();
}

// [0x1d6790..0x1d67cc]
DYVal hook_or_fn_0x1d6790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1d58bc(arg0[0x28], arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d6464(r1, arg1, arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setDetail:), r2);
    return hook_or_fn_0x4b5278(r2, arg1, r2, arg3);
}

// [0x1d67cc..0x1d6898] // Keys: DYInsLiveSleepTimerMinutes | Refs: NSUserDefaults
DYVal hook_or_fn_0x1d67cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsLiveSleepTimerMinutes");
    r3 = hook_or_fn_0x4c3af8(arg0[0x20], @"自定义直播定时", 1, 240);
    return (&local_0x8 + 0x20);
    r4 = __Unwind_Resume((&local_0x8 + 0x20), @"自定义直播定时", 1, 240);
    return (DYVal)DYVal();
}

// [0x1d6898..0x1d68d4]
DYVal hook_or_fn_0x1d6898(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1d58bc(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d6464(r1, arg1, arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setDetail:), r2);
    return hook_or_fn_0x4b5278(r2, arg1, r2, arg3);
}

// [0x1d68d4..0x1d692c] // GlobalBlock struct @ 0x741398 | Keys: DYInsLiveAutoExitOnEnd
DYVal __global_block_invoke_0x1d68d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsLiveAutoExitOnEnd", @"关播自动退出软件（防亮屏）", @"识别直播间主播关播结束画面后，自动解除屏幕常亮并在 5 秒倒计时后退出杀后台（顶部可随时点取消防误杀），看直播睡着不再通宵亮屏。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d692c, @"识别直播间主播关播结束画面后，自动解除屏幕常亮并在 5 秒倒计时后退出杀后台（顶部可随时点取消防误杀），看直播睡着不再通宵亮屏。", arg3);
    return r1;
}

// [0x1d692c..0x1d695c] // GlobalBlock struct @ 0x7413b8
DYVal __global_block_invoke_0x1d692c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x1d695c(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d6954;
    if (g_data_0x88d7c0 != 1) goto label_0x1d6954;
    return hook_or_fn_0x1d57ec(0, arg1, arg2, arg3);

label_0x1d6954: ;
    return v0;
}

// [0x1d695c..0x1d69a0] // Keys: DYInsLiveAutoExitOnEnd | Refs: NSUserDefaults
DYVal hook_or_fn_0x1d695c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1d6998;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsLiveAutoExitOnEnd");

label_0x1d6998: ;
    return v0;
}

// [0x1d69a0..0x1d69dc] // GlobalBlock struct @ 0x741378
DYVal __global_block_invoke_0x1d69a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1d69dc("IESLiveFinishViewController", arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d69dc("IESLiveAudienceFinishViewController", arg1, arg2, arg3);
    r3 = hook_or_fn_0x1d69dc("AWELiveFinishViewController", arg1, arg2, arg3);
    return hook_or_fn_0x1d69dc("IESLiveFinishAudienceViewController", arg1, arg2, arg3);
}

// [0x1d69dc..0x1d6a6c] // Refs: arg0
DYVal hook_or_fn_0x1d69dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    if (!DYCallSDK(objc_getClass, arg0)) goto label_0x1d6a5c;
    r1 = DYCallSDK(class_getInstanceMethod, DYCallSDK(objc_getClass, arg0), @selector(viewDidAppear:), arg2, arg3);
    if (!r1) goto label_0x1d6a5c;
    r2 = DYCallSDK(imp_implementationWithBlock, &local_0x0, @selector(viewDidAppear:), arg2, arg3);
    DYCallSDK(method_setImplementation, r1, r2, arg2, arg3);
    *(&local_0x30 + 0x18) = r1;
    r3 = __Block_object_dispose(&local_0x30, 8, arg2, arg3);

label_0x1d6a5c: ;
    return v0;
    r4 = __Block_object_dispose(&local_0x30, 8);
    r5 = __Unwind_Resume(v0, 8);
    return (DYVal)DYVal();
}

// [0x1d6a6c..0x1d6ab0]
DYVal hook_or_fn_0x1d6a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1d6a8c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x1d6a8c: ;
    r1 = hook_or_fn_0x1d695c();
    if (!r1) goto label_0x1d6aa4;
    if ((g_data_0x88be1b & 1)) goto label_0x1d6aa4;
    r2 = hook_or_fn_0x1d5adc(5, 1);

label_0x1d6aa4: ;
    return arg1;
}

// [0x1d6ab0..0x1d6b68] // GlobalBlock struct @ 0x741478 | Refs: DAIVideoExtractor
DYVal __global_block_invoke_0x1d6ab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(topMostViewController));
    if (!r1) goto label_0x1d6af0;
    r2 = DYMsg(r1, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2, arg1, arg2, arg3);
    goto label_0x1d6af8;

label_0x1d6af0: ;

label_0x1d6af8: ;
    r4 = DYMsg(@"", @selector(containsString:), @"LiveAudience");
    if ((r4 & 1)) goto label_0x1d6b58;
    r5 = DYMsg(@"", @selector(containsString:), @"IESLive");
    if ((r5 & 1)) goto label_0x1d6b58;
    r6 = DYMsg(@"", @selector(containsString:), @"LiveFinish");
    if ((r6 & 1)) goto label_0x1d6b58;
    g_data_0x88be1b = 0;
    r7 = DYMsg(g_data_0x88d790, @selector(invalidate));
    g_data_0x88d790 = 0;
    if (g_data_0x88d7c0 != 1) goto label_0x1d6b58;
    r8 = hook_or_fn_0x1d57ec(0, @"LiveFinish");
    return r1;

label_0x1d6b58: ;
    return (DYVal)DYVal();
}

// [0x1d6b68..0x1d6be0] // GlobalBlock struct @ 0x741458 | Refs: DAIVideoExtractor
DYVal __global_block_invoke_0x1d6b68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (g_data_0x88be1c != 1) goto label_0x1d6bd8;
    r1 = hook_or_fn_0x1d695c(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1d6bd8;
    if ((g_data_0x88be1b & 1)) goto label_0x1d6bd8;
    if (g_data_0x88d798) goto label_0x1d6bd8;
    r2 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r2) goto label_0x1d6bcc;
    r3 = hook_or_fn_0x1d6be0(r2, 0, arg2, arg3);
    if (!r3) goto label_0x1d6bcc;
    r4 = hook_or_fn_0x1d5adc(5, 1, arg2, arg3);

label_0x1d6bcc: ;
    return r2;

label_0x1d6bd8: ;
    return v0;
}

// [0x1d6be0..0x1d6e20] // Refs: UILabel
DYVal hook_or_fn_0x1d6be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x1d6d9c;
    if (arg1 > 9) goto label_0x1d6d9c;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x1d6d84;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x1d6d84;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, arg1, v30, arg3);
    r5 = DYMsg(r4, @selector(containsString:), @"LiveFinish");
    if ((r5 & 1)) goto label_0x1d6c7c;
    r6 = DYMsg(r4, @selector(containsString:), @"LiveEndView");
    if ((r6 & 1)) goto label_0x1d6c7c;
    r7 = DYMsg(r4, @selector(containsString:), @"LiveAudienceFinish");
    if ((r7 & 1)) goto label_0x1d6c7c;
    r8 = DYMsg(r4, @selector(containsString:), @"HTSLiveFinish");
    if (!r8) goto label_0x1d6ca4;
    r9 = DYMsg(arg0, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, arg1, @"HTSLiveFinish", arg3);
    if (d0 <= 150) goto label_0x1d6ca4;
    r11 = DYMsg(arg0, @selector(bounds));
    r12 = DYCallSDK(CGRectGetHeight, r11, arg1, @"HTSLiveFinish", arg3);
    if (d0 > 150) goto label_0x1d6d94;

label_0x1d6ca4: ;
    r13 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, arg0, r13);
    if (!(r14 & 1)) goto label_0x1d6d28;
    r15 = DYMsg(arg0, @selector(text));
    r16 = DYMsg(((r15 == 0) ? DYVal(@"" ) : DYVal(r15)), @selector(length));
    if (r16 < 4) goto label_0x1d6d20;
    r17 = DYMsg(((r15 == 0) ? DYVal(@"" ) : DYVal(r15)), @selector(length));
    if (r17 > 24) goto label_0x1d6d20;
    r18 = DYMsg(arg0, @selector(font));
    r19 = DYMsg(r18, @selector(pointSize));
    if (d8 >= 14.5) goto label_0x1d6dc0;
    r20 = DYMsg(arg0, @selector(subviews));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r21) goto label_0x1d6d78;

label_0x1d6d44: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x1d6d54;
    r22 = DYCallSDK(objc_enumerationMutation, r20);
    r23 = hook_or_fn_0x1d6be0((*DYVal(v8))[0], (arg1 + 1));
    if ((r23 & 1)) goto label_0x1d6d8c;
    if ((0 + 1) < r21) goto label_0x1d6d48;
    r24 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r24) goto label_0x1d6d44;
    goto label_0x1d6d98;

label_0x1d6d84: ;
    goto label_0x1d6d9c;

label_0x1d6d8c: ;

label_0x1d6d90: ;

label_0x1d6d94: ;
    if (stack_chk_guard != v8) goto label_0x1d6e1c;
    return 1;

label_0x1d6dc0: ;
    r25 = DYMsg(1, @selector(containsString:), @"直播已结束");
    if ((r25 & 1)) goto label_0x1d6e10;
    r26 = DYMsg(1, @selector(containsString:), @"主播已下播");
    if ((r26 & 1)) goto label_0x1d6e10;
    r27 = DYMsg(1, @selector(containsString:), @"本场直播已结束");
    if ((r27 & 1)) goto label_0x1d6e10;
    r28 = DYMsg(1, @selector(containsString:), @"直播已经结束");
    if ((r28 & 1)) goto label_0x1d6e10;
    r29 = DYMsg(1, @selector(containsString:), @"直播已关闭");
    if (!(r29 & 1)) goto label_0x1d6d20;
    goto label_0x1d6d90;

label_0x1d6e1c: ;

label_0x1d6c7c: ;
label_0x1d6d20: ;
label_0x1d6d28: ;
label_0x1d6d48: ;
label_0x1d6d54: ;
label_0x1d6d78: ;
label_0x1d6d98: ;
label_0x1d6d9c: ;
label_0x1d6e10: ;
    return (DYVal)DYVal();
}

// [0x1d6fec..0x1d718c] // Refs: NSArray, NSUserDefaults
DYVal hook_or_fn_0x1d6fec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 20);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, (v29 - 0xc8), 16);
    if (!r2) goto label_0x1d715c;

label_0x1d7108: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1d7118;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(boolForKey:), (*DYVal(v8))[0]);
    if ((r5 & 1)) goto label_0x1d7158;
    if ((0 + 1) < r2) goto label_0x1d710c;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, (v29 - 0xc8), 16);
    if (r6) goto label_0x1d7108;
    goto label_0x1d715c;

label_0x1d7158: ;
    if (stack_chk_guard != v8) goto label_0x1d7188;
    return 1;

label_0x1d7188: ;

label_0x1d710c: ;
label_0x1d7118: ;
label_0x1d715c: ;
    return (DYVal)DYVal();
}

// [0x1d718c..0x1d71b4]
DYVal hook_or_fn_0x1d718c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba78 != -1) goto label_0x1d71a0;
    return arg0;

label_0x1d71a0: ;
    return DYCallSDK(dispatch_once, 0x88ba78, __global_block_0x1d73a8);
}

// [0x1d71b4..0x1d71c8] // GlobalBlock struct @ 0x7416f8 | Keys: DYInsLiveHideCellularAlert
DYVal __global_block_invoke_0x1d71b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideCellularAlert", @"隐藏流量提醒", arg2, arg3);
}

// [0x1d71c8..0x1d720c]
DYVal hook_or_fn_0x1d71c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(arg0, arg1, 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1d720c, 0, arg3);
    return r1;
}

// [0x1d720c..0x1d722c] // GlobalBlock struct @ 0x7417c8
DYVal __global_block_invoke_0x1d720c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x1d6fec(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1d7224;
    return hook_or_fn_0x1d718c(r1, arg1, arg2, arg3);

label_0x1d7224: ;
    return v0;
}

// [0x1d722c..0x1d7240] // GlobalBlock struct @ 0x7416d8 | Keys: DYInsLiveHideGiftChallenge
DYVal __global_block_invoke_0x1d722c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideGiftChallenge", @"隐藏礼物挑战", arg2, arg3);
}

// [0x1d7240..0x1d7254] // GlobalBlock struct @ 0x7416b8 | Keys: DYInsLiveHideHotMessage
DYVal __global_block_invoke_0x1d7240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideHotMessage", @"隐藏大家在说", arg2, arg3);
}

// [0x1d7254..0x1d7268] // GlobalBlock struct @ 0x741698 | Keys: DYInsLiveHideScrollDanmaku
DYVal __global_block_invoke_0x1d7254(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideScrollDanmaku", @"隐藏滚动弹幕", arg2, arg3);
}

// [0x1d7268..0x1d727c] // GlobalBlock struct @ 0x741678 | Keys: DYInsLiveHideEnterEffect
DYVal __global_block_invoke_0x1d7268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideEnterEffect", @"隐藏进场特效", arg2, arg3);
}

// [0x1d727c..0x1d7290] // GlobalBlock struct @ 0x741658 | Keys: DYInsLiveHideLikeAnim
DYVal __global_block_invoke_0x1d727c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideLikeAnim", @"隐藏点赞动画", arg2, arg3);
}

// [0x1d7290..0x1d72a4] // GlobalBlock struct @ 0x741638 | Keys: DYInsLiveHideGoodsPromo
DYVal __global_block_invoke_0x1d7290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideGoodsPromo", @"隐藏带货推广", arg2, arg3);
}

// [0x1d72a4..0x1d72b8] // GlobalBlock struct @ 0x741618 | Keys: DYInsLiveHideKTVSong
DYVal __global_block_invoke_0x1d72a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideKTVSong", @"隐藏直播点歌", arg2, arg3);
}

// [0x1d72b8..0x1d72cc] // GlobalBlock struct @ 0x7415f8 | Keys: DYInsLiveHideRedPacket
DYVal __global_block_invoke_0x1d72b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideRedPacket", @"隐藏红包悬浮", arg2, arg3);
}

// [0x1d72cc..0x1d72e0] // GlobalBlock struct @ 0x7415d8 | Keys: DYInsLiveHideHotRank
DYVal __global_block_invoke_0x1d72cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideHotRank", @"隐藏直播热榜", arg2, arg3);
}

// [0x1d72e0..0x1d72f4] // GlobalBlock struct @ 0x7415b8 | Keys: DYInsLiveHideGiftPavilion
DYVal __global_block_invoke_0x1d72e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideGiftPavilion", @"隐藏礼物展馆", arg2, arg3);
}

// [0x1d72f4..0x1d7308] // GlobalBlock struct @ 0x741598 | Keys: DYInsLiveHideClearBtn
DYVal __global_block_invoke_0x1d72f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideClearBtn", @"隐藏退出清屏按钮", arg2, arg3);
}

// [0x1d7308..0x1d731c] // GlobalBlock struct @ 0x741578 | Keys: DYInsLiveHideMirrorBtn
DYVal __global_block_invoke_0x1d7308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideMirrorBtn", @"隐藏投屏按钮", arg2, arg3);
}

// [0x1d731c..0x1d7330] // GlobalBlock struct @ 0x741558 | Keys: DYInsLiveHideFullscreenBtn
DYVal __global_block_invoke_0x1d731c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideFullscreenBtn", @"隐藏横屏按钮", arg2, arg3);
}

// [0x1d7330..0x1d7344] // GlobalBlock struct @ 0x741538 | Keys: DYInsLiveHideCloseBtn
DYVal __global_block_invoke_0x1d7330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideCloseBtn", @"隐藏关闭按钮", arg2, arg3);
}

// [0x1d7344..0x1d7358] // GlobalBlock struct @ 0x741518 | Keys: DYInsLiveHidePlayground
DYVal __global_block_invoke_0x1d7344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHidePlayground", @"隐藏直播广场", arg2, arg3);
}

// [0x1d7358..0x1d736c] // GlobalBlock struct @ 0x7414f8 | Keys: DYInsLiveHideShareCompanion
DYVal __global_block_invoke_0x1d7358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsLiveHideShareCompanion", @"隐藏直播伴侣提示", arg2, arg3);
}

// [0x1d736c..0x1d7380] // GlobalBlock struct @ 0x7414d8 | Keys: DYInsDisableProfileVisitRec
DYVal __global_block_invoke_0x1d736c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsDisableProfileVisitRec", @"禁用访客记录上传", arg2, arg3);
}

// [0x1d7380..0x1d7394] // GlobalBlock struct @ 0x7414b8 | Keys: DYInsDisableAwemeViewRecord
DYVal __global_block_invoke_0x1d7380(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsDisableAwemeViewRecord", @"禁用作品浏览记录上传", arg2, arg3);
}

// [0x1d7394..0x1d73a8] // GlobalBlock struct @ 0x741498 | Keys: DYInsCommentExactTime
DYVal __global_block_invoke_0x1d7394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d71c8(@"DYInsCommentExactTime", @"评论显示具体时间", arg2, arg3);
}

// [0x1d73a8..0x1d7b94] // GlobalBlock struct @ 0x741718 | Refs: AFDPlayerAndInteractionService, AWEDateTimeFormatter, AWELiveFlowAlertView, AWENetworkService
DYVal __global_block_invoke_0x1d73a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    r1 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEDateTimeFormatter"), arg1, arg2, arg3);
    r2 = DYCallSDK(class_getSuperclass, r1, arg1, arg2, arg3);
    g_data_0x88d800 = r2;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r1, @selector(formattedDateForTimestamp:), &hook_or_fn_0x1d7b94, 0x88d808);
    r3 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEProfileUserDetailComponent"), r1, @selector(formattedDateForTimestamp:), &hook_or_fn_0x1d7b94);
    g_data_0x88d810 = r3;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "AWEProfileUserDetailComponent"), @selector(reportUserDetailVisitIfNeeded:), &hook_or_fn_0x1d7c70, 0x88d818);
    r4 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWEProfileRecordHelper"), DYCallSDK(objc_getClass, "AWEProfileUserDetailComponent"), @selector(reportUserDetailVisitIfNeeded:), &hook_or_fn_0x1d7c70);
    r5 = DYCallSDK(class_getSuperclass, r4, DYCallSDK(objc_getClass, "AWEProfileUserDetailComponent"), @selector(reportUserDetailVisitIfNeeded:), &hook_or_fn_0x1d7c70);
    g_data_0x88d820 = r5;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r4, @selector(postProfileRecordWithParams:), &hook_or_fn_0x1d7ca4, 0x88d828);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r4, @selector(postProfileRecordWithParams:completionBlock:), &hook_or_fn_0x1d7cd8, 0x88d830);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r4, @selector(postProfileRecordWithKey:valueDic:), &hook_or_fn_0x1d7d14, 0x88d838);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r4, @selector(postProfileRecordWithKey:valueDic:completionBlock:), &hook_or_fn_0x1d7d50, 0x88d840);
    r6 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AFDPlayerAndInteractionService"), r4, @selector(postProfileRecordWithKey:valueDic:completionBlock:), &hook_or_fn_0x1d7d50);
    g_data_0x88d848 = r6;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "AFDPlayerAndInteractionService"), @selector(statisticsVideoViewedWithID:scene:), &hook_or_fn_0x1d7da4, 0x88d850);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "AFDPlayerAndInteractionService"), @selector(statisticsVideoViewedWithID:authorID:followStatus:followerStatus:isStory:isRequestDirectly:scene:), &hook_or_fn_0x1d7de0, 0x88d858);
    r7 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "AWENetworkService"), DYCallSDK(objc_getClass, "AFDPlayerAndInteractionService"), @selector(statisticsVideoViewedWithID:authorID:followStatus:followerStatus:isStory:isRequestDirectly:scene:), &hook_or_fn_0x1d7de0);
    r8 = DYCallSDK(class_getSuperclass, r7, DYCallSDK(objc_getClass, "AFDPlayerAndInteractionService"), @selector(statisticsVideoViewedWithID:authorID:followStatus:followerStatus:isStory:isRequestDirectly:scene:), &hook_or_fn_0x1d7de0);
    g_data_0x88d860 = r8;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r7, @selector(postWithURLString:params:completion:), &hook_or_fn_0x1d7e5c, 0x88d868);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r7, @selector(getWithURLString:params:completion:), &hook_or_fn_0x1d7ecc, 0x88d870);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r7, @selector(requestWithURLString:params:method:completion:), &hook_or_fn_0x1d7f3c, 0x88d878);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r7, @selector(postWithURLString:params:headerField:completion:), &hook_or_fn_0x1d7fbc, 0x88d880);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r7, @selector(getWithURLString:params:headerField:completion:), &hook_or_fn_0x1d803c, 0x88d888);
    r9 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "TTNetworkManager"), r7, @selector(getWithURLString:params:headerField:completion:), &hook_or_fn_0x1d803c);
    g_data_0x88d890 = r9;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "TTNetworkManager"), @selector(requestForJSONWithURL:params:method:needCommonParams:headerField:requestSerializer:responseSerializer:autoResume:callback:), &hook_or_fn_0x1d80bc, 0x88d898);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "TTNetworkManager"), @selector(requestForJSONWithResponse:params:method:needCommonParams:headerField:requestSerializer:responseSerializer:autoResume:callback:), &hook_or_fn_0x1d8170, 0x88d8a0);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "TTNetworkManager"), @selector(requestForBinaryWithResponse:params:method:needCommonParams:headerField:callback:), &hook_or_fn_0x1d8224, 0x88d8a8);
    r10 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "TTHttpTask"), DYCallSDK(objc_getClass, "TTNetworkManager"), @selector(requestForBinaryWithResponse:params:method:needCommonParams:headerField:callback:), &hook_or_fn_0x1d8224);
    g_data_0x88d8b0 = r10;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "TTHttpTask"), @selector(resume), &hook_or_fn_0x1d82c0, 0x88d8b8);
    r11 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "TTHttpTaskChromium"), DYCallSDK(objc_getClass, "TTHttpTask"), @selector(resume), &hook_or_fn_0x1d82c0);
    g_data_0x88d8c0 = r11;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "TTHttpTaskChromium"), @selector(runRequestFiltersAndStart), &hook_or_fn_0x1d82f4, 0x88d8c8);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "TTHttpTaskChromium"), @selector(resume), &hook_or_fn_0x1d8328, 0x88d8d0);
    r12 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "TTConcurrentHttpTask"), DYCallSDK(objc_getClass, "TTHttpTaskChromium"), @selector(resume), &hook_or_fn_0x1d8328);
    g_data_0x88d8d8 = r12;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "TTConcurrentHttpTask"), @selector(resume), &hook_or_fn_0x1d835c, 0x88d8e0);
    r13 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "NSURLSessionTask"), DYCallSDK(objc_getClass, "TTConcurrentHttpTask"), @selector(resume), &hook_or_fn_0x1d835c);
    g_data_0x88d8e8 = r13;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "NSURLSessionTask"), @selector(resume), &hook_or_fn_0x1d8390, 0x88d8f0);
    r14 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "NSURLSession"), DYCallSDK(objc_getClass, "NSURLSessionTask"), @selector(resume), &hook_or_fn_0x1d8390);
    g_data_0x88d8f8 = r14;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "NSURLSession"), @selector(dataTaskWithURL:), &hook_or_fn_0x1d83c4, 0x88d900);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "NSURLSession"), @selector(dataTaskWithURL:completionHandler:), &hook_or_fn_0x1d840c, 0x88d908);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "NSURLSession"), @selector(dataTaskWithRequest:), &hook_or_fn_0x1d8458, 0x88d910);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "NSURLSession"), @selector(dataTaskWithRequest:completionHandler:), &hook_or_fn_0x1d84a0, 0x88d918);
    r15 = DYCallSDK(object_getClass, DYCallSDK(objc_getClass, "IESLiveFlowGuidanceFragment"), DYCallSDK(objc_getClass, "NSURLSession"), @selector(dataTaskWithRequest:completionHandler:), &hook_or_fn_0x1d84a0);
    r16 = DYCallSDK(class_getSuperclass, r15, DYCallSDK(objc_getClass, "NSURLSession"), @selector(dataTaskWithRequest:completionHandler:), &hook_or_fn_0x1d84a0);
    g_data_0x88d920 = r16;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", r15, @selector(componentShouldActive:), &hook_or_fn_0x1d84ec, 0x88d928);
    r17 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveFlowGuidanceAdView"), r15, @selector(componentShouldActive:), &hook_or_fn_0x1d84ec);
    g_data_0x88d930 = r17;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveFlowGuidanceAdView"), @selector(layoutSubviews), &hook_or_fn_0x1d8534, 0x88d938);
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveFlowGuidanceAdView"), @selector(didMoveToSuperview), &hook_or_fn_0x1d8578, 0x88d940);
    r18 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveFeedDrawerEntranceView"), DYCallSDK(objc_getClass, "IESLiveFlowGuidanceAdView"), @selector(didMoveToSuperview), &hook_or_fn_0x1d8578);
    g_data_0x88d948 = r18;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveFeedDrawerEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d85d4, 0x88d950);
    r19 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveButton"), DYCallSDK(objc_getClass, "IESLiveFeedDrawerEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d85d4);
    g_data_0x88d958 = r19;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveButton"), @selector(layoutSubviews), &hook_or_fn_0x1d8614, 0x88d960);
    r20 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveLayoutPlaceholderView"), DYCallSDK(objc_getClass, "IESLiveButton"), @selector(layoutSubviews), &hook_or_fn_0x1d8614);
    g_data_0x88d968 = r20;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveLayoutPlaceholderView"), @selector(layoutSubviews), &hook_or_fn_0x1d87f8, 0x88d970);
    r21 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "BDXWebView"), DYCallSDK(objc_getClass, "IESLiveLayoutPlaceholderView"), @selector(layoutSubviews), &hook_or_fn_0x1d87f8);
    g_data_0x88d978 = r21;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "BDXWebView"), @selector(layoutSubviews), &hook_or_fn_0x1d8830, 0x88d980);
    r22 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveDynamicRankListEntranceView"), DYCallSDK(objc_getClass, "BDXWebView"), @selector(layoutSubviews), &hook_or_fn_0x1d8830);
    g_data_0x88d988 = r22;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveDynamicRankListEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d88d8, 0x88d990);
    r23 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl34IESLiveDynamicRankListEntranceView"), DYCallSDK(objc_getClass, "IESLiveDynamicRankListEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d88d8);
    g_data_0x88d998 = r23;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl34IESLiveDynamicRankListEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d8910, 0x88d9a0);
    r24 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveMatrixEntranceView"), DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl34IESLiveDynamicRankListEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d8910);
    g_data_0x88d9a8 = r24;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveMatrixEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d8948, 0x88d9b0);
    r25 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveShortTouchActionView"), DYCallSDK(objc_getClass, "IESLiveMatrixEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d8948);
    g_data_0x88d9b8 = r25;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveShortTouchActionView"), @selector(layoutSubviews), &hook_or_fn_0x1d8980, 0x88d9c0);
    r26 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveLotteryAnimationViewNew"), DYCallSDK(objc_getClass, "IESLiveShortTouchActionView"), @selector(layoutSubviews), &hook_or_fn_0x1d8980);
    g_data_0x88d9c8 = r26;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveLotteryAnimationViewNew"), @selector(layoutSubviews), &hook_or_fn_0x1d89b8, 0x88d9d0);
    r27 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveConfigurableShortTouchEntranceView"), DYCallSDK(objc_getClass, "IESLiveLotteryAnimationViewNew"), @selector(layoutSubviews), &hook_or_fn_0x1d89b8);
    g_data_0x88d9d8 = r27;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveConfigurableShortTouchEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d89f0, 0x88d9e0);
    r28 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveRedEnvelopeAniLynxView"), DYCallSDK(objc_getClass, "IESLiveConfigurableShortTouchEntranceView"), @selector(layoutSubviews), &hook_or_fn_0x1d89f0);
    g_data_0x88d9e8 = r28;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveRedEnvelopeAniLynxView"), @selector(layoutSubviews), &hook_or_fn_0x1d8a28, 0x88d9f0);
    r29 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveKTVSongIndicatorView"), DYCallSDK(objc_getClass, "IESLiveRedEnvelopeAniLynxView"), @selector(layoutSubviews), &hook_or_fn_0x1d8a28);
    g_data_0x88d9f8 = r29;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveKTVSongIndicatorView"), @selector(layoutSubviews), &hook_or_fn_0x1d8a60, 0x88da00);
    r30 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESECLivePluginLayoutView"), DYCallSDK(objc_getClass, "IESLiveKTVSongIndicatorView"), @selector(layoutSubviews), &hook_or_fn_0x1d8a60);
    g_data_0x88da08 = r30;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESECLivePluginLayoutView"), @selector(layoutSubviews), &hook_or_fn_0x1d8aa0, 0x88da10);
    r31 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESECLiveCardSizeComponent"), DYCallSDK(objc_getClass, "IESECLivePluginLayoutView"), @selector(layoutSubviews), &hook_or_fn_0x1d8aa0);
    g_data_0x88da18 = r31;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESECLiveCardSizeComponent"), @selector(layoutSubviews), &hook_or_fn_0x1d8ad4, 0x88da20);
    r32 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESECLiveGoodsCardView"), DYCallSDK(objc_getClass, "IESECLiveCardSizeComponent"), @selector(layoutSubviews), &hook_or_fn_0x1d8ad4);
    g_data_0x88da28 = r32;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESECLiveGoodsCardView"), @selector(layoutSubviews), &hook_or_fn_0x1d8b08, 0x88da30);
    r33 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveBottomRightCardView"), DYCallSDK(objc_getClass, "IESECLiveGoodsCardView"), @selector(layoutSubviews), &hook_or_fn_0x1d8b08);
    g_data_0x88da38 = r33;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveBottomRightCardView"), @selector(layoutSubviews), &hook_or_fn_0x1d8b3c, 0x88da40);
    r34 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveGameCPExplainCardContainerImpl"), DYCallSDK(objc_getClass, "IESLiveBottomRightCardView"), @selector(layoutSubviews), &hook_or_fn_0x1d8b3c);
    g_data_0x88da48 = r34;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveGameCPExplainCardContainerImpl"), @selector(layoutSubviews), &hook_or_fn_0x1d8b70, 0x88da50);
    r35 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWEPOILivePurchaseAtmosphereView"), DYCallSDK(objc_getClass, "IESLiveGameCPExplainCardContainerImpl"), @selector(layoutSubviews), &hook_or_fn_0x1d8b70);
    g_data_0x88da58 = r35;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "AWEPOILivePurchaseAtmosphereView"), @selector(layoutSubviews), &hook_or_fn_0x1d8ba8, 0x88da60);
    r36 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveActivityBannnerView"), DYCallSDK(objc_getClass, "AWEPOILivePurchaseAtmosphereView"), @selector(layoutSubviews), &hook_or_fn_0x1d8ba8);
    g_data_0x88da68 = r36;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveActivityBannnerView"), @selector(layoutSubviews), &hook_or_fn_0x1d8c10, 0x88da70);
    r37 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "HTSLiveDiggView"), DYCallSDK(objc_getClass, "IESLiveActivityBannnerView"), @selector(layoutSubviews), &hook_or_fn_0x1d8c10);
    g_data_0x88da78 = r37;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "HTSLiveDiggView"), @selector(setIconImageView:), &hook_or_fn_0x1d8c44, 0x88da80);
    r38 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveDynamicUserEnterView"), DYCallSDK(objc_getClass, "HTSLiveDiggView"), @selector(setIconImageView:), &hook_or_fn_0x1d8c44);
    g_data_0x88da88 = r38;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveDynamicUserEnterView"), @selector(layoutSubviews), &hook_or_fn_0x1d8c84, 0x88da90);
    r39 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl32IESLiveSwiftDynamicUserEnterView"), DYCallSDK(objc_getClass, "IESLiveDynamicUserEnterView"), @selector(layoutSubviews), &hook_or_fn_0x1d8c84);
    g_data_0x88da98 = r39;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl32IESLiveSwiftDynamicUserEnterView"), @selector(layoutSubviews), &hook_or_fn_0x1d8cbc, 0x88daa0);
    r40 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl35IESLiveSwiftVideoLayerUserEnterView"), DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl32IESLiveSwiftDynamicUserEnterView"), @selector(layoutSubviews), &hook_or_fn_0x1d8cbc);
    g_data_0x88daa8 = r40;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl35IESLiveSwiftVideoLayerUserEnterView"), @selector(layoutSubviews), &hook_or_fn_0x1d8cf4, 0x88dab0);
    r41 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "PlatformCanvasView"), DYCallSDK(objc_getClass, "_TtC18IESLiveRevenueImpl35IESLiveSwiftVideoLayerUserEnterView"), @selector(layoutSubviews), &hook_or_fn_0x1d8cf4);
    g_data_0x88dab8 = r41;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "PlatformCanvasView"), @selector(layoutSubviews), &hook_or_fn_0x1d8d2c, 0x88dac0);
    r42 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveDanmakuVariousView"), DYCallSDK(objc_getClass, "PlatformCanvasView"), @selector(layoutSubviews), &hook_or_fn_0x1d8d2c);
    g_data_0x88dac8 = r42;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveDanmakuVariousView"), @selector(layoutSubviews), &hook_or_fn_0x1d8e90, 0x88dad0);
    r43 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveDanmakuSupremeView"), DYCallSDK(objc_getClass, "IESLiveDanmakuVariousView"), @selector(layoutSubviews), &hook_or_fn_0x1d8e90);
    g_data_0x88dad8 = r43;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveDanmakuSupremeView"), @selector(layoutSubviews), &hook_or_fn_0x1d8ec8, 0x88dae0);
    r44 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveHotMessageView"), DYCallSDK(objc_getClass, "IESLiveDanmakuSupremeView"), @selector(layoutSubviews), &hook_or_fn_0x1d8ec8);
    g_data_0x88dae8 = r44;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveHotMessageView"), @selector(layoutSubviews), &hook_or_fn_0x1d8f00, 0x88daf0);
    r45 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "IESLiveGroupLiveComponentView"), DYCallSDK(objc_getClass, "IESLiveHotMessageView"), @selector(layoutSubviews), &hook_or_fn_0x1d8f00);
    g_data_0x88daf8 = r45;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "IESLiveGroupLiveComponentView"), @selector(layoutSubviews), &hook_or_fn_0x1d8f40, 0x88db00);
    r46 = DYCallSDK(class_getSuperclass, DYCallSDK(objc_getClass, "AWELiveFlowAlertView"), DYCallSDK(objc_getClass, "IESLiveGroupLiveComponentView"), @selector(layoutSubviews), &hook_or_fn_0x1d8f40);
    g_data_0x88db08 = r46;
    DYins_GatedHookMethod("DIPrivacyAndLiveClean", DYCallSDK(objc_getClass, "AWELiveFlowAlertView"), @selector(layoutSubviews), &hook_or_fn_0x1d8f80, 0x88db10);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x1d8fc0, @selector(layoutSubviews), &hook_or_fn_0x1d8f80);
}

// [0x1d7b94..0x1d7c70] // Keys: DYInsCommentExactTime | Refs: NSDate
DYVal hook_or_fn_0x1d7b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v2;
    double d9 = 0.0;
    r1 = hook_or_fn_0x1d91a4(@"DYInsCommentExactTime", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d7be0;
    if (d9 <= 1e+09) goto label_0x1d7c00;

label_0x1d7be0: ;
    r2 = (g_data_0x88d808)(arg0, arg1);
    goto label_0x1d7c4c;

label_0x1d7c00: ;
    if (g_data_0x88db20 != -1) goto label_0x1d7c58;

label_0x1d7c10: ;
    r3 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), v2);
    r4 = DYMsg(g_data_0x88db18, @selector(stringFromDate:), r3);

label_0x1d7c4c: ;
    return r4;

label_0x1d7c58: ;
    r5 = DYCallSDK(dispatch_once, 0x88db20, __global_block_0x1d9a24);
    goto label_0x1d7c10;
    return (DYVal)DYVal();
}

// [0x1d7c70..0x1d7ca4] // Keys: DYInsDisableProfileVisitRec
DYVal hook_or_fn_0x1d7c70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsDisableProfileVisitRec", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d7c98;
    return (g_data_0x88d818)(arg0, arg1, arg2, arg3);

label_0x1d7c98: ;
    return arg2;
}

// [0x1d7ca4..0x1d7cd8] // Keys: DYInsDisableProfileVisitRec
DYVal hook_or_fn_0x1d7ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsDisableProfileVisitRec", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d7ccc;
    return (g_data_0x88d828)(arg0, arg1, arg2, arg3);

label_0x1d7ccc: ;
    return arg2;
}

// [0x1d7cd8..0x1d7d14] // Keys: DYInsDisableProfileVisitRec
DYVal hook_or_fn_0x1d7cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsDisableProfileVisitRec", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d7d04;
    return (g_data_0x88d830)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1d7d04: ;
    return (DYVal)DYVal();
}

// [0x1d7d14..0x1d7d50] // Keys: DYInsDisableProfileVisitRec
DYVal hook_or_fn_0x1d7d14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsDisableProfileVisitRec", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d7d40;
    return (g_data_0x88d838)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1d7d40: ;
    return (DYVal)DYVal();
}

// [0x1d7d50..0x1d7da4] // Keys: DYInsDisableProfileVisitRec
DYVal hook_or_fn_0x1d7d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1d91a4(@"DYInsDisableProfileVisitRec", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d7d90;
    r2 = (g_data_0x88d840)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1d7d90: ;
    return (DYVal)DYVal();
}

// [0x1d7da4..0x1d7de0] // Keys: DYInsDisableAwemeViewRecord
DYVal hook_or_fn_0x1d7da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsDisableAwemeViewRecord", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d7dd0;
    return (g_data_0x88d850)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1d7dd0: ;
    return (DYVal)DYVal();
}

// [0x1d7de0..0x1d7e5c] // Keys: DYInsDisableAwemeViewRecord
DYVal hook_or_fn_0x1d7de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1d91a4(@"DYInsDisableAwemeViewRecord", arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1d7e48;
    r2 = (g_data_0x88d858)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1d7e48: ;
    return (DYVal)DYVal();
}

// [0x1d7e5c..0x1d7ecc]
DYVal hook_or_fn_0x1d7e5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4;
    r1 = hook_or_fn_0x1d991c(arg2, v4, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d7e94;
    goto label_0x1d7eb4;

label_0x1d7e94: ;
    r2 = (g_data_0x88d868)(arg0, 0, arg2, arg3);
    return r2;

label_0x1d7eb4: ;
    return (DYVal)DYVal();
}

// [0x1d7ecc..0x1d7f3c]
DYVal hook_or_fn_0x1d7ecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4;
    r1 = hook_or_fn_0x1d991c(arg2, v4, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d7f04;
    goto label_0x1d7f24;

label_0x1d7f04: ;
    r2 = (g_data_0x88d870)(arg0, 0, arg2, arg3);
    return r2;

label_0x1d7f24: ;
    return (DYVal)DYVal();
}

// [0x1d7f3c..0x1d7fbc]
DYVal hook_or_fn_0x1d7f3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v5;
    r1 = hook_or_fn_0x1d991c(arg2, v5, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d7f7c;
    goto label_0x1d7fa0;

label_0x1d7f7c: ;
    r2 = (g_data_0x88d878)(arg0, 0, arg2, arg3);
    return r2;

label_0x1d7fa0: ;
    return (DYVal)DYVal();
}

// [0x1d7fbc..0x1d803c]
DYVal hook_or_fn_0x1d7fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v5;
    r1 = hook_or_fn_0x1d991c(arg2, v5, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d7ffc;
    goto label_0x1d8020;

label_0x1d7ffc: ;
    r2 = (g_data_0x88d880)(arg0, 0, arg2, arg3);
    return r2;

label_0x1d8020: ;
    return (DYVal)DYVal();
}

// [0x1d803c..0x1d80bc]
DYVal hook_or_fn_0x1d803c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v5;
    r1 = hook_or_fn_0x1d991c(arg2, v5, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d807c;
    goto label_0x1d80a0;

label_0x1d807c: ;
    r2 = (g_data_0x88d888)(arg0, 0, arg2, arg3);
    return r2;

label_0x1d80a0: ;
    return (DYVal)DYVal();
}

// [0x1d80bc..0x1d8170]
DYVal hook_or_fn_0x1d80bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v29;
    r1 = hook_or_fn_0x1d991c(arg2, v29[0x20], arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d8118;
    goto label_0x1d8150;

label_0x1d8118: ;
    r2 = (g_data_0x88d898)(arg0, arg1, arg2, arg3);
    return r2;

label_0x1d8150: ;
    return (DYVal)DYVal();
}

// [0x1d8170..0x1d8224]
DYVal hook_or_fn_0x1d8170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v29;
    r1 = hook_or_fn_0x1d991c(arg2, v29[0x20], arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d81cc;
    goto label_0x1d8204;

label_0x1d81cc: ;
    r2 = (g_data_0x88d8a0)(arg0, arg1, arg2, arg3);
    return r2;

label_0x1d8204: ;
    return (DYVal)DYVal();
}

// [0x1d8224..0x1d82c0]
DYVal hook_or_fn_0x1d8224(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v7;
    r1 = hook_or_fn_0x1d991c(arg2, v7, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d8274;
    goto label_0x1d82a0;

label_0x1d8274: ;
    r2 = (g_data_0x88d8a8)(arg0, arg1, arg2, arg3);
    return r2;

label_0x1d82a0: ;
    return (DYVal)DYVal();
}

// [0x1d82c0..0x1d82f4]
DYVal hook_or_fn_0x1d82c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d985c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d82e0;
    return r1;

label_0x1d82e0: ;
    return (g_data_0x88d8b8)(arg0, arg1, g_data_0x88d8b8);
}

// [0x1d82f4..0x1d8328]
DYVal hook_or_fn_0x1d82f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d985c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d8314;
    return r1;

label_0x1d8314: ;
    return (g_data_0x88d8c8)(arg0, arg1, g_data_0x88d8c8);
}

// [0x1d8328..0x1d835c]
DYVal hook_or_fn_0x1d8328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d985c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d8348;
    return r1;

label_0x1d8348: ;
    return (g_data_0x88d8d0)(arg0, arg1, g_data_0x88d8d0);
}

// [0x1d835c..0x1d8390]
DYVal hook_or_fn_0x1d835c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d985c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d837c;
    return r1;

label_0x1d837c: ;
    return (g_data_0x88d8e0)(arg0, arg1, g_data_0x88d8e0);
}

// [0x1d8390..0x1d83c4]
DYVal hook_or_fn_0x1d8390(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d985c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d83b0;
    return r1;

label_0x1d83b0: ;
    return (g_data_0x88d8f0)(arg0, arg1, g_data_0x88d8f0);
}

// [0x1d83c4..0x1d840c]
DYVal hook_or_fn_0x1d83c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d900)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91f8(r1, arg2, arg2, arg3);
    return r1;
}

// [0x1d840c..0x1d8458]
DYVal hook_or_fn_0x1d840c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d908)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91f8(r1, arg2, arg2, arg3);
    return r1;
}

// [0x1d8458..0x1d84a0]
DYVal hook_or_fn_0x1d8458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d910)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91f8(r1, arg2, arg2, arg3);
    return r1;
}

// [0x1d84a0..0x1d84ec]
DYVal hook_or_fn_0x1d84a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88d918)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91f8(r1, arg2, arg2, arg3);
    return r1;
}

// [0x1d84ec..0x1d8534] // Keys: DYInsLiveHideShareCompanion
DYVal hook_or_fn_0x1d84ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideShareCompanion", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1d8510;
    goto label_0x1d8524;

label_0x1d8510: ;
    r2 = (g_data_0x88d928)(arg0, 0, arg2);
    return r2;

label_0x1d8524: ;
    return (DYVal)DYVal();
}

// [0x1d8534..0x1d8578] // Keys: DYInsLiveHideShareCompanion
DYVal hook_or_fn_0x1d8534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideShareCompanion", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8564;
    r2 = DYMsg(arg0, @selector(setHidden:), 1);
    r3 = DYMsg(arg0, @selector(removeFromSuperview));
    return arg0;

label_0x1d8564: ;
    return (g_data_0x88d938)(arg0, arg1, g_data_0x88d938);
}

// [0x1d8578..0x1d85d4] // Keys: DYInsLiveHideShareCompanion
DYVal hook_or_fn_0x1d8578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideShareCompanion", arg1, arg2, arg3);
    if (!r1) goto label_0x1d85c0;
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x1d85b4;
    r3 = DYMsg(arg0, @selector(setHidden:), 1);
    r4 = DYMsg(arg0, @selector(removeFromSuperview));

label_0x1d85b4: ;
    return arg0;

label_0x1d85c0: ;
    return (g_data_0x88d940)(arg0, r2, g_data_0x88d940);
}

// [0x1d85d4..0x1d8614] // Keys: DYInsLiveHidePlayground
DYVal hook_or_fn_0x1d85d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d950)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHidePlayground", arg1, arg2, arg3);
    if (!r2) goto label_0x1d860c;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d860c: ;
    return v0;
}

// [0x1d8614..0x1d87f8] // Keys: DYInsLiveHideClearBtn, DYInsLiveHideCloseBtn, DYInsLiveHideFullscreenBtn, DYInsLiveHideMirrorBtn | Refs: HTSLive4LayerContainerView
DYVal hook_or_fn_0x1d8614(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88d960)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideClearBtn", arg1, v30, arg3);
    r3 = hook_or_fn_0x1d91a4(@"DYInsLiveHideMirrorBtn", arg1, v30, arg3);
    r4 = hook_or_fn_0x1d91a4(@"DYInsLiveHideFullscreenBtn", arg1, v30, arg3);
    r5 = hook_or_fn_0x1d91a4(@"DYInsLiveHideCloseBtn", arg1, v30, arg3);
    if ((r2 & 1)) goto label_0x1d8680;
    if ((r3 & 1)) goto label_0x1d8680;
    if ((r4 & 1)) goto label_0x1d8680;
    if (!r5) goto label_0x1d87e4;
    r6 = DYMsg(arg0, @selector(accessibilityLabel));
    if (!r2) goto label_0x1d86ec;
    r7 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(isEqualToString:), @"退出清屏");
    if (!r7) goto label_0x1d86ec;
    r8 = DYMsg(arg0, @selector(superview));
    if (!r8) goto label_0x1d86ec;
    r9 = DYMsg(arg0, @selector(superview));
    r10 = DYMsg(r9, @selector(removeFromSuperview));
    goto label_0x1d878c;

label_0x1d86ec: ;
    if (!r3) goto label_0x1d8730;
    r11 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(isEqualToString:), @"投屏");
    if (!r11) goto label_0x1d8730;
    r12 = DYMsg(arg0, @selector(superview));
    if (!r12) goto label_0x1d8730;
    r13 = DYMsg(arg0, @selector(superview));
    r14 = DYMsg(r13, @selector(setHidden:), 1);
    goto label_0x1d878c;

label_0x1d8730: ;
    if (!r4) goto label_0x1d8794;
    r15 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(isEqualToString:), @"横屏");
    if (!r15) goto label_0x1d8794;
    r16 = DYMsg(arg0, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r17) goto label_0x1d878c;

label_0x1d8760: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1d8770;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), 1);
    if ((0 + 1) < r17) goto label_0x1d8764;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r20) goto label_0x1d8760;
    goto label_0x1d87dc;

label_0x1d8794: ;
    if (!r16) goto label_0x1d87dc;
    r21 = DYMsg(arg0, @selector(superview));
    if (g_data_0x88db30) goto label_0x1d87c4;
    g_data_0x88db30 = DYCallSDK(objc_getClass, "HTSLive4LayerContainerView");
    r22 = DYCallSDK(objc_opt_isKindOfClass, r21, DYCallSDK(objc_getClass, "HTSLive4LayerContainerView"));
    if (!(r22 & 1)) goto label_0x1d87dc;
    r23 = DYMsg(arg0, @selector(setHidden:), 1);
    if (stack_chk_guard != v8) goto label_0x1d87f4;
    return arg0;

label_0x1d87f4: ;

label_0x1d8680: ;
label_0x1d8764: ;
label_0x1d8770: ;
label_0x1d878c: ;
label_0x1d87c4: ;
label_0x1d87dc: ;
label_0x1d87e4: ;
    return (DYVal)DYVal();
}

// [0x1d87f8..0x1d8830] // Keys: DYInsLiveHideCloseBtn
DYVal hook_or_fn_0x1d87f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d970)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideCloseBtn", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8828;
    return DYMsg(arg0, @selector(removeFromSuperview));

label_0x1d8828: ;
    return v0;
}

// [0x1d8830..0x1d88d8] // Keys: DYInsLiveHideGiftPavilion | Refs: NSString
DYVal hook_or_fn_0x1d8830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, w1;
    r1 = (g_data_0x88d980)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGiftPavilion", arg1, arg2, arg3);
    if (!r2) goto label_0x1d88b4;
    r3 = DYMsg(arg0, @selector(valueForKey:), @"title");
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"title", arg3);
    if (!(r5 & 1)) goto label_0x1d88a8;
    r6 = DYMsg(r3, @selector(containsString:), @"任务Banner");
    if ((r6 & 1)) goto label_0x1d88a4;
    r7 = DYMsg(r3, @selector(containsString:), @"活动Banner");
    if (!r7) goto label_0x1d88a8;
    r8 = DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d88a8: ;
    return r3;

label_0x1d88b4: ;
    return v0;
    if (w1 != 1) goto label_0x1d88d4;
    r9 = DYCallSDK(objc_begin_catch);
    r10 = DYCallSDK(objc_end_catch, r9);
    goto label_0x1d8878;

label_0x1d88d4: ;
    r11 = __Unwind_Resume();

label_0x1d8878: ;
label_0x1d88a4: ;
    return (DYVal)DYVal();
}

// [0x1d88d8..0x1d8910] // Keys: DYInsLiveHideHotRank
DYVal hook_or_fn_0x1d88d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d990)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideHotRank", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8908;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8908: ;
    return v0;
}

// [0x1d8910..0x1d8948] // Keys: DYInsLiveHideHotRank
DYVal hook_or_fn_0x1d8910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d9a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideHotRank", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8940;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8940: ;
    return v0;
}

// [0x1d8948..0x1d8980] // Keys: DYInsLiveHideHotRank
DYVal hook_or_fn_0x1d8948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d9b0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideHotRank", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8978;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8978: ;
    return v0;
}

// [0x1d8980..0x1d89b8] // Keys: DYInsLiveHideRedPacket
DYVal hook_or_fn_0x1d8980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d9c0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideRedPacket", arg1, arg2, arg3);
    if (!r2) goto label_0x1d89b0;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d89b0: ;
    return v0;
}

// [0x1d89b8..0x1d89f0] // Keys: DYInsLiveHideRedPacket
DYVal hook_or_fn_0x1d89b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d9d0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideRedPacket", arg1, arg2, arg3);
    if (!r2) goto label_0x1d89e8;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d89e8: ;
    return v0;
}

// [0x1d89f0..0x1d8a28] // Keys: DYInsLiveHideRedPacket
DYVal hook_or_fn_0x1d89f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d9e0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideRedPacket", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8a20;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8a20: ;
    return v0;
}

// [0x1d8a28..0x1d8a60] // Keys: DYInsLiveHideRedPacket
DYVal hook_or_fn_0x1d8a28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88d9f0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideRedPacket", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8a58;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8a58: ;
    return v0;
}

// [0x1d8a60..0x1d8aa0] // Keys: DYInsLiveHideKTVSong
DYVal hook_or_fn_0x1d8a60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88da00)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideKTVSong", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8a98;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8a98: ;
    return v0;
}

// [0x1d8aa0..0x1d8ad4] // Keys: DYInsLiveHideGoodsPromo
DYVal hook_or_fn_0x1d8aa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGoodsPromo", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8ac0;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8ac0: ;
    return (g_data_0x88da10)(arg0, arg1, g_data_0x88da10);
}

// [0x1d8ad4..0x1d8b08] // Keys: DYInsLiveHideGoodsPromo
DYVal hook_or_fn_0x1d8ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGoodsPromo", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8af4;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8af4: ;
    return (g_data_0x88da20)(arg0, arg1, g_data_0x88da20);
}

// [0x1d8b08..0x1d8b3c] // Keys: DYInsLiveHideGoodsPromo
DYVal hook_or_fn_0x1d8b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGoodsPromo", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8b28;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8b28: ;
    return (g_data_0x88da30)(arg0, arg1, g_data_0x88da30);
}

// [0x1d8b3c..0x1d8b70] // Keys: DYInsLiveHideGoodsPromo
DYVal hook_or_fn_0x1d8b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGoodsPromo", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8b5c;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8b5c: ;
    return (g_data_0x88da40)(arg0, arg1, g_data_0x88da40);
}

// [0x1d8b70..0x1d8ba8] // Keys: DYInsLiveHideGoodsPromo
DYVal hook_or_fn_0x1d8b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88da50)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGoodsPromo", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8ba0;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8ba0: ;
    return v0;
}

// [0x1d8ba8..0x1d8c10] // Keys: DYInsLiveHideGoodsPromo
DYVal hook_or_fn_0x1d8ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGoodsPromo", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8bfc;
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x1d8bfc;
    r3 = DYMsg(arg0, @selector(superview));
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    return r3;

label_0x1d8bfc: ;
    return (g_data_0x88da60)(r3, arg1, g_data_0x88da60);
}

// [0x1d8c10..0x1d8c44] // Keys: DYInsLiveHideGoodsPromo
DYVal hook_or_fn_0x1d8c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGoodsPromo", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8c30;
    return DYMsg(arg0, @selector(removeFromSuperview));

label_0x1d8c30: ;
    return (g_data_0x88da70)(arg0, arg1, g_data_0x88da70);
}

// [0x1d8c44..0x1d8c84] // Keys: DYInsLiveHideLikeAnim
DYVal hook_or_fn_0x1d8c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideLikeAnim", arg1, arg2, arg3);
    return (g_data_0x88da80)(arg0, arg1, ((r1 != 0) ? DYVal(0 ) : DYVal(arg2)), arg3);
    return arg2;
}

// [0x1d8c84..0x1d8cbc] // Keys: DYInsLiveHideEnterEffect
DYVal hook_or_fn_0x1d8c84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideEnterEffect", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8ca8;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8ca8: ;
    return (g_data_0x88da90)(arg0, arg1, g_data_0x88da90);
}

// [0x1d8cbc..0x1d8cf4] // Keys: DYInsLiveHideEnterEffect
DYVal hook_or_fn_0x1d8cbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideEnterEffect", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8ce0;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8ce0: ;
    return (g_data_0x88daa0)(arg0, arg1, g_data_0x88daa0);
}

// [0x1d8cf4..0x1d8d2c] // Keys: DYInsLiveHideEnterEffect
DYVal hook_or_fn_0x1d8cf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideEnterEffect", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8d18;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8d18: ;
    return (g_data_0x88dab0)(arg0, arg1, g_data_0x88dab0);
}

// [0x1d8d2c..0x1d8e90] // Keys: DYInsLiveHideEnterEffect | Refs: IESLiveAudienceViewController, LynxView, UILynxView
DYVal hook_or_fn_0x1d8d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v30;
    r1 = (g_data_0x88dac0)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideEnterEffect", arg1, v30, arg3);
    if (!r2) goto label_0x1d8e6c;
    r3 = DYMsg(arg0, @selector(superview));
    r4 = DYMsg(r3, @selector(superview));
    if (g_data_0x88db38) goto label_0x1d8da0;
    g_data_0x88db38 = DYCallSDK(objc_getClass, "UILynxView");
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, DYCallSDK(objc_getClass, "UILynxView"), v30, arg3);
    if (!(r5 & 1)) goto label_0x1d8e7c;
    if (g_data_0x88db40) goto label_0x1d8dd0;
    g_data_0x88db40 = DYCallSDK(objc_getClass, "LynxView");
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, DYCallSDK(objc_getClass, "LynxView"), v30, arg3);
    if (!(r6 & 1)) goto label_0x1d8e7c;
    r7 = DYMsg(r4, @selector(accessibilityLabel));
    r8 = DYMsg(r7, @selector(isEqualToString:), @"lynxview");
    if (!r8) goto label_0x1d8e7c;
    if (!arg0) goto label_0x1d8e78;

label_0x1d8e20: ;
    if (g_data_0x88db48) goto label_0x1d8e38;
    g_data_0x88db48 = DYCallSDK(objc_getClass, "IESLiveAudienceViewController");
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(objc_getClass, "IESLiveAudienceViewController"));
    if ((r9 & 1)) goto label_0x1d8e74;
    r10 = DYMsg(arg0, @selector(nextResponder));
    if (!r10) goto label_0x1d8e78;
    goto label_0x1d8e20;

label_0x1d8e6c: ;
    return v0;
    r11 = DYMsg(arg0, @selector(setHidden:), 1);
    return arg0;

label_0x1d8da0: ;
label_0x1d8dd0: ;
label_0x1d8e38: ;
label_0x1d8e74: ;
label_0x1d8e78: ;
label_0x1d8e7c: ;
    return (DYVal)DYVal();
}

// [0x1d8e90..0x1d8ec8] // Keys: DYInsLiveHideScrollDanmaku
DYVal hook_or_fn_0x1d8e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideScrollDanmaku", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8eb4;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8eb4: ;
    return (g_data_0x88dad0)(arg0, arg1, g_data_0x88dad0);
}

// [0x1d8ec8..0x1d8f00] // Keys: DYInsLiveHideScrollDanmaku
DYVal hook_or_fn_0x1d8ec8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideScrollDanmaku", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8eec;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8eec: ;
    return (g_data_0x88dae0)(arg0, arg1, g_data_0x88dae0);
}

// [0x1d8f00..0x1d8f40] // Keys: DYInsLiveHideHotMessage
DYVal hook_or_fn_0x1d8f00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideHotMessage", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8f2c;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8f2c: ;
    return (g_data_0x88daf0)(arg0, arg1, g_data_0x88daf0);
}

// [0x1d8f40..0x1d8f80] // Keys: DYInsLiveHideGiftChallenge
DYVal hook_or_fn_0x1d8f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1d91a4(@"DYInsLiveHideGiftChallenge", arg1, arg2, arg3);
    if (!r1) goto label_0x1d8f6c;
    return DYMsg(arg0, @selector(removeFromSuperview));

label_0x1d8f6c: ;
    return (g_data_0x88db00)(arg0, arg1, g_data_0x88db00);
}

// [0x1d8f80..0x1d8fc0] // Keys: DYInsLiveHideCellularAlert
DYVal hook_or_fn_0x1d8f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88db10)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1d91a4(@"DYInsLiveHideCellularAlert", arg1, arg2, arg3);
    if (!r2) goto label_0x1d8fb8;
    return DYMsg(arg0, @selector(setHidden:), 1);

label_0x1d8fb8: ;
    return v0;
}

// [0x1d8fc0..0x1d9078] // GlobalBlock struct @ 0x741738 | Refs: AWECommentSwiftBizUI.CommentInteractionBaseLabel
DYVal __global_block_invoke_0x1d8fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    if (!DYCallSDK(objc_getClass, "AWECommentSwiftBizUI.CommentInteractionBaseLabel")) goto label_0x1d9064;
    r1 = DYCallSDK(class_getInstanceMethod, DYCallSDK(objc_getClass, "AWECommentSwiftBizUI.CommentInteractionBaseLabel"), @selector(setText:), arg2, arg3);
    if (!r1) goto label_0x1d9064;
    r2 = DYCallSDK(method_getImplementation, r1, @selector(setText:), arg2, arg3);
    r3 = DYCallSDK(imp_implementationWithBlock, &local_0x0, @selector(setText:), arg2, arg3);
    r4 = hook_or_fn_0x1cb920(DYCallSDK(objc_getClass, "AWECommentSwiftBizUI.CommentInteractionBaseLabel"), @selector(setText:), 0, 118);
    if (!r4) goto label_0x1d905c;
    g_data_0x1d9090 = r4;
    goto label_0x1d9060;
    r5 = DYCallSDK(imp_removeBlock, r3, @selector(setText:), 0, 118);
    r6 = __Block_object_dispose(&local_0x30, 8, 0, 118);

label_0x1d9064: ;
    return v0;
    goto label_0x1d9070;
    r7 = __Block_object_dispose(&local_0x30, 8);
    r8 = __Unwind_Resume(v0, 8);

label_0x1d905c: ;
label_0x1d9060: ;
label_0x1d9070: ;
    return (DYVal)DYVal();
}

// [0x1d9078..0x1d91a4] // Keys: DYInsCommentExactTime | Refs: NSDictionary, NSString, UILabel
DYVal hook_or_fn_0x1d9078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1d90a8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, v30);
    r1 = hook_or_fn_0x1d91a4(@"DYInsCommentExactTime", arg0[0x28], arg2, v30);
    if (!r1) goto label_0x1d917c;
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x1d917c;
    r4 = DYMsg(arg2, @selector(length));
    if (r4 < 10) goto label_0x1d917c;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg1, r5, arg2, v30);
    if (!(r6 & 1)) goto label_0x1d917c;
    r7 = DYMsg(arg2, @selector(containsString:), @"-");
    if (!r7) goto label_0x1d9178;
    r8 = DYMsg(arg2, @selector(containsString:), @":");
    if (!r8) goto label_0x1d9178;
    r9 = DYMsg(arg1, @selector(font));
    if (!r9) goto label_0x1d9174;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r11 = DYMsg(arg2, @selector(sizeWithAttributes:), r10);
    r12 = DYMsg(arg1, @selector(frame));
    if (d2 <= 0.0) goto label_0x1d9174;
    r13 = DYMsg(arg1, @selector(setFrame:), CGRectMake(d0, 4, d2, d3));
    r14 = DYMsg(arg1, @selector(setClipsToBounds:), 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1d91a0;
    return arg1;

label_0x1d91a0: ;

label_0x1d90a8: ;
label_0x1d9174: ;
label_0x1d9178: ;
label_0x1d917c: ;
    return (DYVal)DYVal();
}

// [0x1d91a4..0x1d91f8] // Refs: NSUserDefaults
DYVal hook_or_fn_0x1d91a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1d91e4;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), arg0);
    goto label_0x1d91e8;

label_0x1d91e4: ;
    return 0;

label_0x1d91e8: ;
    return (DYVal)DYVal();
}

// [0x1d91f8..0x1d926c] // Refs: NSMutableSet
DYVal hook_or_fn_0x1d91f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1d926c(arg1, arg1, arg2, arg3);
    if (!arg1) goto label_0x1d925c;
    if (!arg0) goto label_0x1d925c;
    if (!r1) goto label_0x1d925c;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = hook_or_fn_0x1d92f0(arg1, r1, 0, r2);
    if (!r3) goto label_0x1d925c;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88ba80, kCFBooleanTrue, 1);
    return arg0;

label_0x1d925c: ;
    return (DYVal)DYVal();
}

// [0x1d926c..0x1d92f0] // Keys: DYInsDisableAwemeViewRecord, DYInsDisableProfileVisitRec | Refs: NSUserDefaults
DYVal hook_or_fn_0x1d926c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1d92e4;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsDisableProfileVisitRec");
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(boolForKey:), @"DYInsDisableAwemeViewRecord");
    goto label_0x1d92e8;

label_0x1d92e4: ;

label_0x1d92e8: ;
    return v0;
}

// [0x1d92f0..0x1d9538] // Refs: NSString, NSURL, NSURLRequest, NSValue
DYVal hook_or_fn_0x1d92f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x8;
    DYVal stack_chk_guard, v2, v9, w9;
    if (arg2 <= 5) goto label_0x1d9324;
    goto label_0x1d93ec;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1d9340;
    r3 = hook_or_fn_0x1d9538(arg0, 0, arg2, arg3);
    goto label_0x1d93ec;

label_0x1d9340: ;
    r4 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x1d9374;
    r6 = DYMsg(arg0, @selector(absoluteString));
    r7 = hook_or_fn_0x1d9538(r6, r3);
    goto label_0x1d93b4;

label_0x1d9374: ;
    r8 = DYMsg(objc_getClass("NSURLRequest"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg0, r8);
    if (!(r9 & 1)) goto label_0x1d93bc;
    r10 = DYMsg(arg0, @selector(URL));
    r11 = DYMsg(r10, @selector(absoluteString));
    r12 = hook_or_fn_0x1d9538(r11, r7);
    goto label_0x1d93ec;

label_0x1d93bc: ;
    r13 = DYMsg(objc_getClass("NSValue"), @selector(valueWithPointer:), arg0);
    r14 = DYMsg(arg3, @selector(containsObject:), r13);
    if (!(r14 & 1)) goto label_0x1d9408;

label_0x1d93e4: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1d9530;
    return 0;
    r15 = DYMsg(arg3, @selector(addObject:), r13);
    if (g_data_0x88db28 != -1) goto label_0x1d9518;

label_0x1d941c: ;

label_0x1d9438: ;
    if (0 == 12) goto label_0x1d93e4;
    if (!(0x891d38 + (0 << 3))[0x428]) goto label_0x1d94dc;
    r16 = DYCallSDK(objc_opt_respondsToSelector, arg0, (0x891d38 + (0 << 3))[0x428]);
    if (!(r16 & 1)) goto label_0x1d94d8;
    r17 = DYCallSDK(object_getClass, arg0, (0x891d38 + (0 << 3))[0x428]);
    r18 = DYCallSDK(class_getInstanceMethod, r17, (0x891d38 + (0 << 3))[0x428]);
    if (!r18) goto label_0x1d94d8;
    r19 = DYCallSDK(method_getNumberOfArguments, r18, (0x891d38 + (0 << 3))[0x428]);
    if (r19 != 2) goto label_0x1d94d8;
    r20 = DYCallSDK(method_getReturnType, r18, &local_0x8, 16);

label_0x1d948c: ;
    if ((w9 - 0x40) > 50) goto label_0x1d94d8;
    if ((w9 - 0x40) == 50) goto label_0x1d94ac;
    goto label_0x1d948c;

label_0x1d94ac: ;
    if (v9) goto label_0x1d94d8;
    r21 = DYMsg(arg0, (0x891d38 + (0 << 3))[0x428], v2);
    goto label_0x1d94dc;
    if ((0x891d38 + (0 << 3))[0x428] != 1) goto label_0x1d9534;
    r22 = DYCallSDK(objc_begin_catch, r21, (0x891d38 + (0 << 3))[0x428]);
    r23 = DYCallSDK(objc_end_catch, r22, (0x891d38 + (0 << 3))[0x428]);

label_0x1d94d8: ;
    if (!0) goto label_0x1d9500;
    if (0 == arg0) goto label_0x1d9500;
    r24 = hook_or_fn_0x1d92f0(0, 0, (r10 + 1), arg3);
    if ((r24 & 1)) goto label_0x1d950c;
    goto label_0x1d9438;
    goto label_0x1d93e8;

label_0x1d9518: ;
    r25 = DYCallSDK(dispatch_once, 0x88db28, __global_block_0x1d9718);
    goto label_0x1d941c;

label_0x1d9530: ;

label_0x1d9534: ;
    r26 = __Unwind_Resume();

label_0x1d9324: ;
label_0x1d93b4: ;
label_0x1d93e8: ;
label_0x1d93ec: ;
label_0x1d9408: ;
label_0x1d94dc: ;
label_0x1d9500: ;
label_0x1d950c: ;
    return (DYVal)DYVal();
}

// [0x1d9538..0x1d9718] // Refs: NSCharacterSet, NSString, NSURLComponents
DYVal hook_or_fn_0x1d9538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x1d965c;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x1d965c;
    if ((arg1 & 1)) goto label_0x1d9584;
    if (!((arg1 >> 1) & 1)) goto label_0x1d9598;

label_0x1d9570: ;
    r4 = DYMsg(arg0, @selector(containsString:), @"/familiar/video/stats");
    goto label_0x1d959c;

label_0x1d9584: ;
    r5 = DYMsg(arg0, @selector(containsString:), @"/profile/record");
    if (((arg1 >> 1) & 1)) goto label_0x1d9570;

label_0x1d9598: ;

label_0x1d959c: ;
    if (!(v8 & 1)) goto label_0x1d965c;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r6);
    r8 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r7);
    r9 = DYMsg(r8, @selector(path));
    r10 = DYMsg(r9, @selector(length));
    if (r10) goto label_0x1d9678;
    r11 = DYMsg(r7, @selector(hasPrefix:), @"/");
    if (!r11) goto label_0x1d9678;
    r12 = DYMsg(r7, @selector(rangeOfString:), @"?");
    if (r12 == 9223372036854775807) goto label_0x1d9644;
    r13 = DYMsg(r7, @selector(substringToIndex:), r12);
    if (r12 != 9223372036854775807) goto label_0x1d9670;
    goto label_0x1d9678;

label_0x1d965c: ;
    return 0;
    r14 = DYMsg(r13, @selector(length));
    if (r14 < 2) goto label_0x1d96bc;
    r15 = DYMsg(r13, @selector(hasSuffix:), @"/");
    if (!r15) goto label_0x1d96bc;
    r16 = DYMsg(r13, @selector(length));
    r17 = DYMsg(r13, @selector(substringToIndex:), (r16 - 1));
    goto label_0x1d9670;

label_0x1d96bc: ;
    if (!0) goto label_0x1d96dc;
    r18 = DYMsg(r13, @selector(length));
    r19 = hook_or_fn_0x1d97d4(((r18 == 0) ? DYVal(r7 ) : DYVal(r13)), @"/familiar/video/stats");
    if ((r19 & 1)) goto label_0x1d96fc;

label_0x1d96dc: ;
    if (!0) goto label_0x1d9704;
    r20 = DYMsg(r13, @selector(length));
    r21 = hook_or_fn_0x1d97d4(((r20 == 0) ? DYVal(r7 ) : DYVal(r13)), @"/profile/record");
    if (!(r21 & 1)) goto label_0x1d9704;

label_0x1d96fc: ;
    goto label_0x1d9708;

label_0x1d9704: ;
    goto label_0x1d9660;

label_0x1d9644: ;
label_0x1d9660: ;
label_0x1d9670: ;
label_0x1d9678: ;
label_0x1d9708: ;
    return (DYVal)DYVal();
}

// [0x1d9718..0x1d97d4] // GlobalBlock struct @ 0x741778
DYVal __global_block_invoke_0x1d9718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(NSSelectorFromString, @"requestURL", arg1, arg2, arg3);
    g_data_0x892170 = r1;
    r2 = DYCallSDK(NSSelectorFromString, @"requestUrl", arg1, arg2, arg3);
    g_data_0x892178 = r2;
    r3 = DYCallSDK(NSSelectorFromString, @"URLString", arg1, arg2, arg3);
    g_data_0x892180 = r3;
    r4 = DYCallSDK(NSSelectorFromString, @"urlString", arg1, arg2, arg3);
    r5 = DYCallSDK(NSSelectorFromString, @"path", arg1, arg2, arg3);
    g_data_0x8921a8 = r5;
    r6 = DYCallSDK(NSSelectorFromString, @"apiPath", arg1, arg2, arg3);
    g_data_0x8921b0 = r6;
    r7 = DYCallSDK(NSSelectorFromString, @"requestPath", arg1, arg2, arg3);
    g_data_0x8921b8 = r7;
    return r7;
}

// [0x1d97d4..0x1d985c]
DYVal hook_or_fn_0x1d97d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v1;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1d980c;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x1d980c;
    r3 = DYMsg(arg0, @selector(rangeOfString:), arg1);
    if (r3 != 9223372036854775807) goto label_0x1d9824;

label_0x1d980c: ;
    return arg0;

label_0x1d9824: ;
    r4 = DYMsg(arg0, @selector(length));
    if ((v0 + v1) >= r4) goto label_0x1d9854;
    r5 = DYMsg(arg0, @selector(characterAtIndex:), (v0 + v1));
    goto label_0x1d9810;

label_0x1d9854: ;
    goto label_0x1d9810;

label_0x1d9810: ;
    return (DYVal)DYVal();
}

// [0x1d985c..0x1d991c] // Refs: NSMutableSet
DYVal hook_or_fn_0x1d985c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w1;
    r1 = hook_or_fn_0x1d926c(arg0, arg1, arg2, arg3);
    if (!arg0) goto label_0x1d98f4;
    if (!r1) goto label_0x1d98f4;
    r2 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88ba80, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if ((r3 & 1)) goto label_0x1d98d4;
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r5 = hook_or_fn_0x1d92f0(arg0, r1, 0, r4);
    if (!r5) goto label_0x1d98f0;

label_0x1d98d4: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(cancel));
    if (!(r6 & 1)) goto label_0x1d98e8;
    r7 = DYMsg(arg0, @selector(cancel));

label_0x1d98e8: ;
    goto label_0x1d98f4;

label_0x1d98f0: ;
    return 0;
    if (w1 != 1) goto label_0x1d9918;
    r8 = DYCallSDK(objc_begin_catch, 0);
    r9 = DYCallSDK(objc_end_catch, r8);
    goto label_0x1d98e8;

label_0x1d9918: ;
    r10 = __Unwind_Resume();

label_0x1d98f4: ;
    return (DYVal)DYVal();
}

// [0x1d991c..0x1d9a24] // Refs: NSDictionary, NSError
DYVal hook_or_fn_0x1d991c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, w1;
    r1 = hook_or_fn_0x1d926c(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x1d99e8;
    r2 = hook_or_fn_0x1d9538(arg0, r1, arg2, arg3);
    if (!r2) goto label_0x1d99e8;
    if (!arg1) goto label_0x1d99dc;
    r3 = DYCallSDK(object_getClassName, arg1, r1, arg2, arg3);
    if (!r3) goto label_0x1d99dc;
    r4 = DYCallSDK(strstr, r3, "Block", arg2, arg3);
    if (!r4) goto label_0x1d99dc;
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r6 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), DYVal(NSURLErrorDomain), -999, r5);
    return (arg1[0x10])(arg1, 0, r6, -999);
    goto label_0x1d99ec;

label_0x1d99e8: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x1d9a08;
    return 0;

label_0x1d9a08: ;
    if (w1 != 1) goto label_0x1d9a20;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);
    goto label_0x1d99d8;

label_0x1d9a20: ;
    r9 = __Unwind_Resume();

label_0x1d99d8: ;
label_0x1d99dc: ;
label_0x1d99ec: ;
    return (DYVal)DYVal();
}

// [0x1d9a24..0x1d9a8c] // GlobalBlock struct @ 0x741758 | Refs: NSDateFormatter, NSLocale
DYVal __global_block_invoke_0x1d9a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    g_data_0x88db18 = r1;
    r2 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"zh_CN");
    r3 = DYMsg(g_data_0x88db18, @selector(setLocale:), r2);
    return DYMsg(g_data_0x88db18, @selector(setDateFormat:), @"yyyy-MM-dd HH:mm");
}

// [0x1d9ae8..0x1d9b10]
DYVal hook_or_fn_0x1d9ae8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba90 != -1) goto label_0x1d9afc;
    return arg0;

label_0x1d9afc: ;
    return DYCallSDK(dispatch_once, 0x88ba90, __global_block_0x1d9b14);
}

// [0x1d9b10..0x1d9b14] // GlobalBlock struct @ 0x741828
DYVal __global_block_invoke_0x1d9b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1d9ae8(arg0, arg1, arg2, arg3);
}

// [0x1d9b14..0x1d9ce8] // GlobalBlock struct @ 0x741848 | Refs: AWEIMMessageBaseViewController
DYVal __global_block_invoke_0x1d9b14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x30, local_0x70, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v8;
    if (!DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController")) goto label_0x1d9bc8;
    r1 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(viewDidAppear:), arg2, arg3);
    if (!r1) goto label_0x1d9bc8;
    r2 = DYCallSDK(method_getImplementation, r1, @selector(viewDidAppear:), arg2, arg3);
    r3 = DYCallSDK(imp_implementationWithBlock, &local_0x70, @selector(viewDidAppear:), arg2, arg3);
    r4 = DYCallSDK(method_getTypeEncoding, r1, @selector(viewDidAppear:), arg2, arg3);
    DYCallSDK(class_addMethod, DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController"), @selector(viewDidAppear:), r3, r4);
    if ((DYCallSDK(NSClassFromString, @"AWEIMMessageBaseViewController") & 1)) goto label_0x1d9bc4;
    DYCallSDK(method_setImplementation, r1, r3, r3, r4);
    *(&local_0xa0 + 0x18) = r1;
    r5 = __Block_object_dispose(&local_0xa0, 8, r3, r4);
    r6 = DYMsg(@[@"AWEIMEmoticonCustomGiphyPage", @"AWEIMEmoticonSearchInitRecommendView", @"AWEIMEmoticonSearchViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (!r6) goto label_0x1d9cbc;

label_0x1d9c04: ;

label_0x1d9c08: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x1d9c18;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMEmoticonCustomGiphyPage", @"AWEIMEmoticonSearchInitRecommendView", @"AWEIMEmoticonSearchViewController"]);

label_0x1d9c18: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1d9ca4;
    r8 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, v8[0]), @selector(collectionView:didSelectItemAtIndexPath:));
    if (!r8) goto label_0x1d9ca4;
    r9 = DYCallSDK(method_getImplementation, r8, @selector(collectionView:didSelectItemAtIndexPath:));
    r10 = DYCallSDK(imp_implementationWithBlock, &local_0x0, @selector(collectionView:didSelectItemAtIndexPath:));
    r11 = DYCallSDK(method_getTypeEncoding, r8, @selector(collectionView:didSelectItemAtIndexPath:));
    DYCallSDK(class_addMethod, DYCallSDK(NSClassFromString, v8[0]), @selector(collectionView:didSelectItemAtIndexPath:), r10, r11);
    if ((DYCallSDK(NSClassFromString, v8[0]) & 1)) goto label_0x1d9ca0;
    DYCallSDK(method_setImplementation, r8, r10, r10, r11);
    g_data_0x7418e0 = r8;
    r12 = __Block_object_dispose(&local_0xa0, 8, r10, r11);
    if ((0 + 1) < r6) goto label_0x1d9c08;
    r13 = DYMsg(@[@"AWEIMEmoticonCustomGiphyPage", @"AWEIMEmoticonSearchInitRecommendView", @"AWEIMEmoticonSearchViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (r13) goto label_0x1d9c04;
    if (stack_chk_guard != 0x7418c8) goto label_0x1d9ccc;
    return r13;

label_0x1d9ccc: ;
    goto label_0x1d9cd4;

label_0x1d9cd4: ;
    r14 = __Block_object_dispose(&local_0xa0, 8);
    goto label_0x1d9ce4;
    r15 = __Unwind_Resume(r14, 8);

label_0x1d9bc4: ;
label_0x1d9bc8: ;
label_0x1d9ca0: ;
label_0x1d9ca4: ;
label_0x1d9cbc: ;
label_0x1d9ce4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveBannerTarget

@implementation DILiveBannerTarget

// [0x1d56f4..0x1d5758]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88d7d8 != -1) goto label_0x1d5748;

label_0x1d5730: ;
    return g_data_0x88d7d0;

label_0x1d5748: ;
    r1 = DYCallSDK(dispatch_once, 0x88d7d8, &local_0x8);
    goto label_0x1d5730;
    return (id)DYVal();
}

// [0x1d577c..0x1d57bc]
- (void)handleCancelTap {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    if (g_data_0x88d7c0 != 2) goto label_0x1d57ac;
    r3 = hook_or_fn_0x1d58bc(0, 0);

label_0x1d57ac: ;
    hook_or_fn_0x1d57ec(1);
    return;
}

// [0x1d57bc..0x1d57ec]
- (void)handleExtendTap {
    DYVal r1, r2, r3;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    r3 = hook_or_fn_0x1d57ec(0, 0);
    hook_or_fn_0x1d58bc(15, 0);
    return;
}

@end
