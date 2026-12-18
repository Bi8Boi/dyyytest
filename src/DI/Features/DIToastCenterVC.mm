// ============================================================================
//  DIToastCenterVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DIToastCenterVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x883950 | Instance Size: 24 bytes
//  Members   : 2 ivars, 6 properties, 17 methods, 73 helper/hook funcs
//  Pref Keys : DYInsHideCommentMenu., DYInsPro_AutoOriginalPhoto, DYInsPro_CommentMenuClean, DYInsPro_DisableGlobalHDR, DYInsPro_DisableHotUpdate, DYInsPro_PreventWatchOnce, DYInsPro_SpecialFollowAlerts, DYInsPro_SpecialFollowEnabled (+6 more)
//  Class Refs: AWECommentLongPressPanelSwiftImpl.AWECommentLongPressPanelListViewModel, AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionViewModel, AWEIMShareImpl.ShareCommentHorizontalSectionViewModel, AWEIMWatchOnceDataManager, AWEIMWatchOnceMessageManager, DAITheme, DIProSFManageVC, DKPromptContent (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1f5e68..0x1f5eac] // Keys: DYInsPro_SpecialFollowEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f5e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f5ea4;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_SpecialFollowEnabled");

label_0x1f5ea4: ;
    return v0;
}

// [0x1f5eac..0x1f5efc] // GlobalBlock struct @ 0x7426a0 | Refs: UIApplication
DYVal __global_block_invoke_0x1f5eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x1f5e68(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f5ee0;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (!r3) goto label_0x1f5ee8;

label_0x1f5ee0: ;
    return v0;

label_0x1f5ee8: ;
    return hook_or_fn_0x1f3da8(0, 0);
}

// [0x1f5efc..0x1f5f20] // GlobalBlock struct @ 0x7425c0 | Keys: DYInsPro_SpecialFollowEvents
DYVal __global_block_invoke_0x1f5efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsPro_SpecialFollowEvents", @"特别关注动态记录", @"查看历史", __global_block_0x1f5f20);
}

// [0x1f5f20..0x1f5f78] // GlobalBlock struct @ 0x7425e0 | Refs: DIProSFManageVC
DYVal __global_block_invoke_0x1f5f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DIProSFManageVC"), @selector(new));
    r2 = DYMsg(r1, @selector(setIsEventsMode:), 1);
    if (arg2) goto label_0x1f5f58;
    r3 = hook_or_fn_0x1f79ac(r2, arg1, 1, arg3);

label_0x1f5f58: ;
    r4 = DYMsg(r3, @selector(presentViewController:animated:completion:), r1, 1, 0);
    if (arg2) goto label_0x1f5f68;
    return arg2;

label_0x1f5f68: ;
    return (DYVal)DYVal();
}

// [0x1f5f78..0x1f5f9c] // GlobalBlock struct @ 0x742580 | Keys: DYInsPro_SpecialFollowManage
DYVal __global_block_invoke_0x1f5f78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsPro_SpecialFollowManage", @"特别关注名单管理", @"添加 / 检测", __global_block_0x1f5f9c);
}

// [0x1f5f9c..0x1f5ff4] // GlobalBlock struct @ 0x7425a0 | Refs: DIProSFManageVC
DYVal __global_block_invoke_0x1f5f9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("DIProSFManageVC"), @selector(new));
    r2 = DYMsg(r1, @selector(setIsEventsMode:), 0);
    if (arg2) goto label_0x1f5fd4;
    r3 = hook_or_fn_0x1f79ac(r2, arg1, 0, arg3);

label_0x1f5fd4: ;
    r4 = DYMsg(r3, @selector(presentViewController:animated:completion:), r1, 1, 0);
    if (arg2) goto label_0x1f5fe4;
    return arg2;

label_0x1f5fe4: ;
    return (DYVal)DYVal();
}

// [0x1f5ff4..0x1f6008] // GlobalBlock struct @ 0x742560 | Keys: DYInsPro_SpecialFollowAlerts
DYVal __global_block_invoke_0x1f5ff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsPro_SpecialFollowAlerts", @"动态变化弹窗提醒", 0, arg3);
}

// [0x1f6008..0x1f6038] // GlobalBlock struct @ 0x742520 | Keys: DYInsPro_SpecialFollowInterval
DYVal __global_block_invoke_0x1f6008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsPro_SpecialFollowInterval", @"动态检测间隔", 0, 1);
}

// [0x1f6038..0x1f603c] // GlobalBlock struct @ 0x742540
DYVal __global_block_invoke_0x1f6038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1f5de0(arg0, arg1, arg2, arg3);
}

// [0x1f603c..0x1f6090] // GlobalBlock struct @ 0x7424e0 | Keys: DYInsPro_SpecialFollowEnabled
DYVal __global_block_invoke_0x1f603c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_SpecialFollowEnabled", @"特别关注动态监控", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x1f6090, 0, arg3);
    return r1;
}

// [0x1f6090..0x1f60a4] // GlobalBlock struct @ 0x742500
DYVal __global_block_invoke_0x1f6090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f5de0(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x1f66e0..0x1f6714]
DYVal hook_or_fn_0x1f66e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6700;
    return 0;

label_0x1f6700: ;
    return (g_data_0x88de18)(arg0, arg1, g_data_0x88de18);
}

// [0x1f6714..0x1f6748]
DYVal hook_or_fn_0x1f6714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6734;
    return 0;

label_0x1f6734: ;
    return (g_data_0x88de20)(arg0, arg1, g_data_0x88de20);
}

// [0x1f6748..0x1f6778]
DYVal hook_or_fn_0x1f6748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(g_data_0x88de30, arg1, arg2, arg3);
    return (g_data_0x88de30)(arg0, arg1, arg2, g_data_0x88de30);
}

// [0x1f6778..0x1f67ac]
DYVal hook_or_fn_0x1f6778(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6798;
    return 0;

label_0x1f6798: ;
    return (g_data_0x88de38)(arg0, arg1, g_data_0x88de38);
}

// [0x1f67ac..0x1f67e0]
DYVal hook_or_fn_0x1f67ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f67cc;
    return 0;

label_0x1f67cc: ;
    return (g_data_0x88de48)(arg0, arg1, g_data_0x88de48);
}

// [0x1f67e0..0x1f6810]
DYVal hook_or_fn_0x1f67e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(g_data_0x88de50, arg1, arg2, arg3);
    return (g_data_0x88de50)(arg0, arg1, arg2, g_data_0x88de50);
}

// [0x1f6810..0x1f6844]
DYVal hook_or_fn_0x1f6810(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6830;
    return 0;

label_0x1f6830: ;
    return (g_data_0x88de58)(arg0, arg1, g_data_0x88de58);
}

// [0x1f6844..0x1f6874]
DYVal hook_or_fn_0x1f6844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(g_data_0x88de60, arg1, arg2, arg3);
    return (g_data_0x88de60)(arg0, arg1, arg2, g_data_0x88de60);
}

// [0x1f6874..0x1f68a8]
DYVal hook_or_fn_0x1f6874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6894;
    return 0;

label_0x1f6894: ;
    return (g_data_0x88de70)(arg0, arg1, g_data_0x88de70);
}

// [0x1f68a8..0x1f68d8]
DYVal hook_or_fn_0x1f68a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(g_data_0x88de78, arg1, arg2, arg3);
    return (g_data_0x88de78)(arg0, arg1, arg2, g_data_0x88de78);
}

// [0x1f68d8..0x1f690c]
DYVal hook_or_fn_0x1f68d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f68f8;
    return 0;

label_0x1f68f8: ;
    return (g_data_0x88de80)(arg0, arg1, g_data_0x88de80);
}

// [0x1f690c..0x1f6940]
DYVal hook_or_fn_0x1f690c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f692c;
    return 0;

label_0x1f692c: ;
    return (g_data_0x88de88)(arg0, arg1, g_data_0x88de88);
}

// [0x1f6940..0x1f6970]
DYVal hook_or_fn_0x1f6940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(g_data_0x88de90, arg1, arg2, arg3);
    return (g_data_0x88de90)(arg0, arg1, arg2, g_data_0x88de90);
}

// [0x1f6970..0x1f69a0]
DYVal hook_or_fn_0x1f6970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7974(g_data_0x88de98, arg1, arg2, arg3);
    return (g_data_0x88de98)(arg0, arg1, arg2, g_data_0x88de98);
}

// [0x1f69a0..0x1f69f4]
DYVal hook_or_fn_0x1f69a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1f7930(arg3, arg1, arg2, arg3);
    r2 = (g_data_0x88dea8)(arg0, arg1, arg2, arg3);
    return r2;
}

// [0x1f69f4..0x1f6a24]
DYVal hook_or_fn_0x1f69f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6a10;
    return r1;

label_0x1f6a10: ;
    return (g_data_0x88deb8)(arg0, arg1, g_data_0x88deb8);
}

// [0x1f6a24..0x1f6a54]
DYVal hook_or_fn_0x1f6a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6a40;
    return r1;

label_0x1f6a40: ;
    return (g_data_0x88dec0)(arg0, arg1, g_data_0x88dec0);
}

// [0x1f6a54..0x1f6a84]
DYVal hook_or_fn_0x1f6a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6a70;
    return r1;

label_0x1f6a70: ;
    return (g_data_0x88dec8)(arg0, arg1, g_data_0x88dec8);
}

// [0x1f6a84..0x1f6ad8]
DYVal hook_or_fn_0x1f6a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v4;
    r1 = hook_or_fn_0x1f7930(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1f6ac4;
    r2 = (g_data_0x88ded0)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x1f6ac4: ;
    return (DYVal)DYVal();
}

// [0x1f6ad8..0x1f6b0c]
DYVal hook_or_fn_0x1f6ad8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6af8;
    return 0;

label_0x1f6af8: ;
    return (g_data_0x88dee8)(arg0, arg1, g_data_0x88dee8);
}

// [0x1f6b0c..0x1f6b3c]
DYVal hook_or_fn_0x1f6b0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6b28;
    return r1;

label_0x1f6b28: ;
    return (g_data_0x88def0)(arg0, arg1, g_data_0x88def0);
}

// [0x1f6b3c..0x1f6b70]
DYVal hook_or_fn_0x1f6b3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6b5c;
    return 0;

label_0x1f6b5c: ;
    return (g_data_0x88def8)(arg0, arg1, g_data_0x88def8);
}

// [0x1f6b70..0x1f6ba0]
DYVal hook_or_fn_0x1f6b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6b8c;
    return r1;

label_0x1f6b8c: ;
    return (g_data_0x88df08)(arg0, arg1, g_data_0x88df08);
}

// [0x1f6ba0..0x1f6bd0]
DYVal hook_or_fn_0x1f6ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6bbc;
    return r1;

label_0x1f6bbc: ;
    return (g_data_0x88df10)(arg0, arg1, g_data_0x88df10);
}

// [0x1f6bd0..0x1f6c04]
DYVal hook_or_fn_0x1f6bd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6bf0;
    return 0;

label_0x1f6bf0: ;
    return (g_data_0x88df20)(arg0, arg1, g_data_0x88df20);
}

// [0x1f6c04..0x1f6c38]
DYVal hook_or_fn_0x1f6c04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6c24;
    return 0;

label_0x1f6c24: ;
    return (g_data_0x88df30)(arg0, arg1, g_data_0x88df30);
}

// [0x1f6c38..0x1f6c68]
DYVal hook_or_fn_0x1f6c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7930(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6c54;
    return r1;

label_0x1f6c54: ;
    return (g_data_0x88df40)(arg0, arg1, g_data_0x88df40);
}

// [0x1f6c68..0x1f6cc0] // Keys: DYInsPro_AutoOriginalPhoto | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f6c68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f6cac;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_AutoOriginalPhoto");
    if (!(r3 & 1)) goto label_0x1f6cac;

label_0x1f6cac: ;
    return (g_data_0x88df50)(arg0, arg1, 1, g_data_0x88df50);
}

// [0x1f6cc0..0x1f6d1c] // Keys: DYInsPro_AutoOriginalPhoto | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f6cc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f6d08;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_AutoOriginalPhoto");
    if (!(r3 & 1)) goto label_0x1f6d08;
    return 1;

label_0x1f6d08: ;
    return (g_data_0x88df58)(arg0, arg1, g_data_0x88df58);
}

// [0x1f6d1c..0x1f6f10] // Refs: AWECommentLongPressPanelSwiftImpl.AWECommentLongPressPanelListViewModel, AWEIMShareImpl.ShareCommentHorizontalSectionViewModel, NSArray, NSDictionary
DYVal hook_or_fn_0x1f6d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x68, local_0x78, local_0x88, local_0x90;
    DYVal stack_chk_guard, v8;
    if (!DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.AWECommentLongPressPanelListViewModel")) goto label_0x1f6ec4;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.AWECommentLongPressPanelListViewModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f6ec4;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1f6ed8;
    r4 = DYMsg(arg2, @selector(count));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r4);
    r6 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x90, 16);
    if (!r6) goto label_0x1f6ea0;

label_0x1f6dc8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1f6dd8;
    r7 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x1f6dd8: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareCommentHorizontalSectionViewModel")) goto label_0x1f6e04;
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEIMShareImpl.ShareCommentHorizontalSectionViewModel"));
    if (!(r8 & 1)) goto label_0x1f6e04;
    r9 = hook_or_fn_0x4d9e54(1, @"share");
    if ((r9 & 1)) goto label_0x1f6e08;
    r10 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r6) goto label_0x1f6dcc;
    r11 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x90, 16);
    if (r11) goto label_0x1f6dc8;
    if (!(1 & 1)) goto label_0x1f6ea4;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x78, &local_0x68, 2);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x88, 1);
    r14 = hook_or_fn_0x4d9bfc(1, r13, &local_0x88, 1);
    r15 = DYMsg(r5, @selector(count));
    r16 = DYMsg(arg2, @selector(count));
    goto label_0x1f6ee0;

label_0x1f6ec4: ;
    return (g_data_0x88df68)(arg0, (0 + 1), arg2, arg3);
    goto label_0x1f6ef8;
    r17 = (v8[0])(arg0, (0 + 1), arg2, arg3);
    if (stack_chk_guard != g_data_0x88df68) goto label_0x1f6f0c;
    return arg2;

label_0x1f6f0c: ;

label_0x1f6dcc: ;
label_0x1f6e04: ;
label_0x1f6e08: ;
label_0x1f6ea0: ;
label_0x1f6ea4: ;
label_0x1f6ed8: ;
label_0x1f6ee0: ;
label_0x1f6ef8: ;
    return (DYVal)DYVal();
}

// [0x1f6f10..0x1f71c8] // Refs: AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionViewModel, NSArray, NSAttributedString, NSDictionary
DYVal hook_or_fn_0x1f6f10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x50, local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v8;
    if (!DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionViewModel")) goto label_0x1f7170;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWECommentLongPressPanelSwiftImpl.CommentLongPressPanelNormalSectionViewModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f7170;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x1f7190;
    r4 = DYMsg(arg2, @selector(count));
    if (!r4) goto label_0x1f7190;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(arg2, @selector(count));
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r6);
    r8 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (!r8) goto label_0x1f712c;

label_0x1f6fc8: ;
    if (g_data_0x85e000 == @selector(iconOnlyMode)) goto label_0x1f6fec;
    r9 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x1f6fec: ;
    r10 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(elementType));
    if (!(r10 & 1)) goto label_0x1f7050;
    r11 = DYMsg(v8[0], @selector(elementType));
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%llu");
    r13 = DYCallSDK(objc_opt_respondsToSelector, v8[0], @selector(elementContent), @"%llu");
    if (!(r13 & 1)) goto label_0x1f7058;
    r14 = DYMsg(v8[0], @selector(elementContent));
    goto label_0x1f705c;
    r15 = DYMsg(r7, @selector(addObject:), v8[0]);
    goto label_0x1f7114;

label_0x1f7058: ;

label_0x1f705c: ;
    r16 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, 0, r16);
    if (!(r17 & 1)) goto label_0x1f7088;
    r18 = DYMsg(0, @selector(string));

label_0x1f7088: ;
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x1f70a8;
    r21 = DYMsg(r18, @selector(length));
    if (r21) goto label_0x1f70ac;

label_0x1f70a8: ;
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x90, 2);
    r23 = DYMsg(r5, @selector(addObject:), r22);
    r24 = hook_or_fn_0x4d9e54(1, r12, r22, &local_0x90);
    if ((r24 & 1)) goto label_0x1f70fc;
    r25 = DYMsg(r7, @selector(addObject:), v8[0]);
    if ((0 + 1) < r8) goto label_0x1f6fe0;
    r26 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (r26) goto label_0x1f6fc8;
    r27 = hook_or_fn_0x4d9bfc(1, r5, &local_0x50, &local_0xb0);
    r28 = DYMsg(r7, @selector(count));
    r29 = DYMsg(arg2, @selector(count));
    goto label_0x1f7198;

label_0x1f7170: ;
    r30 = (g_data_0x88df78)(@selector(iconOnlyMode), r7, arg2, r5);
    goto label_0x1f71b0;
    r31 = ((0 + 1))(@selector(iconOnlyMode), r7, arg2, r5);
    if (stack_chk_guard != g_data_0x88df78) goto label_0x1f71c4;
    return arg2;

label_0x1f71c4: ;

label_0x1f6fe0: ;
label_0x1f7050: ;
label_0x1f70ac: ;
label_0x1f70fc: ;
label_0x1f7114: ;
label_0x1f712c: ;
label_0x1f7190: ;
label_0x1f7198: ;
label_0x1f71b0: ;
    return (DYVal)DYVal();
}

// [0x1f71c8..0x1f7208]
DYVal hook_or_fn_0x1f71c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0, @selector(numberOfItems));
    if (!r1) goto label_0x1f71fc;
    return (g_data_0x88df88)(arg0, arg1, g_data_0x88df88, arg3);
    return arg0;

label_0x1f71fc: ;
    return (DYVal)DYVal();
}

// [0x1f7208..0x1f7278] // GlobalBlock struct @ 0x742720 | Keys: DYInsPro_CommentMenuClean
DYVal __global_block_invoke_0x1f7208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c2740(@"DYInsPro_CommentMenuClean", @"长按评论菜单精简", 0, __global_block_0x1f7378);
    r2 = hook_or_fn_0x4c3194(r1, @"长按评论菜单精简", 0, __global_block_0x1f7378);
    r3 = hook_or_fn_0x4c3128(r1, __global_block_0x1f7278, 0, __global_block_0x1f7378);
    return r1;
}

// [0x1f7278..0x1f7378] // GlobalBlock struct @ 0x742760 | Refs: NSString
DYVal __global_block_invoke_0x1f7278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x4d9a58(1, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1f731c;
    r3 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r3) goto label_0x1f7328;

label_0x1f72c8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1f72d8;
    r4 = DYCallSDK(objc_enumerationMutation, r1);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r6 = hook_or_fn_0x4d9e54(1, r5, @"id");
    if ((0 + 1) < r3) goto label_0x1f72cc;
    r7 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r7) goto label_0x1f72c8;
    goto label_0x1f732c;

label_0x1f731c: ;
    goto label_0x1f735c;

label_0x1f7328: ;
    r8 = DYMsg(r1, @selector(count));
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已藏 %lu/%lu");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1f7374;
    return r9;

label_0x1f7374: ;

label_0x1f72cc: ;
label_0x1f72d8: ;
label_0x1f732c: ;
label_0x1f735c: ;
    return (DYVal)DYVal();
}

// [0x1f7378..0x1f7510] // GlobalBlock struct @ 0x742740 | Keys: DYInsHideCommentMenu. | Refs: NSMutableArray, NSString
DYVal __global_block_invoke_0x1f7378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x4d9a58(1, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1f74e8;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r4) goto label_0x1f74c0;

label_0x1f73e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1f73f8;
    r5 = DYCallSDK(objc_enumerationMutation, r1);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"title");
    r8 = DYMsg(r6, @selector(length));
    if (!r8) goto label_0x1f74a4;
    r9 = DYMsg(@"DYInsHideCommentMenu.", @selector(stringByAppendingString:), r6);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"隐藏「%@」");
    r11 = DKMakeSwitchSettingItem(r9, r10, 0);
    r12 = DYMsg(r3, @selector(addObject:), r11);
    if ((0 + 1) < r4) goto label_0x1f73ec;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r13) goto label_0x1f73e8;
    r14 = hook_or_fn_0x4c51d4(r9, @"长按评论菜单精简", @"勾选后下次长按评论自动移除", @selector(iconOnlyMode));
    goto label_0x1f74f4;

label_0x1f74e8: ;
    r15 = hook_or_fn_0x1f7510(@"请先在评论区长按任意一条评论以收录菜单项");
    if (stack_chk_guard != v8) goto label_0x1f750c;
    return r9;

label_0x1f750c: ;

label_0x1f73ec: ;
label_0x1f73f8: ;
label_0x1f74a4: ;
label_0x1f74c0: ;
label_0x1f74f4: ;
    return (DYVal)DYVal();
}

// [0x1f7510..0x1f755c]
DYVal hook_or_fn_0x1f7510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1f7550;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;

label_0x1f7550: ;
    return (DYVal)DYVal();
}

// [0x1f755c..0x1f7600] // Refs: DKPromptContent, UIImage
DYVal hook_or_fn_0x1f755c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x1f7600(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r3 = DYMsg(r2, @selector(setTone:), 1);
    r4 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"sparkles");
    r5 = DYMsg(r2, @selector(setIcon:), r4);
    r6 = DYMsg(r2, @selector(setTitle:), arg0[0x20]);
    r7 = DYMsg(r1, @selector(windowScene));
    r8 = hook_or_fn_0x02e570(r2, r7, @"dyins.pro", arg3);
    return r1;
}

// [0x1f7600..0x1f7830] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x1f7600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x0, local_0x100, local_0x180, local_0x200, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    double d2 = 0.0;
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r3) goto label_0x1f7718;

label_0x1f7660: ;

label_0x1f7664: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x1f7674;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x1f7674: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x1f76fc;
    r7 = DYMsg(v8[0], @selector(windows));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (!r8) goto label_0x1f76f4;

label_0x1f76b0: ;

label_0x1f76b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1f76c4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x1f76c4: ;
    r10 = DYMsg(v8[0], @selector(isKeyWindow));
    if (!r10) goto label_0x1f76dc;
    r11 = DYMsg(v8[0], @selector(isHidden));
    if (!r11) goto label_0x1f7808;
    if ((0 + 1) < r8) goto label_0x1f76b4;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x200, 16);
    if (r12) goto label_0x1f76b0;
    if ((0 + 1) < r3) goto label_0x1f7664;
    r13 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r13) goto label_0x1f7660;
    r14 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r15 = DYMsg(r14, @selector(connectedScenes));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
    if (!r16) goto label_0x1f7800;

label_0x1f775c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1f776c;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x1f776c: ;
    r18 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x1f77e8;
    r20 = DYMsg(v8[0], @selector(windows));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x100, 16);
    if (!r21) goto label_0x1f77e0;

label_0x1f779c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x1f77ac;
    r22 = DYCallSDK(objc_enumerationMutation, r20);
    r23 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r23 & 1)) goto label_0x1f77c8;
    r24 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    if (d2 > 100) goto label_0x1f7808;
    if ((0 + 1) < r21) goto label_0x1f77a0;
    r25 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x100, 16);
    if (r25) goto label_0x1f779c;
    if ((0 + 1) < r16) goto label_0x1f7760;
    r26 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x180, 16);
    if (r26) goto label_0x1f775c;

label_0x1f7800: ;
    goto label_0x1f7810;
    if (stack_chk_guard != v8) goto label_0x1f782c;
    return 0;

label_0x1f782c: ;

label_0x1f76dc: ;
label_0x1f76f4: ;
label_0x1f76fc: ;
label_0x1f7718: ;
label_0x1f7760: ;
label_0x1f77a0: ;
label_0x1f77ac: ;
label_0x1f77c8: ;
label_0x1f77e0: ;
label_0x1f77e8: ;
label_0x1f7808: ;
label_0x1f7810: ;
    return (DYVal)DYVal();
}

// [0x1f7830..0x1f787c] // GlobalBlock struct @ 0x742700 | Keys: DYInsPro_AutoOriginalPhoto
DYVal __global_block_invoke_0x1f7830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_AutoOriginalPhoto", @"发图自动勾选原图", 0, arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"发图自动勾选原图", 0, arg3);
    return r1;
}

// [0x1f787c..0x1f78d8] // GlobalBlock struct @ 0x7426e0 | Keys: DYInsPro_DisableGlobalHDR
DYVal __global_block_invoke_0x1f787c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_DisableGlobalHDR", @"全局禁用 HDR", 0, arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"全局禁用 HDR", 0, arg3);
    r3 = hook_or_fn_0x4c31dc(r2, @"全局禁用 HDR", 0, arg3);
    return r1;
}

// [0x1f78d8..0x1f7930] // GlobalBlock struct @ 0x7426c0 | Keys: DYInsPro_DisableHotUpdate
DYVal __global_block_invoke_0x1f78d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_DisableHotUpdate", @"禁用抖音热更新", 0, arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"禁用抖音热更新", 0, arg3);
    r3 = hook_or_fn_0x4c31dc(r2, @"禁用抖音热更新", 0, arg3);
    return r1;
}

// [0x1f7930..0x1f7974] // Keys: DYInsPro_DisableHotUpdate | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f7930(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f796c;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_DisableHotUpdate");

label_0x1f796c: ;
    return v0;
}

// [0x1f7974..0x1f79ac] // Keys: DYInsPro_DisableGlobalHDR | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f7974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f79a4;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_DisableGlobalHDR");

label_0x1f79a4: ;
    return v0;
}

// [0x1f79ac..0x1f7a30]
DYVal hook_or_fn_0x1f79ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x1f7600(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(rootViewController));
    r3 = DYMsg(r2, @selector(presentedViewController));
    if (!r3) goto label_0x1f7a24;
    r4 = DYMsg(r2, @selector(presentedViewController));
    r5 = DYMsg(r4, @selector(isBeingDismissed));
    if ((r5 & 1)) goto label_0x1f7a24;
    r6 = DYMsg(r2, @selector(presentedViewController));
    goto label_0x1f79d8;

label_0x1f7a24: ;
    return r2;

label_0x1f79d8: ;
    return (DYVal)DYVal();
}

// [0x1f7a30..0x1f7a90] // Refs: UIColor
DYVal hook_or_fn_0x1f7a30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x8);
    return r1;
}

// [0x1f7a90..0x1f7afc] // Refs: UIColor
DYVal hook_or_fn_0x1f7a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x1f7b58..0x1f7b80]
DYVal hook_or_fn_0x1f7b58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bae0 != -1) goto label_0x1f7b6c;
    return arg0;

label_0x1f7b6c: ;
    return DYCallSDK(dispatch_once, 0x88bae0, __global_block_0x1f7b84);
}

// [0x1f7b80..0x1f7b84] // GlobalBlock struct @ 0x7427a0
DYVal __global_block_invoke_0x1f7b80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x1f7b58(arg0, arg1, arg2, arg3);
}

// [0x1f7b84..0x1f7e14] // GlobalBlock struct @ 0x7427c0 | Refs: AWEIMWatchOnceDataManager, AWEIMWatchOnceMessageManager
DYVal __global_block_invoke_0x1f7b84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x100, local_0x30, local_0x70, local_0xa0, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v3, v8;
    if (!DYCallSDK(NSClassFromString, @"AWEIMWatchOnceMessageManager")) goto label_0x1f7c90;
    r1 = DYCallSDK(NSSelectorFromString, @"isReadingWatchOnceMessage:", arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMWatchOnceMessageManager"), r1, arg2, arg3);
    if (!r2) goto label_0x1f7c28;
    r3 = DYCallSDK(imp_implementationWithBlock, &local_0xd0, r1, arg2, arg3);
    DYCallSDK(method_setImplementation, r2, r3, arg2, arg3);
    *(&local_0x100 + 0x18) = r2;
    r4 = __Block_object_dispose(&local_0x100, 8, arg2, arg3);

label_0x1f7c28: ;
    r5 = DYCallSDK(NSSelectorFromString, @"watchOnceMediaLoopTimes");
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMWatchOnceMessageManager"), r5);
    if (!r6) goto label_0x1f7c90;
    r7 = DYCallSDK(imp_implementationWithBlock, &local_0xa0, r5);
    DYCallSDK(method_setImplementation, r6, r7, v2, v3);
    *(&local_0x100 + 0x18) = r6;
    r8 = __Block_object_dispose(&local_0x100, 8);

label_0x1f7c90: ;
    if (!DYCallSDK(NSClassFromString, @"AWEIMWatchOnceDataManager")) goto label_0x1f7d0c;
    r9 = DYCallSDK(NSSelectorFromString, @"markMessageWatchOnceAlreadyConsume:messageArray:complete:");
    r10 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEIMWatchOnceDataManager"), r9);
    if (!r10) goto label_0x1f7d0c;
    r11 = DYCallSDK(imp_implementationWithBlock, &local_0x70, r9);
    DYCallSDK(method_setImplementation, r10, r11, v2, v3);
    *(&local_0x100 + 0x18) = r10;
    r12 = __Block_object_dispose(&local_0x100, 8);
    r13 = DYMsg(@[@"AWEIMWatchOnceImageMessage", @"AWEIMWatchOnceVideoMessage"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, (v29 - 0xf0), 16);
    if (!r13) goto label_0x1f7ddc;

label_0x1f7d50: ;
    if ((*DYVal(v8)) == (*&local_0x100)) goto label_0x1f7d60;
    r14 = DYCallSDK(objc_enumerationMutation, @[@"AWEIMWatchOnceImageMessage", @"AWEIMWatchOnceVideoMessage"]);

label_0x1f7d60: ;
    if (!DYCallSDK(NSClassFromString, v8[0])) goto label_0x1f7dc4;
    r15 = DYCallSDK(NSSelectorFromString, @"watchEnd");
    r16 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, v8[0]), r15);
    if (!r16) goto label_0x1f7dc4;
    r17 = DYCallSDK(imp_implementationWithBlock, &local_0x0, r15);
    DYCallSDK(method_setImplementation, r16, r17, v2, v3);
    g_data_0x1f7f20 = r16;
    r18 = __Block_object_dispose(&local_0x100, 8);
    if ((0 + 1) < r13) goto label_0x1f7d54;
    r19 = DYMsg(@[@"AWEIMWatchOnceImageMessage", @"AWEIMWatchOnceVideoMessage"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, (v29 - 0xf0), 16);
    if (r19) goto label_0x1f7d50;
    if (stack_chk_guard != &hook_or_fn_0x1f7f08) goto label_0x1f7df0;
    return r19;

label_0x1f7df0: ;
    goto label_0x1f7e00;
    goto label_0x1f7e00;
    goto label_0x1f7e00;

label_0x1f7e00: ;
    r20 = __Block_object_dispose(&local_0x100, 8);
    goto label_0x1f7e10;
    r21 = __Unwind_Resume(r20, 8);

label_0x1f7d0c: ;
label_0x1f7d54: ;
label_0x1f7dc4: ;
label_0x1f7ddc: ;
label_0x1f7e10: ;
    return (DYVal)DYVal();
}

// [0x1f7e14..0x1f7e64]
DYVal hook_or_fn_0x1f7e14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x1f7f38(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1f7e4c;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1f7e4c;
    r2 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    goto label_0x1f7e50;

label_0x1f7e4c: ;
    return 0;

label_0x1f7e50: ;
    return (DYVal)DYVal();
}

// [0x1f7e64..0x1f7eac]
DYVal hook_or_fn_0x1f7e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7f38(arg1, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x1f7e84;
    goto label_0x1f7e9c;
    if (!DYVal(999)[0x20][0x8][0x18]) goto label_0x1f7e98;
    return (DYVal(999)[0x20][0x8][0x18])(arg1, DYVal(999)[0x28], arg2, arg3);
    goto label_0x1f7e9c;

label_0x1f7e98: ;
    return 1;

label_0x1f7e84: ;
label_0x1f7e9c: ;
    return (DYVal)DYVal();
}

// [0x1f7eac..0x1f7f08]
DYVal hook_or_fn_0x1f7eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x1f7f38(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1f7ef0;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1f7ef0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);
    return arg1;

label_0x1f7ef0: ;
    return (DYVal)DYVal();
}

// [0x1f7f08..0x1f7f38]
DYVal hook_or_fn_0x1f7f08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x1f7f38(arg1, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x1f7f2c;
    if (!arg0[0x20][0x8][0x18]) goto label_0x1f7f2c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x1f7f2c: ;
    return arg1;
}

// [0x1f7f38..0x1f7f80] // Keys: DYInsPro_PreventWatchOnce | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f7f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x1f7f78;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(r2, @selector(boolForKey:), @"DYInsPro_PreventWatchOnce");

label_0x1f7f78: ;
    return v0;
}

// [0x1f7f80..0x1f7fcc] // GlobalBlock struct @ 0x742780 | Keys: DYInsPro_PreventWatchOnce
DYVal __global_block_invoke_0x1f7f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsPro_PreventWatchOnce", @"阻止仅看一次销毁", 0, arg3);
    r2 = hook_or_fn_0x4c30b8(r1, @"阻止仅看一次销毁", 0, arg3);
    return r1;
}

// [0x1f9130..0x1f91dc] // Refs: UIGraphicsImageRenderer
DYVal hook_or_fn_0x1f9130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1f91c4;
    r2 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), v30);
    r3 = DYMsg(r2, @selector(imageWithActions:), &local_0x0);
    r4 = DYMsg(r3, @selector(imageWithRenderingMode:), 1);
    goto label_0x1f91c8;

label_0x1f91c4: ;
    return 0;

label_0x1f91c8: ;
    return (DYVal)DYVal();
}

// [0x1f91dc..0x1f9238] // Keys: DYInsToastCenterEnabled | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f91dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"DYInsToastCenterEnabled");
    if (!r2) goto label_0x1f9224;
    r3 = DYMsg(r1, @selector(boolForKey:), @"DYInsToastCenterEnabled");
    goto label_0x1f9228;

label_0x1f9224: ;
    return 1;

label_0x1f9228: ;
    return (DYVal)DYVal();
}

// [0x1f9238..0x1f9284]
DYVal hook_or_fn_0x1f9238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88dfb8 != -1) goto label_0x1f926c;

label_0x1f9254: ;
    return g_data_0x88dfb0;

label_0x1f926c: ;
    r1 = DYCallSDK(dispatch_once, 0x88dfb8, __global_block_0x1f9318);
    goto label_0x1f9254;
    return (DYVal)DYVal();
}

// [0x1f9284..0x1f9318] // Keys: DYInsToastCat_ | Refs: NSUserDefaults
DYVal hook_or_fn_0x1f9284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x1f92f4;
    r2 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r3 = DYMsg(@"DYInsToastCat_", @selector(stringByAppendingString:), arg0);
    r4 = DYMsg(r2, @selector(objectForKey:), r3);
    if (!r4) goto label_0x1f92fc;
    r5 = DYMsg(r2, @selector(boolForKey:), r3);
    goto label_0x1f9300;

label_0x1f92f4: ;
    goto label_0x1f9308;

label_0x1f92fc: ;
    return 1;

label_0x1f9300: ;
label_0x1f9308: ;
    return (DYVal)DYVal();
}

// [0x1f9318..0x1f9330] // GlobalBlock struct @ 0x742900
DYVal __global_block_invoke_0x1f9318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88dfb0 = @[@{@"id": @"general", @"keys": @[@"general", @"generic", @"dyins.pro", @"dyins.restart", @"dyins.auth", @"dyins.bugfeedback", /* +3 more */], @"sub": @"未归类的常规操作与状态提示", @"sym": @"bell.badge", @"title": @"通用与全局提示"}, @{@"id": @"media", @"keys": @[@"media_save", @"di_custom_parse", @"custom_parse_copy", @"di_work_data", @"shareParse", @"shareDownload", /* +1 more */], @"sub": @"无水印下载、自定义解析与作品数据", @"sym": @"arrow.down.circle", @"title": @"媒体保存与解析"}, @{@"id": @"playback", @"keys": @[@"playback", @"feed", @"comments", @"dyins.adChapterSkip", @"DYins.CommentSort", @"info_long_press_copy", /* +1 more */], @"sub": @"悬浮工具、广告章节跳过、评论排序", @"sym": @"play.circle", @"title": @"播放、倍速与过滤"}, @{@"id": @"chat", @"keys": @[@"messages", @"spark", @"dyins.spark", @"dyins.autospark", @"dyins.recall", @"radar"], @"sub": @"自动续火花、防撤回与聊天火花提示", @"sym": @"flame", @"title": @"消息、防撤回与火花"}, @{@"id": @"live_info", @"keys": @[@"liveAnalysis", @"liveIdentity", @"liveRoom", @"liveRoomRoute", @"livePosition", @"dyins.live.duration", /* +1 more */], @"sub": @"直播数据、开播时长、身份与路线切换", @"sym": @"chart.bar.xaxis", @"title": @"直播间信息与分析"}, @{@"id": @"live_like", @"keys": @[@"liveLike", @"liveTools", @"pro_live_auto_like"], @"sub": @"自动点赞与定时弹幕发送状态", @"sym": @"heart.circle", @"title": @"直播点赞与定时弹幕"}, @{@"id": @"live_lucky", @"keys": @[@"lucky", @"superLucky", @"liveAssistant"], @"sub": @"普通福袋与超级福袋参与/开奖提示", @"sym": @"gift", @"title": @"福袋与超级福袋助手"}, @{@"id": @"live_red", @"keys": @[@"redEnvelope"], @"sub": @"抢红包进度、结果与关闭提示", @"sym": @"envelope.open", @"title": @"红包助手"}, @{@"id": @"live_lamp", @"keys": @[@"lamp", @"fansCheckin", @"livePoints", @"fans"], @"sub": @"灯牌续灯、粉丝团签到、自动领积分", @"sym": @"sparkles", @"title": @"灯牌、签到与积分"}, @{@"id": @"tools", @"keys": @[@"listClear", @"cache", @"di_cache_clean", @"dyins.joker", @"dyins.miniapp.adskip", @"dyins.userdetail.toast", /* +3 more */], @"sub": @"列表批量清理、缓存清理、伪装与跳过广告", @"sym": @"trash", @"title": @"批量清理与缓存"}];
    return g_data_0x88dfb0;
}

// [0x1f9330..0x1f9460] // Refs: DAITheme, UIBezierPath, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x1f9330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), arg2, arg3);
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r3 = DYMsg(r2, @selector(setFill));
    r4 = DYMsg(r1, @selector(fill));
    r5 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, arg3);
    r6 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), arg0[0x20], r5);
    if (!r6) goto label_0x1f944c;
    if (arg0[0x28]) goto label_0x1f93f0;
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r8 = DYMsg(r6, @selector(imageWithTintColor:renderingMode:), r7, 1);
    if (arg0[0x28]) goto label_0x1f9410;
    r9 = DYMsg(r8, @selector(size));
    r10 = DYMsg(r8, @selector(drawInRect:), r7);
    return r1;

label_0x1f93f0: ;
label_0x1f9410: ;
label_0x1f944c: ;
    return (DYVal)DYVal();
}

// [0x1f9460..0x1f94ac]
DYVal hook_or_fn_0x1f9460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88dfa8 != -1) goto label_0x1f9494;

label_0x1f947c: ;
    return g_data_0x88dfa0;

label_0x1f9494: ;
    r1 = DYCallSDK(dispatch_once, 0x88dfa8, __global_block_0x1f94ac);
    goto label_0x1f947c;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIToastCenterVC

@implementation DIToastCenterVC

// [0x1f7fcc..0x1f8558]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIToastCenterVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"全部恢复", self, @selector(handleResetAll));
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"Toast 提示中心", r4);
    r6 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @"Toast 提示中心");
    r7 = DYMsg(self, @selector(setTableView:), r6);
    r8 = DYMsg(self, @selector(tableView));
    r9 = DYMsg(r8, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r10 = DYMsg(self, @selector(tableView));
    r11 = DYMsg(r10, @selector(setDataSource:), self);
    r12 = DYMsg(self, @selector(tableView));
    r13 = DYMsg(r12, @selector(setDelegate:), self);
    r14 = DYMsg(self, @selector(tableView));
    r15 = DYMsg(r14, @selector(setShowsVerticalScrollIndicator:), 0);
    r16 = DYMsg(self, @selector(tableView));
    r17 = DYMsg(r16, @selector(setRowHeight:), 0);
    r18 = DYMsg(self, @selector(tableView));
    r19 = DYMsg(r18, @selector(setEstimatedRowHeight:), 0);
    r20 = DYMsg(self, @selector(tableView));
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToTableView:), r20);
    r22 = DYMsg(self, @selector(view));
    r23 = DYMsg(self, @selector(tableView));
    r24 = DYMsg(r22, @selector(addSubview:), r23);
    r25 = DYMsg(self, @selector(view));
    r26 = DYMsg(r25, @selector(addSubview:), r5);
    r27 = DYMsg(self, @selector(tableView));
    r28 = DYMsg(r27, @selector(topAnchor));
    r29 = DYMsg(self, @selector(view));
    r30 = DYMsg(r29, @selector(topAnchor));
    r31 = DYMsg(r28, @selector(constraintEqualToAnchor:), r30);
    r32 = DYMsg(self, @selector(tableView));
    r33 = DYMsg(r32, @selector(leadingAnchor));
    r34 = DYMsg(self, @selector(view));
    r35 = DYMsg(r34, @selector(leadingAnchor));
    r36 = DYMsg(r33, @selector(constraintEqualToAnchor:), r35);
    r37 = DYMsg(self, @selector(tableView));
    r38 = DYMsg(r37, @selector(trailingAnchor));
    r39 = DYMsg(self, @selector(view));
    r40 = DYMsg(r39, @selector(trailingAnchor));
    r41 = DYMsg(r38, @selector(constraintEqualToAnchor:), r40);
    r42 = DYMsg(self, @selector(tableView));
    r43 = DYMsg(r42, @selector(bottomAnchor));
    r44 = DYMsg(self, @selector(view));
    r45 = DYMsg(r44, @selector(bottomAnchor));
    r46 = DYMsg(r43, @selector(constraintEqualToAnchor:), r45);
    r47 = DYMsg(r5, @selector(topAnchor));
    r48 = DYMsg(self, @selector(view));
    r49 = DYMsg(r48, @selector(topAnchor));
    r50 = DYMsg(r47, @selector(constraintEqualToAnchor:), r49);
    r51 = DYMsg(r5, @selector(leadingAnchor));
    r52 = DYMsg(self, @selector(view));
    r53 = DYMsg(r52, @selector(leadingAnchor));
    r54 = DYMsg(r51, @selector(constraintEqualToAnchor:), r53);
    r55 = DYMsg(r5, @selector(trailingAnchor));
    r56 = DYMsg(self, @selector(view));
    r57 = DYMsg(r56, @selector(trailingAnchor));
    r58 = DYMsg(r55, @selector(constraintEqualToAnchor:), r57);
    r59 = DYMsg(r5, @selector(bottomAnchor));
    r60 = DYMsg(self, @selector(view));
    r61 = DYMsg(r60, @selector(safeAreaLayoutGuide));
    r62 = DYMsg(r61, @selector(topAnchor));
    r63 = DYMsg(r59, @selector(constraintEqualToAnchor:constant:), r62, @"Toast 提示中心");
    r64 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb8), 8);
    r65 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r64);
    r66 = DYMsg(self, @selector(reloadHistory));
    if (stack_chk_guard != 0x404b000000000000) goto label_0x1f8554;
    return;

label_0x1f8554: ;
    return;
}

// [0x1f8558..0x1f85f4]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    double d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIToastCenterVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(contentInset));
    if (d8 <= 0.5) goto label_0x1f85ec;
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(setContentInset:), v2);
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(setScrollIndicatorInsets:), v2);

label_0x1f85ec: ;
    return;
}

// [0x1f85f4..0x1f86c4]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIToastCenterVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(interactivePopGestureRecognizer));
    r6 = DYMsg(r5, @selector(setDelegate:), 0);
    r7 = DYMsg(self, @selector(navigationController));
    r8 = DYMsg(r7, @selector(interactivePopGestureRecognizer));
    r9 = DYMsg(r8, @selector(setEnabled:), 1);
    r10 = DYMsg(self, @selector(reloadHistory));
    r11 = DYMsg(self, @selector(tableView));
    r12 = DYMsg(r11, @selector(reloadData));
    return;
}

// [0x1f86c4..0x1f8718]
- (void)reloadHistory {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x1f9460(self);
    r2 = DYCallSDK(objc_sync_enter, r1);
    r3 = DYMsg(r1, @selector(copy));
    r4 = DYMsg(self, @selector(setHistorySnapshot:), r3);
    r5 = DYCallSDK(objc_sync_exit, r1, r3);
    return;
    r6 = DYCallSDK(objc_sync_exit, r1, r3);
    r7 = __Unwind_Resume(r1, r3);
    return;
}

// [0x1f8718..0x1f87a4] // Keys: DYInsToastCenterDidChangeNotification, DYInsToastCenterEnabled
- (void)handleMasterSwitch:(id)handleMasterSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(handleMasterSwitch, @selector(isOn));
    r3 = DYMsg(r1, @selector(setBool:forKey:), r2, @"DYInsToastCenterEnabled");
    r4 = DYMsg(r1, @selector(synchronize));
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(postNotificationName:object:), @"DYInsToastCenterDidChangeNotification", 0);
    r7 = DYMsg(self, @selector(tableView));
    r8 = DYMsg(r7, @selector(reloadData));
    return;
}

// [0x1f87a4..0x1f88a8] // Keys: DYInsToastCat_, DYInsToastCenterDidChangeNotification
- (void)handleCatSwitch:(id)handleCatSwitch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = hook_or_fn_0x1f9238(handleCatSwitch, handleCatSwitch);
    r2 = DYMsg(handleCatSwitch, @selector(tag));
    if (((r2 >> 63) & 1)) goto label_0x1f8898;
    r3 = DYMsg(handleCatSwitch, @selector(tag));
    r4 = DYMsg(r1, @selector(count));
    if (r3 >= r4) goto label_0x1f8898;
    r5 = DYMsg(handleCatSwitch, @selector(tag));
    r6 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(handleCatSwitch, @selector(isOn));
    r9 = DYMsg(r7, @selector(length));
    if (!r9) goto label_0x1f888c;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(@"DYInsToastCat_", @selector(stringByAppendingString:), r7);
    r12 = DYMsg(r10, @selector(setBool:forKey:), r8, r11);
    r13 = DYMsg(r10, @selector(synchronize));
    r14 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r15 = DYMsg(r14, @selector(postNotificationName:object:), @"DYInsToastCenterDidChangeNotification", 0);
    return;

label_0x1f888c: ;
label_0x1f8898: ;
    return;
}

// [0x1f88a8..0x1f8a3c] // Keys: DYInsToastCat_, DYInsToastCenterDidChangeNotification, DYInsToastCenterEnabled
- (void)handleResetAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setBool:forKey:), 1, @"DYInsToastCenterEnabled");
    r3 = hook_or_fn_0x1f9238(r2, v30, 1, @"DYInsToastCenterEnabled");
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x1f896c;

label_0x1f890c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x1f891c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = DYMsg(@"DYInsToastCat_", @selector(stringByAppendingString:), r6);
    r8 = DYMsg(r1, @selector(setBool:forKey:), 1, r7);
    if ((0 + 1) < r4) goto label_0x1f8910;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x1f890c;
    r10 = DYMsg(r1, @selector(synchronize));
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(r11, @selector(postNotificationName:object:), @"DYInsToastCenterDidChangeNotification", 0);
    r13 = DYMsg(self, @selector(tableView));
    r14 = DYMsg(r13, @selector(reloadData));
    r15 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r16 = DYMsg(r15, @selector(setTone:), 2);
    r17 = DYMsg(r15, @selector(setTitle:), @"已恢复全部 Toast 提示");
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(window));
    r20 = DYMsg(r19, @selector(windowScene));
    r21 = hook_or_fn_0x02e570(r15, r20, @"general", 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1f8a38;
    return;

label_0x1f8a38: ;

label_0x1f8910: ;
label_0x1f891c: ;
label_0x1f896c: ;
    return;
}

// [0x1f8a3c..0x1f8a40]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 3;
}

// [0x1f8a40..0x1f8acc]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3;
    if (!titleForHeaderInSection) goto label_0x1f8a74;
    if (titleForHeaderInSection != 1) goto label_0x1f8a80;
    goto label_0x1f8abc;

label_0x1f8a74: ;
    goto label_0x1f8abc;

label_0x1f8a80: ;
    r1 = DYMsg(@"全局控制", @selector(historySnapshot));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本次运行最近提示（%lu）");
    return r3;

label_0x1f8abc: ;
    return (id)DYVal();
}

// [0x1f8acc..0x1f8ad0]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return 0;
}

// [0x1f8ad0..0x1f8b44]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    if (!numberOfRowsInSection) goto label_0x1f8b0c;
    if (numberOfRowsInSection != 1) goto label_0x1f8b14;
    r1 = hook_or_fn_0x1f9238(tableView, tableView, numberOfRowsInSection);
    r2 = DYMsg(r1, @selector(count));
    goto label_0x1f8b34;

label_0x1f8b0c: ;
    goto label_0x1f8b34;

label_0x1f8b14: ;
    r3 = DYMsg(1, @selector(historySnapshot));
    r4 = DYMsg(r3, @selector(count));
    return ((r4 > 1) ? r4 : (0 + 1));

label_0x1f8b34: ;
    return (NSInteger)DYVal();
}

// [0x1f8b44..0x1f90b8]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal v0, v3;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"di_toast_cell");
    if (r1) goto label_0x1f8b98;
    r2 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"di_toast_cell");

label_0x1f8b98: ;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(styleCell:), r2);
    r4 = DYMsg(r2, @selector(setAccessoryView:), 0);
    r5 = DYMsg(r2, @selector(setAccessoryType:), 0);
    r6 = DYMsg(r2, @selector(setSelectionStyle:), 0);
    r7 = DYMsg(r2, @selector(imageView));
    r8 = DYMsg(r7, @selector(setImage:), 0);
    r9 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r9) goto label_0x1f8d68;
    r10 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r10 != 1) goto label_0x1f8e5c;
    r11 = hook_or_fn_0x1f9238(r10, 0);
    r12 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r13 = DYMsg(r11, @selector(objectAtIndexedSubscript:), r12);
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"title");
    r15 = DYMsg(r2, @selector(textLabel));
    r16 = DYMsg(r15, @selector(setText:), r14);
    r17 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r14, v3);
    r18 = DYMsg(r2, @selector(textLabel));
    r19 = DYMsg(r18, @selector(setFont:), r17);
    r20 = DYMsg(r2, @selector(detailTextLabel));
    r21 = DYMsg(r20, @selector(setText:), 0);
    r22 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"sym");
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r24 = hook_or_fn_0x1f9130(r22, r23, @"sym");
    r25 = DYMsg(r2, @selector(imageView));
    r26 = DYMsg(r25, @selector(setImage:), r24);
    r27 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"id");
    r28 = hook_or_fn_0x1f9284(r27, r23, @"id");
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r28, self, @selector(handleCatSwitch:));
    r30 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r31 = DYMsg(r29, @selector(setTag:), r30);
    r32 = hook_or_fn_0x1f91dc(r31, r23, r30, self);
    r33 = DYMsg(r29, @selector(setEnabled:), r32);
    r34 = DYMsg(r2, @selector(setAccessoryView:), r29);
    goto label_0x1f90a0;

label_0x1f8d68: ;
    r35 = DYMsg(r2, @selector(textLabel));
    r36 = DYMsg(r35, @selector(setText:), @"允许显示插件 Toast 提示");
    r37 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"允许显示插件 Toast 提示", v3);
    r38 = DYMsg(r2, @selector(textLabel));
    r39 = DYMsg(r38, @selector(setFont:), r37);
    r40 = DYMsg(r2, @selector(detailTextLabel));
    r41 = DYMsg(r40, @selector(setText:), 0);
    r42 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r43 = hook_or_fn_0x1f9130(@"bell.badge.fill", r42, 0);
    r44 = DYMsg(r2, @selector(imageView));
    r45 = DYMsg(r44, @selector(setImage:), r43);
    r46 = hook_or_fn_0x1f91dc(r42, r42, r43);
    r47 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r46, r29, @selector(handleMasterSwitch:));
    r48 = DYMsg(r2, @selector(setAccessoryView:), r47);
    goto label_0x1f904c;

label_0x1f8e5c: ;
    r49 = DYMsg(r47, @selector(historySnapshot));
    r50 = DYMsg(r49, @selector(count));
    if (!r50) goto label_0x1f8fdc;
    r51 = DYMsg(r47, @selector(historySnapshot));
    r52 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r53 = DYMsg(r51, @selector(objectAtIndexedSubscript:), r52);
    r54 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"blocked");
    r55 = DYMsg(r54, @selector(boolValue));
    r56 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"msg");
    r57 = DYMsg(r2, @selector(textLabel));
    r58 = DYMsg(r57, @selector(setText:), r56);
    r59 = DYMsg(r2, @selector(textLabel));
    r60 = DYMsg(r59, @selector(setNumberOfLines:), 2);
    r61 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"time");
    r62 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"cat");
    r63 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@%@");
    r64 = DYMsg(r2, @selector(detailTextLabel));
    r65 = DYMsg(r64, @selector(setText:), r63);
    if (!r55) goto label_0x1f9058;
    r66 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    goto label_0x1f9064;

label_0x1f8fdc: ;
    r67 = DYMsg(r2, @selector(textLabel));
    r68 = DYMsg(r67, @selector(setText:), @"暂无提示记录");
    r69 = DYMsg(r2, @selector(detailTextLabel));
    r70 = DYMsg(r69, @selector(setText:), @"触发任意插件提示后将按时间倒序列在这里");
    r71 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r72 = DYMsg(r2, @selector(textLabel));
    r73 = DYMsg(r72, @selector(setTextColor:), r71);
    goto label_0x1f90a4;

label_0x1f9058: ;
    r74 = DYMsg(v0, @selector(emeraldAccent));
    r75 = hook_or_fn_0x1f9130(((r55 != 0) ? DYVal(@"bell.slash" ) : DYVal(@"checkmark.circle")), r74);
    r76 = DYMsg(r2, @selector(imageView));
    r77 = DYMsg(r76, @selector(setImage:), r75);

label_0x1f90a0: ;
    return r2;

label_0x1f904c: ;
label_0x1f9064: ;
label_0x1f90a4: ;
    return (id)DYVal();
}

// [0x1f90b8..0x1f90c4]
- (id)tableView {
    return self->_tableView;
}

// [0x1f90c4..0x1f90f0]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1f90f0..0x1f90fc]
- (id)historySnapshot {
    return self->_historySnapshot;
}

// [0x1f90fc..0x1f9108]
- (void)setHistorySnapshot:(id)historySnapshot {
    self->_historySnapshot = historySnapshot;
    return;
}


@end
