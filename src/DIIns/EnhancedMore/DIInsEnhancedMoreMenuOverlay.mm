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
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(shadowHost));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, arg2, arg3);
    r6 = DYMsg(arg0[0x20], @selector(shadowHost));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x0);
    return r6;
}

// [0x3b9988..0x3b998c]
DYVal hook_or_fn_0x3b9988(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x3b998c..0x3b99f0]
DYVal hook_or_fn_0x3b998c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(shadowHost));
    r4 = DYMsg(r3, @selector(setAlpha:), 1);
    r5 = DYMsg(arg0[0x20], @selector(shadowHost));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x3b99f0..0x3b9a50] // Refs: DAITheme
DYVal hook_or_fn_0x3b99f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(cardHighlightBg));
    r4 = DYMsg(arg0[0x20], @selector(setBackgroundColor:), r3);
    r5 = DYMsg(arg0[0x20], @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerRadius:), 12);
    return r5;
}

// [0x3b9a50..0x3b9aec]
DYVal hook_or_fn_0x3b9a50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d0 = 0.0, d2 = 0.0;

label_0x3b9a74: ;
    r1 = DYMsg(arg0[0x20], @selector(rowViews));
    r2 = DYMsg(r1, @selector(count));
    if (0 >= r2) goto label_0x3b9ae4;
    r3 = DYMsg(arg0[0x20], @selector(rowViews));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    if (r4 == arg0[0x28]) goto label_0x3b9ad8;
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, (d0 * 42), d2, 42));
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsEnhancedMore_Order_v2");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = hook_or_fn_0x3b9f74(r3, arg1, @"DYInsEnhancedMore_Order_v2", arg3);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (!r5) goto label_0x3b9bb8;

label_0x3b9b74: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b9b84;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(r3, @selector(addObject:), r7);
    if ((0 + 1) < r5) goto label_0x3b9b78;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (r9) goto label_0x3b9b74;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r2, r11, &local_0x80, (v29 - 0xd8));
    if (!(r12 & 1)) goto label_0x3b9c40;
    r13 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (!r13) goto label_0x3b9c3c;

label_0x3b9bf4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b9c04;
    r14 = DYCallSDK(objc_enumerationMutation, r2);
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r15);
    if (!(r16 & 1)) goto label_0x3b9c24;
    r17 = DYMsg(r3, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r17) goto label_0x3b9c24;
    r18 = DYMsg(r10, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r18 & 1)) goto label_0x3b9c24;
    r19 = DYMsg(r10, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r13) goto label_0x3b9bf8;
    r20 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (r20) goto label_0x3b9bf4;
    r21 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (!r21) goto label_0x3b9c8c;

label_0x3b9c54: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x3b9c64;
    r22 = DYCallSDK(objc_enumerationMutation, r3);
    r23 = DYMsg(r10, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r23 & 1)) goto label_0x3b9c74;
    r24 = DYMsg(r10, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r21) goto label_0x3b9c58;
    r25 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (r25) goto label_0x3b9c54;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3b9cac;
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
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(arrayForKey:), @"DYInsEnhancedMore_LiveOrder_v1");
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = hook_or_fn_0x3b9f10(r3, arg1, @"DYInsEnhancedMore_LiveOrder_v1", arg3);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (!r5) goto label_0x3b9d7c;

label_0x3b9d38: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b9d48;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(r3, @selector(addObject:), r7);
    if ((0 + 1) < r5) goto label_0x3b9d3c;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (r9) goto label_0x3b9d38;
    r10 = DYMsg(r3, @selector(addObject:), @"plugin_settings");
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r2, r12, @"plugin_settings", (v29 - 0xd8));
    if (!(r13 & 1)) goto label_0x3b9e0c;
    r14 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (!r14) goto label_0x3b9e08;

label_0x3b9dc0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b9dd0;
    r15 = DYCallSDK(objc_enumerationMutation, r2);
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r16);
    if (!(r17 & 1)) goto label_0x3b9df0;
    r18 = DYMsg(r3, @selector(containsObject:), (*DYVal(v8))[0]);
    if (!r18) goto label_0x3b9df0;
    r19 = DYMsg(r11, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r19 & 1)) goto label_0x3b9df0;
    r20 = DYMsg(r11, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r14) goto label_0x3b9dc4;
    r21 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (r21) goto label_0x3b9dc0;
    r22 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (!r22) goto label_0x3b9e58;

label_0x3b9e20: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x3b9e30;
    r23 = DYCallSDK(objc_enumerationMutation, r3);
    r24 = DYMsg(r11, @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r24 & 1)) goto label_0x3b9e40;
    r25 = DYMsg(r11, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r22) goto label_0x3b9e24;
    r26 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (r26) goto label_0x3b9e20;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3b9e78;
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
    r1 = DYMsg(arg0, @selector(count));
    if (!r1) goto label_0x3b9eb8;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg0, @"DYInsEnhancedMore_LiveOrder_v1");

label_0x3b9eb8: ;
    return arg0;
}

// [0x3b9ec4..0x3b9f0c] // Keys: DYInsEnhancedMore_Order_v2 | Refs: NSUserDefaults
DYVal hook_or_fn_0x3b9ec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(count));
    if (!r1) goto label_0x3b9f00;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(setObject:forKey:), arg0, @"DYInsEnhancedMore_Order_v2");

label_0x3b9f00: ;
    return arg0;
}

// [0x3b9f0c..0x3b9f10]
DYVal hook_or_fn_0x3b9f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(layoutMenuCard));
}

// [0x3b9f10..0x3b9f5c]
DYVal hook_or_fn_0x3b9f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f5f0 != -1) goto label_0x3b9f44;

label_0x3b9f2c: ;
    return g_data_0x88f5e8;

label_0x3b9f44: ;
    r1 = DYCallSDK(dispatch_once, 0x88f5f0, __global_block_0x3b9f5c);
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
    r1 = DYCallSDK(dispatch_once, 0x88f600, __global_block_0x3b9fc0);
    goto label_0x3b9f90;
    return (DYVal)DYVal();
}

// [0x3b9fc0..0x3b9fd8] // GlobalBlock struct @ 0x74a4b8
DYVal __global_block_invoke_0x3b9fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88f5f8 = @[@{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"fullscreen", @"id": @"clean_screen", @"title": @"清屏模式"}, @{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"reels", @"id": @"auto_play", @"title": @"自动连播"}, @{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"speed", @"id": @"speed_adjust", @"title": @"倍速调节"}, @{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"sliders", @"id": @"plugin_settings", @"title": @"插件设置"}, @{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"download", @"id": @"media_download", @"title": @"媒体下载"}, @{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"sparkles", @"id": @"custom_parse", @"title": @"自定义接口解析"}, @{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"music", @"id": @"save_audio", @"title": @"下载音频"}, @{@"def": @(0x0001f0), @"group": @(9007199261256542), @"icon": @"photo", @"id": @"save_cover", @"title": @"保存封面"}, @{@"def": @(0x0001f0), @"group": @(0x8024a0), @"icon": @"copy", @"id": @"copy_desc", @"title": @"复制文案"}, @{@"def": @(0x0001f0), @"group": @(0x8024a0), @"icon": @"share", @"id": @"copy_link", @"title": @"复制链接"}, @{@"def": @(0x0001f0), @"group": @(0x8024a0), @"icon": @"profile", @"id": @"joker_author", @"title": @"伪装此人主页"}, @{@"def": @(0x0001ef), @"group": @(0x8024a0), @"icon": @"friends", @"id": @"copy_author", @"title": @"复制作者信息"}, /* +1 more */];
    return g_data_0x88f5f8;
}

// [0x3b9fd8..0x3ba01c] // Refs: DIProLiveRecorder
DYVal hook_or_fn_0x3b9fd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DIProLiveRecorder"), @selector(shared));
    r2 = DYMsg(r1, @selector(toggleFromVC:), arg0[0x20]);
    return r1;
}

// [0x3ba01c..0x3ba084]
DYVal hook_or_fn_0x3ba01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3ba074;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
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
    r4 = DYMsg(g_data_0x88e5f8, @selector(allObjects));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x3ba170;

label_0x3ba0dc: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x3ba0ec;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg((*DYVal(v8))[0], @selector(contextValid));
    if (!r7) goto label_0x3ba124;
    if (!arg0[0x20]) goto label_0x3ba118;
    r8 = DYMsg((*DYVal(v8))[0], @selector(host));
    if (r8 == arg0[0x20]) goto label_0x3ba13c;

label_0x3ba118: ;
    if (0) goto label_0x3ba124;
    if ((0 + 1) < r5) goto label_0x3ba0e0;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x3ba0dc;
    goto label_0x3ba148;
    if (!(*DYVal(v8))[0]) goto label_0x3ba174;
    r10 = DYMsg((*DYVal(v8))[0], @selector(show));
    if (stack_chk_guard != v8) goto label_0x3ba1a8;
    return arg0[0x20];
    if (stack_chk_guard != v8) goto label_0x3ba1a8;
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
    r1 = DYMsg(g_data_0x88baf8, @selector(closeAnimated:), 0);
    goto label_0x3ba2a8;

label_0x3ba1e8: ;
    if (!arg0[0x20]) goto label_0x3ba1f8;
    goto label_0x3ba20c;

label_0x3ba1f8: ;
    r2 = hook_or_fn_0x19161c();
    if (!r2) goto label_0x3ba2ac;

label_0x3ba20c: ;
    r3 = DYMsg(objc_getClass("DILiveMysteryOverlayPage"), @selector(new));
    r4 = DYMsg(DYMsg(objc_getClass("DY778LAOverlay"), @selector(alloc)), @selector(initWithPage:), r3);
    g_data_0x88baf8 = r4;
    *&local_0x28 = /* weak */ r4;
    r5 = DYMsg(r4, @selector(setDidClose:), &local_0x0);
    r6 = DYMsg(r4, @selector(showFromController:), r2);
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
    r3 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x3ba3d0;

label_0x3ba324: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x3ba334;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(active));
    if (!r6) goto label_0x3ba3ac;
    r7 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r8 = DYMsg(r7, @selector(viewIfLoaded));
    r9 = DYMsg(r8, @selector(window));
    if (!r9) goto label_0x3ba3ac;
    if (!arg0[0x20]) goto label_0x3ba3a0;
    r10 = DYMsg((*DYVal(v8))[0], @selector(owner));
    if (r10 == arg0[0x20]) goto label_0x3ba3c4;

label_0x3ba3a0: ;
    if (0) goto label_0x3ba3ac;
    if ((0 + 1) < r4) goto label_0x3ba328;
    r11 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x3ba324;
    goto label_0x3ba3d4;
    goto label_0x3ba3e0;

label_0x3ba3d0: ;
    if (!0) goto label_0x3ba414;
    r12 = DYMsg(0, @selector(refresh));
    r13 = DYMsg(0, @selector(openEditor));
    if (stack_chk_guard != v8) goto label_0x3ba44c;
    return arg0[0x20];
    if (stack_chk_guard != v8) goto label_0x3ba44c;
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
    r1 = DYMsg(arg0[0x20], @selector(actionID));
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
    r2 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r3 = DYMsg(r2, @selector(windowScene));
    r4 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(topMostViewController));
    r5 = DYMsg(arg0, @selector(isEqualToString:), @"live_clean_toggle");
    if (!r5) goto label_0x3ba558;
    if (g_data_0x88bec8 != 1) goto label_0x3ba74c;
    r6 = hook_or_fn_0x3bb44c(1, @"live_clean_toggle");
    goto label_0x3babbc;

label_0x3ba558: ;
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"clean_screen");
    if (!r7) goto label_0x3ba770;
    if (g_data_0x88bec7 != 1) goto label_0x3ba7ec;
    g_data_0x88bec7 = 0;
    r8 = DYMsg(g_data_0x88f350, @selector(allObjects));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x160, 16);
    if (!r9) goto label_0x3ba650;

label_0x3ba5b8: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3ba5c8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x3ba5c8: ;
    r11 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bece);
    r12 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88becf);
    if (!r11) goto label_0x3ba608;
    r13 = DYMsg(r11, @selector(boolValue));
    r14 = DYMsg(v8[0], @selector(setHidden:), r13);

label_0x3ba608: ;
    if (!r12) goto label_0x3ba61c;
    r15 = DYMsg(r12, @selector(floatValue));
    r16 = DYMsg(v8[0], @selector(setAlpha:), d0);
    r17 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bece, 0, 1);
    r18 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88becf, 0, 1);
    if ((0 + 1) < r9) goto label_0x3ba5bc;
    r19 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x160, 16);
    if (r19) goto label_0x3ba5b8;
    r20 = DYMsg(g_data_0x88f358, @selector(allObjects));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xe0, 16);
    if (!r21) goto label_0x3ba6bc;

label_0x3ba67c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3ba68c;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x3ba68c: ;
    r23 = DYMsg(v8[0], @selector(setHidden:), 0);
    r24 = DYMsg(v8[0], @selector(setAlpha:), 1);
    if ((0 + 1) < r21) goto label_0x3ba680;
    r25 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xe0, 16);
    if (r25) goto label_0x3ba67c;
    r26 = DYMsg(g_data_0x88f358, @selector(removeAllObjects));
    r27 = DYMsg(g_data_0x88f350, @selector(removeAllObjects));
    r28 = DYMsg(g_data_0x88f360, @selector(removeFromSuperview));
    g_data_0x88f360 = 0;
    g_data_0x88f368 = 0;
    r29 = hook_or_fn_0x4684d8(g_data_0x88f368, &local_0x40, &local_0xe0);
    r30 = hook_or_fn_0x468d68(r29, &local_0x40, &local_0xe0);
    r31 = hook_or_fn_0x014f74(r30, &local_0x40, &local_0xe0);
    r32 = hook_or_fn_0x3bb500(r31, &local_0x40, &local_0xe0);
    r33 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r34 = DYMsg(r33, @selector(postNotificationName:object:userInfo:), @"DIInsCleanScreenDidChangeNotification", 0, @{@"active": @(0x0001ef)});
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
    r40 = DYMsg((*DYVal(v8)), @selector(isEqualToString:), @"auto_play");
    if (!r40) goto label_0x3bab14;
    r41 = hook_or_fn_0x3bc304(r40, @"auto_play");
    r42 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r43 = DYMsg(r42, @selector(setBool:forKey:), @"auto_play", @"DYInsAutoPlayNext");

label_0x3ba7e4: ;
    r44 = hook_or_fn_0x3ba01c();
    goto label_0x3babbc;

label_0x3ba7ec: ;
    *(v8 + 0xec7) = 1;
    (*DYVal(0x88f370)) = /* weak */ arg1;
    r45 = DYMsg(g_data_0x88f550, @selector(activeKeyWindow));
    if (!r45) goto label_0x3babb8;
    r46 = DYMsg(r45, @selector(subviews));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x160, 16);
    if (!r47) goto label_0x3ba8d0;

label_0x3ba858: ;

label_0x3ba85c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3ba86c;
    r48 = DYCallSDK(objc_enumerationMutation, r46);

label_0x3ba86c: ;
    r49 = DYMsg(v8[0], @selector(class));
    r50 = DYCallSDK(NSStringFromClass, r49);
    r51 = DYMsg(r50, @selector(isEqualToString:), @"DIInsHomeHeroOverlayView");
    if (!r51) goto label_0x3ba898;
    r52 = DYMsg(v8[0], @selector(isHidden));
    if (!(r52 & 1)) goto label_0x3ba8a0;
    goto label_0x3ba8b4;
    r53 = DYMsg(v8[0], @selector(alpha));
    if (((d0 > d12) & 1)) goto label_0x3bab44;
    if ((0 + 1) < r47) goto label_0x3ba85c;
    r54 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x160, 16);
    if (r54) goto label_0x3ba858;
    r55 = DYCallSDK(CGRectIsEmpty, r46, &local_0xe0, &local_0x160);
    if (!r55) goto label_0x3ba90c;
    r56 = DYMsg(r45, @selector(bounds));
    r57 = DYMsg(r45, @selector(bounds));
    r58 = DYCallSDK(CGRectGetMidX, r57, &local_0xe0, &local_0x160);
    r59 = DYCallSDK(CGRectGetMidY, r58, &local_0xe0, &local_0x160);
    if (g_data_0x88f360) goto label_0x3baab0;
    r60 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r61 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r62 = DYMsg(r60, @selector(setBackgroundColor:), r61);
    r63 = DYMsg(r60, @selector(layer));
    r64 = DYMsg(r63, @selector(setZPosition:), r61);
    r65 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(8, 8, 28, 28));
    r66 = DYMsg(r65, @selector(setContentMode:), 2);
    r67 = DYMsg(r65, @selector(setUserInteractionEnabled:), 0);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r69 = DYMsg(r68, @selector(CGColor));
    r70 = DYMsg(r65, @selector(layer));
    r71 = DYMsg(r70, @selector(setShadowColor:), r69);
    r72 = DYMsg(r65, @selector(layer));
    r73 = DYMsg(r72, @selector(setShadowOpacity:), r69);
    r74 = DYMsg(r65, @selector(layer));
    r75 = DYMsg(r74, @selector(setShadowRadius:), r69);
    r76 = DYMsg(r65, @selector(layer));
    r77 = DYMsg(r76, @selector(setShadowOffset:), r69);
    r78 = DYMsg(r60, @selector(addSubview:), r65);
    g_data_0x88f368 = r65;
    r79 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), __global_block_0x3bd434);
    r80 = DYMsg(r60, @selector(addAction:forControlEvents:), r79, 64);
    g_data_0x88f360 = r60;

label_0x3baab0: ;
    r81 = hook_or_fn_0x3bba9c();
    r82 = DYMsg(g_data_0x88f360, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r83 = DYMsg(g_data_0x88f360, @selector(superview));
    if (((r83 == r45) & 1)) goto label_0x3baaf8;
    r84 = DYMsg(g_data_0x88f360, @selector(removeFromSuperview));
    r85 = DYMsg(r45, @selector(addSubview:), g_data_0x88f360);
    r86 = DYMsg(g_data_0x88f360, @selector(setHidden:), 0);
    r87 = hook_or_fn_0x3bbafc(r86, 0);
    r88 = hook_or_fn_0x4684d8(r87, 0);
    goto label_0x3bab74;
    r89 = DYMsg((*DYVal(v8)), @selector(isEqualToString:), @"plugin_settings");
    if ((r89 & 1)) goto label_0x3bab30;
    r90 = DYMsg((*DYVal(v8)), @selector(isEqualToString:), @"open_settings");
    if (!r90) goto label_0x3babec;

label_0x3bab30: ;
    if (!r4) goto label_0x3babbc;
    r91 = hook_or_fn_0x4c5270(r4);
    goto label_0x3babbc;
    r92 = DYMsg(g_data_0x88f360, @selector(removeFromSuperview));
    g_data_0x88f360 = 0;
    g_data_0x88f368 = 0;

label_0x3bab74: ;
    r93 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r94 = DYMsg(r93, @selector(postNotificationName:object:userInfo:), @"DIInsCleanScreenDidChangeNotification", 0, @{@"active": @(0x0001f0)});
    r95 = hook_or_fn_0x48212c(r93, @"DIInsCleanScreenDidChangeNotification", 0);
    r96 = hook_or_fn_0x3ba01c(@"已进入清屏模式", 0, 1, 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3bb258;
    return arg0;

label_0x3babec: ;
    r97 = DYMsg((*DYVal(v8)), @selector(isEqualToString:), @"joker_author");
    if (!r97) goto label_0x3bac0c;
    r98 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(triggerFromCurrentScreenAuthor));
    goto label_0x3babbc;

label_0x3bac0c: ;
    r99 = DYMsg((*DYVal(v8)), @selector(isEqualToString:), @"native_more");
    if (!r99) goto label_0x3bac44;
    if (!arg1) goto label_0x3bb26c;
    r100 = DYCallSDK(NSSelectorFromString, @"showDislikeOnVideo", @"native_more");
    r101 = DYCallSDK(objc_opt_respondsToSelector, arg1, r100, @"native_more");
    if (!(r101 & 1)) goto label_0x3bb26c;
    r102 = DYMsg(arg1, r100, @"native_more");
    goto label_0x3babbc;

label_0x3bac44: ;
    if (!r1) goto label_0x3bac90;
    r103 = DYMsg(arg0, @selector(isEqualToString:), @"copy_desc");
    if (!r103) goto label_0x3bac9c;
    r104 = hook_or_fn_0x3bc348(r1, @"descriptionString", @"copy_desc");
    if (!r104) goto label_0x3bad78;
    goto label_0x3bada4;

label_0x3bac90: ;
    goto label_0x3bb2fc;

label_0x3bac9c: ;
    r105 = DYMsg(r1, @selector(isEqualToString:), @"copy_author");
    if (!r105) goto label_0x3bad24;
    r106 = hook_or_fn_0x3bc348(r1, @"author", @"copy_author");
    r107 = hook_or_fn_0x3bc348(r106, @"nickname", @"copy_author");
    r108 = hook_or_fn_0x3bc348(r106, @"uniqueID", @"copy_author");
    if (!r108) goto label_0x3bae60;
    goto label_0x3bae88;

label_0x3bad24: ;
    r109 = DYMsg(@"", @selector(isEqualToString:), @"copy_link");
    if (!r109) goto label_0x3bae44;
    r110 = hook_or_fn_0x3bc348(r1, @"shareInfo", @"copy_link");
    r111 = hook_or_fn_0x3bc348(r110, @"shareUrl", @"copy_link");
    if (!r111) goto label_0x3baf70;
    goto label_0x3baf8c;

label_0x3bad78: ;
    r112 = hook_or_fn_0x3bc348(@"", @"desc");
    r113 = DYMsg(objc_getClass("NSString"), @selector(class));
    r114 = DYCallSDK(objc_opt_isKindOfClass, ((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), r113);
    if (!(r114 & 1)) goto label_0x3bade0;
    r115 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r116 = DYMsg(((r112 == 0) ? DYVal(@"" ) : DYVal(r112)), @selector(stringByTrimmingCharactersInSet:), r115);
    goto label_0x3bade8;

label_0x3bade0: ;
    if (!(r114 & 1)) goto label_0x3badfc;
    r117 = DYMsg(@"", @selector(length));
    if (!r117) goto label_0x3bae30;
    r118 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r119 = DYMsg(r118, @selector(setString:), @"");
    goto label_0x3bae3c;

label_0x3bae30: ;

label_0x3bae3c: ;
    r120 = hook_or_fn_0x3ba01c();
    goto label_0x3bb2d8;

label_0x3bae44: ;
    r121 = DYMsg(@"", @selector(isEqualToString:), @"custom_parse");
    if (!r121) goto label_0x3baf14;
    r122 = hook_or_fn_0x3b0784(r121, @"custom_parse");
    goto label_0x3babbc;

label_0x3bae60: ;
    r123 = hook_or_fn_0x3bc348(@"", @"shortID");
    r124 = DYMsg(((r123 == 0) ? DYVal(@"" ) : DYVal(r123)), @selector(length));
    if (!r124) goto label_0x3baeb8;
    r125 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@（抖音号：%@）");
    goto label_0x3baec0;
    r126 = DYMsg(r110, @selector(length));
    if (!r126) goto label_0x3baefc;
    r127 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r128 = DYMsg(r127, @selector(setString:), r110);
    goto label_0x3baf08;

label_0x3baefc: ;

label_0x3baf08: ;
    r129 = hook_or_fn_0x3ba01c();
    goto label_0x3bb0c4;

label_0x3baf14: ;
    r130 = hook_or_fn_0x4e303c(r1);
    r131 = hook_or_fn_0x4ea7a8(r130);
    r132 = DYMsg(@"", @selector(isEqualToString:), @"media_download_main");
    if ((r132 & 1)) goto label_0x3baf50;
    r133 = DYMsg(@"", @selector(isEqualToString:), @"media_download");
    if (!r133) goto label_0x3bb0d0;

label_0x3baf50: ;
    if (!(r131 & 1)) goto label_0x3bafec;
    r134 = hook_or_fn_0x4ea998(r130, 0);
    goto label_0x3bb118;

label_0x3baf70: ;
    r135 = hook_or_fn_0x3bc348(r130, @"shareURL");
    r136 = DYMsg(objc_getClass("NSString"), @selector(class));
    r137 = DYCallSDK(objc_opt_isKindOfClass, r135, r136);
    if (!(r137 & 1)) goto label_0x3bafb4;
    r138 = DYMsg(r135, @selector(length));
    if (!r138) goto label_0x3bafb4;
    goto label_0x3bafb8;

label_0x3bafb4: ;
    r139 = DYMsg(0, @selector(length));
    if (r139) goto label_0x3bb080;
    r140 = hook_or_fn_0x3bc348(r1, @"itemID");
    if (!r140) goto label_0x3bb024;
    goto label_0x3bb040;

label_0x3bafec: ;
    r141 = hook_or_fn_0x4eab40();
    if (!r141) goto label_0x3bb110;
    r142 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd8, 1);
    goto label_0x3bb114;

label_0x3bb024: ;
    r143 = hook_or_fn_0x3bc348(r1, @"awemeID");
    r144 = DYMsg(objc_getClass("NSString"), @selector(class));
    r145 = DYCallSDK(objc_opt_isKindOfClass, r143, r144);
    if (!(r145 & 1)) goto label_0x3bb07c;
    r146 = DYMsg(r143, @selector(length));
    if (!r146) goto label_0x3bb07c;
    r147 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://www.douyin.com/video/%@");
    r148 = DYMsg(r147, @selector(length));
    if (!r148) goto label_0x3bb0b4;
    r149 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r150 = DYMsg(r149, @selector(setString:), r147);
    goto label_0x3bb0c0;

label_0x3bb0b4: ;

label_0x3bb0c0: ;
    r151 = hook_or_fn_0x3ba01c();
    goto label_0x3bb2d8;

label_0x3bb0d0: ;
    r152 = DYMsg(@selector(iconOnlyMode), @selector(isEqualToString:), @"media_download_all");
    if (!r152) goto label_0x3bb150;
    r153 = hook_or_fn_0x4ea998(r130, 1, @"media_download_all");
    r154 = DYMsg(r153, @selector(count));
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
    r159 = DYMsg(arg0, @selector(isEqualToString:), @"save_cover");
    if (!r159) goto label_0x3bb1b0;
    r160 = hook_or_fn_0x4ead04(r130, @"save_cover");
    if (!r160) goto label_0x3bb228;
    r161 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd0, 1);
    r162 = hook_or_fn_0x4e972c(r161, @"快捷菜单·保存封面", r3, 1);
    goto label_0x3bb238;

label_0x3bb1b0: ;
    r163 = DYMsg(arg0, @selector(isEqualToString:), @"save_audio");
    if (!r163) goto label_0x3bb148;
    r164 = hook_or_fn_0x4eadf4(r130, @"save_audio");
    if (!r164) goto label_0x3bb240;
    r165 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc8, 1);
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
    r170 = DYCallSDK(objc_begin_catch);
    r171 = DYCallSDK(objc_end_catch, r170);

label_0x3bb26c: ;
    if (!r1) goto label_0x3bb2f4;
    r172 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance));
    if (!(r172 & 1)) goto label_0x3bb2ac;
    r173 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance));
    goto label_0x3bb2b0;

label_0x3bb2ac: ;

label_0x3bb2b0: ;
    r174 = DYCallSDK(NSSelectorFromString, @"showLongPressPanelWithModel:configuration:hasMask:completion:");
    if (!0) goto label_0x3bb2f0;
    r175 = DYCallSDK(objc_opt_respondsToSelector, 0, r174);
    if (!(r175 & 1)) goto label_0x3bb2f0;
    r176 = DYMsg(0, r174, r1);
    goto label_0x3babbc;
    if (r174 != 1) goto label_0x3bb304;
    r177 = DYCallSDK(objc_begin_catch, 0, r174, r1, 0);
    r178 = DYCallSDK(objc_end_catch, r177, r174, r1, 0);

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
    r1 = DYMsg(@[@"model", @"awemeModel", @"currentAwemeModel", @"currentPlayModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r1) goto label_0x3bb384;

label_0x3bb344: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3bb354;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"model", @"awemeModel", @"currentAwemeModel", @"currentPlayModel"]);

label_0x3bb354: ;
    r3 = hook_or_fn_0x3bc348(arg0, v8[0]);
    if (r3) goto label_0x3bb41c;
    if ((0 + 1) < r1) goto label_0x3bb348;
    r4 = DYMsg(@[@"model", @"awemeModel", @"currentAwemeModel", @"currentPlayModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r4) goto label_0x3bb344;

label_0x3bb384: ;
    r5 = DYMsg(arg0, @selector(parentViewController));
    if (!r5) goto label_0x3bb40c;
    r6 = DYMsg(@[@"model", @"awemeModel", @"currentAwemeModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r6) goto label_0x3bb40c;

label_0x3bb3bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3bb3cc;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"model", @"awemeModel", @"currentAwemeModel"]);
    r8 = DYMsg(arg0, @selector(parentViewController));
    r9 = hook_or_fn_0x3bc348(r8, (*DYVal(v8))[0]);
    if (r9) goto label_0x3bb420;
    if ((0 + 1) < r6) goto label_0x3bb3c0;
    r10 = DYMsg(@[@"model", @"awemeModel", @"currentAwemeModel"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r10) goto label_0x3bb3bc;
    r11 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(currentVisibleAwemeModel));

label_0x3bb41c: ;
    if (stack_chk_guard != v8) goto label_0x3bb448;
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
    r4 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, __global_block_0x3bf8f0, v4);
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
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r1) goto label_0x3bb558;
    r2 = hook_or_fn_0x3bd57c(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3bb560;
    g_data_0x88f650 = (g_data_0x88f650 + 1);
    goto label_0x3bb648;

label_0x3bb558: ;
    goto label_0x3bb5fc;
    r3 = DYMsg(r1, @selector(isHidden));
    if ((r3 & 1)) goto label_0x3bb5cc;
    r4 = DYMsg(r1, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3bb5cc;
    r5 = hook_or_fn_0x3bd74c(r1);
    if ((r5 & 1)) goto label_0x3bb5cc;
    if (!DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController")) goto label_0x3bb5cc;
    r6 = DYMsg(r1, @selector(rootViewController));
    r7 = hook_or_fn_0x3bd834(r6, r1, DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if (!(r7 & 1)) goto label_0x3bb5d0;
    goto label_0x3bb600;
    r8 = DYMsg(r1, @selector(isHidden));
    if ((r8 & 1)) goto label_0x3bb5f4;
    r9 = DYMsg(r1, @selector(alpha));
    if (d0 <= DYVal(1)[0x370]) goto label_0x3bb5f4;
    r10 = hook_or_fn_0x3bd74c(r1, r1, DYCallSDK(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if (!(r10 & 1)) goto label_0x3bb824;

label_0x3bb5f4: ;

label_0x3bb5fc: ;
    if (g_data_0x88bec8 != 1) goto label_0x3bb648;
    g_data_0x88f650 = (g_data_0x88f650 + 1);
    r11 = DYCallSDK(dispatch_time, 0, 0x26be3680);
    r12 = DYCallSDK(dispatch_after, r11, dispatch_main_q, &local_0x38);

label_0x3bb648: ;
    if (g_data_0x88bec7 == 1) goto label_0x3bb668;
    r13 = DYMsg(g_data_0x88f360, @selector(setHidden:), v2);

label_0x3bb668: ;
    r14 = hook_or_fn_0x3bdcf8();
    r15 = hook_or_fn_0x3bdcf8(r14);
    r16 = hook_or_fn_0x3bdcf8(r15);
    if (!(r16 & 1)) goto label_0x3bb78c;
    if (!r1) goto label_0x3bb7a8;
    if (!(v8 & 1)) goto label_0x3bb7a8;
    if (!g_data_0x88f3a8) goto label_0x3bb7b0;
    r17 = DYMsg(g_data_0x88f3a8, @selector(refreshVisualStyle));
    r18 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r19 = DYMsg(r18, @selector(objectForKey:), @"DYInsEnhancedMore_FloatPosX");
    r20 = DYMsg(r18, @selector(objectForKey:), @"DYInsEnhancedMore_FloatPosY");
    if (!r19) goto label_0x3bba20;
    if (!r20) goto label_0x3bba20;
    r21 = DYMsg(g_data_0x88f3a8, @selector(bounds));
    r22 = DYCallSDK(CGRectGetWidth, r21, @"DYInsEnhancedMore_FloatPosY");
    r23 = DYMsg(g_data_0x88f3a8, @selector(bounds));
    r24 = DYCallSDK(CGRectGetHeight, r23, @"DYInsEnhancedMore_FloatPosY");
    r25 = DYMsg(r1, @selector(safeAreaInsets));
    r26 = DYMsg(r1, @selector(safeAreaInsets));
    r27 = DYMsg(r1, @selector(bounds));
    r28 = DYCallSDK(CGRectGetWidth, r27, @"DYInsEnhancedMore_FloatPosY");
    r29 = DYMsg(r19, @selector(doubleValue));
    r30 = DYMsg(r1, @selector(bounds));
    r31 = DYCallSDK(CGRectGetHeight, r30, @"DYInsEnhancedMore_FloatPosY");
    r32 = DYMsg(r20, @selector(doubleValue));
    r33 = DYMsg(g_data_0x88f3a8, @selector(setCenter:), @"DYInsEnhancedMore_FloatPosY");
    goto label_0x3bba20;

label_0x3bb78c: ;
    r34 = DYMsg(g_data_0x88f3a8, @selector(removeFromSuperview));
    g_data_0x88f3a8 = 0;
    goto label_0x3bba6c;
    r35 = DYMsg(g_data_0x88f3a8, @selector(setHidden:), 1);
    goto label_0x3bba6c;

label_0x3bb7b0: ;
    r36 = hook_or_fn_0x3bc848();
    r37 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r38 = DYMsg(r37, @selector(objectForKey:), @"DYInsEnhancedMore_FloatPosX");
    r39 = DYMsg(r37, @selector(objectForKey:), @"DYInsEnhancedMore_FloatPosY");
    if (!r38) goto label_0x3bb854;
    r40 = DYMsg(r38, @selector(doubleValue));
    if (!r39) goto label_0x3bb868;
    r41 = DYMsg(r39, @selector(doubleValue));
    goto label_0x3bb878;
    if (!DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController")) goto label_0x3bb5f8;
    r42 = DYMsg(r1, @selector(rootViewController));
    r43 = hook_or_fn_0x3bda64(r42, r1, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"));
    goto label_0x3bb5f8;
    r44 = DYMsg(r1, @selector(bounds));
    if (r39) goto label_0x3bb818;
    r45 = DYMsg(r1, @selector(bounds));

label_0x3bb878: ;
    r46 = DYMsg(objc_getClass("DIInsEnhancedMoreFloatButton"), @selector(buttonWithType:), 0);
    r47 = DYMsg(r46, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r48 = DYMsg(r46, @selector(setCenter:), 0);
    r49 = DYMsg(r46, @selector(layer));
    r50 = DYMsg(r49, @selector(setZPosition:), 0);
    r51 = hook_or_fn_0x3bdd3c(r49, 0);
    r52 = hook_or_fn_0x3bdd78(r51, 0);
    if (!r52) goto label_0x3bb8ec;
    goto label_0x3bb908;

label_0x3bb8ec: ;
    r53 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 10);
    r54 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r53);
    r55 = DYMsg(r46, @selector(bounds));
    r56 = DYMsg(r54, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r57 = DYMsg(r54, @selector(setAutoresizingMask:), 18);
    r58 = DYMsg(r54, @selector(setUserInteractionEnabled:), 0);
    r59 = DYMsg(r46, @selector(addSubview:), r54);
    r60 = DYMsg(r46, @selector(setBlurBg:), r54);
    r61 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(7, 7, 28, 28));
    r62 = DYMsg(r61, @selector(setUserInteractionEnabled:), 0);
    r63 = DYMsg(r46, @selector(addSubview:), r61);
    r64 = DYMsg(r46, @selector(setIconIV:), r61);
    r65 = DYMsg(r46, @selector(refreshVisualStyle));
    *&local_0x30 = /* weak */ r46;
    r66 = DYMsg(objc_getClass("UIAction"), @selector(actionWithHandler:), &local_0x8);
    r67 = DYMsg(r46, @selector(addAction:forControlEvents:), r66, 64);
    r68 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r46, @selector(handleFloatPan:));
    r69 = DYMsg(r46, @selector(addGestureRecognizer:), r68);
    g_data_0x88f3a8 = r46;
    r70 = DYMsg(g_data_0x88f3a8, @selector(superview));
    if (r70 == r1) goto label_0x3bba58;
    r71 = DYMsg(g_data_0x88f3a8, @selector(removeFromSuperview));
    r72 = DYMsg(r1, @selector(addSubview:), g_data_0x88f3a8);

label_0x3bba58: ;
    r73 = DYMsg(g_data_0x88f3a8, @selector(setHidden:), 0);
    r74 = DYMsg(r1, @selector(bringSubviewToFront:), g_data_0x88f3a8);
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
    r3 = DYCallSDK(CGAffineTransformMakeScale, r2, arg1, arg2, arg3);
    r4 = DYMsg(g_data_0x88f360, @selector(setTransform:), &local_0x0);
    r5 = hook_or_fn_0x3bc730(r4, arg1, &local_0x0, arg3);
    r6 = DYMsg(g_data_0x88f360, @selector(setAlpha:), 8);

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
    r1 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r2 = DYMsg(r1, @selector(rootViewController));
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (r3) goto label_0x3bc2e8;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(connectedScenes));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (!r7) goto label_0x3bbc7c;

label_0x3bbbc0: ;

label_0x3bbbc4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3bbbd4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x3bbbd4: ;
    r9 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x3bbc64;
    r11 = DYMsg(v8[0], @selector(windows));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r12) goto label_0x3bbc60;

label_0x3bbc14: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3bbc24;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x3bbc24: ;
    r14 = DYMsg(v8[0], @selector(isHidden));
    if ((r14 & 1)) goto label_0x3bbc48;
    r15 = DYMsg(v8[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x3bbc48;
    r16 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r12) goto label_0x3bbc18;
    r17 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r17) goto label_0x3bbc14;
    if ((0 + 1) < r7) goto label_0x3bbbc4;
    r18 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (r18) goto label_0x3bbbc0;
    r19 = DYMsg(r4, @selector(count));
    if (!r1) goto label_0x3bbc94;
    if (r19) goto label_0x3bbc94;
    r20 = DYMsg(r4, @selector(addObject:), r1);

label_0x3bbc94: ;
    r21 = DYMsg(r4, @selector(count));
    if (!r21) goto label_0x3bc2a4;
    r22 = DYMsg(r4, @selector(lastObject));
    r23 = DYMsg(r4, @selector(removeLastObject));
    if (r22 == g_data_0x88f360) goto label_0x3bbe30;
    r24 = DYMsg(r22, @selector(isDescendantOfView:), g_data_0x88f360);
    if ((r24 & 1)) goto label_0x3bbe30;
    r25 = DYMsg(r22, @selector(class));
    r26 = DYCallSDK(NSStringFromClass, r25, g_data_0x88f360);
    r27 = DYMsg(r26, @selector(hasPrefix:), @"DKPrompt");
    if ((r27 & 1)) goto label_0x3bbe2c;
    r28 = DYMsg(r26, @selector(isEqualToString:), @"DIInsEnhancedMoreMenuOverlay");
    if ((r28 & 1)) goto label_0x3bbe2c;
    if (!r22) goto label_0x3bbdc8;
    if (r22 == g_data_0x88f360) goto label_0x3bbdc8;
    r29 = DYMsg(r22, @selector(isDescendantOfView:), g_data_0x88f360);
    if ((r29 & 1)) goto label_0x3bbdc8;
    r30 = DYMsg(r22, @selector(class));
    r31 = DYCallSDK(NSStringFromClass, r30, g_data_0x88f360);
    r32 = DYMsg(r31, @selector(hasPrefix:), @"TTPlayer");
    if ((r32 & 1)) goto label_0x3bbdc4;
    r33 = DYMsg(r31, @selector(hasPrefix:), @"TTMetal");
    if ((r33 & 1)) goto label_0x3bbdc4;
    r34 = DYMsg(r31, @selector(hasPrefix:), @"AVPlayer");
    if ((r34 & 1)) goto label_0x3bbdc4;
    r35 = DYMsg(r31, @selector(hasPrefix:), @"DKPrompt");
    if ((r35 & 1)) goto label_0x3bbdc4;
    r36 = DYMsg(r31, @selector(isEqualToString:), @"DIInsEnhancedMoreMenuOverlay");
    if ((r36 & 1)) goto label_0x3bbdc4;
    r37 = DYMsg(r31, @selector(containsString:), @"FeedTableView");
    if ((r37 & 1)) goto label_0x3bbdc4;
    r38 = DYMsg(r31, @selector(containsString:), @"FeedViewCell");
    if (!(r38 & 1)) goto label_0x3bbe38;
    r39 = DYMsg(r22, @selector(subviews));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r40) goto label_0x3bbe28;

label_0x3bbdf4: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3bbe04;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x3bbe04: ;
    r42 = DYMsg(r4, @selector(addObject:), v8[0]);
    if ((0 + 1) < r40) goto label_0x3bbdf8;
    r43 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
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
    r53 = DYMsg(r39, @selector(containsString:), @"ProgressContainer");
    if ((r53 & 1)) goto label_0x3bbfc4;
    r54 = DYMsg(r39, @selector(containsString:), @"ProgressSlider");
    if ((r54 & 1)) goto label_0x3bbfc4;
    r55 = DYMsg(r39, @selector(containsString:), @"ProgressTime");
    if ((r55 & 1)) goto label_0x3bbfc4;
    r56 = DYMsg(r39, @selector(containsString:), @"PlayInteractionProgress");
    if ((r56 & 1)) goto label_0x3bbfc4;

label_0x3bbf3c: ;
    r57 = hook_or_fn_0x3bc418(r22, g_data_0x88f620);
    if ((r57 & 1)) goto label_0x3bbf58;
    r58 = DYMsg(r39, @selector(containsString:), @"Danmaku");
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
    r62 = DYMsg(r22, @selector(isDescendantOfView:), g_data_0x88f360);
    if ((r62 & 1)) goto label_0x3bbe28;
    if (g_data_0x88f350) goto label_0x3bc018;
    r63 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f350 = r63;
    r64 = DYMsg(r22, @selector(class));
    r65 = DYCallSDK(NSStringFromClass, r64, g_data_0x88f640, g_data_0x88f360);
    r66 = DYMsg(r65, @selector(isEqualToString:), @"AWENormalModeTabBar");
    if ((r66 & 1)) goto label_0x3bc0b8;
    r67 = DYMsg(r65, @selector(isEqualToString:), @"AWEBaseTabBar");
    if ((r67 & 1)) goto label_0x3bc0b8;
    r68 = DYMsg(r65, @selector(isEqualToString:), @"AWEFakeTabBar");
    if ((r68 & 1)) goto label_0x3bc0b8;
    r69 = DYMsg(r65, @selector(isEqualToString:), @"UITabBar");
    if ((r69 & 1)) goto label_0x3bc0b8;
    r70 = DYMsg(r65, @selector(isEqualToString:), @"_UIBottomTabBarGroupView");
    if ((r70 & 1)) goto label_0x3bc0b8;
    r71 = DYMsg(r65, @selector(isEqualToString:), @"DIInsLiquidGlassTabBarView");
    if ((r71 & 1)) goto label_0x3bc0b8;
    r72 = DYMsg(r65, @selector(isEqualToString:), @"DKGlassTabBarView");
    if (!(r72 & 1)) goto label_0x3bc234;

label_0x3bc0b8: ;
    r73 = DYMsg(g_data_0x88f350, @selector(containsObject:), r22);
    if ((r73 & 1)) goto label_0x3bc188;
    r74 = DYMsg(r22, @selector(isHidden));
    r75 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r74);
    r76 = DYCallSDK(objc_setAssociatedObject, r22, 0x88bece, r75, 1);
    r77 = DYMsg(r22, @selector(alpha));
    r78 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r79 = DYCallSDK(objc_setAssociatedObject, r22, 0x88becf, r78, 1);
    r80 = DYMsg(g_data_0x88f350, @selector(addObject:), r22);
    if (!(1 & 1)) goto label_0x3bc188;
    r81 = DYMsg(r22, @selector(isHidden));
    if ((r81 & 1)) goto label_0x3bc188;
    if (g_data_0x88f358) goto label_0x3bc180;
    r82 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f358 = r82;
    r83 = DYMsg(g_data_0x88f358, @selector(addObject:), r22);
    r84 = DYMsg(r22, @selector(isHidden));
    if ((r84 & 1)) goto label_0x3bc194;
    r85 = DYMsg(r22, @selector(setHidden:), 1);

label_0x3bc194: ;
    if (!(1 & 1)) goto label_0x3bbe28;
    r86 = DYMsg(r22, @selector(alpha));
    if (d0 <= d13) goto label_0x3bbe28;
    r87 = DYMsg(r22, @selector(setAlpha:), 0.0);
    goto label_0x3bbe28;

label_0x3bc1bc: ;
    r88 = DYMsg(r22, @selector(window));
    if (r88) goto label_0x3bc1e4;
    r89 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    if (!r89) goto label_0x3bc24c;
    r90 = DYMsg(r89, @selector(bounds));
    r91 = DYCallSDK(CGRectGetWidth, r90);
    r92 = DYMsg(r22, @selector(bounds));
    r93 = DYMsg(r22, @selector(convertRect:toView:), r89, v3);
    r94 = DYCallSDK(CGRectGetMidX, r89, r89);
    if (d0 <= (d8 * d14)) goto label_0x3bbf58;
    r95 = DYCallSDK(CGRectGetWidth, r94, r89);
    goto label_0x3bbf58;

label_0x3bc234: ;
    r96 = DYMsg(objc_getClass("UITabBar"), @selector(class));
    r97 = DYCallSDK(objc_opt_isKindOfClass, r22, r96);
    goto label_0x3bc0bc;
    r98 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r99 = DYMsg(r98, @selector(bounds));
    r100 = DYCallSDK(CGRectGetWidth, r99, r96);
    r101 = DYMsg(r22, @selector(frame));
    goto label_0x3bc204;

label_0x3bc274: ;
    r102 = DYCallSDK(dispatch_once, 0x88f638, __global_block_0x3bc4f4);
    goto label_0x3bbe48;

label_0x3bc28c: ;
    r103 = DYCallSDK(dispatch_once, 0x88f648, __global_block_0x3bc4b8);
    goto label_0x3bbfa8;

label_0x3bc2a4: ;
    if (!g_data_0x88f360) goto label_0x3bc2e0;
    r104 = DYMsg(g_data_0x88f360, @selector(superview));
    if (!r104) goto label_0x3bc2e0;
    r105 = DYMsg(g_data_0x88f360, @selector(superview));
    r106 = DYMsg(r105, @selector(bringSubviewToFront:), g_data_0x88f360);
    if (stack_chk_guard != v8) goto label_0x3bc300;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsEnhancedMoreMenuOverlay")), @selector(initWithFrame:), CGRectMake(frame, anchorRect, interactionVC, explicitAweme));
    if (!r1) goto label_0x3b51a0;
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_interactionVC = /* weak */ frame;
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_explicitAweme = anchorRect;
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_liveMode = interactionVC;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_rowViews = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_dividerViews = r3;
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_draggingIndex = 9223372036854775807;
    r4 = DYMsg(r1, @selector(bounds));
    r5 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, anchorRect, interactionVC, explicitAweme));
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_dimView = r5;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), frame, anchorRect);
    r7 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_dimView, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_dimView, @selector(setAlpha:), 0.0);
    r9 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(dismissAnimated));
    r10 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_dimView, @selector(addGestureRecognizer:), r9);
    r11 = DYMsg(r1, @selector(addSubview:), ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_dimView);
    r12 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.2, interactionVC, explicitAweme));
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost = r12;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r14 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(setBackgroundColor:), r13);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowColor:), r16);
    r19 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowOpacity:), r16);
    r21 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowRadius:), r16);
    r23 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowOffset:), r16);
    r25 = DYMsg(r1, @selector(addSubview:), ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost);
    r26 = hook_or_fn_0x3bdd3c(r25, frame, ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(dismissAnimated));
    r27 = hook_or_fn_0x3bdd78(r26, frame, ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(dismissAnimated));
    if (!r27) goto label_0x3b4f9c;
    r28 = DYMsg(DYMsg(objc_getClass("DKGlassFlexView"), @selector(alloc)), @selector(initWithEffect:), r27);
    r29 = DYMsg(r28, @selector(setFlexSourceView:), ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost);
    r30 = DYMsg(r28, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 26);
    r32 = DYMsg(r28, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r34 = hook_or_fn_0x038560(r32, 26, 0, 0);
    if (!r34) goto label_0x3b4ef8;
    r35 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), 0);
    r36 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformRadius:), r35);
    r37 = DYMsg(r28, @selector(setCornerConfiguration:), r36);

label_0x3b4ef8: ;
    if (r26 != 1) goto label_0x3b5030;
    r38 = DYMsg(r28, @selector(setOverrideUserInterfaceStyle:), 0);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r40 = DYMsg(r28, @selector(contentView));
    r41 = DYMsg(r40, @selector(setBackgroundColor:), r39);
    r42 = DYMsg(r28, @selector(layer));
    r43 = DYMsg(r42, @selector(setBorderWidth:), 0.6);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r39, v3);
    goto label_0x3b5094;
    r45 = DYMsg(DYMsg(r40[0xba8], @selector(alloc)), @selector(initWithFrame:), CGRectMake(1, 0.22, 0.0705882, 0.32));
    r46 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r47 = DYMsg(r45, @selector(setBackgroundColor:), r46);
    r48 = DYMsg(r45, @selector(layer));
    r49 = DYMsg(r48, @selector(setCornerRadius:), 24);
    r50 = DYMsg(r45, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r52 = DYMsg(r45, @selector(layer));
    r53 = DYMsg(r52, @selector(setBorderWidth:), 0.7);
    goto label_0x3b5088;

label_0x3b5030: ;
    r54 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r55 = DYMsg(r45, @selector(contentView));
    r56 = DYMsg(r55, @selector(setBackgroundColor:), r54);
    r57 = DYMsg(r45, @selector(layer));
    r58 = DYMsg(r57, @selector(setBorderWidth:), 0.6);

label_0x3b5088: ;
    r59 = DYMsg(v0, @selector(cardBorder));

label_0x3b5094: ;
    r60 = DYMsg(v0, @selector(CGColor));
    r61 = DYMsg(r45, @selector(layer));
    r62 = DYMsg(r61, @selector(setBorderColor:), r60);
    r63 = DYMsg(r45, @selector(setClipsToBounds:), 1);
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_cardHost = r45;
    r64 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(addSubview:), ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_cardHost);
    r65 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView = r65;
    r66 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(setShowsVerticalScrollIndicator:), 0);
    r67 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(setAlwaysBounceVertical:), 0);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r69 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(setBackgroundColor:), r68);
    r70 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(setClipsToBounds:), 1);
    r71 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(layer));
    r72 = DYMsg(r71, @selector(setCornerRadius:), 24);
    r73 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView, @selector(layer));
    r74 = DYMsg(r73, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r75 = DYMsg(((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_shadowHost, @selector(addSubview:), ((DIInsEnhancedMoreMenuOverlay *)(id)DYVal(r1))->_scrollView);
    r76 = DYMsg(r1, @selector(buildDisplayItems));
    r77 = DYMsg(r1, @selector(rebuildMenuRows));
    r78 = DYMsg(r1, @selector(layoutMenuCard));
    return r1;

label_0x3b4f9c: ;
label_0x3b51a0: ;
    return (id)DYVal();
}

// [0x3b51c0..0x3b51fc]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsEnhancedMoreMenuOverlay")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(layoutMenuCard));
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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(setDisplayItems:), r1);
    r3 = DYMsg(self, @selector(liveMode));
    if (!r3) goto label_0x3b53e0;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    (DYVal(&local_0xd8[0x10]))(&local_0xd8, @"live_clean_toggle", ((g_data_0x88bec8 != 0) ? DYVal(@"退出直播清屏" ) : DYVal(@"直播间清屏")), @"fullscreen");
    return;
    (DYVal(&local_0xd8[0x10]))(&local_0xd8, @"live_clean_options", @"清屏隐藏项", @"grid");
    return;
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(integerForKey:), @"DYInsDefaultLiveQuality");
    if (((r6 >> 63) & 1)) goto label_0x3b5328;
    r7 = DYMsg(@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(count));
    if (r6 < r7) goto label_0x3b532c;

label_0x3b5328: ;

label_0x3b532c: ;
    r8 = DYMsg(@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"画质 · %@");
    (DYVal(&local_0xd8[0x10]))(&local_0xd8, @"live_quality", r9, @"sparkles");
    return;
    r10 = DYMsg(objc_getClass("DIProLiveRecorder"), @selector(shared));
    r11 = DYMsg(r10, @selector(recording));
    if (!r11) goto label_0x3b5480;
    r12 = DYCallSDK(CACurrentMediaTime, r11, @"live_quality", r9, @"sparkles");
    r13 = DYMsg(r10, @selector(startAt));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"停止录制 · %02ld:%02ld");
    goto label_0x3b5488;

label_0x3b53e0: ;
    r15 = DYMsg(self, @selector(explicitAweme));
    if (r15) goto label_0x3b5424;
    r16 = DYMsg(self, @selector(interactionVC));
    r17 = hook_or_fn_0x3bb308(r16);
    if (!r17) goto label_0x3b5904;

label_0x3b5424: ;
    r18 = hook_or_fn_0x4e303c(r17);
    if (!r18) goto label_0x3b5544;
    r19 = hook_or_fn_0x4ea7a8(r18);
    if (!r19) goto label_0x3b554c;
    r20 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"images");
    r21 = DYMsg(r20, @selector(count));
    goto label_0x3b5918;

label_0x3b5480: ;
    (r20[0x10])(r20, @"live_record_toggle", @"直播录制 · 开始", @"reels");
    return;
    r22 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r23 = DYMsg(r22, @selector(liveLocalGiftEnabled));
    (r20[0x10])(r20, @"live_local_gift", ((r23 != 0) ? DYVal(@"本地模拟刷礼 · 已开" ) : DYVal(@"本地模拟刷礼")), @"like");
    return;
    r24 = DKPrefBool(@"DYInsLiveInRoomDuration", @"live_local_gift", ((r23 != 0) ? DYVal(@"本地模拟刷礼 · 已开" ) : DYVal(@"本地模拟刷礼")), @"like");
    r25 = DYMsg(r18[0xb90], @selector(standardUserDefaults));
    r26 = DYMsg(r25, @selector(integerForKey:), @"DYInsLiveInRoomDurationAttachMode");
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
    r27 = DYMsg(DYVal(0)[0xb88], @selector(stringWithFormat:), @"开播时长 · %@");
    (r20[0x10])(r20, @"live_duration_opt", r27, @"clock");
    return;
    (r20[0x10])(r20, @"live_analysis", @"直播数据分析", @"sparkles");
    return;
    r28 = DYMsg(r18[0xb90], @selector(standardUserDefaults));
    r29 = DYMsg(r28, @selector(boolForKey:), @"DYInsLiveMysteryRevealEnabled");
    if (!r29) goto label_0x3b5658;
    r30 = hook_or_fn_0x2046a4(r28, @"live_analysis", @"DYInsLiveMysteryRevealEnabled", @"sparkles");
    if (!r30) goto label_0x3b5628;
    r31 = DYMsg(DYVal(0)[0xb88], @selector(stringWithFormat:), @"本场神秘人 · %lu");
    goto label_0x3b5630;

label_0x3b5628: ;

label_0x3b5630: ;
    r32 = (r20[0x10])(r20, @"live_mystery_roster", @"本场神秘人", @"eye");
    if (!r30) goto label_0x3b5658;
    r33 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (!r34) goto label_0x3b56ec;

label_0x3b5698: ;

label_0x3b569c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x3b56ac;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x3b56ac: ;
    r36 = DYMsg(v8[0], @selector(active));
    if (!r36) goto label_0x3b56c8;
    r37 = DYMsg(v8[0], @selector(scheduleActive));
    if ((r37 & 1)) goto label_0x3b56e4;
    if ((0 + 1) < r34) goto label_0x3b569c;
    r38 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0x100), 16);
    if (r38) goto label_0x3b5698;

label_0x3b56e4: ;
    goto label_0x3b56f4;

label_0x3b56ec: ;
    r39 = (r20[0x10])(r20, @"live_timed_danmaku", @"直播定时弹幕", @"comment");
    r40 = hook_or_fn_0x190cc4(@"livePK.enabled", @"live_timed_danmaku", @"直播定时弹幕", @"comment");
    (r20[0x10])(r20, @"live_pk_bar", ((r40 != 0) ? DYVal(@"PK 进度条 · 开" ) : DYVal(@"PK 进度条 · 关")), @"grid");
    return;
    r41 = hook_or_fn_0x190cc4(@"seatAudience.enabled", @"live_pk_bar", ((r40 != 0) ? DYVal(@"PK 进度条 · 开" ) : DYVal(@"PK 进度条 · 关")), @"grid");
    (r20[0x10])(r20, @"live_seat_audience", ((r41 != 0) ? DYVal(@"连线主播人数 · 开" ) : DYVal(@"连线主播人数 · 关")), @"friends");
    return;
    r42 = hook_or_fn_0x1d695c(r20, @"live_seat_audience", ((r41 != 0) ? DYVal(@"连线主播人数 · 开" ) : DYVal(@"连线主播人数 · 关")), @"friends");
    r43 = (r20[0x10])(r20, @"live_auto_exit", ((r42 != 0) ? DYVal(@"关播自动退出 · 开" ) : DYVal(@"关播自动退出 · 关")), @"shield");
    r44 = hook_or_fn_0x1d6464(r43, @"live_auto_exit", ((r42 != 0) ? DYVal(@"关播自动退出 · 开" ) : DYVal(@"关播自动退出 · 关")), @"shield");
    r45 = DYMsg(DYVal(0)[0xb88], @selector(stringWithFormat:), @"直播定时 · %@");
    r46 = (r20[0x10])(r20, @"live_sleep_timer", r45, @"clock");
    r47 = DYMsg(objc_getClass("DIMoreMenuDisplayItem"), @selector(new));
    r48 = DYMsg(r47, @selector(setConfigID:), @"plugin_settings");
    r49 = DYMsg(r47, @selector(setActionID:), @"plugin_settings");
    r50 = DYMsg(r47, @selector(setTitle:), @"插件设置");
    r51 = DYMsg(r47, @selector(setIconKey:), @"sliders");
    r52 = DYMsg(r47, @selector(setGroup:), 3);
    r53 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), r47, @"plugin_settings");
    r54 = hook_or_fn_0x3b9cb0(r53, @"live_sleep_timer", r47, @"plugin_settings");
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1c0, 16);
    if (!r55) goto label_0x3b58f0;

label_0x3b5888: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x3b5898;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x3b5898: ;
    r57 = DYMsg(r17, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r57) goto label_0x3b58d4;
    r58 = DYMsg(self, @selector(displayItems));
    r59 = DYMsg(r58, @selector(addObject:), r57);
    if ((0 + 1) < r55) goto label_0x3b588c;
    r60 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1c0, 16);
    if (r60) goto label_0x3b5888;
    goto label_0x3b5dc4;

label_0x3b5904: ;

label_0x3b590c: ;
    r61 = hook_or_fn_0x3c0e68();
    r62 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x140, 16);
    if (!r62) goto label_0x3b5c80;

label_0x3b5950: ;

label_0x3b5954: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3b5964;
    r63 = DYCallSDK(objc_enumerationMutation, r61);

label_0x3b5964: ;
    r64 = hook_or_fn_0x3c0f40(v8[0]);
    if (!r64) goto label_0x3b5c58;
    r65 = DYMsg(r64, @selector(objectForKeyedSubscript:), @"group");
    r66 = DYMsg(r65, @selector(integerValue));
    r67 = DYMsg(v8[0], @selector(isEqualToString:), @"media_download");
    r68 = DYMsg(objc_getClass("DIMoreMenuDisplayItem"), @selector(new));
    r69 = DYMsg(r68, @selector(setConfigID:), v8[0]);
    if (!r67) goto label_0x3b5ac4;
    r70 = DYMsg(r68, @selector(setActionID:), @"media_download_main");
    if (!0) goto label_0x3b5be4;
    r71 = hook_or_fn_0x4eb46c(0, @"media_download_main");
    r72 = DYMsg(r68, @selector(setTitle:), ((r71 == 0) ? DYVal(@"保存当前图片" ) : DYVal(r71)));
    r73 = DYMsg(r68, @selector(setIconKey:), @"download");
    r74 = DYMsg(r68, @selector(setGroup:), r66);
    r75 = DYMsg(self, @selector(displayItems));
    r76 = DYMsg(r75, @selector(addObject:), r68);
    if (!0) goto label_0x3b5bf0;
    r77 = DYMsg(objc_getClass("DIMoreMenuDisplayItem"), @selector(new));
    r78 = DYMsg(r77, @selector(setConfigID:), v8[0]);
    r79 = DYMsg(r77, @selector(setActionID:), @"media_download_all");
    r80 = hook_or_fn_0x4eb570(0, @"media_download_all");
    r81 = DYMsg(r77, @selector(setTitle:), ((r80 == 0) ? DYVal(@"保存全部图片" ) : DYVal(r80)));
    r82 = DYMsg(r77, @selector(setIconKey:), @"grid");
    r83 = DYMsg(r77, @selector(setGroup:), r66);
    r84 = DYMsg(self, @selector(displayItems));
    r85 = DYMsg(r84, @selector(addObject:), r77);
    goto label_0x3b5c50;

label_0x3b5ac4: ;
    r86 = DYMsg(v0, @selector(setActionID:), r80);
    r87 = DYMsg(r64, @selector(objectForKeyedSubscript:), @"title");
    r88 = DYMsg(r68, @selector(setTitle:), ((r87 == 0) ? DYVal(r80 ) : DYVal(r87)));
    r89 = DYMsg(r80, @selector(isEqualToString:), @"clean_screen");
    if (!r89) goto label_0x3b5b1c;
    if (!g_data_0x88bec7) goto label_0x3b5b1c;
    r90 = DYMsg(r68, @selector(setTitle:), @"退出清屏");

label_0x3b5b1c: ;
    r91 = DYMsg(r80, @selector(isEqualToString:), @"auto_play");
    if (!r91) goto label_0x3b5b50;
    r92 = hook_or_fn_0x3bc304(r91, @"auto_play");
    r93 = DYMsg(r68, @selector(setTitle:), ((r92 != 0) ? DYVal(@"自动连播 · 开" ) : DYVal(@"自动连播 · 关")));

label_0x3b5b50: ;
    r94 = DYMsg(r80, @selector(isEqualToString:), @"speed_adjust");
    if (!r94) goto label_0x3b5bac;
    if (d10 <= d9) goto label_0x3b5b9c;
    r95 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"倍速  %.2gx");
    r96 = DYMsg(r68, @selector(setTitle:), r95);
    if (d10 <= d9) goto label_0x3b5bac;

label_0x3b5bac: ;
    r97 = DYMsg(r64, @selector(objectForKeyedSubscript:), @"icon");
    r98 = DYMsg(r68, @selector(setIconKey:), ((r97 == 0) ? DYVal(@"sparkles" ) : DYVal(r97)));
    goto label_0x3b5c30;

label_0x3b5be4: ;
    if (!(1 & 1)) goto label_0x3b5bf8;
    goto label_0x3b5c10;
    goto label_0x3b5c54;

label_0x3b5bf8: ;
    r99 = hook_or_fn_0x4eb428(0);

label_0x3b5c10: ;
    r100 = DYMsg(r68, @selector(setTitle:), ((v8 == 0) ? DYVal(@"无水印保存视频" ) : DYVal(v8)));
    if ((r61 & 1)) goto label_0x3b5c2c;
    r101 = DYMsg(r68, @selector(setIconKey:), @"download");
    r102 = DYMsg(r68, @selector(setGroup:), r84);
    r103 = DYMsg(0, @selector(displayItems));
    r104 = DYMsg(r103, @selector(addObject:), r68);
    if ((0 + 1) < r62) goto label_0x3b5954;
    r105 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x140, 16);
    if (r105) goto label_0x3b5950;
    if (g_data_0x88bec7 != 1) goto label_0x3b5d0c;

label_0x3b5c9c: ;
    r106 = DYMsg(0, @selector(displayItems));
    r107 = DYMsg(r106, @selector(count));
    if (0 >= r107) goto label_0x3b5d14;
    r108 = DYMsg(0, @selector(displayItems));
    r109 = DYMsg(r108, @selector(objectAtIndexedSubscript:), 0);
    r110 = DYMsg(r109, @selector(actionID));
    r111 = DYMsg(r110, @selector(isEqualToString:), @"clean_screen");
    if ((r111 & 1)) goto label_0x3b5d5c;
    goto label_0x3b5c9c;

label_0x3b5d0c: ;
    goto label_0x3b5dc4;
    r112 = DYMsg(objc_getClass("DIMoreMenuDisplayItem"), @selector(new));
    r113 = DYMsg(r112, @selector(setConfigID:), @"clean_screen");
    r114 = DYMsg(r112, @selector(setActionID:), @"clean_screen");
    r115 = DYMsg(r112, @selector(setTitle:), @"退出清屏");
    r116 = DYMsg(r112, @selector(setIconKey:), @"eye_slash");
    r117 = DYMsg(r112, @selector(setGroup:), 0);
    goto label_0x3b5da0;

label_0x3b5d5c: ;
    if (!@"clean_screen") goto label_0x3b5dc4;
    r118 = DYMsg(0, @selector(displayItems));
    r119 = DYMsg(r118, @selector(objectAtIndexedSubscript:), @"clean_screen");
    r120 = DYMsg(0, @selector(displayItems));
    r121 = DYMsg(r120, @selector(removeObjectAtIndex:), @"clean_screen");

label_0x3b5da0: ;
    r122 = DYMsg(0, @selector(displayItems));
    r123 = DYMsg(r122, @selector(insertObject:atIndex:), r119, 0);
    if (stack_chk_guard != v8) goto label_0x3b5de0;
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
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, y, 206, 42));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setTag:), y);
    r5 = hook_or_fn_0x3bdd3c(r4, v30, y, y);
    if (r5 != 1) goto label_0x3b5e78;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x3b5e88;
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));

label_0x3b5e88: ;
    r8 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 12, 18, 18));
    r9 = DYMsg(buildRowForItem, @selector(iconKey));
    r10 = hook_or_fn_0x41bf20(r9);
    r11 = DYMsg(r10, @selector(imageWithRenderingMode:), 2);
    r12 = DYMsg(r8, @selector(setImage:), r11);
    r13 = DYMsg(r8, @selector(setTintColor:), v0);
    r14 = DYMsg(r8, @selector(setContentMode:), 1);
    r15 = DYMsg(r8, @selector(setUserInteractionEnabled:), 0);
    r16 = DYMsg(r1, @selector(addSubview:), r8);
    r17 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(48, 0.0, 144, 42));
    r18 = DYMsg(buildRowForItem, @selector(title));
    r19 = DYMsg(r17, @selector(setText:), r18);
    r20 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r18, v3);
    r21 = DYMsg(r17, @selector(setFont:), r20);
    r22 = DYMsg(r17, @selector(setTextColor:), v0);
    if (r5 != 1) goto label_0x3b600c;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r24 = DYMsg(r23, @selector(CGColor));
    r25 = DYMsg(r17, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowColor:), r24);
    r27 = DYMsg(r17, @selector(layer));
    r28 = DYMsg(r27, @selector(setShadowOpacity:), r24);
    r29 = DYMsg(r17, @selector(layer));
    r30 = DYMsg(r29, @selector(setShadowRadius:), r24);
    r31 = DYMsg(r17, @selector(layer));
    r32 = DYMsg(r31, @selector(setShadowOffset:), r24);
    r33 = DYMsg(r17, @selector(setUserInteractionEnabled:), 0);
    r34 = DYMsg(r1, @selector(addSubview:), r17);
    r35 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleRowTap:));
    r36 = DYMsg(r1, @selector(addGestureRecognizer:), r35);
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
    r1 = DYMsg(self, @selector(rowViews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (!r2) goto label_0x3b60c0;

label_0x3b608c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3b609c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x3b609c: ;
    r4 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r2) goto label_0x3b6090;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xb8), 16);
    if (r5) goto label_0x3b608c;
    r6 = DYMsg(self, @selector(dividerViews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r7) goto label_0x3b6110;

label_0x3b60e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3b60f4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r7) goto label_0x3b60e8;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r10) goto label_0x3b60e4;
    r11 = DYMsg(self, @selector(rowViews));
    r12 = DYMsg(r11, @selector(removeAllObjects));
    r13 = DYMsg(self, @selector(dividerViews));
    r14 = DYMsg(r13, @selector(removeAllObjects));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3b6154;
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
    r1 = DYMsg(self, @selector(clearRowsAndDividers));
    r2 = DYMsg(self, @selector(setSubPanelMode:), 0);

label_0x3b61a0: ;
    r3 = DYMsg(self, @selector(displayItems));
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x3b62d4;
    r5 = DYMsg(self, @selector(displayItems));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    if (-1 == -1) goto label_0x3b626c;
    r7 = DYMsg(r6, @selector(group));
    if (r7 == -1) goto label_0x3b626c;
    r8 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, (d8 + d10), d2, 1));
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r10 = DYMsg(r8, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(r8, @selector(setUserInteractionEnabled:), 0);
    r12 = DYMsg(self, @selector(scrollView));
    r13 = DYMsg(r12, @selector(addSubview:), r8);
    r14 = DYMsg(self, @selector(dividerViews));
    r15 = DYMsg(r14, @selector(addObject:), r8);

label_0x3b626c: ;
    r16 = DYMsg(r6, @selector(group));
    r17 = DYMsg(self, @selector(buildRowForItem:y:index:), r6, 0, v4);
    r18 = DYMsg(self, @selector(scrollView));
    r19 = DYMsg(r18, @selector(addSubview:), r17);
    r20 = DYMsg(self, @selector(rowViews));
    r21 = DYMsg(r20, @selector(addObject:), r17);
    goto label_0x3b61a0;

label_0x3b62d4: ;
    r22 = DYMsg(self, @selector(scrollView));
    r23 = DYMsg(r22, @selector(setContentSize:), v2);
    return;
}

// [0x3b6300..0x3b649c]
- (id)buildSubPanelBackRowWithTitle:(id)title y:(double)y {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d3 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, y, 206, d3));
    r2 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 12, 18, 18));
    r3 = hook_or_fn_0x41bf20(@"arrow_back", v30, title, y);
    r4 = DYMsg(r3, @selector(imageWithRenderingMode:), 2);
    r5 = DYMsg(r2, @selector(setImage:), r4);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r7 = DYMsg(r2, @selector(setTintColor:), r6);
    r8 = DYMsg(r1, @selector(addSubview:), r2);
    r9 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(48, 0.0, 144, 18));
    r10 = DYMsg(r9, @selector(setText:), ((title == 0) ? DYVal(@"返回" ) : DYVal(title)));
    r11 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((title == 0) ? DYVal(@"返回" ) : DYVal(title)), y);
    r12 = DYMsg(r9, @selector(setFont:), r11);
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r14 = DYMsg(r9, @selector(setTextColor:), r13);
    r15 = DYMsg(r1, @selector(addSubview:), r9);
    r16 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleSubPanelBackTap));
    r17 = DYMsg(r1, @selector(addGestureRecognizer:), r16);
    r18 = DYMsg(self, @selector(scrollView));
    r19 = DYMsg(r18, @selector(addSubview:), r1);
    r20 = DYMsg(self, @selector(rowViews));
    r21 = DYMsg(r20, @selector(addObject:), r1);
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
    r1 = DYMsg(self, @selector(clearRowsAndDividers));
    r2 = DYMsg(self, @selector(setSubPanelMode:), 1);
    r3 = DYMsg(self, @selector(buildSubPanelBackRowWithTitle:y:), @"返回", v3);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 46, 166, 1));
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r6 = DYMsg(r4, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(scrollView));
    r8 = DYMsg(r7, @selector(addSubview:), r4);
    r9 = DYMsg(self, @selector(dividerViews));
    r10 = DYMsg(r9, @selector(addObject:), r4);
    r11 = DYMsg(@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)], @selector(count));
    if (0 >= r11) goto label_0x3b6780;
    r12 = DYMsg(@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)], @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg(r12, @selector(floatValue));
    r14 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 46, 166, 1));
    r15 = DYMsg(r14, @selector(setTag:), (0 + 0x1f4));
    r16 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(22, 0.0, 166, 1));
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.2gx 倍速");
    r18 = DYMsg(r16, @selector(setText:), r17);
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r17, v3);
    r20 = DYMsg(r16, @selector(setFont:), r19);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r22 = DYMsg(r16, @selector(setTextColor:), r21);
    r23 = DYMsg(r14, @selector(addSubview:), r16);
    if (d14 <= 0.03.0f) goto label_0x3b6714;
    r24 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(176, 0.0, 7, 7));
    r25 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r26 = DYMsg(r24, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(r24, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerRadius:), 3.5);
    r29 = DYMsg(r14, @selector(addSubview:), r24);
    r30 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleSpeedOptionTap:));
    r31 = DYMsg(r14, @selector(addGestureRecognizer:), r30);
    r32 = DYMsg(self, @selector(scrollView));
    r33 = DYMsg(r32, @selector(addSubview:), r14);
    r34 = DYMsg(self, @selector(rowViews));
    r35 = DYMsg(r34, @selector(addObject:), r14);
    goto label_0x3b6590;

label_0x3b6780: ;
    r36 = DYMsg(self, @selector(scrollView));
    r37 = DYMsg(r36, @selector(setContentSize:), v2);
    r38 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x28, v3);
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), &local_0xa8, 2);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x98, &local_0x88, 2);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x68, 2);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x58, &local_0x48, 2);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x28, 2);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 6);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3b6984;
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
    r1 = DYMsg(self, @selector(clearRowsAndDividers));
    r2 = DYMsg(self, @selector(setSubPanelMode:), 2);
    r3 = DYMsg(self, @selector(buildSubPanelBackRowWithTitle:y:), @"返回", v3);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 46, 166, 1));
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r6 = DYMsg(r4, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(scrollView));
    r8 = DYMsg(r7, @selector(addSubview:), r4);
    r9 = DYMsg(self, @selector(dividerViews));
    r10 = DYMsg(r9, @selector(addObject:), r4);
    r11 = DYMsg(self, @selector(liveCleanOptionsCatalog));
    r12 = DYMsg(r11, @selector(count));
    if (0 >= r12) goto label_0x3b6c5c;
    r13 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"key");
    r15 = hook_or_fn_0x3bfa2c(r14, v30, @"key");
    r16 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 46, 166, 1));
    r17 = DYMsg(r16, @selector(setTag:), (0 + 0x258));
    r18 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 0.0, 166, 1));
    r19 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"title");
    r20 = DYMsg(r18, @selector(setText:), r19);
    r21 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r19, v3);
    r22 = DYMsg(r18, @selector(setFont:), r21);
    if (!r15) goto label_0x3b6b48;
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x3b6b60;

label_0x3b6b48: ;
    r24 = DYMsg(v0, @selector(secondaryText));

label_0x3b6b60: ;
    r25 = DYMsg(r18, @selector(setTextColor:), r24);
    r26 = DYMsg(r16, @selector(addSubview:), r18);
    r27 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 12, 18, 18));
    if (!r15) goto label_0x3b6ba8;
    r28 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x3b6bb4;

label_0x3b6ba8: ;
    r29 = DYMsg(v0, @selector(secondaryText));
    r30 = DYMsg(objc_getClass("DAITheme"), @selector(amberSymbol:tint:), @"circle", r29);
    r31 = DYMsg(r27, @selector(setImage:), r30);
    r32 = DYMsg(r27, @selector(setContentMode:), 1);
    r33 = DYMsg(r16, @selector(addSubview:), r27);
    r34 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLiveCleanOptTap:));
    r35 = DYMsg(r16, @selector(addGestureRecognizer:), r34);
    r36 = DYMsg(self, @selector(scrollView));
    r37 = DYMsg(r36, @selector(addSubview:), r16);
    r38 = DYMsg(self, @selector(rowViews));
    r39 = DYMsg(r38, @selector(addObject:), r16);
    goto label_0x3b6a70;

label_0x3b6c5c: ;
    r40 = DYMsg(self, @selector(scrollView));
    r41 = DYMsg(r40, @selector(setContentSize:), v2);
    r42 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x18, v3);
    return;

label_0x3b6a70: ;
label_0x3b6bb4: ;
    return;
}

// [0x3b6cc0..0x3b6da8]
- (void)handleLiveCleanOptTap:(id)handleLiveCleanOptTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal cond;
    r1 = DYMsg(self, @selector(liveCleanOptionsCatalog));
    r2 = DYMsg(handleLiveCleanOptTap, @selector(view));
    r3 = DYMsg(r2, @selector(tag));
    if (cond < 0) goto label_0x3b6d9c;
    r4 = DYMsg(r1, @selector(count));
    if ((r3 - 0x258) >= r4) goto label_0x3b6d9c;
    r5 = DYMsg(r1, @selector(objectAtIndexedSubscript:), (r3 - 0x258));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"key");
    r7 = hook_or_fn_0x3bfa2c(r6, @"key");
    r8 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r9 = DYMsg(r8, @selector(setBool:forKey:), @"key", r6);
    r10 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r11 = DYMsg(r10, @selector(impactOccurred));
    if (g_data_0x88bec8 != 1) goto label_0x3b6d90;
    r12 = hook_or_fn_0x3bb49c(r10, 0, r6);

label_0x3b6d90: ;
    r13 = DYMsg(self, @selector(showLiveCleanOptionsPanel));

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
    r1 = DYMsg(self, @selector(clearRowsAndDividers));
    r2 = DYMsg(self, @selector(setSubPanelMode:), 3);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(integerForKey:), @"DYInsDefaultLiveQuality");
    r5 = DYMsg(self, @selector(buildSubPanelBackRowWithTitle:y:), @"返回", v3);
    r6 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 46, 166, 1));
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r8 = DYMsg(r6, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(self, @selector(scrollView));
    r10 = DYMsg(r9, @selector(addSubview:), r6);
    r11 = DYMsg(self, @selector(dividerViews));
    r12 = DYMsg(r11, @selector(addObject:), r6);
    r13 = DYMsg(@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(count));
    if (0 >= r13) goto label_0x3b7034;
    r14 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 46, 166, 1));
    r15 = DYMsg(r14, @selector(setTag:), (0 + 0x2bc));
    r16 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(22, 0.0, 166, 1));
    r17 = DYMsg(@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg(r16, @selector(setText:), r17);
    r19 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r17, v3);
    r20 = DYMsg(r16, @selector(setFont:), r19);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r22 = DYMsg(r16, @selector(setTextColor:), r21);
    r23 = DYMsg(r14, @selector(addSubview:), r16);
    if (0 != r4) goto label_0x3b6fc8;
    r24 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(176, 0.0, 7, 7));
    r25 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r26 = DYMsg(r24, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(r24, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerRadius:), 3.5);
    r29 = DYMsg(r14, @selector(addSubview:), r24);
    r30 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLiveQualityOptionTap:));
    r31 = DYMsg(r14, @selector(addGestureRecognizer:), r30);
    r32 = DYMsg(self, @selector(scrollView));
    r33 = DYMsg(r32, @selector(addSubview:), r14);
    r34 = DYMsg(self, @selector(rowViews));
    r35 = DYMsg(r34, @selector(addObject:), r14);
    goto label_0x3b6eb0;

label_0x3b7034: ;
    r36 = DYMsg(self, @selector(scrollView));
    r37 = DYMsg(r36, @selector(setContentSize:), v2);
    r38 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x18, v3);
    return;

label_0x3b6eb0: ;
label_0x3b6fc8: ;
    return;
}

// [0x3b7090..0x3b7188] // Keys: DYInsDefaultLiveQuality
- (void)handleLiveQualityOptionTap:(id)handleLiveQualityOptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal cond;
    r1 = DYMsg(handleLiveQualityOptionTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    if (cond < 0) goto label_0x3b7180;
    r3 = DYMsg(@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(count));
    if ((r2 - 0x2bc) >= r3) goto label_0x3b7180;
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(setInteger:forKey:), (r2 - 0x2bc), @"DYInsDefaultLiveQuality");
    r6 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r7 = DYMsg(r6, @selector(impactOccurred));
    if (r2 == 0x2bc) goto label_0x3b7130;
    if (!(*DYVal(0x88f388))) goto label_0x3b7130;
    r8 = hook_or_fn_0x3c0948((*DYVal(0x88f388)), (r2 - 0x2bc), 0, @"DYInsDefaultLiveQuality");
    r9 = DYMsg(self, @selector(dismissAnimated));
    r10 = DYMsg(@[@"自动", @"蓝光帧彩", @"蓝光", @"超清", @"高清", @"标清"], @selector(objectAtIndexedSubscript:), (r2 - 0x2bc));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"直播画质 · %@");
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
    r1 = DYMsg(self, @selector(clearRowsAndDividers));
    r2 = DYMsg(self, @selector(setSubPanelMode:), 4);
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(self, @selector(buildSubPanelBackRowWithTitle:y:), @"返回", v3);
    r5 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 46, 166, 1));
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r7 = DYMsg(r5, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(self, @selector(scrollView));
    r9 = DYMsg(r8, @selector(addSubview:), r5);
    r10 = DYMsg(self, @selector(dividerViews));
    r11 = DYMsg(r10, @selector(addObject:), r5);
    r12 = DYMsg(r3, @selector(liveLocalGiftEnabled));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r12);
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe0), (v29 - 0xf8), 3);
    r15 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(diamondBalanceText));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"余额 · %@");
    r17 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x128, &local_0x118, 2);
    r18 = DYMsg(r3, @selector(liveLocalWealthLevelEnabled));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r18);
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x100, &local_0xe8, 3);
    r21 = DYMsg(r3, @selector(liveLocalWealthLevel));
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"财富等级 · Lv.%ld");
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xd8, &local_0xc8, 2);
    r24 = DYMsg(r3, @selector(liveLocalSyncRankEnabled));
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r24);
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xb0, &local_0x98, 3);
    r27 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(capturedRareGiftCount));
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"稀有礼物库 (%lu)");
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x78, 2);
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 7);
    r31 = DYMsg(r30, @selector(count));
    if (0 >= r31) goto label_0x3b781c;
    r32 = DYMsg(r30, @selector(objectAtIndexedSubscript:), 0);
    r33 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 46, 166, 1));
    r34 = DYMsg(r33, @selector(setTag:), (0 + 0x320));
    r35 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"toggle");
    r36 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 0.0, 166, 1));
    r37 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"title");
    r38 = DYMsg(r36, @selector(setText:), r37);
    if (!r35) goto label_0x3b7630;
    r39 = DYMsg(r35, @selector(boolValue));
    if ((r39 & 1)) goto label_0x3b7634;

label_0x3b7634: ;
    r40 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r41 = DYMsg(r36, @selector(setFont:), r40);
    if (!r35) goto label_0x3b7664;
    r42 = DYMsg(r35, @selector(boolValue));
    if (!(r42 & 1)) goto label_0x3b7684;
    r43 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x3b76a4;
    r44 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r45 = DYMsg(r36, @selector(setTextColor:), r44);
    if (!0) goto label_0x3b76b0;

label_0x3b76b0: ;
    if (!1) goto label_0x3b76b8;
    r46 = DYMsg(r36, @selector(setLineBreakMode:), 4);
    r47 = DYMsg(r33, @selector(addSubview:), r36);
    if (!r35) goto label_0x3b7720;
    r48 = DYMsg(r35, @selector(boolValue));
    r49 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 12, 18, 18));
    if (!r48) goto label_0x3b7760;
    r50 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x3b776c;
    r51 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, 14, 14, 14));
    r52 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    goto label_0x3b7774;

label_0x3b7760: ;
    r53 = DYMsg(v0, @selector(secondaryText));

label_0x3b776c: ;

label_0x3b7774: ;
    r54 = DYMsg(v0, @selector(amberSymbol:tint:), v2, v0);
    r55 = DYMsg(r51, @selector(setImage:), r54);
    r56 = DYMsg(r51, @selector(setContentMode:), 1);
    r57 = DYMsg(r33, @selector(addSubview:), r51);
    r58 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), v0, v0);
    r59 = DYMsg(r33, @selector(addGestureRecognizer:), r58);
    r60 = DYMsg(v0, @selector(scrollView));
    r61 = DYMsg(r60, @selector(addSubview:), r33);
    r62 = DYMsg(v0, @selector(rowViews));
    r63 = DYMsg(r62, @selector(addObject:), r33);
    goto label_0x3b758c;
    r64 = DYMsg(self, @selector(scrollView));
    r65 = DYMsg(r64, @selector(setContentSize:), r33);
    r66 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x50, v0);
    if (stack_chk_guard != 0x5c0000) goto label_0x3b7898;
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
    r1 = DYMsg(handleLiveLocalGiftOptTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    r3 = DYMsg(objc_getClass("DAIConfig"), @selector(shared));
    r4 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(topMostViewController));
    r5 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r6 = DYMsg(r5, @selector(impactOccurred));
    if (!(r2 - 0x320)) goto label_0x3b797c;
    if ((r2 - 0x320) != 1) goto label_0x3b79a4;
    if (!r4) goto label_0x3b79a4;
    r7 = DYMsg(self, @selector(dismissAnimated));
    r8 = DYCallSDK(dispatch_time, 0, 0x9896800, 0);
    r9 = DYCallSDK(dispatch_after, r8, dispatch_main_q, &local_0x60);

label_0x3b7974: ;
    goto label_0x3b7a00;

label_0x3b797c: ;
    r10 = DYMsg(r3, @selector(liveLocalGiftEnabled));
    if (!r10) goto label_0x3b79c4;
    r11 = DYMsg(r3, @selector(setLiveLocalGiftEnabled:), 0);
    r12 = DYMsg(r8, @selector(showLiveLocalGiftPanel));
    goto label_0x3b79fc;

label_0x3b79a4: ;
    if ((r2 - 0x320) != 2) goto label_0x3b7a1c;
    r13 = DYMsg(r3, @selector(liveLocalWealthLevelEnabled));
    r14 = DYMsg(r3, @selector(setLiveLocalWealthLevelEnabled:), v2);
    r15 = DYMsg(r8, @selector(showLiveLocalGiftPanel));
    goto label_0x3b7a00;

label_0x3b79c4: ;
    r16 = DYMsg(r3, @selector(hasAcceptedLiveGiftDisclaimer));
    if (!r16) goto label_0x3b7a74;
    r17 = DYMsg(r3, @selector(setLiveLocalGiftEnabled:), 1);
    r18 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(installIfEnabled));
    r19 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    r20 = DYMsg(r8, @selector(showLiveLocalGiftPanel));

label_0x3b79fc: ;
    r21 = hook_or_fn_0x3ba01c();
    return;

label_0x3b7a1c: ;
    if ((r2 - 0x320) != 3) goto label_0x3b7ad0;
    if (!r4) goto label_0x3b7ad0;
    r22 = DYMsg(r8, @selector(dismissAnimated));
    r23 = DYCallSDK(dispatch_time, 0, 0x9896800);
    r24 = DYCallSDK(dispatch_after, r23, dispatch_main_q, &local_0x30);
    goto label_0x3b7974;

label_0x3b7a74: ;
    if (!r4) goto label_0x3b7a00;
    r25 = DYMsg(r23, @selector(dismissAnimated));
    r26 = DYCallSDK(dispatch_time, 0, 0x9896800);
    r27 = DYCallSDK(dispatch_after, r26, dispatch_main_q, (v29 - 0x60));
    goto label_0x3b7974;

label_0x3b7ad0: ;
    if ((r2 - 0x320) != 4) goto label_0x3b7aec;
    r28 = DYMsg(r3, @selector(liveLocalSyncRankEnabled));
    r29 = DYMsg(r3, @selector(setLiveLocalSyncRankEnabled:), v2);
    goto label_0x3b79bc;

label_0x3b7aec: ;
    if ((r2 - 0x320) != 5) goto label_0x3b7b2c;
    if (!r4) goto label_0x3b7b2c;
    r30 = DYMsg(r26, @selector(dismissAnimated));
    r31 = DYCallSDK(dispatch_time, 0, 0x9896800);
    r32 = DYCallSDK(dispatch_after, r31, dispatch_main_q, &local_0x8);
    goto label_0x3b7974;

label_0x3b7b2c: ;
    if ((r2 - 0x320) != 6) goto label_0x3b7a00;
    r33 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(resetSessionContributionAndBalance));
    r34 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(refreshGiftStoreDiamondUI));
    r35 = DYMsg(r31, @selector(showLiveLocalGiftPanel));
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
    r1 = DYMsg(self, @selector(clearRowsAndDividers));
    r2 = DYMsg(self, @selector(setSubPanelMode:), 5);
    r3 = DYMsg(self, @selector(buildSubPanelBackRowWithTitle:y:), @"返回", v3);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 46, 166, 1));
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r6 = DYMsg(r4, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(scrollView));
    r8 = DYMsg(r7, @selector(addSubview:), r4);
    r9 = DYMsg(self, @selector(dividerViews));
    r10 = DYMsg(r9, @selector(addObject:), r4);
    r11 = DKPrefBool(@"DYInsLiveInRoomDuration", v30, r4);
    r12 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r13 = DYMsg(r12, @selector(integerForKey:), @"DYInsLiveInRoomDurationAttachMode");
    r14 = DYMsg(@[@"关闭显示", @"吸附悬浮菜单下方", @"吸附悬浮菜单上方", @"独立自由拖动"], @selector(count));
    if (0 >= r14) goto label_0x3b7df0;
    r15 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 46, 166, 1));
    r16 = DYMsg(r15, @selector(setTag:), (0 + 0x384));
    r17 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 0.0, 166, 1));
    r18 = DYMsg(@[@"关闭显示", @"吸附悬浮菜单下方", @"吸附悬浮菜单上方", @"独立自由拖动"], @selector(objectAtIndexedSubscript:), 0);
    r19 = DYMsg(r17, @selector(setText:), r18);
    r20 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r18, v3);
    r21 = DYMsg(r17, @selector(setFont:), r20);
    r22 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r23 = DYMsg(r17, @selector(setTextColor:), r22);
    r24 = DYMsg(r15, @selector(addSubview:), r17);
    if (0 != ((r11 == 0) ? 0 : ((r13 == 1) ? 2 : ((r13 == 2) ? 3 : (0 + 1))))) goto label_0x3b7d88;
    r25 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(176, 0.0, 7, 7));
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r27 = DYMsg(r25, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(r25, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerRadius:), 3.5);
    r30 = DYMsg(r15, @selector(addSubview:), r25);
    r31 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLiveDurationOptionTap:));
    r32 = DYMsg(r15, @selector(addGestureRecognizer:), r31);
    r33 = DYMsg(self, @selector(scrollView));
    r34 = DYMsg(r33, @selector(addSubview:), r15);
    r35 = DYMsg(self, @selector(rowViews));
    r36 = DYMsg(r35, @selector(addObject:), r15);
    goto label_0x3b7c7c;

label_0x3b7df0: ;
    r37 = DYMsg(self, @selector(scrollView));
    r38 = DYMsg(r37, @selector(setContentSize:), v2);
    r39 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;

label_0x3b7c7c: ;
label_0x3b7d88: ;
    return;
}

// [0x3b7e44..0x3b7f04] // Keys: DYInsLiveInRoomDuration, DYInsLiveInRoomDurationAttachMode
- (void)handleLiveDurationOptionTap:(id)handleLiveDurationOptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(handleLiveDurationOptionTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    if ((r2 - 0x388) >= -4) goto label_0x3b7e80;
    return;

label_0x3b7e80: ;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    if (!(r2 - 0x384)) goto label_0x3b7ebc;
    r4 = DYMsg(r3, @selector(setBool:forKey:), 1, @"DYInsLiveInRoomDuration");
    r5 = DYMsg(r3, @selector(setInteger:forKey:), (r2 - 0x385), @"DYInsLiveInRoomDurationAttachMode");
    goto label_0x3b7ec0;
    r6 = DYMsg(r5, @selector(setBool:forKey:), 0, @"DYInsLiveInRoomDurationAttachMode");
    r7 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r8 = DYMsg(r7, @selector(impactOccurred));
    r9 = hook_or_fn_0x4774c4(r7, 0, @"DYInsLiveInRoomDurationAttachMode");
    r10 = DYMsg(self, @selector(dismissAnimated));
    r11 = DYMsg(@[@"已关闭直播间开播时长", @"开播时长 · 吸附菜单下方", @"开播时长 · 吸附菜单上方", @"开播时长 · 独立自由拖动"], @selector(objectAtIndexedSubscript:), (r2 - 0x384));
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
    r1 = DYMsg(self, @selector(clearRowsAndDividers));
    r2 = DYMsg(self, @selector(setSubPanelMode:), 6);
    r3 = DYMsg(self, @selector(buildSubPanelBackRowWithTitle:y:), @"返回", v3);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 46, 166, 1));
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r6 = DYMsg(r4, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(scrollView));
    r8 = DYMsg(r7, @selector(addSubview:), r4);
    r9 = DYMsg(self, @selector(dividerViews));
    r10 = DYMsg(r9, @selector(addObject:), r4);
    r11 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r12 = DYMsg(r11, @selector(integerForKey:), @"DYInsLiveSleepTimerMinutes");
    r13 = hook_or_fn_0x1d5a80(r11, v30, @"DYInsLiveSleepTimerMinutes");
    r14 = DYMsg(@[@"关闭定时", @"15 分钟后关闭", @"30 分钟后关闭", @"45 分钟后关闭", @"60 分钟后关闭", @"90 分钟后关闭", @"自定义分钟数…"], @selector(count));
    if (0 >= r14) goto label_0x3b81a4;
    r15 = DYMsg(@[@(9007199261256542), @(0x802410), @(9007199261256542), @(0x802440), @(0x8023b0), @(9007199261256542), @(0x802470)], @selector(objectAtIndexedSubscript:), 0);
    r16 = DYMsg(r15, @selector(integerValue));
    if (r16) goto label_0x3b804c;
    if (r13 >= 1) goto label_0x3b804c;
    goto label_0x3b8060;

label_0x3b804c: ;
    r17 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    r18 = DYMsg(r17, @selector(setTag:), (0 + 0x3b6));
    r19 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 0.0, d2, d3));
    r20 = DYMsg(@[@"关闭定时", @"15 分钟后关闭", @"30 分钟后关闭", @"45 分钟后关闭", @"60 分钟后关闭", @"90 分钟后关闭", @"自定义分钟数…"], @selector(objectAtIndexedSubscript:), 0);
    r21 = DYMsg(r19, @selector(setText:), r20);
    r22 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r20, v3);
    r23 = DYMsg(r19, @selector(setFont:), r22);
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r25 = DYMsg(r19, @selector(setTextColor:), r24);
    r26 = DYMsg(r17, @selector(addSubview:), r19);
    if (!(r16 == 0)) goto label_0x3b8140;
    r27 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(176, 0.0, 7, 7));
    r28 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r29 = DYMsg(r27, @selector(setBackgroundColor:), r28);
    r30 = DYMsg(r27, @selector(layer));
    r31 = DYMsg(r30, @selector(setCornerRadius:), 3.5);
    r32 = DYMsg(r17, @selector(addSubview:), r27);
    r33 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLiveSleepTimerTap:));
    r34 = DYMsg(r17, @selector(addGestureRecognizer:), r33);
    r35 = DYMsg(self, @selector(scrollView));
    r36 = DYMsg(r35, @selector(addSubview:), r17);
    r37 = DYMsg(self, @selector(rowViews));
    r38 = DYMsg(r37, @selector(addObject:), r17);
    goto label_0x3b800c;

label_0x3b81a4: ;
    r39 = DYMsg(self, @selector(scrollView));
    r40 = DYMsg(r39, @selector(setContentSize:), v2);
    r41 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x18, v3);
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
    r1 = DYMsg(handleLiveSleepTimerTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    if (cond < 0) goto label_0x3b82d0;
    r3 = DYMsg(@[@(9007199261256542), @(0x802410), @(9007199261256542), @(0x802440), @(0x8023b0), @(9007199261256542), @(0x802470)], @selector(count));
    if ((r2 - 0x3b6) >= r3) goto label_0x3b82d0;
    r4 = DYMsg(@[@(9007199261256542), @(0x802410), @(9007199261256542), @(0x802440), @(0x8023b0), @(9007199261256542), @(0x802470)], @selector(objectAtIndexedSubscript:), (r2 - 0x3b6));
    r5 = DYMsg(r4, @selector(integerValue));
    r6 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r7 = DYMsg(r6, @selector(impactOccurred));
    r8 = DYMsg(self, @selector(dismissAnimated));
    if (r5 == -1) goto label_0x3b82d8;
    r9 = hook_or_fn_0x1d58bc(r5, 0);
    if (!r5) goto label_0x3b82fc;
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"直播定时 · %ld 分钟");
    r11 = hook_or_fn_0x3ba01c(r10, @"到点自动解除常亮并关闭软件", 2);
    return;

label_0x3b82d0: ;
    return;
    r12 = DYCallSDK(dispatch_time, 0, 0xaba9500);
    DYCallSDK(dispatch_after, r12, dispatch_main_q, __global_block_0x3bffdc);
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
    r1 = DYMsg(self, @selector(buildDisplayItems));
    r2 = DYMsg(self, @selector(rebuildMenuRows));
    r3 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x3b8374..0x3b8558]
- (void)handleSpeedOptionTap:(id)handleSpeedOptionTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x58;
    DYVal cond, stack_chk_guard, v8;
    double d8 = 0.0;
    r1 = DYMsg(handleSpeedOptionTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    if (cond < 0) goto label_0x3b8538;
    r3 = DYMsg(@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)], @selector(count));
    if ((r2 - 0x1f4) >= r3) goto label_0x3b8538;
    r4 = DYMsg(@[@(0.75), @(1.0), @(1.25), @(1.5), @(2.0), @(3.0)], @selector(objectAtIndexedSubscript:), (r2 - 0x1f4));
    r5 = DYMsg(r4, @selector(floatValue));
    r6 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r7 = DYMsg(r6, @selector(impactOccurred));
    r8 = DYMsg(self, @selector(interactionVC));
    g_data_0x88ab90 = d8;
    if (!r8) goto label_0x3b8428;
    r9 = hook_or_fn_0x3bfb24(r8, 0, 0);

label_0x3b8428: ;
    r10 = DYMsg(r8, @selector(parentViewController));
    if (!r10) goto label_0x3b845c;
    r11 = DYMsg(r8, @selector(parentViewController));
    r12 = hook_or_fn_0x3bfb24(r11, 0);
    r13 = DYMsg(objc_getClass("DAIVideoExtractor"), @selector(activeKeyWindow));
    r14 = DYMsg(r13, @selector(rootViewController));
    if (!r14) goto label_0x3b8500;
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r16 = DYMsg(r13, @selector(rootViewController));
    r17 = hook_or_fn_0x3bfe50(r16, r15);
    r18 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r18) goto label_0x3b84f8;

label_0x3b84c8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b84d8;
    r19 = DYCallSDK(objc_enumerationMutation, r15);
    r20 = hook_or_fn_0x3bfb24((*DYVal(v8))[0], 0);
    if ((0 + 1) < r18) goto label_0x3b84cc;
    r21 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r21) goto label_0x3b84c8;
    r22 = DYMsg(self, @selector(dismissAnimated));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已切换 %.2gx 倍速");
    r24 = hook_or_fn_0x3ba01c(r23, 0, 2, &local_0x58);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3b8554;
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
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30);
    r5 = DYMsg(self, @selector(safeAreaInsets));
    r6 = DYMsg(self, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(scrollView));
    r8 = DYMsg(r7, @selector(contentSize));
    r9 = DYMsg(self, @selector(scrollView));
    r10 = DYMsg(r9, @selector(setScrollEnabled:), ((d8 + 20) > (d11 + 1)));
    r11 = DYMsg(self, @selector(anchorRectInWin));
    r12 = DYCallSDK(CGRectGetWidth, r11, v30, ((d8 + 20) > (d11 + 1)));
    if ((d13 + ((d11 - d12) * 0.5)) <= 1) goto label_0x3b8718;
    r13 = DYCallSDK(CGRectGetHeight, r12, v30, ((d8 + 20) > (d11 + 1)));
    if ((d13 + ((d11 - d12) * 0.5)) <= 1) goto label_0x3b8718;
    r14 = DYCallSDK(CGRectGetMidX, r13, v30, ((d8 + 20) > (d11 + 1)));
    if ((d13 + ((d11 - d12) * 0.5)) >= (((d13 + ((d11 - d12) * 0.5)) + 8) * 0.5)) goto label_0x3b86cc;
    r15 = DYCallSDK(CGRectGetMaxX, r14, v30, ((d8 + 20) > (d11 + 1)));
    goto label_0x3b86e4;
    r16 = DYCallSDK(CGRectGetMinX, r15, v30, ((d8 + 20) > (d11 + 1)));
    r17 = DYCallSDK(CGRectGetMidY, r16, v30, ((d8 + 20) > (d11 + 1)));

label_0x3b8718: ;
    r18 = DYMsg(self, @selector(shadowHost));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r20 = DYMsg(self, @selector(shadowHost));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYMsg(self, @selector(cardHost));
    r23 = DYMsg(r22, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r24 = DYMsg(self, @selector(scrollView));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(0.0, 10, d2, d3));
    r26 = DYMsg(self, @selector(shadowHost));
    r27 = DYMsg(self, @selector(scrollView));
    r28 = DYMsg(r26, @selector(bringSubviewToFront:), r27);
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
    r1 = DYMsg(self, @selector(draggingRow));
    if (r1) goto label_0x3b8b08;
    r2 = DYMsg(self, @selector(rowViews));
    r3 = DYMsg(handleRowTap, @selector(view));
    r4 = DYMsg(r2, @selector(indexOfObject:), r3);
    if (r4 == 9223372036854775807) goto label_0x3b8b08;
    r5 = DYMsg(self, @selector(displayItems));
    r6 = DYMsg(r5, @selector(count));
    if (r4 >= r6) goto label_0x3b8b08;
    r7 = DYMsg(self, @selector(displayItems));
    r8 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r4);
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r10 = DYMsg(r9, @selector(impactOccurred));
    r11 = DYMsg(r8, @selector(actionID));
    r12 = DYMsg(r11, @selector(isEqualToString:), @"speed_adjust");
    if (!r12) goto label_0x3b88e4;
    r13 = DYMsg(self, @selector(showSpeedSelector));
    goto label_0x3b8b04;

label_0x3b88e4: ;
    r14 = DYMsg(r8, @selector(actionID));
    r15 = DYMsg(r14, @selector(isEqualToString:), @"live_clean_options");
    if (!r15) goto label_0x3b8918;
    r16 = DYMsg(self, @selector(showLiveCleanOptionsPanel));
    goto label_0x3b8b04;

label_0x3b8918: ;
    r17 = DYMsg(r8, @selector(actionID));
    r18 = DYMsg(r17, @selector(isEqualToString:), @"live_quality");
    if (!r18) goto label_0x3b894c;
    r19 = DYMsg(self, @selector(showLiveQualitySelector));
    goto label_0x3b8b04;

label_0x3b894c: ;
    r20 = DYMsg(r8, @selector(actionID));
    r21 = DYMsg(r20, @selector(isEqualToString:), @"live_record_toggle");
    if (!r21) goto label_0x3b89d8;
    r22 = DYMsg(self, @selector(interactionVC));
    r23 = DYMsg(self, @selector(dismissAnimated));
    r24 = DYCallSDK(dispatch_time, 0, 0xaba9500, @"live_record_toggle");
    r25 = DYCallSDK(dispatch_after, r24, dispatch_main_q, (v29 - 0x88));

label_0x3b89cc: ;
    goto label_0x3b8b04;

label_0x3b89d8: ;
    r26 = DYMsg(r8, @selector(actionID));
    r27 = DYMsg(r26, @selector(isEqualToString:), @"live_local_gift");
    if (!r27) goto label_0x3b8a08;
    r28 = DYMsg(r24, @selector(showLiveLocalGiftPanel));
    goto label_0x3b8b04;

label_0x3b8a08: ;
    r29 = DYMsg(r8, @selector(actionID));
    r30 = DYMsg(r29, @selector(isEqualToString:), @"live_duration_opt");
    if (!r30) goto label_0x3b8a3c;
    r31 = DYMsg(r24, @selector(showLiveDurationOptionPanel));
    goto label_0x3b8b04;

label_0x3b8a3c: ;
    r32 = DYMsg(r8, @selector(actionID));
    r33 = DYMsg(r32, @selector(isEqualToString:), @"live_auto_exit");
    if (!r33) goto label_0x3b8b2c;
    r34 = hook_or_fn_0x1d695c(r32, @"live_auto_exit");
    r35 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r36 = DYMsg(r35, @selector(setBool:forKey:), r33, @"DYInsLiveAutoExitOnEnd");
    if ((r33 & 1)) goto label_0x3b8ad0;
    if (g_data_0x88d7c0 != 1) goto label_0x3b8ad0;
    r37 = DYMsg(g_data_0x88d798, @selector(invalidate));
    g_data_0x88d798 = 0;
    r38 = DYMsg(g_data_0x88d7a8, @selector(removeFromSuperview));
    g_data_0x88d7a8 = 0;
    r39 = DYMsg(r24, @selector(dismissAnimated));

label_0x3b8af4: ;

label_0x3b8b00: ;
    r40 = hook_or_fn_0x3ba01c();
    return;

label_0x3b8b2c: ;
    r41 = DYMsg(r8, @selector(actionID));
    r42 = DYMsg(r41, @selector(isEqualToString:), @"live_analysis");
    if (!r42) goto label_0x3b8bb0;
    r43 = DYMsg(r24, @selector(interactionVC));
    r44 = DYMsg(r24, @selector(dismissAnimated));
    r45 = DYCallSDK(dispatch_time, 0, 0x9896800, @"live_analysis");
    r46 = DYCallSDK(dispatch_after, r45, dispatch_main_q, &local_0xb0);
    goto label_0x3b89cc;

label_0x3b8bb0: ;
    r47 = DYMsg(r8, @selector(actionID));
    r48 = DYMsg(r47, @selector(isEqualToString:), @"live_mystery_roster");
    if (!r48) goto label_0x3b8c34;
    r49 = DYMsg(r45, @selector(interactionVC));
    r50 = DYMsg(r45, @selector(dismissAnimated));
    r51 = DYCallSDK(dispatch_time, 0, 0x9896800, @"live_mystery_roster");
    r52 = DYCallSDK(dispatch_after, r51, dispatch_main_q, &local_0x88);
    goto label_0x3b89cc;

label_0x3b8c34: ;
    r53 = DYMsg(r8, @selector(actionID));
    r54 = DYMsg(r53, @selector(isEqualToString:), @"live_timed_danmaku");
    if (!r54) goto label_0x3b8cb8;
    r55 = DYMsg(r51, @selector(interactionVC));
    r56 = DYMsg(r51, @selector(dismissAnimated));
    r57 = DYCallSDK(dispatch_time, 0, 0x9896800, @"live_timed_danmaku");
    r58 = DYCallSDK(dispatch_after, r57, dispatch_main_q, &local_0x60);
    goto label_0x3b89cc;

label_0x3b8cb8: ;
    r59 = DYMsg(r8, @selector(actionID));
    r60 = DYMsg(r59, @selector(isEqualToString:), @"live_pk_bar");
    if (!r60) goto label_0x3b8d24;
    r61 = hook_or_fn_0x190cc4(@"livePK.enabled", @"live_pk_bar");
    r62 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), @"live_pk_bar");
    r63 = hook_or_fn_0x191c70(@"livePK.enabled", r62, @"live_pk_bar");
    if (!(r61 & 1)) goto label_0x3b8da4;
    goto label_0x3b8dd4;

label_0x3b8d24: ;
    r64 = DYMsg(r8, @selector(actionID));
    r65 = DYMsg(r64, @selector(isEqualToString:), @"live_seat_audience");
    if (!r65) goto label_0x3b8de8;
    r66 = hook_or_fn_0x190cc4(@"seatAudience.enabled", @"live_seat_audience");
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), @"live_seat_audience");
    r68 = hook_or_fn_0x191c70(@"seatAudience.enabled", r67, @"live_seat_audience");
    r69 = hook_or_fn_0x304da4(r67, r67, @"live_seat_audience");
    r70 = DYMsg(r57, @selector(dismissAnimated));
    goto label_0x3b8af4;

label_0x3b8da4: ;
    r71 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if ((r71 & 1)) goto label_0x3b8dc0;
    r72 = hook_or_fn_0x191c70(@"liveAnalysis.enabled", kCFBooleanTrue);

label_0x3b8dc0: ;

label_0x3b8dd4: ;
    r73 = hook_or_fn_0x304da4();
    r74 = DYMsg(r57, @selector(dismissAnimated));
    goto label_0x3b8b00;

label_0x3b8de8: ;
    r75 = DYMsg(r8, @selector(actionID));
    r76 = DYMsg(r75, @selector(isEqualToString:), @"live_sleep_timer");
    if (!r76) goto label_0x3b8e1c;
    r77 = DYMsg(r57, @selector(showLiveSleepTimerPanel));
    goto label_0x3b8b04;

label_0x3b8e1c: ;
    r78 = DYMsg(r57, @selector(interactionVC));
    r79 = DYMsg(r57, @selector(explicitAweme));
    r80 = DYMsg(r57, @selector(anchorRectInWin));
    r81 = DYMsg(r57, @selector(dismissAnimated));
    r82 = DYCallSDK(dispatch_time, 0, 0x8f0d180);
    r83 = DYCallSDK(dispatch_after, r82, dispatch_main_q, &local_0x8);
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
    r1 = DYMsg(self, @selector(subPanelMode));
    if (r1) goto label_0x3b9510;
    r2 = DYMsg(handleRowLongPress, @selector(view));
    r3 = DYMsg(self, @selector(scrollView));
    r4 = DYMsg(handleRowLongPress, @selector(locationInView:), r3);
    r5 = DYMsg(handleRowLongPress, @selector(state));
    if (r5 != 1) goto label_0x3b905c;
    r6 = DYMsg(self, @selector(rowViews));
    r7 = DYMsg(r6, @selector(indexOfObject:), r2);
    if (r7 == 9223372036854775807) goto label_0x3b950c;
    r8 = DYMsg(self, @selector(setDraggingRow:), r2);
    r9 = DYMsg(self, @selector(setDraggingIndex:), r7);
    r10 = DYMsg(r2, @selector(center));
    r11 = DYMsg(self, @selector(setDragTouchOffsetY:), r7);
    r12 = DYMsg(self, @selector(scrollView));
    r13 = DYMsg(r12, @selector(setScrollEnabled:), 0);
    r14 = DYMsg(self, @selector(dividerViews));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x198, 16);
    if (!r15) goto label_0x3b8fe4;

label_0x3b8fac: ;

label_0x3b8fb0: ;
    if ((*DYVal(v8)) == (*9223372036854775807)) goto label_0x3b8fc0;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x3b8fc0: ;
    r17 = DYMsg(v8[0], @selector(setAlpha:), 0.0);
    if ((0 + 1) < r15) goto label_0x3b8fb0;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x198, 16);
    if (r18) goto label_0x3b8fac;
    r19 = DYMsg(self, @selector(scrollView));
    r20 = DYMsg(r19, @selector(bringSubviewToFront:), r2);
    r21 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r22 = DYMsg(r21, @selector(impactOccurred));
    r23 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0xa8, &local_0x198);
    goto label_0x3b9508;
    r24 = DYMsg(handleRowLongPress, @selector(state));
    if (r24 != 2) goto label_0x3b9084;
    r25 = DYMsg(objc_getClass("UIView"), @selector(draggingRow));
    if (r25 == r2) goto label_0x3b91c8;
    r26 = DYMsg(handleRowLongPress, @selector(state));
    if (r26 == 3) goto label_0x3b90a8;
    r27 = DYMsg(handleRowLongPress, @selector(state));
    if (r27 == 4) goto label_0x3b90a8;
    r28 = DYMsg(handleRowLongPress, @selector(state));
    if (r28 != 5) goto label_0x3b950c;

label_0x3b90a8: ;
    r29 = DYMsg(objc_getClass("UIView"), @selector(draggingRow));
    if (r29 != r2) goto label_0x3b950c;
    r30 = DYMsg(objc_getClass("UIView"), @selector(setDraggingRow:), 0);
    r31 = DYMsg(objc_getClass("UIView"), @selector(setDraggingIndex:), 9223372036854775807);
    r32 = DYMsg(objc_getClass("UIView"), @selector(scrollView));
    r33 = DYMsg(r32, @selector(setScrollEnabled:), 1);
    r34 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r35 = DYMsg(objc_getClass("UIView"), @selector(displayItems));
    r36 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x118, 16);
    if (!r36) goto label_0x3b91a8;

label_0x3b913c: ;

label_0x3b9140: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3b9150;
    r37 = DYCallSDK(objc_enumerationMutation, r35);

label_0x3b9150: ;
    r38 = DYMsg(v8[0], @selector(configID));
    r39 = DYMsg(r34, @selector(containsObject:), r38);
    if ((r39 & 1)) goto label_0x3b918c;
    r40 = DYMsg(v8[0], @selector(configID));
    r41 = DYMsg(r34, @selector(addObject:), r40);
    if ((0 + 1) < r36) goto label_0x3b9140;
    r42 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x118, 16);
    if (r42) goto label_0x3b913c;
    r43 = DYMsg(objc_getClass("UIView"), @selector(liveMode));
    if (!(r43 & 1)) goto label_0x3b93bc;
    r44 = hook_or_fn_0x3b9cb0(r43, &local_0x30, &local_0x118);
    goto label_0x3b93c8;

label_0x3b91c8: ;
    r45 = DYMsg(objc_getClass("UIView"), @selector(scrollView));
    r46 = DYMsg(r45, @selector(contentSize));
    r47 = DYMsg(objc_getClass("UIView"), @selector(dragTouchOffsetY));
    r48 = DYMsg(@selector(iconOnlyMode), @selector(setCenter:), v2);

label_0x3b922c: ;
    r49 = DYMsg(objc_getClass("UIView"), @selector(rowViews));
    r50 = DYMsg(r49, @selector(count));
    if (0 >= r50) goto label_0x3b9274;
    goto label_0x3b922c;

label_0x3b9274: ;
    r51 = DYMsg(objc_getClass("UIView"), @selector(draggingIndex));
    if ((((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0) == r51) goto label_0x3b950c;
    r52 = DYMsg(objc_getClass("UIView"), @selector(displayItems));
    r53 = DYMsg(r52, @selector(count));
    if ((((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0) >= r53) goto label_0x3b950c;
    r54 = DYMsg(objc_getClass("UIView"), @selector(displayItems));
    r55 = DYMsg(objc_getClass("UIView"), @selector(draggingIndex));
    r56 = DYMsg(r54, @selector(objectAtIndexedSubscript:), r55);
    r57 = DYMsg(objc_getClass("UIView"), @selector(displayItems));
    r58 = DYMsg(objc_getClass("UIView"), @selector(draggingIndex));
    r59 = DYMsg(r57, @selector(removeObjectAtIndex:), r58);
    r60 = DYMsg(objc_getClass("UIView"), @selector(displayItems));
    r61 = DYMsg(r60, @selector(insertObject:atIndex:), r56, (((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0));
    r62 = DYMsg(objc_getClass("UIView"), @selector(rowViews));
    r63 = DYMsg(objc_getClass("UIView"), @selector(draggingIndex));
    r64 = DYMsg(r62, @selector(removeObjectAtIndex:), r63);
    r65 = DYMsg(objc_getClass("UIView"), @selector(rowViews));
    r66 = DYMsg(r65, @selector(insertObject:atIndex:), @selector(iconOnlyMode), (((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0));
    r67 = DYMsg(objc_getClass("UIView"), @selector(setDraggingIndex:), (((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0));
    r68 = DYMsg(DYMsg(objc_getClass("UISelectionFeedbackGenerator"), @selector(alloc)), @selector(init));
    r69 = DYMsg(r68, @selector(selectionChanged));
    r70 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x78, (((d8 + ((d0 + d10) * -42)) > d9) ? 0 : 0));
    goto label_0x3b9504;

label_0x3b93bc: ;
    r71 = hook_or_fn_0x3b9aec();

label_0x3b93c8: ;
    r72 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r73 = DYMsg(v0, @selector(count));
    if (0 >= r73) goto label_0x3b943c;
    r74 = DYMsg(v0, @selector(objectAtIndexedSubscript:), 0);
    r75 = DYMsg(r56, @selector(containsObject:), r74);
    if (!r75) goto label_0x3b9434;
    r76 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r77 = DYMsg(r72, @selector(addObject:), r76);

label_0x3b9434: ;
    goto label_0x3b93e8;

label_0x3b943c: ;
    r78 = DYMsg(r72, @selector(count));
    r79 = DYMsg(r56, @selector(count));
    if (0 >= ((r78 < r79) ? DYVal(r78 ) : DYVal(r79))) goto label_0x3b94a0;
    r80 = DYMsg(r56, @selector(objectAtIndexedSubscript:), 0);
    r81 = DYMsg(r72, @selector(objectAtIndexedSubscript:), 0);
    r82 = DYMsg(r81, @selector(unsignedIntegerValue));
    r83 = DYMsg(v0, @selector(setObject:atIndexedSubscript:), r80, r82);
    goto label_0x3b9440;

label_0x3b94a0: ;
    r84 = DYMsg(objc_getClass("UIView"), @selector(liveMode));
    if (!(r84 & 1)) goto label_0x3b94b8;
    r85 = hook_or_fn_0x3b9e7c(v0);
    goto label_0x3b94c0;

label_0x3b94b8: ;
    r86 = hook_or_fn_0x3b9ec4(v0);

label_0x3b94c0: ;
    r87 = DYMsg(objc_getClass("UIView"), @selector(rebuildMenuRows));
    r88 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);

label_0x3b9504: ;
    if (stack_chk_guard != v8) goto label_0x3b952c;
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
    r1 = DYMsg(presentInWindow, @selector(addSubview:), self);
    r2 = DYMsg(presentInWindow, @selector(bringSubviewToFront:), self);
    r3 = DYMsg(self, @selector(shadowHost));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, self);
    r6 = DYMsg(self, @selector(shadowHost));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x3b95dc..0x3b9634]
- (void)dismissAnimated {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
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


@end
