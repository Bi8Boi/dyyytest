// ============================================================================
//  DIProLuckyAssistant.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProLuckyAssistant : NSObject
//  Layout    : Binary Class @ 0x8838d8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 11 methods, 30 helper/hook funcs
//  Pref Keys : DYInsPro_LiveAutoLikeEnabled, DYInsPro_LiveAutoLikeInterval, DYInsPro_LiveAutoLikeTarget, DYInsPro_LiveLuckyAutoJoin, DYInsPro_LiveLuckyEnabled, DYInsPro_LiveLuckyHistory, DYInsPro_LiveLuckyLeadSec, DYInsPro_LiveLuckySkipFans (+3 more)
//  Class Refs: DIProLiveLikeEngine, DIProLiveRecorder, DKPromptContent, IESLiveRoomAllGestureService, NSDate, NSDateFormatter, NSDictionary, NSMutableArray (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1f021c..0x1f025c]
DYVal hook_or_fn_0x1f021c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x1f024c;

label_0x1f0234: ;
    if (!(*arg0)) goto label_0x1f0250;
    r1 = DY_SDK_CALL(memchr, "rnNoORV", (*arg0), 8);
    if (!r1) goto label_0x1f0250;
    if ((arg0 + 1)) goto label_0x1f0234;

label_0x1f024c: ;

label_0x1f0250: ;
    return "";
}

// [0x1f025c..0x1f034c] // Refs: DKPromptContent, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x1f025c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [DKPromptContent new];
    r2 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:arg3];
    r3 = [UIImage systemImageNamed:@"checkmark" withConfiguration:r2];
    r4 = [(id)r1 setIcon:r3];
    r5 = [(id)r1 setTitle:arg0[0x20]];
    r6 = [(id)r1 setTone:2];
    r7 = [(id)r1 setProgressMode:0];
    if (!arg0[0x28]) goto label_0x1f02ec;
    r8 = [arg0[0x28] finish:r1];
    goto label_0x1f0340;

label_0x1f02ec: ;
    r9 = hook_or_fn_0x1f7600();
    if (!r9) goto label_0x1f0318;
    r10 = hook_or_fn_0x031004(r9);
    goto label_0x1f031c;

label_0x1f0318: ;

label_0x1f031c: ;
    r11 = hook_or_fn_0x02e570(r1, 0, @"pro_live_auto_like");
    if (!r9) goto label_0x1f033c;

label_0x1f0340: ;
    return r1;

label_0x1f033c: ;
    return (DYVal)DYVal();
}

// [0x1f034c..0x1f0354]
DYVal hook_or_fn_0x1f034c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] dismiss];
}

// [0x1f0354..0x1f0438]
DYVal hook_or_fn_0x1f0354(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = [arg0[0x20] timer];
    if (!r1) goto label_0x1f03c4;
    r2 = [arg0[0x20] makePromptContentProcessing];
    r3 = [arg0[0x20] promptSession];
    if (!r3) goto label_0x1f03cc;
    r4 = [arg0[0x20] promptSession];
    r5 = [(id)r4 update:r2];
    goto label_0x1f0428;

label_0x1f03c4: ;
    return v0;

label_0x1f03cc: ;
    r6 = hook_or_fn_0x1f7600();
    if (!r6) goto label_0x1f03f8;
    r7 = hook_or_fn_0x031004(r6);
    goto label_0x1f03fc;

label_0x1f03f8: ;

label_0x1f03fc: ;
    r8 = hook_or_fn_0x02dd28(r2, 0, @"pro_live_auto_like");
    r9 = [arg0[0x20] setPromptSession:r8];
    return r2;

label_0x1f0428: ;
    return (DYVal)DYVal();
}

// [0x1f0438..0x1f045c]
DYVal hook_or_fn_0x1f0438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) stopSilent:1 reason:0];
    return *(arg0 + 0x20);
}

// [0x1f04c0..0x1f04e4]
DYVal hook_or_fn_0x1f04c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x88dd78 = r1;
    return g_data_0x88dd78;
}

// [0x1f0c58..0x1f0ca4] // Refs: DIProLiveRecorder
DYVal hook_or_fn_0x1f0c58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88dd90)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1f0ec0(1, arg1, arg2, arg3);
    r3 = [DIProLiveRecorder shared];
    r4 = [(id)r3 bindLiveVC:arg0];
    return r3;
}

// [0x1f0ca4..0x1f0d04] // Refs: DIProLiveLikeEngine, DIProLiveRecorder
DYVal hook_or_fn_0x1f0ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = (g_data_0x88dd98)(arg0, arg1, arg2, arg3);
    r2 = [DIProLiveLikeEngine shared];
    r3 = [(id)r2 stopSilent:1 reason:0];
    r4 = [DIProLiveRecorder shared];
    r5 = [(id)r4 unbindLiveVC:arg0];
    return r4;
}

// [0x1f0d04..0x1f0d58] // Refs: DIProLiveLikeEngine
DYVal hook_or_fn_0x1f0d04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DIProLiveLikeEngine shared];
    r2 = [(id)r1 stopSilent:1 reason:0];
    return (g_data_0x88dda0)(arg0, arg1, arg2, 0);
    return arg2;
}

// [0x1f0d58..0x1f0d9c] // Refs: DIProLiveLikeEngine
DYVal hook_or_fn_0x1f0d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DIProLiveLikeEngine shared];
    r2 = [(id)r1 stopSilent:1 reason:0];
    return (g_data_0x88dda8)(arg0, arg1, g_data_0x88dda8, 0);
}

// [0x1f0d9c..0x1f0df0] // Refs: DIProLuckyAssistant
DYVal hook_or_fn_0x1f0d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88ddb8)(arg0, arg1, arg2, arg3);
    r1 = [DIProLuckyAssistant shared];
    r2 = [(id)r1 observeLottery:arg2 fragment:0];
    return r1;
}

// [0x1f0df0..0x1f0e60] // Refs: DIProLuckyAssistant
DYVal hook_or_fn_0x1f0df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    return (g_data_0x88ddc8)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x1edce8(arg2, @"currentLottery", arg2, arg3);
    r2 = [DIProLuckyAssistant shared];
    r3 = [(id)r2 observeLottery:r1 fragment:arg0];
    return r1;
}

// [0x1f0e60..0x1f0ec0] // Refs: DIProLuckyAssistant
DYVal hook_or_fn_0x1f0e60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ddd8)(arg0, arg1, arg2, arg3);
    r2 = [DIProLuckyAssistant shared];
    r3 = [(id)r2 onCountdownSeconds:((arg2 > 0x2710) ? 1000 : arg2) floatingView:arg0];
    return r2;
}

// [0x1f0ec0..0x1f1138] // Refs: IESLiveRoomAllGestureService
DYVal hook_or_fn_0x1f0ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x150, local_0x40, local_0x8c, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8;
    if (!DY_SDK_CALL(NSClassFromString, @"IESLiveRoomAllGestureService")) goto label_0x1f0f0c;
    r1 = hook_or_fn_0x1f1524(DY_SDK_CALL(NSClassFromString, @"IESLiveRoomAllGestureService"), @"respondAction:", @[@"@"], __global_block_0x1f2360);
    r2 = [@[@"HTSLiveDiggStore", @"IESLiveCommunitySwiftImpl.HTSLiveDiggStore", @"_TtC25IESLiveCommunitySwiftImpl16HTSLiveDiggStore", @"IESLiveDiggStoreAffair"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x1f0f80;

label_0x1f0f3c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x1f0f4c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"HTSLiveDiggStore", @"IESLiveCommunitySwiftImpl.HTSLiveDiggStore", @"_TtC25IESLiveCommunitySwiftImpl16HTSLiveDiggStore", @"IESLiveDiggStoreAffair"]);

label_0x1f0f4c: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1f0f68;
    r4 = hook_or_fn_0x1f1674(DY_SDK_CALL(NSClassFromString, v8[0]));
    if (!r4) goto label_0x1f0f68;
    g_data_0x88be26 = 1;
    if ((0 + 1) < r2) goto label_0x1f0f40;
    r5 = [@[@"HTSLiveDiggStore", @"IESLiveCommunitySwiftImpl.HTSLiveDiggStore", @"_TtC25IESLiveCommunitySwiftImpl16HTSLiveDiggStore", @"IESLiveDiggStoreAffair"] countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r5) goto label_0x1f0f3c;

label_0x1f0f80: ;
    if (!arg0) goto label_0x1f101c;
    if ((g_data_0x88be26 & 1)) goto label_0x1f101c;
    if ((g_data_0x88be27 & 1)) goto label_0x1f101c;
    g_data_0x88be27 = 1;
    r6 = DY_SDK_CALL(objc_copyClassList, &local_0x8c);
    if (!r6) goto label_0x1f101c;

label_0x1f0fd0: ;
    if (0 >= 0) goto label_0x1f1018;
    r7 = DY_SDK_CALL(class_getName, r6[0]);
    if (!r7) goto label_0x1f1010;
    r8 = DY_SDK_CALL(strstr, r7, "DiggStore");
    if (r8) goto label_0x1f1000;
    r9 = DY_SDK_CALL(strstr, r7, "DiggAffair");
    if (!r9) goto label_0x1f1010;

label_0x1f1000: ;
    r10 = hook_or_fn_0x1f1674(r6[0]);
    if (!r10) goto label_0x1f1010;
    g_data_0x88be26 = 1;

label_0x1f1010: ;
    goto label_0x1f0fd0;
    r11 = DY_SDK_CALL(free, r6);
    r12 = [@[@"HTSLiveDiggFragment", @"HTSLiveDiggSwiftFragment"] countByEnumeratingWithState:&local_0x40 objects:&local_0x150 count:16];
    if (!r12) goto label_0x1f10f8;

label_0x1f1050: ;
    if ((*v8) == (*v8)) goto label_0x1f1068;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"HTSLiveDiggFragment", @"HTSLiveDiggSwiftFragment"]);

label_0x1f1068: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x1f10d4;
    r14 = [@[@"componentUnmount", @"componentDidDisappear"] countByEnumeratingWithState:&local_0x0 objects:&local_0xd0 count:16];
    if (!r14) goto label_0x1f10d4;

label_0x1f1094: ;
    if ((*v8) == (*v8)) goto label_0x1f10a4;
    r15 = DY_SDK_CALL(objc_enumerationMutation, @[@"componentUnmount", @"componentDidDisappear"]);

label_0x1f10a4: ;
    r16 = hook_or_fn_0x1f1524(DY_SDK_CALL(NSClassFromString, v8[0]), v8[0], NSArray0__struct, __global_block_0x1f18bc);
    if ((0 + 1) < r14) goto label_0x1f1098;
    r17 = [@[@"componentUnmount", @"componentDidDisappear"] countByEnumeratingWithState:&local_0x0 objects:&local_0xd0 count:16];
    if (r17) goto label_0x1f1094;
    if ((0 + 1) < r12) goto label_0x1f1054;
    r18 = [@[@"HTSLiveDiggFragment", @"HTSLiveDiggSwiftFragment"] countByEnumeratingWithState:&local_0x40 objects:&local_0x150 count:16];
    if (r18) goto label_0x1f1050;

label_0x1f10f8: ;
    if (g_data_0x88dde8 != -1) goto label_0x1f111c;
    if ((*stack_chk_guard) != g_data_0x88dde8) goto label_0x1f1134;
    return v0;

label_0x1f111c: ;
    r19 = DY_SDK_CALL(dispatch_once, 0x88dde8, __global_block_0x1f1824);
    goto label_0x1f1108;

label_0x1f1134: ;

label_0x1f0f0c: ;
label_0x1f0f40: ;
label_0x1f0f68: ;
label_0x1f1018: ;
label_0x1f101c: ;
label_0x1f1054: ;
label_0x1f1098: ;
label_0x1f10d4: ;
label_0x1f1108: ;
    return (DYVal)DYVal();
}

// [0x1f1138..0x1f1190] // GlobalBlock struct @ 0x741fe8 | Keys: DYInsPro_LiveLuckyHistory
DYVal __global_block_invoke_0x1f1138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsPro_LiveLuckyHistory", @"福袋参与记录", @"查看", __global_block_0x1f1190);
    r2 = hook_or_fn_0x4c3194(r1, @"福袋参与记录", @"查看", __global_block_0x1f1190);
    return r1;
}

// [0x1f1190..0x1f1304] // GlobalBlock struct @ 0x742008 | Keys: DYInsPro_LuckyHistoryLogs | Refs: NSMutableArray, NSString, NSUserDefaults
DYVal __global_block_invoke_0x1f1190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsPro_LuckyHistoryLogs"];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1f12e4;
    r4 = [NSMutableArray array];
    r5 = [(id)r2 count];
    if (0 >= r5) goto label_0x1f12bc;
    r6 = [(id)r2 objectAtIndexedSubscript:0];
    r7 = [NSString stringWithFormat:@"di_lk_%lu"];
    r8 = [(id)r6 objectForKeyedSubscript:@"note"];
    r9 = [(id)r6 objectForKeyedSubscript:@"time"];
    r10 = hook_or_fn_0x4c2740(r7, ((r8 == 0) ? @"福袋记录" : r8), ((r9 == 0) ? @"" : r9), 0);
    r11 = [(id)r4 addObject:r10];
    goto label_0x1f1208;

label_0x1f12bc: ;
    r12 = hook_or_fn_0x4c51d4(r10, @"福袋参与记录", @"最近 50 条", r4);
    goto label_0x1f12f0;

label_0x1f12e4: ;
    r13 = hook_or_fn_0x1f7510(@"暂无福袋参与记录");
    return r8;

label_0x1f1208: ;
label_0x1f12f0: ;
    return (DYVal)DYVal();
}

// [0x1f1304..0x1f1318] // GlobalBlock struct @ 0x741fc8 | Keys: DYInsPro_LiveLuckySkipFans
DYVal __global_block_invoke_0x1f1304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsPro_LiveLuckySkipFans", @"跳过粉丝团与付费福袋", 0, arg3);
}

// [0x1f1318..0x1f1348] // GlobalBlock struct @ 0x741fa8 | Keys: DYInsPro_LiveLuckyLeadSec
DYVal __global_block_invoke_0x1f1318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsPro_LiveLuckyLeadSec", @"开奖前提前参与", 0, 1);
}

// [0x1f1348..0x1f135c] // GlobalBlock struct @ 0x741f88 | Keys: DYInsPro_LiveLuckyAutoJoin
DYVal __global_block_invoke_0x1f1348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsPro_LiveLuckyAutoJoin", @"倒计时自动参与", 0, arg3);
}

// [0x1f135c..0x1f13b0] // GlobalBlock struct @ 0x741f48 | Keys: DYInsPro_LiveLuckyEnabled
DYVal __global_block_invoke_0x1f135c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_LiveLuckyEnabled", @"福袋助手总开关", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1f13b0, 0, arg3);
    return r1;
}

// [0x1f13b0..0x1f13b4] // GlobalBlock struct @ 0x741f68
DYVal __global_block_invoke_0x1f13b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x1f13b4..0x1f13e0] // GlobalBlock struct @ 0x741f28 | Keys: DYInsPro_LiveAutoLikeInterval
DYVal __global_block_invoke_0x1f13b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsPro_LiveAutoLikeInterval", @"点赞间隔", 0, 100);
}

// [0x1f13e0..0x1f140c] // GlobalBlock struct @ 0x741f08 | Keys: DYInsPro_LiveAutoLikeTarget
DYVal __global_block_invoke_0x1f13e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsPro_LiveAutoLikeTarget", @"单轮点赞次数", 0, 50);
}

// [0x1f140c..0x1f1460] // GlobalBlock struct @ 0x741ec8 | Keys: DYInsPro_LiveAutoLikeEnabled
DYVal __global_block_invoke_0x1f140c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_LiveAutoLikeEnabled", @"直播自动点赞", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1f1460, 0, arg3);
    return r1;
}

// [0x1f1460..0x1f14b0] // GlobalBlock struct @ 0x741ee8 | Keys: DYInsPro_LiveAutoLikeEnabled | Refs: DIProLiveLikeEngine, NSUserDefaults
DYVal __global_block_invoke_0x1f1460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsPro_LiveAutoLikeEnabled"];
    if ((r2 & 1)) goto label_0x1f14a8;
    r3 = [DIProLiveLikeEngine shared];
    r4 = [(id)r3 stopSilent:1 reason:0];

label_0x1f14a8: ;
    return hook_or_fn_0x4b5278();
}

// [0x1f14b0..0x1f14cc] // GlobalBlock struct @ 0x741ea8 | Keys: DYInsPro_LiveRecordQuality
DYVal __global_block_invoke_0x1f14b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsPro_LiveRecordQuality", @"默认录制清晰度", @[@"每次手动选流", @"原画", @"蓝光", @"高清", @"标清", @"流畅"], arg3);
}

// [0x1f14cc..0x1f1520] // GlobalBlock struct @ 0x741e68 | Keys: DYInsPro_LiveRecordEnabled
DYVal __global_block_invoke_0x1f14cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_LiveRecordEnabled", @"多流直播录制", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1f1520, 0, arg3);
    return r1;
}

// [0x1f1520..0x1f1524] // GlobalBlock struct @ 0x741e88
DYVal __global_block_invoke_0x1f1520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x1f1524..0x1f1674] // Refs: NSMutableSet, NSString
DYVal hook_or_fn_0x1f1524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v3;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x1f15bc;
    if (g_data_0x88bac8) goto label_0x1f1578;
    r2 = [NSMutableSet set];
    g_data_0x88bac8 = r2;

label_0x1f1578: ;
    r3 = DY_SDK_CALL(class_getName, arg0);
    r4 = [NSString stringWithFormat:@"%s|%@"];
    r5 = [(id)g_data_0x88bac8 containsObject:r4];
    if (!(r5 & 1)) goto label_0x1f15c4;
    goto label_0x1f164c;

label_0x1f15bc: ;
    goto label_0x1f1650;
    r6 = DY_SDK_CALL(NSSelectorFromString, arg1);
    r7 = hook_or_fn_0x1f0000(0, r6, arg2);
    if (!r7) goto label_0x1f1648;
    r8 = DY_SDK_CALL(class_getInstanceMethod, 0, r6, arg2);
    if (!r8) goto label_0x1f1648;
    r9 = DY_SDK_CALL(calloc, 1, 8, arg2);
    if (!r9) goto label_0x1f1648;
    r10 = DY_SDK_CALL(method_getImplementation, r8, 8, arg2);
    *r9 = r10;
    r11 = (arg3[0x10])(arg3, r9, r6);
    if (!r11) goto label_0x1f1668;
    r12 = DY_SDK_CALL(imp_implementationWithBlock, r11, r9, r6);
    DY_SDK_CALL(method_setImplementation, r8, r12, r6, v3);
    *r9 = r8;
    r13 = [(id)g_data_0x88bac8 addObject:r4];
    goto label_0x1f166c;

label_0x1f1648: ;
    return 0;
    r14 = DY_SDK_CALL(free, r9);
    goto label_0x1f164c;

label_0x1f15c4: ;
label_0x1f164c: ;
label_0x1f1650: ;
label_0x1f1668: ;
label_0x1f166c: ;
    return (DYVal)DYVal();
}

// [0x1f1674..0x1f1824]
DYVal hook_or_fn_0x1f1674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0;
    if (!arg0) goto label_0x1f181c;
    r1 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", @[@"B", @"CGPoint", @"d", @"B", @"@"], __global_block_0x1f22a0);
    r2 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:isCountDigg:normalizedPosition:", @[@"B", @"CGPoint", @"d", @"B", @"CGPoint"], __global_block_0x1f21d8);
    r3 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:normalizedPosition:", @[@"B", @"CGPoint", @"d", @"@"], __global_block_0x1f211c);
    r4 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:normalizedPosition:", @[@"B", @"CGPoint", @"d", @"CGPoint"], __global_block_0x1f2068);
    r5 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:isCountDigg:", @[@"B", @"CGPoint", @"d", @"B"], __global_block_0x1f1fcc);
    r6 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:", @[@"B", @"CGPoint", @"d"], __global_block_0x1f1f44);
    r7 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", @[@"B", @"CGPoint", @"d", @"B", @"PTR"], __global_block_0x1f1e98);
    r8 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", @[@"B", @"CGPoint", @"d", @"B", @"@"], __global_block_0x1f1df4);
    r9 = hook_or_fn_0x1f1524(arg0, @"diggClicked:touchPoint:gapTime:shouldHandleDiggMessage:currentDigg:", @[@"B", @"CGPoint", @"d", @"B", @"INT"], __global_block_0x1f1d60);
    r10 = hook_or_fn_0x1f1524(arg0, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", @[@"CGPoint", @"PTR", @"B"], __global_block_0x1f1cb0);
    r11 = hook_or_fn_0x1f1524(arg0, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", @[@"CGPoint", @"@", @"B"], __global_block_0x1f1c00);
    r12 = hook_or_fn_0x1f1524(arg0, @"d_diggClickedWithTouchPoint:currentDigg:shouldHandleDiggMessage:", @[@"CGPoint", @"INT", @"B"], __global_block_0x1f1b60);
    r13 = hook_or_fn_0x1f1524(arg0, @"diggClicked", NSArray0__struct, __global_block_0x1f1948);
    goto label_0x1f1820;

label_0x1f181c: ;
    return v0;

label_0x1f1820: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProLuckyAssistant

@implementation DIProLuckyAssistant

// [0x1f045c..0x1f04c0]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88dd80 != -1) goto label_0x1f04b0;

label_0x1f0498: ;
    return g_data_0x88dd78;

label_0x1f04b0: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88dd80, &local_0x8);
    goto label_0x1f0498;
    return (id)DYVal();
}

// [0x1f04e4..0x1f0668] // Keys: DYInsPro_LuckyHistoryLogs
- (void)recordHistory:(id)recordHistory note:(id)note {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsPro_LuckyHistoryLogs"];
    r3 = [(id)r2 mutableCopy];
    if (!r3) goto label_0x1f0548;
    goto label_0x1f055c;
    r4 = [NSMutableArray array];
    r5 = [NSDateFormatter new];
    r6 = [(id)r5 setDateFormat:@"MM-dd HH:mm:ss"];
    r7 = [NSDate date];
    r8 = [(id)r5 stringFromDate:r7];
    r9 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r10 = [(id)r4 insertObject:r9 atIndex:0];
    r11 = [(id)r4 count];
    if (r11 < 51) goto label_0x1f0634;
    r12 = [(id)r4 count];
    r13 = [(id)r4 removeObjectsInRange:50];

label_0x1f0634: ;
    r14 = [(id)r1 setObject:r4 forKey:@"DYInsPro_LuckyHistoryLogs"];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1f0664;
    return;

label_0x1f0664: ;

label_0x1f0548: ;
label_0x1f055c: ;
    return;
}

// [0x1f0668..0x1f077c] // Keys: DYInsPro_LiveLuckyEnabled
- (void)observeLottery:(id)observeLottery fragment:(id)fragment {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = hook_or_fn_0x3812a4(fragment, observeLottery, fragment);
    if (!r1) goto label_0x1f076c;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsPro_LiveLuckyEnabled"];
    if (!observeLottery) goto label_0x1f076c;
    if (!r3) goto label_0x1f076c;
    if (!fragment) goto label_0x1f06bc;
    r4 = [self setLotteryFragment:fragment];

label_0x1f06bc: ;
    r5 = hook_or_fn_0x1edce8(observeLottery, @"lotteryIdStr");
    r6 = hook_or_fn_0x1eefd8(r5, @"lotteryIdStr");
    r7 = [(id)r6 length];
    if (r7) goto label_0x1f0724;
    r8 = hook_or_fn_0x1edce8(observeLottery, @"lotteryId");
    r9 = hook_or_fn_0x1eefd8(r8, @"lotteryId");
    r10 = [(id)r9 length];
    if (!r10) goto label_0x1f0768;
    r11 = [self lastLotteryID];
    r12 = [(id)r9 isEqualToString:r11];
    if ((r12 & 1)) goto label_0x1f0768;
    r13 = [self setLastLotteryID:r9];
    r14 = [self setJoinedCurrent:0];
    r15 = hook_or_fn_0x1f7510(@"发现直播间福袋，已开始监测倒计时", @"lotteryId", 0);
    return;

label_0x1f0724: ;
label_0x1f0768: ;
label_0x1f076c: ;
    return;
}

// [0x1f077c..0x1f0a1c] // Keys: DYInsPro_LiveLuckyAutoJoin, DYInsPro_LiveLuckyEnabled, DYInsPro_LiveLuckyLeadSec, DYInsPro_LiveLuckySkipFans
- (void)onCountdownSeconds:(NSInteger)onCountdownSeconds floatingView:(id)floatingView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v30;
    r1 = hook_or_fn_0x3812a4(floatingView, v30, onCountdownSeconds, floatingView);
    if (!r1) goto label_0x1f0a10;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:@"DYInsPro_LiveLuckyEnabled"];
    if (!r3) goto label_0x1f0a10;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 boolForKey:@"DYInsPro_LiveLuckyAutoJoin"];
    if (!r5) goto label_0x1f0a10;
    r6 = [self joinedCurrent];
    if (onCountdownSeconds < 1) goto label_0x1f0a10;
    if ((r6 & 1)) goto label_0x1f0a10;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 integerForKey:@"DYInsPro_LiveLuckyLeadSec"];
    if (onCountdownSeconds > (((r8 - 16) < -15) ? 3 : r8)) goto label_0x1f0a10;
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 boolForKey:@"DYInsPro_LiveLuckySkipFans"];
    if (!r10) goto label_0x1f0938;
    r11 = hook_or_fn_0x1edce8(floatingView, @"store", @"DYInsPro_LiveLuckySkipFans", floatingView);
    r12 = hook_or_fn_0x1edce8(r11, @"currentLottery", @"DYInsPro_LiveLuckySkipFans", floatingView);
    r13 = hook_or_fn_0x1edce8(r12, @"conditionsDesc", @"DYInsPro_LiveLuckySkipFans", floatingView);
    r14 = hook_or_fn_0x1eefd8(r13, @"conditionsDesc", @"DYInsPro_LiveLuckySkipFans", floatingView);
    r15 = [(id)r14 containsString:@"粉丝团"];
    if ((r15 & 1)) goto label_0x1f08ec;
    r16 = [(id)r14 containsString:@"送礼"];
    if ((r16 & 1)) goto label_0x1f08ec;
    r17 = [(id)r14 containsString:@"消费"];
    if (!r17) goto label_0x1f092c;
    r18 = [self setJoinedCurrent:1];
    r19 = [self lastLotteryID];
    r20 = [self recordHistory:r19 note:@"已跳过付费/粉丝团门槛福袋"];
    goto label_0x1f0a10;
    r21 = [self setJoinedCurrent:1];
    r22 = [self lastLotteryID];
    r23 = [NSString stringWithFormat:@"倒计时 %lds 自动触发参与"];
    r24 = [self recordHistory:r22 note:r23];
    r25 = DY_SDK_CALL(NSSelectorFromString, @"showLotteryView", @"conditionsDesc", r22, r23);
    r26 = [self lotteryFragment];
    if (!r26) goto label_0x1f09ec;
    r27 = [self lotteryFragment];
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r27, r25, r22, r23);
    if (!(r28 & 1)) goto label_0x1f09ec;
    r29 = [self lotteryFragment];
    r30 = objc_msgSend(r29, r25, r22);
    goto label_0x1f0a04;

label_0x1f09ec: ;
    r31 = [UIControl class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, floatingView, r31);
    if (!(r32 & 1)) goto label_0x1f0a04;
    r33 = [floatingView sendActionsForControlEvents:64];

label_0x1f0a04: ;
    r34 = hook_or_fn_0x1f7510(@"福袋助手已触发参与");

label_0x1f0a10: ;
    return;

label_0x1f08ec: ;
label_0x1f092c: ;
label_0x1f0938: ;
    return;
}

// [0x1f0a1c..0x1f0a30]
- (id)lotteryFragment {
    return self->_lotteryFragment;
}

// [0x1f0a30..0x1f0a34]
- (void)setLotteryFragment:(id)lotteryFragment {
    self->_lotteryFragment = lotteryFragment;
    return;
}

// [0x1f0a34..0x1f0a38]
- (id)lastLotteryID {
    return self->_lastLotteryID;
}

// [0x1f0a38..0x1f0a3c]
- (void)setLastLotteryID:(id)lastLotteryID {
    self->_lastLotteryID = lastLotteryID;
    return;
}

// [0x1f0a3c..0x1f0a40]
- (BOOL)joinedCurrent {
    return self->_joinedCurrent;
}

// [0x1f0a40..0x1f0a44]
- (void)setJoinedCurrent:(BOOL)joinedCurrent {
    self->_joinedCurrent = joinedCurrent;
    return;
}

// [0x1f0a44..0x1f0a60]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
