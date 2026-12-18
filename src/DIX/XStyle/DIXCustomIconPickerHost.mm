// ============================================================================
//  DIXCustomIconPickerHost.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXCustomIconPickerHost : NSObject <PHPickerViewControllerDelegate, UIDocumentPickerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>
//  Layout    : Binary Class @ 0x888e78 | Instance Size: 24 bytes
//  Members   : 2 ivars, 6 properties, 11 methods, 114 helper/hook funcs
//  Pref Keys : DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear, DYInsChatShareCardGlass, DYInsChatShareCardGlassClear, DYInsChatShareCardRadius, DYInsChatShareEmojiGlass, DYInsChatShareEmojiGlassClear, DYInsChatShareEmojiRadius (+13 more)
//  Class Refs: AFDPureModePageContainerViewController, AWEAwemeDetailTableViewController, AWEAwemeHotSpotTableViewController, AWEAwemeModel, AWEFeedRootViewController, AWEFullPageFeedNewContainerViewController, AWEIMCardBelowQuickEmoticonView, AWEIMGeneralAnchorView (+39 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x481700..0x481888] // Refs: NSCharacterSet
DYVal hook_or_fn_0x481700(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x48181c;
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)arg0 stringByTrimmingCharactersInSet:r2];
    r4 = [@[@"IP属地：", @"IP属地:", @"属地：", @"属地:", @"IP：", @"IP:"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x4817e8;

label_0x481768: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x481778;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"IP属地：", @"IP属地:", @"属地：", @"属地:", @"IP：", @"IP:"]);
    r6 = [(id)r3 hasPrefix:(*v8)[0]];
    if (r6) goto label_0x4817a0;
    if ((0 + 1) < r4) goto label_0x48176c;
    r7 = [@[@"IP属地：", @"IP属地:", @"属地：", @"属地:", @"IP：", @"IP:"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x481768;
    goto label_0x4817e8;
    r8 = [(*v8)[0] length];
    r9 = [(id)r3 substringFromIndex:r8];
    r10 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r11 = [(id)r9 stringByTrimmingCharactersInSet:r10];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x481810;
    r13 = [(id)r11 isEqualToString:@"未知"];
    if ((r13 & 1)) goto label_0x481810;
    r14 = [(id)r11 isEqualToString:@"null"];
    if (!(r14 & 1)) goto label_0x481838;

label_0x481810: ;
    goto label_0x481820;

label_0x48181c: ;
    if ((*stack_chk_guard) != v8) goto label_0x481884;
    return 0;

label_0x481838: ;
    r15 = [NSCharacterSet decimalDigitCharacterSet];
    r16 = [(id)r15 invertedSet];
    r17 = [(id)r11 rangeOfCharacterFromSet:r16];
    if (r17 != 9223372036854775807) goto label_0x481874;
    goto label_0x48187c;
    goto label_0x481814;

label_0x481884: ;

label_0x48176c: ;
label_0x481778: ;
label_0x4817a0: ;
label_0x4817e8: ;
label_0x481814: ;
label_0x481820: ;
label_0x481874: ;
label_0x48187c: ;
    return (DYVal)DYVal();
}

// [0x481888..0x4818d4]
DYVal hook_or_fn_0x481888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x4818c8;
    r1 = [(id)*(arg0 + 0x20) window];
    if (!r1) goto label_0x4818c8;
    r2 = [(id)*(arg0 + 0x20) isHidden];
    if ((r2 & 1)) goto label_0x4818c8;
    r3 = hook_or_fn_0x47f2c4(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x4818c8: ;
    return *(arg0 + 0x20);
}

// [0x4818d4..0x481970] // Refs: UIColor, UIImage, UIImageSymbolConfiguration
DYVal hook_or_fn_0x4818d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:arg3];
    r2 = [UIImage systemImageNamed:arg0 withConfiguration:r1];
    r3 = [UIColor colorWithWhite:arg0 alpha:r1];
    r4 = [(id)r2 imageWithTintColor:r3 renderingMode:1];
    return r4;
}

// [0x481970..0x481a34] // Refs: UIColor
DYVal hook_or_fn_0x481970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [UIColor blackColor];
    r2 = [(id)r1 CGColor];
    r3 = [(id)arg0 layer];
    r4 = [(id)r3 setShadowColor:r2];
    r5 = [(id)arg0 layer];
    r6 = [(id)r5 setShadowOpacity:r2];
    r7 = [(id)arg0 layer];
    r8 = [(id)r7 setShadowOffset:r2];
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 setShadowRadius:r2];
    return r9;
}

// [0x481a34..0x481a70] // GlobalBlock struct @ 0x74ebb0 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x481a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[NSDateFormatter alloc] init];
    g_data_0x890c88 = r1;
    return [(id)g_data_0x890c88 setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
}

// [0x481a70..0x481b2c]
DYVal hook_or_fn_0x481a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (g_data_0x890c80 != -1) goto label_0x481b14;

label_0x481a94: ;
    if (!g_data_0x890c78) goto label_0x481ab0;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x890c78);
    if (!(r1 & 1)) goto label_0x481ab0;
    goto label_0x481b04;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, g_data_0x890c78);
    r4 = [(id)r3 containsString:@"AwemeModel"];
    if ((r4 & 1)) goto label_0x481ae4;
    r5 = [(id)r3 isEqualToString:@"AWEAwemeModel"];
    if (!(r5 & 1)) goto label_0x481aec;

label_0x481ae4: ;
    goto label_0x481b00;

label_0x481aec: ;
    r6 = hook_or_fn_0x48141c(arg0);
    return (r6 > 0x3b9aca00);

label_0x481b14: ;
    r7 = DY_SDK_CALL(dispatch_once, 0x890c80, __global_block_0x481c78);
    goto label_0x481a94;

label_0x481ab0: ;
label_0x481b00: ;
label_0x481b04: ;
    return (DYVal)DYVal();
}

// [0x481b2c..0x481c60] // Refs: CALayer, NSData, NSDate, NSLayoutConstraint
DYVal hook_or_fn_0x481b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x481c34;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if ((r4 & 1)) goto label_0x481c34;
    r5 = [NSValue class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x481c34;
    r7 = [NSData class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7, arg2, arg3);
    if ((r8 & 1)) goto label_0x481c34;
    r9 = [NSDate class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r9, arg2, arg3);
    if ((r10 & 1)) goto label_0x481c34;
    r11 = [NSURL class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r11, arg2, arg3);
    if ((r12 & 1)) goto label_0x481c34;
    r13 = [UIColor class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r13, arg2, arg3);
    if ((r14 & 1)) goto label_0x481c34;
    r15 = [UIImage class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r15, arg2, arg3);
    if ((r16 & 1)) goto label_0x481c34;
    r17 = [UIFont class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r17, arg2, arg3);
    if ((r18 & 1)) goto label_0x481c34;
    r19 = [CALayer class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r19, arg2, arg3);
    if ((r20 & 1)) goto label_0x481c34;
    r21 = [UIView class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r21, arg2, arg3);
    if ((r22 & 1)) goto label_0x481c34;
    r23 = [UIGestureRecognizer class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r23, arg2, arg3);
    if ((r24 & 1)) goto label_0x481c34;
    r25 = [NSLayoutConstraint class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r25, arg2, arg3);
    if (!(r26 & 1)) goto label_0x481c48;

label_0x481c34: ;
    return arg0;

label_0x481c48: ;
    r27 = [UIViewController class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r27);
    goto label_0x481c38;

label_0x481c38: ;
    return (DYVal)DYVal();
}

// [0x481c60..0x481c78] // GlobalBlock struct @ 0x74eb70
DYVal __global_block_invoke_0x481c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x890c68 = @[@"awemeModel", @"aweme", @"model", @"dataModel", @"itemModel", @"cellModel", @"cellViewModel", @"viewModel", @"context", @"componentContext", @"componentManager", @"awemeInfo", /* +4 more */];
    return g_data_0x890c68;
}

// [0x481c78..0x481c9c] // GlobalBlock struct @ 0x74eb90 | Refs: AWEAwemeModel
DYVal __global_block_invoke_0x481c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x890c78 = DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel");
    return DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel");
}

// [0x481c9c..0x481cb0] // GlobalBlock struct @ 0x74eb50 | Keys: DYInsProfileCoverMetaOther
DYVal __global_block_invoke_0x481c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsProfileCoverMetaOther", @"他人主页封面显示时间与属地", 0, arg3);
}

// [0x481cb0..0x481cc4] // GlobalBlock struct @ 0x74eb30 | Keys: DYInsProfileCoverMetaMy
DYVal __global_block_invoke_0x481cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsProfileCoverMetaMy", @"本人主页封面显示时间与属地", 0, arg3);
}

// [0x481dd0..0x481e50] // Refs: AWEFeedRootViewController
DYVal hook_or_fn_0x481dd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x4823d4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x481df4;
    goto label_0x481e48;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(class_getInstanceMethod, r2, @selector(prefersStatusBarHidden), arg2, arg3);
    if (g_data_0x890cf8) goto label_0x481e18;
    g_data_0x890cf8 = DY_SDK_CALL(objc_getClass, "AWEFeedRootViewController");
    r4 = [DY_SDK_CALL(objc_getClass, "AWEFeedRootViewController") class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, @selector(prefersStatusBarHidden), arg2, arg3);
    if (r3 == r5) goto label_0x481e44;
    return (g_data_0x890ca0)(arg0, arg1, g_data_0x890ca0, arg3);

label_0x481e44: ;

label_0x481e48: ;
    return v0;

label_0x481df4: ;
label_0x481e18: ;
    return (DYVal)DYVal();
}

// [0x481e50..0x481ed0] // Refs: IESLiveAudienceViewController
DYVal hook_or_fn_0x481e50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x4823d4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x481e74;
    goto label_0x481ec8;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(class_getInstanceMethod, r2, @selector(prefersStatusBarHidden), arg2, arg3);
    if (g_data_0x890d00) goto label_0x481e98;
    g_data_0x890d00 = DY_SDK_CALL(objc_getClass, "IESLiveAudienceViewController");
    r4 = [DY_SDK_CALL(objc_getClass, "IESLiveAudienceViewController") class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, @selector(prefersStatusBarHidden), arg2, arg3);
    if (r3 == r5) goto label_0x481ec4;
    return (g_data_0x890cb0)(arg0, arg1, g_data_0x890cb0, arg3);

label_0x481ec4: ;

label_0x481ec8: ;
    return v0;

label_0x481e74: ;
label_0x481e98: ;
    return (DYVal)DYVal();
}

// [0x481ed0..0x481f50] // Refs: AWEAwemeDetailTableViewController
DYVal hook_or_fn_0x481ed0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x4823d4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x481ef4;
    goto label_0x481f48;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(class_getInstanceMethod, r2, @selector(prefersStatusBarHidden), arg2, arg3);
    if (g_data_0x890d08) goto label_0x481f18;
    g_data_0x890d08 = DY_SDK_CALL(objc_getClass, "AWEAwemeDetailTableViewController");
    r4 = [DY_SDK_CALL(objc_getClass, "AWEAwemeDetailTableViewController") class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, @selector(prefersStatusBarHidden), arg2, arg3);
    if (r3 == r5) goto label_0x481f44;
    return (g_data_0x890cc0)(arg0, arg1, g_data_0x890cc0, arg3);

label_0x481f44: ;

label_0x481f48: ;
    return v0;

label_0x481ef4: ;
label_0x481f18: ;
    return (DYVal)DYVal();
}

// [0x481f50..0x481fd0] // Refs: AWEAwemeHotSpotTableViewController
DYVal hook_or_fn_0x481f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x4823d4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x481f74;
    goto label_0x481fc8;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(class_getInstanceMethod, r2, @selector(prefersStatusBarHidden), arg2, arg3);
    if (g_data_0x890d10) goto label_0x481f98;
    g_data_0x890d10 = DY_SDK_CALL(objc_getClass, "AWEAwemeHotSpotTableViewController");
    r4 = [DY_SDK_CALL(objc_getClass, "AWEAwemeHotSpotTableViewController") class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, @selector(prefersStatusBarHidden), arg2, arg3);
    if (r3 == r5) goto label_0x481fc4;
    return (g_data_0x890cd0)(arg0, arg1, g_data_0x890cd0, arg3);

label_0x481fc4: ;

label_0x481fc8: ;
    return v0;

label_0x481f74: ;
label_0x481f98: ;
    return (DYVal)DYVal();
}

// [0x481fd0..0x482050] // Refs: AWEFullPageFeedNewContainerViewController
DYVal hook_or_fn_0x481fd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x4823d4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x481ff4;
    goto label_0x482048;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(class_getInstanceMethod, r2, @selector(prefersStatusBarHidden), arg2, arg3);
    if (g_data_0x890d18) goto label_0x482018;
    g_data_0x890d18 = DY_SDK_CALL(objc_getClass, "AWEFullPageFeedNewContainerViewController");
    r4 = [DY_SDK_CALL(objc_getClass, "AWEFullPageFeedNewContainerViewController") class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, @selector(prefersStatusBarHidden), arg2, arg3);
    if (r3 == r5) goto label_0x482044;
    return (g_data_0x890ce0)(arg0, arg1, g_data_0x890ce0, arg3);

label_0x482044: ;

label_0x482048: ;
    return v0;

label_0x481ff4: ;
label_0x482018: ;
    return (DYVal)DYVal();
}

// [0x482050..0x4820d0] // Refs: AFDPureModePageContainerViewController
DYVal hook_or_fn_0x482050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x4823d4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x482074;
    goto label_0x4820c8;
    r2 = [(id)arg0 class];
    r3 = DY_SDK_CALL(class_getInstanceMethod, r2, @selector(prefersStatusBarHidden), arg2, arg3);
    if (g_data_0x890d20) goto label_0x482098;
    g_data_0x890d20 = DY_SDK_CALL(objc_getClass, "AFDPureModePageContainerViewController");
    r4 = [DY_SDK_CALL(objc_getClass, "AFDPureModePageContainerViewController") class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, @selector(prefersStatusBarHidden), arg2, arg3);
    if (r3 == r5) goto label_0x4820c4;
    return (g_data_0x890cf0)(arg0, arg1, g_data_0x890cf0, arg3);

label_0x4820c4: ;

label_0x4820c8: ;
    return v0;

label_0x482074: ;
label_0x482098: ;
    return (DYVal)DYVal();
}

// [0x4820d0..0x482128] // GlobalBlock struct @ 0x74ec30 | Keys: DYInsHideStatusBarOnClean
DYVal __global_block_invoke_0x4820d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsHideStatusBarOnClean", @"仅清屏时隐藏系统状态栏", @"开启后仅在进入视频清屏或直播间清屏模式时自动隐藏顶部系统状态栏，退出清屏立即恢复", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x482128, @"开启后仅在进入视频清屏或直播间清屏模式时自动隐藏顶部系统状态栏，退出清屏立即恢复", arg3);
    return r1;
}

// [0x482128..0x48212c] // GlobalBlock struct @ 0x74ec50
DYVal __global_block_invoke_0x482128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x48212c(arg0, arg1, arg2, arg3);
}

// [0x48212c..0x482160] // Refs: NSThread
DYVal hook_or_fn_0x48212c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x48214c;
    return __global_block_invoke_0x482160(r1, arg1, arg2, arg3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x482160, arg2, arg3);

label_0x48214c: ;
    return (DYVal)DYVal();
}

// [0x482160..0x4822b4] // GlobalBlock struct @ 0x74ebd0 | Refs: UIApplication, UIWindowScene
DYVal __global_block_invoke_0x482160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x482298;

label_0x4821c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4821d4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4821d4: ;
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x482280;
    r7 = [v8[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r8) goto label_0x482274;

label_0x482214: ;
    if ((*v8) == (*v8)) goto label_0x482224;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x482224: ;
    r10 = [v8[0] rootViewController];
    if (!r10) goto label_0x482260;
    r11 = [v8[0] rootViewController];
    r12 = hook_or_fn_0x4822b4(r11, 0);
    if ((0 + 1) < r8) goto label_0x482218;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r13) goto label_0x482214;
    if ((0 + 1) < r3) goto label_0x4821c8;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r14) goto label_0x4821c0;
    if ((*stack_chk_guard) != v8) goto label_0x4822b0;
    return r2;

label_0x4822b0: ;

label_0x4821c8: ;
label_0x482218: ;
label_0x482260: ;
label_0x482274: ;
label_0x482280: ;
label_0x482298: ;
    return (DYVal)DYVal();
}

// [0x4822b4..0x482378]
DYVal hook_or_fn_0x4822b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x482360;
    if (arg1 > 12) goto label_0x482360;
    r1 = [(id)arg0 setNeedsStatusBarAppearanceUpdate];
    r2 = [(id)arg0 childViewControllers];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x482328;

label_0x4822f8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x482308;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4822b4((*v8)[0], (arg1 + 1));
    if ((0 + 1) < r3) goto label_0x4822fc;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4822f8;
    r7 = [(id)arg0 presentedViewController];
    if (!r7) goto label_0x482360;
    r8 = [(id)arg0 presentedViewController];
    r9 = hook_or_fn_0x4822b4(r8, (arg1 + 1), &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x482374;
    return arg0;

label_0x482374: ;

label_0x4822fc: ;
label_0x482308: ;
label_0x482328: ;
label_0x482360: ;
    return (DYVal)DYVal();
}

// [0x482378..0x4823d0] // GlobalBlock struct @ 0x74ebf0 | Keys: DYInsHideStatusBarAlways
DYVal __global_block_invoke_0x482378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsHideStatusBarAlways", @"常驻隐藏系统状态栏", @"在首页、详情页与直播间常驻隐藏顶部系统时间、信号与电量状态栏", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4823d0, @"在首页、详情页与直播间常驻隐藏顶部系统时间、信号与电量状态栏", arg3);
    return r1;
}

// [0x4823d0..0x4823d4] // GlobalBlock struct @ 0x74ec10
DYVal __global_block_invoke_0x4823d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x48212c(arg0, arg1, arg2, arg3);
}

// [0x4823d4..0x482424] // Keys: DYInsHideStatusBarAlways, DYInsHideStatusBarOnClean
DYVal hook_or_fn_0x4823d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DKPrefBool(@"DYInsHideStatusBarAlways", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4823f4;
    goto label_0x48241c;

label_0x4823f4: ;
    r2 = DKPrefBool(@"DYInsHideStatusBarOnClean");
    if (!r2) goto label_0x482418;
    if ((g_data_0x88bec7 & 1)) goto label_0x48241c;
    if ((g_data_0x88bec8 & 1)) goto label_0x48241c;

label_0x482418: ;

label_0x48241c: ;
    return v0;
}

// [0x482824..0x482850]
DYVal hook_or_fn_0x482824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x890d70)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4857e8(r1, arg1, arg2, arg3);
    return hook_or_fn_0x4858b4(arg0, r2, arg2, arg3);
}

// [0x482850..0x48289c]
DYVal hook_or_fn_0x482850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890d78)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x482894;
    r3 = hook_or_fn_0x4857e8(r2, arg1, arg2, arg3);
    return hook_or_fn_0x4858b4(arg0, r3, arg2, arg3);

label_0x482894: ;
    return v0;
}

// [0x48289c..0x4828d8]
DYVal hook_or_fn_0x48289c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890d80)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4857e8(r1, arg1, arg2, arg3);
    if (r2 < 1) goto label_0x4828d0;
    return hook_or_fn_0x486090(arg0, arg1, arg2, arg3);

label_0x4828d0: ;
    return v0;
}

// [0x4828d8..0x482914]
DYVal hook_or_fn_0x4828d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890d88)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4857e8(r1, arg1, arg2, arg3);
    if (r2 < 1) goto label_0x48290c;
    return hook_or_fn_0x486090(arg0, arg1, arg2, arg3);

label_0x48290c: ;
    return v0;
}

// [0x482914..0x482950]
DYVal hook_or_fn_0x482914(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890d90)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4857e8(r1, arg1, arg2, arg3);
    if (r2 < 1) goto label_0x482948;
    return hook_or_fn_0x486090(arg0, arg1, arg2, arg3);

label_0x482948: ;
    return v0;
}

// [0x482950..0x482994]
DYVal hook_or_fn_0x482950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890d98)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4857e8(r1, arg1, arg2, arg3);
    if ((arg2 & 1)) goto label_0x48298c;
    if (r2 < 1) goto label_0x48298c;
    return hook_or_fn_0x4858b4(arg0, r2, arg2, arg3);

label_0x48298c: ;
    return v0;
}

// [0x482994..0x482b10] // Refs: AWEIMMessageBubbleGradientView, NSMutableArray
DYVal hook_or_fn_0x482994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x890da8)(arg0, arg1, v30, arg3);
    r2 = [(id)arg0 contentView];
    r3 = [NSMutableArray arrayWithObject:r2];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x482af8;
    if (0 hi 0x4f) goto label_0x482af8;
    r5 = [(id)r3 firstObject];
    r6 = [(id)r3 removeObjectAtIndex:0];
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBubbleGradientView")) goto label_0x482a50;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, DY_SDK_CALL(NSClassFromString, @"AWEIMMessageBubbleGradientView"), 0, arg3);
    if (!(r7 & 1)) goto label_0x482a50;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, r5, 0x88bf2e, 0, 1);
    r9 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88bf32, 0, 1);
    if (!r9) goto label_0x482a70;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, r5, 0x88bf32, 0, 1);
    r11 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88bf31, 0, 1);
    if (!r11) goto label_0x482a90;
    r12 = hook_or_fn_0x484264(r5, 0x88bf31, 0, 1);
    r13 = [(id)r5 subviews];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r14) goto label_0x482ae8;

label_0x482ab8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x482ac8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r16 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r14) goto label_0x482abc;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r17) goto label_0x482ab8;

label_0x482ae8: ;
    goto label_0x482a08;
    if ((*stack_chk_guard) != v8) goto label_0x482b0c;
    return r3;

label_0x482b0c: ;

label_0x482a08: ;
label_0x482a50: ;
label_0x482a70: ;
label_0x482a90: ;
label_0x482abc: ;
label_0x482ac8: ;
label_0x482af8: ;
    return (DYVal)DYVal();
}

// [0x482b10..0x482d90] // Keys: DYInsChatShareCardGlass, DYInsChatShareCardGlassClear, DYInsChatShareEmojiGlass, DYInsChatShareEmojiGlassClear | Refs: AWEIMCardBelowQuickEmoticonView, AWEIMGeneralAnchorView, AWEIMGestureView, NSMutableArray
DYVal hook_or_fn_0x482b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = (g_data_0x890db0)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x48378c(@"DYInsChatShareCardGlass", @"DYInsChatShareCardGlassClear", v30, arg3);
    r3 = hook_or_fn_0x48378c(@"DYInsChatShareShootGlass", @"DYInsChatShareShootGlassClear", v30, arg3);
    r4 = hook_or_fn_0x48378c(@"DYInsChatShareLocationGlass", @"DYInsChatShareLocationGlassClear", v30, arg3);
    r5 = hook_or_fn_0x48378c(@"DYInsChatShareEmojiGlass", @"DYInsChatShareEmojiGlassClear", v30, arg3);
    if (!r2) goto label_0x482bec;
    r6 = [(id)g_data_0x890d60 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x482be4;

label_0x482b8c: ;
    if ((*v8) == g_data_0x890000) goto label_0x482b9c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x482b9c: ;
    r9 = [(id)arg0 contentView];
    r10 = [v8[0] isDescendantOfView:r9];
    if (!r10) goto label_0x482bcc;
    r11 = hook_or_fn_0x483df4(v8[0], r9);
    if ((0 + 1) < r7) goto label_0x482b90;
    r12 = [(id)r6 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r12) goto label_0x482b8c;

label_0x482bec: ;
    if (r3) goto label_0x482bf8;
    if (r4) goto label_0x482bf8;
    if (!r5) goto label_0x482d78;

label_0x482bf8: ;
    r13 = [(id)arg0 contentView];
    r14 = [NSMutableArray arrayWithObject:r13];
    r15 = [(id)r14 count];
    if (!r15) goto label_0x482d74;
    if (0 hi 59) goto label_0x482d74;
    r16 = [(id)r14 firstObject];
    r17 = [(id)r14 removeObjectAtIndex:0];
    if (!(r3 != 0)) goto label_0x482cc8;
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r4, 0);
    if (!(r18 & 1)) goto label_0x482cc8;
    r19 = hook_or_fn_0x484a54(r16, r4, 0);
    goto label_0x482d0c;

label_0x482cc8: ;
    if (!(r5 != 0)) goto label_0x482ce8;
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r16);
    if (!(r20 & 1)) goto label_0x482ce8;
    r21 = hook_or_fn_0x484d2c(r16);
    goto label_0x482d0c;

label_0x482ce8: ;
    if (!(r4 != 0)) goto label_0x482d0c;
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, DY_SDK_CALL(NSClassFromString, @"AWEIMGestureView"));
    if (!(r22 & 1)) goto label_0x482d0c;
    r23 = hook_or_fn_0x483800(r16, DY_SDK_CALL(NSClassFromString, @"AWEIMGestureView"));
    if (!r23) goto label_0x482d0c;
    r24 = hook_or_fn_0x483b68(r16, DY_SDK_CALL(NSClassFromString, @"AWEIMGestureView"));
    r25 = [(id)r16 subviews];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r26) goto label_0x482d64;

label_0x482d34: ;
    if ((*v8) == (*v8)) goto label_0x482d44;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);

label_0x482d44: ;
    r28 = [(id)r14 addObject:v8[0]];
    if ((0 + 1) < r26) goto label_0x482d38;
    r29 = [(id)r25 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r29) goto label_0x482d34;

label_0x482d64: ;
    goto label_0x482c84;
    if ((*stack_chk_guard) != v8) goto label_0x482d8c;
    return r14;

label_0x482d8c: ;

label_0x482b90: ;
label_0x482bcc: ;
label_0x482be4: ;
label_0x482c84: ;
label_0x482d0c: ;
label_0x482d38: ;
label_0x482d74: ;
label_0x482d78: ;
    return (DYVal)DYVal();
}

// [0x482d90..0x482dd8]
DYVal hook_or_fn_0x482d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x890dc0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x485400(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4855f8(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x483df4(r3, arg1, arg2, arg3);
    return r3;
}

// [0x482dd8..0x482e40]
DYVal hook_or_fn_0x482dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890dc8)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x482e38;
    r3 = hook_or_fn_0x485400(arg0, arg1, arg2, arg3);
    r4 = hook_or_fn_0x4855f8(arg0, arg1, arg2, arg3);
    r5 = hook_or_fn_0x483df4(r4, arg1, arg2, arg3);
    return r4;

label_0x482e38: ;
    return v0;
}

// [0x482e40..0x482e6c]
DYVal hook_or_fn_0x482e40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890dd8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x485190(arg0, arg1, arg2, arg3);
}

// [0x482e6c..0x482eb8]
DYVal hook_or_fn_0x482e6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890de0)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x482eb0;
    return hook_or_fn_0x485190(arg0, arg1, arg2, arg3);

label_0x482eb0: ;
    return v0;
}

// [0x482eb8..0x482f60] // Keys: DYInsDanmakuIconGlass, DYInsDanmakuIconGlassClear | Refs: UIColor
DYVal hook_or_fn_0x482eb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x48378c(@"DYInsDanmakuIconGlass", @"DYInsDanmakuIconGlassClear", arg2, arg3);
    if (!r1) goto label_0x482f20;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf35, arg2, arg3);
    if (!arg2) goto label_0x482f30;
    if (r2) goto label_0x482f30;
    r3 = [UIColor clearColor];
    r4 = [(id)arg2 isEqual:r3];
    if ((r4 & 1)) goto label_0x482f34;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf35, arg2, 1);
    goto label_0x482f34;

label_0x482f20: ;
    return (g_data_0x890de8)(arg0, arg1, arg2);
    goto label_0x482f54;

label_0x482f30: ;

label_0x482f34: ;
    r6 = [UIColor clearColor];
    return (g_data_0x890de8)(arg0, arg1, r6);

label_0x482f54: ;
    return arg2;
}

// [0x482f60..0x482f88]
DYVal hook_or_fn_0x482f60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890df8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x484e78(arg0, arg1, arg2, arg3);
}

// [0x482f88..0x482fd0]
DYVal hook_or_fn_0x482f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890e00)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x482fc8;
    return hook_or_fn_0x484e78(arg0, arg1, arg2, arg3);

label_0x482fc8: ;
    return v0;
}

// [0x482fd0..0x482ff8]
DYVal hook_or_fn_0x482fd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890e08)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x484e78(arg0, arg1, arg2, arg3);
}

// [0x482ff8..0x483020]
DYVal hook_or_fn_0x482ff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890e10)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x484e78(arg0, arg1, arg2, arg3);
}

// [0x483020..0x4830c8] // Keys: DYInsRecommendTipGlass, DYInsRecommendTipGlassClear | Refs: UIColor
DYVal hook_or_fn_0x483020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x48378c(@"DYInsRecommendTipGlass", @"DYInsRecommendTipGlassClear", arg2, arg3);
    if (!r1) goto label_0x483088;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf35, arg2, arg3);
    if (!arg2) goto label_0x483098;
    if (r2) goto label_0x483098;
    r3 = [UIColor clearColor];
    r4 = [(id)arg2 isEqual:r3];
    if ((r4 & 1)) goto label_0x48309c;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf35, arg2, 1);
    goto label_0x48309c;

label_0x483088: ;
    return (g_data_0x890e18)(arg0, arg1, arg2);
    goto label_0x4830bc;

label_0x483098: ;

label_0x48309c: ;
    r6 = [UIColor clearColor];
    return (g_data_0x890e18)(arg0, arg1, r6);

label_0x4830bc: ;
    return arg2;
}

// [0x4830c8..0x4830f0]
DYVal hook_or_fn_0x4830c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890e28)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x484d2c(arg0, arg1, arg2, arg3);
}

// [0x4830f0..0x483138]
DYVal hook_or_fn_0x4830f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890e30)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x483130;
    return hook_or_fn_0x484d2c(arg0, arg1, arg2, arg3);

label_0x483130: ;
    return v0;
}

// [0x483138..0x483160]
DYVal hook_or_fn_0x483138(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890e38)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x484d2c(arg0, arg1, arg2, arg3);
}

// [0x483160..0x483208] // Keys: DYInsChatShareEmojiGlass, DYInsChatShareEmojiGlassClear | Refs: UIColor
DYVal hook_or_fn_0x483160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x48378c(@"DYInsChatShareEmojiGlass", @"DYInsChatShareEmojiGlassClear", arg2, arg3);
    if (!r1) goto label_0x4831c8;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf35, arg2, arg3);
    if (!arg2) goto label_0x4831d8;
    if (r2) goto label_0x4831d8;
    r3 = [UIColor clearColor];
    r4 = [(id)arg2 isEqual:r3];
    if ((r4 & 1)) goto label_0x4831dc;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf35, arg2, 1);
    goto label_0x4831dc;

label_0x4831c8: ;
    return (g_data_0x890e40)(arg0, arg1, arg2);
    goto label_0x4831fc;

label_0x4831d8: ;

label_0x4831dc: ;
    r6 = [UIColor clearColor];
    return (g_data_0x890e40)(arg0, arg1, r6);

label_0x4831fc: ;
    return arg2;
}

// [0x483208..0x483234]
DYVal hook_or_fn_0x483208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890e50)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x484a54(arg0, arg1, arg2, arg3);
}

// [0x483234..0x483280]
DYVal hook_or_fn_0x483234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890e58)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x483278;
    return hook_or_fn_0x484a54(arg0, arg1, arg2, arg3);

label_0x483278: ;
    return v0;
}

// [0x483280..0x483304] // Keys: DYInsChatShareShootGlass, DYInsChatShareShootGlassClear | Refs: UIVisualEffectView
DYVal hook_or_fn_0x483280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x890e60)(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x4832f8;
    if ((g_data_0x88bf38 & 1)) goto label_0x4832f8;
    r1 = [UIVisualEffectView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4832f8;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, arg2, arg3);
    if (arg2 == r3) goto label_0x4832f8;
    r4 = hook_or_fn_0x48378c(@"DYInsChatShareShootGlass", @"DYInsChatShareShootGlassClear", arg2, arg3);
    if (!r4) goto label_0x4832f8;
    r5 = hook_or_fn_0x484a54(arg0, @"DYInsChatShareShootGlassClear", arg2, arg3);

label_0x4832f8: ;
    return arg2;
}

// [0x483304..0x4833ac] // Keys: DYInsChatShareShootGlass, DYInsChatShareShootGlassClear | Refs: UIColor
DYVal hook_or_fn_0x483304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x48378c(@"DYInsChatShareShootGlass", @"DYInsChatShareShootGlassClear", arg2, arg3);
    if (!r1) goto label_0x48336c;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf35, arg2, arg3);
    if (!arg2) goto label_0x48337c;
    if (r2) goto label_0x48337c;
    r3 = [UIColor clearColor];
    r4 = [(id)arg2 isEqual:r3];
    if ((r4 & 1)) goto label_0x483380;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf35, arg2, 1);
    goto label_0x483380;

label_0x48336c: ;
    return (g_data_0x890e68)(arg0, arg1, arg2);
    goto label_0x4833a0;

label_0x48337c: ;

label_0x483380: ;
    r6 = [UIColor clearColor];
    return (g_data_0x890e68)(arg0, arg1, r6);

label_0x4833a0: ;
    return arg2;
}

// [0x4833ac..0x483490] // Keys: DYInsChatShareShootGlass, DYInsChatShareShootGlassClear | Refs: UIColor
DYVal hook_or_fn_0x4833ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x48378c(@"DYInsChatShareShootGlass", @"DYInsChatShareShootGlassClear", arg2, arg3);
    if (!r1) goto label_0x483450;
    r2 = [(id)arg0 superview];
    r3 = [(id)r2 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, @"DYInsChatShareShootGlassClear", arg2, arg3);
    r5 = [(id)r4 isEqualToString:@"AWEIMGeneralAnchorView"];
    if (!r5) goto label_0x483450;
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf37, @"AWEIMGeneralAnchorView", arg3);
    if (!arg2) goto label_0x483460;
    if (r6) goto label_0x483460;
    r7 = [UIColor clearColor];
    r8 = [(id)arg2 isEqual:r7];
    if ((r8 & 1)) goto label_0x483464;
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf37, arg2, 1);
    goto label_0x483464;

label_0x483450: ;
    return (g_data_0x890e78)(arg0, arg1, arg2);
    goto label_0x483484;

label_0x483460: ;

label_0x483464: ;
    r10 = [UIColor clearColor];
    return (g_data_0x890e78)(arg0, arg1, r10);

label_0x483484: ;
    return arg2;
}

// [0x483490..0x48351c] // Keys: DYInsChatShareShootGlass, DYInsChatShareShootGlassClear | Refs: UIColor
DYVal hook_or_fn_0x483490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = (g_data_0x890e80)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x48378c(@"DYInsChatShareShootGlass", @"DYInsChatShareShootGlassClear", arg2, arg3);
    if (!r2) goto label_0x483514;
    r3 = [(id)arg0 superview];
    r4 = [(id)r3 class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4, @"DYInsChatShareShootGlassClear", arg2, arg3);
    r6 = [(id)r5 isEqualToString:@"AWEIMGeneralAnchorView"];
    if (!r6) goto label_0x483514;
    r7 = [UIColor clearColor];
    r8 = [(id)arg0 setBackgroundColor:r7];
    return r7;

label_0x483514: ;
    return v0;
}

// [0x48351c..0x4835e0]
DYVal hook_or_fn_0x48351c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    double d2 = 0.0;
    r1 = (g_data_0x890e90)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x483800(arg0, arg1, arg2, arg3);
    if (!r2) goto label_0x483584;
    r3 = hook_or_fn_0x483b68(arg0, arg1, arg2, arg3);
    r4 = [(id)arg0 superview];
    r5 = [(id)r4 superview];
    if (!r5) goto label_0x48358c;
    goto label_0x4835a0;

label_0x483584: ;
    return v0;

label_0x48358c: ;
    r6 = [(id)r5 superview];
    if (!r6) goto label_0x4835d4;
    r7 = [(id)r6 bounds];
    if (d2 < 100) goto label_0x4835d4;
    r8 = [(id)r6 bounds];
    if (d2 hi 260) goto label_0x4835d4;
    r9 = hook_or_fn_0x483df4(r6);

label_0x4835d4: ;
    return r6;

label_0x4835a0: ;
    return (DYVal)DYVal();
}

// [0x4835e0..0x4836bc]
DYVal hook_or_fn_0x4835e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    double d2 = 0.0;
    r1 = (g_data_0x890e98)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x483660;
    r3 = hook_or_fn_0x483800(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x483660;
    r4 = hook_or_fn_0x483b68(arg0, arg1, arg2, arg3);
    r5 = [(id)arg0 superview];
    r6 = [(id)r5 superview];
    if (!r6) goto label_0x483668;
    goto label_0x48367c;

label_0x483660: ;
    return v0;

label_0x483668: ;
    r7 = [(id)r6 superview];
    if (!r7) goto label_0x4836b0;
    r8 = [(id)r7 bounds];
    if (d2 < 100) goto label_0x4836b0;
    r9 = [(id)r7 bounds];
    if (d2 hi 260) goto label_0x4836b0;
    r10 = hook_or_fn_0x483df4(r7);

label_0x4836b0: ;
    return r7;

label_0x48367c: ;
    return (DYVal)DYVal();
}

// [0x4836bc..0x48378c] // Keys: DYInsChatShareLocationGlass, DYInsChatShareLocationGlassClear | Refs: UIColor
DYVal hook_or_fn_0x4836bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x48378c(@"DYInsChatShareLocationGlass", @"DYInsChatShareLocationGlassClear", arg2, arg3);
    if (!r1) goto label_0x48374c;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf34, arg2, arg3);
    if (!r2) goto label_0x4836f8;
    goto label_0x483704;

label_0x4836f8: ;
    r3 = hook_or_fn_0x483800(arg0);
    if (!r3) goto label_0x48374c;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf35);
    if (!arg2) goto label_0x48375c;
    if (r4) goto label_0x48375c;
    r5 = [UIColor clearColor];
    r6 = [(id)arg2 isEqual:r5];
    if ((r6 & 1)) goto label_0x483760;
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf35, arg2, 1);
    goto label_0x483760;

label_0x48374c: ;
    return (g_data_0x890ea0)(arg0, arg1, arg2);
    goto label_0x483780;

label_0x48375c: ;

label_0x483760: ;
    r8 = [UIColor clearColor];
    return (g_data_0x890ea0)(arg0, arg1, r8);

label_0x483780: ;
    return arg2;

label_0x483704: ;
    return (DYVal)DYVal();
}

// [0x48378c..0x483800] // Refs: NSUserDefaults
DYVal hook_or_fn_0x48378c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x3812a4(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x4837dc;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 boolForKey:arg0];
    if (!r3) goto label_0x4837e4;
    r4 = [(id)r2 boolForKey:arg1];
    goto label_0x4837e8;

label_0x4837dc: ;
    goto label_0x4837ec;

label_0x4837e4: ;
    return 0;

label_0x4837e8: ;
label_0x4837ec: ;
    return (DYVal)DYVal();
}

// [0x483800..0x483b68] // Refs: NSMutableArray, UIImageView, UILabel
DYVal hook_or_fn_0x483800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4838b0;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x4838b4;
    r2 = [(id)arg0 frame];
    if (d1 > 140) goto label_0x4838b4;
    if (d2 > 110) goto label_0x4838b4;
    if (d8 > 260) goto label_0x4838b4;
    r3 = [(id)arg0 class];
    r4 = DY_SDK_CALL(NSStringFromClass, r3, v30, arg2, arg3);
    r5 = [(id)r4 isEqualToString:@"AWEIMGeneralAnchorView"];
    if (!(r5 & 1)) goto label_0x4838d0;

label_0x4838b0: ;
    if ((*stack_chk_guard) != v8) goto label_0x483b64;
    return arg0;

label_0x4838d0: ;
    r6 = [(id)arg0 superview];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7);
    if (d0 <= ((d9 + d10) + -6)) goto label_0x483900;
    goto label_0x483b5c;
    r9 = [(id)r6 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0x100) count:16];
    if (!r10) goto label_0x483b54;

label_0x48393c: ;
    if ((*v8) == (*v8)) goto label_0x48394c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x48394c: ;
    if (v8[0] == arg0) goto label_0x483990;
    r12 = [v8[0] isHidden];
    if ((r12 & 1)) goto label_0x483990;
    r13 = [v8[0] frame];
    if (d1 hi d9) goto label_0x483990;
    r14 = [v8[0] frame];
    if (d3 < 120) goto label_0x483990;
    r15 = [v8[0] frame];
    if (120 ls d10) goto label_0x4839b0;
    if ((0 + 1) < r10) goto label_0x483940;
    r16 = [(id)r9 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0x100) count:16];
    if (r16) goto label_0x48393c;
    goto label_0x483b4c;
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, &local_0x90, (v29 - 0x100));
    r18 = [NSMutableArray array];
    r19 = [(id)arg0 subviews];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (!r20) goto label_0x483a44;

label_0x483a08: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x483a18;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x483a18: ;
    if (v8[0] == r17) goto label_0x483a2c;
    r22 = [(id)r18 addObject:v8[0]];
    if ((0 + 1) < r20) goto label_0x483a0c;
    r23 = [(id)r19 countByEnumeratingWithState:&local_0x50 objects:&local_0x150 count:16];
    if (r23) goto label_0x483a08;
    r24 = [(id)r18 count];
    if (!r24) goto label_0x483b40;
    if (0 hi 23) goto label_0x483b40;
    r25 = [(id)r18 firstObject];
    r26 = [(id)r18 removeObjectAtIndex:0];
    r27 = [(id)r25 class];
    r28 = DY_SDK_CALL(NSStringFromClass, r27, 0, &local_0x150);
    r29 = [UIImageView class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r29, 0, &local_0x150);
    if (!(r30 & 1)) goto label_0x483aa8;
    goto label_0x483ad4;

label_0x483aa8: ;
    r31 = [UILabel class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r31);
    if ((r32 & 1)) goto label_0x483ad0;
    r33 = [(id)r28 containsString:@"Label"];
    if (!r33) goto label_0x483ad4;
    r34 = [(id)r25 subviews];
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (!r35) goto label_0x483b2c;

label_0x483af8: ;
    if ((*v8) == (*1)) goto label_0x483b08;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);

label_0x483b08: ;
    r37 = [(id)r18 addObject:v8[0]];
    if ((0 + 1) < r35) goto label_0x483afc;
    r38 = [(id)r34 countByEnumeratingWithState:&local_0x10 objects:&local_0xd0 count:16];
    if (r38) goto label_0x483af8;

label_0x483b2c: ;
    goto label_0x483a50;

label_0x483b40: ;

label_0x483b4c: ;
    goto label_0x483b58;

label_0x483b54: ;
    goto label_0x4838b4;

label_0x483b64: ;

label_0x4838b4: ;
label_0x483900: ;
label_0x483940: ;
label_0x483990: ;
label_0x4839b0: ;
label_0x483a0c: ;
label_0x483a2c: ;
label_0x483a44: ;
label_0x483a50: ;
label_0x483ad0: ;
label_0x483ad4: ;
label_0x483afc: ;
label_0x483b58: ;
label_0x483b5c: ;
    return (DYVal)DYVal();
}

// [0x483b68..0x483df4] // Keys: DYInsChatShareLocationGlass, DYInsChatShareLocationGlassClear | Refs: NSHashTable, UIVisualEffectView
DYVal hook_or_fn_0x483b68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x483dd8;
    if (g_data_0x890d58) goto label_0x483bb4;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d58 = r1;
    r2 = [(id)g_data_0x890d58 addObject:arg0];
    r3 = hook_or_fn_0x48378c(@"DYInsChatShareLocationGlass", @"DYInsChatShareLocationGlassClear", arg0, arg3);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, arg0, arg3);
    if (!r3) goto label_0x483d28;
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r6) goto label_0x483c48;

label_0x483bfc: ;
    if ((*v8) == (*g_data_0x890d58)) goto label_0x483c0c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    if ((*v8)[0] == r4) goto label_0x483c30;
    r8 = [UIVisualEffectView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if ((r9 & 1)) goto label_0x483c30;
    r10 = hook_or_fn_0x484458((*v8)[0], 1);
    if ((0 + 1) < r6) goto label_0x483c00;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r11) goto label_0x483bfc;
    r12 = [(id)arg0 superview];
    r13 = hook_or_fn_0x484458(r12, 1, &local_0x0, &local_0x88);
    r14 = [(id)arg0 superview];
    r15 = [(id)r14 superview];
    r16 = hook_or_fn_0x484458(r15, 1, &local_0x0, &local_0x88);
    r17 = hook_or_fn_0x4842c4(r14, 1, &local_0x0, &local_0x88);
    r18 = hook_or_fn_0x457224(arg0, 1, &local_0x0, &local_0x88);
    r19 = hook_or_fn_0x484578(arg0, r3, r18, 0);
    r20 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, r18, 0);
    if (!r20) goto label_0x483dd0;
    r21 = [(id)r20 superview];
    if (r21 != arg0) goto label_0x483dcc;
    r22 = [(id)arg0 subviews];
    r23 = [(id)r22 firstObject];
    if (r23 == r20) goto label_0x483dd0;
    r24 = [(id)arg0 sendSubviewToBack:r20];
    goto label_0x483dd0;
    r25 = hook_or_fn_0x484334(arg0, 0x88bf33, r20, 0);
    r26 = [(id)arg0 subviews];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (!r27) goto label_0x483d84;

label_0x483d4c: ;
    if ((*v8) == (*(*v8))) goto label_0x483d5c;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);
    if ((*v8)[0] == r4) goto label_0x483d6c;
    r29 = hook_or_fn_0x484458((*v8)[0], 0);
    if ((0 + 1) < r27) goto label_0x483d50;
    r30 = [(id)r26 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (r30) goto label_0x483d4c;
    r31 = [(id)arg0 superview];
    r32 = hook_or_fn_0x484458(r31, 0, &local_0x40, (v29 - 0xe8));
    r33 = [(id)arg0 superview];
    r34 = [(id)r33 superview];
    r35 = hook_or_fn_0x484458(r34, 0, &local_0x40, (v29 - 0xe8));
    if ((*stack_chk_guard) != (*v8)) goto label_0x483df0;
    return arg0;

label_0x483df0: ;

label_0x483bb4: ;
label_0x483c00: ;
label_0x483c0c: ;
label_0x483c30: ;
label_0x483c48: ;
label_0x483d28: ;
label_0x483d50: ;
label_0x483d5c: ;
label_0x483d6c: ;
label_0x483d84: ;
label_0x483dcc: ;
label_0x483dd0: ;
label_0x483dd8: ;
    return (DYVal)DYVal();
}

// [0x483df4..0x484264] // Keys: DYInsChatShareCardGlass, DYInsChatShareCardGlassClear | Refs: NSHashTable, NSNumber, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x483df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x30;
    DYVal v0, v2, v3, v30, v9;
    double d0 = 0.0, d2 = 0.0;
    if (!arg0) goto label_0x483ea0;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x483ea0;
    if (g_data_0x890d60) goto label_0x483e58;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d60 = r2;
    r3 = [(id)g_data_0x890d60 addObject:arg0];
    r4 = hook_or_fn_0x48378c(@"DYInsChatShareCardGlass", @"DYInsChatShareCardGlassClear", arg0, arg3);
    if (!r4) goto label_0x483e98;
    r5 = [(id)arg0 isHidden];
    if ((r5 & 1)) goto label_0x483e98;
    r6 = [(id)arg0 alpha];
    if (d0 > 0.01) goto label_0x483e98;
    r7 = [(id)arg0 bounds];
    if (d2 <= 80) goto label_0x483eb8;

label_0x483e98: ;
    r8 = hook_or_fn_0x484264(arg0);
    return v30;
    r9 = hook_or_fn_0x457224(arg0);
    r10 = hook_or_fn_0x4842c4(r9);
    if (d0 <= 4) goto label_0x483f14;
    r11 = [(id)arg0 layer];
    r12 = [(id)r11 cornerRadius];
    if (d0 < 4) goto label_0x483f10;
    r13 = [(id)arg0 layer];
    r14 = [(id)r13 cornerRadius];

label_0x483f14: ;
    r15 = [(id)arg0 superview];
    r16 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf31);
    if (r16) goto label_0x483f68;
    r17 = [[UIVisualEffectView alloc] initWithEffect:0];
    r18 = [(id)r17 setUserInteractionEnabled:0];
    r19 = [(id)r17 setClipsToBounds:1];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf31, r17, 1);

label_0x483f68: ;
    r21 = [(id)r17 superview];
    if (r21 == r15) goto label_0x483f90;
    r22 = [(id)r15 insertSubview:r17 belowSubview:arg0];

label_0x483f90: ;
    r23 = [(id)arg0 layer];
    r24 = [(id)r23 zPosition];
    r25 = [(id)r17 layer];
    r26 = [(id)r25 setZPosition:v2];
    r27 = [(id)r17 setTransform:&local_0x30];
    r28 = [(id)r17 bounds];
    r29 = [(id)r17 setBounds:&local_0x30];
    r30 = [(id)arg0 center];
    r31 = [(id)r17 setCenter:&local_0x30];
    r32 = [(id)arg0 transform];
    r33 = [(id)r17 setTransform:&local_0x30];
    r34 = [(id)r17 layer];
    r35 = [(id)r34 setCornerRadius:0.0];
    r36 = [(id)r17 layer];
    r37 = [(id)r36 setCornerCurve:(*kCACornerCurveContinuous)];
    r38 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf30, (*kCACornerCurveContinuous));
    r39 = [(id)r17 window];
    if (!r39) goto label_0x484254;
    if (!r38) goto label_0x4840bc;
    r40 = [(id)r38 integerValue];
    if (r40 == (100 + v9)) goto label_0x4840f0;

label_0x4840c0: ;
    r41 = hook_or_fn_0x492394(r17, (r4 == 1), r9);
    r42 = [(id)r17 effect];
    if (!r42) goto label_0x484110;
    goto label_0x484118;

label_0x4840f0: ;
    r43 = [(id)r17 effect];
    if (!r43) goto label_0x4840c0;
    goto label_0x484254;

label_0x484110: ;
    r44 = hook_or_fn_0x45a5f0();
    if ((r44 & 1)) goto label_0x484144;

label_0x484118: ;
    r45 = [NSNumber numberWithInteger:(100 + v9)];
    r46 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf30, r45, 1);

label_0x484144: ;
    r47 = [(id)r17 layer];
    r48 = [(id)r47 setBorderWidth:0.85];
    if (!r9) goto label_0x4841d4;
    r49 = [UIColor colorWithWhite:v2 alpha:v3];
    r50 = [(id)r49 CGColor];
    r51 = [(id)r17 layer];
    r52 = [(id)r51 setBorderColor:r50];
    goto label_0x484224;

label_0x4841d4: ;
    r53 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r54 = [(id)r53 CGColor];
    r55 = [(id)r17 layer];
    r56 = [(id)r55 setBorderColor:r54];

label_0x484224: ;
    r57 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r58 = [(id)r17 contentView];
    r59 = [(id)r58 setBackgroundColor:r57];
    goto label_0x483ea0;

label_0x483e58: ;
label_0x483ea0: ;
label_0x483eb8: ;
label_0x483f10: ;
label_0x4840bc: ;
label_0x484254: ;
    return (DYVal)DYVal();
}

// [0x484264..0x4842c4]
DYVal hook_or_fn_0x484264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4842b8;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf31, arg2, arg3);
    if (!r1) goto label_0x4842b4;
    r2 = [(id)r1 removeFromSuperview];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf31, 0, 1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf30, 0, 1);

label_0x4842b8: ;
    return arg0;

label_0x4842b4: ;
    return (DYVal)DYVal();
}

// [0x4842c4..0x484334] // Keys: DYInsChatShareCardRadius | Refs: NSUserDefaults
DYVal hook_or_fn_0x4842c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x484328;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 objectForKey:@"DYInsChatShareCardRadius"];
    if (!r3) goto label_0x484318;
    r4 = [(id)r3 doubleValue];

label_0x484318: ;

label_0x484328: ;
    return v0;
}

// [0x484334..0x484458] // Refs: NSNull
DYVal hook_or_fn_0x484334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0;
    if (!arg0) goto label_0x48444c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, arg2, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf34, arg2, arg3);
    r3 = [(id)r2 boolValue];
    if ((r3 & 1)) goto label_0x48438c;
    if (!r1) goto label_0x484448;

label_0x48438c: ;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf34, 0, 1);
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf32, 0, 1);
    if (!r1) goto label_0x4843b4;
    r6 = [(id)r1 removeFromSuperview];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf33, 0, 1);
    r8 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf35, 0, 1);
    if (!r8) goto label_0x4843f8;
    r9 = [NSNull null];
    r10 = [(id)arg0 setBackgroundColor:((r8 == r9) ? 0 : r8)];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf35, 0, 1);

label_0x4843f8: ;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf36);
    if (!r12) goto label_0x484440;
    r13 = [(id)r12 doubleValue];
    r14 = [(id)arg0 layer];
    r15 = [(id)r14 setCornerRadius:d0];
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf36, 0, 1);

label_0x48444c: ;
    return arg0;

label_0x4843b4: ;
label_0x484440: ;
label_0x484448: ;
    return (DYVal)DYVal();
}

// [0x484458..0x484578] // Refs: NSNull, UIColor
DYVal hook_or_fn_0x484458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    if (!arg0) goto label_0x48456c;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf37, arg2, arg3);
    if (!arg1) goto label_0x484540;
    if (r1) goto label_0x4844d8;
    r2 = [(id)arg0 backgroundColor];
    if (r2) goto label_0x4844c4;
    r3 = [NSNull null];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf37, r3, 1);
    if (r2) goto label_0x4844d4;

label_0x4844d8: ;
    r5 = [(id)arg0 backgroundColor];
    if (!r5) goto label_0x48456c;
    r6 = [(id)arg0 backgroundColor];
    r7 = [UIColor clearColor];
    r8 = [(id)r6 isEqual:r7];
    if ((r8 & 1)) goto label_0x48456c;
    r9 = [UIColor clearColor];
    r10 = [(id)arg0 setBackgroundColor:r9];
    goto label_0x484568;

label_0x484540: ;
    if (!r9) goto label_0x484568;
    r11 = [NSNull null];
    r12 = [(id)arg0 setBackgroundColor:((r9 == r11) ? 0 : r9)];
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf37, 0, 1);

label_0x48456c: ;
    return arg0;

label_0x4844c4: ;
label_0x4844d4: ;
label_0x484568: ;
    return (DYVal)DYVal();
}

// [0x484578..0x484a54] // Refs: NSNull, NSNumber, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x484578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal v0, v2, v3, v4, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x484a3c;
    r2 = [(id)arg0 alpha];
    if (d0 > 0.01) goto label_0x484a3c;
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, arg1, arg2, arg3);
    if (d0 > 12) goto label_0x484a3c;
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, arg1, arg2, arg3);
    if (d0 > 12) goto label_0x484a3c;
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf34, kCFBooleanTrue, 1);
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf35, kCFBooleanTrue, 1);
    if (r7) goto label_0x48464c;
    r8 = [(id)arg0 backgroundColor];
    if (r8) goto label_0x484638;
    r9 = [NSNull null];
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf35, r9, 1);
    if (r8) goto label_0x484648;

label_0x48464c: ;
    r11 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf36);
    if (r11) goto label_0x4846b0;
    r12 = [(id)arg0 layer];
    r13 = [(id)r12 cornerRadius];
    r14 = [NSNumber numberWithDouble:d0];
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf36, r14, 1);

label_0x4846b0: ;
    r16 = [(id)arg0 backgroundColor];
    if (!r16) goto label_0x484720;
    r17 = [(id)arg0 backgroundColor];
    r18 = [UIColor clearColor];
    r19 = [(id)r17 isEqual:r18];
    if ((r19 & 1)) goto label_0x484720;
    r20 = [UIColor clearColor];
    r21 = [(id)arg0 setBackgroundColor:r20];

label_0x484720: ;
    if (!arg3) goto label_0x48473c;
    r22 = DY_SDK_CALL(CGRectGetWidth);
    r23 = DY_SDK_CALL(CGRectGetHeight, r22);

label_0x48473c: ;
    r24 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33);
    r25 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf32);
    if (!r24) goto label_0x4847d4;
    r26 = [(id)r24 superview];
    if (r26 != arg0) goto label_0x4847f0;
    r27 = [(id)arg0 subviews];
    r28 = [(id)r27 firstObject];
    if (r28 == r24) goto label_0x4847f8;
    r29 = [(id)arg0 sendSubviewToBack:r24];
    goto label_0x4847f8;
    r30 = [[UIVisualEffectView alloc] initWithEffect:0];
    r31 = [(id)r30 setUserInteractionEnabled:0];
    r32 = [(id)r30 setClipsToBounds:1];
    r33 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf33, r30, 1);
    r34 = [(id)arg0 insertSubview:r30 atIndex:0];
    r35 = [(id)r30 frame];
    r36 = DY_SDK_CALL(CGRectEqualToRect, r35, 0x88bf33, r30, 0);
    r37 = [(id)r30 setFrame:CGRectMake(d0, d1, d2, d3)];
    r38 = [(id)r30 layer];
    r39 = [(id)r38 setCornerRadius:d0];
    r40 = [(id)r30 layer];
    r41 = [(id)r40 setCornerCurve:(*kCACornerCurveContinuous)];
    r42 = [(id)r30 layer];
    r43 = [(id)r42 setMaskedCorners:v4];
    r44 = [(id)r30 window];
    if (!r44) goto label_0x484a34;
    if (!r25) goto label_0x4848c0;
    r45 = [(id)r25 integerValue];
    if (!((r45 == (100 + v9)) & 1)) goto label_0x4848c0;
    r46 = [(id)r30 effect];
    if (!r46) goto label_0x4848c4;
    goto label_0x484a34;

label_0x4848c4: ;
    r47 = hook_or_fn_0x492394(r30, (arg1 == 1), arg2);
    r48 = [(id)r30 effect];
    if (!r48) goto label_0x4848fc;
    goto label_0x48490c;

label_0x4848fc: ;
    r49 = hook_or_fn_0x45a5f0();
    if ((r49 & 1)) goto label_0x484934;

label_0x48490c: ;
    r50 = [v8[0xba0] numberWithInteger:(100 + v9)];
    r51 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf32, r50, 1);

label_0x484934: ;
    r52 = [(id)r30 layer];
    r53 = [(id)r52 setBorderWidth:0.65];
    if (!arg2) goto label_0x4849c0;
    r54 = [UIColor colorWithWhite:v2 alpha:v3];
    r55 = [(id)r54 CGColor];
    r56 = [(id)r30 layer];
    r57 = [(id)r56 setBorderColor:r55];
    goto label_0x484a0c;

label_0x4849c0: ;
    r58 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r59 = [(id)r58 CGColor];
    r60 = [(id)r30 layer];
    r61 = [(id)r60 setBorderColor:r59];

label_0x484a0c: ;
    r62 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r63 = [(id)r30 contentView];
    r64 = [(id)r63 setBackgroundColor:r62];

label_0x484a3c: ;
    return arg0;

label_0x484638: ;
label_0x484648: ;
label_0x4847d4: ;
label_0x4847f0: ;
label_0x4847f8: ;
label_0x4848c0: ;
label_0x484a34: ;
    return (DYVal)DYVal();
}

// [0x484a54..0x484d2c] // Keys: DYInsChatShareShootGlass, DYInsChatShareShootGlassClear | Refs: NSHashTable, UIVisualEffectView
DYVal hook_or_fn_0x484a54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x484d10;
    if ((g_data_0x88bf38 & 1)) goto label_0x484d10;
    g_data_0x88bf38 = 1;
    if (g_data_0x890d50) goto label_0x484ab4;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d50 = r1;
    r2 = [(id)g_data_0x890d50 addObject:arg0];
    r3 = hook_or_fn_0x48378c(@"DYInsChatShareShootGlass", @"DYInsChatShareShootGlassClear", arg0, arg3);
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, arg0, arg3);
    if (!r3) goto label_0x484c00;
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(anchorView), arg0, arg3);
    if (!(r5 & 1)) goto label_0x484b1c;
    r6 = [(id)arg0 anchorView];
    if (!r6) goto label_0x484b1c;
    r7 = [(id)arg0 anchorView];
    r8 = hook_or_fn_0x484458(r7, 1, arg0, arg3);
    r9 = [(id)arg0 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r10) goto label_0x484b88;

label_0x484b40: ;
    if ((*v8) == @selector(updateSubviewsAfterLayout)) goto label_0x484b50;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    if ((*v8)[0] == r4) goto label_0x484b74;
    r12 = [UIVisualEffectView class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r12);
    if ((r13 & 1)) goto label_0x484b74;
    r14 = hook_or_fn_0x484458((*v8)[0], 1);
    if ((0 + 1) < r10) goto label_0x484b44;
    r15 = [(id)r9 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r15) goto label_0x484b40;
    r16 = [(id)arg0 superview];
    r17 = hook_or_fn_0x484458(r16, 1, &local_0x0, &local_0x80);
    r18 = hook_or_fn_0x4842c4(r16, 1, &local_0x0, &local_0x80);
    r19 = hook_or_fn_0x457224(arg0, 1, &local_0x0, &local_0x80);
    r20 = hook_or_fn_0x484578(arg0, r3, r19, 0);
    r21 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, r19, 0);
    if (!r21) goto label_0x484d04;
    r22 = [(id)r21 superview];
    if (r22 == arg0) goto label_0x484cc8;
    goto label_0x484d04;
    r23 = hook_or_fn_0x484334(arg0, 0x88bf33, r19, 0);
    r24 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(anchorView), r19, 0);
    if (!(r24 & 1)) goto label_0x484c48;
    r25 = [(id)arg0 anchorView];
    if (!r25) goto label_0x484c48;
    r26 = [(id)arg0 anchorView];
    r27 = hook_or_fn_0x484334(r26, @selector(anchorView), r19, 0);
    r28 = [(id)arg0 subviews];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (!r29) goto label_0x484ca0;

label_0x484c68: ;
    if ((*v8) == @selector(updateSubviewsAfterLayout)) goto label_0x484c78;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);
    if ((*v8)[0] == r4) goto label_0x484c88;
    r31 = hook_or_fn_0x484458((*v8)[0], 0);
    if ((0 + 1) < r29) goto label_0x484c6c;
    r32 = [(id)r28 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xf0) count:16];
    if (r32) goto label_0x484c68;
    r33 = [(id)arg0 superview];
    r34 = hook_or_fn_0x484458(r33, 0, &local_0x40, (v29 - 0xf0));
    g_data_0x88bf38 = 0;
    goto label_0x484d0c;

label_0x484cc8: ;
    r35 = [(id)arg0 subviews];
    r36 = [(id)r35 firstObject];
    if (r36 == r33) goto label_0x484d04;
    r37 = [(id)arg0 sendSubviewToBack:r33];

label_0x484d04: ;
    g_data_0x88bf38 = 0;
    if ((*stack_chk_guard) != v8) goto label_0x484d28;
    return arg0;

label_0x484d28: ;

label_0x484ab4: ;
label_0x484b1c: ;
label_0x484b44: ;
label_0x484b50: ;
label_0x484b74: ;
label_0x484b88: ;
label_0x484c00: ;
label_0x484c48: ;
label_0x484c6c: ;
label_0x484c78: ;
label_0x484c88: ;
label_0x484ca0: ;
label_0x484d0c: ;
label_0x484d10: ;
    return (DYVal)DYVal();
}

// [0x484d2c..0x484e78] // Keys: DYInsChatShareEmojiGlass, DYInsChatShareEmojiGlassClear, DYInsChatShareEmojiRadius | Refs: NSHashTable, NSUserDefaults
DYVal hook_or_fn_0x484d2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    double d0 = 0.0;
    if (!arg0) goto label_0x484e6c;
    if (g_data_0x890d48) goto label_0x484d74;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d48 = r1;
    r2 = [(id)g_data_0x890d48 addObject:arg0];
    r3 = hook_or_fn_0x48378c(@"DYInsChatShareEmojiGlass", @"DYInsChatShareEmojiGlassClear", arg0, arg3);
    if (!r3) goto label_0x484ddc;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 objectForKey:@"DYInsChatShareEmojiRadius"];
    if (!r5) goto label_0x484de4;
    r6 = [(id)r4 integerForKey:@"DYInsChatShareEmojiRadius"];
    if (r6 <= 0) goto label_0x484dec;
    goto label_0x484e28;
    r7 = hook_or_fn_0x484334(arg0, @"DYInsChatShareEmojiGlassClear", @"DYInsChatShareEmojiRadius", arg3);
    goto label_0x484e6c;

label_0x484de4: ;
    goto label_0x484e28;
    r8 = [(id)arg0 layer];
    r9 = [(id)r8 cornerRadius];
    if (d0 < 4) goto label_0x484e28;
    r10 = [(id)arg0 layer];
    r11 = [(id)r10 cornerRadius];
    r12 = [(id)arg0 bounds];
    r13 = DY_SDK_CALL(CGRectGetWidth, r12);
    r14 = [(id)arg0 bounds];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14);
    r16 = hook_or_fn_0x457224(arg0);
    r17 = hook_or_fn_0x484578(arg0, r3, r16, 0);

label_0x484e6c: ;
    return arg0;

label_0x484d74: ;
label_0x484ddc: ;
label_0x484dec: ;
label_0x484e28: ;
    return (DYVal)DYVal();
}

// [0x484e78..0x485190] // Keys: DYInsRecommendTipGlass, DYInsRecommendTipGlassClear | Refs: NSHashTable, NSNumber
DYVal hook_or_fn_0x484e78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    if (!arg0) goto label_0x485184;
    if (g_data_0x890d40) goto label_0x484ec0;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d40 = r1;
    r2 = [(id)g_data_0x890d40 addObject:arg0];
    r3 = hook_or_fn_0x48378c(@"DYInsRecommendTipGlass", @"DYInsRecommendTipGlassClear", arg0, arg3);
    if (!r3) goto label_0x485068;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(backgroundView), arg0, arg3);
    if (!(r4 & 1)) goto label_0x484f94;
    r5 = [(id)arg0 backgroundView];
    if (!r5) goto label_0x484f94;
    r6 = [(id)arg0 backgroundView];
    r7 = DY_SDK_CALL(objc_getAssociatedObject, r6, 0x88bf34, arg0, arg3);
    if (r7) goto label_0x484f7c;
    r8 = [(id)arg0 backgroundView];
    r9 = [(id)arg0 backgroundView];
    r10 = [(id)r9 isHidden];
    r11 = [NSNumber numberWithBool:r10];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, r8, 0x88bf34, r11, 1);

label_0x484f7c: ;
    r13 = [(id)arg0 backgroundView];
    r14 = [(id)r13 setHidden:1];

label_0x484f94: ;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(backgroundImageView));
    if (!(r15 & 1)) goto label_0x485054;
    r16 = [(id)arg0 backgroundImageView];
    if (!r16) goto label_0x485054;
    r17 = [(id)arg0 backgroundImageView];
    r18 = DY_SDK_CALL(objc_getAssociatedObject, r17, 0x88bf34);
    if (r18) goto label_0x48503c;
    r19 = [(id)arg0 backgroundImageView];
    r20 = [(id)arg0 backgroundImageView];
    r21 = [(id)r20 isHidden];
    r22 = [NSNumber numberWithBool:r21];
    r23 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88bf34, r22, 1);

label_0x48503c: ;
    r24 = [(id)arg0 backgroundImageView];
    r25 = [(id)r24 setHidden:1];

label_0x485054: ;
    r26 = hook_or_fn_0x484578(arg0, r3, 1, 1);
    goto label_0x485184;
    r27 = hook_or_fn_0x484334(arg0, r3, 1, 1);
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(backgroundView), 1, 1);
    if (!(r28 & 1)) goto label_0x4850f8;
    r29 = [(id)arg0 backgroundView];
    if (!r29) goto label_0x4850f8;
    r30 = [(id)arg0 backgroundView];
    r31 = DY_SDK_CALL(objc_getAssociatedObject, r30, 0x88bf34, 1, 1);
    if (!r31) goto label_0x4850f4;
    r32 = [(id)r31 boolValue];
    r33 = [(id)arg0 backgroundView];
    r34 = [(id)r33 setHidden:r32];
    r35 = [(id)arg0 backgroundView];
    r36 = DY_SDK_CALL(objc_setAssociatedObject, r35, 0x88bf34, 0, 1);

label_0x4850f8: ;
    r37 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(backgroundImageView));
    if (!(r37 & 1)) goto label_0x485184;
    r38 = [(id)arg0 backgroundImageView];
    if (!r38) goto label_0x485184;
    r39 = [(id)arg0 backgroundImageView];
    r40 = DY_SDK_CALL(objc_getAssociatedObject, r39, 0x88bf34);
    if (!r40) goto label_0x485180;
    r41 = [(id)r40 boolValue];
    r42 = [(id)arg0 backgroundImageView];
    r43 = [(id)r42 setHidden:r41];
    r44 = [(id)arg0 backgroundImageView];
    r45 = DY_SDK_CALL(objc_setAssociatedObject, r44, 0x88bf34, 0, 1);

label_0x485184: ;
    return arg0;

label_0x484ec0: ;
label_0x485068: ;
label_0x4850f4: ;
label_0x485180: ;
    return (DYVal)DYVal();
}

// [0x485190..0x485400] // Keys: DYInsDanmakuIconGlass, DYInsDanmakuIconGlassClear | Refs: NSHashTable, UIColor, UIVisualEffectView
DYVal hook_or_fn_0x485190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x4853e4;
    if (g_data_0x890d38) goto label_0x4851dc;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d38 = r1;
    r2 = [(id)g_data_0x890d38 addObject:arg0];
    r3 = hook_or_fn_0x48378c(@"DYInsDanmakuIconGlass", @"DYInsDanmakuIconGlassClear", arg0, arg3);
    if (!r3) goto label_0x485348;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf33, arg0, arg3);
    r5 = [(id)arg0 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r6) goto label_0x485284;

label_0x485234: ;
    if ((*v8) == (*g_data_0x890d38)) goto label_0x485244;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [UIVisualEffectView class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r8);
    if (!(r9 & 1)) goto label_0x485270;
    if ((*v8)[0] == r4) goto label_0x485270;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf34, kCFBooleanTrue, 1);
    r11 = [(*v8)[0] setHidden:1];
    if ((0 + 1) < r6) goto label_0x485238;
    r12 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r12) goto label_0x485234;
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(danmakuInputButton), &local_0x10, &local_0x90);
    if (!(r13 & 1)) goto label_0x4852e0;
    r14 = [(id)arg0 danmakuInputButton];
    if (!r14) goto label_0x4852e0;
    r15 = [UIColor clearColor];
    r16 = [(id)arg0 danmakuInputButton];
    r17 = [(id)r16 setBackgroundColor:r15];

label_0x4852e0: ;
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(inputGuideButton));
    if (!(r18 & 1)) goto label_0x485334;
    r19 = [(id)arg0 inputGuideButton];
    if (!r19) goto label_0x485334;
    r20 = [UIColor clearColor];
    r21 = [(id)arg0 inputGuideButton];
    r22 = [(id)r21 setBackgroundColor:r20];
    r23 = hook_or_fn_0x484578(arg0, r3, 1, 1);
    goto label_0x4853e0;
    r24 = hook_or_fn_0x484334(arg0, r3, 1, 1);
    r25 = [(id)arg0 subviews];
    r26 = [(id)r25 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r26) goto label_0x4853e0;

label_0x485380: ;
    if ((*v8) == @selector(handleSegmentViewLayout:)) goto label_0x485390;
    r27 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r28 = [UIVisualEffectView class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r28);
    if (!(r29 & 1)) goto label_0x4853c8;
    r30 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bf34);
    if (!r30) goto label_0x4853c8;
    r31 = [(*v8)[0] setHidden:0];
    r32 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf34, 0, 1);
    if ((0 + 1) < r26) goto label_0x485384;
    r33 = [(id)r25 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r33) goto label_0x485380;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4853fc;
    return arg0;

label_0x4853fc: ;

label_0x4851dc: ;
label_0x485238: ;
label_0x485244: ;
label_0x485270: ;
label_0x485284: ;
label_0x485334: ;
label_0x485348: ;
label_0x485384: ;
label_0x485390: ;
label_0x4853c8: ;
label_0x4853e0: ;
label_0x4853e4: ;
    return (DYVal)DYVal();
}

// [0x485400..0x4855f8] // Refs: NSHashTable
DYVal hook_or_fn_0x485400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4855e0;
    if (g_data_0x890d30) goto label_0x485448;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d30 = r1;
    r2 = [(id)g_data_0x890d30 addObject:arg0];
    r3 = hook_or_fn_0x4842c4(r2, v30, arg0, arg3);
    r4 = hook_or_fn_0x4856f4(arg0, v30, arg0, arg3);
    r5 = [(id)arg0 superview];
    if (!r5) goto label_0x4854dc;
    r6 = [(id)r5 class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6, v30, arg0, arg3);
    r8 = [(id)r7 containsString:@"AWEIMFeedContentView"];
    if (!r8) goto label_0x4854dc;
    r9 = hook_or_fn_0x4856f4(r5, v30, @"AWEIMFeedContentView", arg3);
    r10 = [(id)r5 superview];
    if (!r10) goto label_0x4854d8;
    r11 = [(id)r10 clipsToBounds];
    if ((r11 & 1)) goto label_0x4854d0;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, r10, 0x88bf2f, @"AWEIMFeedContentView", arg3);
    if (!r12) goto label_0x4854d8;
    r13 = hook_or_fn_0x4856f4(r10, 0x88bf2f, @"AWEIMFeedContentView", arg3);
    r14 = [(id)arg0 bounds];
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, 0x88bf2f, @"AWEIMFeedContentView", arg3);
    r16 = [(id)arg0 bounds];
    r17 = DY_SDK_CALL(CGRectGetHeight, r16, 0x88bf2f, @"AWEIMFeedContentView", arg3);
    if (d9 <= 20) goto label_0x4855dc;
    r18 = [(id)arg0 subviews];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r19) goto label_0x4855d4;

label_0x485554: ;
    if ((*v8) == (*g_data_0x890d30)) goto label_0x485564;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(*v8)[0] class];
    r22 = DY_SDK_CALL(NSStringFromClass, r21);
    r23 = [(id)r22 containsString:@"RefreshImageView"];
    if ((r23 & 1)) goto label_0x485594;
    r24 = [(id)r22 containsString:@"ImageView"];
    if ((r24 & 1)) goto label_0x485594;
    r25 = [(id)r22 containsString:@"Cover"];
    if (!r25) goto label_0x4855bc;
    r26 = [(*v8)[0] frame];
    r27 = DY_SDK_CALL(CGRectGetWidth, r26, @"Cover");
    if (d0 < d9) goto label_0x4855bc;
    r28 = [(*v8)[0] frame];
    r29 = DY_SDK_CALL(CGRectGetHeight, r28, @"Cover");
    if (d0 < d10) goto label_0x4855bc;
    r30 = hook_or_fn_0x4856f4((*v8)[0], @"Cover");
    if ((0 + 1) < r19) goto label_0x485558;
    r31 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r31) goto label_0x485554;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4855f4;
    return arg0;

label_0x4855f4: ;

label_0x485448: ;
label_0x4854d0: ;
label_0x4854d8: ;
label_0x4854dc: ;
label_0x485558: ;
label_0x485564: ;
label_0x485594: ;
label_0x4855bc: ;
label_0x4855d4: ;
label_0x4855dc: ;
label_0x4855e0: ;
    return (DYVal)DYVal();
}

// [0x4855f8..0x4856f4]
DYVal hook_or_fn_0x4855f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    double d2 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x485680;
    r2 = [(id)r1 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2, v30, arg2, arg3);
    r4 = [(id)r3 containsString:@"AWEIMFeedContentView"];
    if (!r4) goto label_0x485680;
    r5 = [(id)r1 superview];
    if (!r5) goto label_0x4856c0;
    r6 = [(id)r1 superview];
    r7 = [(id)r6 bounds];
    if (d2 >= 100) goto label_0x48568c;
    goto label_0x4856c0;
    goto label_0x4856c8;

label_0x48568c: ;
    r8 = [(id)r1 superview];
    r9 = [(id)r8 bounds];
    if (d8 ls 260) goto label_0x4856dc;
    return r1;

label_0x4856dc: ;
    r10 = [(id)r1 superview];
    goto label_0x4856c8;

label_0x485680: ;
label_0x4856c0: ;
label_0x4856c8: ;
    return (DYVal)DYVal();
}

// [0x4856f4..0x4857e8] // Refs: NSNumber
DYVal hook_or_fn_0x4856f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x4857dc;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf2f, arg2, arg3);
    if (d8 <= 0.5) goto label_0x4857b0;
    if (r1) goto label_0x485774;
    r2 = [(id)arg0 layer];
    r3 = [(id)r2 cornerRadius];
    r4 = [NSNumber numberWithDouble:0.5];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2f, r4, 1);
    r6 = [(id)arg0 setClipsToBounds:1];
    r7 = [(id)arg0 layer];
    r8 = [(id)r7 setCornerRadius:0.5];
    r9 = [(id)arg0 layer];
    r10 = [(id)r9 setCornerCurve:(*kCACornerCurveContinuous)];
    goto label_0x4857d8;

label_0x4857b0: ;
    if (!r1) goto label_0x4857d8;
    r11 = [(id)r1 doubleValue];
    r12 = [(id)arg0 layer];
    r13 = [(id)r12 setCornerRadius:d0];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2f, 0, 1);

label_0x4857dc: ;
    return arg0;

label_0x485774: ;
label_0x4857d8: ;
    return (DYVal)DYVal();
}

// [0x4857e8..0x4858b4] // Keys: DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear | Refs: NSUserDefaults
DYVal hook_or_fn_0x4857e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x485878;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 objectForKey:@"DYInsChatLiquidBubble"];
    if (!r3) goto label_0x485880;
    r4 = [(id)r2 boolForKey:@"DYInsChatLiquidBubble"];
    if (!r4) goto label_0x485880;
    r5 = [(id)r2 objectForKey:@"DYInsChatLiquidBubbleClear"];
    if (!r5) goto label_0x485898;
    r6 = [(id)r2 boolForKey:@"DYInsChatLiquidBubbleClear"];
    goto label_0x485884;

label_0x485878: ;
    goto label_0x48588c;

label_0x485880: ;

label_0x48588c: ;
    return 0;

label_0x485898: ;
    r7 = [(id)r2 integerForKey:@"DYInsChatLiquidBubble"];
    goto label_0x485884;

label_0x485884: ;
    return (DYVal)DYVal();
}

// [0x4858b4..0x486090] // Refs: NSHashTable, NSMutableArray, NSNumber, UIColor
DYVal hook_or_fn_0x4858b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!arg0) goto label_0x485b1c;
    if (g_data_0x890d28) goto label_0x485900;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890d28 = r1;
    r2 = [(id)g_data_0x890d28 addObject:arg0];
    if (arg1 <= 0) goto label_0x485a34;
    r3 = [(id)arg0 isHidden];
    if ((r3 & 1)) goto label_0x485b1c;
    r4 = [(id)arg0 alpha];
    if (d0 > 0.01) goto label_0x485b1c;
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, arg1, arg0, arg3);
    if (d0 > 16) goto label_0x485b1c;
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, arg1, arg0, arg3);
    if (d0 > 16) goto label_0x485b1c;
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2b, kCFBooleanTrue, 1);
    r9 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf2c, kCFBooleanTrue, 1);
    if (r9) goto label_0x4859c4;
    r10 = [(id)arg0 backgroundColor];
    if (r10) goto label_0x4859ac;
    r11 = [UIColor clearColor];

label_0x4859ac: ;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2c, r11, 1);
    if (r10) goto label_0x4859c0;

label_0x4859c4: ;
    r13 = hook_or_fn_0x486090(arg0);
    r14 = hook_or_fn_0x457224(arg0);
    r15 = [(id)arg0 superview];
    if (!r15) goto label_0x485a28;

label_0x4859fc: ;
    r16 = [UITableViewCell class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, r16);
    if ((r17 & 1)) goto label_0x485b30;
    r18 = [(id)r15 superview];
    if (r18) goto label_0x4859fc;
    goto label_0x485d2c;

label_0x485a34: ;
    r19 = DY_SDK_CALL(objc_getAssociatedObject, arg0, r14);
    r20 = [(id)r19 boolValue];
    r21 = DY_SDK_CALL(objc_getAssociatedObject, arg0, (r14 + 2));
    if ((r20 & 1)) goto label_0x485a6c;
    if (!r21) goto label_0x485b10;
    r22 = DY_SDK_CALL(objc_setAssociatedObject, arg0, r14, 0, 1);
    r23 = DY_SDK_CALL(objc_setAssociatedObject, arg0, (r14 + 3), 0, 1);
    if (!r21) goto label_0x485a8c;
    r24 = [(id)r21 removeFromSuperview];
    r25 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2d, 0, 1);

label_0x485a8c: ;
    r26 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf2c);
    if (!r26) goto label_0x485abc;
    r27 = [(id)arg0 setBackgroundColor:r26];
    r28 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2c, 0, 1);

label_0x485abc: ;
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(gradientView));
    if (!(r29 & 1)) goto label_0x485ae4;
    r30 = [(id)arg0 gradientView];
    r31 = [(id)r30 setHidden:0];

label_0x485ae4: ;
    r32 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(userBubbleView));
    if (!(r32 & 1)) goto label_0x485b0c;
    r33 = [(id)arg0 userBubbleView];
    r34 = [(id)r33 setHidden:0];

label_0x485b18: ;
    if ((*stack_chk_guard) != v8) goto label_0x48608c;
    return arg0;
    r35 = [(id)r33 contentView];
    r36 = [(id)r35 bounds];
    r37 = DY_SDK_CALL(CGRectGetWidth, r36);
    if (d12 <= 80) goto label_0x485b84;
    r38 = UIScreen.mainScreen;
    r39 = [(id)r38 bounds];
    r40 = DY_SDK_CALL(CGRectGetWidth, r39);

label_0x485b84: ;
    r41 = [(id)r33 contentView];
    r42 = [NSMutableArray arrayWithObject:r41];
    r43 = [(id)r42 count];
    if (!r43) goto label_0x485c6c;
    r44 = [(id)r42 firstObject];
    r45 = [(id)r42 removeObjectAtIndex:0];
    r46 = [(id)r44 class];
    r47 = DY_SDK_CALL(NSStringFromClass, r46, 0);
    r48 = [(id)r47 isEqualToString:@"AWEIMMessageAvatarView"];
    if (!r48) goto label_0x485c04;
    r49 = [(id)r44 isHidden];
    if (!(r49 & 1)) goto label_0x485ccc;
    goto label_0x485c08;
    r50 = [(id)r44 subviews];
    r51 = [(id)r50 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r51) goto label_0x485c60;

label_0x485c30: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x485c40;
    r52 = DY_SDK_CALL(objc_enumerationMutation, r50);
    r53 = [(id)r42 addObject:(*v8)[0]];
    if ((0 + 1) < r51) goto label_0x485c34;
    r54 = [(id)r50 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r54) goto label_0x485c30;
    goto label_0x485bb8;
    r55 = [(id)arg0 bounds];
    r56 = [(id)r33 contentView];
    r57 = [(id)arg0 convertRect:r56 toView:&local_0x60];
    r58 = DY_SDK_CALL(CGRectGetMinX, r56, r56, &local_0x60);
    r59 = DY_SDK_CALL(CGRectGetMaxX, r58, r56, &local_0x60);
    goto label_0x485d24;

label_0x485ccc: ;
    r60 = [(id)r56 superview];
    r61 = [(id)r56 center];
    r62 = [(id)r33 contentView];
    r63 = [(id)r60 convertPoint:r62 toView:v3];
    r64 = DY_SDK_CALL(CGRectGetWidth, arg0, r62);
    r65 = DY_SDK_CALL(CGRectGetHeight, r64, r62);
    r66 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf2d, r62);
    r67 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf2e, r62);
    if (!r66) goto label_0x485db4;
    r68 = [(id)r66 superview];
    if (r68 == arg0) goto label_0x485ddc;
    r69 = [(id)arg0 insertSubview:r66 atIndex:0];
    goto label_0x485de0;
    r70 = [[UIVisualEffectView alloc] initWithEffect:0];
    r71 = [(id)r70 setUserInteractionEnabled:0];
    r72 = [(id)r70 setClipsToBounds:1];
    r73 = [(id)arg0 insertSubview:r70 atIndex:0];
    r74 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2d, r70, 1);
    goto label_0x485de0;

label_0x485ddc: ;
    r75 = [(id)v0 sendSubviewToBack:v2];
    r76 = [(id)r70 frame];
    r77 = DY_SDK_CALL(CGRectEqualToRect, r76);
    r78 = [(id)r70 setFrame:CGRectMake(d0, d1, d2, d3)];
    r79 = [(id)r70 layer];
    r80 = [(id)r79 setCornerRadius:d0];
    r81 = [(id)r70 layer];
    r82 = [(id)r81 setCornerCurve:(*kCACornerCurveContinuous)];
    r83 = [(id)r70 window];
    if (!r83) goto label_0x486080;
    if (!r67) goto label_0x485e94;
    r84 = [(id)r67 integerValue];
    if (!((r84 == (*kCACornerCurveContinuous)) & 1)) goto label_0x485e94;
    r85 = [(id)r70 effect];
    if (!r85) goto label_0x485e98;
    goto label_0x486080;

label_0x485e98: ;
    r86 = hook_or_fn_0x492394(r70, (r21 == 1), r14);
    r87 = [(id)r70 effect];
    if (!r87) goto label_0x485ed0;
    goto label_0x485ed8;

label_0x485ed0: ;
    r88 = hook_or_fn_0x45a5f0();
    if ((r88 & 1)) goto label_0x485f04;

label_0x485ed8: ;
    r89 = [NSNumber numberWithInteger:(*kCACornerCurveContinuous)];
    r90 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf2e, r89, 1);

label_0x485f04: ;
    r91 = [(id)r70 layer];
    r92 = [(id)r91 setBorderWidth:0.55];
    if (!r14) goto label_0x485fd8;
    r93 = [UIColor colorWithWhite:v2 alpha:v3];
    r94 = [(id)r93 CGColor];
    r95 = [(id)r70 layer];
    r96 = [(id)r95 setBorderColor:r94];
    goto label_0x486058;

label_0x485fd8: ;
    r97 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r98 = [(id)r97 CGColor];
    r99 = [(id)r70 layer];
    r100 = [(id)r99 setBorderColor:r98];

label_0x486058: ;
    r101 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r102 = [(id)r70 contentView];
    r103 = [(id)r102 setBackgroundColor:r101];
    goto label_0x485b18;

label_0x48608c: ;

label_0x485900: ;
label_0x4859c0: ;
label_0x485a28: ;
label_0x485a6c: ;
label_0x485b0c: ;
label_0x485b10: ;
label_0x485b1c: ;
label_0x485b30: ;
label_0x485bb8: ;
label_0x485c04: ;
label_0x485c08: ;
label_0x485c34: ;
label_0x485c40: ;
label_0x485c60: ;
label_0x485c6c: ;
label_0x485d24: ;
label_0x485d2c: ;
label_0x485db4: ;
label_0x485de0: ;
label_0x485e94: ;
label_0x486080: ;
    return (DYVal)DYVal();
}

// [0x486090..0x486170] // Refs: UIColor
DYVal hook_or_fn_0x486090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    if (!arg0) goto label_0x486164;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(gradientView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4860d4;
    r2 = [(id)arg0 gradientView];
    r3 = [(id)r2 setHidden:1];

label_0x4860d4: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(userBubbleView));
    if (!(r4 & 1)) goto label_0x4860fc;
    r5 = [(id)arg0 userBubbleView];
    r6 = [(id)r5 setHidden:1];

label_0x4860fc: ;
    r7 = [(id)arg0 backgroundColor];
    if (!r7) goto label_0x486164;
    r8 = [(id)arg0 backgroundColor];
    r9 = [UIColor clearColor];
    r10 = [(id)r8 isEqual:r9];
    if ((r10 & 1)) goto label_0x486164;
    r11 = [UIColor clearColor];
    r12 = [(id)arg0 setBackgroundColor:r11];

label_0x486164: ;
    return arg0;
}

// [0x486170..0x486194] // GlobalBlock struct @ 0x74ee90 | Keys: DYInsRecommendTipGlass, DYInsRecommendTipGlassClear
DYVal __global_block_invoke_0x486170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c4244(@"DYInsRecommendTipGlass", @"DYInsRecommendTipGlassClear", @"推荐提示液态", __global_block_0x486194);
}

// [0x486194..0x4861ac] // GlobalBlock struct @ 0x74eeb0
DYVal __global_block_invoke_0x486194(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4861ac, arg2, arg3);
}

// [0x4861ac..0x486234] // GlobalBlock struct @ 0x74ef90
DYVal __global_block_invoke_0x4861ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890d40 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x48621c;

label_0x4861e8: ;
    if ((*v8) == g_data_0x890000) goto label_0x4861f8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf32, 0, 1);
    r5 = hook_or_fn_0x484e78((*v8)[0], 0x88bf32, 0, 1);
    if ((0 + 1) < r2) goto label_0x4861ec;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4861e8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x486230;
    return r1;

label_0x486230: ;

label_0x4861ec: ;
label_0x4861f8: ;
label_0x48621c: ;
    return (DYVal)DYVal();
}

// [0x486234..0x486258] // GlobalBlock struct @ 0x74ee50 | Keys: DYInsDanmakuIconGlass, DYInsDanmakuIconGlassClear
DYVal __global_block_invoke_0x486234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c4244(@"DYInsDanmakuIconGlass", @"DYInsDanmakuIconGlassClear", @"弹幕图标液态", __global_block_0x486258);
}

// [0x486258..0x486270] // GlobalBlock struct @ 0x74ee70
DYVal __global_block_invoke_0x486258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x486270, arg2, arg3);
}

// [0x486270..0x4862f8] // GlobalBlock struct @ 0x74ef70
DYVal __global_block_invoke_0x486270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890d38 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4862e0;

label_0x4862ac: ;
    if ((*v8) == g_data_0x890000) goto label_0x4862bc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf32, 0, 1);
    r5 = hook_or_fn_0x485190((*v8)[0], 0x88bf32, 0, 1);
    if ((0 + 1) < r2) goto label_0x4862b0;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4862ac;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4862f4;
    return r1;

label_0x4862f4: ;

label_0x4862b0: ;
label_0x4862bc: ;
label_0x4862e0: ;
    return (DYVal)DYVal();
}

// [0x4862f8..0x48631c] // GlobalBlock struct @ 0x74ee10 | Keys: DYInsChatShareCardGlass, DYInsChatShareCardGlassClear
DYVal __global_block_invoke_0x4862f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c4244(@"DYInsChatShareCardGlass", @"DYInsChatShareCardGlassClear", @"分享视频液态容器", __global_block_0x48631c);
}

// [0x48631c..0x486330] // GlobalBlock struct @ 0x74ee30
DYVal __global_block_invoke_0x48631c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x486330(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x486330..0x486348]
DYVal hook_or_fn_0x486330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x486348, arg2, arg3);
}

// [0x486348..0x4863d4] // GlobalBlock struct @ 0x74eef0
DYVal __global_block_invoke_0x486348(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890d60 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4863bc;

label_0x486388: ;
    if ((*v8) == g_data_0x890000) goto label_0x486398;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf30, 0, 1);
    r5 = hook_or_fn_0x483df4((*v8)[0], 0x88bf30, 0, 1);
    if ((0 + 1) < r2) goto label_0x48638c;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x486388;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4863d0;
    return r1;

label_0x4863d0: ;

label_0x48638c: ;
label_0x486398: ;
label_0x4863bc: ;
    return (DYVal)DYVal();
}

// [0x4863d4..0x4863f8] // GlobalBlock struct @ 0x74edd0 | Keys: DYInsChatShareShootGlass, DYInsChatShareShootGlassClear
DYVal __global_block_invoke_0x4863d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c4244(@"DYInsChatShareShootGlass", @"DYInsChatShareShootGlassClear", @"分享视频拍同款液态玻璃", __global_block_0x4863f8);
}

// [0x4863f8..0x486410] // GlobalBlock struct @ 0x74edf0
DYVal __global_block_invoke_0x4863f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x486410, arg2, arg3);
}

// [0x486410..0x486498] // GlobalBlock struct @ 0x74ef50
DYVal __global_block_invoke_0x486410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890d50 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x486480;

label_0x48644c: ;
    if ((*v8) == g_data_0x890000) goto label_0x48645c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf32, 0, 1);
    r5 = hook_or_fn_0x484a54((*v8)[0], 0x88bf32, 0, 1);
    if ((0 + 1) < r2) goto label_0x486450;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x48644c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x486494;
    return r1;

label_0x486494: ;

label_0x486450: ;
label_0x48645c: ;
label_0x486480: ;
    return (DYVal)DYVal();
}

// [0x486498..0x4864bc] // GlobalBlock struct @ 0x74ed90 | Keys: DYInsChatShareLocationGlass, DYInsChatShareLocationGlassClear
DYVal __global_block_invoke_0x486498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c4244(@"DYInsChatShareLocationGlass", @"DYInsChatShareLocationGlassClear", @"分享视频位置液态玻璃", __global_block_0x4864bc);
}

// [0x4864bc..0x4864d4] // GlobalBlock struct @ 0x74edb0
DYVal __global_block_invoke_0x4864bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4864d4, arg2, arg3);
}

// [0x4864d4..0x48655c] // GlobalBlock struct @ 0x74ef30
DYVal __global_block_invoke_0x4864d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890d58 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x486544;

label_0x486510: ;
    if ((*v8) == g_data_0x890000) goto label_0x486520;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf32, 0, 1);
    r5 = hook_or_fn_0x483b68((*v8)[0], 0x88bf32, 0, 1);
    if ((0 + 1) < r2) goto label_0x486514;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x486510;
    if ((*stack_chk_guard) != (*v8)) goto label_0x486558;
    return r1;

label_0x486558: ;

label_0x486514: ;
label_0x486520: ;
label_0x486544: ;
    return (DYVal)DYVal();
}

// [0x48655c..0x486594] // GlobalBlock struct @ 0x74ed50 | Keys: DYInsChatShareEmojiRadius
DYVal __global_block_invoke_0x48655c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsChatShareEmojiRadius", @"推荐表情液态圆角", @"0pt 为原生圆角，支持 1~28pt 连续圆角调节", 0);
}

// [0x486594..0x486598] // GlobalBlock struct @ 0x74ed70
DYVal __global_block_invoke_0x486594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x486598(arg0, arg1, arg2, arg3);
}

// [0x486598..0x4865b0]
DYVal hook_or_fn_0x486598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4865b0, arg2, arg3);
}

// [0x4865b0..0x486638] // GlobalBlock struct @ 0x74ef10
DYVal __global_block_invoke_0x4865b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890d48 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x486620;

label_0x4865ec: ;
    if ((*v8) == g_data_0x890000) goto label_0x4865fc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = DY_SDK_CALL(objc_setAssociatedObject, (*v8)[0], 0x88bf32, 0, 1);
    r5 = hook_or_fn_0x484d2c((*v8)[0], 0x88bf32, 0, 1);
    if ((0 + 1) < r2) goto label_0x4865f0;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4865ec;
    if ((*stack_chk_guard) != (*v8)) goto label_0x486634;
    return r1;

label_0x486634: ;

label_0x4865f0: ;
label_0x4865fc: ;
label_0x486620: ;
    return (DYVal)DYVal();
}

// [0x486638..0x48665c] // GlobalBlock struct @ 0x74ed10 | Keys: DYInsChatShareEmojiGlass, DYInsChatShareEmojiGlassClear
DYVal __global_block_invoke_0x486638(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c4244(@"DYInsChatShareEmojiGlass", @"DYInsChatShareEmojiGlassClear", @"分享视频推荐表情液态玻璃", __global_block_0x48665c);
}

// [0x48665c..0x486670] // GlobalBlock struct @ 0x74ed30
DYVal __global_block_invoke_0x48665c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x486598(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x486670..0x4866c8] // GlobalBlock struct @ 0x74ecd0 | Keys: DYInsChatLiquidBubble, DYInsChatLiquidBubbleClear
DYVal __global_block_invoke_0x486670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsChatLiquidBubble", @"DYInsChatLiquidBubbleClear", @"聊天消息液态气泡", __global_block_0x4866c8);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsChatLiquidBubbleClear", @"聊天消息液态气泡", __global_block_0x4866c8);
    return r1;
}

// [0x4866c8..0x4866cc] // GlobalBlock struct @ 0x74ecf0
DYVal __global_block_invoke_0x4866c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4866cc(arg0, arg1, arg2, arg3);
}

// [0x4866cc..0x4866e4]
DYVal hook_or_fn_0x4866cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4866e4, arg2, arg3);
}

// [0x4866e4..0x48676c] // GlobalBlock struct @ 0x74ec70
DYVal __global_block_invoke_0x4866e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x4857e8(v30, arg1, arg2, arg3);
    r2 = [(id)g_data_0x890d28 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x486754;

label_0x486724: ;
    if ((*v8) == g_data_0x890000) goto label_0x486734;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4858b4((*v8)[0], r1);
    if ((0 + 1) < r3) goto label_0x486728;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x486724;
    if ((*stack_chk_guard) != (*v8)) goto label_0x486768;
    return r2;

label_0x486768: ;

label_0x486728: ;
label_0x486734: ;
label_0x486754: ;
    return (DYVal)DYVal();
}

// [0x48676c..0x486798] // GlobalBlock struct @ 0x74ec90 | Keys: DYInsChatShareCardRadius
DYVal __global_block_invoke_0x48676c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c4228(@"DYInsChatShareCardRadius", @"聊天分享视频卡片圆角", @"0pt 为抖音原生圆角，支持 1~28pt 连续圆角（私聊/群聊通用）", 28);
}

// [0x486798..0x4867b8] // GlobalBlock struct @ 0x74ecb0
DYVal __global_block_invoke_0x486798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x4867b8, arg2, arg3);
    return hook_or_fn_0x486330(r1, __global_block_0x4867b8, arg2, arg3);
}

// [0x4867b8..0x486834] // GlobalBlock struct @ 0x74eed0
DYVal __global_block_invoke_0x4867b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890d30 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x48681c;

label_0x4867f0: ;
    if ((*v8) == g_data_0x890000) goto label_0x486800;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x485400((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x4867f4;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x4867f0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x486830;
    return r1;

label_0x486830: ;

label_0x4867f4: ;
label_0x486800: ;
label_0x48681c: ;
    return (DYVal)DYVal();
}

// [0x486b70..0x486bd8]
DYVal hook_or_fn_0x486b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v19, v20;
    r1 = hook_or_fn_0x4c37e0(v19, v20, @[@"显示", @"隐藏", @"移除"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x486bf4, @[@"显示", @"隐藏", @"移除"], arg3);
    r3 = hook_or_fn_0x4c30b8(r2, __global_block_0x486bf4, @[@"显示", @"隐藏", @"移除"], arg3);
    return r1;
}

// [0x486bd8..0x486bf4] // GlobalBlock struct @ 0x74efb0 | Keys: DYInsFriendRemoveRecommendCard
DYVal __global_block_invoke_0x486bd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFriendRemoveRecommendCard", @"移除看看朋友推荐的作品", @"移除朋友页内容流中整张「看看朋友推荐的作品」卡片，前后作品直接相连。从下一次加载或刷新起生效。关闭后同样需重新加载或刷新。", arg3);
}

// [0x486bf4..0x486bf8] // GlobalBlock struct @ 0x74efd0
DYVal __global_block_invoke_0x486bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x41a8bc(arg0, arg1, arg2, arg3);
}

// [0x486c5c..0x486c80]
DYVal hook_or_fn_0x486c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x890ea8 = r1;
    return g_data_0x890ea8;
}

// [0x487240..0x4872b4]
DYVal hook_or_fn_0x487240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x4a4794(arg0[0x20], arg1, arg2, arg3);
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return r1;
}

// [0x4872b4..0x487314]
DYVal hook_or_fn_0x4872b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x487304;
    r2 = [(id)arg1 length];
    if (r2 < 16) goto label_0x487304;
    r3 = hook_or_fn_0x487314(arg0, arg1, arg2, arg3);
    r4 = [(id)arg1 writeToFile:r3 atomically:1];
    r5 = [(id)g_data_0x88bcf0 removeAllObjects];
    g_data_0x88b400 = (g_data_0x88b400 + 1);
    r6 = hook_or_fn_0x487404(r5, arg1, r3, 1);
    return arg0;

label_0x487304: ;
    return (DYVal)DYVal();
}

// [0x487314..0x487404] // Refs: NSFileManager, NSString
DYVal hook_or_fn_0x487314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    if (!r2) goto label_0x487360;
    goto label_0x487370;

label_0x487360: ;
    r3 = DY_SDK_CALL(NSTemporaryDirectory);
    r4 = [(id)r3 stringByAppendingPathComponent:@"DYins_XIcons"];
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 createDirectoryAtPath:r4 withIntermediateDirectories:1 attributes:0 error:0];
    r7 = [NSString stringWithFormat:@"%@.dat"];
    r8 = [(id)r4 stringByAppendingPathComponent:r7];
    return r8;

label_0x487370: ;
    return (DYVal)DYVal();
}

// [0x487404..0x48742c]
DYVal hook_or_fn_0x487404(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88b408 = (g_data_0x88b408 + 1);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x48742c, arg2, arg3);
}

// [0x48742c..0x4874c0] // GlobalBlock struct @ 0x74f220
DYVal __global_block_invoke_0x48742c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x890ee0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x487490;

label_0x487460: ;
    if ((*v8) == g_data_0x890000) goto label_0x487470;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x4874c0((*v8)[0], 1);
    if ((0 + 1) < r2) goto label_0x487464;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x487460;
    r6 = hook_or_fn_0x4886a4(r1, 1, &local_0x0, &local_0x48);
    r7 = hook_or_fn_0x4684d8(r6, 1, &local_0x0, &local_0x48);
    r8 = hook_or_fn_0x41a81c(r7, 1, &local_0x0, &local_0x48);
    r9 = hook_or_fn_0x44d0c8(r8, 1, &local_0x0, &local_0x48);
    if ((r9 & 1)) goto label_0x4874ac;
    r10 = hook_or_fn_0x3db7e4(r9, 1, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x4874bc;
    return r10;

label_0x4874bc: ;

label_0x487464: ;
label_0x487470: ;
label_0x487490: ;
label_0x4874ac: ;
    return (DYVal)DYVal();
}

// [0x4874c0..0x4886a4] // Refs: DIXFeedBottomOverlay, NSCharacterSet, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x4874c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x260, local_0x2e0, local_0x360, local_0x3e0, local_0x460, local_0x4e0, local_0x80;
    DYVal local_0xc0;
    DYVal stack_chk_guard, v0, v2, v3, v8, v9, w1;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x487950;
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x487950;
    if ((g_data_0x88bf3f & 1)) goto label_0x487950;
    if (g_data_0x890ee0) goto label_0x487528;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x890ee0 = r2;

label_0x487528: ;
    r3 = [(id)v0 addObject:arg0];
    g_data_0x88bf3f = 1;
    r4 = [(id)arg0 view];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, 0x88bf3d, arg0);
    r6 = hook_or_fn_0x44d0c8(r5, 0x88bf3d, arg0);
    if (!r6) goto label_0x487654;
    if (!arg0) goto label_0x4875f8;

label_0x48757c: ;
    if (0 hi 7) goto label_0x4875f8;
    r7 = [(id)arg0 class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7);
    r9 = [(id)r8 containsString:@"Story25Feed"];
    if ((r9 & 1)) goto label_0x487648;
    r10 = [(id)r8 containsString:@"AWEStoryPlay"];
    if ((r10 & 1)) goto label_0x487648;
    r11 = [(id)r8 containsString:@"AFDStory"];
    if ((r11 & 1)) goto label_0x487648;
    r12 = [(id)r8 containsString:@"AFDMoment"];
    if ((r12 & 1)) goto label_0x487648;
    r13 = [(id)r8 containsString:@"StoryFeed"];
    if ((r13 & 1)) goto label_0x487648;
    r14 = [(id)arg0 parentViewController];
    if (r14) goto label_0x48757c;

label_0x4875f8: ;
    r15 = [(id)arg0 isViewLoaded];
    if (!r15) goto label_0x487968;
    r16 = [(id)arg0 view];
    r17 = hook_or_fn_0x494558(r16, @"AFDStoryDiverseDiggCollectionView", 0);
    if (r17) goto label_0x487654;
    goto label_0x487970;
    if (!r5) goto label_0x487710;
    r18 = [(id)r5 nativeLeftStack];
    if (!r18) goto label_0x487700;
    r19 = [(id)r5 nativeLeftStack];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88bf40, 0, 1);
    r21 = [(id)r5 nativeLeftStack];
    r22 = DY_SDK_CALL(objc_setAssociatedObject, r21, 0x88bf41, 0, 1);
    r23 = [(id)r5 nativeLeftStack];
    r24 = [(id)r23 setTransform:&local_0x200];
    r25 = [(id)r5 removeFromSuperview];
    r26 = DY_SDK_CALL(objc_setAssociatedObject, r4, 0x88bf3d, 0, 1);
    r27 = [NSMutableArray array];
    r28 = hook_or_fn_0x49462c(r4, @"AWEElementStackView", 0, r27);
    r29 = [(id)r27 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x4e0 count:16];
    if (!r29) goto label_0x487934;

label_0x487778: ;

label_0x487780: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x487790;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x487790: ;
    r31 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf42);
    if (((r31 == 0) & 1)) goto label_0x4877d0;
    r32 = [v8[0] bounds];
    r33 = hook_or_fn_0x02d0ac(v8[0], 0x88bf42);
    r34 = [v8[0] setUserInteractionEnabled:1];
    r35 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf42, 0, 1);
    r36 = [v8[0] subviews];
    r37 = [(id)r36 countByEnumeratingWithState:&local_0x180 objects:&local_0x460 count:16];
    if (!r37) goto label_0x487908;

label_0x487804: ;

label_0x487808: ;
    if ((*v8) == (*v8)) goto label_0x487818;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r36);

label_0x487818: ;
    r39 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf42);
    if (((r39 == 0) & 1)) goto label_0x487874;
    r40 = [v8[0] bounds];
    r41 = hook_or_fn_0x02d0ac(v8[0], 0x88bf42);
    r42 = [v8[0] setHidden:0];
    r43 = [v8[0] setAlpha:1];
    r44 = [v8[0] setUserInteractionEnabled:1];
    r45 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf42, 0, 1);

label_0x487874: ;
    if (!v8[0]) goto label_0x487884;
    r46 = [v8[0] transform];
    goto label_0x487890;

label_0x487884: ;

label_0x487890: ;
    r47 = DY_SDK_CALL(CGAffineTransformIsIdentity, &local_0x200);
    if ((r47 & 1)) goto label_0x4878ec;
    r48 = hook_or_fn_0x494558(v8[0], @"AWEFeedAnchorContainerView", 0);
    if (!r48) goto label_0x4878bc;
    goto label_0x4878e0;
    r49 = hook_or_fn_0x494558(v8[0], @"AWEFeedTemplateAnchorViewV2", 0);
    if (((r49 == 0) & 1)) goto label_0x4878ec;
    r50 = [v8[0] setTransform:&local_0x200];
    if ((0 + 1) < r37) goto label_0x487808;
    r51 = [(id)r36 countByEnumeratingWithState:&local_0x180 objects:&local_0x460 count:16];
    if (r51) goto label_0x487804;
    if ((0 + 1) < v0) goto label_0x487780;
    r52 = [(id)r27 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x4e0 count:16];
    if (r52) goto label_0x487778;
    g_data_0x88bf3f = 0;
    if ((*stack_chk_guard) != 0x88b000) goto label_0x4885ac;
    return arg0;

label_0x487970: ;
    if (r5) goto label_0x4879ac;
    r53 = [(id)r4 bounds];
    r54 = [[DIXFeedBottomOverlay alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r55 = [(id)r54 setAutoresizingMask:18];
    r56 = DY_SDK_CALL(objc_setAssociatedObject, r4, 0x88bf3d, r54, 1);

label_0x4879ac: ;
    r57 = [(id)r54 superview];
    if (r57 == r4) goto label_0x4879d4;
    r58 = [(id)r4 addSubview:r54];
    goto label_0x487a10;

label_0x4879d4: ;
    r59 = [(id)v0 subviews];
    r60 = [(id)r59 lastObject];
    if (r60 == r54) goto label_0x487a10;
    r61 = [(id)r4 bringSubviewToFront:r54];

label_0x487a10: ;
    r62 = [(id)r54 layer];
    r63 = [(id)r62 zPosition];
    if (d8 <= 50) goto label_0x487a58;
    r64 = [(id)r54 layer];
    r65 = [(id)r64 setZPosition:v2];
    r66 = [(id)r4 bounds];
    r67 = DY_SDK_CALL(CGRectGetWidth, r66);
    r68 = [(id)r4 bounds];
    r69 = DY_SDK_CALL(CGRectGetHeight, r68);
    r70 = [NSMutableArray array];
    r71 = hook_or_fn_0x49462c(r70, @"AWEElementStackView", 0);
    r72 = [(id)r54 setNativeBottomStack:0];
    r73 = [(id)r54 setNativePoiAnchorView:0];
    r74 = [(id)r54 nativeLikeBtn];
    if (!r74) goto label_0x487ae8;
    r75 = [(id)r54 nativeLikeBtn];
    r76 = [(id)r75 isDescendantOfView:r4];
    if ((r76 & 1)) goto label_0x487ae8;
    r77 = [(id)r54 setNativeLikeBtn:0];

label_0x487ae8: ;
    r78 = [(id)r54 nativeCommentBtn];
    if (!r78) goto label_0x487b28;
    r79 = [(id)r54 nativeCommentBtn];
    r80 = [(id)r79 isDescendantOfView:r4];
    if ((r80 & 1)) goto label_0x487b28;
    r81 = [(id)r54 setNativeCommentBtn:0];

label_0x487b28: ;
    r82 = [(id)r54 nativeFavBtn];
    if (!r82) goto label_0x487b68;
    r83 = [(id)r54 nativeFavBtn];
    r84 = [(id)r83 isDescendantOfView:r4];
    if ((r84 & 1)) goto label_0x487b68;
    r85 = [(id)r54 setNativeFavBtn:0];

label_0x487b68: ;
    r86 = [(id)r54 nativeShareBtn];
    if (!r86) goto label_0x487ba8;
    r87 = [(id)r54 nativeShareBtn];
    r88 = [(id)r87 isDescendantOfView:r4];
    if ((r88 & 1)) goto label_0x487ba8;
    r89 = [(id)r54 setNativeShareBtn:0];
    r90 = [(id)r70 countByEnumeratingWithState:&local_0x140 objects:&local_0x3e0 count:16];
    if (!r90) goto label_0x488568;

label_0x487c10: ;

label_0x487c18: ;
    if ((*v8) == (*v9)) goto label_0x487c28;
    r91 = DY_SDK_CALL(objc_enumerationMutation, r70);

label_0x487c28: ;
    r92 = [v8[0] bounds];
    r93 = [v8[0] convertRect:r4 toView:v3];
    if (d2 > d15) goto label_0x487f80;
    r94 = [v8[0] accessibilityLabel];
    r95 = [(id)r94 isEqualToString:@"bottom"];
    if (!(r95 & 1)) goto label_0x487cc8;

label_0x487c7c: ;
    r96 = [(id)r54 setNativeBottomStack:v8[0]];
    r97 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf42, v8[0]);
    if (((r97 == 0) & 1)) goto label_0x487f80;
    r98 = [v8[0] bounds];
    r99 = hook_or_fn_0x02d0ac(v8[0], 0x88bf42, v8[0]);
    r100 = [v8[0] setUserInteractionEnabled:1];
    r101 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf42, 0, 1);
    goto label_0x487f80;

label_0x487cc8: ;
    if (d8 ls d12) goto label_0x487ce4;
    goto label_0x487cfc;
    r102 = DY_SDK_CALL(CGRectGetMidY, (r97 == 0));
    if (((120 > d1) & 1)) goto label_0x487c7c;
    r103 = DY_SDK_CALL(CGRectGetMidX, (r97 == 0));
    if (120 > d14) goto label_0x487d70;
    r104 = DY_SDK_CALL(CGRectGetMinX, r103);
    if (120 <= d1) goto label_0x487f80;
    r105 = DY_SDK_CALL(CGRectGetMidY, r104);
    if (d8 <= 120) goto label_0x487f80;
    r106 = [(id)r54 setNativeLeftStack:v8[0]];
    r107 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf42, v8[0]);
    if (!r107) goto label_0x487f98;
    goto label_0x487fcc;
    r108 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf42, v8[0]);
    if (!(r108 == 0)) goto label_0x487db0;
    r109 = hook_or_fn_0x02d0ac(v8[0], 0x88bf42, v8[0]);
    r110 = [v8[0] setUserInteractionEnabled:0];
    r111 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf42, kCFBooleanTrue, 1);
    r112 = [NSMutableArray array];
    r113 = hook_or_fn_0x49462c(v8[0], @"AWEFeedVideoButton", 0, r112);
    r114 = [(id)r112 countByEnumeratingWithState:&local_0x100 objects:&local_0x360 count:16];
    if (!r114) goto label_0x487e7c;

label_0x487df0: ;

label_0x487df4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x487e04;
    r115 = DY_SDK_CALL(objc_enumerationMutation, r112);

label_0x487e04: ;
    r116 = hook_or_fn_0x4946e4(v8[0], 0);
    if (r116 hi 3) goto label_0x487e60;
    return ((0x487e34 + (0x5c23f9[r116] << 2)))(r116, 0);
    r117 = [(id)r54 setNativeLikeBtn:v8[0]];
    goto label_0x487e60;
    r118 = [(id)r54 setNativeFavBtn:v8[0]];
    goto label_0x487e60;
    r119 = [(id)r54 setNativeShareBtn:v8[0]];
    goto label_0x487e60;
    r120 = [(id)r54 setNativeCommentBtn:v8[0]];
    if ((0 + 1) < r114) goto label_0x487df4;
    r121 = [(id)r112 countByEnumeratingWithState:&local_0x100 objects:&local_0x360 count:16];
    if (r121) goto label_0x487df0;
    r122 = hook_or_fn_0x494558(v8[0], @"AWEPlayInteractionUserProfileContainerView", 0, &local_0x360);
    if (!r122) goto label_0x487f20;
    r123 = hook_or_fn_0x494558(r122, @"AWEPlayInteractionUserProfilePictureView", 0, &local_0x360);
    r124 = [(id)r54 setNativeAvatarBtn:((r123 == 0) ? r122 : r123)];
    r125 = hook_or_fn_0x494558(r122, @"AWEPlayInteractionFollowPromptView", 0, &local_0x360);
    r126 = [(id)r54 setNativeFollowBtn:r125];
    r127 = hook_or_fn_0x4949c0(r122, @"AWEPlayInteractionFollowPromptView", r125, &local_0x360);
    r128 = [(id)r54 setNativeAvatarElement:r127];

label_0x487f20: ;
    r129 = hook_or_fn_0x494558(v8[0], @"AWEMusicCoverButton", 0);
    if (r129) goto label_0x487f64;
    r130 = hook_or_fn_0x494558(v8[0], @"AWEPlayInteractionMusicView", r129);

label_0x487f64: ;
    r131 = [(id)r54 setNativeMusicBtn:v2];
    if (r129) goto label_0x487f74;

label_0x487f80: ;
    if ((0 + 1) < r90) goto label_0x487c18;
    goto label_0x488554;

label_0x487f98: ;
    r132 = [v8[0] layer];
    r133 = [(id)r132 mask];
    if (((r133 == 0) & 1)) goto label_0x487fe8;
    r134 = [v8[0] bounds];
    r135 = hook_or_fn_0x02d0ac(v8[0]);
    r136 = [v8[0] setUserInteractionEnabled:1];
    r137 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf42, 0, 1);
    r138 = [(id)r54 setNativeRiskRow:0];
    r139 = [(id)r54 setNativeRiskText:0];
    r140 = [v8[0] subviews];
    r141 = [(id)r140 countByEnumeratingWithState:&local_0xc0 objects:&local_0x2e0 count:16];
    if (!r141) goto label_0x487f7c;

label_0x488028: ;

label_0x488030: ;
    if ((*v8) == (*v8)) goto label_0x488040;
    r142 = DY_SDK_CALL(objc_enumerationMutation, r140);

label_0x488040: ;
    if (!v8[0]) goto label_0x48813c;
    r143 = hook_or_fn_0x494254(v8[0], @"element");
    if (!r143) goto label_0x48809c;
    r144 = [(id)r143 class];
    r145 = DY_SDK_CALL(NSStringFromClass, r144, @"element");
    r146 = [(id)r145 containsString:@"Author"];
    if (!(r146 & 1)) goto label_0x48809c;
    goto label_0x4880c8;

label_0x48809c: ;
    r147 = hook_or_fn_0x494a6c(v8[0], 0);
    r148 = [(id)r147 hasPrefix:@"@"];
    if (!(r148 & 1)) goto label_0x48813c;
    r149 = hook_or_fn_0x494254(v8[0], @"element", @"@");
    if (r149) goto label_0x4880f8;
    r150 = hook_or_fn_0x4949c0(v8[0], @"element", r149);

label_0x4880f8: ;
    r151 = [(id)r54 setNativeAuthorElement:v2];
    if (r149) goto label_0x488108;
    r152 = hook_or_fn_0x494558(v8[0], @"AWEButton", 0);
    r153 = [(id)r54 setNativeAuthorBtn:((r152 == 0) ? v8[0] : r152)];

label_0x48813c: ;
    r154 = hook_or_fn_0x494558(v8[0], @"AWERiskNoticeView", 0);
    if (r154) goto label_0x4881e0;
    r155 = hook_or_fn_0x494254(v8[0], @"element", 0);
    if (!r155) goto label_0x488194;
    r156 = [(id)r155 class];
    r157 = DY_SDK_CALL(NSStringFromClass, r156, @"element", 0);
    goto label_0x48819c;

label_0x488194: ;

label_0x48819c: ;
    r158 = [@"" containsString:@"RiskNotice"];
    if ((r158 & 1)) goto label_0x4881c4;
    r159 = [@"" containsString:@"AIGCNotice"];
    if (!r159) goto label_0x4881d0;
    goto label_0x4881d4;

label_0x4881d0: ;
    if (!0) goto label_0x4883c4;

label_0x4881e0: ;
    r160 = [(id)r54 nativeRiskText];
    r161 = [(id)r160 length];
    if (!(r161 == 0)) goto label_0x4883c4;
    r162 = [(id)r54 setNativeRiskRow:v8[0]];
    r163 = hook_or_fn_0x494254(0, @"textLabel", v8[0]);
    r164 = [UILabel class];
    r165 = DY_SDK_CALL(objc_opt_isKindOfClass, r163, r164, v8[0]);
    if ((r165 & 1)) goto label_0x488338;
    r166 = [NSMutableArray arrayWithObject:0];
    r167 = [(id)r166 count];
    if (!r167) goto label_0x488320;
    r168 = [(id)r166 firstObject];
    r169 = [(id)r166 removeObjectAtIndex:0];
    r170 = [UILabel class];
    r171 = DY_SDK_CALL(objc_opt_isKindOfClass, r168, r170, 0);
    if (!(r171 & 1)) goto label_0x4882b4;
    r172 = [(id)r168 text];
    r173 = [(id)r172 length];
    if (!((r173 == 0) & 1)) goto label_0x488328;
    r174 = [(id)r168 subviews];
    r175 = [(id)r174 countByEnumeratingWithState:&local_0x80 objects:&local_0x260 count:16];
    if (!r175) goto label_0x488314;

label_0x4882dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4882ec;
    r176 = DY_SDK_CALL(objc_enumerationMutation, r174);

label_0x4882ec: ;
    r177 = [(id)r166 addObject:v8[0]];
    if ((0 + 1) < r175) goto label_0x4882e0;
    r178 = [(id)r174 countByEnumeratingWithState:&local_0x80 objects:&local_0x260 count:16];
    if (r178) goto label_0x4882dc;
    goto label_0x48825c;

label_0x488320: ;
    goto label_0x488334;
    r179 = [UILabel class];
    r180 = DY_SDK_CALL(objc_opt_isKindOfClass, r163, r179);
    if (!(r180 & 1)) goto label_0x4883c0;
    r181 = [(id)r163 text];
    r182 = [(id)r181 length];
    if (((r182 == 0) & 1)) goto label_0x4883c0;
    r183 = [(id)r163 text];
    r184 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r185 = [(id)r183 stringByTrimmingCharactersInSet:r184];
    r186 = [(id)r54 setNativeRiskText:r185];

label_0x4883c4: ;
    r187 = hook_or_fn_0x494558(v8[0], @"AWEFeedAnchorContainerView", 0);
    if (r187) goto label_0x488424;
    r188 = hook_or_fn_0x494558(v8[0], @"AWEFeedTemplateAnchorViewV2", 0);
    if (r188) goto label_0x488424;
    r189 = hook_or_fn_0x494558(v8[0], @"AWEFeedAnchor", 0);
    if (!r189) goto label_0x488490;

label_0x488424: ;

label_0x488428: ;
    r190 = [(id)r54 setNativePoiAnchorView:v8[0]];
    r191 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf42, v8[0]);
    if (((r191 == 0) & 1)) goto label_0x488478;
    r192 = [v8[0] bounds];
    r193 = hook_or_fn_0x02d0ac(v8[0], 0x88bf42, v8[0]);
    r194 = [v8[0] setUserInteractionEnabled:1];
    r195 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf42, 0, 1);
    if ((0 + 1) < v0) goto label_0x488030;
    goto label_0x488540;

label_0x488490: ;
    r196 = hook_or_fn_0x494558(v8[0], @"AWEMultiAnchor", 0);
    if (!((r196 == 0) & 1)) goto label_0x488428;
    r197 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf42, 0);
    if (!r197) goto label_0x48850c;
    r198 = [v8[0] layer];
    r199 = [(id)r198 mask];
    if (!(r199 == 0)) goto label_0x488478;
    r200 = [v8[0] bounds];
    r201 = [v8[0] bounds];
    r202 = hook_or_fn_0x02d0ac(v8[0], 0x88bf42, 0);
    r203 = [v8[0] setUserInteractionEnabled:0];
    goto label_0x488470;

label_0x488540: ;
    r204 = [(id)r140 countByEnumeratingWithState:&local_0xc0 objects:&local_0x2e0 count:16];
    if (r204) goto label_0x488028;
    goto label_0x487f7c;

label_0x488554: ;
    r205 = [(id)r70 countByEnumeratingWithState:&local_0x140 objects:&local_0x3e0 count:16];
    if (r205) goto label_0x487c10;
    r206 = hook_or_fn_0x494558(r4, @"AWEPlayDanmakuInputContainView", 0, &local_0x3e0);
    r207 = [(id)r54 setNativeDanmakuView:r206];
    r208 = [(id)r54 syncWithInteractionVC:arg0 force:arg1];
    goto label_0x487938;

label_0x4885ac: ;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488668;
    goto label_0x488698;

label_0x488668: ;
    if (!w1) goto label_0x488698;
    r209 = DY_SDK_CALL(objc_begin_catch, v0);
    g_data_0x88bf3f = 0;
    r210 = DY_SDK_CALL(objc_exception_rethrow, r209);
    r211 = DY_SDK_CALL(objc_end_catch, r210);
    goto label_0x488698;
    if (w1) goto label_0x48869c;
    r212 = __Unwind_Resume(r211);

label_0x48869c: ;
    r213 = hook_or_fn_0x53d99c(r211);

label_0x487648: ;
label_0x487654: ;
label_0x487700: ;
label_0x487710: ;
label_0x4877d0: ;
label_0x4878bc: ;
label_0x4878e0: ;
label_0x4878ec: ;
label_0x487908: ;
label_0x487934: ;
label_0x487938: ;
label_0x487950: ;
label_0x487968: ;
label_0x487a58: ;
label_0x487ba8: ;
label_0x487ce4: ;
label_0x487cfc: ;
label_0x487d70: ;
label_0x487db0: ;
label_0x487e60: ;
label_0x487e7c: ;
label_0x487f74: ;
label_0x487f7c: ;
label_0x487fcc: ;
label_0x487fe8: ;
label_0x4880c8: ;
label_0x488108: ;
label_0x4881c4: ;
label_0x4881d4: ;
label_0x48825c: ;
label_0x4882b4: ;
label_0x4882e0: ;
label_0x488314: ;
label_0x488328: ;
label_0x488334: ;
label_0x488338: ;
label_0x4883c0: ;
label_0x488470: ;
label_0x488478: ;
label_0x48850c: ;
label_0x488568: ;
label_0x488698: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIXCustomIconPickerHost

@implementation DIXCustomIconPickerHost

// [0x486bf8..0x486c5c]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x890eb0 != -1) goto label_0x486c4c;

label_0x486c34: ;
    return g_data_0x890ea8;

label_0x486c4c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x890eb0, &local_0x8);
    goto label_0x486c34;
    return (id)DYVal();
}

// [0x486c80..0x486d90]
- (void)pickFromPhotosForSlot:(id)pickFromPhotosForSlot presenter:(id)presenter done:(id /* block */)done {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [self setPendingSlot:pickFromPhotosForSlot];
    r2 = [self setOnFinish:done];
    r3 = [[PHPickerConfiguration alloc] init];
    r4 = [(id)r3 setSelectionLimit:1];
    r5 = [PHPickerFilter imagesFilter];
    r6 = [PHPickerFilter videosFilter];
    r7 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r8 = [PHPickerFilter anyFilterMatchingSubfilters:r7];
    r9 = [(id)r3 setFilter:r8];
    r10 = [(id)r3 setPreferredAssetRepresentationMode:1];
    r11 = [[PHPickerViewController alloc] initWithConfiguration:r3];
    r12 = [(id)r11 setDelegate:self];
    r13 = [presenter presentViewController:r11 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x486d8c;
    return;

label_0x486d8c: ;
    return;
}

// [0x486d90..0x486e68]
- (void)pickFromFilesForSlot:(id)pickFromFilesForSlot presenter:(id)presenter done:(id /* block */)done {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [self setPendingSlot:pickFromFilesForSlot];
    r2 = [self setOnFinish:done];
    r3 = [NSArray arrayWithObjects:&local_0x0 count:5];
    r4 = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:r3 asCopy:1];
    r5 = [(id)r4 setDelegate:self];
    r6 = [presenter presentViewController:r4 animated:1 completion:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x486e64;
    return;

label_0x486e64: ;
    return;
}

// [0x486e68..0x486fa8]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = [picker dismissViewControllerAnimated:1 completion:0];
    r2 = [self pendingSlot];
    r3 = [self onFinish];
    r4 = didFinishPicking.count;
    if (!r4) goto label_0x486f28;
    r5 = [(id)r2 length];
    if (!r5) goto label_0x486f28;
    r6 = didFinishPicking.firstObject;
    r7 = [(id)r6 itemProvider];
    r8 = [(id)r7 hasItemConformingToTypeIdentifier:@"public.movie"];
    if (!r8) goto label_0x486f00;
    r9 = [(id)r7 hasItemConformingToTypeIdentifier:@"com.compuserve.gif"];
    if (!r9) goto label_0x486f38;

label_0x486f00: ;
    r10 = [(id)r7 hasItemConformingToTypeIdentifier:@"com.compuserve.gif"];
    goto label_0x486f44;

label_0x486f28: ;
    if (!r3) goto label_0x486f94;
    (r3[0x10])(r3, 0);
    return;
    goto label_0x486f94;

label_0x486f38: ;
    r11 = [(id)r7 loadFileRepresentationForTypeIdentifier:@"public.movie" completionHandler:&local_0x8];
    return;

label_0x486f44: ;
label_0x486f94: ;
    return;
}

// [0x486fa8..0x487074]
- (void)documentPicker:(id)documentPicker didPickDocumentsAtURLs:(id)didPickDocumentsAtURLs {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    r1 = didPickDocumentsAtURLs.firstObject;
    r2 = [self pendingSlot];
    r3 = [self onFinish];
    if (!r1) goto label_0x487054;
    r4 = [(id)r2 length];
    if (!r4) goto label_0x487054;
    r5 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, documentPicker, didPickDocumentsAtURLs);
    r6 = DY_SDK_CALL(dispatch_async, r5, &local_0x8, documentPicker, didPickDocumentsAtURLs);
    goto label_0x487060;

label_0x487054: ;
    if (!r3) goto label_0x487060;
    (r3[0x10])(r3, 0);
    return;
    return;

label_0x487060: ;
    return;
}

// [0x487074..0x487214]
- (void)imagePickerController:(id)imagePickerController didFinishPickingMediaWithInfo:(id)didFinishPickingMediaWithInfo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    r1 = [imagePickerController dismissViewControllerAnimated:1 completion:0];
    r2 = [self pendingSlot];
    r3 = [self onFinish];
    r4 = [didFinishPickingMediaWithInfo objectForKeyedSubscript:(*UIImagePickerControllerMediaURL)];
    if (!r4) goto label_0x487138;
    r5 = [(id)r2 length];
    if (!r5) goto label_0x487138;
    r6 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, (*UIImagePickerControllerMediaURL), 0);
    r7 = DY_SDK_CALL(dispatch_async, r6, &local_0x8, (*UIImagePickerControllerMediaURL), 0);
    goto label_0x4871f8;

label_0x487138: ;
    r8 = [didFinishPickingMediaWithInfo objectForKeyedSubscript:(*UIImagePickerControllerImageURL)];
    if (!r8) goto label_0x487174;
    r9 = [NSData dataWithContentsOfURL:r8];
    goto label_0x487178;

label_0x487174: ;
    r10 = [0 length];
    if (r10) goto label_0x4871b8;
    r11 = [didFinishPickingMediaWithInfo objectForKeyedSubscript:(*UIImagePickerControllerOriginalImage)];
    if (!r11) goto label_0x4871b4;
    r12 = DY_SDK_CALL(UIImagePNGRepresentation, r11, (*UIImagePickerControllerOriginalImage));
    r13 = [(id)r12 length];
    if (r13 < 17) goto label_0x4871e0;
    r14 = [(id)r2 length];
    if (!r14) goto label_0x4871e0;
    r15 = hook_or_fn_0x4872b4(r2, r12, (*UIImagePickerControllerOriginalImage));
    if (!r3) goto label_0x4871f0;
    goto label_0x4871e8;

label_0x4871e0: ;
    if (!r3) goto label_0x4871f0;
    r16 = (r3[0x10])(r3, 0);

label_0x4871f8: ;
    return;

label_0x487178: ;
label_0x4871b4: ;
label_0x4871b8: ;
label_0x4871e8: ;
label_0x4871f0: ;
    return;
}

// [0x487214..0x487218]
- (id)pendingSlot {
    return self->_pendingSlot;
}

// [0x487218..0x48721c]
- (void)setPendingSlot:(id)pendingSlot {
    self->_pendingSlot = pendingSlot;
    return;
}

// [0x48721c..0x487220]
- (id /* block */)onFinish {
    return self->_onFinish;
}

// [0x487220..0x487224]
- (void)setOnFinish:(id /* block */)onFinish {
    self->_onFinish = onFinish;
    return;
}

// [0x487224..0x487240]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
