// ============================================================================
//  TKKSChatBackingState.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatBackingState : NSObject
//  Layout    : Binary Class @ 0x880958 | Instance Size: 56 bytes
//  Members   : 7 ivars, 7 properties, 15 methods, 184 helper/hook funcs
//  Pref Keys : DYInsChatInputGlass, DYInsChatInputGlassClear, DYInsChatTopCenter, DYInsCommentWallpaper, DYInsCommentWallpaperBlur, DYInsDYskinAppearanceMode, DYInsDYskinBlurIntensity, DYInsDYskinChatEnabled (+67 more)
//  Class Refs: DAIInsDialogAction, DAITheme, DIDYskinPresetPreviewVC, DKPromptContent, NSArray, NSNotificationCenter, NSString, NSUserDefaults (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0529fc..0x052a34] // GlobalBlock struct @ 0x73b5a8 | Keys: DYInsDYskinChatTgSmallTimeFont
DYVal __global_block_invoke_0x0529fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgSmallTimeFont", @"Duo 式 · 小时间字号", @"9 ~ 14pt，默认 11pt。", 9);
}

// [0x052a34..0x052a6c] // GlobalBlock struct @ 0x73b5c8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramSmallTimeFontSize:), arg2);
    return r1;
}

// [0x052a6c..0x052ac0] // GlobalBlock struct @ 0x73b568 | Keys: DYInsDYskinChatTgSmallTime
DYVal __global_block_invoke_0x052a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatTgSmallTime", @"Duo 式 · 气泡旁小时间", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052ac0, 0, arg3);
    return r1;
}

// [0x052ac0..0x052afc] // GlobalBlock struct @ 0x73b588 | Keys: DYInsDYskinChatTgSmallTime | Refs: TKKSConfig
DYVal __global_block_invoke_0x052ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatTgSmallTime", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramSmallTimeEnabled:), r1);
    return r2;
}

// [0x052afc..0x052b30] // GlobalBlock struct @ 0x73b528 | Keys: DYInsDYskinChatTgBubbleMargin
DYVal __global_block_invoke_0x052afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgBubbleMargin", @"Duo 式 · 气泡边距", @"4 ~ 60pt，默认 12pt。气泡外侧边到屏幕边缘的距离，收窄原生头像列留下的大片空位；调到 56pt 左右接近原生缩进。", 4);
}

// [0x052b30..0x052b68] // GlobalBlock struct @ 0x73b548 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramBubbleMargin:), arg2);
    return r1;
}

// [0x052b68..0x052b9c] // GlobalBlock struct @ 0x73b4e8 | Keys: DYInsDYskinChatTgMsgSpacing
DYVal __global_block_invoke_0x052b68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgMsgSpacing", @"Duo 式 · 消息间距", @"0 ~ 24pt，默认 0pt。组内气泡在原生间距之上再加的额外间隔。", 0);
}

// [0x052b9c..0x052bd4] // GlobalBlock struct @ 0x73b508 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052b9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramMessageSpacing:), arg2);
    return r1;
}

// [0x052bd4..0x052c0c] // GlobalBlock struct @ 0x73b4a8 | Keys: DYInsDYskinChatTgGroupSpacing
DYVal __global_block_invoke_0x052bd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgGroupSpacing", @"Duo 式 · 组头预留高度", @"24 ~ 56pt，默认 42pt。只加在每组第一条上方。", 24);
}

// [0x052c0c..0x052c44] // GlobalBlock struct @ 0x73b4c8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramGroupSpacing:), arg2);
    return r1;
}

// [0x052c44..0x052ca0] // GlobalBlock struct @ 0x73b448 | Keys: DYInsDYskinChatTgHeaderColor
DYVal __global_block_invoke_0x052c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinChatTgHeaderColor", @"Duo 式 · 组头日期颜色", @"", __global_block_0x052cf0);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x052ca0, @"", __global_block_0x052cf0);
    return r1;
}

// [0x052ca0..0x052cf0] // GlobalBlock struct @ 0x73b488 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(telegramHeaderColorHex));
    r3 = DYMsg(r2, @selector(length));
    return ((r3 == 0) ? DYVal(@"自动" ) : DYVal(r2));
}

// [0x052cf0..0x052d80] // GlobalBlock struct @ 0x73b468 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052cf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(telegramHeaderColorHex));
    r3 = hook_or_fn_0x05259c(arg2, @"Duo 式组头日期颜色", r2, &local_0x8);
    return r1;
}

// [0x052d80..0x052d8c]
DYVal hook_or_fn_0x052d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setTelegramHeaderColorHex:), arg1);
}

// [0x052d8c..0x052dc0] // GlobalBlock struct @ 0x73b408 | Keys: DYInsDYskinChatTgHeaderFont
DYVal __global_block_invoke_0x052d8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgHeaderFont", @"Duo 式 · 组头日期字号", @"10 ~ 16pt，默认 12pt。", 10);
}

// [0x052dc0..0x052df8] // GlobalBlock struct @ 0x73b428 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052dc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramHeaderFontSize:), arg2);
    return r1;
}

// [0x052df8..0x052e50] // GlobalBlock struct @ 0x73b3c8 | Keys: DYInsDYskinChatTgDateFormat
DYVal __global_block_invoke_0x052df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinChatTgDateFormat", @"Duo 式 · 组头日期格式", @[@"Dec 15 周二", @"12月15日 周二", @"2026-12-15"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052e50, @[@"Dec 15 周二", @"12月15日 周二", @"2026-12-15"], arg3);
    return r1;
}

// [0x052e50..0x052e8c] // GlobalBlock struct @ 0x73b3e8 | Keys: DYInsDYskinChatTgDateFormat | Refs: TKKSConfig
DYVal __global_block_invoke_0x052e50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinChatTgDateFormat", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramDateFormat:), r1);
    return r2;
}

// [0x052e8c..0x052ee4] // GlobalBlock struct @ 0x73b388 | Keys: DYInsDYskinChatTgAvatarAlign
DYVal __global_block_invoke_0x052e8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinChatTgAvatarAlign", @"Duo 式 · 组头头像对齐", @[@"贴边·正下方", @"贴边·正上方", @"气泡对齐·正上方", @"气泡对齐·正下方"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052ee4, @[@"贴边·正下方", @"贴边·正上方", @"气泡对齐·正上方", @"气泡对齐·正下方"], arg3);
    return r1;
}

// [0x052ee4..0x052f20] // GlobalBlock struct @ 0x73b3a8 | Keys: DYInsDYskinChatTgAvatarAlign | Refs: TKKSConfig
DYVal __global_block_invoke_0x052ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinChatTgAvatarAlign", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramAvatarAlign:), r1);
    return r2;
}

// [0x052f20..0x052f58] // GlobalBlock struct @ 0x73b348 | Keys: DYInsDYskinChatTgAvatarSize
DYVal __global_block_invoke_0x052f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgAvatarSize", @"Duo 式 · 组头头像大小", @"28 ~ 48pt，默认 36pt。", 28);
}

// [0x052f58..0x052f90] // GlobalBlock struct @ 0x73b368 | Refs: TKKSConfig
DYVal __global_block_invoke_0x052f58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramAvatarSize:), arg2);
    return r1;
}

// [0x052f90..0x052fe8] // GlobalBlock struct @ 0x73b308 | Keys: DYInsDYskinChatTgAvatarShapeMode
DYVal __global_block_invoke_0x052f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinChatTgAvatarShapeMode", @"Duo 式 · 组头头像形状", @[@"方角", @"圆角"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x052fe8, @[@"方角", @"圆角"], arg3);
    return r1;
}

// [0x052fe8..0x053024] // GlobalBlock struct @ 0x73b328 | Keys: DYInsDYskinChatTgAvatarShapeMode | Refs: TKKSConfig
DYVal __global_block_invoke_0x052fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinChatTgAvatarShapeMode", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramAvatarShapeMode:), r1);
    return r2;
}

// [0x053024..0x05305c] // GlobalBlock struct @ 0x73b2c8 | Keys: DYInsDYskinChatTgAvatarShape
DYVal __global_block_invoke_0x053024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinChatTgAvatarShape", @"Duo 式 · 组头头像圆角", @"4 ~ 14pt，默认 9pt（约边长 1/4）。方角模式下生效。", 4);
}

// [0x05305c..0x053090] // GlobalBlock struct @ 0x73b2e8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x05305c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setTelegramAvatarShape:), arg1);
    return r1;
}

// [0x053090..0x0530e4] // GlobalBlock struct @ 0x73b288 | Keys: DYInsDYskinChatTgGroupHeader
DYVal __global_block_invoke_0x053090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatTgGroupHeader", @"Duo 式 · 消息组头", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0530e4, 0, arg3);
    return r1;
}

// [0x0530e4..0x053120] // GlobalBlock struct @ 0x73b2a8 | Keys: DYInsDYskinChatTgGroupHeader | Refs: TKKSConfig
DYVal __global_block_invoke_0x0530e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatTgGroupHeader", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setTelegramGroupHeaderEnabled:), r1);
    return r2;
}

// [0x053120..0x053174] // GlobalBlock struct @ 0x73b248 | Keys: DYInsDYskinChatInputMarquee
DYVal __global_block_invoke_0x053120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatInputMarquee", @"输入框跑马灯", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x053174, 0, arg3);
    return r1;
}

// [0x053174..0x0531b0] // GlobalBlock struct @ 0x73b268 | Keys: DYInsDYskinChatInputMarquee | Refs: TKKSConfig
DYVal __global_block_invoke_0x053174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatInputMarquee", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChatInputMarqueeEnabled:), r1);
    return r2;
}

// [0x0531b0..0x053204] // GlobalBlock struct @ 0x73b208 | Keys: DYInsDYskinChatNicknameMarquee
DYVal __global_block_invoke_0x0531b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatNicknameMarquee", @"昵称跑马灯", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x053204, 0, arg3);
    return r1;
}

// [0x053204..0x053240] // GlobalBlock struct @ 0x73b228 | Keys: DYInsDYskinChatNicknameMarquee | Refs: TKKSConfig
DYVal __global_block_invoke_0x053204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatNicknameMarquee", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChatNicknameMarqueeEnabled:), r1);
    return r2;
}

// [0x053240..0x053294] // GlobalBlock struct @ 0x73b1c8 | Keys: DYInsDYskinChatHideQuickBar
DYVal __global_block_invoke_0x053240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatHideQuickBar", @"隐藏聊天底部快捷栏", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x053294, 0, arg3);
    return r1;
}

// [0x053294..0x0532d0] // GlobalBlock struct @ 0x73b1e8 | Keys: DYInsDYskinChatHideQuickBar | Refs: TKKSConfig
DYVal __global_block_invoke_0x053294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatHideQuickBar", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChatHideQuickActionBar:), r1);
    return r2;
}

// [0x0532d0..0x053324] // GlobalBlock struct @ 0x73b188 | Keys: DYInsDYskinChatHidePushGuide
DYVal __global_block_invoke_0x0532d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatHidePushGuide", @"隐藏聊天通知引导条", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x053324, 0, arg3);
    return r1;
}

// [0x053324..0x053360] // GlobalBlock struct @ 0x73b1a8 | Keys: DYInsDYskinChatHidePushGuide | Refs: TKKSConfig
DYVal __global_block_invoke_0x053324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatHidePushGuide", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChatHidePushGuide:), r1);
    return r2;
}

// [0x053360..0x0533bc] // GlobalBlock struct @ 0x73b128 | Keys: DYInsDYskinChatTimelineNickColor
DYVal __global_block_invoke_0x053360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinChatTimelineNickColor", @"时间轴昵称自定义颜色", @"", __global_block_0x05340c);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x0533bc, @"", __global_block_0x05340c);
    return r1;
}

// [0x0533bc..0x05340c] // GlobalBlock struct @ 0x73b168 | Refs: TKKSConfig
DYVal __global_block_invoke_0x0533bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatTimelineNicknameColorHex));
    r3 = DYMsg(r2, @selector(length));
    return ((r3 == 0) ? DYVal(@"自动" ) : DYVal(r2));
}

// [0x05340c..0x05349c] // GlobalBlock struct @ 0x73b148 | Refs: TKKSConfig
DYVal __global_block_invoke_0x05340c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(chatTimelineNicknameColorHex));
    r3 = hook_or_fn_0x05259c(arg2, @"时间轴昵称自定义颜色", r2, &local_0x8);
    return r1;
}

// [0x05349c..0x0534a8]
DYVal hook_or_fn_0x05349c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setChatTimelineNicknameColorHex:), arg1);
}

// [0x0534a8..0x0534fc] // GlobalBlock struct @ 0x73b0e8 | Keys: DYInsDYskinChatTimelineAxis
DYVal __global_block_invoke_0x0534a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatTimelineAxis", @"聊天时间轴纵线", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0534fc, 0, arg3);
    return r1;
}

// [0x0534fc..0x053538] // GlobalBlock struct @ 0x73b108 | Keys: DYInsDYskinChatTimelineAxis | Refs: TKKSConfig
DYVal __global_block_invoke_0x0534fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinChatTimelineAxis", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChatShowTimelineAxisLine:), r1);
    return r2;
}

// [0x053538..0x0535c4] // GlobalBlock struct @ 0x73b0a8 | Keys: DYInsDYskinChatStyle
DYVal __global_block_invoke_0x053538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinChatStyle", @"聊天对话装扮与预览", @"", &local_0x28);
    r2 = hook_or_fn_0x4c3128(r1, &local_0x0, @"", &local_0x28);
    return r1;
}

// [0x0535c4..0x053664] // Keys: DYInsDYskinChatStyle | Refs: DIDYskinPresetPreviewVC
DYVal hook_or_fn_0x0535c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg2) goto label_0x053658;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinChatStyle", arg1, arg2, arg3);
    if (((r1 >> 63) & 1)) goto label_0x0535f8;
    r2 = DYMsg(arg0[0x20], @selector(count));
    goto label_0x0535fc;

label_0x0535f8: ;
    r3 = DYMsg(DYMsg(objc_getClass("DIDYskinPresetPreviewVC"), @selector(alloc)), @selector(initWithTitle:kind:options:selectedIndex:onApply:), @"聊天对话装扮与预览", 4, arg0[0x20], 0, __global_block_0x0536d0);
    r4 = DYMsg(arg2, @selector(navigationController));
    if (!r4) goto label_0x053650;
    r5 = DYMsg(arg2, @selector(navigationController));
    r6 = DYMsg(r5, @selector(pushViewController:animated:), r3, 1);
    goto label_0x053654;
    r7 = DYMsg(r5, @selector(presentViewController:animated:completion:), r3, 1, 0);

label_0x053658: ;
    return arg2;

label_0x0535fc: ;
label_0x053650: ;
label_0x053654: ;
    return (DYVal)DYVal();
}

// [0x053664..0x0536d0] // Keys: DYInsDYskinChatStyle
DYVal hook_or_fn_0x053664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinChatStyle", arg1, arg2, arg3);
    if (((r1 >> 63) & 1)) goto label_0x053690;
    r2 = DYMsg(arg0[0x20], @selector(count));
    goto label_0x053694;

label_0x053690: ;
    r3 = DYMsg(arg0[0x20], @selector(count));
    if (0 >= r3) goto label_0x0536bc;
    r4 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    goto label_0x0536c8;

label_0x0536bc: ;
    r5 = DYMsg(v0, @selector(firstObject));

label_0x0536c8: ;
    return v0;

label_0x053694: ;
    return (DYVal)DYVal();
}

// [0x0536d0..0x053760] // GlobalBlock struct @ 0x73b0c8 | Keys: DYInsDYskinChatStyle | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x0536d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg1, @"DYInsDYskinChatStyle");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setChatMessageStyleEnabled:), 1);
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(setChatStyle:), arg1);
    return hook_or_fn_0x4b5278(r7, arg1, arg1, @"DYInsDYskinChatStyle");
}

// [0x053760..0x0537cc] // GlobalBlock struct @ 0x73b068 | Keys: DYInsDYskinChatEnabled
DYVal __global_block_invoke_0x053760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinChatEnabled", @"开启聊天页液态装扮", 0, arg3);
    r2 = hook_or_fn_0x4c3048(r1, @"冲突提示", @"开启后将自动关闭 Liquid Glass 聊天页液态玻璃与居中显示聊天头像，避免叠加冲突。", arg3);
    r3 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0537cc, @"开启后将自动关闭 Liquid Glass 聊天页液态玻璃与居中显示聊天头像，避免叠加冲突。", arg3);
    return r1;
}

// [0x0537cc..0x053938] // GlobalBlock struct @ 0x73b088 | Keys: DYInsChatInputGlass, DYInsChatTopCenter, DYInsDYskinChatEnabled | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x0537cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30;
    r1 = hook_or_fn_0x05115c(v30, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsDYskinChatEnabled", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x053864;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(boolForKey:), @"DYInsChatInputGlass");
    r5 = DYMsg(r3, @selector(integerForKey:), @"DYInsChatTopCenter");
    if ((r4 & 1)) goto label_0x0538a8;
    if (r5 == 1) goto label_0x0538a8;
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(setChatGlassEnabled:), 1);
    r8 = hook_or_fn_0x4b5278(r6, arg1, 1, arg3);
    r9 = hook_or_fn_0x37222c(@"聊天页液态装扮", 1, 1, arg3);
    goto label_0x05392c;
    r10 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r11 = DYMsg(r10, @selector(setChatGlassEnabled:), 0);
    r12 = hook_or_fn_0x4b5278(r10, 1, 0, arg3);
    return hook_or_fn_0x37222c(@"聊天页液态装扮", 0, 0, arg3);

label_0x0538a8: ;
    r13 = hook_or_fn_0x4c3bac(@"DySkin 聊天页液态装扮", ((r6 != 0) ? ((v0 == 1) ? DYVal(@"聊天页液态玻璃与居中显示聊天头像" ) : DYVal(@"聊天页液态玻璃")) : @"居中显示聊天头像"), &local_0x28, &local_0x0);
    return r10;

label_0x053864: ;
label_0x05392c: ;
    return (DYVal)DYVal();
}

// [0x053938..0x0539f0] // Keys: DYInsChatInputGlass, DYInsChatInputGlassClear, DYInsChatTopCenter | Refs: TKKSConfig
DYVal hook_or_fn_0x053938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsChatInputGlass");
    r2 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsChatInputGlassClear");
    r3 = DYMsg(@"DYInsChatInputGlass", @selector(stringByAppendingString:), @".DISeg");
    r4 = DYMsg(arg0[0x20], @selector(setInteger:forKey:), 0, r3);
    r5 = DYMsg(arg0[0x20], @selector(setInteger:forKey:), 0, @"DYInsChatTopCenter");
    r6 = DYMsg(arg0[0x20], @selector(synchronize));
    r7 = hook_or_fn_0x4e4ed8(r6, arg1, 0, @"DYInsChatTopCenter");
    r8 = hook_or_fn_0x027b74(r7, arg1, 0, @"DYInsChatTopCenter");
    r9 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(setChatGlassEnabled:), 1);
    r11 = hook_or_fn_0x4b5278(r9, arg1, 1, @"DYInsChatTopCenter");
    return hook_or_fn_0x37222c(@"聊天页液态装扮", 1, 1, @"DYInsChatTopCenter");
}

// [0x0539f0..0x053a34] // Keys: DYInsDYskinChatEnabled | Refs: TKKSConfig
DYVal hook_or_fn_0x0539f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(setBool:forKey:), 0, @"DYInsDYskinChatEnabled");
    r2 = DYMsg(arg0[0x20], @selector(synchronize));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setChatGlassEnabled:), 0);
    return hook_or_fn_0x4b5278(r3, arg1, 0, @"DYInsDYskinChatEnabled");
}

// [0x053a34..0x053a58] // GlobalBlock struct @ 0x73b028 | Keys: DYInsDYskinMsgCardStudio
DYVal __global_block_invoke_0x053a34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinMsgCardStudio", @"消息页卡片工坊", @"自定义卡片", __global_block_0x053a58);
}

// [0x053a58..0x053adc] // GlobalBlock struct @ 0x73b048 | Refs: TKKSCardStudioViewController, UINavigationController
DYVal __global_block_invoke_0x053a58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg2) goto label_0x053ad0;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSCardStudioViewController"), @selector(alloc)), @selector(init));
    r2 = DYMsg(arg2, @selector(navigationController));
    if (!r2) goto label_0x053aac;
    r3 = DYMsg(arg2, @selector(navigationController));
    r4 = DYMsg(r3, @selector(pushViewController:animated:), r1, 1);
    goto label_0x053ac8;

label_0x053aac: ;
    r5 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r1);
    r6 = DYMsg(r5, @selector(setModalPresentationStyle:), 0);
    r7 = DYMsg(arg2, @selector(presentViewController:animated:completion:), r5, 1, 0);

label_0x053ad0: ;
    return arg2;

label_0x053ac8: ;
    return (DYVal)DYVal();
}

// [0x053adc..0x053b38] // GlobalBlock struct @ 0x73afc8 | Keys: DYInsDYskinMsgInteractIcon
DYVal __global_block_invoke_0x053adc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinMsgInteractIcon", @"互动消息图标", @"", __global_block_0x053b98);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x053b38, @"", __global_block_0x053b98);
    return r1;
}

// [0x053b38..0x053b98] // GlobalBlock struct @ 0x73b008 | Refs: TKKSConfig
DYVal __global_block_invoke_0x053b38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageInteractIconImage));
    return ((r2 == 0) ? DYVal(@"默认" ) : DYVal(@"已设置"));
}

// [0x053b98..0x053bac] // GlobalBlock struct @ 0x73afe8
DYVal __global_block_invoke_0x053b98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x053bac(arg2, @"互动消息图标", 1, arg3);
}

// [0x053bac..0x053bb4]
DYVal hook_or_fn_0x053bac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x053bb4(arg0, arg1, arg2, 0);
}

// [0x053bb4..0x053d9c] // Refs: DAIInsDialogAction, DAITheme, NSArray, TKKSConfig
DYVal hook_or_fn_0x053bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x38, local_0x78;
    DYVal stack_chk_guard, v0;
    if (!arg0) goto label_0x053d7c;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    if (!(arg2 & 1)) goto label_0x053c0c;
    r2 = DYMsg(r1, @selector(messageInteractIconImage));
    goto label_0x053c18;

label_0x053c0c: ;
    r3 = DYMsg(v0, @selector(messageDressIconImage));
    if (!r3) goto label_0x053d60;
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"更换图标", 0, &local_0x38);
    r5 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复默认", 2, &local_0x0);
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 3);
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg0, @"sparkles", arg1, @"当前已设置自定义图标，可更换图片或恢复默认。", r7);
    goto label_0x053d68;
    r9 = (DYVal(&local_0x38[0x10]))(&local_0x38, arg0, @"sparkles");
    if (stack_chk_guard != &local_0x38[0x10]) goto label_0x053d98;
    return arg0;

label_0x053d98: ;

label_0x053c18: ;
label_0x053d60: ;
label_0x053d68: ;
label_0x053d7c: ;
    return (DYVal)DYVal();
}

// [0x053d9c..0x053e04]
DYVal hook_or_fn_0x053d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v20, v21;
    r1 = hook_or_fn_0x04f37c(v20, &local_0x8, arg2, arg3);
    return v21;
}

// [0x053e04..0x053e54]
DYVal hook_or_fn_0x053e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (arg0[0x30] != 1) goto label_0x053e2c;
    r1 = DYMsg(arg0[0x20], @selector(saveMessageInteractIconImage:), 0);
    goto label_0x053e34;

label_0x053e2c: ;
    r2 = DYMsg(v0, @selector(saveMessageDressIconImage:), 0);

label_0x053e34: ;
    r3 = hook_or_fn_0x4b5278();
    if (!arg0[0x28]) goto label_0x053e4c;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10]);

label_0x053e4c: ;
    return v0;
}

// [0x053e54..0x053ea0]
DYVal hook_or_fn_0x053e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2;
    if (!arg1) goto label_0x053e94;
    if (arg0[0x30] != 1) goto label_0x053e80;
    r1 = DYMsg(arg0[0x20], @selector(saveMessageInteractIconImage:), arg1);
    goto label_0x053e84;

label_0x053e80: ;
    r2 = DYMsg(v0, @selector(saveMessageDressIconImage:), v2);

label_0x053e84: ;
    r3 = hook_or_fn_0x4b5278();
    if (!arg0[0x28]) goto label_0x053e94;
    return (arg0[0x28][0x10])(arg0[0x28]);

label_0x053e94: ;
    return arg1;
}

// [0x053ea0..0x053efc] // GlobalBlock struct @ 0x73af68 | Keys: DYInsDYskinMsgDressIcon
DYVal __global_block_invoke_0x053ea0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinMsgDressIcon", @"消息页装扮图标", @"", __global_block_0x053f5c);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x053efc, @"", __global_block_0x053f5c);
    return r1;
}

// [0x053efc..0x053f5c] // GlobalBlock struct @ 0x73afa8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x053efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageDressIconImage));
    return ((r2 == 0) ? DYVal(@"默认" ) : DYVal(@"已设置"));
}

// [0x053f5c..0x053f70] // GlobalBlock struct @ 0x73af88
DYVal __global_block_invoke_0x053f5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x053bac(arg2, @"消息页装扮图标", 0, arg3);
}

// [0x053f70..0x053fc4] // GlobalBlock struct @ 0x73af28 | Keys: DYInsDYskinMsgShowCountdown
DYVal __global_block_invoke_0x053f70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMsgShowCountdown", @"看板显示见面倒计时", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x053fc4, 0, arg3);
    return r1;
}

// [0x053fc4..0x054000] // GlobalBlock struct @ 0x73af48 | Keys: DYInsDYskinMsgShowCountdown | Refs: TKKSConfig
DYVal __global_block_invoke_0x053fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinMsgShowCountdown", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setShowCountdownBar:), r1);
    return r2;
}

// [0x054000..0x054054] // GlobalBlock struct @ 0x73aee8 | Keys: DYInsDYskinMsgShowCouple
DYVal __global_block_invoke_0x054000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMsgShowCouple", @"看板显示纪念日卡片", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054054, 0, arg3);
    return r1;
}

// [0x054054..0x054090] // GlobalBlock struct @ 0x73af08 | Keys: DYInsDYskinMsgShowCouple | Refs: TKKSConfig
DYVal __global_block_invoke_0x054054(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinMsgShowCouple", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setShowCoupleCard:), r1);
    return r2;
}

// [0x054090..0x0540e4] // GlobalBlock struct @ 0x73aea8 | Keys: DYInsDYskinMsgShowBoardPieces
DYVal __global_block_invoke_0x054090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMsgShowBoardPieces", @"看板显示 Pieces 相册", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0540e4, 0, arg3);
    return r1;
}

// [0x0540e4..0x054120] // GlobalBlock struct @ 0x73aec8 | Keys: DYInsDYskinMsgShowBoardPieces | Refs: TKKSConfig
DYVal __global_block_invoke_0x0540e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinMsgShowBoardPieces", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setShowBoardPiecesCard:), r1);
    return r2;
}

// [0x054120..0x054174] // GlobalBlock struct @ 0x73ae68 | Keys: DYInsDYskinMsgShowDaily
DYVal __global_block_invoke_0x054120(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMsgShowDaily", @"看板显示好友日常", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054174, 0, arg3);
    return r1;
}

// [0x054174..0x0541b0] // GlobalBlock struct @ 0x73ae88 | Keys: DYInsDYskinMsgShowDaily | Refs: TKKSConfig
DYVal __global_block_invoke_0x054174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinMsgShowDaily", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setShowDailySkylightCard:), r1);
    return r2;
}

// [0x0541b0..0x054204] // GlobalBlock struct @ 0x73ae28 | Keys: DYInsDYskinMsgBubbleGravity
DYVal __global_block_invoke_0x0541b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMsgBubbleGravity", @"气泡墙重力晃动", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054204, 0, arg3);
    return r1;
}

// [0x054204..0x054240] // GlobalBlock struct @ 0x73ae48 | Keys: DYInsDYskinMsgBubbleGravity | Refs: TKKSConfig
DYVal __global_block_invoke_0x054204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinMsgBubbleGravity", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setBubbleWallGravityEnabled:), r1);
    return r2;
}

// [0x054240..0x054294] // GlobalBlock struct @ 0x73ade8 | Keys: DYInsDYskinMsgBubbleWall
DYVal __global_block_invoke_0x054240(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMsgBubbleWall", @"显示好友气泡墙", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054294, 0, arg3);
    return r1;
}

// [0x054294..0x0542d0] // GlobalBlock struct @ 0x73ae08 | Keys: DYInsDYskinMsgBubbleWall | Refs: TKKSConfig
DYVal __global_block_invoke_0x054294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinMsgBubbleWall", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setShowBubbleWall:), r1);
    return r2;
}

// [0x0542d0..0x05435c] // GlobalBlock struct @ 0x73ada8 | Keys: DYInsDYskinMsgBoardCardStyle
DYVal __global_block_invoke_0x0542d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinMsgBoardCardStyle", @"手账主题卡片样式", @"", &local_0x28);
    r2 = hook_or_fn_0x4c3128(r1, &local_0x0, @"", &local_0x28);
    return r1;
}

// [0x05435c..0x0543e4] // Keys: DYInsDYskinMsgBoardCardStyle | Refs: DIDYskinPresetPreviewVC
DYVal hook_or_fn_0x05435c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x0543d8;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinMsgBoardCardStyle", arg1, arg2, arg3);
    r2 = DYMsg(DYMsg(objc_getClass("DIDYskinPresetPreviewVC"), @selector(alloc)), @selector(initWithTitle:kind:options:selectedIndex:onApply:), @"手账主题卡片样式", 1, arg0[0x20], r1, __global_block_0x054438);
    r3 = DYMsg(arg2, @selector(navigationController));
    if (!r3) goto label_0x0543d0;
    r4 = DYMsg(arg2, @selector(navigationController));
    r5 = DYMsg(r4, @selector(pushViewController:animated:), r2, 1);
    goto label_0x0543d4;
    r6 = DYMsg(r4, @selector(presentViewController:animated:completion:), r2, 1, 0);

label_0x0543d8: ;
    return arg2;

label_0x0543d0: ;
label_0x0543d4: ;
    return (DYVal)DYVal();
}

// [0x0543e4..0x054438] // Keys: DYInsDYskinMsgBoardCardStyle
DYVal hook_or_fn_0x0543e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinMsgBoardCardStyle", arg1, arg2, arg3);
    if (((r1 >> 63) & 1)) goto label_0x054420;
    r2 = DYMsg(arg0[0x20], @selector(count));
    if (r1 >= r2) goto label_0x054420;
    r3 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), r1);
    goto label_0x054430;

label_0x054420: ;
    r4 = DYMsg(arg0[0x20], @selector(firstObject));

label_0x054430: ;
    return v0;
}

// [0x054438..0x0544a8] // GlobalBlock struct @ 0x73adc8 | Keys: DYInsDYskinMsgBoardCardStyle | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x054438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg1, @"DYInsDYskinMsgBoardCardStyle");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setBoardCardStyle:), arg1);
    return hook_or_fn_0x4b5278(r5, arg1, arg1, @"DYInsDYskinMsgBoardCardStyle");
}

// [0x0544a8..0x054534] // GlobalBlock struct @ 0x73ad68 | Keys: DYInsDYskinMsgListStyle
DYVal __global_block_invoke_0x0544a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinMsgListStyle", @"消息列表样式", @"", &local_0x28);
    r2 = hook_or_fn_0x4c3128(r1, &local_0x0, @"", &local_0x28);
    return r1;
}

// [0x054534..0x0545d4] // Refs: DIDYskinPresetPreviewVC, TKKSConfig
DYVal hook_or_fn_0x054534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg2) goto label_0x0545c8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageListStyle));
    r3 = DYMsg(DYMsg(objc_getClass("DIDYskinPresetPreviewVC"), @selector(alloc)), @selector(initWithTitle:kind:options:selectedIndex:onApply:), @"消息列表样式", 5, arg0[0x20], r2, __global_block_0x05463c);
    r4 = DYMsg(arg2, @selector(navigationController));
    if (!r4) goto label_0x0545c0;
    r5 = DYMsg(arg2, @selector(navigationController));
    r6 = DYMsg(r5, @selector(pushViewController:animated:), r3, 1);
    goto label_0x0545c4;
    r7 = DYMsg(r5, @selector(presentViewController:animated:completion:), r3, 1, 0);

label_0x0545c8: ;
    return arg2;

label_0x0545c0: ;
label_0x0545c4: ;
    return (DYVal)DYVal();
}

// [0x0545d4..0x05463c] // Refs: TKKSConfig
DYVal hook_or_fn_0x0545d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageListStyle));
    if (((r2 >> 63) & 1)) goto label_0x054624;
    r3 = DYMsg(arg0[0x20], @selector(count));
    if (r2 >= r3) goto label_0x054624;
    r4 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), r2);
    goto label_0x054634;

label_0x054624: ;
    r5 = DYMsg(arg0[0x20], @selector(firstObject));

label_0x054634: ;
    return v0;
}

// [0x05463c..0x0546ac] // GlobalBlock struct @ 0x73ad88 | Keys: DYInsDYskinMsgListStyle | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x05463c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg1, @"DYInsDYskinMsgListStyle");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setMessageListStyle:), arg1);
    return hook_or_fn_0x4b5278(r5, arg1, arg1, @"DYInsDYskinMsgListStyle");
}

// [0x0546ac..0x054738] // GlobalBlock struct @ 0x73acf8 | Keys: DYInsDYskinMsgHeaderMode
DYVal __global_block_invoke_0x0546ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinMsgHeaderMode", @"消息列表顶部卡片与预览", @"", &local_0x28);
    r2 = hook_or_fn_0x4c3128(r1, &local_0x0, @"", &local_0x28);
    return r1;
}

// [0x054738..0x0547c0] // Keys: DYInsDYskinMsgHeaderMode | Refs: DIDYskinPresetPreviewVC
DYVal hook_or_fn_0x054738(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg2) goto label_0x0547b4;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinMsgHeaderMode", arg1, arg2, arg3);
    r2 = DYMsg(DYMsg(objc_getClass("DIDYskinPresetPreviewVC"), @selector(alloc)), @selector(initWithTitle:kind:options:selectedIndex:onApply:), @"消息列表顶部卡片与预览", 0, arg0[0x20], r1, __global_block_0x054814);
    r3 = DYMsg(arg2, @selector(navigationController));
    if (!r3) goto label_0x0547ac;
    r4 = DYMsg(arg2, @selector(navigationController));
    r5 = DYMsg(r4, @selector(pushViewController:animated:), r2, 1);
    goto label_0x0547b0;
    r6 = DYMsg(r4, @selector(presentViewController:animated:completion:), r2, 1, 0);

label_0x0547b4: ;
    return arg2;

label_0x0547ac: ;
label_0x0547b0: ;
    return (DYVal)DYVal();
}

// [0x0547c0..0x054814] // Keys: DYInsDYskinMsgHeaderMode
DYVal hook_or_fn_0x0547c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinMsgHeaderMode", arg1, arg2, arg3);
    if (((r1 >> 63) & 1)) goto label_0x0547fc;
    r2 = DYMsg(arg0[0x20], @selector(count));
    if (r1 >= r2) goto label_0x0547fc;
    r3 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), r1);
    goto label_0x05480c;

label_0x0547fc: ;
    r4 = DYMsg(arg0[0x20], @selector(firstObject));

label_0x05480c: ;
    return v0;
}

// [0x054814..0x054884] // GlobalBlock struct @ 0x73ad18 | Keys: DYInsDYskinMsgHeaderMode | Refs: NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x054814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setInteger:forKey:), arg1, @"DYInsDYskinMsgHeaderMode");
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(synchronize));
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(setHeaderMode:), arg1);
    return hook_or_fn_0x4b5278(r5, arg1, arg1, @"DYInsDYskinMsgHeaderMode");
}

// [0x054884..0x0548e8] // GlobalBlock struct @ 0x73acb8 | Keys: DYInsDYskinMsgEnabled
DYVal __global_block_invoke_0x054884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMsgEnabled", @"开启消息页装扮", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0548e8, 0, arg3);
    r3 = hook_or_fn_0x4c31dc(r2, __global_block_0x0548e8, 0, arg3);
    return r1;
}

// [0x0548e8..0x054928] // GlobalBlock struct @ 0x73acd8 | Keys: DYInsDYskinMsgEnabled | Refs: TKKSConfig
DYVal __global_block_invoke_0x0548e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x05115c(arg0, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsDYskinMsgEnabled", arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setEnabled:), r2);
    return hook_or_fn_0x4b5278(r3, arg1, r2, arg3);
}

// [0x054928..0x05497c]
DYVal hook_or_fn_0x054928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v20, v21;
    r1 = hook_or_fn_0x4acd28(arg2, v20, &local_0x8, arg3);
    return v21;
}

// [0x05497c..0x054a18] // Refs: DKPromptContent, NSString, TKKSConfig
DYVal hook_or_fn_0x05497c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = hook_or_fn_0x4accec(arg0[0x20], arg1, arg2, arg3);
    if (!r1) goto label_0x054a10;
    r2 = hook_or_fn_0x4acdc0(arg0[0x20], arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(notifyChange));
    r5 = hook_or_fn_0x4b5278(r3, arg1, arg2, arg3);
    r6 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已清除%@");
    r8 = DYMsg(r6, @selector(setTitle:), r7);
    r9 = DYMsg(r6, @selector(setTone:), 2);
    r10 = hook_or_fn_0x02e570(r6, 0, @"dyins.icon.slot", arg3);
    return r6;

label_0x054a10: ;
    return v0;
}

// [0x054a18..0x054a9c] // Refs: DKPromptContent, NSString, TKKSConfig
DYVal hook_or_fn_0x054a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    if (!arg1) goto label_0x054a98;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    r3 = hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已更新%@");
    r6 = DYMsg(r4, @selector(setTitle:), r5);
    r7 = DYMsg(r4, @selector(setSubtitle:), @"长按此项可清除");
    r8 = DYMsg(r4, @selector(setTone:), 2);
    r9 = hook_or_fn_0x02e570(r4, 0, @"dyins.icon.slot", arg3);
    return r4;

label_0x054a98: ;
    return v0;
}

// [0x054a9c..0x054ac0] // GlobalBlock struct @ 0x73ac78 | Keys: DYInsDYskinHomeRailLiveAdjust
DYVal __global_block_invoke_0x054a9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinHomeRailLiveAdjust", @"右侧互动栏实时调节（XY/缩放/透明）", @"实时微调", __global_block_0x054ac0);
}

// [0x054ac0..0x054ac8] // GlobalBlock struct @ 0x73ac98
DYVal __global_block_invoke_0x054ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4593dc(arg2, arg1, arg2, arg3);
}

// [0x054ac8..0x054afc] // GlobalBlock struct @ 0x73ac38 | Keys: DYInsDYskinHomeRailVerticalOffset
DYVal __global_block_invoke_0x054ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinHomeRailVerticalOffset", @"互动栏纵向偏移", @"负值向上移动，正值向下移动（-100 ~ +100 pt）。", -100);
}

// [0x054afc..0x054b30] // GlobalBlock struct @ 0x73ac58 | Refs: TKKSConfig
DYVal __global_block_invoke_0x054afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setHomeRailVerticalOffset:), arg1);
    return r1;
}

// [0x054b30..0x054b60] // GlobalBlock struct @ 0x73abf8 | Keys: DYInsDYskinHomeRailAutoCollapseSec
DYVal __global_block_invoke_0x054b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinHomeRailAutoCollapseSec", @"无操作自动收缩时长", @"展开互动栏后无操作超过设定秒数自动弹性收缩贴边（1 ~ 30 秒）。", 1);
}

// [0x054b60..0x054b94] // GlobalBlock struct @ 0x73ac18 | Refs: TKKSConfig
DYVal __global_block_invoke_0x054b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setHomeRailAutoCollapseSeconds:), arg1);
    return r1;
}

// [0x054b94..0x054be8] // GlobalBlock struct @ 0x73abb8 | Keys: DYInsDYskinHomeRailAutoCollapse
DYVal __global_block_invoke_0x054b94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinHomeRailAutoCollapse", @"互动栏自动贴边", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054be8, 0, arg3);
    return r1;
}

// [0x054be8..0x054c24] // GlobalBlock struct @ 0x73abd8 | Keys: DYInsDYskinHomeRailAutoCollapse | Refs: TKKSConfig
DYVal __global_block_invoke_0x054be8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinHomeRailAutoCollapse", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setHomeRailAutoCollapse:), r1);
    return hook_or_fn_0x4b5278(r2, arg1, r1, arg3);
}

// [0x054c24..0x054c7c] // GlobalBlock struct @ 0x73ab78 | Keys: DYInsDYskinHomeRailIconStyle
DYVal __global_block_invoke_0x054c24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinHomeRailIconStyle", @"互动栏图标样式", @[@"原版图标", @"极简线框", @"精致实心", @"灵动双色", @"日系柔笔", @"自定义图标"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054c7c, @[@"原版图标", @"极简线框", @"精致实心", @"灵动双色", @"日系柔笔", @"自定义图标"], arg3);
    return r1;
}

// [0x054c7c..0x054cb8] // GlobalBlock struct @ 0x73ab98 | Keys: DYInsDYskinHomeRailIconStyle | Refs: TKKSConfig
DYVal __global_block_invoke_0x054c7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinHomeRailIconStyle", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setHomeRailIconStyle:), r1);
    return hook_or_fn_0x4b5278(r2, arg1, r1, arg3);
}

// [0x054cb8..0x054d10] // GlobalBlock struct @ 0x73ab38 | Keys: DYInsDYskinHomeRailGlassStyle
DYVal __global_block_invoke_0x054cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinHomeRailGlassStyle", @"互动栏玻璃样式", @[@"关闭", @"长条玻璃", @"独立容器"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054d10, @[@"关闭", @"长条玻璃", @"独立容器"], arg3);
    return r1;
}

// [0x054d10..0x054d4c] // GlobalBlock struct @ 0x73ab58 | Keys: DYInsDYskinHomeRailGlassStyle | Refs: TKKSConfig
DYVal __global_block_invoke_0x054d10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinHomeRailGlassStyle", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setHomeRailGlassStyle:), r1);
    return r2;
}

// [0x054d4c..0x054db0] // GlobalBlock struct @ 0x73aaf8 | Keys: DYInsDYskinHomeRailEnabled
DYVal __global_block_invoke_0x054d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinHomeRailEnabled", @"播放页右侧互动栏液态", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054db0, 0, arg3);
    r3 = hook_or_fn_0x4c31dc(r2, __global_block_0x054db0, 0, arg3);
    return r1;
}

// [0x054db0..0x054e68] // GlobalBlock struct @ 0x73ab18 | Keys: DYInsDYskinHomeRailEnabled, DYInsDYskinHomeRailGlassStyle | Refs: NSNotificationCenter, NSUserDefaults, TKKSConfig
DYVal __global_block_invoke_0x054db0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DKPrefBool(@"DYInsDYskinHomeRailEnabled", arg1, arg2, arg3);
    if (!r1) goto label_0x054e3c;
    r2 = hook_or_fn_0x05115c(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(homeRailGlassStyle));
    if (r4) goto label_0x054e38;
    r5 = DYMsg(r3, @selector(homeRailAutoCollapse));
    if ((r5 & 1)) goto label_0x054e38;
    r6 = DYMsg(r3, @selector(homeRailVerticalOffset));
    if (r6) goto label_0x054e38;
    r7 = DYMsg(r3, @selector(homeRailHasIconChoices));
    if ((r7 & 1)) goto label_0x054e38;
    r8 = DYMsg(r3, @selector(setHomeRailGlassStyle:), 1);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(setInteger:forKey:), 1, @"DYInsDYskinHomeRailGlassStyle");

label_0x054e3c: ;
    r11 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r12 = DYMsg(r11, @selector(postNotificationName:object:), @"TKKSConfigDidChangeNotification", 0);
    return hook_or_fn_0x4b5278(r11, @"TKKSConfigDidChangeNotification", 0);

label_0x054e38: ;
    return (DYVal)DYVal();
}

// [0x054e68..0x054ec0] // GlobalBlock struct @ 0x73aab8 | Keys: DYInsDYskinDockCollapseIcon
DYVal __global_block_invoke_0x054e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinDockCollapseIcon", @"收缩后显示图标", @[@"账号头像", @"首页", @"朋友", @"消息", @"我", @"加号"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054ec0, @[@"账号头像", @"首页", @"朋友", @"消息", @"我", @"加号"], arg3);
    return r1;
}

// [0x054ec0..0x054efc] // GlobalBlock struct @ 0x73aad8 | Keys: DYInsDYskinDockCollapseIcon | Refs: TKKSConfig
DYVal __global_block_invoke_0x054ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinDockCollapseIcon", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockCollapseIcon:), r1);
    return r2;
}

// [0x054efc..0x054f54] // GlobalBlock struct @ 0x73aa78 | Keys: DYInsDYskinDockCollapseSide
DYVal __global_block_invoke_0x054efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinDockCollapseSide", @"收缩后停靠位置", @[@"右侧", @"左侧", @"居中", @"陀螺仪（正向）", @"陀螺仪（反向）"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x054f54, @[@"右侧", @"左侧", @"居中", @"陀螺仪（正向）", @"陀螺仪（反向）"], arg3);
    return r1;
}

// [0x054f54..0x054f90] // GlobalBlock struct @ 0x73aa98 | Keys: DYInsDYskinDockCollapseSide | Refs: TKKSConfig
DYVal __global_block_invoke_0x054f54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinDockCollapseSide", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockCollapseSide:), r1);
    return r2;
}

// [0x054f90..0x054fbc] // GlobalBlock struct @ 0x73aa38 | Keys: DYInsDYskinDockAutoCollapseSec
DYVal __global_block_invoke_0x054f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinDockAutoCollapseSec", @"无操作自动收缩时长", @"底栏无操作超过设定秒数自动弹性收缩为悬浮球（0 秒 = 关闭，1 ~ 30 秒）。", 0);
}

// [0x054fbc..0x054ff0] // GlobalBlock struct @ 0x73aa58 | Refs: TKKSConfig
DYVal __global_block_invoke_0x054fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setDockAutoCollapseSeconds:), arg1);
    return hook_or_fn_0x4b5278(r1, arg1, arg1, arg3);
}

// [0x054ff0..0x055048] // GlobalBlock struct @ 0x73a9f8 | Keys: DYInsDYskinDockFabAction
DYVal __global_block_invoke_0x054ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinDockFabAction", @"头像按钮点击功能", @[@"主页", @"工具箱", @"插件设置", @"无水印保存", @"解析保存", @"搜索"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x055048, @[@"主页", @"工具箱", @"插件设置", @"无水印保存", @"解析保存", @"搜索"], arg3);
    return r1;
}

// [0x055048..0x055084] // GlobalBlock struct @ 0x73aa18 | Keys: DYInsDYskinDockFabAction | Refs: TKKSConfig
DYVal __global_block_invoke_0x055048(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinDockFabAction", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockFabAction:), r1);
    return r2;
}

// [0x055084..0x0550dc] // GlobalBlock struct @ 0x73a9b8 | Keys: DYInsDYskinDockFabMode
DYVal __global_block_invoke_0x055084(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinDockFabMode", @"独立按钮样式", @[@"发布", @"头像", @"搜索", @"隐藏"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0550dc, @[@"发布", @"头像", @"搜索", @"隐藏"], arg3);
    return r1;
}

// [0x0550dc..0x055118] // GlobalBlock struct @ 0x73a9d8 | Keys: DYInsDYskinDockFabMode | Refs: TKKSConfig
DYVal __global_block_invoke_0x0550dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinDockFabMode", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockFabMode:), r1);
    return hook_or_fn_0x4b5278(r2, arg1, r1, arg3);
}

// [0x055118..0x055150] // GlobalBlock struct @ 0x73a978 | Keys: DYInsDYskinDockBlurPercent
DYVal __global_block_invoke_0x055118(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinDockBlurPercent", @"底栏模糊度", @"调节低系统下普通液态底栏的磨砂模糊强度（0% 清透 ~ 100% 浓雾，默认 50%）。", 0);
}

// [0x055150..0x05517c] // GlobalBlock struct @ 0x73a998 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055150(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    return r1;
}

// [0x05517c..0x0551b0] // GlobalBlock struct @ 0x73a938 | Keys: DYInsDYskinDockHeight
DYVal __global_block_invoke_0x05517c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinDockHeight", @"底栏高度调节", @"纵向增高或压薄底栏胶囊与独立按钮高度（-10 ~ +16pt，默认 0pt）。", -10);
}

// [0x0551b0..0x0551dc] // GlobalBlock struct @ 0x73a958 | Refs: TKKSConfig
DYVal __global_block_invoke_0x0551b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    return r1;
}

// [0x0551dc..0x055210] // GlobalBlock struct @ 0x73a8f8 | Keys: DYInsDYskinDockLength
DYVal __global_block_invoke_0x0551dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinDockLength", @"底栏长度调节", @"横向加宽或收窄底栏主胶囊长度（-60 ~ +60pt，默认 0pt）。", -60);
}

// [0x055210..0x05523c] // GlobalBlock struct @ 0x73a918 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    return r1;
}

// [0x05523c..0x055270] // GlobalBlock struct @ 0x73a8b8 | Keys: DYInsDYskinDockScale
DYVal __global_block_invoke_0x05523c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinDockScale", @"底栏整体缩放", @"等比缩放普通液态底栏胶囊与独立按钮（70% ~ 125%，默认 100%）。", 70);
}

// [0x055270..0x05529c] // GlobalBlock struct @ 0x73a8d8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    return r1;
}

// [0x05529c..0x0552c0] // GlobalBlock struct @ 0x73a858 | Keys: DYInsDYskinDockOrder
DYVal __global_block_invoke_0x05529c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinDockOrder", @"底栏排序", @"长按排序", __global_block_0x0552c0);
}

// [0x0552c0..0x0552f8] // GlobalBlock struct @ 0x73a878 | Keys: DYInsDYskinDockOrder
DYVal __global_block_invoke_0x0552c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4abb8c(arg2, @"底栏排序", @"DYInsDYskinDockOrder", @[@"home", @"friends", @"messages", @"profile"]);
}

// [0x0552f8..0x055324] // GlobalBlock struct @ 0x73a898 | Refs: TKKSConfig
DYVal __global_block_invoke_0x0552f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    return r1;
}

// [0x055324..0x05537c] // GlobalBlock struct @ 0x73a818 | Keys: DYInsDYskinDockFabSide
DYVal __global_block_invoke_0x055324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinDockFabSide", @"独立按钮位置", @[@"右侧", @"左侧"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x05537c, @[@"右侧", @"左侧"], arg3);
    return r1;
}

// [0x05537c..0x0553b8] // GlobalBlock struct @ 0x73a838 | Keys: DYInsDYskinDockFabSide | Refs: TKKSConfig
DYVal __global_block_invoke_0x05537c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinDockFabSide", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockFabSide:), r1);
    return r2;
}

// [0x0553b8..0x0553dc] // GlobalBlock struct @ 0x73a7d8 | Keys: DYInsDYskinDockCustomIcons
DYVal __global_block_invoke_0x0553b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinDockCustomIcons", @"底栏自定义图标", @"已展开", __global_block_0x0553dc);
}

// [0x0553dc..0x0553e0] // GlobalBlock struct @ 0x73a7f8
DYVal __global_block_invoke_0x0553dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x0553e0..0x055434]
DYVal hook_or_fn_0x0553e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v20, v21;
    r1 = hook_or_fn_0x4acd28(arg2, v20, &local_0x8, arg3);
    return v21;
}

// [0x055434..0x0554d8] // Refs: DKPromptContent, NSString, TKKSConfig
DYVal hook_or_fn_0x055434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v0;
    r1 = hook_or_fn_0x4accec(arg0[0x20], arg1, arg2, arg3);
    if (!r1) goto label_0x0554d0;
    r2 = hook_or_fn_0x4acdc0(arg0[0x20], arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(notifyChange));
    r5 = hook_or_fn_0x4684d8(r3, arg1, arg2, arg3);
    r6 = hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
    r7 = hook_or_fn_0x4b5278(r6, arg1, arg2, arg3);
    r8 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已清除%@");
    r10 = DYMsg(r8, @selector(setTitle:), r9);
    r11 = DYMsg(r8, @selector(setTone:), 2);
    r12 = hook_or_fn_0x02e570(r8, 0, @"dyins.icon.slot", arg3);
    return r8;

label_0x0554d0: ;
    return v0;
}

// [0x0554d8..0x0555bc] // Keys: DYInsDockCustomIconsEnabled | Refs: DKPromptContent, NSString, NSUserDefaults, TKKSConfig
DYVal hook_or_fn_0x0554d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0;
    if (!arg1) goto label_0x0555b8;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    if ((r2 & 1)) goto label_0x055544;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(setBool:forKey:), 1, @"DYInsDockCustomIconsEnabled");
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(notifyChange));
    r7 = hook_or_fn_0x4684d8(r5, arg1, 1, @"DYInsDockCustomIconsEnabled");
    r8 = hook_or_fn_0x4acb8c(0, arg1, 1, @"DYInsDockCustomIconsEnabled");
    r9 = hook_or_fn_0x4b5278(r8, arg1, 1, @"DYInsDockCustomIconsEnabled");
    r10 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已更新%@");
    r12 = DYMsg(r10, @selector(setTitle:), r11);
    r13 = DYMsg(r10, @selector(setSubtitle:), @"长按此项可清除");
    r14 = DYMsg(r10, @selector(setTone:), 2);
    r15 = hook_or_fn_0x02e570(r10, 0, @"dyins.icon.slot", @"DYInsDockCustomIconsEnabled");
    return r10;

label_0x0555b8: ;
    return v0;

label_0x055544: ;
    return (DYVal)DYVal();
}

// [0x0555bc..0x055610] // GlobalBlock struct @ 0x73a798 | Keys: DYInsDockCustomIconsEnabled
DYVal __global_block_invoke_0x0555bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDockCustomIconsEnabled", @"开启图标自定义", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x055610, 0, arg3);
    return r1;
}

// [0x055610..0x055644] // GlobalBlock struct @ 0x73a7b8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055610(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    r3 = hook_or_fn_0x4684d8(r1, arg1, arg2, arg3);
    r4 = hook_or_fn_0x4acb8c(0, arg1, arg2, arg3);
    return hook_or_fn_0x4b5278(r4, arg1, arg2, arg3);
}

// [0x055644..0x05569c] // GlobalBlock struct @ 0x73a758 | Keys: DYInsDYskinDockIconPreset
DYVal __global_block_invoke_0x055644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinDockIconPreset", @"底栏图标预设", @[@"经典线框", @"极简实心", @"圆润拟态", @"Ins 轻奢风", @"现代胶囊风"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x05569c, @[@"经典线框", @"极简实心", @"圆润拟态", @"Ins 轻奢风", @"现代胶囊风"], arg3);
    return r1;
}

// [0x05569c..0x0556d8] // GlobalBlock struct @ 0x73a778 | Keys: DYInsDYskinDockIconPreset | Refs: TKKSConfig
DYVal __global_block_invoke_0x05569c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinDockIconPreset", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockIconPreset:), r1);
    return r2;
}

// [0x0556d8..0x05572c] // GlobalBlock struct @ 0x73a718 | Keys: DYInsDYskinDockGlow
DYVal __global_block_invoke_0x0556d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinDockGlow", @"底栏跑马灯", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x05572c, 0, arg3);
    return r1;
}

// [0x05572c..0x055770] // GlobalBlock struct @ 0x73a738 | Keys: DYInsDYskinDockGlow | Refs: TKKSConfig
DYVal __global_block_invoke_0x05572c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKPrefBool(@"DYInsDYskinDockGlow", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setHomeDockGlowEnabled:), r1);
    r4 = hook_or_fn_0x4684d8(r2, arg1, r1, arg3);
    return hook_or_fn_0x4acb8c(0, arg1, r1, arg3);
}

// [0x055770..0x0557c4] // GlobalBlock struct @ 0x73a6d8 | Keys: DYInsDYskinDockHideBadges
DYVal __global_block_invoke_0x055770(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinDockHideBadges", @"隐藏悬浮栏角标", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0557c4, 0, arg3);
    return r1;
}

// [0x0557c4..0x055808] // GlobalBlock struct @ 0x73a6f8 | Keys: DYInsDYskinDockHideBadges | Refs: TKKSConfig
DYVal __global_block_invoke_0x0557c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKPrefBool(@"DYInsDYskinDockHideBadges", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockHidesUnreadBadges:), r1);
    r4 = hook_or_fn_0x4684d8(r2, arg1, r1, arg3);
    return hook_or_fn_0x487404(r4, arg1, r1, arg3);
}

// [0x055808..0x055834] // GlobalBlock struct @ 0x73a6b8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    return r1;
}

// [0x055834..0x055888] // GlobalBlock struct @ 0x73a678 | Keys: DYInsDYskinDockShowTitles
DYVal __global_block_invoke_0x055834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinDockShowTitles", @"底栏显示文字标签", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x055888, 0, arg3);
    return r1;
}

// [0x055888..0x0558c4] // GlobalBlock struct @ 0x73a698 | Keys: DYInsDYskinDockShowTitles | Refs: TKKSConfig
DYVal __global_block_invoke_0x055888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinDockShowTitles", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setDockShowsTitles:), r1);
    return hook_or_fn_0x4b5278(r2, arg1, r1, arg3);
}

// [0x0558c4..0x0558ec] // GlobalBlock struct @ 0x73a638 | Keys: DYInsCommentWallpaperBlur
DYVal __global_block_invoke_0x0558c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c420c(@"DYInsCommentWallpaperBlur", @"评论区壁纸模糊度", @"拖动调节评论区自定义壁纸的高斯柔焦模糊度（0% 清晰原图不发白 ~ 100% 柔和散景，默认 0%）", 0);
}

// [0x0558ec..0x055918] // GlobalBlock struct @ 0x73a658 | Refs: TKKSConfig
DYVal __global_block_invoke_0x0558ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(notifyChange));
    return r1;
}

// [0x055918..0x055974] // GlobalBlock struct @ 0x73a5d8 | Keys: DYInsCommentWallpaper
DYVal __global_block_invoke_0x055918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsCommentWallpaper", @"评论区自定义壁纸", @"", __global_block_0x0559b8);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x055974, @"", __global_block_0x0559b8);
    return r1;
}

// [0x055974..0x0559b8] // GlobalBlock struct @ 0x73a618 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomWallpaperForSlot:), 8);
    return ((r2 != 0) ? DYVal(@"已设置" ) : DYVal(@"默认"));
}

// [0x0559b8..0x0559f0] // GlobalBlock struct @ 0x73a5f8
DYVal __global_block_invoke_0x0559b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x05115c(arg2, arg1, arg2, arg3);
    r2 = hook_or_fn_0x0559f0(arg2, @"评论区自定义壁纸", 8, 8);
    return arg2;
}

// [0x0559f0..0x055bb8] // Refs: DAIInsDialogAction, DAITheme, NSArray, TKKSConfig
DYVal hook_or_fn_0x0559f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x38, local_0x78;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x055b9c;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomWallpaperForSlot:), arg2);
    if (!(r2 & 1)) goto label_0x055b54;
    r3 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"更换图片", 0, &local_0x38);
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"恢复默认（清除）", 2, &local_0x0);
    r5 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 3);
    r7 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), arg0, @"photo.artframe", arg1, @"当前已设置自定义壁纸，可更换图片或恢复默认。", r6);
    goto label_0x055b94;
    r8 = hook_or_fn_0x04f37c(arg0, &local_0x78, arg0, @"photo.artframe");

label_0x055b94: ;
    if (stack_chk_guard != v8) goto label_0x055bb4;
    return arg0;

label_0x055bb4: ;

label_0x055b54: ;
label_0x055b9c: ;
    return (DYVal)DYVal();
}

// [0x055bb8..0x055bf4]
DYVal hook_or_fn_0x055bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    if (!arg1) goto label_0x055be8;
    r1 = DYMsg(arg1, @selector(saveWallpaperImage:forSlot:), arg1, arg3);
    if (arg3 == v8) goto label_0x055be4;
    r2 = DYMsg(arg0[0x20], @selector(saveWallpaperImage:forSlot:), arg1, arg3);

label_0x055be4: ;
    r3 = hook_or_fn_0x4b5278();

label_0x055be8: ;
    return arg1;
}

// [0x055bf4..0x055c4c]
DYVal hook_or_fn_0x055bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v20, v21;
    r1 = hook_or_fn_0x04f37c(v20, &local_0x8, arg2, arg3);
    return v21;
}

// [0x055c4c..0x055c84]
DYVal hook_or_fn_0x055c4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(arg0[0x20], @selector(saveWallpaperImage:forSlot:), 0, arg0[0x28]);
    if (arg0[0x28] == v8) goto label_0x055c7c;
    r2 = DYMsg(arg0[0x20], @selector(saveWallpaperImage:forSlot:), 0, arg0[0x28]);

label_0x055c7c: ;
    return hook_or_fn_0x4b5278();
}

// [0x055c84..0x055cc0]
DYVal hook_or_fn_0x055c84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    if (!arg1) goto label_0x055cb4;
    r1 = DYMsg(arg1, @selector(saveWallpaperImage:forSlot:), arg1, arg3);
    if (arg3 == v8) goto label_0x055cb0;
    r2 = DYMsg(arg0[0x20], @selector(saveWallpaperImage:forSlot:), arg1, arg3);

label_0x055cb0: ;
    r3 = hook_or_fn_0x4b5278();

label_0x055cb4: ;
    return arg1;
}

// [0x055cc0..0x055d1c] // GlobalBlock struct @ 0x73a578 | Keys: DYInsDYskinWallpaperProfile
DYVal __global_block_invoke_0x055cc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinWallpaperProfile", @"个人页专属壁纸", @"", __global_block_0x055d68);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x055d1c, @"", __global_block_0x055d68);
    return r1;
}

// [0x055d1c..0x055d68] // GlobalBlock struct @ 0x73a5b8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomWallpaperForSlot:), 4);
    return ((r2 != 0) ? DYVal(@"已设置" ) : DYVal(@"跟随共享"));
}

// [0x055d68..0x055d80] // GlobalBlock struct @ 0x73a598
DYVal __global_block_invoke_0x055d68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0559f0(arg2, @"个人页专属壁纸", 4, 5);
}

// [0x055d80..0x055ddc] // GlobalBlock struct @ 0x73a518 | Keys: DYInsDYskinWallpaperChat
DYVal __global_block_invoke_0x055d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinWallpaperChat", @"聊天页专属壁纸", @"", __global_block_0x055e24);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x055ddc, @"", __global_block_0x055e24);
    return r1;
}

// [0x055ddc..0x055e24] // GlobalBlock struct @ 0x73a558 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055ddc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomWallpaperForSlot:), 6);
    return ((r2 != 0) ? DYVal(@"已设置" ) : DYVal(@"跟随共享"));
}

// [0x055e24..0x055e3c] // GlobalBlock struct @ 0x73a538
DYVal __global_block_invoke_0x055e24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0559f0(arg2, @"聊天页专属壁纸", 6, 7);
}

// [0x055e3c..0x055e98] // GlobalBlock struct @ 0x73a4b8 | Keys: DYInsDYskinWallpaperMsg
DYVal __global_block_invoke_0x055e3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c2740(@"DYInsDYskinWallpaperMsg", @"消息页专属壁纸", @"", __global_block_0x055ee0);
    r2 = hook_or_fn_0x4c3128(r1, __global_block_0x055e98, @"", __global_block_0x055ee0);
    return r1;
}

// [0x055e98..0x055ee0] // GlobalBlock struct @ 0x73a4f8 | Refs: TKKSConfig
DYVal __global_block_invoke_0x055e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomWallpaperForSlot:), 2);
    return ((r2 != 0) ? DYVal(@"已设置" ) : DYVal(@"跟随共享"));
}

// [0x055ee0..0x055ef8] // GlobalBlock struct @ 0x73a4d8
DYVal __global_block_invoke_0x055ee0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x0559f0(arg2, @"消息页专属壁纸", 2, 3);
}

// [0x055ef8..0x055f4c] // GlobalBlock struct @ 0x73a478 | Keys: DYInsDYskinSeparateWallpapers
DYVal __global_block_invoke_0x055ef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinSeparateWallpapers", @"分页面独立壁纸", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x055f4c, 0, arg3);
    return r1;
}

// [0x055f4c..0x055f88] // GlobalBlock struct @ 0x73a498 | Keys: DYInsDYskinSeparateWallpapers | Refs: TKKSConfig
DYVal __global_block_invoke_0x055f4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinSeparateWallpapers", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setUseSeparatePageWallpapers:), r1);
    return hook_or_fn_0x4b5278(r2, arg1, r1, arg3);
}

// [0x055f88..0x055fdc] // GlobalBlock struct @ 0x73a438 | Keys: DYInsDYskinFeatherMistAll
DYVal __global_block_invoke_0x055f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinFeatherMistAll", @"渐隐效果", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x055fdc, 0, arg3);
    return r1;
}

// [0x055fdc..0x056050] // GlobalBlock struct @ 0x73a458 | Keys: DYInsDYskinFeatherMistAll | Refs: TKKSConfig
DYVal __global_block_invoke_0x055fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DKPrefBool(@"DYInsDYskinFeatherMistAll", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setChatTopMistEnabled:), r1);
    r4 = DYMsg(r2, @selector(setChatBottomMistEnabled:), r1);
    r5 = DYMsg(r2, @selector(setMsgTopMistEnabled:), r1);
    r6 = DYMsg(r2, @selector(setMsgBottomMistEnabled:), r1);
    r7 = DYMsg(r2, @selector(setProfileTopMistEnabled:), r1);
    r8 = DYMsg(r2, @selector(setProfileBottomMistEnabled:), r1);
    r9 = DYMsg(r2, @selector(setUserDetailTopMistEnabled:), r1);
    r10 = DYMsg(r2, @selector(setUserDetailBottomMistEnabled:), 0);
    return r2;
}

// [0x056050..0x0560a4] // GlobalBlock struct @ 0x73a3f8 | Keys: DYInsDYskinSparkles
DYVal __global_block_invoke_0x056050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinSparkles", @"顶部星光粒子", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0560a4, 0, arg3);
    return r1;
}

// [0x0560a4..0x0560e0] // GlobalBlock struct @ 0x73a418 | Keys: DYInsDYskinSparkles | Refs: TKKSConfig
DYVal __global_block_invoke_0x0560a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsDYskinSparkles", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setSparklesEnabled:), r1);
    return r2;
}

// [0x0560e0..0x056108] // GlobalBlock struct @ 0x73a3b8 | Keys: DYInsDYskinWallpaperClear
DYVal __global_block_invoke_0x0560e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsDYskinWallpaperClear", @"清除全局共享壁纸", @"", __global_block_0x056108);
}

// [0x056108..0x0561a8] // GlobalBlock struct @ 0x73a3d8 | Refs: DAITheme, TKKSConfig
DYVal __global_block_invoke_0x056108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v9;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(saveWallpaperImage:forSlot:), 0, 0);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(saveWallpaperImage:forSlot:), 0, 1);
    r5 = hook_or_fn_0x4b5278(r3, arg1, 0, 1);
    r6 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), arg2, @"trash", @"已清除壁纸", @"全局共享壁纸已恢复默认。", @"好的", 0, @selector(iconOnlyMode), v9);
    return arg2;
}

// [0x0561a8..0x05621c] // GlobalBlock struct @ 0x73a348 | Keys: DYInsDYskinWallpaperPick | Refs: TKKSConfig
DYVal __global_block_invoke_0x0561a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(hasCustomWallpaperForSlot:), 0);
    r3 = hook_or_fn_0x4c2740(@"DYInsDYskinWallpaperPick", @"设置全局共享壁纸", ((r2 != 0) ? DYVal(@"已设置" ) : DYVal(@"选择图片")), __global_block_0x05621c);
    return r3;
}

// [0x05621c..0x05626c] // GlobalBlock struct @ 0x73a368
DYVal __global_block_invoke_0x05621c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x04f37c(arg2, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x05626c..0x0562f0] // Refs: TKKSConfig
DYVal hook_or_fn_0x05626c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (!arg1) goto label_0x0562ec;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(saveWallpaperImage:forSlot:), arg1, 0);
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(saveWallpaperImage:forSlot:), arg1, 1);
    r5 = DYMsg(arg0[0x20], @selector(setDetail:), @"已设置");
    return hook_or_fn_0x4b5278(r5, arg1, @"已设置", 1);

label_0x0562ec: ;
    return v0;
}

// [0x0562f0..0x056328] // GlobalBlock struct @ 0x73a308 | Keys: DYInsDYskinBlurIntensity
DYVal __global_block_invoke_0x0562f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsDYskinBlurIntensity", @"背景壁纸模糊度", @"调节 DySkin 消息/主页背景壁纸的模糊强度（0% ~ 100%）。", 0);
}

// [0x056328..0x056364] // GlobalBlock struct @ 0x73a328 | Refs: TKKSConfig
DYVal __global_block_invoke_0x056328(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setBackgroundBlurIntensity:), arg2);
    return r1;
}

// [0x056364..0x0563bc] // GlobalBlock struct @ 0x73a2c8 | Keys: DYInsDYskinGlassMode
DYVal __global_block_invoke_0x056364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinGlassMode", @"液态玻璃材质", @[@"清透液态", @"标准液态", @"经典磨砂"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0563bc, @[@"清透液态", @"标准液态", @"经典磨砂"], arg3);
    return r1;
}

// [0x0563bc..0x0563f8] // GlobalBlock struct @ 0x73a2e8 | Keys: DYInsDYskinGlassMode | Refs: TKKSConfig
DYVal __global_block_invoke_0x0563bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinGlassMode", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setLiquidGlassMode:), r1);
    return r2;
}

// [0x0563f8..0x056450] // GlobalBlock struct @ 0x73a288 | Keys: DYInsDYskinAppearanceMode
DYVal __global_block_invoke_0x0563f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsDYskinAppearanceMode", @"外观明暗模式", @[@"跟随系统", @"强制浅色", @"强制深色"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x056450, @[@"跟随系统", @"强制浅色", @"强制深色"], arg3);
    return r1;
}

// [0x056450..0x05648c] // GlobalBlock struct @ 0x73a2a8 | Keys: DYInsDYskinAppearanceMode | Refs: TKKSConfig
DYVal __global_block_invoke_0x056450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x0516e4(@"DYInsDYskinAppearanceMode", arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(setAppearanceMode:), r1);
    return r2;
}

// [0x05648c..0x0564e4] // GlobalBlock struct @ 0x73a248 | Keys: DYInsDYskinMasterEnabled
DYVal __global_block_invoke_0x05648c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsDYskinMasterEnabled", @"DySkin 总开关", @"关闭后彻底停用全部 DySkin 界面装扮与壁纸，重启后完整生效", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x0564e4, @"关闭后彻底停用全部 DySkin 界面装扮与壁纸，重启后完整生效", arg3);
    return r1;
}

// [0x0564e4..0x056520] // GlobalBlock struct @ 0x73a268
DYVal __global_block_invoke_0x0564e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x050614(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x050dcc(r1, arg1, arg2, arg3);
    if (!r1) goto label_0x056504;
    r3 = hook_or_fn_0x05115c(r2, arg1, arg2, arg3);

label_0x056504: ;
    r4 = DYins_HookGate_FlushDeferredModules();
    r5 = hook_or_fn_0x4b5278(r4);
    return hook_or_fn_0x37222c(@"DySkin 总开关", r1);
}

// [0x056520..0x056540]
DYVal hook_or_fn_0x056520(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_setAssociatedObject, arg0, 0x88b930, ((arg1 != 0) ? DYVal(kCFBooleanTrue ) : DYVal(0)), 1);
}

#pragma mark - @implementation TKKSChatBackingState

@implementation TKKSChatBackingState

// [0x056540..0x056544]
- (id)nativeColor {
    return self->_nativeColor;
}

// [0x056544..0x056560]
- (void)setNativeColor:(id)nativeColor {
    self->_nativeColor = nativeColor;
    return;
}

// [0x056560..0x056564]
- (id)nativeLayerColor {
    return self->_nativeLayerColor;
}

// [0x056564..0x056580]
- (void)setNativeLayerColor:(id)nativeLayerColor {
    self->_nativeLayerColor = nativeLayerColor;
    return;
}

// [0x056580..0x056584]
- (id)appliedColor {
    return self->_appliedColor;
}

// [0x056584..0x0565a0]
- (void)setAppliedColor:(id)appliedColor {
    self->_appliedColor = appliedColor;
    return;
}

// [0x0565a0..0x0565a4]
- (id)appliedLayerColor {
    return self->_appliedLayerColor;
}

// [0x0565a4..0x0565c0]
- (void)setAppliedLayerColor:(id)appliedLayerColor {
    self->_appliedLayerColor = appliedLayerColor;
    return;
}

// [0x0565c0..0x0565c4]
- (double)nativeBorderWidth {
    return self->_nativeBorderWidth;
}

// [0x0565c4..0x0565c8]
- (void)setNativeBorderWidth:(double)nativeBorderWidth {
    self->_nativeBorderWidth = nativeBorderWidth;
    return;
}

// [0x0565c8..0x0565cc]
- (BOOL)ownsBorder {
    return self->_ownsBorder;
}

// [0x0565cc..0x0565d0]
- (void)setOwnsBorder:(BOOL)ownsBorder {
    self->_ownsBorder = ownsBorder;
    return;
}

// [0x0565d0..0x0565d4]
- (BOOL)ownsVisibility {
    return self->_ownsVisibility;
}

// [0x0565d4..0x0565d8]
- (void)setOwnsVisibility:(BOOL)ownsVisibility {
    self->_ownsVisibility = ownsVisibility;
    return;
}


@end
