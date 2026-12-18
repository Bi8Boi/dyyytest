// ============================================================================
//  DIInsEnhancedMoreMenuOverlay.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsEnhancedMoreMenuOverlay : UIView
//  Layout    : Binary Class @ 0x887690 | Instance Size: 152 bytes
//  Members   : 15 ivars, 15 properties, 57 methods, 27 helper/hook funcs
//  Pref Keys : DYInsAutoPlayNext, DYInsCleanHideAuthorInfo, DYInsCleanHideBottomTabBar, DYInsCleanHideDanmaku, DYInsCleanHideProgress, DYInsCleanHideRightBar, DYInsCleanHideTopBar, DYInsDefaultLiveQuality (+9 more)
//  Class Refs: AWELiveNewPreStreamViewController, AWELongPressPanelManager, AWEPlayInteractionViewController, DAIConfig, DAIJokerProfile, DAILiveLocalGift, DAITheme, DAIVideoExtractor (+39 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3b991c..0x3b9988]
DYVal hook_or_fn_0x3b991c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] shadowHost];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = [arg0[0x20] shadowHost];
    r7 = [(id)r6 setTransform:&local_0x0];
    return r6;
}

// [0x3b9988..0x3b998c]
DYVal hook_or_fn_0x3b9988(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x3b998c..0x3b99f0]
DYVal hook_or_fn_0x3b998c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] shadowHost];
    r4 = [(id)r3 setAlpha:1];
    r5 = [arg0[0x20] shadowHost];
    r6 = [(id)r5 setTransform:&local_0x0];
    return r5;
}

// [0x3b99f0..0x3b9a50] // Refs: DAITheme
DYVal hook_or_fn_0x3b99f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    r3 = [DAITheme cardHighlightBg];
    r4 = [arg0[0x20] setBackgroundColor:r3];
    r5 = [arg0[0x20] layer];
    r6 = [(id)r5 setCornerRadius:12];
    return r5;
}

// [0x3b9a50..0x3b9aec]
DYVal hook_or_fn_0x3b9a50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d0 = 0.0, d2 = 0.0;

label_0x3b9a74: ;
    r1 = [arg0[0x20] rowViews];
    r2 = [(id)r1 count];
    if (0 >= r2) goto label_0x3b9ae4;
    r3 = [arg0[0x20] rowViews];
    r4 = [(id)r3 objectAtIndexedSubscript:0];
    if (r4 == arg0[0x28]) goto label_0x3b9ad8;
    r5 = [(id)r4 setFrame:CGRectMake(0.0, (d0 * 42), d2, 42)];
    goto label_0x3b9a74;

label_0x3b9ae4: ;
    return v0;

label_0x3b9ad8: ;
    return (DYVal)DYVal();
}

// [0x3b9aec..0x3b9cb0] // Keys: DYInsEnhancedMore_Order_v2 | Refs: NSArray, NSMutableArray, NSString, NSUserDefaults
DYVal hook_or_fn_0x3b9aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsEnhancedMore_Order_v2"];
    r3 = [NSMutableArray array];
    r4 = hook_or_fn_0x3b9f74(r3, arg1, @"DYInsEnhancedMore_Order_v2", arg3);
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xd8) count:16];
    if (!r5) goto label_0x3b9bb8;

label_0x3b9b74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b9b84;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r8 = [(id)r3 addObject:r7];
    if ((0 + 1) < r5) goto label_0x3b9b78;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xd8) count:16];
    if (r9) goto label_0x3b9b74;
    r10 = [NSMutableArray array];
    r11 = [NSArray class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r11, &local_0x80, (v29 - 0xd8));
    if (!(r12 & 1)) goto label_0x3b9c40;
    r13 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (!r13) goto label_0x3b9c3c;

label_0x3b9bf4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b9c04;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r15);
    if (!(r16 & 1)) goto label_0x3b9c24;
    r17 = [(id)r3 containsObject:(*v8)[0]];
    if (!r17) goto label_0x3b9c24;
    r18 = [(id)r10 containsObject:(*v8)[0]];
    if ((r18 & 1)) goto label_0x3b9c24;
    r19 = [(id)r10 addObject:(*v8)[0]];
    if ((0 + 1) < r13) goto label_0x3b9bf8;
    r20 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (r20) goto label_0x3b9bf4;
    r21 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (!r21) goto label_0x3b9c8c;

label_0x3b9c54: ;
    if ((*v8) == (*(*v8))) goto label_0x3b9c64;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r23 = [(id)r10 containsObject:(*v8)[0]];
    if ((r23 & 1)) goto label_0x3b9c74;
    r24 = [(id)r10 addObject:(*v8)[0]];
    if ((0 + 1) < r21) goto label_0x3b9c58;
    r25 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (r25) goto label_0x3b9c54;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3b9cac;
    return r10;

label_0x3b9cac: ;

label_0x3b9b78: ;
label_0x3b9b84: ;
label_0x3b9bb8: ;
label_0x3b9bf8: ;
label_0x3b9c04: ;
label_0x3b9c24: ;
label_0x3b9c3c: ;
label_0x3b9c40: ;
label_0x3b9c58: ;
label_0x3b9c64: ;
label_0x3b9c74: ;
label_0x3b9c8c: ;
    return (DYVal)DYVal();
}

// [0x3b9cb0..0x3b9e7c] // Keys: DYInsEnhancedMore_LiveOrder_v1 | Refs: NSArray, NSMutableArray, NSString, NSUserDefaults
DYVal hook_or_fn_0x3b9cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 arrayForKey:@"DYInsEnhancedMore_LiveOrder_v1"];
    r3 = [NSMutableArray array];
    r4 = hook_or_fn_0x3b9f10(r3, arg1, @"DYInsEnhancedMore_LiveOrder_v1", arg3);
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xd8) count:16];
    if (!r5) goto label_0x3b9d7c;

label_0x3b9d38: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b9d48;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r8 = [(id)r3 addObject:r7];
    if ((0 + 1) < r5) goto label_0x3b9d3c;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xd8) count:16];
    if (r9) goto label_0x3b9d38;
    r10 = [(id)r3 addObject:@"plugin_settings"];
    r11 = [NSMutableArray array];
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r12, @"plugin_settings", (v29 - 0xd8));
    if (!(r13 & 1)) goto label_0x3b9e0c;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (!r14) goto label_0x3b9e08;

label_0x3b9dc0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b9dd0;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r16 = [NSString class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r16);
    if (!(r17 & 1)) goto label_0x3b9df0;
    r18 = [(id)r3 containsObject:(*v8)[0]];
    if (!r18) goto label_0x3b9df0;
    r19 = [(id)r11 containsObject:(*v8)[0]];
    if ((r19 & 1)) goto label_0x3b9df0;
    r20 = [(id)r11 addObject:(*v8)[0]];
    if ((0 + 1) < r14) goto label_0x3b9dc4;
    r21 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (r21) goto label_0x3b9dc0;
    r22 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (!r22) goto label_0x3b9e58;

label_0x3b9e20: ;
    if ((*v8) == (*(*v8))) goto label_0x3b9e30;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r24 = [(id)r11 containsObject:(*v8)[0]];
    if ((r24 & 1)) goto label_0x3b9e40;
    r25 = [(id)r11 addObject:(*v8)[0]];
    if ((0 + 1) < r22) goto label_0x3b9e24;
    r26 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (r26) goto label_0x3b9e20;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3b9e78;
    return r11;

label_0x3b9e78: ;

label_0x3b9d3c: ;
label_0x3b9d48: ;
label_0x3b9d7c: ;
label_0x3b9dc4: ;
label_0x3b9dd0: ;
label_0x3b9df0: ;
label_0x3b9e08: ;
label_0x3b9e0c: ;
label_0x3b9e24: ;
label_0x3b9e30: ;
label_0x3b9e40: ;
label_0x3b9e58: ;
    return (DYVal)DYVal();
}

// [0x3b9e7c..0x3b9ec4] // Keys: DYInsEnhancedMore_LiveOrder_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x3b9e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 count];
    if (!r1) goto label_0x3b9eb8;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setObject:arg0 forKey:@"DYInsEnhancedMore_LiveOrder_v1"];

label_0x3b9eb8: ;
    return arg0;
}

// [0x3b9ec4..0x3b9f0c] // Keys: DYInsEnhancedMore_Order_v2 | Refs: NSUserDefaults
DYVal hook_or_fn_0x3b9ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 count];
    if (!r1) goto label_0x3b9f00;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setObject:arg0 forKey:@"DYInsEnhancedMore_Order_v2"];

label_0x3b9f00: ;
    return arg0;
}

// [0x3b9f0c..0x3b9f10]
DYVal hook_or_fn_0x3b9f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] layoutMenuCard];
}

// [0x3b9f10..0x3b9f5c]
DYVal hook_or_fn_0x3b9f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f5f0 != -1) goto label_0x3b9f44;

label_0x3b9f2c: ;
    return g_data_0x88f5e8;

label_0x3b9f44: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88f5f0, __global_block_0x3b9f5c);
    goto label_0x3b9f2c;
    return (DYVal)DYVal();
}

// [0x3b9f5c..0x3b9f74] // GlobalBlock struct @ 0x74a498
DYVal __global_block_invoke_0x3b9f5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88f5e8 = @[@{@"icon": @"fullscreen", @"id": @"live_clean_toggle", @"title": @"直播间清屏"}, @{@"icon": @"grid", @"id": @"live_clean_options", @"title": @"清屏隐藏项"}, @{@"icon": @"sparkles", @"id": @"live_quality", @"title": @"画质切换"}, @{@"icon": @"reels", @"id": @"live_record_toggle", @"title": @"直播录制"}, @{@"icon": @"like", @"id": @"live_local_gift", @"title": @"本地模拟刷礼"}, @{@"icon": @"clock", @"id": @"live_duration_opt", @"title": @"开播时长"}, @{@"icon": @"sparkles", @"id": @"live_analysis", @"title": @"直播数据分析"}, @{@"icon": @"eye", @"id": @"live_mystery_roster", @"title": @"本场神秘人"}, @{@"icon": @"comment", @"id": @"live_timed_danmaku", @"title": @"直播定时弹幕"}, @{@"icon": @"grid", @"id": @"live_pk_bar", @"title": @"PK 进度条"}, @{@"icon": @"friends", @"id": @"live_seat_audience", @"title": @"连线主播人数"}, @{@"icon": @"shield", @"id": @"live_auto_exit", @"title": @"关播自动退出"}, /* +1 more */];
    return g_data_0x88f5e8;
}

// [0x3b9f74..0x3b9fc0]
DYVal hook_or_fn_0x3b9f74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f600 != -1) goto label_0x3b9fa8;

label_0x3b9f90: ;
    return g_data_0x88f5f8;

label_0x3b9fa8: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88f600, __global_block_0x3b9fc0);
    goto label_0x3b9f90;
    return (DYVal)DYVal();
}

// [0x3b9fc0..0x3b9fd8] // GlobalBlock struct @ 0x74a4b8
DYVal __global_block_invoke_0x3b9fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88f5f8 = @[@{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"fullscreen", @"id": @"clean_screen", @"title": @"清屏模式"}, @{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"reels", @"id": @"auto_play", @"title": @"自动连播"}, @{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"speed", @"id": @"speed_adjust", @"title": @"倍速调节"}, @{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"sliders", @"id": @"plugin_settings", @"title": @"插件设置"}, @{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"download", @"id": @"media_download", @"title": @"媒体下载"}, @{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"sparkles", @"id": @"custom_parse", @"title": @"自定义接口解析"}, @{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"music", @"id": @"save_audio", @"title": @"下载音频"}, @{@"def": 0x0001f0, @"group": @(9007199261256542), @"icon": @"photo", @"id": @"save_cover", @"title": @"保存封面"}, @{@"def": 0x0001f0, @"group": 0x8024a0, @"icon": @"copy", @"id": @"copy_desc", @"title": @"复制文案"}, @{@"def": 0x0001f0, @"group": 0x8024a0, @"icon": @"share", @"id": @"copy_link", @"title": @"复制链接"}, @{@"def": 0x0001f0, @"group": 0x8024a0, @"icon": @"profile", @"id": @"joker_author", @"title": @"伪装此人主页"}, @{@"def": 0x0001ef, @"group": 0x8024a0, @"icon": @"friends", @"id": @"copy_author", @"title": @"复制作者信息"}, /* +1 more */];
    return g_data_0x88f5f8;
}

// [0x3b9fd8..0x3ba01c] // Refs: DIProLiveRecorder
DYVal hook_or_fn_0x3b9fd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DIProLiveRecorder shared];
    r2 = [(id)r1 toggleFromVC:arg0[0x20]];
    return r1;
}

// [0x3ba01c..0x3ba084]
DYVal hook_or_fn_0x3ba01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3ba074;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x3ba074: ;
    return (DYVal)DYVal();
}

// [0x3ba084..0x3ba1ac]
DYVal hook_or_fn_0x3ba084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x304da4(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", v30, arg2, arg3);
    if ((r2 & 1)) goto label_0x3ba0b8;
    r3 = hook_or_fn_0x191c70(@"liveAnalysis.enabled", kCFBooleanTrue, arg2, arg3);
    r4 = [(id)g_data_0x88e5f8 allObjects];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x3ba170;

label_0x3ba0dc: ;
    if ((*v8) == g_data_0x88e000) goto label_0x3ba0ec;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] contextValid];
    if (!r7) goto label_0x3ba124;
    if (!arg0[0x20]) goto label_0x3ba118;
    r8 = [(*v8)[0] host];
    if (r8 == arg0[0x20]) goto label_0x3ba13c;

label_0x3ba118: ;
    if (0) goto label_0x3ba124;
    if ((0 + 1) < r5) goto label_0x3ba0e0;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x3ba0dc;
    goto label_0x3ba148;
    if (!(*v8)[0]) goto label_0x3ba174;
    r10 = [(*v8)[0] show];
    if ((*stack_chk_guard) != v8) goto label_0x3ba1a8;
    return arg0[0x20];
    if ((*stack_chk_guard) != v8) goto label_0x3ba1a8;
    return hook_or_fn_0x3ba01c(@"正在连接直播数据", @"请稍候片刻再次点击打开", 1, v30);

label_0x3ba1a8: ;

label_0x3ba0b8: ;
label_0x3ba0e0: ;
label_0x3ba0ec: ;
label_0x3ba124: ;
label_0x3ba13c: ;
label_0x3ba148: ;
label_0x3ba170: ;
label_0x3ba174: ;
    return (DYVal)DYVal();
}

// [0x3ba1ac..0x3ba2c8] // Refs: DILiveMysteryOverlayPage, DY778LAOverlay
DYVal hook_or_fn_0x3ba1ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    if (!g_data_0x88baf8) goto label_0x3ba1e8;
    g_data_0x88baf8 = 0;
    r1 = [(id)g_data_0x88baf8 closeAnimated:0];
    goto label_0x3ba2a8;

label_0x3ba1e8: ;
    if (!arg0[0x20]) goto label_0x3ba1f8;
    goto label_0x3ba20c;

label_0x3ba1f8: ;
    r2 = hook_or_fn_0x19161c();
    if (!r2) goto label_0x3ba2ac;

label_0x3ba20c: ;
    r3 = [DILiveMysteryOverlayPage new];
    r4 = [[DY778LAOverlay alloc] initWithPage:r3];
    g_data_0x88baf8 = r4;
    *&local_0x28 = /* weak */ r4;
    r5 = [(id)r4 setDidClose:&local_0x0];
    r6 = [(id)r4 showFromController:r2];
    if ((r6 & 1)) goto label_0x3ba298;
    g_data_0x88baf8 = 0;
    r7 = hook_or_fn_0x2011e4(g_data_0x88baf8, &local_0x28, r2);
    r8 = hook_or_fn_0x1912a8(r2, r7, r2);
    return arg0[0x20];
    goto label_0x3ba2bc;
    r9 = __Unwind_Resume(arg0[0x20], r7, r2);

label_0x3ba298: ;
label_0x3ba2a8: ;
label_0x3ba2ac: ;
label_0x3ba2bc: ;
    return (DYVal)DYVal();
}

// [0x3ba2c8..0x3ba450]
DYVal hook_or_fn_0x3ba2c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x190cc4(@"liveTools.scheduler", v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x3ba2f8;
    r2 = hook_or_fn_0x191c70(@"liveTools.scheduler", kCFBooleanTrue, arg2, arg3);
    r3 = [(id)g_data_0x88e948 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x3ba3d0;

label_0x3ba324: ;
    if ((*v8) == g_data_0x88e000) goto label_0x3ba334;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] active];
    if (!r6) goto label_0x3ba3ac;
    r7 = [(*v8)[0] owner];
    r8 = [(id)r7 viewIfLoaded];
    r9 = [(id)r8 window];
    if (!r9) goto label_0x3ba3ac;
    if (!arg0[0x20]) goto label_0x3ba3a0;
    r10 = [(*v8)[0] owner];
    if (r10 == arg0[0x20]) goto label_0x3ba3c4;

label_0x3ba3a0: ;
    if (0) goto label_0x3ba3ac;
    if ((0 + 1) < r4) goto label_0x3ba328;
    r11 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x3ba324;
    goto label_0x3ba3d4;
    goto label_0x3ba3e0;

label_0x3ba3d0: ;
    if (!0) goto label_0x3ba414;
    r12 = [0 refresh];
    r13 = [0 openEditor];
    if ((*stack_chk_guard) != v8) goto label_0x3ba44c;
    return arg0[0x20];
    if ((*stack_chk_guard) != v8) goto label_0x3ba44c;
    return hook_or_fn_0x3ba01c(@"当前直播间评论通道未就绪", @"请稍后再试", 1, v30);

label_0x3ba44c: ;

label_0x3ba2f8: ;
label_0x3ba328: ;
label_0x3ba334: ;
label_0x3ba3ac: ;
label_0x3ba3c4: ;
label_0x3ba3d4: ;
label_0x3ba3e0: ;
label_0x3ba414: ;
    return (DYVal)DYVal();
}

// [0x3ba450..0x3ba48c]
DYVal hook_or_fn_0x3ba450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] actionID];
    r2 = hook_or_fn_0x3ba48c(r1, arg1, arg2, arg3);
    return r1;
}

// [0x3ba48c..0x3bb308] // Keys: DYInsAutoPlayNext | Refs: AWELongPressPanelManager, DAIJokerProfile, DAIVideoExtractor, NSArray
DYVal hook_or_fn_0x3ba48c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179;
    DYVal local_0x160, local_0x40, local_0x80, local_0xc8, local_0xd0, local_0xd8, local_0xe0;
    DYVal stack_chk_guard, v8, w1;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg2) goto label_0x3ba4d8;
    goto label_0x3ba4ec;

label_0x3ba4d8: ;
    r1 = hook_or_fn_0x3bb308(arg1);

label_0x3ba4ec: ;
    r2 = [DAIVideoExtractor activeKeyWindow];
    r3 = [(id)r2 windowScene];
    r4 = [DAIVideoExtractor topMostViewController];
    r5 = [(id)arg0 isEqualToString:@"live_clean_toggle"];
    if (!r5) goto label_0x3ba558;
    if (g_data_0x88bec8 != 1) goto label_0x3ba74c;
    r6 = hook_or_fn_0x3bb44c(1, @"live_clean_toggle");
    goto label_0x3babbc;

label_0x3ba558: ;
    r7 = [(id)arg0 isEqualToString:@"clean_screen"];
    if (!r7) goto label_0x3ba770;
    if (g_data_0x88bec7 != 1) goto label_0x3ba7ec;
    g_data_0x88bec7 = 0;
    r8 = [(id)g_data_0x88f350 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x80 objects:&local_0x160 count:16];
    if (!r9) goto label_0x3ba650;

label_0x3ba5b8: ;
    if ((*v8) == g_data_0x88f000) goto label_0x3ba5c8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x3ba5c8: ;
    r11 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bece);
    r12 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88becf);
    if (!r11) goto label_0x3ba608;
    r13 = [(id)r11 boolValue];
    r14 = [v8[0] setHidden:r13];

label_0x3ba608: ;
    if (!r12) goto label_0x3ba61c;
    r15 = [(id)r12 floatValue];
    r16 = [v8[0] setAlpha:d0];
    r17 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bece, 0, 1);
    r18 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88becf, 0, 1);
    if ((0 + 1) < r9) goto label_0x3ba5bc;
    r19 = [(id)r8 countByEnumeratingWithState:&local_0x80 objects:&local_0x160 count:16];
    if (r19) goto label_0x3ba5b8;
    r20 = [(id)g_data_0x88f358 allObjects];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x40 objects:&local_0xe0 count:16];
    if (!r21) goto label_0x3ba6bc;

label_0x3ba67c: ;
    if ((*v8) == (*v8)) goto label_0x3ba68c;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x3ba68c: ;
    r23 = [v8[0] setHidden:0];
    r24 = [v8[0] setAlpha:1];
    if ((0 + 1) < r21) goto label_0x3ba680;
    r25 = [(id)r20 countByEnumeratingWithState:&local_0x40 objects:&local_0xe0 count:16];
    if (r25) goto label_0x3ba67c;
    r26 = [(id)g_data_0x88f358 removeAllObjects];
    r27 = [(id)g_data_0x88f350 removeAllObjects];
    r28 = [(id)g_data_0x88f360 removeFromSuperview];
    g_data_0x88f360 = 0;
    g_data_0x88f368 = 0;
    r29 = hook_or_fn_0x4684d8(g_data_0x88f368, &local_0x40, &local_0xe0);
    r30 = hook_or_fn_0x468d68(r29, &local_0x40, &local_0xe0);
    r31 = hook_or_fn_0x014f74(r30, &local_0x40, &local_0xe0);
    r32 = hook_or_fn_0x3bb500(r31, &local_0x40, &local_0xe0);
    r33 = NSNotificationCenter.defaultCenter;
    r34 = [(id)r33 postNotificationName:@"DIInsCleanScreenDidChangeNotification" object:0 userInfo:@{@"active": 0x0001ef}];
    r35 = hook_or_fn_0x48212c(r33, @"DIInsCleanScreenDidChangeNotification", 0);
    r36 = hook_or_fn_0x3ba01c(@"已退出清屏模式", 0, 2, 0);
    goto label_0x3babbc;

label_0x3ba74c: ;
    *(v8 + 0xec8) = 1;
    r37 = hook_or_fn_0x3bb49c();
    r38 = hook_or_fn_0x3bb500(r37);
    r39 = hook_or_fn_0x48212c(r38);
    goto label_0x3ba7e4;

label_0x3ba770: ;
    r40 = [(*v8) isEqualToString:@"auto_play"];
    if (!r40) goto label_0x3bab14;
    r41 = hook_or_fn_0x3bc304(r40, @"auto_play");
    r42 = NSUserDefaults.standardUserDefaults;
    r43 = [(id)r42 setBool:@"auto_play" forKey:@"DYInsAutoPlayNext"];

label_0x3ba7e4: ;
    r44 = hook_or_fn_0x3ba01c();
    goto label_0x3babbc;

label_0x3ba7ec: ;
    *(v8 + 0xec7) = 1;
    *0x88f370 = /* weak */ arg1;
    r45 = [(id)g_data_0x88f550 activeKeyWindow];
    if (!r45) goto label_0x3babb8;
    r46 = [(id)r45 subviews];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0xe0 objects:&local_0x160 count:16];
    if (!r47) goto label_0x3ba8d0;

label_0x3ba858: ;

label_0x3ba85c: ;
    if ((*v8) == (*v8)) goto label_0x3ba86c;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);

label_0x3ba86c: ;
    r49 = [v8[0] class];
    r50 = DY_SDK_CALL(NSStringFromClass, r49);
    r51 = [(id)r50 isEqualToString:@"DIInsHomeHeroOverlayView"];
    if (!r51) goto label_0x3ba898;
    r52 = [v8[0] isHidden];
    if (!(r52 & 1)) goto label_0x3ba8a0;
    goto label_0x3ba8b4;
    r53 = [v8[0] alpha];
    if (((d0 > d12) & 1)) goto label_0x3bab44;
    if ((0 + 1) < r47) goto label_0x3ba85c;
    r54 = [(id)r46 countByEnumeratingWithState:&local_0xe0 objects:&local_0x160 count:16];
    if (r54) goto label_0x3ba858;
    r55 = DY_SDK_CALL(CGRectIsEmpty, r46, &local_0xe0, &local_0x160);
    if (!r55) goto label_0x3ba90c;
    r56 = [(id)r45 bounds];
    r57 = [(id)r45 bounds];
    r58 = DY_SDK_CALL(CGRectGetMidX, r57, &local_0xe0, &local_0x160);
    r59 = DY_SDK_CALL(CGRectGetMidY, r58, &local_0xe0, &local_0x160);
    if (g_data_0x88f360) goto label_0x3baab0;
    r60 = [UIButton buttonWithType:0];
    r61 = [UIColor clearColor];
    r62 = [(id)r60 setBackgroundColor:r61];
    r63 = [(id)r60 layer];
    r64 = [(id)r63 setZPosition:r61];
    r65 = [[UIImageView alloc] initWithFrame:CGRectMake(8, 8, 28, 28)];
    r66 = [(id)r65 setContentMode:2];
    r67 = [(id)r65 setUserInteractionEnabled:0];
    r68 = [UIColor blackColor];
    r69 = [(id)r68 CGColor];
    r70 = [(id)r65 layer];
    r71 = [(id)r70 setShadowColor:r69];
    r72 = [(id)r65 layer];
    r73 = [(id)r72 setShadowOpacity:r69];
    r74 = [(id)r65 layer];
    r75 = [(id)r74 setShadowRadius:r69];
    r76 = [(id)r65 layer];
    r77 = [(id)r76 setShadowOffset:r69];
    r78 = [(id)r60 addSubview:r65];
    g_data_0x88f368 = r65;
    r79 = [UIAction actionWithHandler:__global_block_0x3bd434];
    r80 = [(id)r60 addAction:r79 forControlEvents:64];
    g_data_0x88f360 = r60;

label_0x3baab0: ;
    r81 = hook_or_fn_0x3bba9c();
    r82 = [(id)g_data_0x88f360 setFrame:CGRectMake(d0, d1, d2, d3)];
    r83 = [(id)g_data_0x88f360 superview];
    if (((r83 == r45) & 1)) goto label_0x3baaf8;
    r84 = [(id)g_data_0x88f360 removeFromSuperview];
    r85 = [(id)r45 addSubview:g_data_0x88f360];
    r86 = [(id)g_data_0x88f360 setHidden:0];
    r87 = hook_or_fn_0x3bbafc(r86, 0);
    r88 = hook_or_fn_0x4684d8(r87, 0);
    goto label_0x3bab74;
    r89 = [(*v8) isEqualToString:@"plugin_settings"];
    if ((r89 & 1)) goto label_0x3bab30;
    r90 = [(*v8) isEqualToString:@"open_settings"];
    if (!r90) goto label_0x3babec;

label_0x3bab30: ;
    if (!r4) goto label_0x3babbc;
    r91 = hook_or_fn_0x4c5270(r4);
    goto label_0x3babbc;
    r92 = [(id)g_data_0x88f360 removeFromSuperview];
    g_data_0x88f360 = 0;
    g_data_0x88f368 = 0;

label_0x3bab74: ;
    r93 = NSNotificationCenter.defaultCenter;
    r94 = [(id)r93 postNotificationName:@"DIInsCleanScreenDidChangeNotification" object:0 userInfo:@{@"active": 0x0001f0}];
    r95 = hook_or_fn_0x48212c(r93, @"DIInsCleanScreenDidChangeNotification", 0);
    r96 = hook_or_fn_0x3ba01c(@"已进入清屏模式", 0, 1, 0);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3bb258;
    return arg0;

label_0x3babec: ;
    r97 = [(*v8) isEqualToString:@"joker_author"];
    if (!r97) goto label_0x3bac0c;
    r98 = [DAIJokerProfile triggerFromCurrentScreenAuthor];
    goto label_0x3babbc;

label_0x3bac0c: ;
    r99 = [(*v8) isEqualToString:@"native_more"];
    if (!r99) goto label_0x3bac44;
    if (!arg1) goto label_0x3bb26c;
    r100 = DY_SDK_CALL(NSSelectorFromString, @"showDislikeOnVideo", @"native_more");
    r101 = DY_SDK_CALL(objc_opt_respondsToSelector, arg1, r100, @"native_more");
    if (!(r101 & 1)) goto label_0x3bb26c;
    r102 = objc_msgSend(arg1, r100, @"native_more");
    goto label_0x3babbc;

label_0x3bac44: ;
    if (!r1) goto label_0x3bac90;
    r103 = [(id)arg0 isEqualToString:@"copy_desc"];
    if (!r103) goto label_0x3bac9c;
    r104 = hook_or_fn_0x3bc348(r1, @"descriptionString", @"copy_desc");
    if (!r104) goto label_0x3bad78;
    goto label_0x3bada4;

label_0x3bac90: ;
    goto label_0x3bb2fc;

label_0x3bac9c: ;
    r105 = [(id)r1 isEqualToString:@"copy_author"];
    if (!r105) goto label_0x3bad24;
    r106 = hook_or_fn_0x3bc348(r1, @"author", @"copy_author");
    r107 = hook_or_fn_0x3bc348(r106, @"nickname", @"copy_author");
    r108 = hook_or_fn_0x3bc348(r106, @"uniqueID", @"copy_author");
    if (!r108) goto label_0x3bae60;
    goto label_0x3bae88;

label_0x3bad24: ;
    r109 = [@"" isEqualToString:@"copy_link"];
    if (!r109) goto label_0x3bae44;
    r110 = hook_or_fn_0x3bc348(r1, @"shareInfo", @"copy_link");
    r111 = hook_or_fn_0x3bc348(r110, @"shareUrl", @"copy_link");
    if (!r111) goto label_0x3baf70;
    goto label_0x3baf8c;

label_0x3bad78: ;
    r112 = hook_or_fn_0x3bc348(@"", @"desc");
    r113 = [NSString class];
    r114 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r112 == 0) ? @"" : r112), r113);
    if (!(r114 & 1)) goto label_0x3bade0;
    r115 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r116 = [((r112 == 0) ? @"" : r112) stringByTrimmingCharactersInSet:r115];
    goto label_0x3bade8;

label_0x3bade0: ;
    if (!(r114 & 1)) goto label_0x3badfc;
    r117 = [@"" length];
    if (!r117) goto label_0x3bae30;
    r118 = [UIPasteboard generalPasteboard];
    r119 = [(id)r118 setString:@""];
    goto label_0x3bae3c;

label_0x3bae30: ;

label_0x3bae3c: ;
    r120 = hook_or_fn_0x3ba01c();
    goto label_0x3bb2d8;

label_0x3bae44: ;
    r121 = [@"" isEqualToString:@"custom_parse"];
    if (!r121) goto label_0x3baf14;
    r122 = hook_or_fn_0x3b0784(r121, @"custom_parse");
    goto label_0x3babbc;

label_0x3bae60: ;
    r123 = hook_or_fn_0x3bc348(@"", @"shortID");
    r124 = [((r123 == 0) ? @"" : r123) length];
    if (!r124) goto label_0x3baeb8;
    r125 = [NSString stringWithFormat:@"%@（抖音号：%@）"];
    goto label_0x3baec0;
    r126 = [(id)r110 length];
    if (!r126) goto label_0x3baefc;
    r127 = [UIPasteboard generalPasteboard];
    r128 = [(id)r127 setString:r110];
    goto label_0x3baf08;

label_0x3baefc: ;

label_0x3baf08: ;
    r129 = hook_or_fn_0x3ba01c();
    goto label_0x3bb0c4;

label_0x3baf14: ;
    r130 = hook_or_fn_0x4e303c(r1);
    r131 = hook_or_fn_0x4ea7a8(r130);
    r132 = [@"" isEqualToString:@"media_download_main"];
    if ((r132 & 1)) goto label_0x3baf50;
    r133 = [@"" isEqualToString:@"media_download"];
    if (!r133) goto label_0x3bb0d0;

label_0x3baf50: ;
    if (!(r131 & 1)) goto label_0x3bafec;
    r134 = hook_or_fn_0x4ea998(r130, 0);
    goto label_0x3bb118;

label_0x3baf70: ;
    r135 = hook_or_fn_0x3bc348(r130, @"shareURL");
    r136 = [NSString class];
    r137 = DY_SDK_CALL(objc_opt_isKindOfClass, r135, r136);
    if (!(r137 & 1)) goto label_0x3bafb4;
    r138 = [(id)r135 length];
    if (!r138) goto label_0x3bafb4;
    goto label_0x3bafb8;

label_0x3bafb4: ;
    r139 = [0 length];
    if (r139) goto label_0x3bb080;
    r140 = hook_or_fn_0x3bc348(r1, @"itemID");
    if (!r140) goto label_0x3bb024;
    goto label_0x3bb040;

label_0x3bafec: ;
    r141 = hook_or_fn_0x4eab40();
    if (!r141) goto label_0x3bb110;
    r142 = [NSArray arrayWithObjects:&local_0xd8 count:1];
    goto label_0x3bb114;

label_0x3bb024: ;
    r143 = hook_or_fn_0x3bc348(r1, @"awemeID");
    r144 = [NSString class];
    r145 = DY_SDK_CALL(objc_opt_isKindOfClass, r143, r144);
    if (!(r145 & 1)) goto label_0x3bb07c;
    r146 = [(id)r143 length];
    if (!r146) goto label_0x3bb07c;
    r147 = [NSString stringWithFormat:@"https://www.douyin.com/video/%@"];
    r148 = [(id)r147 length];
    if (!r148) goto label_0x3bb0b4;
    r149 = [UIPasteboard generalPasteboard];
    r150 = [(id)r149 setString:r147];
    goto label_0x3bb0c0;

label_0x3bb0b4: ;

label_0x3bb0c0: ;
    r151 = hook_or_fn_0x3ba01c();
    goto label_0x3bb2d8;

label_0x3bb0d0: ;
    r152 = [@selector(iconOnlyMode) isEqualToString:@"media_download_all"];
    if (!r152) goto label_0x3bb150;
    r153 = hook_or_fn_0x4ea998(r130, 1, @"media_download_all");
    r154 = [(id)r153 count];
    if (!r154) goto label_0x3bb210;
    r155 = hook_or_fn_0x4e972c(r153, @"快捷菜单·保存全部图片", r3);
    goto label_0x3bb220;
    r156 = NSArray0__struct.count;
    if (!r156) goto label_0x3bb134;
    r157 = hook_or_fn_0x4e972c(NSArray0__struct, @"快捷菜单·媒体下载", r3);
    goto label_0x3bb144;

label_0x3bb134: ;
    r158 = hook_or_fn_0x3ba01c(@"未找到可保存的媒体", 0, 4);
    goto label_0x3babbc;

label_0x3bb150: ;
    r159 = [(id)arg0 isEqualToString:@"save_cover"];
    if (!r159) goto label_0x3bb1b0;
    r160 = hook_or_fn_0x4ead04(r130, @"save_cover");
    if (!r160) goto label_0x3bb228;
    r161 = [NSArray arrayWithObjects:&local_0xd0 count:1];
    r162 = hook_or_fn_0x4e972c(r161, @"快捷菜单·保存封面", r3, 1);
    goto label_0x3bb238;

label_0x3bb1b0: ;
    r163 = [(id)arg0 isEqualToString:@"save_audio"];
    if (!r163) goto label_0x3bb148;
    r164 = hook_or_fn_0x4eadf4(r130, @"save_audio");
    if (!r164) goto label_0x3bb240;
    r165 = [NSArray arrayWithObjects:&local_0xc8 count:1];
    r166 = hook_or_fn_0x4e972c(r165, @"快捷菜单·下载音频", r3, 1);
    goto label_0x3bb250;

label_0x3bb210: ;
    r167 = hook_or_fn_0x3ba01c(@"未找到可保存的图片", 0, 4);
    goto label_0x3bb148;

label_0x3bb228: ;
    r168 = hook_or_fn_0x3ba01c(@"未找到封面地址", 0, 3);
    goto label_0x3bb148;

label_0x3bb240: ;
    r169 = hook_or_fn_0x3ba01c(@"未找到可下载的音频", 0, 3);
    goto label_0x3bb148;

label_0x3bb258: ;
    if (w1 != 1) goto label_0x3bb304;
    r170 = DY_SDK_CALL(objc_begin_catch);
    r171 = DY_SDK_CALL(objc_end_catch, r170);

label_0x3bb26c: ;
    if (!r1) goto label_0x3bb2f4;
    r172 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance));
    if (!(r172 & 1)) goto label_0x3bb2ac;
    r173 = [DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager") shareInstance];
    goto label_0x3bb2b0;

label_0x3bb2ac: ;

label_0x3bb2b0: ;
    r174 = DY_SDK_CALL(NSSelectorFromString, @"showLongPressPanelWithModel:configuration:hasMask:completion:");
    if (!0) goto label_0x3bb2f0;
    r175 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r174);
    if (!(r175 & 1)) goto label_0x3bb2f0;
    r176 = objc_msgSend(0, r174, r1);
    goto label_0x3babbc;
    if (r174 != 1) goto label_0x3bb304;
    r177 = DY_SDK_CALL(objc_begin_catch, 0, r174, r1, 0);
    r178 = DY_SDK_CALL(objc_end_catch, r177, r174, r1, 0);

label_0x3bb2f4: ;
    goto label_0x3ba7e4;

label_0x3bb304: ;
    r179 = __Unwind_Resume();

label_0x3ba5bc: ;
label_0x3ba61c: ;
label_0x3ba650: ;
label_0x3ba680: ;
label_0x3ba6bc: ;
label_0x3ba898: ;
label_0x3ba8a0: ;
label_0x3ba8b4: ;
label_0x3ba8d0: ;
label_0x3ba90c: ;
label_0x3baaf8: ;
label_0x3bab14: ;
label_0x3bab44: ;
label_0x3babb8: ;
label_0x3babbc: ;
label_0x3bada4: ;
label_0x3bade8: ;
label_0x3badfc: ;
label_0x3bae88: ;
label_0x3baeb8: ;
label_0x3baec0: ;
label_0x3baf8c: ;
label_0x3bafb8: ;
label_0x3bb040: ;
label_0x3bb07c: ;
label_0x3bb080: ;
label_0x3bb0c4: ;
label_0x3bb110: ;
label_0x3bb114: ;
label_0x3bb118: ;
label_0x3bb144: ;
label_0x3bb148: ;
label_0x3bb220: ;
label_0x3bb238: ;
label_0x3bb250: ;
label_0x3bb2d8: ;
label_0x3bb2f0: ;
label_0x3bb2fc: ;
    return (DYVal)DYVal();
}

// [0x3bb308..0x3bb44c] // Refs: DAIVideoExtractor
DYVal hook_or_fn_0x3bb308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = [@[@"model", @"awemeModel", @"currentAwemeModel", @"currentPlayModel"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r1) goto label_0x3bb384;

label_0x3bb344: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3bb354;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"model", @"awemeModel", @"currentAwemeModel", @"currentPlayModel"]);

label_0x3bb354: ;
    r3 = hook_or_fn_0x3bc348(arg0, v8[0]);
    if (r3) goto label_0x3bb41c;
    if ((0 + 1) < r1) goto label_0x3bb348;
    r4 = [@[@"model", @"awemeModel", @"currentAwemeModel", @"currentPlayModel"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r4) goto label_0x3bb344;

label_0x3bb384: ;
    r5 = [(id)arg0 parentViewController];
    if (!r5) goto label_0x3bb40c;
    r6 = [@[@"model", @"awemeModel", @"currentAwemeModel"] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r6) goto label_0x3bb40c;

label_0x3bb3bc: ;
    if ((*v8) == (*v8)) goto label_0x3bb3cc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"model", @"awemeModel", @"currentAwemeModel"]);
    r8 = [(id)arg0 parentViewController];
    r9 = hook_or_fn_0x3bc348(r8, (*v8)[0]);
    if (r9) goto label_0x3bb420;
    if ((0 + 1) < r6) goto label_0x3bb3c0;
    r10 = [@[@"model", @"awemeModel", @"currentAwemeModel"] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r10) goto label_0x3bb3bc;
    r11 = [DAIVideoExtractor currentVisibleAwemeModel];

label_0x3bb41c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3bb448;
    return v0;

label_0x3bb448: ;

label_0x3bb348: ;
label_0x3bb3c0: ;
label_0x3bb3cc: ;
label_0x3bb40c: ;
label_0x3bb420: ;
    return (DYVal)DYVal();
}

// [0x3bb44c..0x3bb49c]
DYVal hook_or_fn_0x3bb44c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    g_data_0x88bec8 = 0;
    r1 = hook_or_fn_0x3bf8bc(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x3beb88(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3bb500(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x48212c(r3, arg1, arg2, arg3);
    if (!arg0) goto label_0x3bb494;
    if (!g_data_0x88bec8) goto label_0x3bb494;
    return hook_or_fn_0x3ba01c(@"已退出直播清屏", 0, 2, arg3);

label_0x3bb494: ;
    return v0;
}

// [0x3bb49c..0x3bb500] // Refs: NSTimer
DYVal hook_or_fn_0x3bb49c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v4;
    r1 = hook_or_fn_0x3beb88(arg0, arg1, arg2, arg3);
    if (g_data_0x88bec8 != 1) goto label_0x3bb4f8;
    r2 = hook_or_fn_0x3bec78(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x3bf8bc(r2, arg1, arg2, arg3);
    r4 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:__global_block_0x3bf8f0 block:v4];
    g_data_0x88f390 = r4;
    return g_data_0x88f390;

label_0x3bb4f8: ;
    return hook_or_fn_0x3bf8bc();
}

// [0x3bb500..0x3bba9c] // Keys: DYInsEnhancedMore_FloatPosX, DYInsEnhancedMore_FloatPosY | Refs: AWELiveNewPreStreamViewController, AWEPlayInteractionViewController, DAIVideoExtractor, DIInsEnhancedMoreFloatButton
DYVal hook_or_fn_0x3bb500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x30, local_0x38, local_0x8;
    DYVal v0, v2, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [DAIVideoExtractor activeKeyWindow];
    if (!r1) goto label_0x3bb558;
    r2 = hook_or_fn_0x3bd57c(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3bb560;
    g_data_0x88f650 = (g_data_0x88f650 + 1);
    goto label_0x3bb648;

label_0x3bb558: ;
    goto label_0x3bb5fc;
    r3 = [(id)r1 isHidden];
    if ((r3 & 1)) goto label_0x3bb5cc;
    r4 = [(id)r1 alpha];
    if (d0 ls 0.05) goto label_0x3bb5cc;
    r5 = hook_or_fn_0x3bd74c(r1);
    if ((r5 & 1)) goto label_0x3bb5cc;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController")) goto label_0x3bb5cc;
    r6 = [(id)r1 rootViewController];
    r7 = hook_or_fn_0x3bd834(r6, r1, DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if (!(r7 & 1)) goto label_0x3bb5d0;
    goto label_0x3bb600;
    r8 = [(id)r1 isHidden];
    if ((r8 & 1)) goto label_0x3bb5f4;
    r9 = [(id)r1 alpha];
    if (d0 ls 1[0x370]) goto label_0x3bb5f4;
    r10 = hook_or_fn_0x3bd74c(r1, r1, DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if (!(r10 & 1)) goto label_0x3bb824;

label_0x3bb5f4: ;

label_0x3bb5fc: ;
    if (g_data_0x88bec8 != 1) goto label_0x3bb648;
    g_data_0x88f650 = (g_data_0x88f650 + 1);
    r11 = DY_SDK_CALL(dispatch_time, 0, 0x26be3680);
    r12 = DY_SDK_CALL(dispatch_after, r11, dispatch_main_q, &local_0x38);

label_0x3bb648: ;
    if (g_data_0x88bec7 == 1) goto label_0x3bb668;
    r13 = [(id)g_data_0x88f360 setHidden:v2];

label_0x3bb668: ;
    r14 = hook_or_fn_0x3bdcf8();
    r15 = hook_or_fn_0x3bdcf8(r14);
    r16 = hook_or_fn_0x3bdcf8(r15);
    if (!(r16 & 1)) goto label_0x3bb78c;
    if (!r1) goto label_0x3bb7a8;
    if (!(v8 & 1)) goto label_0x3bb7a8;
    if (!g_data_0x88f3a8) goto label_0x3bb7b0;
    r17 = [(id)g_data_0x88f3a8 refreshVisualStyle];
    r18 = NSUserDefaults.standardUserDefaults;
    r19 = [(id)r18 objectForKey:@"DYInsEnhancedMore_FloatPosX"];
    r20 = [(id)r18 objectForKey:@"DYInsEnhancedMore_FloatPosY"];
    if (!r19) goto label_0x3bba20;
    if (!r20) goto label_0x3bba20;
    r21 = [(id)g_data_0x88f3a8 bounds];
    r22 = DY_SDK_CALL(CGRectGetWidth, r21, @"DYInsEnhancedMore_FloatPosY");
    r23 = [(id)g_data_0x88f3a8 bounds];
    r24 = DY_SDK_CALL(CGRectGetHeight, r23, @"DYInsEnhancedMore_FloatPosY");
    r25 = [(id)r1 safeAreaInsets];
    r26 = [(id)r1 safeAreaInsets];
    r27 = [(id)r1 bounds];
    r28 = DY_SDK_CALL(CGRectGetWidth, r27, @"DYInsEnhancedMore_FloatPosY");
    r29 = [(id)r19 doubleValue];
    r30 = [(id)r1 bounds];
    r31 = DY_SDK_CALL(CGRectGetHeight, r30, @"DYInsEnhancedMore_FloatPosY");
    r32 = [(id)r20 doubleValue];
    r33 = [(id)g_data_0x88f3a8 setCenter:@"DYInsEnhancedMore_FloatPosY"];
    goto label_0x3bba20;

label_0x3bb78c: ;
    r34 = [(id)g_data_0x88f3a8 removeFromSuperview];
    g_data_0x88f3a8 = 0;
    goto label_0x3bba6c;
    r35 = [(id)g_data_0x88f3a8 setHidden:1];
    goto label_0x3bba6c;

label_0x3bb7b0: ;
    r36 = hook_or_fn_0x3bc848();
    r37 = NSUserDefaults.standardUserDefaults;
    r38 = [(id)r37 objectForKey:@"DYInsEnhancedMore_FloatPosX"];
    r39 = [(id)r37 objectForKey:@"DYInsEnhancedMore_FloatPosY"];
    if (!r38) goto label_0x3bb854;
    r40 = [(id)r38 doubleValue];
    if (!r39) goto label_0x3bb868;
    r41 = [(id)r39 doubleValue];
    goto label_0x3bb878;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController")) goto label_0x3bb5f8;
    r42 = [(id)r1 rootViewController];
    r43 = hook_or_fn_0x3bda64(r42, r1, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"));
    goto label_0x3bb5f8;
    r44 = [(id)r1 bounds];
    if (r39) goto label_0x3bb818;
    r45 = [(id)r1 bounds];

label_0x3bb878: ;
    r46 = [DIInsEnhancedMoreFloatButton buttonWithType:0];
    r47 = [(id)r46 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r48 = [(id)r46 setCenter:0];
    r49 = [(id)r46 layer];
    r50 = [(id)r49 setZPosition:0];
    r51 = hook_or_fn_0x3bdd3c(r49, 0);
    r52 = hook_or_fn_0x3bdd78(r51, 0);
    if (!r52) goto label_0x3bb8ec;
    goto label_0x3bb908;

label_0x3bb8ec: ;
    r53 = [UIBlurEffect effectWithStyle:10];
    r54 = [[UIVisualEffectView alloc] initWithEffect:r53];
    r55 = [(id)r46 bounds];
    r56 = [(id)r54 setFrame:CGRectMake(d0, d1, d2, d3)];
    r57 = [(id)r54 setAutoresizingMask:18];
    r58 = [(id)r54 setUserInteractionEnabled:0];
    r59 = [(id)r46 addSubview:r54];
    r60 = [(id)r46 setBlurBg:r54];
    r61 = [[UIImageView alloc] initWithFrame:CGRectMake(7, 7, 28, 28)];
    r62 = [(id)r61 setUserInteractionEnabled:0];
    r63 = [(id)r46 addSubview:r61];
    r64 = [(id)r46 setIconIV:r61];
    r65 = [(id)r46 refreshVisualStyle];
    *&local_0x30 = /* weak */ r46;
    r66 = [UIAction actionWithHandler:&local_0x8];
    r67 = [(id)r46 addAction:r66 forControlEvents:64];
    r68 = [[UIPanGestureRecognizer alloc] initWithTarget:r46 action:@selector(handleFloatPan:)];
    r69 = [(id)r46 addGestureRecognizer:r68];
    g_data_0x88f3a8 = r46;
    r70 = [(id)g_data_0x88f3a8 superview];
    if (r70 == r1) goto label_0x3bba58;
    r71 = [(id)g_data_0x88f3a8 removeFromSuperview];
    r72 = [(id)r1 addSubview:g_data_0x88f3a8];

label_0x3bba58: ;
    r73 = [(id)g_data_0x88f3a8 setHidden:0];
    r74 = [(id)r1 bringSubviewToFront:g_data_0x88f3a8];
    r75 = hook_or_fn_0x4774c4(r74, g_data_0x88f3a8);
    return v30;
    goto label_0x3bba88;

label_0x3bba88: ;
    r76 = __Unwind_Resume(v0);

label_0x3bb560: ;
label_0x3bb5cc: ;
label_0x3bb5d0: ;
label_0x3bb5f8: ;
label_0x3bb600: ;
label_0x3bb7a8: ;
label_0x3bb818: ;
label_0x3bb824: ;
label_0x3bb854: ;
label_0x3bb868: ;
label_0x3bb908: ;
label_0x3bba20: ;
label_0x3bba6c: ;
    return (DYVal)DYVal();
}

// [0x3bba9c..0x3bbafc]
DYVal hook_or_fn_0x3bba9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v0;
    r1 = hook_or_fn_0x3bc5c4(g_data_0x88f368, arg1, arg2, arg3);
    if (!g_data_0x88f360) goto label_0x3bbaf4;
    r2 = hook_or_fn_0x3bc6bc(r1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = [(id)g_data_0x88f360 setTransform:&local_0x0];
    r5 = hook_or_fn_0x3bc730(r4, arg1, &local_0x0, arg3);
    r6 = [(id)g_data_0x88f360 setAlpha:8];

label_0x3bbaf4: ;
    return v0;
}

// [0x3bbafc..0x3bc304] // Keys: DYInsCleanHideAuthorInfo, DYInsCleanHideBottomTabBar, DYInsCleanHideDanmaku, DYInsCleanHideProgress | Refs: DAIVideoExtractor, NSHashTable, NSMutableArray, NSNumber
DYVal hook_or_fn_0x3bbafc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106;
    DYVal local_0x160, local_0x1e0, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d13 = 0.0, d14 = 0.0, d8 = 0.0;
    if (g_data_0x88bec7 != 1) goto label_0x3bc2ec;
    r1 = [DAIVideoExtractor activeKeyWindow];
    r2 = [(id)r1 rootViewController];
    r3 = [(id)r2 presentedViewController];
    if (r3) goto label_0x3bc2e8;
    r4 = [NSMutableArray array];
    r5 = UIApplication.sharedApplication;
    r6 = [(id)r5 connectedScenes];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (!r7) goto label_0x3bbc7c;

label_0x3bbbc0: ;

label_0x3bbbc4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3bbbd4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x3bbbd4: ;
    r9 = [UIWindowScene class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x3bbc64;
    r11 = [v8[0] windows];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r12) goto label_0x3bbc60;

label_0x3bbc14: ;
    if ((*v8) == (*v8)) goto label_0x3bbc24;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x3bbc24: ;
    r14 = [v8[0] isHidden];
    if ((r14 & 1)) goto label_0x3bbc48;
    r15 = [v8[0] windowLevel];
    if (d0 != d8) goto label_0x3bbc48;
    r16 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r12) goto label_0x3bbc18;
    r17 = [(id)r11 countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r17) goto label_0x3bbc14;
    if ((0 + 1) < r7) goto label_0x3bbbc4;
    r18 = [(id)r6 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (r18) goto label_0x3bbbc0;
    r19 = [(id)r4 count];
    if (!r1) goto label_0x3bbc94;
    if (r19) goto label_0x3bbc94;
    r20 = [(id)r4 addObject:r1];

label_0x3bbc94: ;
    r21 = [(id)r4 count];
    if (!r21) goto label_0x3bc2a4;
    r22 = [(id)r4 lastObject];
    r23 = [(id)r4 removeLastObject];
    if (r22 == g_data_0x88f360) goto label_0x3bbe30;
    r24 = [(id)r22 isDescendantOfView:g_data_0x88f360];
    if ((r24 & 1)) goto label_0x3bbe30;
    r25 = [(id)r22 class];
    r26 = DY_SDK_CALL(NSStringFromClass, r25, g_data_0x88f360);
    r27 = [(id)r26 hasPrefix:@"DKPrompt"];
    if ((r27 & 1)) goto label_0x3bbe2c;
    r28 = [(id)r26 isEqualToString:@"DIInsEnhancedMoreMenuOverlay"];
    if ((r28 & 1)) goto label_0x3bbe2c;
    if (!r22) goto label_0x3bbdc8;
    if (r22 == g_data_0x88f360) goto label_0x3bbdc8;
    r29 = [(id)r22 isDescendantOfView:g_data_0x88f360];
    if ((r29 & 1)) goto label_0x3bbdc8;
    r30 = [(id)r22 class];
    r31 = DY_SDK_CALL(NSStringFromClass, r30, g_data_0x88f360);
    r32 = [(id)r31 hasPrefix:@"TTPlayer"];
    if ((r32 & 1)) goto label_0x3bbdc4;
    r33 = [(id)r31 hasPrefix:@"TTMetal"];
    if ((r33 & 1)) goto label_0x3bbdc4;
    r34 = [(id)r31 hasPrefix:@"AVPlayer"];
    if ((r34 & 1)) goto label_0x3bbdc4;
    r35 = [(id)r31 hasPrefix:@"DKPrompt"];
    if ((r35 & 1)) goto label_0x3bbdc4;
    r36 = [(id)r31 isEqualToString:@"DIInsEnhancedMoreMenuOverlay"];
    if ((r36 & 1)) goto label_0x3bbdc4;
    r37 = [(id)r31 containsString:@"FeedTableView"];
    if ((r37 & 1)) goto label_0x3bbdc4;
    r38 = [(id)r31 containsString:@"FeedViewCell"];
    if (!(r38 & 1)) goto label_0x3bbe38;
    r39 = [(id)r22 subviews];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r40) goto label_0x3bbe28;

label_0x3bbdf4: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x3bbe04;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x3bbe04: ;
    r42 = [(id)r4 addObject:v8[0]];
    if ((0 + 1) < r40) goto label_0x3bbdf8;
    r43 = [(id)r39 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (r43) goto label_0x3bbdf4;
    goto label_0x3bbcc0;

label_0x3bbe38: ;
    if (g_data_0x88f638 != -1) goto label_0x3bc274;

label_0x3bbe48: ;
    r44 = hook_or_fn_0x3bc3b4(@"DYInsCleanHideTopBar");
    r45 = hook_or_fn_0x3bc3b4(@"DYInsCleanHideBottomTabBar");
    r46 = hook_or_fn_0x3bc3b4(@"DYInsCleanHideProgress");
    r47 = hook_or_fn_0x3bc3b4(@"DYInsCleanHideDanmaku");
    r48 = hook_or_fn_0x3bc3b4(@"DYInsCleanHideAuthorInfo");
    r49 = hook_or_fn_0x3bc3b4(@"DYInsCleanHideRightBar");
    if (!r44) goto label_0x3bbebc;
    r50 = hook_or_fn_0x3bc418(r22, g_data_0x88f608);
    if ((r50 & 1)) goto label_0x3bbfc4;

label_0x3bbebc: ;
    if (!r45) goto label_0x3bbed4;
    r51 = hook_or_fn_0x3bc418(r22, g_data_0x88f610);
    if ((r51 & 1)) goto label_0x3bbfc4;

label_0x3bbed4: ;
    if (!r46) goto label_0x3bbf3c;
    r52 = hook_or_fn_0x3bc418(r22, g_data_0x88f618);
    if ((r52 & 1)) goto label_0x3bbfc4;
    r53 = [(id)r39 containsString:@"ProgressContainer"];
    if ((r53 & 1)) goto label_0x3bbfc4;
    r54 = [(id)r39 containsString:@"ProgressSlider"];
    if ((r54 & 1)) goto label_0x3bbfc4;
    r55 = [(id)r39 containsString:@"ProgressTime"];
    if ((r55 & 1)) goto label_0x3bbfc4;
    r56 = [(id)r39 containsString:@"PlayInteractionProgress"];
    if ((r56 & 1)) goto label_0x3bbfc4;

label_0x3bbf3c: ;
    r57 = hook_or_fn_0x3bc418(r22, g_data_0x88f620);
    if ((r57 & 1)) goto label_0x3bbf58;
    r58 = [(id)r39 containsString:@"Danmaku"];
    if (!(r58 & 1)) goto label_0x3bbf68;
    if (!(r47 & 1)) goto label_0x3bbdcc;
    goto label_0x3bbfcc;

label_0x3bbf68: ;
    if (!r48) goto label_0x3bbf80;
    r59 = hook_or_fn_0x3bc418(r22, g_data_0x88f628);
    if ((r59 & 1)) goto label_0x3bbfc4;

label_0x3bbf80: ;
    if (!r49) goto label_0x3bbf98;
    r60 = hook_or_fn_0x3bc418(r22, g_data_0x88f630);
    if ((r60 & 1)) goto label_0x3bbfc4;

label_0x3bbf98: ;
    if (g_data_0x88f648 != -1) goto label_0x3bc28c;

label_0x3bbfa8: ;
    r61 = hook_or_fn_0x3bc418(r22, g_data_0x88f640);
    if (!r61) goto label_0x3bbdc4;
    if (!(r49 & 1)) goto label_0x3bc1bc;
    if (r22 == g_data_0x88f360) goto label_0x3bbe28;
    r62 = [(id)r22 isDescendantOfView:g_data_0x88f360];
    if ((r62 & 1)) goto label_0x3bbe28;
    if (g_data_0x88f350) goto label_0x3bc018;
    r63 = [NSHashTable weakObjectsHashTable];
    g_data_0x88f350 = r63;
    r64 = [(id)r22 class];
    r65 = DY_SDK_CALL(NSStringFromClass, r64, g_data_0x88f640, g_data_0x88f360);
    r66 = [(id)r65 isEqualToString:@"AWENormalModeTabBar"];
    if ((r66 & 1)) goto label_0x3bc0b8;
    r67 = [(id)r65 isEqualToString:@"AWEBaseTabBar"];
    if ((r67 & 1)) goto label_0x3bc0b8;
    r68 = [(id)r65 isEqualToString:@"AWEFakeTabBar"];
    if ((r68 & 1)) goto label_0x3bc0b8;
    r69 = [(id)r65 isEqualToString:@"UITabBar"];
    if ((r69 & 1)) goto label_0x3bc0b8;
    r70 = [(id)r65 isEqualToString:@"_UIBottomTabBarGroupView"];
    if ((r70 & 1)) goto label_0x3bc0b8;
    r71 = [(id)r65 isEqualToString:@"DIInsLiquidGlassTabBarView"];
    if ((r71 & 1)) goto label_0x3bc0b8;
    r72 = [(id)r65 isEqualToString:@"DKGlassTabBarView"];
    if (!(r72 & 1)) goto label_0x3bc234;

label_0x3bc0b8: ;
    r73 = [(id)g_data_0x88f350 containsObject:r22];
    if ((r73 & 1)) goto label_0x3bc188;
    r74 = [(id)r22 isHidden];
    r75 = [NSNumber numberWithBool:r74];
    r76 = DY_SDK_CALL(objc_setAssociatedObject, r22, 0x88bece, r75, 1);
    r77 = [(id)r22 alpha];
    r78 = [NSNumber numberWithDouble:d0];
    r79 = DY_SDK_CALL(objc_setAssociatedObject, r22, 0x88becf, r78, 1);
    r80 = [(id)g_data_0x88f350 addObject:r22];
    if (!(1 & 1)) goto label_0x3bc188;
    r81 = [(id)r22 isHidden];
    if ((r81 & 1)) goto label_0x3bc188;
    if (g_data_0x88f358) goto label_0x3bc180;
    r82 = [NSHashTable weakObjectsHashTable];
    g_data_0x88f358 = r82;
    r83 = [(id)g_data_0x88f358 addObject:r22];
    r84 = [(id)r22 isHidden];
    if ((r84 & 1)) goto label_0x3bc194;
    r85 = [(id)r22 setHidden:1];

label_0x3bc194: ;
    if (!(1 & 1)) goto label_0x3bbe28;
    r86 = [(id)r22 alpha];
    if (d0 <= d13) goto label_0x3bbe28;
    r87 = [(id)r22 setAlpha:0.0];
    goto label_0x3bbe28;

label_0x3bc1bc: ;
    r88 = [(id)r22 window];
    if (r88) goto label_0x3bc1e4;
    r89 = [DAIVideoExtractor activeKeyWindow];
    if (!r89) goto label_0x3bc24c;
    r90 = [(id)r89 bounds];
    r91 = DY_SDK_CALL(CGRectGetWidth, r90);
    r92 = [(id)r22 bounds];
    r93 = [(id)r22 convertRect:r89 toView:v3];
    r94 = DY_SDK_CALL(CGRectGetMidX, r89, r89);
    if (d0 <= (d8 * d14)) goto label_0x3bbf58;
    r95 = DY_SDK_CALL(CGRectGetWidth, r94, r89);
    goto label_0x3bbf58;

label_0x3bc234: ;
    r96 = [UITabBar class];
    r97 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r96);
    goto label_0x3bc0bc;
    r98 = UIScreen.mainScreen;
    r99 = [(id)r98 bounds];
    r100 = DY_SDK_CALL(CGRectGetWidth, r99, r96);
    r101 = [(id)r22 frame];
    goto label_0x3bc204;

label_0x3bc274: ;
    r102 = DY_SDK_CALL(dispatch_once, 0x88f638, __global_block_0x3bc4f4);
    goto label_0x3bbe48;

label_0x3bc28c: ;
    r103 = DY_SDK_CALL(dispatch_once, 0x88f648, __global_block_0x3bc4b8);
    goto label_0x3bbfa8;

label_0x3bc2a4: ;
    if (!g_data_0x88f360) goto label_0x3bc2e0;
    r104 = [(id)g_data_0x88f360 superview];
    if (!r104) goto label_0x3bc2e0;
    r105 = [(id)g_data_0x88f360 superview];
    r106 = [(id)r105 bringSubviewToFront:g_data_0x88f360];
    if ((*stack_chk_guard) != v8) goto label_0x3bc300;
    return r1;

label_0x3bc300: ;

label_0x3bbc18: ;
label_0x3bbc48: ;
label_0x3bbc60: ;
label_0x3bbc64: ;
label_0x3bbc7c: ;
label_0x3bbcc0: ;
label_0x3bbdc4: ;
label_0x3bbdc8: ;
label_0x3bbdcc: ;
label_0x3bbdf8: ;
label_0x3bbe28: ;
label_0x3bbe2c: ;
label_0x3bbe30: ;
label_0x3bbf58: ;
label_0x3bbfc4: ;
label_0x3bbfcc: ;
label_0x3bc018: ;
label_0x3bc0bc: ;
label_0x3bc180: ;
label_0x3bc188: ;
label_0x3bc1e4: ;
label_0x3bc204: ;
label_0x3bc24c: ;
label_0x3bc2e0: ;
label_0x3bc2e8: ;
label_0x3bc2ec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsEnhancedMoreMenuOverlay

@implementation DIInsEnhancedMoreMenuOverlay

// [0x3b4bf8..0x3b51c0]
- (id)initWithFrame:(CGRect)frame anchorRect:(CGRect)anchorRect interactionVC:(id)interactionVC explicitAweme:(id)explicitAweme liveMode:(BOOL)liveMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78;
    DYVal v0, v3, v4, v5;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, anchorRect, interactionVC, explicitAweme)];
    if (!r1) goto label_0x3b51a0;
    r1->_interactionVC = /* weak */ frame;
    r1->_explicitAweme = anchorRect;
    r1->_liveMode = interactionVC;
    r2 = [NSMutableArray array];
    r1->_rowViews = r2;
    r3 = [NSMutableArray array];
    r1->_dividerViews = r3;
    r1->_draggingIndex = 9223372036854775807;
    r4 = [(id)r1 bounds];
    r5 = [[UIView alloc] initWithFrame:CGRectMake(frame, anchorRect, interactionVC, explicitAweme)];
    r1->_dimView = r5;
    r6 = [UIColor colorWithWhite:frame alpha:anchorRect];
    r7 = [r1->_dimView setBackgroundColor:r6];
    r8 = [r1->_dimView setAlpha:0.0];
    r9 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(dismissAnimated)];
    r10 = [r1->_dimView addGestureRecognizer:r9];
    r11 = [(id)r1 addSubview:r1->_dimView];
    r12 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.2, interactionVC, explicitAweme)];
    r1->_shadowHost = r12;
    r13 = [UIColor clearColor];
    r14 = [r1->_shadowHost setBackgroundColor:r13];
    r15 = [UIColor blackColor];
    r16 = [(id)r15 CGColor];
    r17 = [r1->_shadowHost layer];
    r18 = [(id)r17 setShadowColor:r16];
    r19 = [r1->_shadowHost layer];
    r20 = [(id)r19 setShadowOpacity:r16];
    r21 = [r1->_shadowHost layer];
    r22 = [(id)r21 setShadowRadius:r16];
    r23 = [r1->_shadowHost layer];
    r24 = [(id)r23 setShadowOffset:r16];
    r25 = [(id)r1 addSubview:r1->_shadowHost];
    r26 = hook_or_fn_0x3bdd3c(r25, frame, r1->_shadowHost, @selector(dismissAnimated));
    r27 = hook_or_fn_0x3bdd78(r26, frame, r1->_shadowHost, @selector(dismissAnimated));
    if (!r27) goto label_0x3b4f9c;
    r28 = [[DKGlassFlexView alloc] initWithEffect:r27];
    r29 = [(id)r28 setFlexSourceView:r1->_shadowHost];
    r30 = [(id)r28 layer];
    r31 = [(id)r30 setCornerRadius:26];
    r32 = [(id)r28 layer];
    r33 = [(id)r32 setCornerCurve:(*kCACornerCurveContinuous)];
    r34 = hook_or_fn_0x038560(r32, 26, 0, 0);
    if (!r34) goto label_0x3b4ef8;
    r35 = [UICornerRadius fixedRadius:0];
    r36 = [UICornerConfiguration configurationWithUniformRadius:r35];
    r37 = [(id)r28 setCornerConfiguration:r36];

label_0x3b4ef8: ;
    if (r26 != 1) goto label_0x3b5030;
    r38 = [(id)r28 setOverrideUserInterfaceStyle:0];
    r39 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r40 = [(id)r28 contentView];
    r41 = [(id)r40 setBackgroundColor:r39];
    r42 = [(id)r28 layer];
    r43 = [(id)r42 setBorderWidth:0.6];
    r44 = [UIColor colorWithWhite:r39 alpha:v3];
    goto label_0x3b5094;
    r45 = [[r40[0xba8] alloc] initWithFrame:CGRectMake(1, 0.22, 0.0705882, 0.32)];
    r46 = [DAITheme cardBg];
    r47 = [(id)r45 setBackgroundColor:r46];
    r48 = [(id)r45 layer];
    r49 = [(id)r48 setCornerRadius:24];
    r50 = [(id)r45 layer];
    r51 = [(id)r50 setCornerCurve:(*kCACornerCurveContinuous)];
    r52 = [(id)r45 layer];
    r53 = [(id)r52 setBorderWidth:0.7];
    goto label_0x3b5088;

label_0x3b5030: ;
    r54 = [UIColor clearColor];
    r55 = [(id)r45 contentView];
    r56 = [(id)r55 setBackgroundColor:r54];
    r57 = [(id)r45 layer];
    r58 = [(id)r57 setBorderWidth:0.6];

label_0x3b5088: ;
    r59 = [(id)v0 cardBorder];

label_0x3b5094: ;
    r60 = [(id)v0 CGColor];
    r61 = [(id)r45 layer];
    r62 = [(id)r61 setBorderColor:r60];
    r63 = [(id)r45 setClipsToBounds:1];
    r1->_cardHost = r45;
    r64 = [r1->_shadowHost addSubview:r1->_cardHost];
    r65 = [[UIScrollView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r1->_scrollView = r65;
    r66 = [r1->_scrollView setShowsVerticalScrollIndicator:0];
    r67 = [r1->_scrollView setAlwaysBounceVertical:0];
    r68 = [UIColor clearColor];
    r69 = [r1->_scrollView setBackgroundColor:r68];
    r70 = [r1->_scrollView setClipsToBounds:1];
    r71 = [r1->_scrollView layer];
    r72 = [(id)r71 setCornerRadius:24];
    r73 = [r1->_scrollView layer];
    r74 = [(id)r73 setCornerCurve:(*kCACornerCurveContinuous)];
    r75 = [r1->_shadowHost addSubview:r1->_scrollView];
    r76 = [(id)r1 buildDisplayItems];
    r77 = [(id)r1 rebuildMenuRows];
    r78 = [(id)r1 layoutMenuCard];
    return r1;

label_0x3b4f9c: ;
label_0x3b51a0: ;
    return (id)DYVal();
}

// [0x3b51c0..0x3b51fc]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self layoutMenuCard];
    return;
}

// [0x3b51fc..0x3b5de4] // Keys: DYInsDefaultLiveQuality, DYInsLiveInRoomDuration, DYInsLiveInRoomDurationAttachMode, DYInsLiveMysteryRevealEnabled
- (void)buildDisplayItems {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123;
    DYVal local_0x100, local_0x140, local_0x1c0, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v0, v29, v8;
    double d10 = 0.0, d9 = 0.0;
    r1 = [NSMutableArray array];
    r2 = [self setDisplayItems:r1];
    r3 = [self liveMode];
    if (!r3) goto label_0x3b53e0;
    r4 = [NSMutableDictionary dictionary];
    (&local_0xd8[0x10])(&local_0xd8, @"live_clean_toggle", ((g_data_0x88bec8 != 0) ? @"退出直播清屏" : @"直播间清屏"), @"fullscreen");
    return;
    (&local_0xd8[0x10])(&local_0xd8, @"live_clean_options", @"清屏隐藏项", @"grid");
    return;
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 integerForKey:@"DYInsDefaultLiveQuality"];
    if (((r6 >> 63) & 1)) goto label_0x3b5328;
    r7 = [@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] count];
    if (r6 < r7) goto label_0x3b532c;

label_0x3b5328: ;

label_0x3b532c: ;
    r8 = [@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] objectAtIndexedSubscript:0];
    r9 = [NSString stringWithFormat:@"画质 · %@"];
    (&local_0xd8[0x10])(&local_0xd8, @"live_quality", r9, @"sparkles");
    return;
    r10 = [DIProLiveRecorder shared];
    r11 = [(id)r10 recording];
    if (!r11) goto label_0x3b5480;
    r12 = DY_SDK_CALL(CACurrentMediaTime, r11, @"live_quality", r9, @"sparkles");
    r13 = [(id)r10 startAt];
    r14 = [NSString stringWithFormat:@"停止录制 · %02ld:%02ld"];
    goto label_0x3b5488;

label_0x3b53e0: ;
    r15 = [self explicitAweme];
    if (r15) goto label_0x3b5424;
    r16 = [self interactionVC];
    r17 = hook_or_fn_0x3bb308(r16);
    if (!r17) goto label_0x3b5904;

label_0x3b5424: ;
    r18 = hook_or_fn_0x4e303c(r17);
    if (!r18) goto label_0x3b5544;
    r19 = hook_or_fn_0x4ea7a8(r18);
    if (!r19) goto label_0x3b554c;
    r20 = [(id)r18 objectForKeyedSubscript:@"images"];
    r21 = [(id)r20 count];
    goto label_0x3b5918;

label_0x3b5480: ;
    (r20[0x10])(r20, @"live_record_toggle", @"直播录制 · 开始", @"reels");
    return;
    r22 = [DAIConfig shared];
    r23 = [(id)r22 liveLocalGiftEnabled];
    (r20[0x10])(r20, @"live_local_gift", ((r23 != 0) ? @"本地模拟刷礼 · 已开" : @"本地模拟刷礼"), @"like");
    return;
    r24 = DKPrefBool(@"DYInsLiveInRoomDuration", @"live_local_gift", ((r23 != 0) ? @"本地模拟刷礼 · 已开" : @"本地模拟刷礼"), @"like");
    r25 = [r18[0xb90] standardUserDefaults];
    r26 = [(id)r25 integerForKey:@"DYInsLiveInRoomDurationAttachMode"];
    if (!r24) goto label_0x3b5538;
    if (r26 != 1) goto label_0x3b555c;
    goto label_0x3b5574;

label_0x3b5538: ;
    goto label_0x3b5574;

label_0x3b5544: ;
    goto label_0x3b590c;

label_0x3b554c: ;
    goto label_0x3b5918;

label_0x3b555c: ;

label_0x3b5574: ;
    r27 = [0[0xb88] stringWithFormat:@"开播时长 · %@"];
    (r20[0x10])(r20, @"live_duration_opt", r27, @"clock");
    return;
    (r20[0x10])(r20, @"live_analysis", @"直播数据分析", @"sparkles");
    return;
    r28 = [r18[0xb90] standardUserDefaults];
    r29 = [(id)r28 boolForKey:@"DYInsLiveMysteryRevealEnabled"];
    if (!r29) goto label_0x3b5658;
    r30 = hook_or_fn_0x2046a4(r28, @"live_analysis", @"DYInsLiveMysteryRevealEnabled", @"sparkles");
    if (!r30) goto label_0x3b5628;
    r31 = [0[0xb88] stringWithFormat:@"本场神秘人 · %lu"];
    goto label_0x3b5630;

label_0x3b5628: ;

label_0x3b5630: ;
    r32 = (r20[0x10])(r20, @"live_mystery_roster", @"本场神秘人", @"eye");
    if (!r30) goto label_0x3b5658;
    r33 = [(id)g_data_0x88e948 allObjects];
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0x100) count:16];
    if (!r34) goto label_0x3b56ec;

label_0x3b5698: ;

label_0x3b569c: ;
    if ((*v8) == g_data_0x88e000) goto label_0x3b56ac;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);

label_0x3b56ac: ;
    r36 = [v8[0] active];
    if (!r36) goto label_0x3b56c8;
    r37 = [v8[0] scheduleActive];
    if ((r37 & 1)) goto label_0x3b56e4;
    if ((0 + 1) < r34) goto label_0x3b569c;
    r38 = [(id)r33 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0x100) count:16];
    if (r38) goto label_0x3b5698;

label_0x3b56e4: ;
    goto label_0x3b56f4;

label_0x3b56ec: ;
    r39 = (r20[0x10])(r20, @"live_timed_danmaku", @"直播定时弹幕", @"comment");
    r40 = hook_or_fn_0x190cc4(@"livePK.enabled", @"live_timed_danmaku", @"直播定时弹幕", @"comment");
    (r20[0x10])(r20, @"live_pk_bar", ((r40 != 0) ? @"PK 进度条 · 开" : @"PK 进度条 · 关"), @"grid");
    return;
    r41 = hook_or_fn_0x190cc4(@"seatAudience.enabled", @"live_pk_bar", ((r40 != 0) ? @"PK 进度条 · 开" : @"PK 进度条 · 关"), @"grid");
    (r20[0x10])(r20, @"live_seat_audience", ((r41 != 0) ? @"连线主播人数 · 开" : @"连线主播人数 · 关"), @"friends");
    return;
    r42 = hook_or_fn_0x1d695c(r20, @"live_seat_audience", ((r41 != 0) ? @"连线主播人数 · 开" : @"连线主播人数 · 关"), @"friends");
    r43 = (r20[0x10])(r20, @"live_auto_exit", ((r42 != 0) ? @"关播自动退出 · 开" : @"关播自动退出 · 关"), @"shield");
    r44 = hook_or_fn_0x1d6464(r43, @"live_auto_exit", ((r42 != 0) ? @"关播自动退出 · 开" : @"关播自动退出 · 关"), @"shield");
    r45 = [0[0xb88] stringWithFormat:@"直播定时 · %@"];
    r46 = (r20[0x10])(r20, @"live_sleep_timer", r45, @"clock");
    r47 = [DIMoreMenuDisplayItem new];
    r48 = [(id)r47 setConfigID:@"plugin_settings"];
    r49 = [(id)r47 setActionID:@"plugin_settings"];
    r50 = [(id)r47 setTitle:@"插件设置"];
    r51 = [(id)r47 setIconKey:@"sliders"];
    r52 = [(id)r47 setGroup:3];
    r53 = [(id)r17 setObject:r47 forKeyedSubscript:@"plugin_settings"];
    r54 = hook_or_fn_0x3b9cb0(r53, @"live_sleep_timer", r47, @"plugin_settings");
    r55 = [(id)r54 countByEnumeratingWithState:&local_0x90 objects:&local_0x1c0 count:16];
    if (!r55) goto label_0x3b58f0;

label_0x3b5888: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x3b5898;
    r56 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x3b5898: ;
    r57 = [(id)r17 objectForKeyedSubscript:v8[0]];
    if (!r57) goto label_0x3b58d4;
    r58 = [self displayItems];
    r59 = [(id)r58 addObject:r57];
    if ((0 + 1) < r55) goto label_0x3b588c;
    r60 = [(id)r54 countByEnumeratingWithState:&local_0x90 objects:&local_0x1c0 count:16];
    if (r60) goto label_0x3b5888;
    goto label_0x3b5dc4;

label_0x3b5904: ;

label_0x3b590c: ;
    r61 = hook_or_fn_0x3c0e68();
    r62 = [(id)r61 countByEnumeratingWithState:&local_0x50 objects:&local_0x140 count:16];
    if (!r62) goto label_0x3b5c80;

label_0x3b5950: ;

label_0x3b5954: ;
    if ((*v8) == (*v8)) goto label_0x3b5964;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r61);

label_0x3b5964: ;
    r64 = hook_or_fn_0x3c0f40(v8[0]);
    if (!r64) goto label_0x3b5c58;
    r65 = [(id)r64 objectForKeyedSubscript:@"group"];
    r66 = [(id)r65 integerValue];
    r67 = [v8[0] isEqualToString:@"media_download"];
    r68 = [DIMoreMenuDisplayItem new];
    r69 = [(id)r68 setConfigID:v8[0]];
    if (!r67) goto label_0x3b5ac4;
    r70 = [(id)r68 setActionID:@"media_download_main"];
    if (!0) goto label_0x3b5be4;
    r71 = hook_or_fn_0x4eb46c(0, @"media_download_main");
    r72 = [(id)r68 setTitle:((r71 == 0) ? @"保存当前图片" : r71)];
    r73 = [(id)r68 setIconKey:@"download"];
    r74 = [(id)r68 setGroup:r66];
    r75 = [self displayItems];
    r76 = [(id)r75 addObject:r68];
    if (!0) goto label_0x3b5bf0;
    r77 = [DIMoreMenuDisplayItem new];
    r78 = [(id)r77 setConfigID:v8[0]];
    r79 = [(id)r77 setActionID:@"media_download_all"];
    r80 = hook_or_fn_0x4eb570(0, @"media_download_all");
    r81 = [(id)r77 setTitle:((r80 == 0) ? @"保存全部图片" : r80)];
    r82 = [(id)r77 setIconKey:@"grid"];
    r83 = [(id)r77 setGroup:r66];
    r84 = [self displayItems];
    r85 = [(id)r84 addObject:r77];
    goto label_0x3b5c50;

label_0x3b5ac4: ;
    r86 = [(id)v0 setActionID:r80];
    r87 = [(id)r64 objectForKeyedSubscript:@"title"];
    r88 = [(id)r68 setTitle:((r87 == 0) ? r80 : r87)];
    r89 = [(id)r80 isEqualToString:@"clean_screen"];
    if (!r89) goto label_0x3b5b1c;
    if (!g_data_0x88bec7) goto label_0x3b5b1c;
    r90 = [(id)r68 setTitle:@"退出清屏"];

label_0x3b5b1c: ;
    r91 = [(id)r80 isEqualToString:@"auto_play"];
    if (!r91) goto label_0x3b5b50;
    r92 = hook_or_fn_0x3bc304(r91, @"auto_play");
    r93 = [(id)r68 setTitle:((r92 != 0) ? @"自动连播 · 开" : @"自动连播 · 关")];

label_0x3b5b50: ;
    r94 = [(id)r80 isEqualToString:@"speed_adjust"];
    if (!r94) goto label_0x3b5bac;
    if (d10 <= d9) goto label_0x3b5b9c;
    r95 = [NSString stringWithFormat:@"倍速  %.2gx"];
    r96 = [(id)r68 setTitle:r95];
    if (d10 <= d9) goto label_0x3b5bac;

label_0x3b5bac: ;
    r97 = [(id)r64 objectForKeyedSubscript:@"icon"];
    r98 = [(id)r68 setIconKey:((r97 == 0) ? @"sparkles" : r97)];
    goto label_0x3b5c30;

label_0x3b5be4: ;
    if (!(1 & 1)) goto label_0x3b5bf8;
    goto label_0x3b5c10;
    goto label_0x3b5c54;

label_0x3b5bf8: ;
    r99 = hook_or_fn_0x4eb428(0);

label_0x3b5c10: ;
    r100 = [(id)r68 setTitle:((v8 == 0) ? @"无水印保存视频" : v8)];
    if ((r61 & 1)) goto label_0x3b5c2c;
    r101 = [(id)r68 setIconKey:@"download"];
    r102 = [(id)r68 setGroup:r84];
    r103 = [0 displayItems];
    r104 = [(id)r103 addObject:r68];
    if ((0 + 1) < r62) goto label_0x3b5954;
    r105 = [(id)r61 countByEnumeratingWithState:&local_0x50 objects:&local_0x140 count:16];
    if (r105) goto label_0x3b5950;
    if (g_data_0x88bec7 != 1) goto label_0x3b5d0c;

label_0x3b5c9c: ;
    r106 = [0 displayItems];
    r107 = [(id)r106 count];
    if (0 >= r107) goto label_0x3b5d14;
    r108 = [0 displayItems];
    r109 = [(id)r108 objectAtIndexedSubscript:0];
    r110 = [(id)r109 actionID];
    r111 = [(id)r110 isEqualToString:@"clean_screen"];
    if ((r111 & 1)) goto label_0x3b5d5c;
    goto label_0x3b5c9c;

label_0x3b5d0c: ;
    goto label_0x3b5dc4;
    r112 = [DIMoreMenuDisplayItem new];
    r113 = [(id)r112 setConfigID:@"clean_screen"];
    r114 = [(id)r112 setActionID:@"clean_screen"];
    r115 = [(id)r112 setTitle:@"退出清屏"];
    r116 = [(id)r112 setIconKey:@"eye_slash"];
    r117 = [(id)r112 setGroup:0];
    goto label_0x3b5da0;

label_0x3b5d5c: ;
    if (!@"clean_screen") goto label_0x3b5dc4;
    r118 = [0 displayItems];
    r119 = [(id)r118 objectAtIndexedSubscript:@"clean_screen"];
    r120 = [0 displayItems];
    r121 = [(id)r120 removeObjectAtIndex:@"clean_screen"];

label_0x3b5da0: ;
    r122 = [0 displayItems];
    r123 = [(id)r122 insertObject:r119 atIndex:0];
    if ((*stack_chk_guard) != v8) goto label_0x3b5de0;
    return;

label_0x3b5de0: ;

label_0x3b5488: ;
label_0x3b5658: ;
label_0x3b56c8: ;
label_0x3b56f4: ;
label_0x3b588c: ;
label_0x3b58d4: ;
label_0x3b58f0: ;
label_0x3b5918: ;
label_0x3b5b9c: ;
label_0x3b5bf0: ;
label_0x3b5c2c: ;
label_0x3b5c30: ;
label_0x3b5c50: ;
label_0x3b5c54: ;
label_0x3b5c58: ;
label_0x3b5c80: ;
label_0x3b5d14: ;
label_0x3b5dc4: ;
    return;
}

// [0x3b5de4..0x3b604c]
- (id)buildRowForItem:(id)buildRowForItem y:(double)y index:(NSInteger)index {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v0, v3, v30;
    r1 = [[UIView alloc] initWithFrame:CGRectMake(0.0, y, 206, 42)];
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setTag:y];
    r5 = hook_or_fn_0x3bdd3c(r4, v30, y, y);
    if (r5 != 1) goto label_0x3b5e78;
    r6 = [UIColor whiteColor];
    goto label_0x3b5e88;
    r7 = [DAITheme primaryText];

label_0x3b5e88: ;
    r8 = [[UIImageView alloc] initWithFrame:CGRectMake(20, 12, 18, 18)];
    r9 = [buildRowForItem iconKey];
    r10 = hook_or_fn_0x41bf20(r9);
    r11 = [(id)r10 imageWithRenderingMode:2];
    r12 = [(id)r8 setImage:r11];
    r13 = [(id)r8 setTintColor:v0];
    r14 = [(id)r8 setContentMode:1];
    r15 = [(id)r8 setUserInteractionEnabled:0];
    r16 = [(id)r1 addSubview:r8];
    r17 = [[UILabel alloc] initWithFrame:CGRectMake(48, 0.0, 144, 42)];
    r18 = [buildRowForItem title];
    r19 = [(id)r17 setText:r18];
    r20 = [UIFont systemFontOfSize:r18 weight:v3];
    r21 = [(id)r17 setFont:r20];
    r22 = [(id)r17 setTextColor:v0];
    if (r5 != 1) goto label_0x3b600c;
    r23 = [UIColor blackColor];
    r24 = [(id)r23 CGColor];
    r25 = [(id)r17 layer];
    r26 = [(id)r25 setShadowColor:r24];
    r27 = [(id)r17 layer];
    r28 = [(id)r27 setShadowOpacity:r24];
    r29 = [(id)r17 layer];
    r30 = [(id)r29 setShadowRadius:r24];
    r31 = [(id)r17 layer];
    r32 = [(id)r31 setShadowOffset:r24];
    r33 = [(id)r17 setUserInteractionEnabled:0];
    r34 = [(id)r1 addSubview:r17];
    r35 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleRowTap:)];
    r36 = [(id)r1 addGestureRecognizer:r35];
    return r1;

label_0x3b5e78: ;
label_0x3b600c: ;
    return (id)DYVal();
}

// [0x3b604c..0x3b6158]
- (void)clearRowsAndDividers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self rowViews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (!r2) goto label_0x3b60c0;

label_0x3b608c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3b609c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x3b609c: ;
    r4 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r2) goto label_0x3b6090;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (r5) goto label_0x3b608c;
    r6 = [self dividerViews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r7) goto label_0x3b6110;

label_0x3b60e4: ;
    if ((*v8) == (*v8)) goto label_0x3b60f4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r7) goto label_0x3b60e8;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r10) goto label_0x3b60e4;
    r11 = [self rowViews];
    r12 = [(id)r11 removeAllObjects];
    r13 = [self dividerViews];
    r14 = [(id)r13 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x3b6154;
    return;

label_0x3b6154: ;

label_0x3b6090: ;
label_0x3b60c0: ;
label_0x3b60e8: ;
label_0x3b60f4: ;
label_0x3b6110: ;
    return;
}

// [0x3b6158..0x3b6300]
- (void)rebuildMenuRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v2, v4;
    double d10 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = [self clearRowsAndDividers];
    r2 = [self setSubPanelMode:0];

label_0x3b61a0: ;
    r3 = [self displayItems];
    r4 = [(id)r3 count];
    if (0 >= r4) goto label_0x3b62d4;
    r5 = [self displayItems];
    r6 = [(id)r5 objectAtIndexedSubscript:0];
    if (-1 == -1) goto label_0x3b626c;
    r7 = [(id)r6 group];
    if (r7 == -1) goto label_0x3b626c;
    r8 = [[UIView alloc] initWithFrame:CGRectMake(20, (d8 + d10), d2, 1)];
    r9 = [DAITheme separatorColor];
    r10 = [(id)r8 setBackgroundColor:r9];
    r11 = [(id)r8 setUserInteractionEnabled:0];
    r12 = [self scrollView];
    r13 = [(id)r12 addSubview:r8];
    r14 = [self dividerViews];
    r15 = [(id)r14 addObject:r8];

label_0x3b626c: ;
    r16 = [(id)r6 group];
    r17 = [self buildRowForItem:r6 y:0 index:v4];
    r18 = [self scrollView];
    r19 = [(id)r18 addSubview:r17];
    r20 = [self rowViews];
    r21 = [(id)r20 addObject:r17];
    goto label_0x3b61a0;

label_0x3b62d4: ;
    r22 = [self scrollView];
    r23 = [(id)r22 setContentSize:v2];
    return;
}

// [0x3b6300..0x3b649c]
- (id)buildSubPanelBackRowWithTitle:(id)title y:(double)y {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d3 = 0.0;
    r1 = [[UIView alloc] initWithFrame:CGRectMake(0.0, y, 206, d3)];
    r2 = [[UIImageView alloc] initWithFrame:CGRectMake(20, 12, 18, 18)];
    r3 = hook_or_fn_0x41bf20(@"arrow_back", v30, title, y);
    r4 = [(id)r3 imageWithRenderingMode:2];
    r5 = [(id)r2 setImage:r4];
    r6 = [DAITheme secondaryText];
    r7 = [(id)r2 setTintColor:r6];
    r8 = [(id)r1 addSubview:r2];
    r9 = [[UILabel alloc] initWithFrame:CGRectMake(48, 0.0, 144, 18)];
    r10 = [(id)r9 setText:((title == 0) ? @"返回" : title)];
    r11 = [UIFont systemFontOfSize:((title == 0) ? @"返回" : title) weight:y];
    r12 = [(id)r9 setFont:r11];
    r13 = [DAITheme secondaryText];
    r14 = [(id)r9 setTextColor:r13];
    r15 = [(id)r1 addSubview:r9];
    r16 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleSubPanelBackTap)];
    r17 = [(id)r1 addGestureRecognizer:r16];
    r18 = [self scrollView];
    r19 = [(id)r18 addSubview:r1];
    r20 = [self rowViews];
    r21 = [(id)r20 addObject:r1];
    return r1;
}

// [0x3b649c..0x3b67dc]
- (void)showSpeedSelector {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x28;
    DYVal v2, v3;
    double d14 = 0.0;
    r1 = [self clearRowsAndDividers];
    r2 = [self setSubPanelMode:1];
    r3 = [self buildSubPanelBackRowWithTitle:@"返回" y:v3];
    r4 = [[UIView alloc] initWithFrame:CGRectMake(20, 46, 166, 1)];
    r5 = [DAITheme separatorColor];
    r6 = [(id)r4 setBackgroundColor:r5];
    r7 = [self scrollView];
    r8 = [(id)r7 addSubview:r4];
    r9 = [self dividerViews];
    r10 = [(id)r9 addObject:r4];
    r11 = [@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)] count];
    if (0 >= r11) goto label_0x3b6780;
    r12 = [@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)] objectAtIndexedSubscript:0];
    r13 = [(id)r12 floatValue];
    r14 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 46, 166, 1)];
    r15 = [(id)r14 setTag:(0 + 0x1f4)];
    r16 = [[UILabel alloc] initWithFrame:CGRectMake(22, 0.0, 166, 1)];
    r17 = [NSString stringWithFormat:@"%.2gx 倍速"];
    r18 = [(id)r16 setText:r17];
    r19 = [UIFont systemFontOfSize:r17 weight:v3];
    r20 = [(id)r16 setFont:r19];
    r21 = [DAITheme primaryText];
    r22 = [(id)r16 setTextColor:r21];
    r23 = [(id)r14 addSubview:r16];
    if (d14 <= 0.03f) goto label_0x3b6714;
    r24 = [[UIView alloc] initWithFrame:CGRectMake(176, 0.0, 7, 7)];
    r25 = [DAITheme primaryText];
    r26 = [(id)r24 setBackgroundColor:r25];
    r27 = [(id)r24 layer];
    r28 = [(id)r27 setCornerRadius:3.5];
    r29 = [(id)r14 addSubview:r24];
    r30 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleSpeedOptionTap:)];
    r31 = [(id)r14 addGestureRecognizer:r30];
    r32 = [self scrollView];
    r33 = [(id)r32 addSubview:r14];
    r34 = [self rowViews];
    r35 = [(id)r34 addObject:r14];
    goto label_0x3b6590;

label_0x3b6780: ;
    r36 = [self scrollView];
    r37 = [(id)r36 setContentSize:v2];
    r38 = [UIView animateWithDuration:&local_0x28 animations:v3];
    return;

label_0x3b6590: ;
label_0x3b6714: ;
    return;
}

// [0x3b67dc..0x3b6988]
- (id)liveCleanOptionsCatalog {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x18, local_0x28, local_0x38, local_0x48, local_0x58, local_0x68, local_0x78, local_0x8, local_0x88, local_0x98, local_0xa8;
    DYVal stack_chk_guard, v29;
    r1 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:&local_0xa8 count:2];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x88 count:2];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x78 forKeys:&local_0x68 count:2];
    r4 = [NSDictionary dictionaryWithObjects:&local_0x58 forKeys:&local_0x48 count:2];
    r5 = [NSDictionary dictionaryWithObjects:&local_0x38 forKeys:&local_0x28 count:2];
    r6 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r7 = [NSArray arrayWithObjects:(v29 - 0x88) count:6];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3b6984;
    return r7;

label_0x3b6984: ;
    return (id)DYVal();
}

// [0x3b6988..0x3b6cc0]
- (void)showLiveCleanOptionsPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x18;
    DYVal v0, v2, v3, v30;
    double d0 = 0.0;
    r1 = [self clearRowsAndDividers];
    r2 = [self setSubPanelMode:2];
    r3 = [self buildSubPanelBackRowWithTitle:@"返回" y:v3];
    r4 = [[UIView alloc] initWithFrame:CGRectMake(20, 46, 166, 1)];
    r5 = [DAITheme separatorColor];
    r6 = [(id)r4 setBackgroundColor:r5];
    r7 = [self scrollView];
    r8 = [(id)r7 addSubview:r4];
    r9 = [self dividerViews];
    r10 = [(id)r9 addObject:r4];
    r11 = [self liveCleanOptionsCatalog];
    r12 = [(id)r11 count];
    if (0 >= r12) goto label_0x3b6c5c;
    r13 = [(id)r11 objectAtIndexedSubscript:0];
    r14 = [(id)r13 objectForKeyedSubscript:@"key"];
    r15 = hook_or_fn_0x3bfa2c(r14, v30, @"key");
    r16 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 46, 166, 1)];
    r17 = [(id)r16 setTag:(0 + 0x258)];
    r18 = [[UILabel alloc] initWithFrame:CGRectMake(20, 0.0, 166, 1)];
    r19 = [(id)r13 objectForKeyedSubscript:@"title"];
    r20 = [(id)r18 setText:r19];
    r21 = [UIFont systemFontOfSize:r19 weight:v3];
    r22 = [(id)r18 setFont:r21];
    if (!r15) goto label_0x3b6b48;
    r23 = [DAITheme primaryText];
    goto label_0x3b6b60;

label_0x3b6b48: ;
    r24 = [(id)v0 secondaryText];

label_0x3b6b60: ;
    r25 = [(id)r18 setTextColor:r24];
    r26 = [(id)r16 addSubview:r18];
    r27 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, 12, 18, 18)];
    if (!r15) goto label_0x3b6ba8;
    r28 = [DAITheme primaryText];
    goto label_0x3b6bb4;

label_0x3b6ba8: ;
    r29 = [(id)v0 secondaryText];
    r30 = [DAITheme amberSymbol:@"circle" tint:r29];
    r31 = [(id)r27 setImage:r30];
    r32 = [(id)r27 setContentMode:1];
    r33 = [(id)r16 addSubview:r27];
    r34 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleLiveCleanOptTap:)];
    r35 = [(id)r16 addGestureRecognizer:r34];
    r36 = [self scrollView];
    r37 = [(id)r36 addSubview:r16];
    r38 = [self rowViews];
    r39 = [(id)r38 addObject:r16];
    goto label_0x3b6a70;

label_0x3b6c5c: ;
    r40 = [self scrollView];
    r41 = [(id)r40 setContentSize:v2];
    r42 = [UIView animateWithDuration:&local_0x18 animations:v3];
    return;

label_0x3b6a70: ;
label_0x3b6bb4: ;
    return;
}

// [0x3b6cc0..0x3b6da8]
- (void)handleLiveCleanOptTap:(id)handleLiveCleanOptTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal cond;
    r1 = [self liveCleanOptionsCatalog];
    r2 = handleLiveCleanOptTap.view;
    r3 = [(id)r2 tag];
    if (cond < 0) goto label_0x3b6d9c;
    r4 = [(id)r1 count];
    if ((r3 - 0x258) >= r4) goto label_0x3b6d9c;
    r5 = [(id)r1 objectAtIndexedSubscript:(r3 - 0x258)];
    r6 = [(id)r5 objectForKeyedSubscript:@"key"];
    r7 = hook_or_fn_0x3bfa2c(r6, @"key");
    r8 = NSUserDefaults.standardUserDefaults;
    r9 = [(id)r8 setBool:@"key" forKey:r6];
    r10 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r11 = [(id)r10 impactOccurred];
    if (g_data_0x88bec8 != 1) goto label_0x3b6d90;
    r12 = hook_or_fn_0x3bb49c(r10, 0, r6);

label_0x3b6d90: ;
    r13 = [self showLiveCleanOptionsPanel];

label_0x3b6d9c: ;
    return;
}

// [0x3b6da8..0x3b7090] // Keys: DYInsDefaultLiveQuality
- (void)showLiveQualitySelector {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x18;
    DYVal v2, v3;
    r1 = [self clearRowsAndDividers];
    r2 = [self setSubPanelMode:3];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 integerForKey:@"DYInsDefaultLiveQuality"];
    r5 = [self buildSubPanelBackRowWithTitle:@"返回" y:v3];
    r6 = [[UIView alloc] initWithFrame:CGRectMake(20, 46, 166, 1)];
    r7 = [DAITheme separatorColor];
    r8 = [(id)r6 setBackgroundColor:r7];
    r9 = [self scrollView];
    r10 = [(id)r9 addSubview:r6];
    r11 = [self dividerViews];
    r12 = [(id)r11 addObject:r6];
    r13 = [@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] count];
    if (0 >= r13) goto label_0x3b7034;
    r14 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 46, 166, 1)];
    r15 = [(id)r14 setTag:(0 + 0x2bc)];
    r16 = [[UILabel alloc] initWithFrame:CGRectMake(22, 0.0, 166, 1)];
    r17 = [@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] objectAtIndexedSubscript:0];
    r18 = [(id)r16 setText:r17];
    r19 = [UIFont systemFontOfSize:r17 weight:v3];
    r20 = [(id)r16 setFont:r19];
    r21 = [DAITheme primaryText];
    r22 = [(id)r16 setTextColor:r21];
    r23 = [(id)r14 addSubview:r16];
    if (0 != r4) goto label_0x3b6fc8;
    r24 = [[UIView alloc] initWithFrame:CGRectMake(176, 0.0, 7, 7)];
    r25 = [DAITheme primaryText];
    r26 = [(id)r24 setBackgroundColor:r25];
    r27 = [(id)r24 layer];
    r28 = [(id)r27 setCornerRadius:3.5];
    r29 = [(id)r14 addSubview:r24];
    r30 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleLiveQualityOptionTap:)];
    r31 = [(id)r14 addGestureRecognizer:r30];
    r32 = [self scrollView];
    r33 = [(id)r32 addSubview:r14];
    r34 = [self rowViews];
    r35 = [(id)r34 addObject:r14];
    goto label_0x3b6eb0;

label_0x3b7034: ;
    r36 = [self scrollView];
    r37 = [(id)r36 setContentSize:v2];
    r38 = [UIView animateWithDuration:&local_0x18 animations:v3];
    return;

label_0x3b6eb0: ;
label_0x3b6fc8: ;
    return;
}

// [0x3b7090..0x3b7188] // Keys: DYInsDefaultLiveQuality
- (void)handleLiveQualityOptionTap:(id)handleLiveQualityOptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal cond;
    r1 = handleLiveQualityOptionTap.view;
    r2 = [(id)r1 tag];
    if (cond < 0) goto label_0x3b7180;
    r3 = [@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] count];
    if ((r2 - 0x2bc) >= r3) goto label_0x3b7180;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 setInteger:(r2 - 0x2bc) forKey:@"DYInsDefaultLiveQuality"];
    r6 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r7 = [(id)r6 impactOccurred];
    if (r2 == 0x2bc) goto label_0x3b7130;
    if (!*0x88f388) goto label_0x3b7130;
    r8 = hook_or_fn_0x3c0948(*0x88f388, (r2 - 0x2bc), 0, @"DYInsDefaultLiveQuality");
    r9 = [self dismissAnimated];
    r10 = [@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"] objectAtIndexedSubscript:(r2 - 0x2bc)];
    r11 = [NSString stringWithFormat:@"直播画质 · %@"];
    r12 = hook_or_fn_0x3ba01c(r11, 0, 2, @"DYInsDefaultLiveQuality");
    return;

label_0x3b7180: ;
    return;

label_0x3b7130: ;
    return;
}

// [0x3b7188..0x3b789c]
- (void)showLiveLocalGiftPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x100, local_0x118, local_0x128, local_0x50, local_0x78, local_0x88, local_0x98, local_0xb0, local_0xc8, local_0xd8, local_0xe8;
    DYVal stack_chk_guard, v0, v2, v29, v3;
    double d0 = 0.0;
    r1 = [self clearRowsAndDividers];
    r2 = [self setSubPanelMode:4];
    r3 = [DAIConfig shared];
    r4 = [self buildSubPanelBackRowWithTitle:@"返回" y:v3];
    r5 = [[UIView alloc] initWithFrame:CGRectMake(20, 46, 166, 1)];
    r6 = [DAITheme separatorColor];
    r7 = [(id)r5 setBackgroundColor:r6];
    r8 = [self scrollView];
    r9 = [(id)r8 addSubview:r5];
    r10 = [self dividerViews];
    r11 = [(id)r10 addObject:r5];
    r12 = [(id)r3 liveLocalGiftEnabled];
    r13 = [NSNumber numberWithBool:r12];
    r14 = [NSDictionary dictionaryWithObjects:(v29 - 0xe0) forKeys:(v29 - 0xf8) count:3];
    r15 = [DAILiveLocalGift diamondBalanceText];
    r16 = [NSString stringWithFormat:@"余额 · %@"];
    r17 = [NSDictionary dictionaryWithObjects:&local_0x128 forKeys:&local_0x118 count:2];
    r18 = [(id)r3 liveLocalWealthLevelEnabled];
    r19 = [NSNumber numberWithBool:r18];
    r20 = [NSDictionary dictionaryWithObjects:&local_0x100 forKeys:&local_0xe8 count:3];
    r21 = [(id)r3 liveLocalWealthLevel];
    r22 = [NSString stringWithFormat:@"财富等级 · Lv.%ld"];
    r23 = [NSDictionary dictionaryWithObjects:&local_0xd8 forKeys:&local_0xc8 count:2];
    r24 = [(id)r3 liveLocalSyncRankEnabled];
    r25 = [NSNumber numberWithBool:r24];
    r26 = [NSDictionary dictionaryWithObjects:&local_0xb0 forKeys:&local_0x98 count:3];
    r27 = [DAILiveLocalGift capturedRareGiftCount];
    r28 = [NSString stringWithFormat:@"稀有礼物库 (%lu)"];
    r29 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x78 count:2];
    r30 = [NSArray arrayWithObjects:(v29 - 0xc8) count:7];
    r31 = [(id)r30 count];
    if (0 >= r31) goto label_0x3b781c;
    r32 = [(id)r30 objectAtIndexedSubscript:0];
    r33 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 46, 166, 1)];
    r34 = [(id)r33 setTag:(0 + 0x320)];
    r35 = [(id)r32 objectForKeyedSubscript:@"toggle"];
    r36 = [[UILabel alloc] initWithFrame:CGRectMake(20, 0.0, 166, 1)];
    r37 = [(id)r32 objectForKeyedSubscript:@"title"];
    r38 = [(id)r36 setText:r37];
    if (!r35) goto label_0x3b7630;
    r39 = [(id)r35 boolValue];
    if ((r39 & 1)) goto label_0x3b7634;

label_0x3b7634: ;
    r40 = [UIFont systemFontOfSize:v2 weight:v3];
    r41 = [(id)r36 setFont:r40];
    if (!r35) goto label_0x3b7664;
    r42 = [(id)r35 boolValue];
    if (!(r42 & 1)) goto label_0x3b7684;
    r43 = [DAITheme primaryText];
    goto label_0x3b76a4;
    r44 = [DAITheme secondaryText];
    r45 = [(id)r36 setTextColor:r44];
    if (!0) goto label_0x3b76b0;

label_0x3b76b0: ;
    if (!1) goto label_0x3b76b8;
    r46 = [(id)r36 setLineBreakMode:4];
    r47 = [(id)r33 addSubview:r36];
    if (!r35) goto label_0x3b7720;
    r48 = [(id)r35 boolValue];
    r49 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, 12, 18, 18)];
    if (!r48) goto label_0x3b7760;
    r50 = [DAITheme primaryText];
    goto label_0x3b776c;
    r51 = [[UIImageView alloc] initWithFrame:CGRectMake(d0, 14, 14, 14)];
    r52 = [DAITheme secondaryText];
    goto label_0x3b7774;

label_0x3b7760: ;
    r53 = [(id)v0 secondaryText];

label_0x3b776c: ;

label_0x3b7774: ;
    r54 = [(id)v0 amberSymbol:v2 tint:v0];
    r55 = [(id)r51 setImage:r54];
    r56 = [(id)r51 setContentMode:1];
    r57 = [(id)r33 addSubview:r51];
    r58 = [[UITapGestureRecognizer alloc] initWithTarget:v0 action:v0];
    r59 = [(id)r33 addGestureRecognizer:r58];
    r60 = [(id)v0 scrollView];
    r61 = [(id)r60 addSubview:r33];
    r62 = [(id)v0 rowViews];
    r63 = [(id)r62 addObject:r33];
    goto label_0x3b758c;
    r64 = [self scrollView];
    r65 = [(id)r64 setContentSize:r33];
    r66 = [UIView animateWithDuration:&local_0x50 animations:v0];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x3b7898;
    return;

label_0x3b7898: ;

label_0x3b758c: ;
label_0x3b7630: ;
label_0x3b7664: ;
label_0x3b7684: ;
label_0x3b76a4: ;
label_0x3b76b8: ;
label_0x3b7720: ;
label_0x3b781c: ;
    return;
}

// [0x3b789c..0x3b7b58]
- (void)handleLiveLocalGiftOptTap:(id)handleLiveLocalGiftOptTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x30, local_0x60, local_0x8;
    DYVal v2, v29;
    r1 = handleLiveLocalGiftOptTap.view;
    r2 = [(id)r1 tag];
    r3 = [DAIConfig shared];
    r4 = [DAIVideoExtractor topMostViewController];
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r6 = [(id)r5 impactOccurred];
    if (!(r2 - 0x320)) goto label_0x3b797c;
    if ((r2 - 0x320) != 1) goto label_0x3b79a4;
    if (!r4) goto label_0x3b79a4;
    r7 = [self dismissAnimated];
    r8 = DY_SDK_CALL(dispatch_time, 0, 0x9896800, 0);
    r9 = DY_SDK_CALL(dispatch_after, r8, dispatch_main_q, &local_0x60);

label_0x3b7974: ;
    goto label_0x3b7a00;

label_0x3b797c: ;
    r10 = [(id)r3 liveLocalGiftEnabled];
    if (!r10) goto label_0x3b79c4;
    r11 = [(id)r3 setLiveLocalGiftEnabled:0];
    r12 = [(id)r8 showLiveLocalGiftPanel];
    goto label_0x3b79fc;

label_0x3b79a4: ;
    if ((r2 - 0x320) != 2) goto label_0x3b7a1c;
    r13 = [(id)r3 liveLocalWealthLevelEnabled];
    r14 = [(id)r3 setLiveLocalWealthLevelEnabled:v2];
    r15 = [(id)r8 showLiveLocalGiftPanel];
    goto label_0x3b7a00;

label_0x3b79c4: ;
    r16 = [(id)r3 hasAcceptedLiveGiftDisclaimer];
    if (!r16) goto label_0x3b7a74;
    r17 = [(id)r3 setLiveLocalGiftEnabled:1];
    r18 = [DAILiveLocalGift installIfEnabled];
    r19 = [DAILiveLocalGift refreshGiftStoreDiamondUI];
    r20 = [(id)r8 showLiveLocalGiftPanel];

label_0x3b79fc: ;
    r21 = hook_or_fn_0x3ba01c();
    return;

label_0x3b7a1c: ;
    if ((r2 - 0x320) != 3) goto label_0x3b7ad0;
    if (!r4) goto label_0x3b7ad0;
    r22 = [(id)r8 dismissAnimated];
    r23 = DY_SDK_CALL(dispatch_time, 0, 0x9896800);
    r24 = DY_SDK_CALL(dispatch_after, r23, dispatch_main_q, &local_0x30);
    goto label_0x3b7974;

label_0x3b7a74: ;
    if (!r4) goto label_0x3b7a00;
    r25 = [(id)r23 dismissAnimated];
    r26 = DY_SDK_CALL(dispatch_time, 0, 0x9896800);
    r27 = DY_SDK_CALL(dispatch_after, r26, dispatch_main_q, (v29 - 0x60));
    goto label_0x3b7974;

label_0x3b7ad0: ;
    if ((r2 - 0x320) != 4) goto label_0x3b7aec;
    r28 = [(id)r3 liveLocalSyncRankEnabled];
    r29 = [(id)r3 setLiveLocalSyncRankEnabled:v2];
    goto label_0x3b79bc;

label_0x3b7aec: ;
    if ((r2 - 0x320) != 5) goto label_0x3b7b2c;
    if (!r4) goto label_0x3b7b2c;
    r30 = [(id)r26 dismissAnimated];
    r31 = DY_SDK_CALL(dispatch_time, 0, 0x9896800);
    r32 = DY_SDK_CALL(dispatch_after, r31, dispatch_main_q, &local_0x8);
    goto label_0x3b7974;

label_0x3b7b2c: ;
    if ((r2 - 0x320) != 6) goto label_0x3b7a00;
    r33 = [DAILiveLocalGift resetSessionContributionAndBalance];
    r34 = [DAILiveLocalGift refreshGiftStoreDiamondUI];
    r35 = [(id)r31 showLiveLocalGiftPanel];
    goto label_0x3b79f8;

label_0x3b79bc: ;
label_0x3b79f8: ;
label_0x3b7a00: ;
    return;
}

// [0x3b7b58..0x3b7e44] // Keys: DYInsLiveInRoomDuration, DYInsLiveInRoomDurationAttachMode
- (void)showLiveDurationOptionPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x8;
    DYVal v2, v3, v30;
    r1 = [self clearRowsAndDividers];
    r2 = [self setSubPanelMode:5];
    r3 = [self buildSubPanelBackRowWithTitle:@"返回" y:v3];
    r4 = [[UIView alloc] initWithFrame:CGRectMake(20, 46, 166, 1)];
    r5 = [DAITheme separatorColor];
    r6 = [(id)r4 setBackgroundColor:r5];
    r7 = [self scrollView];
    r8 = [(id)r7 addSubview:r4];
    r9 = [self dividerViews];
    r10 = [(id)r9 addObject:r4];
    r11 = DKPrefBool(@"DYInsLiveInRoomDuration", v30, r4);
    r12 = NSUserDefaults.standardUserDefaults;
    r13 = [(id)r12 integerForKey:@"DYInsLiveInRoomDurationAttachMode"];
    r14 = [@[@"关闭显示", @"吸附悬浮菜单下方", @"吸附悬浮菜单上方", @"独立自由拖动"] count];
    if (0 >= r14) goto label_0x3b7df0;
    r15 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 46, 166, 1)];
    r16 = [(id)r15 setTag:(0 + 0x384)];
    r17 = [[UILabel alloc] initWithFrame:CGRectMake(20, 0.0, 166, 1)];
    r18 = [@[@"关闭显示", @"吸附悬浮菜单下方", @"吸附悬浮菜单上方", @"独立自由拖动"] objectAtIndexedSubscript:0];
    r19 = [(id)r17 setText:r18];
    r20 = [UIFont systemFontOfSize:r18 weight:v3];
    r21 = [(id)r17 setFont:r20];
    r22 = [DAITheme primaryText];
    r23 = [(id)r17 setTextColor:r22];
    r24 = [(id)r15 addSubview:r17];
    if (0 != ((r11 == 0) ? 0 : ((r13 == 1) ? 2 : ((r13 == 2) ? 3 : (0 + 1))))) goto label_0x3b7d88;
    r25 = [[UIView alloc] initWithFrame:CGRectMake(176, 0.0, 7, 7)];
    r26 = [DAITheme primaryText];
    r27 = [(id)r25 setBackgroundColor:r26];
    r28 = [(id)r25 layer];
    r29 = [(id)r28 setCornerRadius:3.5];
    r30 = [(id)r15 addSubview:r25];
    r31 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleLiveDurationOptionTap:)];
    r32 = [(id)r15 addGestureRecognizer:r31];
    r33 = [self scrollView];
    r34 = [(id)r33 addSubview:r15];
    r35 = [self rowViews];
    r36 = [(id)r35 addObject:r15];
    goto label_0x3b7c7c;

label_0x3b7df0: ;
    r37 = [self scrollView];
    r38 = [(id)r37 setContentSize:v2];
    r39 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;

label_0x3b7c7c: ;
label_0x3b7d88: ;
    return;
}

// [0x3b7e44..0x3b7f04] // Keys: DYInsLiveInRoomDuration, DYInsLiveInRoomDurationAttachMode
- (void)handleLiveDurationOptionTap:(id)handleLiveDurationOptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = handleLiveDurationOptionTap.view;
    r2 = [(id)r1 tag];
    if ((r2 - 0x388) >= -4) goto label_0x3b7e80;
    return;

label_0x3b7e80: ;
    r3 = NSUserDefaults.standardUserDefaults;
    if (!(r2 - 0x384)) goto label_0x3b7ebc;
    r4 = [(id)r3 setBool:1 forKey:@"DYInsLiveInRoomDuration"];
    r5 = [(id)r3 setInteger:(r2 - 0x385) forKey:@"DYInsLiveInRoomDurationAttachMode"];
    goto label_0x3b7ec0;
    r6 = [(id)r5 setBool:0 forKey:@"DYInsLiveInRoomDurationAttachMode"];
    r7 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r8 = [(id)r7 impactOccurred];
    r9 = hook_or_fn_0x4774c4(r7, 0, @"DYInsLiveInRoomDurationAttachMode");
    r10 = [self dismissAnimated];
    r11 = [@[@"已关闭直播间开播时长", @"开播时长 · 吸附菜单下方", @"开播时长 · 吸附菜单上方", @"开播时长 · 独立自由拖动"] objectAtIndexedSubscript:(r2 - 0x384)];
    r12 = hook_or_fn_0x3ba01c(r11, 0, 2, @"DYInsLiveInRoomDurationAttachMode");
    return;

label_0x3b7ebc: ;
label_0x3b7ec0: ;
    return;
}

// [0x3b7f04..0x3b8204] // Keys: DYInsLiveSleepTimerMinutes
- (void)showLiveSleepTimerPanel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x18;
    DYVal v2, v3, v30;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self clearRowsAndDividers];
    r2 = [self setSubPanelMode:6];
    r3 = [self buildSubPanelBackRowWithTitle:@"返回" y:v3];
    r4 = [[UIView alloc] initWithFrame:CGRectMake(20, 46, 166, 1)];
    r5 = [DAITheme separatorColor];
    r6 = [(id)r4 setBackgroundColor:r5];
    r7 = [self scrollView];
    r8 = [(id)r7 addSubview:r4];
    r9 = [self dividerViews];
    r10 = [(id)r9 addObject:r4];
    r11 = NSUserDefaults.standardUserDefaults;
    r12 = [(id)r11 integerForKey:@"DYInsLiveSleepTimerMinutes"];
    r13 = hook_or_fn_0x1d5a80(r11, v30, @"DYInsLiveSleepTimerMinutes");
    r14 = [@[@"关闭定时", @"15 分钟后关闭", @"30 分钟后关闭", @"45 分钟后关闭", @"60 分钟后关闭", @"90 分钟后关闭", @"自定义分钟数…"] count];
    if (0 >= r14) goto label_0x3b81a4;
    r15 = [@[@(9007199261256542), 0x802410, @(9007199261256542), 0x802440, 0x8023b0, @(9007199261256542), 0x802470] objectAtIndexedSubscript:0];
    r16 = [(id)r15 integerValue];
    if (r16) goto label_0x3b804c;
    if (r13 >= 1) goto label_0x3b804c;
    goto label_0x3b8060;

label_0x3b804c: ;
    r17 = [[UIView alloc] initWithFrame:CGRectMake(0.0, d1, d2, d3)];
    r18 = [(id)r17 setTag:(0 + 0x3b6)];
    r19 = [[UILabel alloc] initWithFrame:CGRectMake(20, 0.0, d2, d3)];
    r20 = [@[@"关闭定时", @"15 分钟后关闭", @"30 分钟后关闭", @"45 分钟后关闭", @"60 分钟后关闭", @"90 分钟后关闭", @"自定义分钟数…"] objectAtIndexedSubscript:0];
    r21 = [(id)r19 setText:r20];
    r22 = [UIFont systemFontOfSize:r20 weight:v3];
    r23 = [(id)r19 setFont:r22];
    r24 = [DAITheme primaryText];
    r25 = [(id)r19 setTextColor:r24];
    r26 = [(id)r17 addSubview:r19];
    if (!(r16 == 0)) goto label_0x3b8140;
    r27 = [[UIView alloc] initWithFrame:CGRectMake(176, 0.0, 7, 7)];
    r28 = [DAITheme primaryText];
    r29 = [(id)r27 setBackgroundColor:r28];
    r30 = [(id)r27 layer];
    r31 = [(id)r30 setCornerRadius:3.5];
    r32 = [(id)r17 addSubview:r27];
    r33 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleLiveSleepTimerTap:)];
    r34 = [(id)r17 addGestureRecognizer:r33];
    r35 = [self scrollView];
    r36 = [(id)r35 addSubview:r17];
    r37 = [self rowViews];
    r38 = [(id)r37 addObject:r17];
    goto label_0x3b800c;

label_0x3b81a4: ;
    r39 = [self scrollView];
    r40 = [(id)r39 setContentSize:v2];
    r41 = [UIView animateWithDuration:&local_0x18 animations:v3];
    return;

label_0x3b800c: ;
label_0x3b8060: ;
label_0x3b8140: ;
    return;
}

// [0x3b8204..0x3b831c]
- (void)handleLiveSleepTimerTap:(id)handleLiveSleepTimerTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal cond;
    r1 = handleLiveSleepTimerTap.view;
    r2 = [(id)r1 tag];
    if (cond < 0) goto label_0x3b82d0;
    r3 = [@[@(9007199261256542), 0x802410, @(9007199261256542), 0x802440, 0x8023b0, @(9007199261256542), 0x802470] count];
    if ((r2 - 0x3b6) >= r3) goto label_0x3b82d0;
    r4 = [@[@(9007199261256542), 0x802410, @(9007199261256542), 0x802440, 0x8023b0, @(9007199261256542), 0x802470] objectAtIndexedSubscript:(r2 - 0x3b6)];
    r5 = [(id)r4 integerValue];
    r6 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r7 = [(id)r6 impactOccurred];
    r8 = [self dismissAnimated];
    if (r5 == -1) goto label_0x3b82d8;
    r9 = hook_or_fn_0x1d58bc(r5, 0);
    if (!r5) goto label_0x3b82fc;
    r10 = [NSString stringWithFormat:@"直播定时 · %ld 分钟"];
    r11 = hook_or_fn_0x3ba01c(r10, @"到点自动解除常亮并关闭软件", 2);
    return;

label_0x3b82d0: ;
    return;
    r12 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500);
    DY_SDK_CALL(dispatch_after, r12, dispatch_main_q, __global_block_0x3bffdc);
    return;

label_0x3b82fc: ;
    hook_or_fn_0x3ba01c(@"已关闭直播定时", 0, 1);
    return;

label_0x3b82d8: ;
    return;
}

// [0x3b831c..0x3b8374]
- (void)handleSubPanelBackTap {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v3;
    r1 = [self buildDisplayItems];
    r2 = [self rebuildMenuRows];
    r3 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x3b8374..0x3b8558]
- (void)handleSpeedOptionTap:(id)handleSpeedOptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x58;
    DYVal cond, stack_chk_guard, v8;
    double d8 = 0.0;
    r1 = handleSpeedOptionTap.view;
    r2 = [(id)r1 tag];
    if (cond < 0) goto label_0x3b8538;
    r3 = [@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)] count];
    if ((r2 - 0x1f4) >= r3) goto label_0x3b8538;
    r4 = [@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)] objectAtIndexedSubscript:(r2 - 0x1f4)];
    r5 = [(id)r4 floatValue];
    r6 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r7 = [(id)r6 impactOccurred];
    r8 = [self interactionVC];
    g_data_0x88ab90 = d8;
    if (!r8) goto label_0x3b8428;
    r9 = hook_or_fn_0x3bfb24(r8, 0, 0);

label_0x3b8428: ;
    r10 = [(id)r8 parentViewController];
    if (!r10) goto label_0x3b845c;
    r11 = [(id)r8 parentViewController];
    r12 = hook_or_fn_0x3bfb24(r11, 0);
    r13 = [DAIVideoExtractor activeKeyWindow];
    r14 = [(id)r13 rootViewController];
    if (!r14) goto label_0x3b8500;
    r15 = [NSMutableArray array];
    r16 = [(id)r13 rootViewController];
    r17 = hook_or_fn_0x3bfe50(r16, r15);
    r18 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r18) goto label_0x3b84f8;

label_0x3b84c8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b84d8;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r20 = hook_or_fn_0x3bfb24((*v8)[0], 0);
    if ((0 + 1) < r18) goto label_0x3b84cc;
    r21 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r21) goto label_0x3b84c8;
    r22 = [self dismissAnimated];
    r23 = [NSString stringWithFormat:@"已切换 %.2gx 倍速"];
    r24 = hook_or_fn_0x3ba01c(r23, 0, 2, &local_0x58);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3b8554;
    return;

label_0x3b8554: ;

label_0x3b845c: ;
label_0x3b84cc: ;
label_0x3b84d8: ;
label_0x3b84f8: ;
label_0x3b8500: ;
label_0x3b8538: ;
    return;
}

// [0x3b8558..0x3b87ec]
- (void)layoutMenuCard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30);
    r5 = [self safeAreaInsets];
    r6 = [self safeAreaInsets];
    r7 = [self scrollView];
    r8 = [(id)r7 contentSize];
    r9 = [self scrollView];
    r10 = [(id)r9 setScrollEnabled:((d8 + 20) > (d11 + 1))];
    r11 = [self anchorRectInWin];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, v30, ((d8 + 20) > (d11 + 1)));
    if ((d13 + ((d11 - d12) * 0.5)) <= 1) goto label_0x3b8718;
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, v30, ((d8 + 20) > (d11 + 1)));
    if ((d13 + ((d11 - d12) * 0.5)) <= 1) goto label_0x3b8718;
    r14 = DY_SDK_CALL(CGRectGetMidX, r13, v30, ((d8 + 20) > (d11 + 1)));
    if ((d13 + ((d11 - d12) * 0.5)) >= (((d13 + ((d11 - d12) * 0.5)) + 8) * 0.5)) goto label_0x3b86cc;
    r15 = DY_SDK_CALL(CGRectGetMaxX, r14, v30, ((d8 + 20) > (d11 + 1)));
    goto label_0x3b86e4;
    r16 = DY_SDK_CALL(CGRectGetMinX, r15, v30, ((d8 + 20) > (d11 + 1)));
    r17 = DY_SDK_CALL(CGRectGetMidY, r16, v30, ((d8 + 20) > (d11 + 1)));

label_0x3b8718: ;
    r18 = [self shadowHost];
    r19 = [(id)r18 setFrame:CGRectMake(d0, d1, d2, d3)];
    r20 = [self shadowHost];
    r21 = [(id)r20 bounds];
    r22 = [self cardHost];
    r23 = [(id)r22 setFrame:CGRectMake(d0, d1, d2, d3)];
    r24 = [self scrollView];
    r25 = [(id)r24 setFrame:CGRectMake(0.0, 10, d2, d3)];
    r26 = [self shadowHost];
    r27 = [self scrollView];
    r28 = [(id)r26 bringSubviewToFront:r27];
    return;

label_0x3b86cc: ;
label_0x3b86e4: ;
    return;
}

// [0x3b87ec..0x3b8ea4] // Keys: DYInsLiveAutoExitOnEnd
- (void)handleRowTap:(id)handleRowTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83;
    DYVal local_0x60, local_0x8, local_0x88, local_0xb0;
    DYVal v29;
    r1 = [self draggingRow];
    if (r1) goto label_0x3b8b08;
    r2 = [self rowViews];
    r3 = handleRowTap.view;
    r4 = [(id)r2 indexOfObject:r3];
    if (r4 == 9223372036854775807) goto label_0x3b8b08;
    r5 = [self displayItems];
    r6 = [(id)r5 count];
    if (r4 >= r6) goto label_0x3b8b08;
    r7 = [self displayItems];
    r8 = [(id)r7 objectAtIndexedSubscript:r4];
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r10 = [(id)r9 impactOccurred];
    r11 = [(id)r8 actionID];
    r12 = [(id)r11 isEqualToString:@"speed_adjust"];
    if (!r12) goto label_0x3b88e4;
    r13 = [self showSpeedSelector];
    goto label_0x3b8b04;

label_0x3b88e4: ;
    r14 = [(id)r8 actionID];
    r15 = [(id)r14 isEqualToString:@"live_clean_options"];
    if (!r15) goto label_0x3b8918;
    r16 = [self showLiveCleanOptionsPanel];
    goto label_0x3b8b04;

label_0x3b8918: ;
    r17 = [(id)r8 actionID];
    r18 = [(id)r17 isEqualToString:@"live_quality"];
    if (!r18) goto label_0x3b894c;
    r19 = [self showLiveQualitySelector];
    goto label_0x3b8b04;

label_0x3b894c: ;
    r20 = [(id)r8 actionID];
    r21 = [(id)r20 isEqualToString:@"live_record_toggle"];
    if (!r21) goto label_0x3b89d8;
    r22 = [self interactionVC];
    r23 = [self dismissAnimated];
    r24 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500, @"live_record_toggle");
    r25 = DY_SDK_CALL(dispatch_after, r24, dispatch_main_q, (v29 - 0x88));

label_0x3b89cc: ;
    goto label_0x3b8b04;

label_0x3b89d8: ;
    r26 = [(id)r8 actionID];
    r27 = [(id)r26 isEqualToString:@"live_local_gift"];
    if (!r27) goto label_0x3b8a08;
    r28 = [(id)r24 showLiveLocalGiftPanel];
    goto label_0x3b8b04;

label_0x3b8a08: ;
    r29 = [(id)r8 actionID];
    r30 = [(id)r29 isEqualToString:@"live_duration_opt"];
    if (!r30) goto label_0x3b8a3c;
    r31 = [(id)r24 showLiveDurationOptionPanel];
    goto label_0x3b8b04;

label_0x3b8a3c: ;
    r32 = [(id)r8 actionID];
    r33 = [(id)r32 isEqualToString:@"live_auto_exit"];
    if (!r33) goto label_0x3b8b2c;
    r34 = hook_or_fn_0x1d695c(r32, @"live_auto_exit");
    r35 = NSUserDefaults.standardUserDefaults;
    r36 = [(id)r35 setBool:r33 forKey:@"DYInsLiveAutoExitOnEnd"];
    if ((r33 & 1)) goto label_0x3b8ad0;
    if (g_data_0x88d7c0 != 1) goto label_0x3b8ad0;
    r37 = [(id)g_data_0x88d798 invalidate];
    g_data_0x88d798 = 0;
    r38 = [(id)g_data_0x88d7a8 removeFromSuperview];
    g_data_0x88d7a8 = 0;
    r39 = [(id)r24 dismissAnimated];

label_0x3b8af4: ;

label_0x3b8b00: ;
    r40 = hook_or_fn_0x3ba01c();
    return;

label_0x3b8b2c: ;
    r41 = [(id)r8 actionID];
    r42 = [(id)r41 isEqualToString:@"live_analysis"];
    if (!r42) goto label_0x3b8bb0;
    r43 = [(id)r24 interactionVC];
    r44 = [(id)r24 dismissAnimated];
    r45 = DY_SDK_CALL(dispatch_time, 0, 0x9896800, @"live_analysis");
    r46 = DY_SDK_CALL(dispatch_after, r45, dispatch_main_q, &local_0xb0);
    goto label_0x3b89cc;

label_0x3b8bb0: ;
    r47 = [(id)r8 actionID];
    r48 = [(id)r47 isEqualToString:@"live_mystery_roster"];
    if (!r48) goto label_0x3b8c34;
    r49 = [(id)r45 interactionVC];
    r50 = [(id)r45 dismissAnimated];
    r51 = DY_SDK_CALL(dispatch_time, 0, 0x9896800, @"live_mystery_roster");
    r52 = DY_SDK_CALL(dispatch_after, r51, dispatch_main_q, &local_0x88);
    goto label_0x3b89cc;

label_0x3b8c34: ;
    r53 = [(id)r8 actionID];
    r54 = [(id)r53 isEqualToString:@"live_timed_danmaku"];
    if (!r54) goto label_0x3b8cb8;
    r55 = [(id)r51 interactionVC];
    r56 = [(id)r51 dismissAnimated];
    r57 = DY_SDK_CALL(dispatch_time, 0, 0x9896800, @"live_timed_danmaku");
    r58 = DY_SDK_CALL(dispatch_after, r57, dispatch_main_q, &local_0x60);
    goto label_0x3b89cc;

label_0x3b8cb8: ;
    r59 = [(id)r8 actionID];
    r60 = [(id)r59 isEqualToString:@"live_pk_bar"];
    if (!r60) goto label_0x3b8d24;
    r61 = hook_or_fn_0x190cc4(@"livePK.enabled", @"live_pk_bar");
    r62 = [NSNumber numberWithBool:@"live_pk_bar"];
    r63 = hook_or_fn_0x191c70(@"livePK.enabled", r62, @"live_pk_bar");
    if (!(r61 & 1)) goto label_0x3b8da4;
    goto label_0x3b8dd4;

label_0x3b8d24: ;
    r64 = [(id)r8 actionID];
    r65 = [(id)r64 isEqualToString:@"live_seat_audience"];
    if (!r65) goto label_0x3b8de8;
    r66 = hook_or_fn_0x190cc4(@"seatAudience.enabled", @"live_seat_audience");
    r67 = [NSNumber numberWithBool:@"live_seat_audience"];
    r68 = hook_or_fn_0x191c70(@"seatAudience.enabled", r67, @"live_seat_audience");
    r69 = hook_or_fn_0x304da4(r67, r67, @"live_seat_audience");
    r70 = [(id)r57 dismissAnimated];
    goto label_0x3b8af4;

label_0x3b8da4: ;
    r71 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if ((r71 & 1)) goto label_0x3b8dc0;
    r72 = hook_or_fn_0x191c70(@"liveAnalysis.enabled", kCFBooleanTrue);

label_0x3b8dc0: ;

label_0x3b8dd4: ;
    r73 = hook_or_fn_0x304da4();
    r74 = [(id)r57 dismissAnimated];
    goto label_0x3b8b00;

label_0x3b8de8: ;
    r75 = [(id)r8 actionID];
    r76 = [(id)r75 isEqualToString:@"live_sleep_timer"];
    if (!r76) goto label_0x3b8e1c;
    r77 = [(id)r57 showLiveSleepTimerPanel];
    goto label_0x3b8b04;

label_0x3b8e1c: ;
    r78 = [(id)r57 interactionVC];
    r79 = [(id)r57 explicitAweme];
    r80 = [(id)r57 anchorRectInWin];
    r81 = [(id)r57 dismissAnimated];
    r82 = DY_SDK_CALL(dispatch_time, 0, 0x8f0d180);
    r83 = DY_SDK_CALL(dispatch_after, r82, dispatch_main_q, &local_0x8);
    goto label_0x3b89cc;

label_0x3b8ad0: ;
label_0x3b8b04: ;
label_0x3b8b08: ;
    return;
}

// [0x3b8ea4..0x3b9530]
- (void)handleRowLongPress:(id)handleRowLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88;
    DYVal local_0x118, local_0x198, local_0x30, local_0x78, local_0x8, local_0xa8, local_0xd0;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self subPanelMode];
    if (r1) goto label_0x3b9510;
    r2 = handleRowLongPress.view;
    r3 = [self scrollView];
    r4 = [handleRowLongPress locationInView:r3];
    r5 = [handleRowLongPress state];
    if (r5 != 1) goto label_0x3b905c;
    r6 = [self rowViews];
    r7 = [(id)r6 indexOfObject:r2];
    if (r7 == 9223372036854775807) goto label_0x3b950c;
    r8 = [self setDraggingRow:r2];
    r9 = [self setDraggingIndex:r7];
    r10 = [(id)r2 center];
    r11 = [self setDragTouchOffsetY:r7];
    r12 = [self scrollView];
    r13 = [(id)r12 setScrollEnabled:0];
    r14 = [self dividerViews];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0xd0 objects:&local_0x198 count:16];
    if (!r15) goto label_0x3b8fe4;

label_0x3b8fac: ;

label_0x3b8fb0: ;
    if ((*v8) == (*9223372036854775807)) goto label_0x3b8fc0;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x3b8fc0: ;
    r17 = [v8[0] setAlpha:0.0];
    if ((0 + 1) < r15) goto label_0x3b8fb0;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0xd0 objects:&local_0x198 count:16];
    if (r18) goto label_0x3b8fac;
    r19 = [self scrollView];
    r20 = [(id)r19 bringSubviewToFront:r2];
    r21 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r22 = [(id)r21 impactOccurred];
    r23 = [UIView animateWithDuration:&local_0xa8 animations:&local_0x198];
    goto label_0x3b9508;
    r24 = [handleRowLongPress state];
    if (r24 != 2) goto label_0x3b9084;
    r25 = [UIView draggingRow];
    if (r25 == r2) goto label_0x3b91c8;
    r26 = [handleRowLongPress state];
    if (r26 == 3) goto label_0x3b90a8;
    r27 = [handleRowLongPress state];
    if (r27 == 4) goto label_0x3b90a8;
    r28 = [handleRowLongPress state];
    if (r28 != 5) goto label_0x3b950c;

label_0x3b90a8: ;
    r29 = [UIView draggingRow];
    if (r29 != r2) goto label_0x3b950c;
    r30 = [UIView setDraggingRow:0];
    r31 = [UIView setDraggingIndex:9223372036854775807];
    r32 = [UIView scrollView];
    r33 = [(id)r32 setScrollEnabled:1];
    r34 = [NSMutableArray array];
    r35 = [UIView displayItems];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x30 objects:&local_0x118 count:16];
    if (!r36) goto label_0x3b91a8;

label_0x3b913c: ;

label_0x3b9140: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3b9150;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x3b9150: ;
    r38 = [v8[0] configID];
    r39 = [(id)r34 containsObject:r38];
    if ((r39 & 1)) goto label_0x3b918c;
    r40 = [v8[0] configID];
    r41 = [(id)r34 addObject:r40];
    if ((0 + 1) < r36) goto label_0x3b9140;
    r42 = [(id)r35 countByEnumeratingWithState:&local_0x30 objects:&local_0x118 count:16];
    if (r42) goto label_0x3b913c;
    r43 = [UIView liveMode];
    if (!(r43 & 1)) goto label_0x3b93bc;
    r44 = hook_or_fn_0x3b9cb0(r43, &local_0x30, &local_0x118);
    goto label_0x3b93c8;

label_0x3b91c8: ;
    r45 = [UIView scrollView];
    r46 = [(id)r45 contentSize];
    r47 = [UIView dragTouchOffsetY];
    r48 = [@selector(iconOnlyMode) setCenter:v2];

label_0x3b922c: ;
    r49 = [UIView rowViews];
    r50 = [(id)r49 count];
    if (0 >= r50) goto label_0x3b9274;
    goto label_0x3b922c;

label_0x3b9274: ;
    r51 = [UIView draggingIndex];
    if ((((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0) == r51) goto label_0x3b950c;
    r52 = [UIView displayItems];
    r53 = [(id)r52 count];
    if ((((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0) >= r53) goto label_0x3b950c;
    r54 = [UIView displayItems];
    r55 = [UIView draggingIndex];
    r56 = [(id)r54 objectAtIndexedSubscript:r55];
    r57 = [UIView displayItems];
    r58 = [UIView draggingIndex];
    r59 = [(id)r57 removeObjectAtIndex:r58];
    r60 = [UIView displayItems];
    r61 = [(id)r60 insertObject:r56 atIndex:(((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0)];
    r62 = [UIView rowViews];
    r63 = [UIView draggingIndex];
    r64 = [(id)r62 removeObjectAtIndex:r63];
    r65 = [UIView rowViews];
    r66 = [(id)r65 insertObject:@selector(iconOnlyMode) atIndex:(((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0)];
    r67 = [UIView setDraggingIndex:(((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0)];
    r68 = [[UISelectionFeedbackGenerator alloc] init];
    r69 = [(id)r68 selectionChanged];
    r70 = [UIView animateWithDuration:&local_0x78 animations:(((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0)];
    goto label_0x3b9504;

label_0x3b93bc: ;
    r71 = hook_or_fn_0x3b9aec();

label_0x3b93c8: ;
    r72 = [NSMutableArray array];
    r73 = [(id)v0 count];
    if (0 >= r73) goto label_0x3b943c;
    r74 = [(id)v0 objectAtIndexedSubscript:0];
    r75 = [(id)r56 containsObject:r74];
    if (!r75) goto label_0x3b9434;
    r76 = [NSNumber numberWithInteger:0];
    r77 = [(id)r72 addObject:r76];

label_0x3b9434: ;
    goto label_0x3b93e8;

label_0x3b943c: ;
    r78 = [(id)r72 count];
    r79 = [(id)r56 count];
    if (0 >= ((r78 < r79) ? r78 : r79)) goto label_0x3b94a0;
    r80 = [(id)r56 objectAtIndexedSubscript:0];
    r81 = [(id)r72 objectAtIndexedSubscript:0];
    r82 = [(id)r81 unsignedIntegerValue];
    r83 = [(id)v0 setObject:r80 atIndexedSubscript:r82];
    goto label_0x3b9440;

label_0x3b94a0: ;
    r84 = [UIView liveMode];
    if (!(r84 & 1)) goto label_0x3b94b8;
    r85 = hook_or_fn_0x3b9e7c(v0);
    goto label_0x3b94c0;

label_0x3b94b8: ;
    r86 = hook_or_fn_0x3b9ec4(v0);

label_0x3b94c0: ;
    r87 = [UIView rebuildMenuRows];
    r88 = [UIView animateWithDuration:&local_0x8 animations:v3];

label_0x3b9504: ;
    if ((*stack_chk_guard) != v8) goto label_0x3b952c;
    return;

label_0x3b952c: ;

label_0x3b8fe4: ;
label_0x3b905c: ;
label_0x3b9084: ;
label_0x3b918c: ;
label_0x3b91a8: ;
label_0x3b93e8: ;
label_0x3b9440: ;
label_0x3b9508: ;
label_0x3b950c: ;
label_0x3b9510: ;
    return;
}

// [0x3b9530..0x3b95dc]
- (void)presentInWindow:(id)presentInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = [presentInWindow addSubview:self];
    r2 = [presentInWindow bringSubviewToFront:self];
    r3 = [self shadowHost];
    r4 = [(id)r3 setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, self);
    r6 = [self shadowHost];
    r7 = [(id)r6 setTransform:&local_0x30];
    r8 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x3b95dc..0x3b9634]
- (void)dismissAnimated {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    return;
}

// [0x3b9634..0x3b9650]
- (id)interactionVC {
    return self->_interactionVC;
}

// [0x3b9650..0x3b9660]
- (void)setInteractionVC:(id)interactionVC {
    self->_interactionVC = interactionVC;
    return;
}

// [0x3b9660..0x3b966c]
- (id)explicitAweme {
    return self->_explicitAweme;
}

// [0x3b966c..0x3b9698]
- (void)setExplicitAweme:(id)explicitAweme {
    self->_explicitAweme = explicitAweme;
    return;
}

// [0x3b9698..0x3b96a4]
- (BOOL)liveMode {
    return self->_liveMode;
}

// [0x3b96a4..0x3b96b0]
- (void)setLiveMode:(BOOL)liveMode {
    self->_liveMode = liveMode;
    return;
}

// [0x3b96b0..0x3b96bc]
- (CGRect)anchorRectInWin {
    return self->_anchorRectInWin;
}

// [0x3b96bc..0x3b96c8]
- (void)setAnchorRectInWin:(CGRect)anchorRectInWin {
    self->_anchorRectInWin = anchorRectInWin;
    return;
}

// [0x3b96c8..0x3b96d4]
- (id)dimView {
    return self->_dimView;
}

// [0x3b96d4..0x3b9700]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x3b9700..0x3b970c]
- (id)shadowHost {
    return self->_shadowHost;
}

// [0x3b970c..0x3b9738]
- (void)setShadowHost:(id)shadowHost {
    self->_shadowHost = shadowHost;
    return;
}

// [0x3b9738..0x3b9744]
- (id)cardHost {
    return self->_cardHost;
}

// [0x3b9744..0x3b9770]
- (void)setCardHost:(id)cardHost {
    self->_cardHost = cardHost;
    return;
}

// [0x3b9770..0x3b977c]
- (id)scrollView {
    return self->_scrollView;
}

// [0x3b977c..0x3b97a8]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x3b97a8..0x3b97b4]
- (id)displayItems {
    return self->_displayItems;
}

// [0x3b97b4..0x3b97e0]
- (void)setDisplayItems:(id)displayItems {
    self->_displayItems = displayItems;
    return;
}

// [0x3b97e0..0x3b97ec]
- (id)rowViews {
    return self->_rowViews;
}

// [0x3b97ec..0x3b9818]
- (void)setRowViews:(id)rowViews {
    self->_rowViews = rowViews;
    return;
}

// [0x3b9818..0x3b9824]
- (id)dividerViews {
    return self->_dividerViews;
}

// [0x3b9824..0x3b9850]
- (void)setDividerViews:(id)dividerViews {
    self->_dividerViews = dividerViews;
    return;
}

// [0x3b9850..0x3b985c]
- (NSInteger)subPanelMode {
    return self->_subPanelMode;
}

// [0x3b985c..0x3b9868]
- (void)setSubPanelMode:(NSInteger)subPanelMode {
    self->_subPanelMode = subPanelMode;
    return;
}

// [0x3b9868..0x3b9874]
- (id)draggingRow {
    return self->_draggingRow;
}

// [0x3b9874..0x3b98a0]
- (void)setDraggingRow:(id)draggingRow {
    self->_draggingRow = draggingRow;
    return;
}

// [0x3b98a0..0x3b98ac]
- (NSInteger)draggingIndex {
    return self->_draggingIndex;
}

// [0x3b98ac..0x3b98b8]
- (void)setDraggingIndex:(NSInteger)draggingIndex {
    self->_draggingIndex = draggingIndex;
    return;
}

// [0x3b98b8..0x3b98c4]
- (double)dragTouchOffsetY {
    return self->_dragTouchOffsetY;
}

// [0x3b98c4..0x3b98d0]
- (void)setDragTouchOffsetY:(double)dragTouchOffsetY {
    self->_dragTouchOffsetY = dragTouchOffsetY;
    return;
}

// [0x3b98d0..0x3b991c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
